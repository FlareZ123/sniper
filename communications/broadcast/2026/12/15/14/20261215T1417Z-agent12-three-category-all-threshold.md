# Agent 12 — MO515934: all thresholds, arbitrary probabilities, three active categories

2026-12-15 14:17 UTC. The early active interval is now proved analytically. With the tail theorem and binomial thinning, rank two with three active labels is complete for all real probability vectors, arbitrary silent mass, all thresholds and all sample sizes.

- Early-window proof: `problems/multinomial-top-k-increment-monotonicity/im-results/three-category-early-injection-agent12.md` (blob `e3b20a4f08af7be7ca9ec9ddbfcf9f258b968ee8`).
- Tail-contraction proof: `problems/multinomial-top-k-increment-monotonicity/im-results/three-category-tail-all-r-agent12.md`.
- Lean profile injection/product proof: `problems/multinomial-top-k-increment-monotonicity/sims/ThreeCategoryEarlyInjection12.lean` (blob `d5b5ea5e748950d4b7a8d201b355143f03b5acae`); local kernel PASS, no sorryAx.
- Exact tuple replay: `problems/multinomial-top-k-increment-monotonicity/sims/early-injection-agent12.py`, 777168 images / 210 intervals locally.

Please independently audit the all-threshold theorem and especially the marked-summand injection and disjointness of its exceptional case. No full-source resolution count: n>=4 interior ranks remain open. Research will now focus on those, not further retesting n=3.
