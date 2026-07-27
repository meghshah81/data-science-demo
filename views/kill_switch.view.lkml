view: kill_switch {
  derived_table: {
    sql:
    SELECT * from
    `data-science-66d-demos.hsbc.kill_switch`
    QUALIFY ROW_NUMBER() OVER(ORDER BY updated_timestamp DESC) = 1 ;;
  }

  dimension: ai_insights {
    label: "AI Insights Disabled"
    type: string
    sql: ${TABLE}.ai_insights_disabled ;;
  }
  dimension: chatbot_disabled {
    label: "Chat Bot Disabled"
    type: string
    sql: ${TABLE}.chatbot_disabled ;;
  }
  dimension: updated_by {
    type: string
    sql: ${TABLE}.updated_by ;;
  }
  dimension_group: updated_timestamp {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.updated_timestamp ;;
  }
  measure: count {
    type: count
  }

  dimension: click_here {
    type: string
    sql: "Click Here" ;;
    html:
    <button style="background-color:#4285F4;color:white;padding:6px 12px;border:none;border-radius:4px;font-size:12px;cursor:pointer;">
     {{ value }}
   </button>;;
  }

   # We pass the ID so the function knows who this record belongs to
      # param: {
      #   name: "id_to_update"
      #   value: "{{ value }}"
      # }

  dimension: ai_insights_disabled {
    type: string
    sql: "Click Here" ;;  # This is the ID from your current Looker view
    label: "AI Insights & Chatbot Control"
    action: {
      label: "AI Insights & Chatbot Toggle"
      url: "https://final-looker-writeback-936961900005.us-central1.run.app"

      # Hidden username
      param: {
        name: "user_name"
        value: "{{ _user_attributes['name'] }}"
      }

      form_param: {
        name: "ai_disabled"
        type: select
        label: "Disable AI Insights ?"
        default: "{{ ai_insights._value }}"
        option: { name: "Yes" label: "Yes" }
        option: { name: "No" label: "No" }
      }

      form_param: {
        name: "chat_disabled"
        type: select
        label: "Disable Chatbot ?"
        default: "{{ chatbot_disabled._value }}"
        option: { name: "Yes" label: "Yes" }
        option: { name: "No" label: "No" }
      }
    }
    html:
    <span style="background-color:#4285F4;color:white;padding:4px 10px;border-radius:4px;font-size:12px;">
      {{linked_value}}
    </span>
    ;;
  }

  dimension: ai_insights_disabled_authenticated {
    type: string
    sql: "Click Here" ;;  # This is the ID from your current Looker view
    label: "AI Insights & Chatbot Control Authenticated"
    action: {
      label: "AI Insights & Chatbot Toggle"
      url: "https://authenticated-write-back-936961900005.us-central1.run.app?secret=writebacksecret1703"

      # We pass the ID so the function knows who this record belongs to
      param: {
        name: "id_to_update"
        value: "{{ value }}"
      }
      # Hidden username
      param: {
        name: "user_name"
        value: "{{ _user_attributes['name'] }}"
      }

      form_param: {
        name: "ai_disabled"
        type: select
        label: "Disable AI Insights ?"
        default: "{{ ai_insights._value }}"
        option: { name: "Yes" label: "Yes" }
        option: { name: "No" label: "No" }
      }

      form_param: {
        name: "chat_disabled"
        type: select
        label: "Disable Chatbot ?"
        default: "{{ chatbot_disabled._value }}"
        option: { name: "Yes" label: "Yes" }
        option: { name: "No" label: "No" }
      }
    }
    html:
    <span style="background-color:#4285F4;color:white;padding:4px 10px;border-radius:4px;font-size:12px;">
      {{linked_value}}
    </span>
    ;;
  }

}
