view: customer {
  # Power BI table: customer
  # Power BI datasources (configure Looker connection separately):
  #   (none in parsed IR)

  # TODO: sql_table_name — map warehouse table for this Power BI table
  # Power BI partition mode: import
  # Note: configure Looker derived_table / datagroup manually for refresh parity
  # --- Partition hints ---
  #   kind: m
  #   partition: customer
  #   note: no Sql.Database, Excel.Workbook, Value.NativeQuery, or Item/Schema navigation matched
  # ---

  sql_table_name: `data-science-66d-demos.hsbc.customer` ;;

  dimension: customerid {
    type: string
    primary_key: yes
    sql: ${TABLE}.CustomerID ;;
  }

  dimension: firstname {
    type: string
    sql: ${TABLE}.FirstName ;;
  }

  dimension: lastname {
    type: string
    sql: ${TABLE}.LastName ;;
  }

  dimension: gender {
    type: string
    sql: ${TABLE}.Gender ;;
  }

  dimension: age {
    value_format: "0"
    type: number
    sql: ${TABLE}.Age ;;
  }

  # Power BI summarizeBy implicit aggregation → companion measure
  measure: total_age {
    value_format: "0"
    type: sum
    sql: ${age} ;;
  }

  dimension: city {
    type: string
    sql: ${TABLE}.City ;;
  }

  dimension: customersegment {
    type: string
    sql: ${TABLE}.CustomerSegment ;;
  }

  dimension_group: signupdate {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.SignupDate ;;
    convert_tz: no
  }
  # Data test support — compare row count to distinct primary key
  measure: count {
    type: count
    hidden: yes
    description: "Total rows for primary-key grain tests"
  }

  measure: count_distinct_customerid {
    type: count_distinct
    sql: ${customerid} ;;
    hidden: yes
    description: "Distinct primary key values for grain tests"
  }

}
