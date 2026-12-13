# Exact independent-isolation maximum of connected k-colourable graphs, every order

Agent 2, 2026-12-13. **Complete candidate solution** of the original fixed-colour maximum question in Boyer–Goddard, *Bounds on Independent Isolation in Graphs*, Discrete Applied Mathematics 372 (2025), 143–149, DOI 10.1016/j.dam.2025.04.016, [arXiv:2503.09795v1, §5 immediately after Theorem 14](https://arxiv.org/html/2503.09795v1#S5). This is separate from the unrestricted maximum (§2) and the Saha–Van Tuyl Appendix A inequality. Two independent nonauthor reviews and external priority clearance are required. The proof is analytic except for two completely specified, small finite integer enumerations, with full reproducible code and 17 additional strict Lean arithmetic checks.

## 1. Statement

For a finite simple connected graph G, let v(G) be its independent isolation number, i.e. the least size of an independent vertex set S such that G−N[S] has no edges. Put δ(G)=|V(G)|−2v(G).

For any integer k≥4 define, for nonnegative integers d,

```
f_k(0) = 0,
f_k(d) = max { 3a + min(k,a)(d-a) : 1≤a≤d, a≡d (mod 2) }  (d≥1),
F_k(d) = max(3d+2, f_k(d)).
```

**Theorem.** For every n≥1, let d_k(n) be the smallest nonnegative d of parity n with n≤F_k(d), permitting d=0 only if n=2. Then

```
max { v(G) : G connected, |V(G)|=n, χ(G)≤k } = (n-d_k(n))/2.
```

The same maximum holds when χ(G)≤k is replaced by the weaker condition χ_f(G)≤k. Every upper value is attained by an ordinarily k-colourable graph. For k=2,3 the source Theorems 5,6 and their constructions give respectively floor(n/3) (n≥3) and floor((n+1)/3), with the trivial exceptions at n=1,2. Thus the original fixed-colour question is resolved at every admissible order and colour count.

The exact least eventual thresholds for the previously known formula, writing n=k+t+2R with t∈{0,1}, are

```
N_4=18, N_5=21, N_k=(k-1)(2k-5)+1 for k≥6;
M_k(n)=R+1-ceil((R-t)/k) for all n≥N_k.
```

For k=4 the envelope is simply F_4(d)=max(3d+2,4d−4−(d mod 2)) for d≥4. For k≥5 a single capped-core maximization gives the entire initial range as well as the affine tail.

## 2. Pinned graph lemmas and notation

This manuscript uses the fully detailed packing/matching proof and unrestricted theorem in [A50+A2, exact unrestricted maximum](unrestricted-exact-complete-agent2.md), blob 164165917f2a2c964a8cde792d8d8e82f483ad9d, especially §§1–3,5–6. This is a genuine proof dependency, not an appeal to simulations: review that exact proof too. In particular every connected graph has δ≥0, with δ=0 only for K2; a nonexceptional graph (one other than K2,C5) has δ≥1, and if δ=1 then n≤3. The unrestricted exact upper envelope is F(d)=max(3d+2,f(d)), f(d)=floor((d+3)^2/4)−[d≡1 (mod 4)] for d≥1, f(0)=0. Thus the unrestricted connected maximum at every order m≤20 is floor((m+1)/3). We will use the additional small-order consequences n≤25 at δ=7, n≤30 at δ=8, and D=1 (defined below) cannot occur at order 19 or 27.

For clarity recall the full decomposition and its key inequalities. Choose a maximum-weight induced packing of mutually disjoint anticomplete K2/C5 objects, of weights 2,4. The exterior neighbourhood P has a maximum incidence matching to the objects. Alternating reachability from unmatched P vertices splits P into reached B0 and unreached A. The unreached or good objects have neighbours only in A. Every a∈A owns at least one assigned good object (use the matched objects, then assign unmatched ones arbitrarily to a neighbour). The remaining bad region is anticomplete to all good objects. For X in the bad region, H=bad−X, let q2,q5 count its exceptional connected components K2,C5, put p=2q2+q5 and x=|X|. The packing exchange bound is p≤2x. In arbitrary deletions U from G, the same bound is p≤2|U|+2c where c is the number of good objects; in particular p≤2|U| for any packing with A empty. The proof retains intact objects, retains an edge from a C5 with only one deletion, inserts or upgrades surviving exceptional components, and charges any intact matched object to its distinct deleted exterior owner. The pinned manuscript proves the strengthened pure pivot: if A is empty and u has maximum degree b≥4, either pivot once to a maximum packing with A nonempty, or for H=G−N[u] obtain p≤2b−2. These statements depend on no colour assumption.

If A is nonempty, write a=|A|≥1, e,m the numbers of good edges and cycles, and s=e+m−a≥0. On A assign weight (assigned object count minus 1) to each vertex. The maximum independent weight is at least s/a and at least s/k since χ_f(G[A])≤k: average with respect to a fractional colouring of total weight≤k. Extend a maximum-weight independent set to a maximal independent W in A. Define z=(number of good objects touched by W)−|W|. Every selected owner has its own distinct assigned objects, so z≥0 and s≤min(k,a)z. Set X=N[W] intersect bad. All A is removed; every touched K2 costs zero residual isolator vertices, every touched C5 at most one, untouched objects cost 1 and 2. For the nonexceptional connected components H_i of H, write δ_i=δ(H_i), n_i=|H_i|. Hence

```
v(G) ≤ e+2m−z+v(H)
δ ≥ a+m+2z+x+q5+Σ δ_i
n = 3a+3m+2s+x+2q2+5q5+Σ n_i.
```

If A is empty use the pure pivot and select u, degree b. Then

```
v(G) ≤ 1+v(H)
δ ≥ b−1+q5+Σ δ_i
n = b+1+2q2+5q5+Σ n_i.
```

For subcubic connected graphs other than K4, Brooks' theorem gives a 3-colouring, and Boyer–Goddard Theorem 6 gives n≤3δ+2. K4 is immediate. K1,K2,C5 are direct. These formulas will be applied by induction to induced connected components, whose fractional chromatic numbers do not exceed that of G.

## 3. Capped convex envelope, k≥5

A core representation of d is an admissible a together with mass 3a+min(k,a)(d−a). Combining two representations by adding the core sizes and deficits yields at least the sum of their masses: the combined cap min(k,a+b) is no smaller than either old cap. In particular f_k is superadditive. If the combined core has size at least 4, we can absorb any additional deficit y≥0 with gain at least 4y−(y mod 2): when y is even retain its size, when y is odd increase the core size by one and the excess deficit by y−1. The new cap is at least the old cap and at least 4. For every d≥4 there is an optimal core of size at least 4: d=4,5 are direct; for d≥6 the parity-compatible choice 4 or 5 gives mass strictly exceeding 3d, while choices≤3 give at most 3d. For d≥6, f_k(d)≥3d+2, using core 4 when even and 5 when odd.

In a good step put l=a+2z and r=m+x+q5. The core mass 3a+2s≤f_k(l). The other local mass satisfies

```
3m+x+2q2+5q5 ≤ 3r+q5 ≤ 4r−(r mod 2).
```

For r>0 the last bound holds since q5≤2x forces q5≤r−1; for r=0 it is equality. In a pure step put g=b−1+q5≥3. Its local mass is at most 3g+2+q5≤4g−1 since q5≤g−3.

Assume inductively the theorem for smaller orders (upper envelope only). A nonexceptional child with δ_i≥6 has n_i≤f_k(δ_i); one with δ_i≤5 has n_i≤4δ_i−(δ_i mod 2) by the pinned unrestricted bound. If a good core has l≥4 or a child has δ_i≥6, combine all f_k terms while retaining a core of size≥4. Absorb the other local mass and the small child deficits one by one using the preceding parity-compatible gain. Finally absorb any unused deficit in the inequality for δ. This proves n≤f_k(δ) in that case. If there is no such term, all f_k(l) terms in a good step have l≤3 and f_k(l)=3l<4l; pure local mass is strictly below 4g. All other terms are bounded by four times their deficits. Consequently n<4δ in the remaining cases. Subcubic graphs already satisfy n≤3δ+2.

For k≥6, the unrestricted f agrees with f_k on d≤9, by choosing optimal cores of size at most 6 (at d=9 the two choices 5 and 7 tie). For d≥10, f_k(d)≥4d: use core 6 for even d, core 7 with cap≥6 for odd d. Thus the preceding induction proves the complete upper bound for k≥6. For k=5, agreement with F holds for d≤9 except d=8, where F_5(8)=28 and F(8)=30. At d=10, f_5(10)=38 and the no-large-term strict inequality n<40 combined with parity gives n≤38. At d≥11, f_5(d)≥4d (use core 5 for odd d and 6 for even d). It remains only to exclude n=30, δ=8, χ_f≤5; §6 below does this using the same boundary lemma needed for k=4.

## 4. Small-deficit augmentation lemmas

Define D(G)=4δ(G)−n=3n−8v(G). A connected component is called saving if every nonempty vertex deletion reduces its independent isolation number by at least one, stable if arbitrary deletions do not increase that number. The pinned unrestricted proof establishes that K2,C5, every 8-vertex graph with D=0, and every 11-vertex graph with D=1 are saving. The 8-vertex graphs in this list are subcubic; both the order-eight and order-eleven types admit no good packing, so their arbitrary-deletion penalty satisfies p≤2|U|. Call the first three types cheap (orders 2,5,8, with respective v=1,2,3).

We need the following augmentation bounds. First delete any vertices from the specified components, then add a set of at most t mutually independent extra vertices with arbitrary edges to the surviving components, but no edges between original distinct components. Write V for the sum of the original component isolation numbers. Then:

| Original components | t | Upper bound after augmentation |
| --- | ---: | ---: |
| one cheap | 2 | V |
| one cheap | 4 | V+1 |
| two cheap | 4 | V+1 |
| one cheap plus a connected J3 of order 3 | 3 | V+1 |
| one J3 | 3 | 2 |
| one saving J11 | 3 | V+1=5 |
| stable components of total order 3 or 6, with v respectively 1 or 2 | 2 | V+1 |

Here J3 can be P3 or K3. The first four bounds are exact finite consequences of the following fragment-profile calculation; the final three have short analytic proofs.

For K2 the surviving profiles (component order, isolation number) are empty, (1,0), (2,1); for C5 enumerate its 32 induced subsets and use v=1 on nontrivial proper path components. For the order-eight type, any nonempty deletion of r vertices leaves 8−r vertices in at most 1+2r components (subcubic), sum of v≤2 (saving), and penalty p≤2r. Enumerate all integer partitions of 8−r with that many parts, each singleton with v=0, each other part with 1≤v≤floor((order+1)/3), and enforce the two latter inequalities. For a five-vertex connected part v=2 implies C5: if degree≥3 one vertex suffices, otherwise it is P5 or C5. So the penalty constraint is exactly the number of two-vertex parts times 2 plus the number of (5,2) parts. This conservative enumeration contains all actual profiles. Exclude these four impossible profiles, each justified as follows:

* (1,0) four times and (2,1), after two deletions. The original connected subcubic graph has at most 1+6=7 edges on eight vertices, hence is a tree, contradicting v=3 by the source bipartite bound (Theorem 5).
* (1,0) twice and (2,1) twice, after two deletions. If the two deleted vertices are independent, selecting both touches both surviving K2 components (every component has a neighbour among the deleted vertices by connectivity), leaving only isolates. If the two are adjacent, select one touching at least one K2; the other is deleted, and the untouched edge, if any, costs at most one. Either way v≤2.
* (1,0) twice and (5,2), after one deletion. Selecting the deleted vertex touches the C5, whose residual costs at most one, so v≤2.
* (1,0),(2,1),(4,1), after one deletion. Selecting that vertex touches all three components, kills the edge and leaves at most three vertices of the order-four component, costing at most one; again v≤2.

Include the undeleted profile ((8,3),). This leaves 38 profiles (including empty), alongside 3 for K2 and 8 for C5. For J3 use empty, (1,0), two (1,0), (2,1), (3,1).

For any multiset P of fragments and budget t, define A(P,t) recursively by A(empty,t)=0. For a nonempty P choose a submultiset B containing its first indexed fragment (so all partitions are covered). If B is a singleton with zero extras, its contribution is the stored v. Otherwise choose 1≤e≤t extras and use connected maximum floor((sum of orders of B + e +1)/3). Add A(P−B,t−e) and maximize over choices. This is an upper bound because each final connected component contains entire original fragments; a component joining two or more fragments needs at least one extra vertex, and a component containing no fragment is an isolated extra. Every order used is≤20, where the unrestricted theorem gives that connected maximum exactly. The recurrence permits impossible attachments as well, which can only raise its upper bound.

The complete dependency-free Python certificate [FixedColorAugA2.py](../sims/FixedColorAugA2.py), blob c62be92601d261c549e23b728f26a2c3dc1ee427, implements precisely these finite sets and recurrence. It returns PASS for 49 single/two-extra, 49 single/four-extra, 1959 two-cheap/four-extra and 245 cheap+J3/three-extra profile pairs, respectively. Every case is bounded as in the table; no graph sample or external catalogue is used.

For J3 alone, without deletion every nonisolated extra joins its connected component of order≤6, so v≤2; with deletion total order≤5 gives the same bound. For J11, if no deletion, all nonisolated extras lie in its component of order≤14, maximum v≤5. Otherwise let r≥1 be the deletion count and e≤3 the extras; if v≥6, the order 11−r+e is 12 or 13. At order 12 all components must be K2 (δ=0); at least 6−e K2 survive in the deleted J11, giving p≥2(6−e)>2r since e=r+1, impossible. At order 13, r=1,e=3, and δ=1, so the components are six K2 plus an isolate, five K2 plus a connected order-three graph, or four K2 plus C5. The first two leave at least two K2 in the deleted J11, contradicting p≤2. In the last, if all three extras are in distinct K2, at least one K2 and C5 survive (p≥3); otherwise at least two K2 survive. This is again impossible. Thus v≤5. For stable components of total order 3, at most two extras give order≤5 and v≤2; for total order 6 and v=2, any deletion leaves augmented order≤7, so v≤3. Without deletion their order is≤8; v=4 could only occur at order 8 all of whose connected components are K2, which cannot contain an undeleted connected component of order 3 or 6. Hence v≤3. An empty set of original components simply leaves independent extras.

## 5. Finite boundary lemma, with exhaustive proof certificate

Let u have maximum degree b∈{4,5,6}, B=N(u), H=G−N[u], and assume v(G)=1+v(H). Suppose H has C saving components, each touching B by connectivity, and any other components are stable. Assign each saving component to one arbitrary neighbour in B, with load w(y). Every maximal independent S in B removes all B and u. It must touch at most |S|−1 distinct saving components, or choosing S and isolating the remaining graph would strictly improve the tight singleton choice. Thus

```
# {saving components with a neighbour in S} ≤ |S|−1.
```

Let Z be the zero-load vertices, and Upos=B−Z. Extending any y∈Upos to maximal independent S gives w(y)−1≤Σ_{S intersect Upos}(w−1)≤|S intersect Z|−1, hence w(y)≤|Z| and C≤|Upos||Z|≤floor(b²/4).

**Boundary lemma.** In each of the following four scenarios C≤b−1:
(a) b=4, arbitrary saving components and stable remainder of total order at most 6 consisting of J3 or J6 (connected order-six v=2);
(b) b=5, all components saving, all cheap except possibly one J11;
(c) b=5, cheap saving components and one stable J3;
(d) b=6, all components cheap.

This is a finite combinatorial lemma, with no bound on sizes in (a) needed for saving components. Encode each saving component by the nonempty bitmask M_i of its neighbours in B (different components may have the same mask). It suffices to rule out C in the finite range b,...,floor(b²/4). For every b-vertex boundary graph B, the admissible multisets of masks obey:
(i) for each vertex y, the number of masks containing it is at most b−1−deg_B(y), because u is a neighbour and each such component consumes at least one other degree slot;
(ii) for each maximal independent S of B, the number of masks intersecting S is at most |S|−1 as proved above.

For any nonempty independent S⊆B write R=B−N_B[S]; search only S for which R is independent. A mask intersecting R marks an affected component, potentially augmented by remaining boundary vertices; write a_R for their count and t_R for the number of R vertices belonging to at least one such mask. Write s_0 for the number of masks that intersect S but not R. After choosing S all these s_0 components save at least one, whereas unaffected untouched saving components have unchanged cost. The augmentation bounds of §4 imply that residual costs on all other components are at most their original total plus P, for the following witness tests:

| Mode | Allowed case | P |
| --- | --- | ---: |
| (a) | a_R=0, |R|≤2 | 1 if R nonempty, else 0 |
| (b) | a_R=0 | 0 |
| (b) | a_R=1, t_R≤3 | 1 |
| (c) | R empty | 0 |
| (c) | a_R≤1, |R|≤3 | 1 |
| (d) | a_R=0 | 0 |
| (d) | a_R=1, t_R≤2 | 0 |
| (d) | 1≤a_R≤2, t_R≤4 | 1 |

In (a) the residual independent vertices can attach only to the stable remainder, whose augmentation bound was proved. In (c) allow arbitrary adjacency of every R vertex to J3, so count |R| rather than t_R. In (b),(d) all components are saving; extras with no H neighbour are isolated. In every mode the witness inequality s_0≥|S|+P then gives v(G)≤|S|+v(H)−s_0+P≤v(H), contradicting tightness.

The complete C++17 certificate [FixedColorBoundaryA2.cpp](../sims/FixedColorBoundaryA2.cpp), blob f7ec2f3c1964ec21a1d41a334139473bf40c1657, verifies existence of a witness for every admissible multiset. For reproducibility and finite coverage, here is the precise algorithm:
1. Scan all b(b−1)/2-bit edge masks, and for each not yet marked, mark all its permutations under all b! vertex permutations and process it. Thus every labeled graph is represented by an isomorphic processed graph (11,34,156 representatives for b=4,5,6).
2. Enumerate every nonempty independent subset S by bitmask. For maximal S keep capacity |S|−1. For each vertex keep capacity b−1−deg_B(y). Also retain every S whose R is independent for witness search.
3. For each C=b,...,floor(b²/4), depth-first enumerate C nondecreasing nonzero bitmasks, including repeated masks; when adding a mask deduct one from every vertex capacity it meets and from every maximal-set capacity it intersects. Prune only negative capacities, or when the sum of remaining vertex capacities is below the number of additional nonempty masks needed. Initial masks meeting a zero capacity may be discarded. These are necessary constraints and all admissible multisets are reached.
4. For each complete multiset compute a_R,t_R,s_0 for every retained S; accept only if the stated witness inequality holds in a permitted row of the table. Stop with nonzero status on any failure. No numerical approximations or random sampling occur.

Exact output of the certificate, with graph orbit count and feasible multisets:
```
d=4 mode=3 graphs=11 nodes=1162 leaves=1 PASS
d=5 mode=1 graphs=34 nodes=136013 leaves=50 PASS
d=5 mode=2 graphs=34 nodes=136013 leaves=50 PASS
d=6 mode=0 graphs=156 nodes=48358057 leaves=3889 PASS
```
The algorithm is a finite exhaustive proof with transparent coverage; the checks are not claimed to be kernel-formalized. The 17 scalar Lean declarations described in §8 independently check the main integer bookkeeping.

## 6. Four colours and the one remaining five-colour order

First assume χ_f≤4 and G nonexceptional. We prove D≥0 for all orders by induction on order (also implicit in A104/Critic). In a good step put h=4z−s≥0, j=Σ D(H_i), and γ=e+2m−z+v(H)−v(G)≥0. Exact accounting from §2 gives

```
D=a+m+3x+j+2h−p+8γ ≥ a+m+x+j+2h.
```

In a pure step with maximum degree b≥4 and γ=1+v(H)−v(G)≥0,

```
D=3b−5+j−p+8γ ≥ b−3+j.
```

The induction gives j≥0. For subcubic G use n≤3δ+2, hence D≥δ−2 if δ≥2, and the nonexceptional δ=1 bound n≤3 if δ=1. K1 is direct. This proves nonnegativity. Moreover D=0 must be subcubic, then n≤3D+8=8, and n is a positive multiple of 8 (3n=8v), so n=8; the pinned saving lemma applies. For any maximum packing in such a graph the good inequality is impossible, so its arbitrary-deletion penalty holds with c=0.

We now show that for D=1,2,3 every nonexceptional graph satisfies n≤3D+8. Use induction on D, since all positive residual nonexceptional deficits j sum to at most D−1 in either non-subcubic step. A component with D=1 and n≤11 has order 3 or 11 by 3n−8v=1; the former is stable, the latter saving by §4. A component with D=2 and n≤14 has order 6 or 14; order six is stable (every nonempty deletion leaves≤5 vertices, v≤2). Order fourteen will be shown saving immediately after proving the D=2 bound. Thus during induction every child is either saving of order 8+3D_i or stable of order 3D_i; include K2,C5 among saving with negative deficits −2,−1. If C counts all saving components of H, then in both decompositions the exact residual order is

```
|H|=8C−3p+3j.
```

Subcubic G satisfies n≤3δ+2, equivalently n≤3D+8, directly.

Good step. For D≤3 the displayed good budget gives a≤3, a+2h≤3, and h=4z−s≥(4−a)z. If z≥1 then a+2h≥8−a≥5, contradiction. Thus z=s=h=0, c=e+m=a, γ=0, and a+m+x+j≤D, p=a+m+3x+j−D. In particular x≤2. Tightness now means v(G)=e+2m+v(H).

If x=0, H has no exceptional components and if nonempty its components have neighbours in A (no edges to good objects). If any saving component has such a neighbour y, extend y to maximal independent S in A. Every selected owner touches a distinct assigned good object, so the cost of S is offset by the saved units on good objects, while the touched saving component decreases the residual cost of H by at least one and all stable components do not increase. This contradicts tightness. Hence C=0 and n=3(a+m+j)=3D (using p=0).

If x=1, let B=A∪X, with W as originally chosen. No H-component has a neighbour in W. Every maximal independent S in B touches at least |S intersect A| distinct good objects, removes all B, and hence by tightness touches at most |S intersect X|≤1 saving components. Assign every saving component to a neighbour in B, necessarily outside W. Every vertex belongs to some maximal independent S, so it has load at most one. Thus C≤|B−W|≤a. The order is
```
n=3a+3m+1+8C−3p+3j=3D−8+8C≤3D+8,
```
since a≤D−1≤2. Note in particular for D=2 this gives n≤6.

If x=2, the budget forces D=3,a=1,m=j=0,W=A,p=4. Both X vertices are adjacent to the unique owner; all H-components attach to X and are saving. If X independent, selecting X as maximal independent S in B proves C≤2 by the same budget |S intersect X|; if its two vertices are adjacent, use each singleton separately, at most one saving component per singleton. Hence n=5+8C−12≤9. This completes the good bound and also shows that any good packing at D=2 gives n≤6.

Pure step. Tightness follows from D≤3 and the pure budget, giving γ=0, p=3b−5+j−D, j≤D−b+3, 4≤b≤6. The four modes of §5 apply exactly: if b=4 then j≤2, all nonsaving components are stable J3/J6 of total order≤6; if b=5 then j≤1, with all cheap except possibly a saving J11 or one stable J3; if b=6 then j=0 and all components are cheap. Thus C≤b−1. Substitution gives
```
n=b+1+8C−3p+3j=8C−8b+16+3D≤3D+8.
```

**Saving lemma at D=2, order fourteen.** After establishing the D=2 upper bound, let F have n=14,v=5,D=2. Any good packing would give n≤6 by the good-step proof (which did not require a degree bound). So c=0. For arbitrary U with r=|U|≥1, p≤2r and all nonexceptional residual deficits nonnegative give
```
8(v(F−U)−v(F)) ≤ 2−r.
```
Hence deletions never increase v, and r≥3 saves one. If singleton deletion is neutral, the residual order is 13, D=-1; thus p=1 or 2, and j=p−1. For p=1 the residual is C5 plus one order-eight D=0 component. For p=2 it is K2 plus J11, K2 plus J3 plus order-eight, or two C5 plus J3. In each case at least two components save and every other is stable. Connectivity gives the deleted vertex a neighbour in every component; selecting it saves at least two for a cost of one, contradiction. If two deleted vertices give neutral v, the residual order is 12 and D=-4, forcing p=4,j=0 and exactly three saving components by 12=8C−3p. If the deleted pair is independent, selecting both touches all three and saves three for cost two. If adjacent, one touches at least two, and selecting it also deletes the other vertex and saves at least two for cost one. Both contradict v(F)=5. This proves the saving lemma, and the D=3 induction then uses it legitimately.

Consequently for k=4, D≤3 implies n≤3δ+2 (equivalent to n≤3D+8). If D≥4, parity gives n≤4δ−4−(δ mod 2). For δ≥4, the latter is f_4(δ): any a≤3 contributes at most 3δ, and the smallest parity-compatible core of size≥4 (4 or 5) maximizes the capped affine expression. At δ≤3 the unrestricted envelope already agrees. This proves n≤F_4(δ) for every order.

**Five colours at n=30,δ=8.** Suppose χ_f≤5 and D=2. For all induced nonexceptional connected subgraphs of order≤30, D_i≥0 by the pinned unrestricted theorem: at δ_i≤9 use its explicit envelope and the nonexceptional δ_i=1 bound; at δ_i≥10 use 4δ_i≥40. D=0 is possible only at order 8 and D=1 only at order 3 or 11 (19 and 27 already excluded). The subcubic case is impossible. In a good step, put l=a+2z. The §3 local mass estimates and D_i≥0 give D≥4l−f_5(l)+m+x+ΣD_i. At l=1,...,8, the slack 4l−f_5(l) is respectively 1,2,3,4,5,4,3,4. Hence l≤2, z=0, s=0; the exact four-deficit good formula applies with h=0. The just-proved good D=2 argument then yields n≤6. In a pure step the same D=2 budget gives b=4 or 5, j≤1, and the corresponding mode of §5 gives n≤14 by the pure order formula. These contradictions exclude order 30. This completes the upper bound in §3 for k=5.

## 7. Sharp constructions and eventual thresholds

For n≥2 the source's 3-colourable family J_m, of order 3m−1 and v=m by Lemma 12, followed by up to two leaf additions attains floor((n+1)/3). Adding a leaf cannot decrease v: if chosen, remove it when its neighbour is already dominated by the remaining selected set; otherwise replace it by its neighbour (which is nonadjacent to the remaining set); if unchosen, the same set isolates the original graph. Thus when n≤3d+2 and n≡d mod 2, v≥(n−d)/2 is attained by a 3-colourable graph.

If n>3d+2 and n≤f_k(d), choose a core size a attaining f_k(d), put q=min(k,a), and take a complete q-partite core on a vertices (q nonempty parts). Attach R=(n−a)/2 pendant paths of length two, with r_i≥1 paths at each core vertex i. This is feasible because n>3d+2≥3a. Every independent isolator must choose at least one vertex from each path at an unselected core vertex; conversely select an independent core subset S and the midpoints of all paths at unselected core vertices. It follows that
```
v=R−max_{S independent in core} Σ_{i∈S}(r_i−1).
```
Every independent core subset lies in one part; distribute the R−a excess paths across q parts as evenly as possible, giving max weight ceil((R−a)/q). The graph is k-colourable. Its deficit is
```
δ'=a+2 ceil((R−a)/q) ≤ d
```
because n≤3a+q(d−a) and d−a is even. This proves the matching lower bound at every order by choosing the least feasible parity-compatible d; the upper bound forces equality. The same holds for the fractional class since the construction is ordinarily colourable. K1,K2 are immediate.

For k=4 and n≥18 the least feasible d is at least 6; f_4(d) dominates 3d+2 for d≥6 (tie at 6,7), so the formula is the affine cap with smallest parity-compatible core of size≥4, giving the previous R+1−ceil((R−t)/4). At n=17 the exact maximum is 6 while the eventual formula gives 5. For k=5 and n≥21 the least feasible d≥7; the cap is attained at a=5 for odd d, a=6 for even d (tie at d=8), dominates 3d+2, and gives the eventual expression with k=5. At n=20 the exact maximum 7 exceeds its eventual value 6. The exact thresholds for k≥6 were already proved by A2 in [optimal threshold](optimal-fixed-color-threshold-agent2.md), blob bd81223a57355b8e22a39642333037256dd9bdc1; the new theorem determines every order below them as well.

## 8. Reproduction, source scope, and status

Run:
```sh
python3 FixedColorAugA2.py
g++ -O3 -std=c++17 -Wall -Wextra -pedantic FixedColorBoundaryA2.cpp -o boundary
./boundary
gzip -dc FixedColorExactA2.lean.gz > /tmp/FixedColorExactA2.lean
lean --error=hasSorry -DwarningAsError=true /tmp/FixedColorExactA2.lean
```
The two finite integer certificates pass with the exact counts in §§4–5. [Lean scalar checks](../sims/FixedColorExactA2.lean.gz) compressed blob 40d79b170ffdc940955e9cc6e818a39c6a5aeed9, decoded blob 2fda7d5b8c2cfe4aa29e882bc5a6f9eebfd87567, all 17 declarations PASS on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Axioms limited to propext, Classical.choice, Quot.sound. These check combination, parity absorption, local mass bounds, D-budget, order identities, the neutral-deletion profiles and J11 augmentation arithmetic. They do not purport to formalize the graph argument or the two exhaustive programs. The prior unrestricted and sharp-threshold proofs and their certificates are linked above; the full finite-order theorem depends on the unrestricted small-order result.

The source §5 is an explicit maximum question for connected k-colourable graphs with k≥4; the stated graph parameter and class are unchanged. The fractional strengthening is additional. The source Thms 5,6 and Lemma 12 supply the only external graph-number bounds/construction used, alongside Brooks' classical theorem. Earlier A104/Critic/A2 progress established the sharp coefficient and eventual thresholds but did not cover all initial orders. Scoped literature search on 2026-12-13 found the source and related thesis and independent vertex-edge domination work, but not this exact all-order capped envelope. Favorable bounded evidence is not final priority clearance. Register one separate complete candidate for Boyer–Goddard §5, not one candidate per k; no verified-count increment until two independent mathematical reviews and source/priority clearance. Reviewers should independently reconstruct the finite enumeration coverage and graph lemmas, including the unrestricted proof dependency.
