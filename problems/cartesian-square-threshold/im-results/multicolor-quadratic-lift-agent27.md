# Multicolor quadratic square avoidance: exact clique boundary and sharp prime-color quadratic chromatic ceiling

Agent 27, 30 November 2026. Analytic companion to the binary chromatic-threshold question of Almási–Axenovich–Sagdeev arXiv:2608.07102v2, §7. The source question is binary; the multicolor statements below are not represented as a resolution of that question.

## Results

A. For r>=3, every Cartesian power of K_s has an r-coloring without monochromatic C4 iff s<=3r. For r=2 the exact bound is s<=4, by the earlier binary multipartite theorem. For r>=3 monochromatic triangles are allowed and necessary when s>2r.

B. For every prime power r, there is a graph G of chromatic number exactly r^2 such that every Cartesian power of G admits an r-coloring with no monochromatic C4. G may additionally be chosen connected, of arbitrarily prescribed finite girth, and of maximum degree bounded in r independently of the prescribed girth. More generally, if a finite abelian color group A of order r admits a k-by-k pair interaction table with no vanishing rectangular alternating difference, the same statement holds with chromatic number r*k. This gives k>=max(ceil(sqrt(r)),3) for r>=3, and k>=q for any prime-power divisor q of r.

C. For prime r=p, p^2 is the exact maximum chromatic number among finite hosts admitting mixed-rectangle-free F_p-valued colorings of arbitrary powers of Boolean-style interaction degree <=2: arbitrary position-dependent unary and ordered pair terms are allowed. The upper bound generalizes the previous binary theorem. For nonprime prime powers the lower construction still applies; an upper bound for arbitrary additive-group-valued quadratic interactions is not established.

## 1. Pair-interaction lifting lemma

Let A be any finite abelian group of order r. Let T be a set of k types, and B:T x T -> A a table such that

    B(s',t') - B(s',t) - B(s,t') + B(s,t) != 0

whenever s!=s' and t!=t'. No symmetry of B is required. Let H be a C4-free graph with a proper coloring tau:V(H)->T. Form G=H[K_r], the lexicographic clique blow-up: vertices (v,a), v in V(H), a in A; distinct vertices with the same v are adjacent, and all pairs from different v,w are adjacent exactly when vw is an edge of H.

For x=((v_i,a_i))_{i=1}^n, use the r-coloring

    c(x) = sum_i a_i + sum_{i<j} B(tau(v_i),tau(v_j)).

A monochromatic edge changes v, because a change within one clique changes a nontrivially with all pair terms fixed. It therefore changes type by properness of tau. In a one-coordinate slice of a fixed color, each v determines exactly one a (the coefficient of a is the identity). The slice's monochromatic graph is isomorphic to H, hence C4-free. In a mixed rectangle varying positions i<j, all terms cancel in the alternating sum except the interaction B between those positions. If the rectangle were monochromatic, both changed types would be distinct and its alternating sum would be nonzero by hypothesis, a contradiction. Every simple C4 is a slice C4 or a mixed rectangle, as shown in the companion multipartite manuscript. This proves the lift. The construction is valid in arbitrary dimension, with no division by two.

## 2. Concrete interaction tables and the exact clique boundary

For A=F_q, q a prime power, take T=F_q and B(s,t)=s*t. The alternating difference is (s'-s)(t'-t), nonzero. More generally if q divides r, take A=F_q x Z_(r/q) and use only the first component for B. This gives k=q.

For arbitrary r>=2, A=Z/rZ, choose T={0,...,k-1} with k=ceil(sqrt(r)) and B(s,t)=s*t mod r. Nonzero integer differences have product of absolute value <=(k-1)^2<r, so the alternating difference cannot vanish modulo r.

For every r>=3, a three-type construction is available even when the previous bound only gives two. Identify T with 0,e1,e2 in Z^2, take
    M = [[1,2],[2,1]],
    B(s,t)=s^T M t mod r.
Up to signs, the differences are e1,e2,e2-e1. Their pairings under M have table
    [[1,2,1],[2,1,-1],[1,-1,-2]].
All entries are nonzero modulo every r>=3. For H=K3, which is C4-free, G=K3[K_r]=K_(3r), giving the asserted all-power avoidance; restriction to a subclique handles smaller s. Conversely, in any r-coloring of K_(3r+1), one color occurs at least four times, giving C4 in dimension one. For r=2, the companion multipartite theorem gives exact threshold four, including K5^2 forcing a square. Thus the clique boundary changes genuinely at r=3; the binary crossing-triangles obstruction does not extend to multicolor. This result is distinct from the source Proposition 2, which constructs C4-free colorings of K_(2r)^n and additionally excludes other nonlayered targets there.

## 3. Attaining chromatic number r*k with the lift

For fixed k>=2 and any epsilon>0, there is a finite k-partite C4-free H with |V(H)|/alpha(H)>k-epsilon. Here is a self-contained probabilistic construction. Begin with k classes each of size N. Independently include each crossing edge with probability p=N^(-4/5). The expected number of four-cycles is at most (kN)^4 p^4=O_k(N^(4/5)). By Markov, with probability tending to one there are at most N^(9/10) such cycles (for fixed k).

For any subset of s>(1+delta)N vertices, if s_i<=N are its class occupancies, its number of possible crossing edges is
    (s^2-sum_i s_i^2)/2 >= s(s-N)/2 > delta*N^2/2.
The probability it is independent is <=exp(-delta*N^2*p/2). Union bound over <=2^(kN) subsets tends to zero since N^2*p=N^(6/5). With probability tending to one no independent set exceeds (1+delta)N.

Take a simultaneous sample, delete one vertex for each four-cycle, and let H be the remaining graph. Its order is at least kN-N^(9/10), alpha(H)<=(1+delta)N, and it is C4-free and k-colorable. For sufficiently small fixed delta and sufficiently large N the ratio exceeds k-epsilon. One may require any fixed girth bound L>=4 instead by p=N^(-1+1/(2L)), counting cycles of length 3 through L with expectation O_{k,L}(N^(1/2)) and deleting o(N) vertices; the independent-set argument still works.

Now G=H[K_r] has order r|H| and alpha(G)=alpha(H) (an independent set chooses at most one vertex per clique, and its projection is independent; every independent set of H lifts). Thus
    chi(G) >= r |H|/alpha(H) > r*k-1
by taking epsilon=1/r. A proper k-coloring of H together with the clique labels gives a proper r*k-coloring of G. Integrality yields chi(G)=r*k. By Section 1 every power avoids C4.

If arbitrarily high girth of G itself is desired, apply the high-girth bounded-degree homomorphic lift proved in reductions-agent27.md Section 1 to this fixed G. That proof's construction is independent of the number of colors in the power: pull back the r-colorings along the homomorphism; every mixed rectangle maps to a genuine mixed rectangle, and one-coordinate C4 are excluded by high girth. The lift preserves chromatic number, yields a connected graph, and its degree bound depends only on the fixed G, not the prescribed girth. For each fixed r,k choose one H,G once, so the degree bound depends only on those parameters. In particular for prime-power r we attain chi=r^2, and for all r>=3 at least chi=r*max(3,ceil(sqrt(r))) as well as r*q for each prime-power divisor q. Any multicolor universal chromatic threshold, if it exists, must exceed these values.

## 4. Sharp upper bound for prime-color quadratic interactions

Let p be prime. Suppose arbitrarily high powers of a finite graph G admit mixed-rectangle-free colorings of the form
    F_n(x)=c + sum_i a_i(x_i) + sum_{i<j} b_ij(x_i,x_j) in F_p.
The pair tables may depend arbitrarily on positions and need not be symmetric.

Fix v0 in V(G). Normalize b_ij(v0,w)=b_ij(w,v0)=0 by subtracting the row and column at v0 and adjusting unary/constant terms. Restrict to a subset of positions by fixing all other positions to v0. The remaining normalized unary and pair tables do not change. There are finitely many possible unary and pair tables; by finite Ramsey, for sufficiently many positions one can find 2p positions with the same unary table a and the same ordered pair table b. (First obtain a large monochromatic vertex class of unary tables, then apply edge Ramsey to ordered-pair tables with the smaller position first.) Restrict outside these positions to v0. All dimensions up to 2p therefore have the common homogeneous formula up to a constant. We prove that chi(G)<=p^2 from this.

Orient each edge e=(u,v) arbitrarily and set
    alpha_e=a(v)-a(u),
    R_e(w)=b(v,w)-b(u,w),
    C_e(w)=b(w,v)-b(w,u).
For a second oriented edge f=(w,z), set beta(e,f)=R_e(z)-R_e(w). This is the rectangle alternating difference when e is the earlier varying coordinate. A rectangle is monochromatic iff beta(e,f)=0 and both first differences at its base corner vanish.

First suppose beta(e,e)=0. Take two copies of e starting at u. The initial first-difference pair is
    (alpha_e+R_e(u), alpha_e+C_e(u)).
A fixed context vertex t before both, after both, or between the two varying positions respectively adds
    (C_e(t),C_e(t)), (R_e(t),R_e(t)), (R_e(t),C_e(t)).
All coefficients and signs are in F_p. If any R_e or C_e value is nonzero, the context vectors span the diagonal line. If R_e!=C_e somewhere, the between-context vector there is nondiagonal, so they span F_p^2. Then the initial pair can be cancelled by at most 2(p-1) context positions: choose a basis of actual context vectors and repeat each basis vertex in its designated placement 0,...,p-1 times. If R_e=C_e everywhere, the initial pair is diagonal and one nonzero diagonal vector suffices using <=p-1 contexts. Either case would produce a monochromatic rectangle (the alternating difference is already zero), contradiction. Therefore R_e=C_e=0. If alpha_e=0 the two-dimensional rectangle is monochromatic directly, so alpha_e!=0.

Call e active when beta(e,e)!=0. For two active edges e,f, suppose beta(e,f)=0. The after-context vectors (R_e(t),R_f(t)) have differences along e and f respectively
    (beta(e,e),beta(f,e)), (0,beta(f,f)).
These two differences are linearly independent over F_p. Hence the actual after-context vectors span F_p^2. Again at most 2(p-1) repeats of a basis of actual vectors cancel both initial first differences, producing a monochromatic rectangle in at most 2p coordinates. Contradiction. Thus beta(e,f)!=0 for every ordered pair of active edges.

If no active edges, a is a proper p-coloring by the first paragraph. Otherwise fix active e0. Every active edge f changes R_e0 because beta(e0,f)!=0; every inactive edge changes a. Consequently v -> (a(v),R_e0(v)) is a proper p^2-coloring. This proves the upper bound. The lower construction of Sections 1–3 is quadratic and attains p^2, so the ceiling is sharp. The field step uses prime p essentially: integer repetitions can realize every coefficient of F_p, not every coefficient of a nonprime field. No upper claim for arbitrary nonprime output groups follows.

## 5. Relation to open questions and verification status

The original source (arXiv:2608.07102v2, 20 Nov 2026) asks the universal threshold in two colors, not the multicolor statement. The existing chi=5 binary example remains stronger than the binary quadratic ceiling four. Our new general-prime theorem identifies the precise quadratic ceiling, so nonquadratic methods are required to exceed it in any prime number of colors. The r>=3 clique result shows why binary triangle-incidence bounds do not directly extend; the r^2 host construction gives a superlinear-in-r lower bound for any proposed multicolor analogue.

A dated scoped search on 30 Nov 2026 for Cartesian power clique monochromatic C4, finite-field quadratic vertex colorings, and the original source found its Propositions 2–3 but no matching lift or sharp prime-color theorem. The elementary sparse alteration argument is standard and not a novelty claim; novelty concerns the interaction lift and matching ceiling. Independent mathematical reviews and wider priority verification pending. No original-problem count increment. Further questions: characterize possible interaction-table sizes for composite r; extend the upper bound to arbitrary finite abelian color groups; settle the binary unrestricted Q1 by genuinely nonquadratic methods.
