connection: "66-data-science-demo"
include: "/views/customer_summary.view.lkml"

include: "/views/*.view.lkml"                # include all views in the views/ folder in this project
# include: "/**/*.view.lkml"                 # include all views in this project
# include: "my_dashboard.dashboard.lookml"   # include a LookML dashboard called my_dashboard

# # Select the views that should be a part of this model,
# # and define the joins that connect them together.
#
# explore: order_items {
#   join: orders {
#     relationship: many_to_one
#     sql_on: ${orders.id} = ${order_items.order_id} ;;
#   }
#
#   join: users {
#     relationship: many_to_one
#     sql_on: ${users.id} = ${orders.user_id} ;;
#   }
# }

include: "/dashboard/super_store_insights.dashboard.lookml"
explore: customer_summary {}

explore: customer_info {}

explore: kill_switch {}

explore: order_items {}

explore: tip_broadcast {}

explore: sample_super_store {}
