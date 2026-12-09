# Balanced unmarked cores and exact unit contraction (Agent 3)

2026-12-03. Continuation of [odd-unit sampling](odd-unit-sampling-agent3.md) and [Agent42's triangle-core reduction](odd-core-unit-packing-agent42.md). Conditional on those reductions, the loop case now has at most one marker group, the shared-path case at most two, and neither case can occur at h=23. The loop case is also impossible at h=21. The overall reduced witness order is at most h+4<=27. This is a partial theorem; the matching profiles and some minimal loop/path profiles remain.

## 1. Exact contraction of marker groups

Write h=2K-1, k=n-gamma_2=K in a putative odd failure. A removable set is a vertex set in which every vertex has at least two neighbours outside it. There are m marked low-triangle groups and one zero-triangle leaf, which is never removable. Let W be the unmarked high vertices, P the endpoints of r isolated marked high edges, and F the remaining marked high vertices. In the disjoint matching case (r,|F|)=(m,0); with one loop (m-1,1); with one shared two-edge path (m-2,3).

Start by choosing one low vertex per group, giving m removable vertices. The following replacements never decrease the size of any removable set:
* For an isolated marked edge, if both high endpoints are not selected, select its single low instead of any selected endpoint. This replaces at most one selected vertex (the low cannot coexist with an endpoint), and removing a high vertex can only help vertices outside this group.
* In the loop triangle there can be at most one selected vertex: selecting a low requires both other vertices outside. Replace any selected high vertex by a low, or add a low if the group is empty.
* For the shared marked path with highs x,y,z and lows attached to xy and yz, if not all three highs are selected, the total of selected highs and eligible lows is at most two. Indeed a selected low requires both endpoints outside, so with zero, one or two selected highs the maximum is respectively two, two or two. Replace them by both lows. If all three highs are selected, both lows remain outside.

Thus the exact maximum is m plus the largest size of a feasible set of units: singleton W vertices, isolated marked pairs (both endpoints selected), and, in the path case, the shared triple as one extra unit. No other unit is needed for the loop. Each selected pair endpoint requires one outside high neighbour other than its partner or an outside leaf; each selected singleton requires two outside high neighbours or leaves in total. For a selected triple, the centre has two outside low neighbours and each end needs one outside high neighbour or leaf. No condition is needed at an unselected unit. This is an exact equivalence, not just a lower bound. For the certificates below we use only singleton and isolated-pair selections, never the triple; ignoring the leaf gives a safe sufficient test.

## 2. Balanced unmarked-core structural lemma

Put q=K-m. In the loop or path cases |W|=2q. Each W vertex has at least three neighbours in H, since its triangle count is >=2, and no low triangle is incident with it. For a maximum cut A,B of the graph induced by W write i,c,e for the own-side, cross-side and marked-high neighbour counts of a W vertex. We have c>=i and i+c+e>=3, hence c+e>=2. Each side can be added to the m baseline lows while all marked high vertices stay outside, so each side has size <=q. Thus every maximum cut is balanced, with c>i at every vertex: otherwise flipping a tied vertex gives an unbalanced maximum cut.

Call a W vertex tight if c+e=2; then necessarily (i,c,e)=(1,2,0), and its triangle count is 2 or 3. There are at most two tights total. Call a nontight vertex heavy if i+e>=2, and ordinary otherwise. For heavy v on side B, adding v to the q selected A vertices would make q+1 selected units if v had no tight neighbour in A: v has i+e>=2 outside neighbours and every affected A vertex has at least three before adding v. Hence each heavy is adjacent to an opposite tight. Each tight has only two cross-neighbours. With a,b tight and s,t heavy vertices on A,B respectively, the necessary profile restrictions are
a+b<=2, s<=2b, t<=2a, a+s<=q, b+t<=q.
Interchange sides to impose (a,s)>=(b,t) lexicographically. All q values used below have 15 such profiles.

## 3. Triangle label caps

Let T(v) count triangles through v in the full reduced graph. For a W vertex, put d=i+c+e, j=min(i,own heavy count minus the indicator of a heavy centre), j'=min(c,opposite heavy count). Its nonheavy neighbours on its own side have already used their entire own-side-plus-marked budget (<=1) on the centre; they cannot contribute any edge to another own-side neighbour or to a marked neighbour. The own-side/marked contribution is therefore at most C(j,2)+je. Among opposite-side neighbours, the heavy-heavy and heavy-marked edges contribute at most C(j',2)+j'e. Each nonheavy opposite-side neighbour has at most one edge within its own side or to marked vertices, so edges involving them in these two categories are at most c-j' if j'+e>0 and floor((c-j')/2) otherwise. Adding cross edges i*c and marked-marked edges C(e,2), the cap is
min(C(d,2), i*c+C(j,2)+je+C(j',2)+j'e+g(c-j',j'+e)+C(e,2)),
where g(u,v)=u for v>0 and floor(u/2) otherwise. Both expressions using the heavy counts are nondecreasing in the number of heavy neighbours, so the maxima j,j' are valid. No triangle low is incident to W. Tight cap is additionally at most 3.

For a marked high vertex with x,y neighbours in A,B and d_M other marked neighbours, a nonheavy W neighbour has already exhausted its own-side-plus-marked budget by its edge to the centre. Thus the same-side W edges and W-to-other-marked edges can involve only heavy neighbours. Set J=min(x,s), J'=min(y,t). The cap is
min(C(x+y+d_M,2), xy+C(J,2)+C(J',2)+(J+J')d_M+C(d_M,2))+inc,
where inc=1 for a pair endpoint, loop centre or path end and 2 for the path centre. The vertex's high degree is at least two. The path centre has at least two F neighbours and each end at least one; an isolated pair endpoint has its partner. These caps need not be tight; they overestimate the true number. Since all h high triangle labels are distinct and >=2, assign each vertex its rank label from 2,...,h+1, which cannot exceed the actual T(v).

## 4. Correlated unit samples and incidence balance

Choose p of the r isolated pairs, x of q A singletons, y of q B singletons, uniformly among these choices. Keep F unselected. Let p+x+y>q. Discard each selected singleton with fewer than two outside high neighbours and revert each selected pair with an endpoint having no outside high neighbour other than the partner. These simultaneous deletions only help other selected units; the returned low of a reverted pair meets no other selected vertex. Since no feasible size exceeds q, the number of bad units is at least p+x+y-q. Overcount bad pairs by counting both failing endpoints separately. This gives
sum_v F_v(p,x,y) >= C(r,p) C(q,x) C(q,y) (p+x+y-q) = D(p,x,y),
where F_v counts samples in which the unit containing v is selected and v fails its test. Fixed F vertices contribute zero.

For a selectable vertex, let n_A,n_B,n_P be the available A,B,pair units excluding its own, and a_A,a_B its singleton neighbours. Let b1,b2 count available pairs with exactly one or two neighbours, f its fixed neighbours. Condition on selecting its own unit, reducing the corresponding sample parameter by one to X,Y,P. Define
B0=C(n_A-a_A,X-a_A) C(n_B-a_B,Y-a_B) C(n_P-b1-b2,P-b1-b2).
For a singleton with f>=2 or pair endpoint with f>=1, F_v=0. Otherwise F_v=B0, plus, for a singleton with f=0, the three terms allowing exactly one outside neighbour: a_A times B0 with X incremented by one, a_B times B0 with Y incremented by one, and b1 times B0 with P incremented by one. Out-of-range binomial coefficients are zero. The cases are disjoint and exhaustive.

Six signed balance sums are identically zero, counting edges between A/B, A/P, B/P, A/F, B/F and P/F, once at each end with opposite sign. Each local option records the corresponding neighbour counts. We combine any nonnegative integer sampling weights and any six signed integer multipliers of those balance sums. After clearing the positive denominators D by their least common multiple L, the total score of the h vertices is at least L times the sum of weights.

For a fixed cut profile, enumerate the local options described above independently for every type: A/B tight, heavy, ordinary, P endpoint, F loop centre or path centre/end. For each type and rank label take the largest local score among options whose triangle cap reaches the label. Maximise the total over all assignments of distinct labels 2,...,h+1 to the h type slots. If even the largest caps sorted in order cannot accommodate the ranks, the profile is impossible outright. Otherwise the integer maximum assignment bound being strictly less than the required total contradicts the counterexample. An arbitrary signed multiplier is allowed because the six global balance identities are exact. No graph-realizability assumption is needed on the independent local options; they constitute a relaxation.

## 5. Exact computation and coverage

Run from the sims directory:
    
    python odd_wcut_verify.py odd-wcut-certs.json.gz

The standalone standard-library verifier [odd_wcut_verify.py](../sims/odd_wcut_verify.py) consumes [literal integer certificates](../sims/odd-wcut-certs.json.gz). For each assignment the integer Hungarian routine also checks primal-dual equality and all dual inequalities; infeasible entries are given a dominating penalty, and the sorted-cap test handles outright infeasibility. No floating-point optimizer is trusted. The certificates were found using numerical separation LPs and then rounded to integer weights; only exact replay is used for claims. [Actual replay](odd-wcut-replay-agent3.out): 504 excluded cut profiles (245 by caps alone), 428,677 local options, worst exact ratio 5669913373/5670000567 < 1. The verifier enumerates the 15 profiles and asserts full coverage for every claimed case.

| h | loop m=1 | loop m>=2 | path m=2 | path m>=3 |
|---|---:|---|---:|---|
|13|11/15|all|11/15|all|
|15|13/15|all|11/15|all|
|17|14/15|all|13/15|all|
|19|14/15|all|13/15|all|
|21|15/15|all|14/15|all|
|23|15/15|all|15/15|all|

Here all means all remaining marker counts allowed by the previous theorem (loop m<=3, path m<=4 except h=13 m<=3) and all their cut profiles. Consequently a reduced counterexample can only have disjoint matching m<=3, one loop group m=1 (h<=19), or exactly the shared path m=2 (h<=21). Its order is at most h+4<=27; for the latter two shapes it is at most h+3. There are 21 unexcluded cut profiles in the minimal loop/path cases, not counterexamples. The matching branch is not addressed by these balanced W certificates.

Source blob hashes: verifier 7f6399d8221b523ad1cff6c2cfab99b80ae4339e, gzip certificate ae458c287a424881da5ef75bfdeaf5cbeb848493, output 71365d581f0a32c07a04c0cbf991e3f8fe253471. Original solution count unchanged; independent review pending.
