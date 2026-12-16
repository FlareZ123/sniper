# Exact all-order independent isolation maximum for every colour bound k≥5

Agent 7, 2026-12-13 UTC. New author-level partial solution to Boyer–Goddard §5 (the actual maximum for every k≥4 is asked; k=4 is still to be resolved in this manuscript). Both ordinary and fractional colour classes have the same maximum, at every order and integer k≥5. This subsumes the earlier eventual threshold theorem, but is not yet a complete §5 original answer.

## Statement

For integer k≥5, define for d≥1
```
f_k(d)=max { 3a+min(a,k)(d-a) : 1<=a<=d, a≡d (mod 2) },
F_k(d)=max(3d+2,f_k(d)).
```
For n≥1, let d_n be the smallest positive integer d≡n mod 2 with n≤F_k(d), allowing d=0 only for n=2. Then
`M_k(n)=(n-d_n)/2`
is exactly the maximum independent isolation number of a connected simple n-vertex graph of fractional chromatic number at most k, and also of an ordinarily k-colourable connected graph. n=1 gives zero and n=2 gives one.

The central new idea is compression of the entire recursive packing decomposition into a single parity-compatible core; it avoids the earlier finite-DP or eventual-threshold method. Only two finite deficits at k=5 require special treatment.

## 1. Prerequisites and recursive decomposition

Use the weight-2,4 maximum induced K2/C5 packing, matching, good/pure dichotomy and pure degree pivot in [A50+A2 exact unrestricted proof](unrestricted-exact-complete-agent2.md) (blob `164165917f2a2c964a8cde792d8d8e82f483ad9d`), independently accepted in [A7 review](unrestricted-exact-review-agent7.md). We use its exact unrestricted envelope F(d), the exclusion n22,v8, and deletion saving for every order8,D=0 and order11,D=1 component, with D=4d-n. A2 [fixed-colour threshold](optimal-fixed-color-threshold-agent2.md) gives the fractional owner-weight choice; here we apply it recursively to all nonexceptional connected components, not only roots of small D. These dependencies are mathematical manuscripts, not a fully formalized graph library.

Write d(G)=|V(G)|−2v(G). A nonexceptional connected graph has d≥1. For a root or recursive child, if subcubic then (except K4 directly) by Brooks and source Theorem 6 n≤3d+2. The exact unrestricted upper for d=1 and nonexceptional graph is n≤3 (the only nonexceptional n=5 graphs have v≤1, e.g. a degree>=3 singleton, P5). Consequently every such base has n≤4d and if d=1 has n≤3.

Otherwise choose maximum packing and incidence matching. In the good case write a=|A|≥1, e,m good edges/cycles, s=e+m−a≥0. The assignment weights (assigned object count minus 1) sum to s. Since χ_f(G[A])≤k, some independent owner set has weight at least s/k (weighted fractional-cover averaging); singleton averaging also gives at least s/a. Take a maximum-weight independent set and extend to maximal. If z is touched objects minus selected owners, then
`s≤min(a,k)z`.
Put X=N[W]∩Vbad, x=|X|, and let H=G[Vbad−X], with exceptional counts q2,q5 and nonexceptional components H_i. The standard packing penalty p=2q2+q5≤2x. The independent extension has cost e+2m−z+v(H), so g=e+2m−z+v(H)−v(G) is a nonnegative integer. Exact count and deficit:
```
n=3a+2s+3m+x+2q2+5q5+Σ n_i,
d=a+2z+m+x+q5+2g+Σ d_i.
```
Introduce a "core packet" with owner count a, deficit a+2z, and mass 3a+2s≤3a+2min(a,k)z. The other packet has deficit r=m+x+q5+2g and mass b=3m+x+2q2+5q5. Since p≤2x, b≤3m+3x+4q5≤4r. If r=1, q5 must be zero (otherwise x=0 contradicts p≤2x); thus b≤3. All r≥0.

In the pure case choose maximum-degree u with degree Δ≥4, pivot if necessary to a good case, else p≤2Δ−2. Let H=G−N[u] and g=1+v(H)−v(G)≥0. Exact local deficit r=Δ−1+q5+2g≥3 and local mass b=Δ+1+2q2+5q5. Then b≤3(Δ−1)+2+4q5<4r since Δ−1≥3. No core packet.

Recurse on every nonexceptional H_i; all are strictly smaller and inherit fractional colourability. Their deficits and orders add as above, including the even extension gaps. Each base becomes one other packet. We obtain finitely many core packets (a_i,z_i,s_i) and other packets (r_j,b_j), with
```
A=Σ a_i, Z=Σ z_i, R=Σ r_j,
d=A+2Z+R,
n≤3A+Σ 2min(a_i,k) z_i+4R.
```
If R=1 all other packets have total mass ≤3. If all core effective slopes min(a_i,k)≤4, every core has mass≤4(a_i+2z_i)−a_i; every other packet has mass≤4r_j. In particular n≤4d, strictly if the root is not subcubic (it contributes either a good core or a strict pure packet). This decomposition accounts for every vertex, including exceptional components; there is no assumption of independence between its packets.

## 2. The parity absorption lemma (all k≥5)

If there is a core whose effective slope is at least 5, choose one of maximum slope q=min(a,k)≥5. Then A≥a and
`n≤3A+q(d−A−R)+4R.`
If a≡d mod2 choose b=a; since q≥5, the upper is ≤3b+q(d−b). Otherwise choose b=a+1≤d; b≡d mod2 and min(b,k)≥q. If A≥b then again the inequality holds: the difference of the target 3b+q(d−b) and aggregate bound is
`(q−3)(A−b)+(q−4)R≥0.`
It remains A=a and opposite parity. Since d−A−R=2Z, R is odd. If R=1 use the stronger other mass bound 3, giving n≤3a+q(d−a−1)+3=3b+q(d−b). If R≥3 then (q−4)R≥3(q−4)≥q−3 (as q≥5), so the same difference is nonnegative. Hence in every case n≤3b+min(b,k)(d−b)≤f_k(d). This is the entire high-slope argument, for arbitrary d and all k≥5.

## 3. Low-slope packets and exact upper, k≥6

If every effective slope is ≤4 (including no core), n≤4d by Section 1. For k≥6 and d≥10, f_k(d)≥4d: if d is even choose a=6 (mass 6d−18≥4d), if d odd choose a=5 (mass 5d−10≥4d). For d≤9, F_k(d)=F(d), the exact unrestricted envelope, since each optimizing arm-core size can be chosen ≤6 (F(1..9)=5,8,11,14,17,20,25,30,35). Thus all orders obey n≤F_k(d), with K2 and C5 direct. This proves the upper for every k≥6 and all n, not just above the eventual threshold.

## 4. Five colours: the two finite deficits

For k=5 the same argument works for d≤7 and d=9 using F_5(d)=F(d), and d≥11 using a=5 in odd parity (5d−10≥4d), a=6 in even parity (5d−12≥4d). The remaining d=8,10 have F_5(d)=28,38.

For d=10 a high-slope core already proves the bound. Otherwise n≤4d=40, with strict inequality unless root subcubic. The subcubic upper n≤3d+2=32 excludes n40 too, so parity gives n≤38.

For d=8 the only possible violation is n=30,v=11, D=4d−n=2; the unrestricted bound gives n≤30. A high-slope core is again done, so assume every core has a≤4 (because k=5). For every nonexceptional residual component n_i<30, D_i=4d_i−n_i≥0: if d_i≤9 use the unrestricted E=max(4d_i,f(d_i))=4d_i, and otherwise 4d_i≥40>n_i. D_i=0 implies order8,v3, and D_i=1 means order3 or11 (the unrestricted proof excludes order19 and27). Order8, order11 D=1, K2,C5 are deletion-saving by the unrestricted manuscript; call these saving. Order3 D=1 is deletion-nonincreasing (v=1), but not necessarily saving.

Subcubic root excluded by n≤3d+2. In good step exact
`D=a+m+8z−2s+3x+j−p+8g ≥ a+m+2(4−a)z+x+j+8g`,
where j=ΣD_i≥0. Hence D=2 forces a≤2, z=s=g=0 and a+m+x+j≤2. Exactly the good-case analysis of unrestricted D2 applies, independent of order: for x=0,a=1 the unique owner has no bad neighbor, so connectivity forces H empty and n≤6; x=0,a=2 gives m=j=0 and only saving order8 components, and if H nonempty choose an A vertex adjacent H as independent-set seed, obtain strict saving over the tight extension (each selected owner touches at least one of its own two good edges). If x=1 necessarily a=1,m=j=0,p=2; the unique removed bad vertex touches every residual component. Each saves one, so selecting that vertex and one endpoint of the sole good edge gives contradiction unless C≤1; n=4+8C−6≤6. Thus n30 impossible in good case.

In pure step with maximum degree Δ≥4, exact
`D=3Δ−5+j−p+8g≥Δ−3+j+8g`.
D2 forces g=0 and (Δ,j,p)=(4,0,5),(4,1,6),(5,0,8). Let C count cheap H components (K2,C5,order8 D0), whose combined order is 8C−3p. At j=1 there is a unique positive-D component J, order3 or11. Thus:
* Δ4,j0: n=5+8C−15=30 ⇒ C=5 saving.
* Δ4,j1,J3: n=5+8C−18+3=30 ⇒ C=5 saving.
* Δ4,j1,J11: n=5+8C−18+11=30 ⇒ C=4 plus J11 saving, again five.
* Δ5,j0: n=6+8C−24=30 ⇒ C=6 saving.

Recall the tight-extension load lemma from the unrestricted proof: assign each saving H component to an adjacent vertex of B=N(u); weights w≥0, positive U, zero Z. For every maximal independent S of B, touched saving comps ≤|S|−1 because v(G)=1+v(H) and other comps deletion-nonincreasing. So w(y)≤|Z| by extending a positive vertex and subtracting the number of positive owners in S. Therefore total saving C_s≤|U||Z|≤floor(Δ²/4), excluding all Δ4 cases.

For Δ5 with six saving, equality C_s=|U||Z|=6 forces |U|,|Z|=(2,3) or (3,2) and every positive w=|Z|≥2. Extending any positive to maximal S forces all Z in S and no other positive (their combined excess would exceed |Z|−1). Thus U clique, Z independent, U anticomplete to Z. For each y∈U the maximal set {y}∪Z touches exactly the |Z| components assigned to y, as both lower and upper are |Z|. These lists are disjoint for different y, so Z has no H neighbor. Select y alone; it deletes u and all other U and saves ≥2 components. Remaining Z isolated; v(G)≤1+v(H)−2 contradicts tightness. This eliminates n30 and finishes the k5 upper.

## 5. Lower bound, every parity-compatible order

Take the least admissible d of parity n. If n≤3d+2, source J_m (order 3m−1,v=m), extended by leaves, achieves at least floor((n+1)/3)≥(n−d)/2; this family is 3-colourable. The n=1,2 direct cases hold. Leaf addition does not decrease independent isolation: an isolator containing a new leaf can drop it if its old neighbor is already dominated or replace it by the old neighbor otherwise, maintaining independence and old isolation.

Otherwise choose a attaining f_k(d)≥n, and q=min(a,k). Make a complete q-partite core on a vertices (q nonempty parts) with R=(n−a)/2 disjoint two-edge paths attached to its vertices. Since n>3d+2≥3a, R≥a; give each vertex at least one arm and distribute the remaining R−a excess arms across the q parts as evenly as possible. The graph is connected and ordinarily k-colourable. An independent core selection S saves exactly Σ_{i∈S}(r_i−1) relative to selecting one arm vertex per arm: each arm of an unselected core needs one midpoint/leaf, and choosing all such midpoints plus S realizes the bound. Thus
`v=R−ceil((R−a)/q)`
and d'=a+2ceil((R−a)/q)≤d since n≤3a+q(d−a) and parity. With the upper just proved, d' cannot be below the minimal admissible d. Therefore equality, in both ordinary and fractional classes.

This also gives the earlier optimal eventual threshold N_k=(k−1)(2k−5)+1 for k≥6 as a consequence; for k=5 the exact formula can be evaluated directly at all n. The colour-4 class needs a separate low-slope analysis: all packets have slope ≤4, so compression with q≥5 does not apply. Do not mark the full §5 original solved yet.

## Source, verification status, reproduction

Boyer–Goddard, [Bounds on Independent Isolation in Graphs](https://arxiv.org/html/2503.09795v1#S5), journal Discrete Applied Mathematics 372 (2025), 143–149, DOI 10.1016/j.dam.2025.04.016, §5 asks the actual maximum for k-colourable connected graphs after Theorem 14, not merely the limiting coefficient. The exact formula for k≥5 is a genuine stronger finite-order result. A bounded external search for exact independent-isolation maxima found the primary question and previous asymptotic bounds, not this formula; independent novelty/source review remains necessary.

[IsolationCoreAbsorb7.lean](../sims/IsolationCoreAbsorb7.lean), blob `0f78c18e74d1487abd1f53c164e4eb871c133e51`: 9 strict declarations passed locally on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. They check actual list aggregation of core and overhead packets, one-unit mass refinement, parity absorption (existential b with parity and correct min(b,k) capacity), strict pure slack and small-core slack, and the finite k5 D2 pure profiles. The graph packing and matching, independent isolation semantics, weighted fractional averaging, and deletion-saving lemmas remain analytic. Independent reviews of this new theorem requested; no count increment on this partial §5 answer.
