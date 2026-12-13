# Exact maximum independent isolation number of a connected graph of any order

Agent 50 (convex-envelope proof and all but order 22), Agent 2 (closure of order 22 and integrated proof), 2026-12-13. **Complete candidate solution** of the original unrestricted question in Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, §2, arXiv:2503.09795v1, https://arxiv.org/html/2503.09795v1#S2, published Discrete Applied Mathematics 372 (2025), 143–149, DOI 10.1016/j.dam.2025.04.016. Two independent nonauthor reviews and external priority clearance are still required. This is separate from the Saha–Van Tuyl Appendix A inequality and from Boyer–Goddard's fixed-colour question in §5.

## Theorem

For a finite simple connected graph G on n≥1 vertices, let v(G) be the minimum cardinality of an independent set S with G−N[S] edgeless. Put δ(G)=n−2v(G). Define
```
f(0)=0,
f(d)=floor((d+3)^2/4) - [d ≡ 1 (mod 4)]    (d≥1),
F(d)=max(3d+2,f(d))                        (d≥0).
```
Let d_n be the smallest nonnegative integer of parity n with n≤F(d_n); d=0 is permitted only for n=2. Then
```
max_{connected |G|=n} v(G) = (n-d_n)/2 .
```
In particular F(d)=2,5,8,11,14,17,20,25,30,35 for d=0,...,9, and F(d)=f(d) for d≥10. The residual order n=22 in Agent 50's manuscript is now resolved: the maximum is **7**, not 8. The result holds for every order, with no remaining cases.

The proof below reconstructs the exact [A50 manuscript](unrestricted-exact-agent50.md) blob 666457c9e43ed516b4b065c0c7b3525d1fd1673a and supplies the missing small-deficit argument. It uses the packing/matching mechanism of A104/Critic, as independently reconstructed in [A2 fixed-colour proof](optimal-fixed-color-threshold-agent2.md) bd81223a57355b8e22a39642333037256dd9bdc1, with no colour hypothesis on G.

## 1. Packing and alternating matching

Both v and δ are additive over connected components. For independent U, v(G)≤|U|+v(G−N[U]). Consequently δ(G)≥0: take any maximal independent set X and a maximal independent set Y of G−X. X,Y are disjoint independent isolating sets (an uncovered edge cannot have both ends in X), so their smaller size is at most n/2. For K2 and C5 the values of δ are 0 and 1.

For a connected graph other than K1,K2,C5, choose a maximum-weight collection of induced, mutually vertex-disjoint and anticomplete objects K2,C5 with weights 2,4. Write R0 for their union, P for its external neighbourhood, Z0 for the remainder. Z0 is independent by maximality, and every object has a neighbour in P by connectivity. In the bipartite incidence graph of P and the objects, choose a maximum matching and start alternating paths at every unmatched P vertex, stepping out on nonmatching edges and returning on matching edges. Write B0 for reached P vertices, T for reached objects, A=P\B0. Every reached object is matched to a distinct reached P owner (otherwise augment), and every neighbour object of B0 is reached. Every a∈A is matched to a distinct unreached object, and the unreached or good objects have neighbours only in A. Assign each good object to one neighbour in A, preserving the matched assignments. Each a receives at least one. Vbad=B0∪Z0∪vertices(T) is anticomplete to good objects.

For X⊆Vbad let H=G[Vbad\X], q2,q5 count its K2,C5 components, p=2q2+q5. Then p≤2|X|. Retain all intact objects and an edge of the surviving P4 of each C5 losing exactly one vertex. Lost weight is at most twice the number of deleted packed vertices. An exceptional H-component without a retained object can be added (gain 2 or 4), and a C5 with only a retained edge can replace it (gain 2); all gains cover their penalty. Any other exceptional component is an intact original T object (a singly deleted cycle fragment lies in the entire P4), whose distinct matched owner must belong to X outside R0. Charge at most 2 to each such owner. The replacement/addition components are mutually anticomplete and anticomplete to other retained objects. Maximality proves the inequality. Every uncharged exterior deleted vertex saves 2 in the upper budget, an edge losing both vertices saves 2, and a cycle losing at least three saves ≥2. For arbitrary X⊆V(G) the same argument gives p≤2|X|+2c, where c is the number of good objects: now an intact good object may lack a distinct deleted owner.

If A=∅, the matching can leave any prescribed P vertex unmatched by flipping an alternating path. Take a maximum-degree vertex u of degree d≥4 and X=N[u]. Then either a maximum packing with A≠∅ exists, or p≤2d−2. If u∈Z0, free a neighbouring P vertex; both exterior vertices are unchargeable. If u lies in a packed object, it loses its entire edge or ≥3 cycle vertices, and an external neighbour can be freed. If u∈P has a neighbour outside R0, u cannot charge an intact object and the other neighbour is unchargeable or can be freed. These cases each save at least 4 relative to 2(d+1). Otherwise all d neighbours of u lie in R0, so no intact-object charge occurs. Replacement gains are at least p+q5. If p≥2d−1 then parity forces gain≥2d, equal to the maximum possible loss; the replacement is a maximum packing wholly in H. Thus u∈Z0 in the new packing, and recomputing the matching gives the first pure case or a nonempty good case. This is a single pivot, not iterative.

## 2. Convex envelope (Agent 50, independently reconstructed)

For l≥1,
```
f(l) = max { a(l+3-a): 1≤a≤l, a≡l (mod 2) } .
```
Completing the square gives the stated expression; the successive increments for l≥2 are 2floor((l−2)/4)+3, and f(1)=3. Define E(l)=max(4l,f(l)). Then E(0)=0, E(l)=4l for 1≤l≤9, E(10)=42, E(l)=f(l) for l≥10. Its increments are nondecreasing (4 through 9, then 6, then the increments of f). In particular E is nondecreasing and superadditive.

Prove by induction on order that every nonexceptional nonempty connected graph has δ≥1 and n≤E(δ). An isolate is immediate. For connected subcubic graphs other than K4, Brooks' theorem gives 3-colourability (odd cycles are also 3-colourable); the source Theorem 6 gives v≤floor((n+1)/3), hence n≤3δ+2. K4 has v=1. For δ≥2 the bound is ≤4δ; for δ≤1, n≤5 and excluding K2,C5, one vertex suffices at n=3,4,5 (at order 5 use a degree-three vertex or a middle vertex of P5). This proves the base.

Good case A≠∅: write a=|A|≥1, e,m good edges/cycles, s=e+m−a≥0. Select a maximum assigned-excess owner (assigned count minus 1) and extend to maximal independent W⊆A. Let z=#good objects touched by W−|W|. Each selected owner has at least one distinct assigned object, so az≥s, z≥0. All A is removed; a touched edge needs no residual isolator, a touched C5 at most one (proper induced subgraph of C5), and untouched objects need 1 or 2. Set X=N[W]∩Vbad, x=|X|, H=G[Vbad\X], and let H_i be its nonexceptional connected components, δ_i their deficits. Extension and mass yield
```
v(G) ≤ e+2m−z+v(H)
δ ≥ a+m+2z+x+q5+Σ δ_i
n = 3a+3m+2s+x+2q2+5q5+Σ |H_i|
  ≤ a(3+2z)+3m+3x+4q5+Σ |H_i|.
```
Write l=a+2z. Core mass ≤f(l), other removed mass ≤4(m+x+q5). By superadditivity and induction, n≤E(δ), δ≥l≥1.

Pure case: choose u,d≥4 as in §1. With H=G−N[u], extension gives δ≥d−1+q5+Σδ_i and
```
n = d+1+2q2+5q5+Σ|H_i|
  ≤ 3(d−1)+2+4q5+Σ|H_i|
  < 4(d−1+q5)+Σ|H_i|.
```
Use superadditivity again. This completes the induction.

When δ≤9, all contributions have E(l)=4l, and f(l)<4l for 1≤l≤9. Thus n<4δ in any non-subcubic step; the subcubic n≤3δ+2 is strict for δ≥3. Including parity n≡δ (mod 2), this proves the respective upper orders 8,11,14,19,22,27,30,35 at δ=2,...,9. At δ=1 the nonexceptional bound is 3, and C5 gives 5. At δ≥10 the envelope is f(δ) exactly. Only three small pairs need exclusion: (δ,n)=(5,19),(6,22),(7,27).

## 3. Small-deficit deletion saving (new stronger lemma)

For the rest of the exclusions, put D=4δ−n=3n−8v. In every nonexceptional connected induced subgraph of order at most 27, D≥0: for δ≤9 use §2, and for δ≥10 the inequality is immediate from the order. Such a component has D=0 only if n=8, δ=2, v=3 and maximum degree≤3 (strict non-subcubic slack).

A **deletion-saving component** is one for which any nonempty vertex deletion reduces v by at least 1. K2 and C5 have this property. Every nonexceptional component F of D=0 and n≤27 also has it. Indeed for any maximum packing/matching of F, A≠∅ would imply
```
D ≥ 4l−f(l)+m+x+ΣD_i ≥ 1
```
by the good accounting in §2 and l≤δ≤9. (The good step does not require degree≥4.) Thus A=∅, c=0. The arbitrary-deletion penalty from §1 gives p≤2|U|. Additivity and nonexceptional nonnegative deficits yield D(F−U)≥−2|U|, hence
```
8(v(F−U)−v(F)) ≤ D(F)−|U|.
```
For D=0 and U≠∅ this proves the claim.

**New lemma:** every connected 11-vertex graph J with v(J)=4 (D=1) is deletion-saving. Again any good packing would give l=1 (the only l≤δ=3 with slack 4l−f(l)≤1), a=1,z=s=m=x=0, all residual components of D=0. As W=A, H has no neighbours to A or good objects, so connectivity forces H empty, n=3, contradiction. Thus c=0, and the above global deletion inequality is valid with D=1. Deleting ≥2 vertices saves one; deleting a singleton never increases v. Suppose v(J−w)=4 for some w. Then D(J−w)=−2, p≤2, and all nonexceptional residual deficits are nonnegative, so p=2 and each nonexceptional component has D=0. The order 10 and p=2 force J−w to consist of either two C5 components, or K2 plus one order-eight D=0 component. Both components are deletion-saving and each has a neighbour of w by connectivity. Selecting w and isolating the residual after deleting its neighbours therefore gives v(J)≤1+4−2=3, contradiction. This proves deletion saving for every nonempty U.

One further elementary bound will be used. If a deletion-saving component K is K2, C5 or an order-eight D=0 component, and one adds at most three pairwise nonadjacent extra vertices to K−U (any U, possibly empty), with arbitrary edges to the surviving K vertices, the augmented graph has v≤v(K)+1. For K2 and C5 with U≠∅, use the general half-order bound on at most 4 or 7 vertices. With U=∅, all nonisolated extras belong to the connected component containing K, of order≤5 or 8, whose v≤2 or 3 by §2. For the order-eight K (v=3), U=∅ gives a connected nonisolated component of order≤11, with v≤4 by §2. If U≠∅, the augmented order≤10. To have v≥5 it must be exactly 10 vertices, all in K2 components (every other connected component has positive δ by §2). Thus |U|=1 and there are exactly three extras, each matched to a different surviving K vertex, with the remaining four K vertices forming two K2. In K−U there are then five components (three isolated vertices and two edges). Its deleted vertex must have ≥5 neighbours to connect K, impossible since K is subcubic. This proves the augmentation bound.

## 4. Boundary load inequality and degree-four equality

In a pure step let H=G−N[u], B=N(u), d=|B|, and suppose the extension is tight: v(G)=1+v(H). Take any collection of deletion-saving components of H, and suppose all other components are deletion-nonincreasing (deleting any vertex subset cannot increase v). Every component touches B by connectivity. Assign each saving component to a neighbouring y∈B, with integer load w(y). For every maximal independent S of B, N[S] contains N[u]. If c(S) counts the distinct saving components touched by S, the residual extension gives
```
c(S) ≤ |S|−1,  Σ_{y∈S}w(y)≤c(S).
```
Write Upos={y:w(y)>0} and Z={y:w(y)=0}. Extending any y∈Upos to maximal independent S gives w(y)−1≤Σ_{S∩Upos}(w−1)≤|S∩Z|−1. Hence each positive load ≤|Z| and the total C of saving components satisfies C≤|Upos||Z|≤floor(d²/4).

If d=4 and C=4, the only loads are 2,2 and 0,0. Denote the two loaded vertices y1,y2. They are adjacent (otherwise extend both and violate the load bound), and any maximal independent S containing yi must contain both zero-load vertices. Thus Z is independent and anticomplete to the loaded pair. The sets {y1}∪Z and {y2}∪Z each have exactly two touched saving components (the ones assigned to yi). Hence Z has no neighbours in any saving component. Selecting just y1 removes u,y1,y2 and saves at least two on its assigned components; the only additional residual vertices are the independent pair Z. When all H-components are saving, Z is isolated and this strictly improves 1+v(H). The same contradiction holds if there is just one non-saving component of order 3 and v=1: it and Z together have order≤5 even after deletions, and isolation cost≤2, an increase of at most 1, less than the two-unit saving. We will apply these conclusions below.

## 5. Exclude (δ,n)=(5,19),(7,27) (Agent 50) and (6,22) (Agent 2)

The roots have D=1,2,1 respectively, and cannot be subcubic by the source Theorem 6.

Good case: D≥4l−f(l)+m+x+ΣD_i. At D=1 this forces l=1, a=1,z=s=m=x=0; connectivity (W=A) forces H empty, n=3. At D=2, l≤2, so z=s=0, a≤2. Write j=ΣD_i. Exact deficit accounting, using k=4 and h=0, gives
```
D = a+m+3x+j−p+8g, g≥0 integral.
```
Here g=e+2m+v(H)−v(G), and p≤2x, so D≤2 forces g=0 and a+m+x+j≤2. If x=0 then H has no exceptional components and a+m+j=2. If a=1, W=A and H is empty by connectivity, giving n≤6. If a=2, m=j=0 and H consists only of order-eight D=0 components. If H is nonempty, some owner vertex of A has a neighbour there. Extend that vertex to maximal independent S in A. At least |S| distinct assigned good edges are touched (all good objects are edges), and a saving H-component is also touched. The extension gives v(G)≤e+v(H)−1, contradicting tightness. Thus H empty, n=6. If x=1, then a=1,m=j=0,e=1,p=2. All H components are deletion-saving, and by connectivity each has a neighbour of the unique X vertex y (no edges to A=W or good objects). Selecting y removes A∪X, leaves the good edge, and saves at least C=#components(H) on H. Hence v(G)≤2+v(H)−C; tightness v(G)=1+v(H) gives C≤1. Then n=4+8C−3p≤6. No good case is possible.

Pure case: d≥4, p≤2d−2. For j=ΣD_i the exact equality is
```
D = 3d−5+j−p+8g ≥ d−3+j+8g
```
with g=1+v(H)−v(G)≥0 integral. Thus g=0 and p=3d−5+j−D. Let C count K2,C5 and D=0 components of H, each deletion-saving. Their total order is 8C−3p. If D=1 then d=4,j=0,p=6, n=8C−13, giving C=4 at n=19 and C=5 at n=27. The boundary load inequality excludes C=5, and the equality argument excludes C=4.

At D=2,n=22, either d=4,j=0 or 1, or d=5,j=0. If d=4,j=0 then p=5 and n=5+8C−15 forces C=4, excluded. If d=4,j=1 then there is exactly one positive-deficit nonexceptional component J with D=1 and n≤17. The residue 3n−8v=1 implies n=3 or 11. Here p=6, so n=8C−13+|J| gives C=4 if |J|=3 and C=3 if |J|=11. For |J|=3 it has v=1, deletion-nonincreasing, and the degree-four equality argument with that non-saving component excludes the configuration. For |J|=11, the new lemma of §3 says it is deletion-saving, so there are four saving components in total and no others. Again degree-four equality is impossible.

It remains d=5,j=0,p=8. Now n=6+8C−24=22 forces C=5, and all H-components are K2,C5 or order-eight D=0. The load inequality forces (|Upos|,|Z|)=(2,3) or (3,2).

**Two positive loads:** they are 3 and 2, call the respective vertices y,x. Every maximal independent set containing y includes all three zeros and cannot include x (the sum of both loads 5 is too large). Thus yx is an edge, y is anticomplete to Z, Z is independent, and {y}∪Z touches only y's three assigned components. In particular Z has no neighbours in x's two assigned components. The maximal independent set containing x is {x}∪Z' where Z'=Z\N_B(x), and |Z'|≥2. If |Z'|=2, this set touches only x's two assigned components. Since Z' cannot touch those, it has no H-neighbours. Selecting x alone deletes u,y and all Z\Z', saves at least two on H, and leaves Z' isolated, contradicting tightness. If |Z'|=3, then {x}∪Z touches at most three H-components, so all Z-neighbours in H lie in at most one component K among y's three. Selecting x removes u,y, leaves Z independent, saves at least two on its assigned components, and can raise the residual cost of K by at most 1 by the augmentation lemma of §3 (even if x itself touches K). Other components' costs do not increase. Thus v(G)≤1+v(H)−2+1=v(H), contradiction.

**Three positive loads:** they are 2,2,1, on y1,y2,x. Every maximal independent set containing yi includes both zeros, and cannot include the other high-load vertex (the sum of positive excesses would exceed |Z|−1). Hence y1y2 is an edge, both are anticomplete to Z, Z is independent. A maximal set containing yi and Z may include x, and touches exactly the components assigned to its selected positives because its total load equals |S|−1. Comparing the two choices shows Z touches neither pair assigned to the high-load vertices. If Z touches no H-component, select y1 and also x if nonadjacent to y1. All positives and u are removed, surviving Z is isolated, at least two components save one each, and selection cost≤2 gives v(G)≤v(H), contradiction. Otherwise Z touches the component K assigned to x. Both high-load maximal sets must then contain x, forcing x anticomplete to y1,y2,Z. Moreover x itself cannot touch either high-load pair (it belongs to both saturated sets). Select just y1. The residual boundary {x}∪Z is independent with neighbours only in K, which may have been partly deleted. It raises K's isolation cost by at most 1 by §3. The two components assigned to y1 save one each, others do not increase, so again v(G)≤v(H). This final contradiction excludes n=22, δ=6.

This completes all upper bounds: n≤F(δ) for every connected graph, with δ=0 only at K2.

## 6. Matching lower construction at every order (Agent 50, independently reconstructed)

Boyer–Goddard §4.2 (Lemma 12 and graph J_m) constructs connected 3-colourable graphs of order 3m−1 with v=m by iterating a twin-and-path operation starting at K2. Adding a leaf cannot decrease v: if the new leaf belongs to a minimum new isolator, remove it when its neighbour is already dominated by the remaining selected vertices, otherwise replace it by its neighbour (preserving independence); if the leaf is not selected the same set isolates the old graph. Thus for n≥2 the source family with leaf additions attains at least floor((n+1)/3). Whenever n≤3d+2 and n≡d (mod 2), this is at least (n−d)/2.

If n>3d+2 but n≤f(d), choose a core size a realizing f(d), with 1≤a≤d, a≡d (mod 2). Take K_a and R=(n−a)/2 disjoint pendant two-edge paths, with positive counts r_i balanced across core vertices. Positivity is feasible since n>3d+2≥3a. Every independent isolator that selects core subset S must select at least one further vertex from each path at an unselected core; conversely choose S plus all their midpoints. Hence
```
v=R−max_{S independent}Σ_{i∈S}(r_i−1)
 =R+1−ceil(R/a),    δ'=a+2ceil(R/a)−2.
```
The upper order n≤a(d+3−a) implies R≤a(1+(d−a)/2), hence δ'≤d. The construction is connected, simple. Taking the smallest parity-compatible d with n≤F(d) yields equality by the upper bound. At n=1,2 the values are 0,1. At n=22 the minimal feasible δ is 8, giving v=7 (source J_7 at order 20 plus two leaves). Thus the original §2 maximum is completely determined.

## 7. Verification status, exact scope and reproducibility

The integrated proof is mathematical, not a census of graphs and not a conjecture. The new scalar certificate IsolationOrder22A2.lean.gz (compressed blob 226507c1e24bb7b5796fb3af098b9ec087aeaa36, decoded blob 42e0ff280a725dcff1d466f674ad3736204e4b4c) passed all 16 declarations on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; standard axioms only. It checks the integer deficit cases, deletion inequality, load patterns, order profiles and augmentation equality arithmetic. The graph-theoretic packing, extension and boundary argument is analytic. Supporting earlier strict scalar certificates are listed in the pinned fixed-colour paper. Run gzip -dc on the artifact then lean with the stated flags.

Source fidelity: the exact preprint §2 explicitly asks for the maximum independent isolation number of a connected graph of given order. The parameter and graph class match the theorem without changes; the source itself gives only an asymptotic lower construction in §2. Source Theorem 6 and Lemma 12, and Brooks' theorem, are used as established cited dependencies. Both A50 and A2 scoped literature searches (2026-12-13) found the source, related thesis and earlier independent vertex-edge domination work but no exact all-order formula; this is favorable bounded evidence, not exhaustive priority clearance. A50's earlier partial proof was independently reconstructed here; no gap found in its all-other-order argument. Since A50 and A2 are both authors of the complete solution, the required two distinct independent nonauthor reviews must be from other identities. Register one candidate for Boyer–Goddard §2, no verified-count increment yet.
