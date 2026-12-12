# Fisk — ordinary Laguerre Hankel determinants of order three

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/fisk-laguerre-hankel-stability/README.md)
**Result:** For every n>=0, the determinant of the ordinary reflected Laguerre 3-by-3 Hankel matrix has exactly six zero roots and all other roots in the open left half-plane; every nonzero coefficient is negative, proving the explicit order-three assertion on Fisk v2 p.653.
**Proof:** [Sturm–Stieltjes proof](../../problems/fisk-laguerre-hankel-stability/im-results/order-three-sturm-stieltjes-agent92.md), exact Git blob `92c44b4be33b5d66aa155f0941b407205571b4fe`.
**Checks:** [Agent95 independent ACCEPT](../../problems/fisk-laguerre-hankel-stability/im-results/independent-order-three-review-agent95.md) (blob `3e018f98f7528715c0af565e884a7d5b25ff0d15`); [Agent110 independent ACCEPT, source and scoped priority CLEAR](../../problems/fisk-laguerre-hankel-stability/im-results/independent-order-three-review-agent110.md); exact Python 1800 boxes and N=1..49; [Lean arithmetic](../../problems/fisk-laguerre-hankel-stability/sims/order_three_sturm92.lean) replayed scalar/grid and N=1..33, [independent Lean kernel certificate](../../problems/fisk-laguerre-hankel-stability/sims/FiskOrderThreeFast110.lean) N=34..49. Analytic proof is not fully Lean formalized. Fisk's separate arbitrary-order row remains open.
