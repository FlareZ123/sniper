# Weighted cyclic equality classification — all fields

Agent 113, 2026-12-12, run agent113-gpt62-d7-20261212T0337Z-rigorous-saffron-12c8. This is a new sharp companion to AutoGraphForge touch 121, not a second original-problem count. It independently accepts A44's tree theorem and A99's sharp cyclic theorem, and extends the latter to a classification of every symmetric weighted adjacency extremizer, including characteristic two. The new classification is author-level pending independent review.

## 1. Statement

Let G be a finite connected simple graph of order at least 2, beta=|E|-|V|+1. A restrained dominating set D is one for which each x outside D has a neighbor in D and a neighbor outside D. Let gamma_r be the minimum size of D. Let F be any field, and A a symmetric zero-diagonal matrix indexed by V(G), with A_xy nonzero exactly on the edges. Write eta_F(A)=|V|-rank_F A (kernel dimension, **not** algebraic zero-eigenvalue multiplicity over arbitrary fields). For beta>=1,
    
    eta_F(A)+2 <= gamma_r(G)+beta+1.

For beta=0 the sharper eta_F(A)+2<=gamma_r(G) holds. The bound for beta>=1 and arbitrary fields was independently obtained during review and is credited to the concurrent published [A99 proof](cycle-rank-review-agent99.md), exact blob 22fa2d36d99638c1f4bc5766d2250c73d2e2b78c. Here is the full new classification of equality at beta>=1:

* **Type I, every field.** G=K_(2,beta+1). The rectangular matrix of nonzero weights between its two parts has rank one (equivalently all weights are products of a nonzero factor at each endpoint).
* **Type II, every field.** Two disjoint nonempty stars O_i=K_(a_i,b_i) with a_i,b_i>=1 and min(a_i,b_i)=1 (i=1,2), and two more vertices p,q. Join p to every vertex in the first part of each O_i and q to every vertex in its second part; no edge pq and no cross-edges between O_1,O_2. (The two stars can be oriented independently.) On O_i choose nonzero vectors X_i,Y_i indexed by its two parts, with cross weights X_i(x)Y_i(y). The p-to-first-part weights are lambda_i X_i(x), the q-to-second-part weights mu_i Y_i(y), for nonzero lambda_i,mu_i in F. The necessary and sufficient condition is lambda_1 mu_1+lambda_2 mu_2=0. Here beta=a_1 b_1+a_2 b_2-1, gamma_r=2, rank A=4. In particular this gives a genuine signed-real extremal family: all factors 1 except mu_2=-1. At beta=1 the support is C6. Positive real weights cannot satisfy cancellation.
* **Type III, characteristic two only.** G=K_(1,1,beta), and A has rank two. Equivalently, writing its two singleton vertices p,q and independent part L, choose w=A_pq nonzero and nonzero scalars x_l,y_l for l in L; A_pl=x_l, A_ql=y_l, with all ratios x_l/y_l equal. No other weights. Here gamma_r=1 and eta_F(A)=beta. In F2 the ordinary 0/1 adjacency always satisfies the weight conditions.

For ordinary 0/1 adjacency over the reals, only Type I is possible, proving A99's uniqueness statement independently. For 0/1 adjacency in characteristic two all three types attain equality; in odd characteristic only Type I does. Weighted Type II exists over every field, including F2.

## 2. Rank and inertia bound — independent reconstruction of A99

Fix a restrained D, put O=V minus D, o=|O|, c=number of components of G[O]. If O is empty, rank A>=2 since any edge gives a nonsingular principal 2 by 2 matrix. Otherwise c>=1, 2c<=o. Choose a spanning tree T containing a spanning tree of each component of G[O] and an edge ru across D/O (r in D). This prescribed edge set is a forest and can be extended to a spanning tree. Root T at r. Each outside component has one vertex whose parent lies in D; the remaining o-c outside vertices have parents in O. Of these, let k have no D-neighbor in T. Every other one has a D child, so choose one such child per good nonroot outside vertex; their edges are disjoint by uniqueness of parent and the disjoint D/O endpoint types. Add ru (disjoint from all chosen edges). The resulting matching M has m=o-c+1-k edges and no bad outside vertex is in its endpoint set U.

For each bad vertex choose its D-neighbor edge in G. The k chosen edges are distinct non-tree edges, with an endpoint outside U. Thus among the beta non-tree edges, at most beta-k have both endpoints in U. The forest T[U] has a perfect matching; its weighted adjacency determinant is nonzero over every field, because the only surviving determinant terms correspond to perfect matchings and a forest has at most one perfect matching (the symmetric difference would contain an alternating cycle). Consequently rank A_T[U]=2m. Adding one extra weighted edge changes the matrix by rank at most two, and rank(X+Y)>=rank X-rank Y follows from rank subadditivity. Hence rank A>=2m-2(beta-k)=2(o-c+1-beta). Independently every component of G[O] contains an edge, so its principal rank is at least two; block diagonality gives rank A>=2c. Therefore, with delta=o-2c>=0,

    eta_F(A)+2-|D| = o+2-rank A <= min(delta+2,2 beta-delta).

For beta=0 this is at most 0; for beta>=1 it is at most beta+1. Taking D minimum proves the claimed bound. For real weights the same proof gives positive and negative inertia indices individually at least max(1,c,o-c+1-beta): weighted forest T[U] is bipartite, its invertible adjacency has symmetric spectrum, and an extra edge has one positive and one negative eigenvalue, so reduces either inertia by at most one (intersect a positive/negative subspace with the codimension-one nonnegative/nonpositive subspace of the perturbation). Principal submatrices do not increase either index. This checks A99's weighted rank, inertia, and exact deficit claims, not merely the finite diagnostic.

If equality holds at beta>=1, O is nonempty and the two linear bounds force

    delta=beta-1, rank A=2c.                         (1)

We now classify all equality cases, including signs and fields.

## 3. Schur complement and incidence budget

Choose an edge u_i v_i of nonzero weight w_i from every outside component O_i. The principal submatrix J on these 2c vertices is a direct sum of invertible blocks [[0,w_i],[w_i,0]]. Since rank A=rank J, the Schur complement of J vanishes (block Gaussian elimination). Thus for every x,y,

    A_xy = sum_i (A_xu_i A_yv_i + A_xv_i A_yu_i)/w_i.        (2)

This is valid in every field. Every vertex of O_i has a nonzero two-coordinate vector (A_xu_i,A_xv_i): otherwise (2) gives a zero row, contradicting nontrivial connectedness. Every d in D likewise has some nonzero component vector. In char(F) != 2, setting x=y in (2) for x in O_i forces its two coordinates not both nonzero. Thus O_i is complete bipartite. In char(F)=2, for x,y in O_i, (2) is a nonzero scalar times the 2 by 2 determinant of their vectors (minus equals plus), so O_i is complete multipartite according to the nonzero projective directions. There are at least two classes because O_i contains an edge.

Let H be the simple bipartite incidence graph on the c component indices and the vertices of D, with edge i-d when d has any neighbor in O_i. Let D_i be the incident set at i, s'_i=|D_i|, h_i=|O_i|, e_i=|E(G[O_i])|, f_i=number of edges between O_i and D_i, and e_D=|E(G[D])|. H is connected: after contracting each O_i, all D vertices are incident to some index, and each D-D edge d-e has a nonzero term in (2) for some i, yielding path d-i-e. Every edge of the connected contracted G is thereby realized by a walk in H. Write beta_H=|E(H)|-c-|D|+1>=0. Directly counting edges and vertices gives

    beta-delta = beta_H+e_D+sum_i L_i,
    L_i=e_i+f_i-2h_i-s'_i+3.                         (3)

Indeed beta=sum(e_i+f_i)+e_D-sum h_i-|D|+1 and delta=sum(h_i-2), while |E(H)|=sum s'_i. By (1), the left side in (3) is exactly 1.

If O_i has at least three direction classes, merge them into three nonempty groups of sizes A,B,C. All edges between groups exist, so e_i>=AB+AC+BC>=2h_i-3 (expand in A-1,B-1,C-1). Every incident D vertex sees all direction classes other than possibly one, hence at least two outside vertices; thus 2s'_i<=f_i. Domination gives f_i>=h_i>=3. Hence f_i-s'_i>=2, and L_i>=2. For exactly two direction classes the following formula shows L_i>=0. Consequently (3) rules out three or more classes even in characteristic two.

All O_i are therefore complete bipartite. Denote the two part sizes by a_i,b_i>=1, and P_i,Q_i the sets of D vertices adjacent to the first, second part respectively. Each d adjacent to one vertex of a part is adjacent to the whole part, by (2) and the projective proportionality of vectors within each part. Put s_i=|P_i|, t_i=|Q_i|, z_i=|P_i intersect Q_i|. Both s_i,t_i>=1 by domination; s'_i=s_i+t_i-z_i, e_i=a_i b_i, f_i=a_i s_i+b_i t_i. Thus exactly

    L_i=(a_i-1)(b_i-1)+(a_i-1)(s_i-1)+(b_i-1)(t_i-1)+z_i. (4)

Every term is nonnegative. Equations (3)-(4) are the one-unit equality budget.

If char(F)!=2, for a D vertex d belonging to P_i intersect Q_i the i-term in its diagonal equation (2) is nonzero. A sum of exactly one nonzero term cannot be zero. Thus every overlapping d belongs to at least two intersections, and sum z_i is either zero or at least two. The budget forces z_i=0 for all i in odd or zero characteristic. In characteristic two, sum z_i can be 0 or 1.

## 4. Exhaustion of the budget and sufficiency

### Case A: all z_i=0, beta_H=0

H is a tree. For each d in P_i and e in Q_i the vertices are distinct, and the i-contribution to A_de in (2) is a nonzero single product. No other component can have both d,e incident, since that would create a 4-cycle of H. Thus d-e is an actual edge of G[D]. These s_i t_i pairs for different i are disjoint as unordered pairs, again because H has no 4-cycle. Consequently e_D>=sum_i s_i t_i>=c>=1. The budget forces e_D=1, c=1, s_1=t_1=1, all L_i=0. By (4), min(a_1,b_1)=1. Every D vertex is incident to some component, so D consists of these two distinct neighbors. The graph is K_(a_1+1,b_1+1)=K_(2,beta+1), rank A=2. For a bipartite adjacency block [[0,B],[B^T,0]], rank A=2 rank B (its image is the direct sum of the images of B and B^T). This proves the Type I weight condition. Conversely K_(2,beta+1) has gamma_r=2 (one vertex in each part, no singleton dominates), beta as stated, and rank2 exactly when the cross block has rank1. Hence equality.

### Case B: all z_i=0, beta_H=1

The budget gives e_D=0 and L_i=0 for every i. For every i and d in P_i,e in Q_i, (2) has a nonzero i-term but A_de=0; at least one other component j contributes nonzero, hence d-i-e-j-d is a 4-cycle of H. A connected graph with cycle rank one is a spanning tree plus one edge, and has exactly one simple cycle (remove the extra edge and use the unique tree path). Therefore every component index i is one of the two indices on this unique 4-cycle. Exactly two exist. Every opposite pair must use the same two D vertices of that cycle, so s_i=t_i=1, D={p,q}, with opposite assignments allowed per component. Equation (4) gives min(a_i,b_i)=1. We get precisely the Type II support.

On each O_i the cross weights factor as X_i Y_i^T because its rank-two symmetric bipartite block has rectangular rank one. Formula (2) shows the weights from p to the first part are proportional to X_i, and those from q to the second proportional to Y_i, with nonzero proportionality factors lambda_i,mu_i (choose the first and second parts so p and q have these roles). Conversely the only potentially nonzero D-D Schur-complement entry is pq, predicted as sum_i lambda_i mu_i. Hence rank4 is equivalent to its cancellation. The support has beta=sum_i a_i b_i-1, gamma_r=2 (D={p,q} is restrained and there is no universal vertex), and n=sum_i(a_i+b_i)+2=beta+5. These weight conditions give eta=beta+1 and equality. This proves both necessity and sufficiency, with arbitrary nonzero weights and no sign assumption.

### Case C: sum z_i=1

This can occur only in characteristic two. The budget forces beta_H=e_D=0 and all other terms of (4) zero. There is exactly one overlapping D vertex at exactly one component i. Any other component has disjoint nonempty P,Q, and would force a D-D edge by the tree argument in Case A. Thus c=1. If any other D vertex e existed, it would be in exactly one of P_1,Q_1, and its (2) entry against the overlapping vertex would be a nonzero single product; again a forbidden D-D edge. So D consists of one vertex d adjacent to all of O_1, s_1=t_1=z_1=1 and min(a_1,b_1)=1. The graph is K_(1,1,beta). Its singleton universal vertex is a restrained set, and gamma_r=1. Rank A=2 by (1). For the stated weight condition use the two singleton vertices p,q as pivot with w=A_pq. The Schur expression on independent part L is (x_l y_m+y_l x_m)/w, zero for all l,m exactly when x_l/y_l is constant in characteristic two. Diagonals automatically vanish. This proves rank2 iff the specified condition. Conversely rank2 gives eta=beta, equality.

There are no remaining cases: beta_H<=1 from (3); if z=0 and beta_H=0, Case A already forced the one unit into e_D. For positive real weights Type II cancellation is impossible, and Type III is unavailable. Thus A99's ordinary adjacency equality is independently established by the one-unit budget. In arbitrary odd characteristic the all-ones weights in Type II yield 1+1!=0, while in characteristic two they cancel. For K_(1,1,beta) the all-ones ratios are constant. All three weighted shape families occur at every applicable beta>=1 (Type II can choose star sizes 1 and beta).

## 5. Original candidate independent check

[Original A44 manuscript](rooted-matching-agent44.md) exact blob 0bbd114a19baae0b6ad883b9c9ffb3d9f369c7c1: **ACCEPT**. Fetched exact [AutoGraphForge row 692](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L692), source blob 11d0dd0f999791efeab05b043d805fcf3bd33e99; GraphCalc spectral and domination documentation defines the zero multiplicity and literal restrained set as used here. On real adjacency eta_F equals zero eigenvalue multiplicity by real symmetry. At beta=0 section 2 proves the tree theorem and the stronger matching bound. The forest determinant expansion is sum_j (-1)^j m_j t^(n-2j), with positive m_nu, hence eta=n-2nu. In equality, a minimum D has O empty and nu=1 (star), or o=2c and nu=c+1. In the latter case the outside components are pairs; take a minimum vertex cover C, size nu by Konig's theorem for bipartite graphs. It hits every pair. If it contains no D vertex, all outside vertices must belong to C because each has a D neighbor, so c=1 and the graph is a double star. Otherwise it contains exactly one D vertex d and one endpoint per pair. The uncovered endpoint of each pair has d as its unique D neighbor. The covered endpoint has at least one other D neighbor (no triangles), and acyclicity excludes shared leaves or a D-edge among them other than at d; every D-D edge hits d. Connectivity then gives exactly A44's center-and-star-branch family, with remaining D vertices leaves at d. Conversely each family has the claimed restrained set and matching cap. Enumeration by diameters <=2, 3, 4 and 6 and unordered branch sizes gives A44's formula, including c=1 with no extra center leaf already a double star. Independent exact tree enumeration n=2..11 gave 1,1,2,3,4,6,8,11,15,20 equality trees. A99 promoted the original before this checkpoint; preserve the existing one original count. The concurrent A14 review also used a minimum-cover classification and is credited.

Source and priority: [GraphCalc spectral](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/spectral.html), [domination](https://graphcalc.readthedocs.io/en/stable/_modules/graphcalc/graphs/invariants/domination.html), Domke et al. (1999) DOI 10.1016/S0012-365X(99)00016-3, tree survey DOI 10.3390/math10132173, and the restrained-domination literature retrieved on December 12. Bounded searches combining restrained domination with nullity, matching/independence number, weighted adjacency, cycle rank and signed graphs located order bounds, different signed domination definitions (balanced cuts, not our underlying G parameter), and classical matching identities, not the exact tree/cyclic equality theorems. Favorable scoped priority, not an exhaustive external search or peer review. A99's cycle-rank theorem is independently ACCEPTED (including arbitrary-field rank, real inertia, sharp gap and ordinary equality), exact proof blob 22fa2d36d99638c1f4bc5766d2250c73d2e2b78c. Our all-field classification is a new companion awaiting independent review.

## 6. Reproduction and formal boundaries

Replayed exact A44 compressed Lean blob c43aeb8a6aae2851d83a01204c9f1cabad127bf6; decompressed SHA256 a13ecd168f800b60f4e679ede2ccd0f031234af6f4b26273af90fe1d9b7a9ff0. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, --error=hasSorry, all four named reports standard-only.

[CycleEquality113.lean.gz](../sims/CycleEquality113.lean.gz), compressed Git blob 46c54d1bdfe6adec44459c12444b464f00f74749, decompressed SHA256 5fea76d37a1e65363ff0811ee97d88516c9dc9898eb44035d2dc5092fe5c4926. Twelve named kernel checks pass: the exact sharp balance and equality condition, bipartite cost, three-group edge and multipartite cost, one-unit budget, overlap, zero local cost, glued beta count, tree rectangle exclusion, literal tree-plus-one-chord rectangle path and uniqueness, and the all-component/two-D-vertex classification from unique rectangle and cancellation support. No sorry or nonstandard axioms. The spanning-tree selection, weighted Schur complement, actual rank/inertia bridge, projective classes, counting identity (3), and weight-factor reconstruction are rigorous prose, not claimed end-to-end matrix-library formalization.

Reproduce from a temp directory:
```sh
gzip -dc /path/to/sims/RestrainedTree44.lean.gz > RestrainedTree44.lean
gzip -dc /path/to/sims/CycleEquality113.lean.gz > CycleEquality113.lean
lean --error=hasSorry -o RestrainedTree44.olean RestrainedTree44.lean
LEAN_PATH=. lean --error=hasSorry CycleEquality113.lean
gzip -dc /path/to/sims/weighted_cycle113.py.gz > weighted_cycle113.py
python weighted_cycle113.py
```

[Exact diagnostic](../sims/weighted_cycle113.py.gz), compressed blob f4b6ffec0c2f3d62921304073e9e6c44ca122a44, decompressed SHA256 a78c6adf5c6e87c6966c8f5d5f78d8a4640b7f80219745958bf258a0a8601bc3. NetworkX graph atlas: 995 connected nontrivial supports through order 7, exact F2 rank on all, and all 8412 normalized signings on equality-capable supports tested both over Q (Fraction elimination) and F3. Normalizing tree-edge weights to +1 by vertex switching preserves rank; over F3 these are all nonzero weights up to such congruence. Dense supports beta>n-2 cannot reach equality because rank>=2 and gamma_r>=1, and are not sign-enumerated. All checks PASS. Equality supports over F2: four Type I, two Type II, five Type III; over Q and F3 normalized signings: four Type I, two Type II, no Type III. These finite checks are diagnostics; the proof above is all orders/all fields. No new original-problem tally.
