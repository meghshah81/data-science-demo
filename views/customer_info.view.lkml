
view: customer_info {
  derived_table: {
    sql: SELECT *
      FROM `data-science-66d-demos.hsbc.customer_info`
      QUALIFY ROW_NUMBER() OVER(ORDER BY updated_by DESC) = 1  ;;
  }

  measure: count {
    type: count
    drill_fields: [detail*]
  }

  # dimension: customer_id {
  #   type: string
  #   sql: ${TABLE}.customer_id ;;
  # }

  dimension: annotation {
    type: string
    sql: ${TABLE}.annotation ;;
  }

  dimension_group: updated_by {
    type: time
    sql: ${TABLE}.updated_by ;;
  }

  dimension: customer_id {
    type: string
    sql: ${TABLE}.customer_id ;;

    action: {
      label: "Add Annotation"
      url: "https://test-looker-wb-936961900005.us-central1.run.app"
      icon_url: "https://www.google.com/s2/favicons?domain=www.bigquery.com"

      # Data sent automatically from the row
      param: {
        name: "customer_id"
        value: "{{ value }}"
      }

      # Form fields that pop up for the user to fill out
      form_param: {
        name: "annotation_text"
        type: string
        label: "Annotation"
        required: yes
      }

      form_param: {
        name: "user_name"
        type: string
        label: "Updated By"
        default: "{{ _user_attributes['name'] }}"
        required: yes
      }
    }
  }

  set: detail {
    fields: [
      customer_id,
      annotation,
      updated_by_time
    ]
  }
}
