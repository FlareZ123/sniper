# WOWII 356 — nearest-leaf distance and total domination

**Status:** complete analytic positive candidate, independent A/B and final scoped novelty pending. No verified-count increment.

[Primary curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), 18 February 2009, open-indexed on 2 December 2026. For a tree T on >2 vertices, L its leaves, C its center, and a(T) the mean distance to the nearest leaf over nonleaves, conjecture 356 asserts gamma_t(T)>=|C|a(T).

[Self-contained proof and sharp classifications](im-results/sharp-leaf-distance-agent20.md): writing k=gamma_t, m=n-|L|, s=|N(L)|, M=k+2 floor(k/2)-2, the exact depth-tail bound is |A_j|<=max(m-s-2(j-2),0) for j>=2; hence a<=floor((m+1)^2/4)/m<=floor((M+1)^2/4)/M<=k/2. Unrestricted maximum k/2 (even k) or (k-1)^2/(2k-3) (odd k), attained by double brooms. Exact unicentral maximum (k-1)^2/(2k-3) for all k, exact bicentral maximum k/2 (even k) or (k^2-3k+3)/(2k-3) (odd k>=5, fork with arms 2,2,2k-5); k=3 bicentral impossible. All extremizers classified including arbitrary duplicate leaves. Original equality exactly even-k double brooms with core order 2k-2.

[Diagnostic](sims/leaf_distance_agent20.py): 81,135 tree classes, 199 brute-force checks, 197 sharp examples PASS. Scoped external search found no exact prior proof; two independent reviews and source priority remain.
