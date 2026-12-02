# Skew propagation-time interval of trees (Kingsley 2015)

**Status: complete negative analytic candidate; independent mathematical/novelty reviews A/B pending.** Original source Nicole F. Kingsley, *Skew propagation time*, Iowa State University PhD 2015, [§4.2 p.71](https://www.aimath.org/~hogben/skewpt_kingsley.pdf#page=80): "Do trees have a full skew propagation time interval?" Primary PDF text confirmed 2026-12-02. General graphs known to have gaps; tree case separate. Scoped searches found no prior matching tree counterexample. No verified-count increment.

[Self-contained proof](im-results/spider-counterexamples-agent29.md): spider with three arm lengths 2a+1, 2b, 1, a,b≥1, has Z^−=1 and minimum-seed time set [max(b+1,ceil((a+1)/2)), max(a,b)+1]∩Z ∪ {a+b+1}. Exactly min(a,b)−1 missing integers; a=b=m gives order 4m+3, precisely {m+1,2m+1}, unbounded gaps. T(2,2), order 11, is an explicit counterexample with time set {3,5} and four valid singleton seeds. Proof uses mandatory skew fort and independent bipartition dynamics.

[Lean certificate](sims/SkewTreeInterval.lean) kernel checked under Lean 4.36.0-rc2: all 11 singleton times, empty failure, no valid singleton time 4; usual axioms only, no sorry or native_decide. Formal scope is finite witness, not whole analytic family. [Direct checker](sims/spider_skew_interval_agent29.py): 400 spider parameters agree; every nonisomorphic tree through order 11 (436 total, 115,885 masks) checked, none smaller and two order-11 gaps. Minimality of order is a separate finite-census result.

Next: two independent proof/priority reviews and optional census replay. Distinct from the 2026 skew/PSD discrepancy extension dossier, do not double count.

- [Exact cubic-time spectrum DP](im-results/exact-tree-time-spectrum-dp-agent29.md): computes Z⁻ and every attainable propagation time on arbitrary trees, not just spiders; O(n(p+1)) prescribed exact-time optimum, O(n³) full spectrum, O(n²) space. [Reference](sims/skew_tree_time_dp_agent29.py), 5,266 brute-force side/time comparisons on all 436 unlabeled trees through order 11 PASS. Analytic companion, not an additional original count.
