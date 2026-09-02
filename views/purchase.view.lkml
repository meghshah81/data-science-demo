view: purchase {
  # Power BI table: purchase
  # Power BI datasources (configure Looker connection separately):
  #   (none in parsed IR)

  # TODO: sql_table_name — map warehouse table for this Power BI table
  # Power BI partition mode: import
  # Note: configure Looker derived_table / datagroup manually for refresh parity
  # --- Partition hints ---
  #   kind: m
  #   partition: purchase
  #   note: no Sql.Database, Excel.Workbook, Value.NativeQuery, or Item/Schema navigation matched
  # ---

  sql_table_name: `data-science-66d-demos.hsbc.purchase` ;;

  dimension: transactionid {
    type: string
    sql: ${TABLE}.TransactionID ;;
  }

  dimension: customerid {
    type: string
    primary_key: yes
    sql: ${TABLE}.CustomerID ;;
  }

  dimension_group: purchasedate {
    # Power BI formatString: "Long Date" (no automatic LookML mapping)
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.PurchaseDate ;;
    convert_tz: no
  }

  dimension: productname {
    type: string
    sql: ${TABLE}.ProductName ;;
  }

  dimension: category {
    type: string
    sql: ${TABLE}.Category ;;
  }

  dimension: unitprice {
    value_format: "0"
    type: number
    sql: ${TABLE}.UnitPrice ;;
  }

  # Power BI summarizeBy implicit aggregation → companion measure
  measure: total_unitprice {
    value_format: "0"
    type: sum
    sql: ${unitprice} ;;
  }

  dimension: quantity {
    value_format: "0"
    type: number
    sql: ${TABLE}.Quantity ;;
  }

  # Power BI summarizeBy implicit aggregation → companion measure
  measure: total_quantity {
    value_format: "0"
    type: sum
    sql: ${quantity} ;;
  }

  dimension: paymentmethod {
    type: string
    sql: ${TABLE}.PaymentMethod ;;
  }

  dimension: totalamount {
    value_format: "0"
    type: number
    sql: ${TABLE}.TotalAmount ;;
  }

  # Power BI summarizeBy implicit aggregation → companion measure
  measure: total_totalamount {
    value_format: "0"
    type: sum
    sql: ${totalamount} ;;
  }

  measure: total_revenue {
    value_format: "0"
    # DAX rule: sumx
    # DAX translated (deterministic)
    type: sum
    sql: ${unitprice} * ${quantity} ;;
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
