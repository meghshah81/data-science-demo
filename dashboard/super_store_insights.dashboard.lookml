# - dashboard: super_store_insights
#   title: Super Store Insights
#   layout: newspaper
#   preferred_viewer: dashboards-next

#   elements:
#   - name: super_store_insights
#     title: Super Store Insights
#     type: text
#     row: 0
#     col: 0
#     width: 11
#     height: 1
#     body_text: "Super Store Insights"

#   - name: donutchart_ae7cd9b0
#     title: Sum Sales By Region
#     type: looker_pie
#     row: 2
#     col: 6
#     width: 4
#     height: 4
#     model: data_science_demo
#     explore: sample_superstore
#     dimensions:
#       - sample_superstore.region
#     measures:
#       - sample_superstore.sum_sales
#     sorts:
#       - sample_superstore.sum_sales desc
#     # note: Looker has no native donut; mapped to pie

#   - name: cardvisual_70bd77a7
#     title: Sum Sales
#     type: single_value
#     row: 3
#     col: 3
#     width: 2
#     height: 3
#     model: data_science_demo
#     explore: sample_superstore
#     measures:
#       - sample_superstore.sum_sales
#     sorts:
#       - sample_superstore.sum_sales desc

#   - name: columnchart_9b3dd4a2
#     title: Sum Sales By Category
#     type: looker_column
#     row: 6
#     col: 0
#     width: 4
#     height: 5
#     model: data_science_demo
#     explore: sample_superstore
#     dimensions:
#       - sample_superstore.category
#     measures:
#       - sample_superstore.sum_sales
#     sorts:
#       - sample_superstore.sum_sales desc

#   - name: tableex_8c43c707
#     title: Sum Sales By City
#     type: looker_grid
#     row: 7
#     col: 6
#     width: 4
#     height: 5
#     model: data_science_demo
#     explore: sample_superstore
#     fields:
#       - sample_superstore.city
#       - sample_superstore.country
#       - sample_superstore.sum_sales
