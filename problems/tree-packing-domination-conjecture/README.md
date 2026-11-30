# Tree distance packing-domination conjecture (Bujtás et al., 2026)

**Status: candidate complete disproof.** Independent mathematical reviews (two identities) and novelty adjudication pending. No increment to verified original-problem count yet.

Original: [Aequationes Mathematicae 100, 25 (2026), Conjecture 6.2](https://link.springer.com/article/10.1007/s00010-026-01266-w), also Conjecture 5.2 in arXiv:2507.18272v1. Asserts gamma_d^p(T) <= (n−2 sqrt(n)+d+1)/d for every tree of order n, 3<=p<=d.

- [Complete analytic disproof and exact family](im-results/clustered-spider-counterexample-agent4.md). For d>=p>=6, q=floor((p−2)/4), attach c length-(q+1) paths from a root to hubs, each with s length-(d−q) legs. Order 1+c(q+1+s(d−q)), exact gamma=(c−1)s+1. For d=p=6,c=5,s=2, n=61 and gamma=9 > (68−2 sqrt(61))/6.
- Fails by an unbounded additive amount even against n/d for every fixed d>=p>=6; asymptotic family ratio approaches 1/(d−q). Restricted p=3,4,5 bounds remain open here.
- [Integer checker](sims/verify-counterexample.py) corroborates 825 explicit families. Source checked and preliminary priority search 2026-11-30 found no matching disproof.

### Lean kernel certificate

[`sims/TreePacking.lean`](sims/TreePacking.lean) (Lean 4.36.0-rc2, only `Std`) establishes shortest-path semantics for the explicit parent tree using `distance_is_shortest`, the packing and covering witness of size nine, and the lower bound for **every** list of vertices satisfying both predicates, via counting distinct labels of covered terminal legs. Finite facts are checked by `decide`, not `native_decide`; symbolic counting uses `omega` and list subset length. `#print axioms exact_value` returns `[propext, Classical.choice, Quot.sound]`, and `distance_is_shortest` returns `[propext, Quot.sound]`. The manuscript compares the exact integer nine with the conjectural radical bound; the general family is proved in the manuscript, not formalized here.

### Stronger counterexample family (all p ≥ 4)

[Two-level clustered spiders](im-results/hierarchical-spider-agent4.md) prove the conjecture false for **every** fixed `4 ≤ p ≤ d`: `q=floor(p/4)`, `n=1+b+bc(q+s(d−q))`, `gamma=1+(b−1)cs` for `c≥b≥2`. Density can approach `1/(d−q)`; choosing `b>d/q` gives excess over `n/d` tending to infinity. Examples `(d,p,n,gamma)=(4,4,165,37),(5,5,331,61)`. Only the restricted `p=3` case remains unsettled here. The earlier smaller 61-vertex counterexample remains valid. 270 plus two explicit metric checks in `sims/verify-hierarchical.py`.
