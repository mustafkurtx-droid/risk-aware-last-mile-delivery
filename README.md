# Risk-Aware Last-Mile Delivery Optimization

Does the fastest planned round trip also cost the least under uncertain traffic? This English-language notebook explores 13 real source routes and tests four decision rules on simulated six-stop tours.

[Notebook with outputs](risk_aware_delivery_optimization.ipynb) · [Short research report](REPORT.md) · [Summary table](delivery_results/summary.csv)

![Average test results for the four methods](delivery_results/comparison.png)

## Reproduce the experiment

Use Python 3.12 with the pinned requirements. Open a terminal in this folder.

### Windows PowerShell

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\Start_Jupyter.cmd
```

### macOS or Linux

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m jupyterlab risk_aware_delivery_optimization.ipynb
```

Use **Shift + Enter** for one cell at a time or **Run → Run All Cells** for the full analysis. Each run downloads three public JSON files (about 5 MB in total) to the notebook folder and refreshes the CSV files and plots under `delivery_results/`. You need internet access and no AWS credentials. The saved notebook includes outputs for offline reading.

## Check your results

- The first draw is HA, TR, LQ, UI, RD and YK. The fastest tour starts at HJ and takes 85.75 planned minutes.
- Each case has 720 possible orders. We use 500 planning scenarios and 5,000 separate test scenarios. The [full table](delivery_results/cases.csv) has 52 rows. The first two stops in each Draw column have the tighter deadline.
- The [first schedule](delivery_results/first_schedule.csv) compares completion times with deadlines. The [fee analysis](delivery_results/sensitivity.csv) holds the selected orders fixed.
- To check the risk objective, set `risk_weight` to zero in Section 4 and rerun the following cells. Mean cost and Risk-aware should select the same orders. Restore the default 0.30 to reproduce the written report.

## Data and attribution

[2021 Amazon Last Mile Routing Research Challenge Dataset](https://registry.opendata.aws/amazon-last-mile-challenges/), accessed 2026-12-28. See the [paper](https://doi.org/10.1287/trsc.2022.1173) by Daniel Merchán, Jatin Arora, Julian Pachon, Karthik Konduri, Matthias Winkenbach, Steven Parks and Joseph Noszek (2022) and the [MIT CAVE field definitions](https://github.com/MIT-CAVE/rc-cli/blob/main/templates/data_structures.md).

The public S3 folder `almrrc2021/almrrc2021-data-training/model_apply_inputs/` supplies the example routes, packages and historical travel averages. We sample stops, convert seconds to minutes, sum planned service times and simulate hypothetical traffic, delays, deadlines and prices.

Copyright Amazon.com, Inc. or its affiliates. The source and derived data are subject to [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). This is a noncommercial educational analysis. Raw files and the local Python environment are excluded from Git.
