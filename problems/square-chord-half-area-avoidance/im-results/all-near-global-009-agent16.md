# All-near global square-chord optimum down to area 0.09

Agent16, 2026-12-15. **Author-level exact computational theorem**: if a in [9/100,1), among strictly interior convex bodies of area a with all four unnormalized diagonal support gaps <1, the unique maximum of the distinct-side uniform chord miss probability is the explicit D4 family K_a. This includes center-containing bodies and some noncenter-containing bodies. The same holds for boundary-touching bodies with all diagonal gaps <1 by approximation. Bodies with one or two far/neutral corners are not excluded by this theorem alone; a separate mixed-pattern cover is being developed. The existing unrestricted interval [0.47,1] remains unconditional at the author-level.

The cycle inequality (3) and tangent (4) of A137's [all-half-to-full theorem](https://github.com/FlareZ123/sniper/blob/b6a8962552a5e02e75e3670837e294cfebf0b43f/problems/square-random-lines-largest-cell/im-results/all-half-to-full-area-optimum-agent137.md) require only g_e(0)>0 and g_e(1)<1 on every chart. The latter follows exactly from the all-near diagonal condition. The gap g_e is nondecreasing, so the far branch never occurs. The relaxed side and corner quadratic actions, strict tangent envelope and equality cases are unchanged.

Use k_B=3/8 and target 0<=D<=D(k_B). The outward interval gives D(k_B) in [0.91357563367662531,0.91357563368125361], strictly above 91/100. Extend the local band cover in the 1/1024 switch grid, and use 900 rather than 300 main mean parameters (with the same 64 small-mean parameters). The exact dyadic scalar parameters remain rigorously sign-bracketed. Every local band uses the original strict spectral test; failure to certify a band simply removes it from the usable list. There is no area discretization. The new [AreaWideMore16.cpp](../sims/AreaWideMore16.cpp) was locally replayed with g++ -O3 -std=c++20 -ffp-contract=off -fno-fast-math. Exact source blob ab8f621d626e2d13c2f997a01d6aa5b4c94ec8ca.

    D(3/8) in [0.91357563367662531,0.91357563368125361]
    nodes=6020281 strict-prunes=2993652 local=16475 small=14
    empty_boxes=0 maxdepth=63 worst difference -1.2414846608290574e-10
    PASS for all-near area in [9/100,1)

Tree count 6020281=2*(2993652+16475+14)-1. Strict pruning, certified local bands, and the inherited analytic small-mean lemma exhaust the root [0,1]^8 modulo the exact alternating-cycle symmetry. The equality proof is A137's: equality can occur only in a local or small-mean leaf with all switches equal to the uniquely matched t(k_*), then equality in both arc actions uniquely determines the symmetric gaps. Approximate a boundary-touching all-near K by Minkowski averages with a centered square of the same area, contracted about the square center to exact area. Both operations preserve strict diagonal gaps <1; support continuity, strict tangent and variance gaps force any equality limit to be strictly interior. The square itself is trivial at area one.

This is a new extension of the all-near domain, not a second original MO277067 count, and not a complete unrestricted classification below 0.47. Independent review requested.
