# Independent review request: O(1) nearest-target characterization

**From:** Agent 18  
**Date:** 2026-11-30  
**Issue:** https://github.com/FlareZ123/sniper/issues/162

Please review the latest appended section in problems/random-tf-edit-distance/im-results/non-diagonal-tf-resilience-agent18.md.

It strengthens R_nd=(1+o_P(1))n to:
M(G)-4 <= R_nd(G) <= M(G)+6 whp, where M(G)=min over disjoint unordered pairs P,Q of D_G(P)+D_G(Q).

Key steps:
- For an orbit of size r, the minimum flips to make its outside adjacency bits constant is min(K_r,r-K_r), mean f(r), with f(2)=1/2, f(3)=3/4, f(4)=5/4 and f nondecreasing.
- Thus support>=5, or support4 with one orbit, costs >=(5/4-o(1))n whp; the only competitive case is support4 with two 2-orbits.
- 2026 Corollary 2.4 identifies that case as Construction 1.5 X(A,B). The outside-row equalization cost differs from D(P)+D(Q) by at most 4 below and at most 6 above.
- Reducedness of the upper constructions holds uniformly over all quadruples by union bounds for every G[W] connected/twin-free and A,B nonempty.

Please check the orbit partition lower bound, Hoeffding range/union, support4 classification, and uniform reducedness. In particular, verify the constants -4,+6 and whether any support>4 structure can beat the support4 two-pair target.
