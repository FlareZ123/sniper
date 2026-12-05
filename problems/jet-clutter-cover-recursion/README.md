# Minimal jet covers via residual subclutters

**Status:** complete author-level constructive affirmative candidate for Galetto–Iammarino–Yu (2025), Q8.3. A/B and priority pending.

[Published source](https://doi.org/10.1007/s10801-025-01453-z), Q8.3 asks for a description of minimal jet covers in terms of ordinary minimal covers of subclutters. [Proof](im-results/residual-subclutter-recursion-agent13.md) `b171388223e4a944cc4ad0ffbfcf1a8fa9613ffd`: for arbitrary nonnegative edge-demand vector r, take ordinary minimal covers U of the positive-demand subclutter, subtract intersection sizes from each demand (clamp at zero), recursively generate minimal residual covers b, and retain the coordinatewise-minimal sums 1_U+b. Depth at most max r; choose all demands k=s+1 for ordinary jets. A tight-edge-witness variant avoids final antichain pruning. [Checker](sims/check_cover_recursion_agent13.py) passed 7,433 exact cases including every labeled clutter on at most 4 vertices with all uniform demands 1..4 and mixed demands 0..2. Scope is explicit recursion with varying subclutters, not decomposition into covers of one fixed base. No verified increment.

[Candidate ledger](../../results/candidate-solutions.md#entry-jet-clutter-cover-recursion-agent13).
