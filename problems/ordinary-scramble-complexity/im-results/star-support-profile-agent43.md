# Exact support profiles and regular-quotient bounds for heavy star-port scrambles

Agent 43, 1 December 2026. **Candidate partial theorem** for Connor–DiSilvio–Kononova–Morrison–Singal, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Strengthens the [weighted near-critical cut reduction and eventual affine theorem](heavy-star-scaling-agent43.md) to all weights. The unrestricted FPT question remains open.

## 1. Exact support profiles

Let R be a finite connected simple graph on n>=2 vertices. Give each edge e an integer weight w_e>=1. Let G_M(R,w) have a center x_v and one distinct port per incident weighted edge occurrence at every v in R; each port has M parallel links to its center, and each e=uv has w_e matching links joining its designated ports in the two bags. Every cut splitting a bag has capacity at least M. Write w(F)=sum_{e in F}w_e and Delta_w=max_v sum_{e incident to v}w_e.

For any upward-closed family U of connected vertex sets of R of cardinality at least two (upward closure among connected sets), let E(U) be all nonempty connected vertex sets of G whose bag supports belong to U. Put

* F(U)={uv in E(R): {u,v} belongs to U};
* L={e: w_e=1};
* for D subset V(R) and J subset L\F(U), let H=R-(F(U) union J). For every connected component C of H-D, form its closed neighborhood N_H[C] in H;
* h_L(U) is the minimum |D|+|J| such that none of these neighborhoods belongs to U.

The minimum exists (D=V(R)). In the all-heavy case L is empty: write h(U), independent of every weight. Let

    c_w(U) = min{ w(delta_R(S)) : some A,B in U satisfy A subset S, B subset V(R)\S },

with empty minimum infinity, and define

    Phi_w(R) = max{ Delta_w+1, max_U min(w(F(U))+h_L(U), c_w(U)) }.

**Theorem 1.** The hitting number of E(U) is exactly w(F(U))+h_L(U), even for arbitrary M>=1. For arbitrary M>=1,

    min(M,Phi_w(R)) <= sn(G_M(R,w)) <= Phi_w(R).

Equality holds whenever M>=Phi_w(R). The exact decision at a prescribed threshold k needs only M>=k. When all weights are at least two, only center deletions, not further bundle deletions, are needed in the residual test. Unit bundles are the only possible exceptions.

### Proof of hitting formula

Every one of the w(F) disjoint matching port-pairs over F is an egg. Any hitter deletes at least one endpoint of each; these required port deletions are disjoint from all center deletions and from the ports of all other bundles. Therefore every hitter destroys every bundle of F.

Compress an arbitrary deletion into the set D of deleted centers and the set of entirely destroyed outside bundles. Partial destruction of a bundle with a surviving matching link does not change the possible non-singleton supports of components: if both centers survive the link joins them, if exactly one survives it supplies access to the other bag, and if neither survives it is an isolated pair. For a graph H of surviving quotient links, the non-singleton component supports are precisely the closed neighborhoods N_H[C] of components C of H-D with neighborhood size at least two, plus the surviving pair edges whose centers are both deleted. A whole component contains an egg exactly when its support is in U: necessity is upward closure, sufficiency is the component itself. In particular no remaining isolated pair can be eligible because every edge in F was destroyed.

Now restore any destroyed outside bundle e=uv of weight at least two and instead delete both x_u,x_v. This costs at most two, no more than the weight of the restored bundle. Apply this to all such bundles. First deleting additional centers cannot create a new egg; the restored links, with both endpoint centers absent, are isolated pairs on edges outside F. Thus restoring them cannot create an egg either. The only destroyed outside bundles still needed are unit-weight edges, a subset J of L\F. The transformed state has |D|+|J| no larger than the original cost after the mandatory w(F) port deletions, and has no neighborhood in U. This proves the lower bound on every hitter.

Conversely, realize any D,J attaining h_L by deleting the corresponding centers and one port on every matching occurrence of F union J. Its component neighborhoods are all incompatible, and its remaining isolated pair edges are outside F. Hence it hits E(U), at cost w(F)+h_L. This proves the exact formula.

### Proof of scramble formula

The singleton eggs in one largest bag yield order at least min(M,Delta_w+1). For E(U), the exact hitting number was just proved; every whole-bag egg-cut has minimum capacity c_w(U), and every other cut has capacity >=M. Thus choosing a maximizer yields the stated lower bound.

For the upper bound, suppose a scramble has order k>Delta_w+1. Every singleton bag has fewer than k vertices and boundary capacity <k, so no egg is wholly in one bag: such an egg would force every egg to meet that bag, giving a hitter smaller than k. Project its eggs to connected supports and take their upward closure U. Any whole-bag cut separating two supports in U separates two of the original projected supports, so c_w(U)>=k. E(U) contains all original eggs, so its hitting number is at least k. The hitting formula yields Phi_w>=k. This upper argument uses only whole-bag cuts and holds for every M. Combining proves the theorem.

**Equivalent orientation algorithm.** If k>Delta_w+1 and M>=k, orient each cut of capacity <k toward one allowed shore; singleton shores are forbidden. Let U consist of connected supports of size>=2 meeting every allowed shore. F is the exact set of compatible pair edges. The threshold is YES iff some such orientation satisfies w(F)+h_L(U)>=k. In any order-k scramble a cheap cut has a unique side containing a whole egg: if both sides contain one, it is an egg-cut, while if neither does, one endpoint per crossing matching occurrence hits every egg. Every egg must meet its allowed side. Conversely E(U) has no cheap egg-cut and the hitting formula applies. For all-heavy bundles this entirely eliminates the previous extra-bundle deletion search, without any condition that weights exceed n. It does not eliminate the orientation search.

## 2. Uniform scaling at every multiplicity

Fix a connected base multigraph R0, combine its parallel edge occurrences into weights a_e on its underlying simple graph R, and put w_e=p a_e with integer p>=2. Let Delta=Delta_a. For each U define f=a(F(U)), c=c_a(U), h=h(U). The theorem gives the exact formula, at sufficiently large M,

    S(p)=max{p Delta+1, max_U min(p f+h,p c)}.

It is enough to keep the largest h for each pair (f,c); if R0 has m occurrences there are at most (m+1)(m+2) such pairs including c=infinity. The formula is exact even in the pre-asymptotic region p<=n. In particular S(p) is nondecreasing and S(p)/p is nonincreasing for integers p>=2, since this is true term by term after division. The slope C=max(Delta,max_U min(f,c)) is the previous edge-pair compatibility clique coefficient: a compatible clique F with threshold c' gives an upward family generated by its pairs whose f>=c' and c>=c', and any U with min(f,c)>=c' supplies c' compatible pair occurrences. (Incident pairs of parallel occurrences are mutually compatible.) The largest bag coefficient is already covered by its incident-edge clique.

Write H=max({0} union {1 if Delta=C} union {h : f=C and c>C}). Then S(p)=pC+H for all p>n, recovering the prior theorem. More precisely, for a profile with f<C and c>C the excess above pC is min(h-p(C-f),p(c-C)), with infinity interpreted naturally. All other profiles contribute at most pC+H. A sufficient onset bound is any p>=2 with p(C-f)>=max(0,h-H) for every profile f<C,c>C, and (if H>0 and not furnished by the largest bag) p(c-C)>=H for at least one profile f=C,h=H,c>C. When H=0, a profile attaining C already provides pC. This gives a profile-specific onset bound rather than the universal p>n. The formula also gives a finite piecewise-affine representation for independently varying integer weights >=2; each cut term is a linear form in the weights, and h does not vary in that orthant.

## 3. Sharper local upper bound and exact moderate-multiplicity regimes

Suppose now R is simple with maximum degree d>=3, p>=2 uniform. **Theorem 2.** For every M>=1,

    sn(G_M(R,p)) <= max(n, p(2d-2), pd+d).

Thus if p(d-2)>=d (p>=3 for d=3, p>=2 for d>=4),

    sn(G_M(R,p)) <= max(n,p(2d-2)).

This improves the previous upper bound max(n,pd+1,p(2d-1)) and can remove the p>n condition for exact scaling.

### Proof of Theorem 2

If a scramble had order k larger than the displayed first maximum, no egg would be wholly in one bag. Let F be the exact two-bag supports of its eggs, necessarily edges. Every adjacent-pair shore has capacity at most p(2d-2)<k, so for each e in F every egg meets its endpoint pair. Hence F is intersecting. If F is empty, the n centers hit every egg. Otherwise an intersecting edge family is a star or the three edges of a triangle.

Destroy all p|F| matching links over F by distinct port deletions. If F is a star with r<=d-1 edges centered at u, choose uv in F. In R-F delete the centers of u,v and all their remaining neighbors, at most 2+(d-r)+(d-1)=2d+1-r centers. Every component meeting either u or v is then supported on at most two bags, and no such component contains an egg (its pair, if any, is outside F). All eggs must meet {u,v}. The hitter costs at most pr+2d+1-r<=pd+d for p>=2. If r=d, u is isolated after the matching-link deletions; it needs no center deletion. Delete v and its at most d-1 remaining neighbors, giving cost <=pd+d.

If F is a triangle and d>=4, use the same local deletion around one triangle edge after all three F bundles have been destroyed: at most 2d-2 centers, giving 3p+2d-2<=pd+d. If d=3, delete only the outside neighbor centers of its three vertices (at most three). Each surviving component meets at most one triangle bag, but an egg meeting all three F pairs must meet at least two. Cost <=3p+3=pd+d. In every case this contradicts k. No assumption on M was used.

### Exactness via two mincut quantities

Let mu be the minimum base cut separating two whole edges (infinity if impossible), and let chi be the minimum base cut separating two whole closed vertex neighborhoods N_R[u], N_R[v] (again infinity if impossible). Each is computable by ordinary pairwise mincuts contracting the two disjoint terminal sets; overlapping sets need not be tested.

All p|E(R)| matching port-pairs form a disjoint scramble of order at least min(M,p|E(R)|,p mu). Also choose one star egg per vertex, using its center and one matching port-pair on every incident edge. Because p>=2, choose different copies at the two endpoints of every base edge. The n resulting eggs are vertex-disjoint, have supports N_R[v], and give order at least min(M,n,p chi). Thus, under p(d-2)>=d, |E(R)|>=2d-2 and mu>=2d-2, the exact value is

    S(p)=max(n,p(2d-2))

whenever either n<=p(2d-2) or n<=p chi, with M>=the displayed value. The first regime alone gives exact p(2d-2) from p>=ceil(n/(2d-2)) rather than p>n for every such graph. The second regime is genuinely center-dominated when p(2d-2)<n<=p chi.

For the d-dimensional hypercube Q_d (d>=4), the elementary edge-isoperimetric inequality |delta(S)|>=s(d-log_2 s), s=|S|<=2^(d-1), follows by induction from e(S)<=s log_2(s)/2: split into the two (d-1)-cubes, bound cross edges by min(s_0,s_1), and use binary entropy H_2(x)>=2 min(x,1-x) by concavity. The function s(d-log_2 s) is concave in s, so its minimum over 2<=s<=2^(d-1) is at an endpoint, at least 2d-2. Hence mu>=2d-2. Two separated closed neighborhoods require both shores to have size>=d+1. The same concavity gives

    chi >= B_d := min((d+1)(d-log_2(d+1)),2^(d-1)).

Consequently for every integer p>=2 satisfying p B_d>=2^d, the exact value on the heavy star-port hypercube is max(2^d,p(2d-2)), at M at least that value. In particular the onset of the p(2d-2) regime is p>=ceil(2^d/(2d-2)); and for dimensions where the center-dominated interval contains integers, the n term is exact already at p of order 2^d/d^2. The statement only uses an elementary lower bound on chi, not an asserted exact hypercube isoperimetric profile.

## 4. Reproduction, priority, scope

The [independent compressed deletion checker](../sims/star-support-profile-agent43.py) enumerates all center and bundle deletion states without assuming that outside bundle deletions can be replaced. It compares minimum cost with the new fixed-F, center-only formula. Local Python/NetworkX graph atlas run (seed 4312026): 90 connected graphs, 26,849 upward-closed or orientation-induced families, 80,547 exact full-deletion/formula comparisons at uniform and nonuniform heavy weights, 6,783 exact local-hitter bound checks, all PASS. The tests corroborate the proof rather than replace it. The checker enumerates all orientations for n<=5 at each cutoff from maximum degree onward, plus arbitrary upward families and all intersecting pair families; n=6 tests are bounded to at most eight edges. It does not claim exhaustive verification on larger graphs.

Scoped search 1 December 2026 for scramble number, weighted star-port expansion and restricted/isoperimetric edge connectivity found the standard scramble literature and distinct restricted-edge-connectivity literature (e.g. Hamidoune–Lladó–Serra–Tindell, SIAM J. Discrete Math., DOI 10.1137/S089548019630635X). The cut inequalities themselves are classical; the new part is the exact deletion replacement, all-multiplicity profile and local upper bound in this star-port graph class. No direct prior match located; stronger novelty review and independent mathematical review remain necessary. These are structural candidate partial results, not a resolution of unrestricted ordinary-scramble fixed-parameter tractability, and do not increment the verified complete-solution count.
