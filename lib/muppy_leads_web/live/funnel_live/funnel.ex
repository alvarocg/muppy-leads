  defmodule MuppyLeadsWeb.FunnelLive do
  use MuppyLeadsWeb, :live_view

  def mount(_params, _session, socket) do
    aware_list = MuppyLeads.Leads.list_leads_by_stage("aware")
    interested_list = MuppyLeads.Leads.list_leads_by_stage("interested")
    converted_list = MuppyLeads.Leads.list_leads_by_stage("converted")

    {:ok, assign(socket, aware_list: aware_list, interested_list: interested_list, converted_list: converted_list)}
  end

  def render(assigns) do
    ~H"""

    <.header>--- 3 stages FUNNEL ---</.header>

    <script :type={Phoenix.LiveView.ColocatedHook} name=".sortable">
      import Sortable from "@/vendor/sortable.js"
      export default {
        mounted(){
          let group = this.el.dataset.group
          let sorter = new Sortable(this.el, {
            group: group ? group : undefined,
            animation: 150,
            delay: 100,
            dragClass: "drag-item",
            ghostClass: "drag-ghost",
            forceFallback: true,
            onEnd: e => {
              let from = parseInt(e.from.dataset.list_id)
              let to = parseInt(e.to.dataset.list_id)
              if (to == from || to == from+1){
                let params = {old: e.oldIndex, new: e.newIndex, from: e.from.dataset, to: e.to.dataset, ...e.item.dataset}
                this.pushEventTo(this.el, "reposition", params)
                console.log("VALIDO")
              } else {
                console.log("INVALIDO")
              }
            }
          })
        }
      };
    </script>

    <div id="lists" class="grid sm:grid-cols-1 md:grid-cols-3 gap-2">
      <.live_component
        id="1"
        module={MuppyLeadsWeb.ListComponent}
        list={@aware_list}
        list_name="- AWARE -"
        group="funnel"
      />
      <.live_component
        id="2"
        module={MuppyLeadsWeb.ListComponent}
        list={@interested_list}
        list_name="- INTERESTED -"
        group="funnel"
      />
      <.live_component
        id="3"
        module={MuppyLeadsWeb.ListComponent}
        list={@converted_list}
        list_name="- CONVERTED -"
        group="funnel"
      />
    </div>

    """
  end
end
