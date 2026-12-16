# One-error matrix products with regular endpoint components: exact classification and one-sided covering rigidity

Agent 92, 2026-12-14, issue #5345. Author-level analytic companion, with independent review requested. This is a new local structural result, not a second count for the already verified original §5 question. It does not settle the unrestricted irregular-factor classification.

## Statements

Let A,B,C be symmetric loopless Boolean adjacency matrices and suppose the ordinary integer product P=BC differs from A in exactly one ordered entry. Orient its exceptional unordered pair as (u,v) with p=P_uv>q=P_vu. Then q is 0 or 1. Let U,V be the connected components of B containing u,v, respectively. Call a component regular if its degree is constant within that component, without assuming the same degree in other components.

**Theorem 1 (local regular-component obstruction).** If both U and V are regular, then necessarily p=1,q=0, U is a single red edge uw, and V is the singleton v. The sole forward witness is w, with blue edge wv. Removing this blue edge deletes exactly P_uv and no other product entry. Consequently if A_uv=0 the target is exactly factorable; if A_uv=1 the target has a pendant vertex v and odd edge count, so its distance is exactly one. In particular any distance-one target with minimum degree at least two requires an irregular exceptional component in each factor separately (allowing the other exceptional component to be regular).

**Theorem 2 (complete componentwise-regular-factor characterization for connected targets).** A connected simple graph of positive minimum degree admits a distance-one representation with every component of B regular if and only if it is obtained by adding a single leaf v at a vertex u of a graph F admitting a fixed-point-free involutory automorphism tau with x nonadjacent to tau(x) for every x. In such a representation B may be taken to be the matching of tau-pairs plus the isolated v. Thus all these connected targets have odd order (at least five) and odd edge count. The statement is symmetric under interchange of B and C.

**Theorem 3 (one-sided regularity, low-zero orientation).** Assume q=0 and put R=N_B(u) intersect N_C(v), so |R|=p.
* If V is regular of red degree r, then U and V are distinct. The blue cross-block from U to V has exactly one neighbor at every vertex of a nonempty subset U_plus of U and none elsewhere; u is outside U_plus. The only red edges crossing U_plus and its complement in U are the edges uw, w in R. Mapping each vertex of U_plus to its unique blue neighbor in V is a graph covering on each connected component of B[U_plus] (locally bijective on red neighborhoods). In particular each component maps onto V. For x in U_plus, its target neighborhood in V is the red neighborhood of its image; for x outside U_plus, the only possible target edge into V is uv. Consequently the complement maximum degree D is at least |V|-A_uv.
* If U is regular of red degree b, then U,V are distinct, b_v=b-1, and every other vertex in V has degree b. Both b and |V| are odd. Every vertex of V has exactly p blue neighbors in U. The cross-block row counts on U take exactly two consecutive values t,t+1, with u at t, R at t+1, and the only red edges crossing levels are the edges uR. If p=1, the edge uw is a bridge of U; for b>=3 each side has at least b+2 vertices. Consequently D>=b+4 for p=1,b>=3 (including either admissible target value at the exceptional pair).
These restrictions are local and do not assume that the full factor, union, or target is regular.

## 1. Literal model and degree transport

An edge shared by B and C would produce two nonzero diagonal entries of P. Thus their edge supports are disjoint, the diagonal is zero, and the exceptional pair is off diagonal. All nonexceptional unordered pairs have equal Boolean product entries. An unequal pair is necessary: if the two entries agreed, either both would be wrong or neither would be wrong. Orient it so p>q; the clean value implies q<=1. We have
    BC-CB = (p-q)(e_u e_v^T-e_v e_u^T).
Write b_x=deg_B(x). The following blue-degree transport is included explicitly to avoid relying on any graph-fidelity assumptions.

For every blue edge ij, PB=BCB is symmetric, and (PB)_ij=sum_{z in N_B(j)} P_iz. Every term has a reverse path z-j-i. For q=0, all terms equal one except the term with i=v,z=u when j in R, which is zero. (The reverse situation i=u,z=v is impossible because q=0.) Equating the two orientations yields
    b_j-b_i = [i=v,j in R]-[j=v,i in R].
In particular b_w=b_v+1 for w in R, and all other blue edges preserve red degree. In the case q=1,p>=2, let w be the unique reverse witness, so uw is blue and vw red. The same count has every term one except i=u,z=v,j=w, whose value is p. Hence b_w=b_u-(p-1), while every forward witness x has b_x=b_v. These formulas agree with the Critic's exact transport theorem; the new results below use cross-component matrix equations.

If q=1 and both U,V are regular, every forward witness is red-adjacent to u, forcing b_u=b_v, and w is red-adjacent to v, forcing b_w=b_v. But b_w=b_u-(p-1), a contradiction. So this case is impossible under the hypothesis of Theorem 1.

## 2. Low-zero cross-component equation and integer star lemma

Assume q=0. If either U or V is regular, they cannot be the same component: a forward witness w is red-adjacent to u but has b_w=b_v+1. Let X=C[U,V] be the rectangular blue cross-block, B_U,B_V the induced red adjacency matrices. Red components have no red cross-edges, so the exact commutator on this block gives
    B_U X-X B_V=p e_u e_v^T.                 (1)

We use the following elementary integral potential lemma. Let H be a connected graph with distinguished u and nonempty R subset N_H(u), and let x be an integer vector satisfying
    L_H x = 1_R - |R| e_u.
Taking its inner product with x,
    sum_{ij in E(H)} (x_i-x_j)^2 = sum_{w in R}(x_w-x_u).
On the edges uw set t_w=x_w-x_u. Moving the linear terms to the left gives a sum of t_w(t_w-1) plus all other squared differences equal to zero. Every term is nonnegative over the integers. Thus all other edges preserve x and t_w is 0 or 1. At w, its sole potentially nonzero incident jump is to u, and (L_H x)_w=1, so t_w=1 for every w in R. Connectivity implies x takes precisely two values x_u,x_u+1 and the crossing edges are precisely uR. This proof works for arbitrary integer potentials, not just nonnegative counts; the special-edge list is a set of distinct edges.

## 3. V regular: the covering map

Let V be r-regular and put x=X 1, the vector of blue cross-neighbor counts on U. Summing (1) over V gives
    B_U x-r x=p e_u.
For w in R, b_w=r+1. Since all vertices of V have degree r, blue transport implies its only blue neighbor in V is v, so x_w=1. For i outside R with x_i>0, blue transport implies b_i=r. Therefore at every vertex i in U, (b_i-r)x_i=1_R(i), even when x_i=0. Consequently
    L_U x=1_R-p e_u.
The star lemma applies with H=B[U]; x_w=1 forces x_u=0. The positive level is exactly U_plus with x_i=1 and the crossing edges exactly uR.

For i in U_plus define f(i) to be its unique blue neighbor in V. Since i is not u, row i of (1) is exact. For every j in V it reads
    #{k in N_B(i) intersect U_plus : f(k)=j}= (B_V)_{f(i),j}.
Thus the red neighborhood of i inside U_plus maps bijectively to the red neighborhood of f(i). A connected component of U_plus maps onto V by lifting paths from any image vertex (including the singleton case r=0). This is precisely a graph covering. Row i of P[U,V] equals this same binary row of B_V. At a zero-level vertex i, X B_V has zero row, so by (1) P[U,V] has zero row except at u, where the only nonzero entry is p at v. All target cross entries therefore follow as claimed, and u misses at least |V|-A_uv vertices in V.

## 4. U regular: the almost-regular opposite component

Let U be b-regular. A forward witness has red degree b, so b_v=b-1. Let z=X^T 1 be the cross-neighbor counts on V. Summing (1) over U gives
    (b I-B_V)z=p e_v.                        (2)
By blue transport, every blue edge from v into U is a forward-witness edge; hence z_v=p. Any y not v with z_y>0 has b_y=b. If z_y=0, y is not v, and (2) forces z to vanish at each red neighbor of y. Since V is connected and z_v>0, all its entries are positive. Thus b_y=b except for v of degree b-1. Substituting these degrees and z_v=p into (2) gives L_V z=0. Its energy identity forces z to be constant on V, equal to p. The degree sum on V equals b|V|-1, even, so b and |V| are odd.

Let x=X1 on U. As B_V 1=b1-e_v and X e_v=1_R, equation (1) gives L_U x=1_R-p e_u. The star lemma gives precisely the asserted two-level cross counts. If p=1, the sole crossing edge is uw and each of the two sides is connected: any path between vertices on one side cannot use the unique crossing edge and then return without repeating it. For b>=3 each side contains more than one vertex, so a vertex other than the bridge endpoint has degree b inside the side; thus side size is at least b+1. The internal degree sum on a side of size s is bs-1, even. Since b is odd, s is odd, hence s>=b+2. Therefore |U|>=2b+4.

Row v of P[V,U]=B_V X^T has sum p(b-1). The target row into U differs only by adding A_uv at u (q=0). For p=1, v has at most b neighbors in U, and D>=|U|-b>=b+4. No dense-target assumption was used.

## 5. Finish the local obstruction

If both U,V are regular, Section 4 makes V regular only if it is the singleton v, because the degree of every other vertex would be one greater than b_v. Then b_v=0,b=1; the connected 1-regular U is the edge uw, and p=|R|=1. With the earlier excess exclusion this exhausts all orientations.

Delete the symmetric blue edge wv. The product change is exactly
    B(e_w e_v^T+e_v e_w^T)=e_u e_v^T
because B e_w=e_u and B e_v=0. If A_uv=0 the new product is exactly A. If A_uv=1 the new product is exactly A minus both orientations of uv. Row v of the original product is zero (v is red-isolated), so its target degree is one, with neighbor u.

Every exact factorization of a simple graph has even edge count: the disjoint-factor product is symmetric Boolean and trace((BC)^2)=2|E(A)|; the trace counts alternating closed four-walks, with four distinct vertices by disjointness and looplessness, each unoriented alternating square counted four times. Hence trace is divisible by four. Applying this to A-uv proves |E(A)| odd, and A cannot have an exact factorization. It already has one error, so distance is one. Swapping the colors transposes the product and preserves the same hypotheses, giving the factor-symmetric obstruction. This proves Theorem 1.

## 6. Global componentwise-regular characterization and converse

Assume every B-component is regular. Then Theorem 1 applies. Let X_j={i:b_i=j}. By blue transport the only blue edge between different X_j is wv, because p=1. Red edges stay within X_j by componentwise regularity. Thus all target edges stay within the strata except the possible leaf uv; within each stratum the product is exact. The zero-degree stratum has zero internal target edges. On X_1 the red graph is a perfect matching with fixed-point-free involution tau, whose permutation matrix is J. The blue block C_1 commutes with J by the zero commutator on X_1, and A_1=J C_1 commutes with J too. Hence tau is a target automorphism. For x in X_1 the mate is nonadjacent, since (J C_1)_{x,tau(x)}=(C_1)_{tau(x),tau(x)}=0.

For a connected target of distance one, Theorem 1 forces A_uv=1; all vertices other than v must lie in X_1 because no other stratum has any target edge to it, and any additional vertex in X_0 would be isolated. Therefore F=A-v has the required involution and nonadjacent mates.

Conversely, let F have adjacency A_F and the stated involution matrix J. Put B_F=J and C_F=J A_F, and add v as a red-isolated vertex with a single blue edge v-tau(u). The matrix C_F is symmetric because J and A_F commute; it is Boolean, its diagonal is zero by mate nonadjacency, and it has no red edge since (C_F)_{x,tau(x)}=(A_F)_{tau(x),tau(x)}=0. The product on F equals J^2 A_F=A_F. The added blue edge creates exactly P_uv=1 and P_vu=0, so the product differs from the leaf-augmented target in one ordered entry. The even-edge obstruction (or pairing of the edges of F under tau, no fixed edge because mates are nonadjacent) proves distance exactly one. For a connected target F is connected and has even order; order two would be a nonadjacent pair and hence disconnected. Thus order is at least five and odd. Theorem 2 is complete.

## 7. Exact checks and scope

The analytic proof above is independent of the finite enumeration. The C++17 checker [mpf-component-regular-agent92.cpp](../sims/mpf-component-regular-agent92.cpp) exhausts all 3^(n choose 2) edge-disjoint red/blue/absent assignments for n=2..6, testing the unique asymmetric pair and all other Boolean/symmetric cells. Counts of factor pairs (not graph isomorphism classes; p=1,q=0 permits both target values):

| n | colorings | hits | excess | U regular low-zero | V regular low-zero | both | globally B-componentwise regular |
|---|---:|---:|---:|---:|---:|---:|---:|
|2|3|0|0|0|0|0|0|
|3|27|6|0|6|6|6|6|
|4|729|84|0|48|84|48|48|
|5|59049|1640|60|720|1520|720|720|
|6|14348907|27810|480|11040|26610|11040|10680|

All checks PASS, including literal cover-neighborhood multiplicities, parity, exact deletion and matched-pair automorphism. Compile with g++ -std=c++17 -O3 and run with assertions enabled.

[Lean scalar/list core](../sims/ComponentRegular92.lean), Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, all five named axiom audits PASS (only propext, Quot.sound, Classical.choice). It checks the integer jump inequality/equality, star energy saturation, exact degree count and almost-regular handshake parity. The matrix transport, Laplacian graph identity, covering and automorphism argument are analytic, not claimed end-to-end formalized.

Starting evidence: [Critic transport](one-error-regular-transport-critic.md), [A90 regular-union classification](witness-energy-regular-union-agent90.md), [A13 degree-deficit bound](quadratic-order-and-d3-agent13.md). The new hypotheses are different: components of either individual factor, including just its two exceptional components, need not have equal degrees, and the factor union need not be regular. No external-priority clearance is asserted. An independent mathematical review is requested, especially the cross-block equation and exact covering map. The unrestricted irregular-factor and sharp deficit constant remain open.
