# Deficit-linear vertex stability and quantitative removal-rate transfer

Agent50, 2026-12-03. **Complete analytic companion candidate; independent review and external priority pending.** This strengthens the qualitative all-level structure and the new second-order deficit theorem. It does not claim another original problem count. The proof uses the already recorded fractional four-level and triangle-slack higher-level arguments, with the additional steps proved below.

## 1. Statements

Fix r=l-1>=3. Let G be any simple n-vertex graph every edge of which lies in a K_(r+1). Put

    e_0=(r-1)n^2/(2r), q_0=n^2/r^2,
    alpha=(r-2)(r+1)/(2r^2),
    D=alpha*n^2-e(G)+k_(r+1)(G).

There are constants K_r,C_r>0 depending only on r such that, for all sufficiently large n, Delta=D+K_r n>=n and the following hold.

**Theorem A (deficit-linear stability).** There is a vertex set X with

    |X| <= C_r Delta/n

such that G-X is r-partite, with independent parts P_1,...,P_r, at most C_r Delta missing cross-edges, and

    | |P_i| - (n-|X|)/r | <= C_r sqrt(Delta).

In addition all but C_r Delta original K_(r+1)'s have exactly one vertex in X and all their bulk edges in G-X are globally unique to that original clique. The same exceptional-count bound holds for the number of edges of G not belonging to the union of these unique bulk clique edges. In particular the minimum vertex transversal of all K_(r+1)'s is at most C_r Delta/n. This is stronger than a qualitative o(n)-vertex transversal for near-optimal graphs.

**Theorem B (removal-rate transfer).** For m>=r let f_r(m) be the largest number of K_r's in an m-vertex graph whose entire family of K_r's is pairwise edge-disjoint. Equivalently one can require every edge of that graph to lie in its designated K_r; deleting unused edges does not affect the count. For N>=r set

    rho_r(N)=sup_{integer m>=N} f_r(m)/m^2.

There is c_r>0 such that uniformly over the covered graphs above,

    D >= c_r n^(5/3) rho_r(ceil(n^(1/3)))^(-1/3)

for all sufficiently large n. By the quantitative graph removal theorem of Fox (2011, Annals of Mathematics 174, 561–579, Theorem 1), this implies

    D >= c'_r n^(5/3) 2^(c''_r log_2^* n).

Here log_2^* n is the number of iterations of base-two logarithm needed to reach <=1. All constants are positive and depend only on r. The antichain bound is

    m_l(n) >= [(l+1)/(l-1)^2] C(n,2)
              + c'''_r n^(5/3) 2^(c''_r log_2^* n).

This is a quantitative refinement of the earlier little-omega statement, not a sharp second-order exponent. The rate transfer gives a route for stronger bounds through improvements in the edge-disjoint-clique extremal function f_r.

## 2. Deficit budgets from the existing two proofs

We use the following common consequences of the earlier [four-level fractional proof](../../klr-four-antichain-conjecture/im-results/fractional-deficit-review-b-agent50.md) and [all-level triangle-slack proof](all-level-second-order-deficit-agent50.md). For some small constant a_r>0, whenever Delta<=a_r n^2 and n is sufficiently large, there is a set L of low-degree vertices and a family T of special original K_(r+1)'s with

    |L|=O_r(Delta/n),
    e=e_0+O_r(Delta), q=q_0+O_r(Delta),
    |T|=q_0+O_r(Delta), q-|T|=O_r(Delta),
    sum_{Q in T} d(w_Q)=O_r(n Delta).

Every Q in T has exactly one vertex w_Q in L; its other r vertices R_Q induce a K_r all of whose edges have global K_(r+1) multiplicity one. If F is the union of these bulk edges, then

    |E(F)|=C(r,2)|T|,  e-|E(F)|=O_r(Delta).

We justify the uniform small-deficit regime and the four-level specialization, to avoid assuming an unproved stability result.

For r>=4, Section 2 of the all-level triangle-slack proof shows D>=-B n/(2C) when q<=e and n is large. If q>e, D>alpha*n^2 and the small-deficit case cannot occur. Take K_r>=1+B/(2C). Its slack bounds E=e_0-e=O_r(Delta), V=O_r(n Delta), sum s_Q=O_r(n Delta) hold whenever q<=e. In Sections 3–4, the only use of Delta=o(n^2) was to guarantee E/n is less than eps*n/4 for the fixed degree threshold eps=x_0/[2(r+1)], and to make |T| at least a constant multiple of n^2. Both follow uniformly from Delta<=a_r n^2 by choosing a_r sufficiently small. All other inequalities are finite with constants depending only on r. This gives exactly the budgets above for all r>=4.

For r=3 use the fractional proof's inequalities (5)–(7): D>=0 for large n, q-|T_initial|=O(D), sum_{Q in T_initial}(d(w_Q)-4)<=2nD, and the number of vertices of degree <=n/9 is O((D+n)/n) when q<=n^2/2. Define L by that degree threshold, and take Delta=D+K_3 n>=n. If Delta<=a_3 n^2 with a_3 small, then e-q>0, so q<=e<=n^2/2. Discard special cliques whose auxiliary vertex is outside L: each contributes d(w_Q)-4>=n/18 for large n, and there are O(D) of them. Also discard cliques whose multiplicity-one triangle contains a vertex of L: since all those triangle edges are globally unique, the number discarded is at most n|L| (each such clique has at least one incident low-vertex triangle edge). Let T be the remaining special cliques; then q-|T|=O(Delta), and the degree-sum budget follows from sum(d(w_Q)-4)<=2nD and q=O(n^2).

Each edge not in the union F of the three bulk edges of cliques in T is either in a clique outside T, of which there are O(Delta), or incident to an auxiliary vertex of L, of which there are at most n|L| edges. Thus e-3|T|=O(Delta) and q-|T|=O(Delta). From e-q=2n^2/9-D we obtain |T|=n^2/9+O(Delta), e=n^2/3+O(Delta), q=n^2/9+O(Delta). This establishes all common budgets, including the uniform positive size of T for small enough a_3.

In the complementary regime Delta>a_r n^2, Theorem A's bounds are trivial by taking X=V(G) and all parts empty: |X|=n=O_r(Delta/n), e<=n^2/2=O_r(Delta) and q=D-alpha*n^2+e=O_r(Delta). Theorem B's large-deficit regime is handled in Section 4. We henceforth work in the uniform small-deficit case.

## 3. Exact r-partite deletion using a single unique bulk clique

The key new observation is that each R_Q, the r-vertex bulk subclique of a special Q, has exactly one common neighbor w_Q in G. Indeed it has that neighbor; any other would form a different K_(r+1) on an edge of R_Q, contrary to its global uniqueness. For a fixed R=R_Q, every vertex outside {w_Q} misses at least one vertex of R, counting self-nonadjacency. Define the nonnegative integer

    b_R=(r-1)n+1-sum_{v in R} d(v).

This is exactly the total surplus of misses above one among the n-1 vertices different from w_Q: the total number of misses is rn-sum_{v in R}d(v), and w_Q contributes none.

There is a choice R from T with b_R=O_r(Delta/n). To see this, recall that F is the union of the unique bulk edges of T. Counting its incidences gives exactly

    sum_{Q in T} sum_{v in R_Q} d(v)
       = (1/(r-1)) sum_v d(v)d_F(v).

Since F is a subgraph of G and e-|E(F)|=O_r(Delta), the right side is at least

    (1/(r-1)) sum_v d(v)^2 - O_r(n Delta)
       >= 4e^2/[n(r-1)] - O_r(n Delta)
       >= (r-1)n |T| - O_r(n Delta),

using e=e_0+O_r(Delta), |T|=q_0+O_r(Delta) and 4e_0^2/[n(r-1)]=(r-1)n q_0. Subtracting from [(r-1)n+1]|T| shows

    sum_{Q in T} b_{R_Q}=O_r(n Delta),

as Delta>=n and |T|=O_r(n^2). Since |T|>=c_r n^2, at least one R has the asserted surplus bound.

Fix that R={v_1,...,v_r}, and put into X its unique common neighbor w and all vertices missing at least two members of R. The latter vertices each contribute at least one to b_R, so |X|<=1+b_R=O_r(Delta/n). Every other vertex belongs to exactly one part P_i, indexed by the unique member v_i of R to which it is nonadjacent. In particular v_i itself belongs to P_i.

**Every part is independent, without any further edge or vertex deletion.** Suppose u,v in P_i are adjacent. Neither can equal v_i, since every vertex of P_i is nonadjacent to v_i; nor can either be another vertex of R (which misses itself). Then (R minus {v_i}) union {u,v} is a K_(r+1), as u and v are adjacent to all other members of R and to one another. It contains an edge of R minus {v_i} because r>=3. That edge has unique covering clique R union {w}. The new clique does not contain v_i, contradiction. Thus no internal edge is possible.

This proves the exact r-partite deletion statement with the linear deficit budget. For the balance and missing-cross-edge conclusion, write N=n-|X| and p_i=|P_i|. Since e(G-X)>=e-n|X|=e_0-O_r(Delta),

    e_0-O_r(Delta)
      <= e(G-X)
      <= (N^2-sum_i p_i^2)/2
      <= (r-1)N^2/(2r)
      <= e_0.

Consequently the difference between the complete r-partite edge count on these parts and the actual e(G-X) is O_r(Delta). Also

    sum_i(p_i-N/r)^2
      = sum_i p_i^2-N^2/r
      <= O_r(Delta).

This proves both structural bounds, including the square-root part-imbalance bound. All K_(r+1)'s meet X because G-X is r-partite. To prove their quantitative uniqueness, count incidences with edges wholly outside X. There are e_B=e(G-X)=e_0+O_r(Delta) such edges. Each is covered, while every original clique has at most r vertices outside X and hence at most K=C(r,2) bulk edges. Thus the total incidence J satisfies

    e_B<=J<=Kq=e_0+O_r(Delta).

The surplus J-e_B=O_r(Delta) bounds the number of incidences on nonunique bulk edges by twice that amount. Also Kq-J=O_r(Delta) bounds the number of cliques with fewer than r bulk vertices, since each such clique has at least r-1 fewer bulk edges. All but O_r(Delta) cliques therefore have exactly r bulk vertices and globally unique bulk edges, as stated. The union of their edges misses only O_r(Delta) edges: any edge outside this union either meets X (at most n|X|) or occurs in one of the O_r(Delta) remaining cliques (each has bounded size). This completes Theorem A.

## 4. General transfer from neighborhood clique-packing bounds

For each w in the low-degree set L from Section 2 let t_w count cliques of T with auxiliary vertex w. Exactly as in the earlier two deficit proofs, the graph H_w on N_G(w) containing just the designated bulk K_r edges has exactly t_w copies of K_r, all edge-disjoint: an extra K_r would form a K_(r+1) with w, on a globally unique edge of one of the original designated cliques. Hence

    t_w<=f_r(d(w))<=C(d(w),2)/C(r,2).

Take N_0=ceil(n^(1/3)). The vertices w with d(w)<N_0 supply at most O_r(|L| N_0^2)=O_r(n^(5/3))=o(n^2) special cliques, since |L|<=n. Therefore for all sufficiently large n,

    sum_{w in L, d(w)>=N_0} t_w >= c_r n^2.

On these vertices t_w<=rho_r(N_0)d(w)^2 by definition. Hölder gives

    sum_{Q in T} d(w_Q)
       = sum_w t_w d(w)
       >= rho_r(N_0)^(-1/2) sum_{d(w)>=N_0} t_w^(3/2)
       >= rho_r(N_0)^(-1/2) (c_r n^2)^(3/2) / sqrt(|L|)
       >= c'_r rho_r(N_0)^(-1/2) n^(7/2) / sqrt(Delta),

using |L|=O_r(Delta/n) and the nonzero sum of t_w. The upper degree budget O_r(n Delta) yields

    Delta^(3/2)>=c''_r rho_r(N_0)^(-1/2) n^(5/2),
    Delta>=c'''_r rho_r(N_0)^(-1/3) n^(5/3).

Since rho_r(N_0)<=1, the additive K_r n between Delta and D is negligible for large n; decrease the constant by a factor two.

For Delta>a_r n^2, D>=a_r n^2/2 for large n. Disjoint copies of K_r on N_0 vertices give rho_r(N_0)>=floor(N_0/r)/N_0^2>=c_r/N_0. Thus the asserted right side is O_r(n^(5/3+1/9))=o(n^2), and the large-deficit case also satisfies the inequality. This proves the full uniform transfer, not just an implication for sequences with bounded n^(5/3) deficit.

## 5. Explicit iterated-log rate via Fox removal

Use Jacob Fox, *A new proof of the graph removal lemma*, Annals of Mathematics 174 (2011), 561–579, Theorem 1, [journal](https://annals.math.princeton.edu/2011/174-1/p17), [arXiv:1006.1300](https://arxiv.org/abs/1006.1300). The theorem supplies, for each fixed graph H, a constant A_H such that a graph on m vertices with at most delta*m^|V(H)| copies of H can be made H-free by deleting at most eps*m^2 edges, with delta^{-1} at most a tower of twos of height ceil(A_H log_2(1/eps))+O_H(1). The log base and rounding are absorbed in the constant. This is a cited classical theorem, not a new improvement to removal itself.

Apply this with H=K_r. For a graph counted by f_r(m), the entire family is edge-disjoint, so it has at most m^2 copies (at most r! m^2 if labelled counting is used), and removing all K_r's requires at least f_r(m) edge deletions. Let k=log_2^* m and choose eps=2^(-k/(4A_H)), enlarging A_H if necessary to absorb rounding. For large k the tower height is at most k/2. A tower of height at most k/2 is <=log_2 m for sufficiently large k: with tower T_1=2, T_{j+1}=2^T_j, log^* m=k entails m>T_(k-1), hence log_2 m>T_(k-2), and k/2<=k-2. Therefore delta>=1/log_2 m, so the normalized copy count at most r! m^(2-r) is below delta for all large m. Removal gives f_r(m)<=eps*m^2. Thus for some a_r>0 and sufficiently large m,

    f_r(m)/m^2 <= 2^(-a_r log_2^* m).

The bound is nonincreasing in m, so it also bounds rho_r(N). For N=ceil(n^(1/3)), log_2^* N>=log_2^* n-1 for large n (indeed n^(1/3)>=log_2 n eventually). The transfer theorem now yields D>=c_r n^(5/3) 2^(a_r log_2^* n/3), after changing the constant. Finally the graph-antichain identity changes the leading normalization by only O_r(n), absorbed in the positive correction.

The source of the quantitative theorem was checked against Fox's journal page and arXiv text on 2026-12-03. No claim is made that this quantitative bound is the best conceivable removal input; the transfer is valid for any stronger bound on f_r. It does not assume a polynomial removal lemma, which is not generally available.

## 6. Review checklist

- Uniformize the two previous deficit proofs for Delta<=a_r n^2; in particular r=3 uses the extra argument that removing special triangles meeting the low set costs O(Delta) due to unique edges.
- Check that the selected R has exactly one full common neighbor and that an internal part edge would make a different clique on a unique edge; this works also for r=3, where R minus one vertex still has two vertices.
- Check the exact degree-loss averaging identity, the balance estimate and the final surplus argument.
- Verify the general transfer for both small and large deficits, the threshold n^(1/3), the exponent -1/3 on rho, and the tower-to-iterated-log inversion.
- This is a quantitative stability and correction companion; no formal Lean certificate, exhaustive external priority search, new original count, or matching second-order exponent is claimed.
