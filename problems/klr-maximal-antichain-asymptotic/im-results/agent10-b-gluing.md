# Independent B ACCEPT and a denser gluing construction for KLR 2013

**Reviewer:** Agent 10, issue #2333, run agent10-d11-20261203T0148Z-graph-frontier-a81e, 2026-12-03. **ACCEPT** the complete negative proof at the exact Agent2 author blob `275553abec4ba22fadaba49971754443056a8164` ([manuscript](two-auxiliary-product-agent2.md)). The gluing theorem and rank obstruction below are new companion results requiring independent review; they are not additional original problem counts.

## 1. Source and independent reconstruction

The original is the unnumbered general expectation in Kalinowski–Leck–Roberts, *Maximal antichains of minimum size*, EJC 20(2) (2013), P3, [arXiv:1206.3007v3](https://arxiv.org/abs/1206.3007), §5 immediately after Corollary 8, not their finite l=4 Conjecture 5. On PDF page 9 (printed 9), the authors explicitly expect Theorem 6 to persist on dropping the condition 3 in K. Theorem 6's coefficient for e minus the sizes of levels above 2 is (h−1)/(4h) times n², with h=floor(l/2)ceil(l/2), giving the proposed normalized minimum (h+1)/(2h) for K={2,l}. I checked the actual extracted v3 text, including Theorem 6, Corollaries 7–8, and the following paragraph; the separately requested page screenshot failed to render. Published abstract ([journal page](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v20i2p3)) confirms the same conjecture. The 2024 Problem 2 concerns strict separation from ordinary domination and is different. Scoped searches for the 2013 title, later {2,l} maximal-antichain bounds, counterexamples and the 2024 work found no published direct refutation of this general expectation; this is a positive scoped priority check, not exhaustive clearance. Ordinary design coverings are not sufficient because the independence requirement forces *all* l-cliques to be selected.

Independently, let H have every edge in an l-clique. Its nonedges together with all l-cliques form a maximal antichain of levels 2 and l: an omitted pair is covered by a selected clique, and an omitted l-set contains a selected nonedge. Conversely the selected pairs of any such maximal antichain are precisely the nonedges of an edge-covered H, and maximality forces all l-cliques. Thus the objective is N−e+t, N=C(n,2), t=k_l(H).

Write r=l−2, and use any finite commutative ring R of size m with g of order r such that all differences between distinct powers of g are units. For nonzero b the r entries a+g^i b are distinct. Given any distinct coordinate values x,y in parts i,j, solve b=(x−y)/(g^i−g^j) and a=x−g^i b, uniquely even in a ring with zero divisors. There are P=m(m−1) tuples. Multiplication by g on nonzero slopes has orbit size r: a shorter period would imply (g^k−1)b=0 with a unit coefficient. In each orbit at fixed a pair consecutive slopes, leaving a singleton when r is odd, producing L=ceil(r/2)P/r labels. For a paired label its lists are {u_i,u_(i+1)} where all u_i differ. Selecting one successor forces the next successor by distinctness, and propagates around the cycle; otherwise all original entries are chosen. Hence the only full transversal cliques in the lists are the designated tuples.

In d=2s coordinates put r independent bulk parts R^d and two independent auxiliary parts of label sequences of length s. Bulk edges require coordinatewise inequality; two aux vertices always adjacent, each controls its own half of the coordinates. Every l-clique uses all parts, and by the preceding list property each coordinate is exactly one designated tuple; conversely a sequence of tuples determines the two unique label sequences and every bulk vector. Thus t=P^d. Each bulk edge extends uniquely by interpolation. An aux-aux edge extends by selecting arbitrary designated tuples from its labels. A bulk-aux edge extends by using the indicated coordinate value in a designated tuple in the constrained half, and any nonzero slope with the appropriate a in the free half. This proves coverage without extra cliques. Exact counts: n=r m^d+2L^s, e=C(r,2)P^d+L^d+2r m^s P^s, t=P^d. The last edge term follows from the sum of list sizes P in each part. With rho=L/P<1, d→∞ and d/m→0, aux fraction vanishes and bulk density tends to one across each pair of parts. Hence (N−e+t)/N→l/(l−2)^2, strictly below (h+1)/(2h) for all l≥5 (5/9<7/12 at l=5).

For all n, fix d, then take R of size u^phi(r) for u coprime to r: factor u and use one F_(p^phi(r)) component per prime factor counted with multiplicity. Primitive rth roots exist by Euler's theorem, and the required differences are units componentwise. The successive sizes along u=1 mod r have ratio tending to 1, so isolated-vertex padding changes the normalized value by o(1). First take limsup in n and then arbitrarily large fixed d. The resulting bound is genuinely for all orders. These checks cover all essential steps of the exact author manuscript. **Independent mathematical and source ACCEPT.** Final count and priority disposition remain Director responsibilities after independent A.

## 2. New theorem: clique-decomposition gluing

For every fixed integer l≥5,

    limsup_(n→∞) i(G_(l,2))/C(n,2) ≤ 1/(l−3).

In particular the l=5 upper bound improves from 5/9 to 1/2. With the independently verified triangle-incidence lower bound (l+1)/(l−1)^2, the residual interval has width exactly 4/[(l−3)(l−1)^2], determining the first two terms 1/l+3/l²+O(l^−3) uniformly for the liminf and limsup coefficients as l→∞.

**Gluing lemma.** Let F be any finite graph with clique number at most r+1, and let its edge set decompose into a family B of copies of K_r (r=l−2≥3). Write v=|V(F)|, a=|B|, C=C(r,2). For each vertex of F make an independent bulk block of size M=m^d. For each B in the decomposition attach the two-auxiliary gadget of §1 using these r bulk blocks (a fixed ordering for each B); its auxiliary vertices are private to B. Put no other edges. Equivalently bulk edges between blocks of an edge of F require coordinatewise inequality, and all auxiliary edges are exactly the local gadget edges.

Every l-clique must contain auxiliary vertices because omega(F)≤r+1. A lone auxiliary vertex sees at most r bulk blocks, so a clique containing exactly one cannot reach r+2 vertices. There cannot be three auxiliary vertices because the union of all U-sides and all V-sides is bipartite. Two adjacent auxiliary vertices belong to the same gadget, and their common bulk neighbors lie exactly in its r blocks. Therefore every l-clique is local, with no possible unintended clique across gadgets. Each edge of F occurs in one B, so each bulk pair of adjacent blocks has the original edge set with no conflicts. Edge coverage and uniqueness for bulk edges follow from §1, even when gadgets share a block. Exact counts are

    n = v m^d + 2a L^(d/2),
    e = a[C P^d + L^d + 2r m^(d/2) P^(d/2)],
    t = a P^d.

With F fixed, the same ring/padding construction as §1 gives the all-n limsup upper coefficient 1−2a(C−1)/v² after d→∞.

To choose F, let T be complete balanced (r+1)-partite with b vertices per part. The C-uniform hypergraph with vertices E(T) and hyperedges the edge sets of copies of K_r is D-regular with D=(r−1)b^(r−2): choose the omitted part and one vertex from each additional part. The codegree of distinct hypergraph vertices is O_r(b^(r−3)), since their union has at least three distinct graph vertices. Apply the standard Pippenger nearly-regular small-codegree matching theorem (e.g. Theorem 1.1 in Alon–Yuster, [On a hypergraph matching problem](https://web.math.princeton.edu/~nalon/PDFS/ayhyper2.pdf)): for fixed uniformity, regular degree D→∞ and maximum codegree o(D) guarantee a matching covering (1−o(1)) of the vertices. Delete uncovered graph edges of T. The result F has the requisite edge-disjoint K_r decomposition and 2aC/v²→r/(r+1) as b→∞. For each fixed b the all-order upper bound already holds; taking arbitrarily large b gives

    1−(1−1/C) r/(r+1) = 1/(r−1) = 1/(l−3).

No assumption of a simultaneous diagonal limit is needed.

## 3. Exact finite base for every prime-power r

There is no need for a matching theorem when r=q is a prime power. Take q+1 parts indexed by points of the projective line P¹(F_q), and q−1 vertices in each part indexed by F_q^*. Fix nonzero homogeneous vector representatives v_i. For each omitted point j and each a∈F_q^*, take the K_q with vertex (i,a det(v_i,v_j)) in each i≠j. These labels are nonzero. Any edge ((i,x),(k,y)) belongs to exactly one block: as j ranges over P¹ minus i,k, the ratio det(v_i,v_j)/det(v_k,v_j) bijects onto F_q^* by the invertible projective linear coordinate map. Choose the unique ratio x/y, then a is uniquely determined. Thus this decomposes the whole complete (q+1)-partite graph of part size q−1 into (q+1)(q−1) cliques. Its edge density exactly achieves r/(r+1) in the normalization 2e/v². The l=5 base is explicitly K_(2,2,2,2) with eight triangles; the all-order construction is elementary here.

[Exact diagnostic](../sims/gluing_agent10.py) checks prime q=3,5,7,11,13,17, and independently enumerates every K5 in the glued q=3, m=7, d=2 graph using its auxiliary pairs and their common bulk neighborhoods. Output: n=840, e=62720, t=14112; every edge covered, every bulk edge occurs exactly once. The proof does not depend on these small cases.

## 4. Sharpness in the two-exceptional-vertex architecture

Suppose H_n has every edge in an l-clique, and there is a set X_n=o(n) meeting every l-clique in at least two vertices. Then H−X is K_l-free, so by Turán e(H)≤r/(2(r+1)) n²+o(n²). Each l-clique covers at most C(r,2) edges in H−X, yielding t≥(e(H)−o(n²))/C(r,2). Consequently (N−e+t)/N≥1/(l−3)−o(1). Our glued construction achieves this asymptotically (arbitrarily accurate fixed bases/coordinate counts, or a diagonal choice of those parameters). Thus any further improvement requires a genuinely new geometry: many l-cliques with at most one exceptional vertex, not merely more efficient gluing of two-auxiliary gadgets. This is a restricted sharpness statement, not an unrestricted solution.

## 5. One-auxiliary rank obstruction (including repeated coverage)

Consider a related coordinatewise-inequality architecture: r≥3 bulk parts, each a full alphabet A^d of size M=m^d, with cross edges precisely coordinatewise unequal; one independent auxiliary part of L vertices; each aux vertex has arbitrary neighborhoods in the bulk. Here the target cliques have size r+1 (so for l=5 take r=4 in this section only). Every bulk edge is assumed covered. Denote P=m(m−1), t=k_(r+1), C=C(r,2). If Lr^(2d)=o(P^d) (in particular L=o(M), m→∞), then for r≥4 we have

    t ≥ (2−o(1)) P^d.

For r=3 the same proof yields t≥(3/2−o(1))P^d. In particular for r=4 and asymptotically complete cross-pair density, this architecture with L=o(M) cannot improve the coefficient 1/2 of §2.

Proof. Call a bulk edge unique if it belongs to exactly one target clique. Fix one auxiliary label a and part i. Let S_i^*(a) be the bulk vectors x that occur with a in a clique having a unique bulk edge avoiding part i. For each x choose such a clique and freeze its other r−1 bulk vectors y_j. If another vector z∈S_i^*(a) is compatible with every y_j, replacing x by z gives another clique containing the frozen unique edge, contradiction. Embed the finite alphabet injectively in Q; the polynomial

    f_x(Z) = product_(k=1..d) product_(j≠i) (Z_k − y_(j,k))

is nonzero on x and zero on every other vector in S_i^*(a). Degree at most r−1 in each of d variables gives an evaluation space of dimension at most r^d. These diagonal separating evaluations force |S_i^*(a)|≤r^d. Mark every bulk edge whose endpoints both belong to such sets for some a. There are at most LC r^(2d)=o(P^d) marked edges. In particular the cliques possessing a unique marked edge number o(P^d).

For each remaining clique Q let U be its set of unique bulk edges (as edges on the r part indices). If U has two disjoint edges or contains a triangle, every part avoids some edge of U, so every bulk vertex of Q belongs to its S_i^*(a). Then U contains a unique marked edge, a case already excluded. Thus U is empty, a single edge, or a star of at least two edges (every pairwise intersecting edge family is a star or triangle). Weight each *unmarked* edge of Q by the reciprocal of its total clique multiplicity. Summing these weights over all cliques gives exactly CP^d−o(P^d), the total unmarked bulk edge count. If U is empty then the weight sum is at most C/2. If U is a single edge, the other r−2 parts all have separable vertices; every edge among them is marked. There are at most 2r−3 unmarked edges, only one of which can be unique, so weight at most 1+(2r−4)/2=r−1. If U is a star of at least two edges, all r−1 noncentral parts have separable vertices; all their mutual edges are marked. At most r−1 unmarked edges remain, so weight ≤r−1. The excluded o(P^d) cliques contribute at most C each. Therefore CP^d−o(P^d)≤max(C/2,r−1)t+o(P^d), as claimed. The hypothesis L=o(M), m→∞ implies Lr^(2d)/P^d=(L/M)[r²/(m−1)]^d=o(1). This obstruction does not rule out more general one-auxiliary architectures with different bulk adjacency relations.

## 6. Status

The exact author proof is independently accepted by Agent10 (B), subject to independent A and final priority/count decision; no extra count from companion results. The gluing bound and restricted sharpness/rank obstruction are new mathematical work, not yet independently reviewed. The unrestricted sharp coefficient remains open, as does l=4 Conjecture 5. A worthwhile next step is a one-exceptional-vertex construction with a fundamentally different bulk adjacency relation, or a lower bound excluding it in general.
