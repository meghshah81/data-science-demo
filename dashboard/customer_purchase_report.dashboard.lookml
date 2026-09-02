# Generated from MariaDB report_visuals and visual_config_json (v2).
# Pair with transpiler Phase 2 .model.lkml / .view.lkml (same model and explore names).
# Power BI report_id: 285d0b2f-f1d4-427a-89d3-844b53611179
# Power BI page_name(s): 3f60b9a5fafc182d1f98, cca917477d988e135c38
# Paste into a Looker project; set sql_table_name before tiles return data.
# skipped visual_id=4d3df814105caac59450 type=image page=3f60b9a5fafc182d1f98 reason=image_no_url
- dashboard: customer_purchase_report
  title: "Customer Purchase Report"
  preferred_viewer: dashboards-next
  description: ''
  theme_name: ''
  layout_granularity: granular
  layout: newspaper
  tabs:
  - name: summary
    label: "Summary"
  - name: details
    label: "Details"
  elements:
  - title: "Customer and Product Analysis"
    name: bf617f26783c636bdc62
    type: text
    body_text: "Customer and Product Analysis"
    row: 1
    col: 9
    width: 10
    height: 2
    tab_name: summary
  - title: "Sum of TotalAmount"
    name: _8b6b85f85579e2111217
    type: single_value
    model: data_science_demo
    explore: purchase
    fields: [purchase.total_totalamount]
    limit: 500
    column_limit: 50
    show_single_value_title: true
    show_comparison: false
    smart_single_value_size: true
    defaults_version: 1
    listen: {}
    row: 4
    col: 1
    width: 4
    height: 4
    tab_name: summary
  - title: "Sum of Quantity"
    name: _76197aff017d1869f47d
    type: single_value
    model: data_science_demo
    explore: purchase
    fields: [purchase.total_quantity]
    limit: 500
    column_limit: 50
    show_single_value_title: true
    show_comparison: false
    smart_single_value_size: true
    defaults_version: 1
    listen: {}
    row: 4
    col: 6
    width: 5
    height: 4
    tab_name: summary
  - title: "KPI"
    name: a373d5becd900f5edc31
    type: single_value
    model: data_science_demo
    explore: purchase
    fields: [purchase.purchasedate_year, purchase.purchasedate_date, purchase.total_totalamount]
    limit: 500
    column_limit: 50
    show_single_value_title: true
    show_comparison: false
    smart_single_value_size: true
    defaults_version: 1
    listen: {}
    row: 4
    col: 12
    width: 5
    height: 4
    tab_name: summary
  - title: "Sum of Quantity"
    name: _77414b29b493049d757c
    type: single_value
    model: data_science_demo
    explore: purchase
    fields: [purchase.total_quantity]
    limit: 500
    column_limit: 50
    show_single_value_title: true
    show_comparison: false
    smart_single_value_size: true
    defaults_version: 1
    listen: {}
    row: 4
    col: 17
    width: 6
    height: 4
    tab_name: summary
  - title: "Category by Sum of Quantity"
    name: _36057808991d5136f148
    type: looker_pie
    model: data_science_demo
    explore: purchase
    fields: [purchase.category, purchase.total_quantity]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    value_labels: "legend"
    label_type: "labPer"
    inner_radius: 0
    defaults_version: 1
    listen: {}
    row: 11
    col: 1
    width: 5
    height: 8
    tab_name: summary
  - title: "Category by Sum of Quantity"
    name: a021c5ca04c2db4f4a18
    type: looker_bar
    model: data_science_demo
    explore: purchase
    fields: [purchase.category, purchase.total_quantity]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_y_axis_labels: true
    show_y_axis_ticks: true
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: "linear"
    x_axis_reversed: false
    y_axis_reversed: false
    stacking: ""
    defaults_version: 1
    listen: {}
    row: 11
    col: 6
    width: 5
    height: 8
    tab_name: summary
  - title: "CustomerSegment by Sum of TotalAmount"
    name: d163571256c363b8cdeb
    type: looker_column
    model: data_science_demo
    explore: purchase
    fields: [customer.customersegment, purchase.total_totalamount, purchase.total_quantity]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_y_axis_labels: true
    show_y_axis_ticks: true
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: "linear"
    x_axis_reversed: false
    y_axis_reversed: false
    stacking: ""
    defaults_version: 1
    listen: {}
    row: 11
    col: 12
    width: 5
    height: 8
    tab_name: summary
  - title: "Gender by Sum of TotalAmount"
    name: e579b3ce733d5c290349
    type: looker_pie
    model: data_science_demo
    explore: purchase
    fields: [customer.gender, purchase.total_totalamount]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    value_labels: "legend"
    label_type: "labPer"
    inner_radius: 70
    defaults_version: 1
    listen: {}
    row: 11
    col: 17
    width: 6
    height: 8
    tab_name: summary
  - title: "Text"
    name: _2a9cff326cc5452c96c0
    type: text
    body_text: ""
    row: 20
    col: 0
    width: 5
    height: 4
    tab_name: summary
  - title: "Customer and Product Analysis"
    name: e49a036c2baf135e511c
    type: text
    body_text: "Customer and Product Analysis"
    row: 1
    col: 9
    width: 10
    height: 2
    tab_name: details
  - title: "CustomerID"
    name: _7ebc3ae068995ded8703
    type: looker_grid
    model: data_science_demo
    explore: purchase
    fields: [customer.customerid, customer.firstname, customer.lastname, customer.city, customer.gender, customer.customersegment, customer.signupdate_year, customer.signupdate_quarter, customer.signupdate_month, customer.signupdate_date, customer.age]
    limit: 500
    column_limit: 50
    show_view_names: false
    defaults_version: 1
    listen: {}
    row: 4
    col: 1
    width: 9
    height: 8
    tab_name: details
  - title: "Total Revenue"
    name: _531984b1d4aefee1f71b
    type: looker_grid
    model: data_science_demo
    explore: purchase
    fields: [customer.customerid, purchase.productname, purchase.category, purchase.total_revenue]
    limit: 500
    column_limit: 50
    show_view_names: false
    defaults_version: 1
    listen: {}
    row: 4
    col: 10
    width: 4
    height: 8
    tab_name: details
  - title: "PurchaseDate Month by Sum of TotalAmount"
    name: aff9f3c7c8047b2881bd
    type: looker_line
    model: data_science_demo
    explore: purchase
    fields: [purchase.purchasedate_month, purchase.total_totalamount]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_y_axis_labels: true
    show_y_axis_ticks: true
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: "linear"
    x_axis_reversed: false
    y_axis_reversed: false
    stacking: ""
    point_style: "circle"
    defaults_version: 1
    listen: {}
    row: 4
    col: 15
    width: 8
    height: 8
    tab_name: details
  - title: "Sum of TotalAmount"
    name: _5f25b8cad06f9cf71814
    type: looker_treemap
    model: data_science_demo
    explore: purchase
    fields: [purchase.productname, purchase.total_totalamount]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_y_axis_labels: true
    show_y_axis_ticks: true
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: "linear"
    x_axis_reversed: false
    y_axis_reversed: false
    stacking: ""
    defaults_version: 1
    listen: {}
    row: 12
    col: 1
    width: 14
    height: 11
    tab_name: details
  - title: "PurchaseDate Month by Sum of Quantity"
    name: _3ff3d43579c7707ab029
    type: looker_area
    model: data_science_demo
    explore: purchase
    fields: [purchase.purchasedate_month, purchase.total_quantity]
    limit: 500
    column_limit: 50
    show_view_names: false
    show_value_labels: false
    legend_position: "center"
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_y_axis_labels: true
    show_y_axis_ticks: true
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: "linear"
    x_axis_reversed: false
    y_axis_reversed: false
    stacking: ""
    point_style: "circle"
    show_null_points: true
    defaults_version: 1
    listen: {}
    row: 12
    col: 15
    width: 8
    height: 11
    tab_name: details
