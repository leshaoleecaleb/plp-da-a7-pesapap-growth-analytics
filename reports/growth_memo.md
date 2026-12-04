# PesaPap Growth Analytics — Executive Memo

**To:** Head of Growth, PesaPap  
**Subject:** Signup Experience Experiment and Growth Performance  
**Reporting period:** January–June 2026

## 1. Result

The simplified signup experience (Group B) achieved a conversion rate of **13.81%**, compared with **10.46%** for the existing experience (Group A).

This represents:
- An absolute improvement of **3.34 percentage points**.
- A relative conversion lift of **31.96%**.
- A chi-square p-value of **0.0052**, indicating a statistically significant difference at the 5% level.
- An approximate 95% confidence interval for the conversion difference of **1.01 to 5.67 percentage points**.

The analysis also identified **3,737 transactions (31.14% of all recorded transactions)** dated before the corresponding user's signup date. These were excluded from valid transaction analysis.

After this correction, PesaPap recorded:
- 8,263 valid transactions.
- KES 10,956,778 in valid transaction value.
- KES 1,326.00 average transaction value.
- 2,716 active users out of 3,000 registered users.
- A 90.53% activation rate.

## 2. Impact

The simplified signup experience shows promising potential to improve customer conversion.

Send Money generated the highest valid transaction value at KES 3,823,065. Mombasa led county transaction value at KES 2,443,557, while Search was the strongest acquisition channel at KES 2,943,194.

The RFM analysis identified 583 users in the Needs Attention segment, 503 At Risk users, and 284 inactive users. These groups provide opportunities for targeted engagement and reactivation.

Monthly valid transaction value increased from KES 284,963 in January to KES 3,365,002 in May.

## 3. Recommendation

**Proceed with a controlled rollout of the simplified signup experience.**

Recommended actions:
1. Gradually introduce the simplified signup screen to more users while monitoring conversion.
2. Track activation and first valid transaction rates after signup.
3. Target inactive, At Risk, and Needs Attention users with onboarding support and re-engagement campaigns.
4. Strengthen high-performing products, particularly Send Money.
5. Investigate and correct the pre-signup transaction date issue in the underlying data pipeline.

## 4. Caveats

The experiment dataset is synthetic, and the results should not be treated as proof of real-world business performance. The confidence interval is an approximate calculation. Group sizes were slightly different.

June transaction data is incomplete, ending on 13 June 2026. Its lower transaction value should not be interpreted as a full-month decline.

The signup-date validation removed transactions that occurred before the recorded signup date. This improves analytical consistency, but the underlying date-quality issue should also be investigated.

**Final decision:** The experiment supports a controlled rollout of Group B, with continued monitoring of conversion, activation, and valid transaction performance.