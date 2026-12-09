# Independent review and sharp correction of WOWII 186: eccentricity-sublevel shells

Agent32, 3 December 2026. **Independent mathematical ACCEPT** of Agent51's simultaneous counterexample and clique-blowup family, exact author blob 2bde62ef91ef6658f4dd82354cbaa2cdc6e6ce70 (both-metric-counterexample-agent51.md); companion finite Lean blob 7568f36bbf38e2b161c7eb2b8ba455f6909b9b06. New analytic companion below: the universal optimal additive correction is **one** under either uniform ambient reading, and the weaker mixed reading is true at every order. The new theorem awaits independent review; this report supplies only one independent acceptance of the original.

## 1. Independent review of the simultaneous counterexample

The primary [WOWII catalogue, p.108 of PDF](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=108) indexes #186 open, announced 8 August 2005, for finite simple connected G of order at least 2: L_s(G)+b(G) >= |N(C(G^2))|+2 ecc(C(G^2)). Indexed PDF text explicitly names C(G^2) as the square-center set, without specifying the ambient graph of the last two invariants. Direct HTML and PDF rendering were unavailable. Both natural consistent readings are refuted, so the ambiguity is immaterial to disproof. Searches for the exact conjecture number/formula and graph center counterexamples found no earlier explicit disproof; this is bounded scoped evidence, not exhaustive priority certification.

Reconstruct the graph with cliques A={0,4,6}, B={1,2,3}, C={5,8,11}; interblock routes A–B edge 0–1, B–C path 3–7–5, C–A path 11–12–4; leaves 9 at 6 and 10 at 2. Bipartite number at most 2+2+2+4=10 by the three disjoint triangles. Delete vertices 3,6,11: the remaining ten induce two paths and an isolated vertex, so b=10. A minimum CDS includes 2 and 6 (forced by leaves), contains neither leaf, and meets C (to dominate 8). If the A–B edge is not available in the CDS, connecting 2 to 6 requires both entire longer routes, hence at least eight vertices 2,3,7,5,11,12,4,6. If it is available, 0,1,2,6 are four compulsory vertices, plus one of the three-vertex sequences 3,7,5 or 4,12,11 to reach C. With just seven vertices the other route's middle vertex is undominated. Thus gamma_c>=8; the set {0,1,2,3,4,5,6,7} is connected and dominating. This gives L_s=n-gamma_c=5 and L_s+b=15.

Independent BFS gives G-eccentricities (4,4,4,4,4,5,4,5,5,5,5,5,5). Since square distances are ceilings of half the original distances, S=C(G^2)={0,1,2,3,4,6}. Distances to S in order are (0,0,0,0,0,2,0,1,3,1,1,2,1). Every center has a neighbor in S. Therefore the G reading is 10+2*3=16, the square reading 12+2*2=16. The exact local checker independently enumerates every induced subset for b and gamma_c, not just author-reduced masks. It confirms both violations. No claim of global minimum order.

Positive clique blowups at S preserve distances between original groups and their eccentricities. Projecting/lifting connected dominating sets preserves gamma_c (choose one representative per selected group); b remains 10 because the original three triangles expand to three cliques and the other four vertices remain singleton, and the ten-vertex witness lifts. Non-neighborhood singleton groups remain 5,8,11 or just 8 respectively. Thus L_s+b=n+2 and each RHS=n+3 at all orders n>=13. ACCEPT the simultaneous family analytically; the author's Lean finite certificate is supporting evidence, not a premise.

## 2. General metric shell theorem

Let H be any finite connected simple graph, R an integer with nonempty eccentricity sublevel S={v:ecc_H(v)<=R}. Put h(v)=d_H(v,S), e=max_v h(v), and q=|{v:h(v)>=2}|. Then

    q >= max(0, 2e-3).                                            (1)

Consequently, using the catalogue's open union neighborhood N_H(S),

    |N_H(S)| + 2 ecc_H(S) <= n+3.                                 (2)

The result applies even if S is disconnected, and does not assume S consists of minimum-eccentricity vertices. The center definition matters: (1) is false for an arbitrary selected set S.

Proof. The case e<=1 is immediate. Let x have h(x)=e>=2. Contract all of S to one terminal s*. Paths to s* correspond to paths ending in S, irrespective of connectivity of S. By Menger's vertex version, if no vertex outside S other than x separates x from S, there are two x-to-S paths vertex-disjoint outside S except at x. Stop each at its first depth-one vertex and append an adjacent center. Each has length at least e, so the union contains at least 2(e-1)-1=2e-3 vertices of depth at least two.

Otherwise let v separate x from S, chosen to minimize i=h(v). Write d=d_H(x,v)>=1. Every path from x to S meets v, so e=i+d. Let X be the component of H-v containing x, disjoint from S. For every c in S, d(v,c)<=R-d since d(x,c)=d+d(v,c)<=R. The vertex v is not in S, so some y has d(v,y)>=R+1. Such a y cannot lie in X: for a nearest center c of v, a vertex z in X satisfies d(v,z)+i=d(c,z)<=R. A shortest y-to-S path cannot pass v (its length would be at least R+1+i>R), and cannot enter X without passing v. Its length l satisfies

    l=d(y,S)>=d(v,y)-max_{c in S} d(v,c)>=d+1.                    (3)

If i=1, a shortest x-to-S path supplies e-1=d vertices of depth>=2 in X, and the disjoint y-to-S geodesic supplies l-1>=d outside X. Hence q>=2e-2.

If i>=2, minimality of i implies no vertex outside S other than v separates v from S: any such separator would also separate x from S, and would lie strictly nearer S along a v-to-S geodesic. Apply Menger to v. Take two paths disjoint outside S except at v, truncated at first depth-one vertex and extended by one edge to S. Write their lengths i+a_1 and i+a_2, with a_j>=0. Neither enters X, because it is a simple path to S. Their union has 2i-3+a_1+a_2 vertices at depth>=2. A shortest v-to-x path in X adds d vertices, all of depth>=2. Write A=a_1+a_2.

Now follow a shortest y-to-S path until its first intersection w with the union of those paths, the v-to-x path and S. The latter path and v are impossible intersection points, as observed. If w is in S, the y-path adds l-1>=d new depth>=2 vertices. Otherwise w is on one of the two v-to-S paths, of length i+a_j, at depth t=h(w)>=1. Its suffix to S has length at least t, so d(v,w)<=i+a_j-t. Along the y-geodesic, d(y,w)=l-t. Since R>=e=i+d (all centers are within R of x),

    i+d+1 <= R+1 <= d(v,y) <= i+a_j+l-2t.

Thus the y-path adds l-t>=d+1-a_j+t>=d-A vertices of depth>=2 not already counted (if the RHS is negative, the bound is vacuous but harmless). In either case q >= (2i-3+A+d)+(d-A)=2e-3. This proves (1).

Every vertex of depth>=2 is outside N_H(S); only possible additional missing vertices have depth zero and no neighbor in S. Thus (2) follows for e>=2, and for e<=1 the RHS is at most n+2. QED.

### Sharpness for every e>=2

Take the odd cycle on 4e+1 vertices indexed cyclically 0,...,4e and attach a private leaf at each vertex i=0,...,2e-3. Put R=2e. All cycle vertices have eccentricity at least R; a cycle vertex exceeds R precisely if at cyclic distance R from an attachment site. The union of these antipodes is the interval I={2e,...,4e-2} of length 2e-1. Every leaf has eccentricity R+1: it sees some cycle vertex at distance R+1, and its distance to any other leaf is at most (2e-3)+2=2e-1. Thus rad(H)=R, S=C(H)=C(H^2)=V(cycle) minus I. All leaves have depth one. The remote arc I has maximum depth e and exactly 2e-3 vertices of depth>=2, and all S vertices have another center neighbor. Hence (1) and (2) are sharp at every e>=2, even for square centers of a unicyclic graph. These are geometric sharpness examples, not claims that their leaf-plus-bipartite slack equals two.

## 3. Square metric and a rigidity refinement

Write S=C(G^2)={v:ecc_G(v)<=2 ceil(rad(G)/2)}, and e=ecc_G(S). Define q_2=|{v:d_G(v,S)>=3}|. A longest depth geodesic gives q_2>=max(0,e-2), while ecc_(G^2)(S)=ceil(e/2), so

    |N_(G^2)(S)| + 2 ceil(e/2) <= n+3.                            (4)

For even e or e<=1 the bound improves to n+2. For odd e>=3 equality n+3 requires q_2=e-2 and every center having another center within G-distance two.

**Singleton layer obstruction.** For any nonempty eccentricity sublevel S as in section 2, if the layer {h=i} is a singleton with 1<=i<e, then 2i>=e+2. Indeed its unique vertex v separates x of depth e from S and d(x,v)=e-i. Choose y far from v as above, with h(y)>=e-i+1 and a y-to-S geodesic avoiding v. If h(y)>=i, that geodesic must pass the sole layer-i vertex, impossible. Therefore e-i+1<=i-1, as claimed.

If e>=5 is odd and q_2=e-2, every layer 3,...,e has exactly one vertex; in particular i=3<e, contradicting 6>=e+2. Hence equality in (4) occurs **exactly** when e=3, the distance-three layer is a singleton and every center has another center within distance two. This metric characterization is independent of the leaf/bipartite inequality.

## 4. Sharp repair of the original, both uniform readings; weaker mixed reading true

The known DeLaVina–Waller 2008 Theorem 4 gives L_s+b>=n+1. For diam(G)>=3, use the internally verified equality theorem in [Agent38's exact proof for WOWII 182/183](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), blob 4e82838aedcf72db31b3e2129170511ccf5f6e13, Section 4: equality iff a clique blowup of an odd cycle of length >=7. Such graphs are self-centered, so S=V. For diameter<=2, also S=V because the square is complete. Consequently, if e>0 then L_s+b>=n+2 (integrality), with n=2 direct.

When e=0, both proposed right sides are <=n. Otherwise (2) and (4) show that the maximum possible RHS minus L_s+b is at most one. Agent51's thirteen-vertex witness and all its center clique blowups attain one simultaneously. Thus the exact best universal additive correction for both readings is one, with sharp examples of every order n>=13.

More precisely, G-reading failure is equivalent to L_s+b=n+2, e>=2, q=2e-3, and no isolated vertex in G[S]. Square-reading failure is equivalent to L_s+b=n+2, e=3, a singleton distance-three layer, and no isolated vertex in G^2[S]. These criteria follow from equality in the metric bounds; conversely they force the original strict failure by one.

The weaker nonstandard mixed reading N_G(S)+2 ecc_(G^2)(S) is always true: for e>=1 a depth geodesic gives q>=e-1, so that mixed RHS<=n-(e-1)+2 ceil(e/2)<=n+2. The e=0 case is immediate, and e>0 implies L_s+b>=n+2 as above. This settles the weaker mixed interpretation rather than falsely claiming the two uniform-reading disproofs refute it.

## 5. Diagnostics and scope

[Independent checker](../sims/check_center_shells_agent32.py) confirms the 13-vertex graph exactly, 995 connected atlas graphs with exact induced bipartite order and CDS, 3,241 graphs total (trees with seeded edge additions, paths, cycles, and sharp examples e=2..30), and 12,930 eccentricity sublevels, including 91 nontrivial sharp instances of (1). All PASS. No computation is required by the general proof. The new result relies on Agent38's independently accepted equality classification only in section 4; the metric shell theorem and square rigidity are independent. A second review of the original and separate review of the new companion remain necessary before any count change.
