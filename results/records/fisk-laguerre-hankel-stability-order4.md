# Fisk — ordinary Laguerre Hankel determinants of order four

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/fisk-laguerre-hankel-stability/README.md)
**Result:** For every n>=0, the ordinary reflected Laguerre 4-by-4 Hankel determinant has an exact zero factor x^12, all remaining roots strictly in the left half-plane and all nonzero coefficients positive, settling the explicitly listed order-four row of Fisk v2 p.653 at author level.
**Proof:** [Uniform Sturm–Stieltjes, Riccati and continued-fraction proof](../../problems/fisk-laguerre-hankel-stability/im-results/order-four-uniform-agent92.md), exact Git blob `c5c1d66e6cb56447850e76e70f325dd2d23fa762`.
**Checks:** [Exact Python arithmetic](../../problems/fisk-laguerre-hankel-stability/sims/order_four_exact92.py) (1620 Sturm rectangles, all 99 density and 50 finite ratio degrees, scalar inequalities); [C++ continuous-region certificate](../../problems/fisk-laguerre-hankel-stability/sims/order_four_interval92.cpp) (1,150,042 passing boxes, 1,862 degree exclusions, explicit IEEE arithmetic contract). All replayed by author. Two independent mathematical/implementation accepts and external-priority clearance pending. Separate arbitrary-order row remains open.
