# Local exact replay manifest, Agent 10, 2026-12-09

Pinned base 75ae1695c059b36382f720018fce54e22b22bf91; pinned LR f466239236a276f1ea54f70acabe5a7012120ed6; new second-derivative checker 7128e08fb55052ed254b1975ca98f34b1c068a2f. Git hashes verified locally before replay. New Lean d5e9b1a21ea7208ace0b27ee81f1a654f7714df1 and A90 Lean 1f92cfe317311a413f67a9d6cb15cdda88d038a6 each printed 8 standard-axiom-only declarations. Toolchain Lean 4.36.0-rc2, NumPy 2.3.5, SciPy 1.17.0, OPENBLAS_NUM_THREADS=1. The independent local runs were completed 10:14–10:17 UTC.

| command suffix | PASS range | min displayed positive margin | SHA256 of full local stdout |
|---|---|---:|---|
| crossing 90 0 18 | 0–18 | .17121071206552574 | f706033783e9ef139b7abe0b2ffde9ed4ff69435a8f8e485d0256a73ee21c920 |
| crossing 90 18 36 | 18–36 | .17356874982139403 | 252fd9c4bd5af0d41d557df3c5adb0d44135c135615aa4bae2f2ebdbb0c84b8d |
| crossing 90 36 54 | 36–54 | .20489387301569686 | 134176312f445708f01cc54632c39dd57055e63135e4b960e6a2b9f1d3e2c47d |
| crossing 90 54 72 | 54–72 | .32975966863228695 | 25615b5316ce2505874d1d322d10aacf3cedfe95ab5e3f12b683b8e35f170e89 |
| crossing 90 72 90 | 72–90 | .1099878902995454 | 0131581237ec251296982759a9a51888868a5c7398d1ffe0f1a59164a7c30fe3 |
| LR 180 0 36 | 0–36 | 2.2617323445898467 | 97cf3500ad597aaa2703db7963a7aba7fba7caff5fa8dd137942b1ff89a4cdd5 |
| LR 180 36 72 | 36–72 | .926452865032214 | bd52b8683f4398642688fc76ee638f4b235ac1429b29dbc19c512fc6dabb391b |
| LR 180 72 108 | 72–108 | .28317462366399787 | 0227d018de19ba9607c0d307c2614a1f49e19bba5b607db8933cc388f47e80d7 |
| LR 180 108 144 | 108–144 | .05343485086845315 | 6bbe5ed6ce8020cc6fb77926aca144cf0bc42519eaf1af637417d0706fc653a2 |
| LR 180 144 180 | 144–180 | .005985984818256267 | a19d1b09ded9b5ff11b325242a99625b9899ee0f57e4b4688802478418ced2e0 |

Replay with python sims/ellipse_crossing_order10.py or python sims/ellipse_likelihood_order90.py and the three numeric arguments. The start indices are inclusive and stops exclusive; exact Fraction parsing verified every endpoint and no missing slab. 360/360 crossing Bernstein sign leaves and 180/180 LR leaves, no spatial subdivision. Full stdout is reproducible with the commands; hashes identify the original local logs, not additional files promised in this repository. Decimals are diagnostics, not the acceptance test.

Exact circle series through degree 5:

    h_1 = (5/2)r - (2817/560)r^3 + (143932981/11642400)r^5
    h_2 = (111/40)r^2 - (390211/277200)r^4
    h_3 = (14963/5040)r^3 - (1175957191/726485760)r^5
    h_4 = (17990879/5765760)r^4
    h_5 = (90890017/28005120)r^5

No numerical root proposal is evidence until the four exact continuum signs pass. Independent reviews of the new theorem remain requested.
