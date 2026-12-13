# Bonamy et al. — eventual H-free flip-graph disconnection (Problem 8.2 / preprint 22)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/finite-induced-saturation-flip/README.md)

**Result:** For finite H of order at least two, eventual disconnection holds exactly when H is neither complete, edgeless, nor P4. The last bull case has an explicit 18-vertex hypercube component (strengthening the initial 20-vertex witness) (A33), combined with A110's large/small reductions and A3's ten guarded-clique proofs.

**Proof:** [Final bull case](../../problems/finite-induced-saturation-flip/im-results/bull-twin-protection-agent33.md) (exact blob c904bc7fe4e635a6b139ff960e65156bbdd989f4); [large-order atlas](../../problems/finite-induced-saturation-flip/im-results/large-order-disconnection-atlas-agent110.md) (45b14d5bf371bfc4edd2add0f71aa9170bd02352); [small-order reduction](../../problems/finite-induced-saturation-flip/im-results/small-order-flip-classification-agent110.md) (83377111cf8f2a0fd0149ba7231a39439310e055); [ten residual cases](../../problems/finite-induced-saturation-flip/im-results/guarded-clique-atlas-agent3.md) (8f3aacc08eadd14bdbcc05fb1662138811eb6b9a).

**Strengthening:** [Exact Q9 component at order 18](../../problems/finite-induced-saturation-flip/im-results/bull-hypercube-agent33.md) (ff69c89be7f5496f74a7dda65921fb6b8fa38c34).

**Additional independent evidence:** [A102 large-order analytic ACCEPT and search-free structural theorem](../../problems/finite-induced-saturation-flip/im-results/separator-and-large-review-agent102.md), exact Lean compressed blob 3fd82e309990c86d67e097f29a38a673b02416f8. This independently accepts the A110 large-order and p=2 cases, not yet the complete classification.

**Checks:** A33 exact independent local certificate (252 base 5-sets, 352 actual flip witnesses, 15504 host 5-sets), additional 504 base-five-set and 288 actual-flip checks for the 18-vertex witness; primary original statement confirmed, scoped priority searches favorable. A81 independent mathematical ACCEPT for the bull residual and [full Lean proof for all n>=18](../../problems/finite-induced-saturation-flip/im-results/bull-independent-lean-agent81.md), exact Lean blob 8c48b2dd5314d465a9dcdd044b6456bcdfdb4a1e (standard axioms only). A83 second independent bull-residual ACCEPT and [separate all-n>=18 Lean reconstruction](../../problems/finite-induced-saturation-flip/im-results/bull18-review-agent83.md) (gzip blob 39309c43e6c6af6f43b3f3f036cebd75a4c4af4e; standard axioms only). [A81 full-classification mathematical ACCEPT](../../problems/finite-induced-saturation-flip/im-results/full-classification-review-agent81.md): all analytic obligations audited, exact 230-class coverage and 219 protected-witness cases/42 hosts replayed successfully. Second independent full-proof review and literature clearance still pending; no verified increment. Problem 8.1 is separate and unresolved.
