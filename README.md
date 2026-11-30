<<<<<<< HEAD
# 🍕 Pizza Sales Performance Analysis — MySQL + Power BI

> Turn raw pizza order records into clear answers: *What sells? When? How much? And what should we stop selling?*

An end-to-end business analysis project: sales data stored in **MySQL DataBase**, analysed with **SQL**, and presented in an interactive **Power BI** dashboard with KPI tracking, trend analysis, category/size distribution and top/bottom product rankings.

![Pizza Sales Dashboard](images/dashboard_overview.png)

---

## 📌 The Problem

A pizza business generates thousands of order lines every month, but raw order data does not answer the questions owners actually ask:

- 💰 *How much revenue are we making, and is it growing or shrinking month to month?*
- 📅 *Which days and months are busy, and which are slow?*
- 🍕 *Which pizzas are our best sellers, and which ones are dead weight?*
- 📏 *Do customers prefer Large or Small? Which category brings the most revenue?*
- 🛒 *How much does a customer spend per order, and how many pizzas do they buy?*

Answering these from a spreadsheet of ~50,000 rows means manual filtering, pivoting and guesswork. Decisions on **staffing, inventory, menu pricing and promotions** end up based on gut feeling instead of data.

## 💡 The Solution

This project builds the full analyst pipeline in a few steps:

> Raw sales data in MySQL → SQL queries calculate the business metrics → Power BI connects to MySQL → an interactive dashboard answers every question above with a single click.

Instead of scrolling through rows, the owner opens one page, sees the KPIs instantly, and filters by **month, category or size** to dig deeper.

---

## 🎯 Project Summary

1. **Store:** pizza sales data loaded into a MySQL database (`pizza_sales`).
2. **Query:** SQL aggregations, grouping, filtering, subqueries and date functions calculate revenue, orders, average order value, trends, and top/bottom products.
3. **Connect:** MySQL is connected to Power BI as the data source.
4. **Visualise:** DAX measures and interactive visuals turn the numbers into a decision-ready dashboard.
5. **Act:** insights and recommendations for pricing, menu and staffing.

### Why it matters
- Shows **which products drive revenue** and which should be reviewed or removed
- Reveals **weekly and seasonal demand patterns** to plan staffing and stock
- Gives owners a **single-page KPI view** instead of manual reports
- Demonstrates the core analyst workflow: **database → SQL → BI dashboard → business insight**

### Technical highlights
- Business KPIs calculated in **SQL** and again as **DAX measures** in Power BI, so the numbers can be cross-checked
- `COUNT(DISTINCT order_id)` used to correctly count orders (not order lines)
- Percentage-of-total calculations using **subqueries**
- Date handling with `STR_TO_DATE`, `MONTHNAME`, `DAYNAME`
- Top-5 / Bottom-5 analysis across **three lenses**: revenue, orders and quantity sold
- Interactive slicers: Month, Pizza Category and Pizza Size, with a *Remove Filter* reset button

---

## 📊 Key Metrics

| KPI | Value |
|---|---|
| 💰 **Total Revenue** | **817.62K** |
| 🛒 **Total Orders** | **21K** |
| 🧾 **Average Order Value** | **38.32** |
| 🍕 **Total Pizzas Sold** | **50K** |
| 📦 **Average Pizzas per Order** | **2.32** |

![KPIs and top/bottom pizzas](images/kpi_and_top_bottom.png)

### 🏆 Best & Worst Performers

| Lens | 🥇 Top Pizza | 🔻 Worst Pizza |
|---|---|---|
| **By Revenue** | The Thai Chicken Pizza | The Brie Carre Pizza |
| **By Orders** | The Classic Deluxe Pizza | The Brie Carre Pizza |
| **By Quantity Sold** | The Classic Deluxe Pizza | The Brie Carre Pizza |

---

## 📈 Dashboard Walkthrough

### Trends: when do customers buy?
![Monthly and daily trends](images/monthly_and_daily_trends.png)

### Mix: what and how do customers buy?
![Category, size and product mix](images/category_size_and_products.png)

---

## 🔍 Key Insights

- 📅 **Revenue is steady, with a mid-year peak.** Monthly revenue stays in a tight ~64K–73K band, peaking in **July (73K)** and dipping in **September and October (64K)**.
- 🗓️ **Thursday is the busiest day** (3.5K orders), while **Saturday is the slowest** (2.6K) and Sunday is also low (2.8K). Orders build through the week and drop sharply at the weekend.
- 📏 **Large pizzas drive almost half of revenue**, at **45.89%**, followed by Medium (30.49%) and Small (21.77%).
- ⚠️ **X-Large and XX-Large are almost irrelevant**, at under 2% of revenue combined (X-Large 1.72%).
- 🍕 **Category revenue is well balanced:** Classic 26.91%, Supreme 25.46%, Chicken 23.95%, Veggie 23.68%. No single category dominates.
- 🛒 **Customers buy ~2.3 pizzas per order**, which is a good base for combo and bundle offers.
- 🔻 **The Brie Carre Pizza ranks last on all three measures** (revenue, orders and quantity), making it a clear candidate for review.

## 💼 Business Recommendations

| Insight | Recommended action |
|---|---|
| Saturday and Sunday orders are lowest | Run weekend-only combo deals or delivery offers to lift slow days |
| Thursday peaks | Make sure staffing and ingredient stock are highest on Thursdays |
| Large pizzas bring ~46% of revenue | Promote Large-size upsells, such as "upgrade to Large for a small price" |
| X-Large / XX-Large barely sell | Review whether these sizes are worth keeping on the menu |
| Brie Carre is last on every measure | Rework the recipe or price, or retire it and free up menu space |
| Avg 2.32 pizzas per order | Introduce "2 + 1" or family bundles to push the average higher |
| Sep–Oct revenue dip | Plan seasonal promotions for these months |

---

## 🧮 SQL Analysis

All queries are in [`sql/pizza_sales_queries.sql`](sql/pizza_sales_queries.sql).

| Section | Business question |
|---|---|
| **KPIs** | Total revenue, total orders, average order value, total pizzas sold, average pizzas per order |
| **Monthly trend** | Which months generate the most revenue? |
| **Day-wise trend** | Which days of the week have the most orders? |
| **% by category** | What share of revenue comes from each pizza category? |
| **% by size** | What share of revenue comes from each pizza size? |
| **Pizzas sold by size / category** | What do customers buy the most? |
| **Top 5 / Bottom 5** | Best and worst pizzas by revenue, by orders and by quantity sold |

**Example: average order value**
```sql
SELECT ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS Average_order_value
FROM pizza_sales;
```

**Example: percentage of sales by size**
```sql
SELECT pizza_size,
       ROUND(SUM(total_price), 2) AS total_sales,
       ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY percentage DESC;
```

**Example: day-wise order trend**
```sql
SELECT DAYNAME(STR_TO_DATE(order_date, '%d-%m-%y')) AS day_name,
       COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY day_name
ORDER BY total_orders DESC;
```

---

## ✨ Dashboard Features

| Feature | Description |
|---|---|
| 🧾 **KPI Cards** | Total Revenue, Total Orders, Avg Order Value, Total Pizzas Sold, Avg Pizzas per Order |
| 🏆 **Top / Worst Pizza panel** | Best and worst pizza by revenue, orders and quantity sold |
| 📈 **Monthly Revenue Trend** | Line chart of revenue across all 12 months |
| 📅 **Orders by Day of the Week** | Area chart revealing weekly demand patterns |
| 🍩 **Sales by Category (%)** | Donut chart: Classic, Supreme, Chicken, Veggie |
| 🍩 **Sales by Pizza Size (%)** | Donut chart: Small, Medium, Large, X-Large, XX-Large |
| 📊 **Pizzas Sold by Size & Category** | Stacked bar chart combining both dimensions |
| 🟦 **Top Pizza Names by Revenue** | Treemap of the highest-earning products |
| 🎛️ **Slicers** | Filter the whole dashboard by Month, Category and Size, with a one-click *Remove Filter* |

---

## 🛠️ Tech Stack

- **Database:** MySQL
- **Query language:** SQL (aggregations, grouping, filtering, subqueries, date functions)
- **BI tool:** Power BI Desktop, with DAX measures, slicers and custom-themed visuals
- **Concepts:** KPI tracking, trend analysis, product performance analysis, data-driven decision making

## 🗃️ Dataset

Pizza order data with one row per pizza line item, using these fields:

`order_id` · `order_date` · `pizza_name` · `pizza_category` · `pizza_size` · `quantity` · `total_price`

## 🧱 Project Structure

```
├── powerbi/
│   └── Pizza_Sales_Dashboard.pbix     # Power BI dashboard
├── sql/
│   └── pizza_sales_queries.sql        # All MySQL queries
├── images/                            # Dashboard screenshots used in this README
└── README.md
```

## ⚙️ How It Works

1. **Load:** import the pizza sales data into MySQL (`pizza_sales` table).
2. **Query:** run the SQL file to calculate KPIs, trends, distributions and rankings.
3. **Connect:** in Power BI, choose *Get Data → MySQL database* and select the `pizza_sales` table.
4. **Model:** create DAX measures for Total Revenue, Total Orders, Average Order Value, Total Pizzas Sold and Average Pizzas per Order.
5. **Visualise:** build the charts, slicers and KPI cards, then publish or share.

## 🚀 Getting Started

```bash
git clone https://github.com/PremSainathReddy/pizza-sales-performance-analysis.git
cd pizza-sales-performance-analysis
```

1. Create the database and load your data into the `pizza_sales` table.
2. Run `sql/pizza_sales_queries.sql` in MySQL Workbench to reproduce the metrics.
3. Open `powerbi/Pizza_Sales_Dashboard.pbix` in **Power BI Desktop**, update the MySQL server credentials under *Transform data → Data source settings*, then click **Refresh**.

## 🔮 Future Improvements

- Add year-over-year and month-over-month growth % in the trend charts
- Add a profit-margin view (revenue minus ingredient cost) per pizza
- Hourly sales analysis to find peak hours within each day
- Customer-segmentation and basket analysis (which pizzas are bought together)
- Publish the dashboard to Power BI Service with scheduled refresh

## 👤 Author

**Mallavalla Prem Sainath Reddy**
B.Tech CSE, G. Pullaiah College of Engineering and Technology

- GitHub: [@PremSainathReddy](https://github.com/PremSainathReddy)
- LinkedIn: [thisdataguy](https://linkedin.com/in/thisdataguy)

⭐ If you found this project useful, consider giving it a star!
=======
# pizza-sales-performance-analysis
End-to-end pizza sales performance analysis. Sales data stored in MySQL, analysed with SQL (aggregations, subqueries, date functions), and visualised in an interactive Power BI dashboard covering KPIs, monthly revenue trends, day-wise orders, category and size distribution, and best/worst-selling pizzas.
>>>>>>> 03b44245c9446dd7fa975125496df418f08826cd
