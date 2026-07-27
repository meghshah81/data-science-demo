view: tip_broadcast {
  sql_table_name: `data-science-66d-demos.hsbc.tip_broadcast` ;;

# ==========================================
  # 1. TIME DIMENSIONS (The Heatmap Axes)
  # ==========================================
  dimension_group: broadcast_datetime {
    type: time
    description: "The exact timestamp of the broadcast hour"
    # ADDED: day_of_week and hour_of_day timeframes for your chart grid
    timeframes: [raw, time, date, week, month, day_of_week, hour_of_day]
    sql: ${TABLE}.broadcast_datetime ;;
  }

  # ==========================================
  # 2. RAW DIMENSIONS (Hidden from UI)
  # ==========================================
  # We hide these so users are forced to use the measures below,
  # keeping the 7x24 grid completely stable.
  dimension: broadcast_flag_raw {
    type: number
    hidden: yes
    sql: ${TABLE}.broadcast_flag ;;
  }

  dimension: opportunity_flag_raw {
    type: number
    hidden: yes
    sql: ${TABLE}.opportunity_flag ;;
  }

  dimension: tiper_activity_raw {
    type: number
    hidden: yes
    sql: ${TABLE}.tiper_activity ;;
  }

  # ==========================================
  # 3. MEASURES (Required for the Custom Vis)
  # ==========================================

  # Measure 1: Controls the Heatmap Color Gradient Intensity
  measure: total_tiper_activity {
    type: sum
    label: "Total Tipper Activity"
    description: "Total volume of tipper activity (Controls the cell background color gradient)"
    sql: ${tiper_activity_raw} ;;
    value_format_name: decimal_0
  }

  # Measure 2: Flattens the broadcast flag into a single 1 or 0 per cell
  measure: is_broadcast_hour {
    type: max
    label: "Is Broadcast Hour (Flag)"
    description: "Returns 1 if a broadcast occurred during this hour (Triggers Dark Border)"
    sql: ${broadcast_flag_raw} ;;
  }

  # Measure 3: Flattens the opportunity flag into a single 1 or 0 per cell
  measure: is_opportunity_gap {
    type: max
    label: "Is Opportunity Gap (Flag)"
    description: "Returns 1 if an opportunity gap exists during this hour (Triggers Cyan Border)"
    sql: ${opportunity_flag_raw} ;;
  }
}
