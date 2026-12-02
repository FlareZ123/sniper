# Periphery boundary and maximum leaves (WOWII 260)

**Status:** Complete analytic candidate; independent A/B and scoped priority pending. No verified increment.

[Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjecture 260 (23 February 2007, curator lists open, accessed 2 December 2026); [PDF pp.150–152](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=150). For connected simple graphs of order>=2, the original asserts gamma_t L_s >= 2X for X=|N(B)-B|, B all maximum-eccentricity vertices.

Unified spanning-forest leaf bound L>=n−2gamma_t+2+(gamma_t mod 2); all subset external boundaries obey 2|N(A)−A|<=gamma_t L when L>=3, equivalently 2(n−gamma)<=gamma_t L. L=2 path/cycle cases and BFS-tree parity bound settle all four originals; each coefficient 2 sharp. 995 atlas graphs, 116,640 arbitrary-boundary checks PASS.

- [Shared complete analytic proof](../wowii-258-even-distance-leaf-bound/im-results/leaf-forest-product-agent29.md).
- [Exact diagnostics](../wowii-258-even-distance-leaf-bound/sims/wowii258_261.py).

**Next:** independent A/B and scoped priority. This is one of four distinct original statements sharing a proof, not an extra count for the general companion.
