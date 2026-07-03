# HR Employee Attrition Analysis (SQL)

Analyzed **why employees leave a company** using the IBM HR Analytics dataset (1,470 employee records) with MySQL.

**Tools:** MySQL
**Dataset:** IBM HR Analytics Employee Attrition (Kaggle)
**Business question:** Which employees are most likely to leave, and why?

---

## Key Insights

Each insight follows a simple structure: **what the data shows → what it means → what the company should do.**

### 1. Younger employees leave more

- **Finding:** Employees who left are younger on average (33.6 years) than those who stayed (37.6 years).
- **Meaning:** Attrition is concentrated in younger, early-career staff.
- **Action:** Focus retention efforts on younger employees. Investigate the cause (growth, pay, engagement) before assuming — workload is not shown in this data.

### 2. Sales has the highest attrition rate

- **Finding:** Sales has the highest attrition **rate** (20.6%), followed by HR (19.0%), with R&D lowest (13.8%).
- **Meaning:** Sales loses the largest share of its people. R&D has the most leavers by raw count (133) but is the most stable by rate — count and rate give different answers.
- **Caveat:** HR has only 63 employees, so its 19% comes from a small group and is less reliable than Sales' figure.
- **Action:** Prioritize Sales. Test causes available in this data: pay (`MonthlyIncome`), commute (`DistanceFromHome`), and overtime.

### 3. Employees who leave are paid much less

- **Finding:** Leavers earn far less on average (₹4,787) than those who stayed (₹6,833) — about 30% lower.
- **Meaning:** Low pay is strongly linked to leaving. This is one of the clearest signals in the dataset.
- **Action:** Review pay for the lowest-paid roles and check whether high-attrition departments (Sales) are underpaid.

### 4. Attrition happens in the early years

- **Finding:** Leavers averaged 5.1 years at the company; those who stay average 7.4 years.
- **Meaning:** Most attrition happens early. Past ~7 years, employees tend to stay.
- **Action:** Focus retention on the first ~5 years. Verify likely causes using `JobSatisfaction` and `WorkLifeBalance`.

### 5. Overtime is the strongest driver of attrition

- **Finding:** Employees doing overtime leave at 30.5% vs 10.4% for those who don't — roughly 3x higher.
- **Meaning:** Overtime is the single strongest attrition driver here. Only 416 of 1,470 employees do overtime, so the affected group is small and easy to target.
- **Action:** Reduce or redistribute overtime, especially where it concentrates. This is the highest-impact, easiest fix.

---

## Overall conclusion

The employees most likely to leave are **younger, lower-paid, in their early years, and working overtime** — often in the Sales department. The two highest-impact levers are **pay** and **overtime**, because both are strongly linked to leaving and both are directly fixable.

---

## Next steps (what I would analyze with more time)

- Test whether Sales is underpaid or has longer commutes (`MonthlyIncome`, `DistanceFromHome`).
- Check `JobSatisfaction` and `WorkLifeBalance` against attrition to confirm the early-year and overtime findings.
- Build a simple risk score combining age, pay, tenure, and overtime.

## Files in this repo

- `README.md` — this file (insights and summary)
- `queries.sql` — all SQL queries used, with comments
- `hr_data.xlxs` — the dataset
