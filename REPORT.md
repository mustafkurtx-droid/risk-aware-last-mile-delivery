# When is a slower delivery tour cheaper?

*Risk-Aware Last-Mile Delivery Optimization · Simulation study*

**The lowest average bill came from a tour strategy that took 2.19 extra minutes per trip.** Across 13 six-stop cases, minimizing mean cost reduced the average bill by USD 3.35 compared with the fastest tour. The risk-aware strategy performed best on the most expensive days.

## A missed deadline in the first case

A driver leaves HJ for six customers. The fastest order starts with HA and UI and visits TR fourth. Under normal traffic, the driver finishes at TR after 47.27 minutes, missing its hypothetical deadline by 1.92 minutes. The risk-aware order visits UI first, then HA and TR. This leaves 0.47 minutes to spare at TR.

![The two sequences at the six selected customers](delivery_results/tours.png)

Both tours return to HJ. The figure shows visit order using anonymized coordinates. Over 5,000 simulated test days, the second tour cost USD 2.48 less per trip on average. Its average cost in the worst tenth rose from USD 74.44 to USD 77.45. The overall benefit of risk weighting varies by route.

## Design

We used the 13 training examples in the [Amazon Last Mile Routing Research Challenge](https://registry.opendata.aws/amazon-last-mile-challenges/) model-apply folder. We sampled six customers without replacement from each route and evaluated all 720 orders. We used the supplied directional travel averages and summed planned package service times at each stop.

For these shorter tours we assigned deadlines equal to direct travel plus planned service plus 15 extra minutes for the first two sampled stops and 35 for the rest. A stop counted as on time if service finished by its deadline. The assumed cost was USD 0.50 per minute including the return drive plus USD 8 per late stop.

Each simulated day applied a driving multiplier of 0.9, 1.0 or 1.3 to the whole trip with probabilities of 30%, 60% and 10%. Each stop independently had a 10% chance of an additional four minutes of service. The four methods minimized planned time, normal-day cost, mean simulated cost, or a weighted average of mean cost (70%) and 90% CVaR (30%).

We used 500 planning days and 5,000 independent test days per case. Each method faced the same test days within a case. All cases have equal weight. We computed VaR and CVaR within each case before averaging. VaR is the 90th percentile of the bill and CVaR is the average bill in the costliest tenth of days.

## What the four methods achieved

| Method | Round trip (min) | On time | Mean USD | VaR 90 | CVaR 90 |
|---|---:|---:|---:|---:|---:|
| Fastest | **98.40** | 81.12% | 58.26 | 73.94 | 84.96 |
| Normal day | 100.13 | 89.02% | 55.34 | 75.96 | 85.88 |
| Mean cost | 100.59 | **90.39%** | **54.91** | 74.85 | 84.59 |
| Risk-aware | 100.21 | 88.06% | 55.84 | **70.04** | **79.84** |

The normal-day rule already saved USD 2.93 per trip by accounting for deadlines. Planning for mean cost under uncertainty saved a further USD 0.43. Giving extra weight to bad days raised the average bill by USD 0.93 relative to the mean-cost strategy and reduced the worst-tenth bill by USD 4.76. Differences use unrounded data.

![Savings vary across the 13 cases](delivery_results/savings.png)

Compared with the fastest order, the risk-aware rule was cheaper on average in eight cases, tied in four and cost more in one. With no late fee, the fastest orders cost least. Holding the chosen orders fixed, the risk-aware strategy used about 1.81 extra minutes to avoid 0.42 late stops per trip. The break-even fee was USD 2.17 per late stop. Reoptimizing at different prices could change that threshold.

## Limits

The sample is small and each tour covers a subset of the original stops. Prices, deadlines, delays and traffic patterns are hypothetical. The results describe this model and cannot establish actual savings for a carrier. Repeating the experiment with new stop samples and independently observed delays would test how well these findings generalize.

[Notebook](risk_aware_delivery_optimization.ipynb) · [Case results](delivery_results/cases.csv) · [Fee sensitivity](delivery_results/sensitivity.csv) · [Source and license](README.md#data-and-attribution)
