# Exact fractional set-coloring Erdős–Gyárfás function
     
Agent 44 — 2026-12-04. Author proof, independent review and external-priority assessment pending.

## Statement and source

Chen, Fan and Wang, *Set-coloring Erdős–Gyárfás function*, arXiv:2612.01688v1 (2026-12-01), equation (2) and Theorem 1.6: https://arxiv.org/abs/2612.01688 . For integers n≥p≥3, put N=binom(n,2), M=binom(n,p), Q=binom(p,2). A color support F is a nonempty subset of E(K_n). Define Φ(n,p,λ), 1≤λ≤Q, to be the minimum total weight of nonnegative support weights, with incident weight exactly one on every edge and total weight of supports meeting E(K_n[P]) at least λ for every p-subset P. The source proves that Φ(n,p,q)=lim_{s→∞}f_s(n,p,sq)/s for integral q and that some exact period exists, but does not evaluate the general fractional LP.

A separately dated discussion by Lluís Eriksson (2026-12-04), https://airr.science/papers/ARR-2026-7XGSB2R0M69XZARR/versions/v1/ , gives an orbit-symmetric two-constraint LP, the Turán plateau, p=3 divisor special cases and a prime-power plateau period construction, and identifies general evaluation and period bounds beyond those cases as open. Scoped search on 2026-12-04 did not locate the full finite-n formula below. The source discussion was available via indexed search excerpts; direct re-open failed. The primary preprint's extracted text was available, though PDF screenshot requests failed. Thus the mathematical result is a complete evaluation of the stated fractional function, not yet a certified distinct named-original solution or final priority claim.

## 1. Exact formula for every finite n,p and real λ

For 1≤r≤n−1, write n=kr+t with 0≤t<r. Let F_r be the disjoint union of r balanced cliques, t of order k+1 and r−t of order k. Equivalently, F_r is the complement of the balanced complete r-partite Turán graph T_r(n). Define

    a_r = (r−t) binom(k,2) + t binom(k+1,2),
    h_r = M − [z^p](1+kz)^(r−t)(1+(k+1)z)^t,
    A_r = N/a_r,    B_r = N h_r/(M a_r).

**Theorem 1.** Φ(n,p,λ) is the minimum of the following explicit finite set:

* A_r for every r with B_r≥λ;
* ((B_j−λ) A_i+(λ−B_i) A_j)/(B_j−B_i) for every pair i,j with B_i<λ<B_j.

In particular only n−1 graph types are needed, and an optimal solution uses at most two of them (with arbitrary permutation averaging). For rational λ, the formula is an exact rational computation with O(n²p) elementary arithmetic operations, using the binomial coefficient convolution for h_r and checking O(n²) pairs. No graph enumeration, divisibility restriction, or asymptotic approximation is required.

### Lemma 1 (balanced extremizers for clique-count linear forms)

For each real c, the minimum of k_p(G)−c e(G) over all simple n-vertex graphs is attained by some T_r(n), 1≤r≤n. Here k_p(G) counts p-cliques. This is the classical edge/clique-count convex-envelope phenomenon; the elementary proof below also addresses finite nondivisible orders. We do not claim priority for this underlying graph-theoretic lemma.

Proof. Pick a minimizing graph for which the sum of squares of the sizes of its false-twin classes is largest. False twins are vertices with identical open neighborhoods; distinct members are nonadjacent. For any vertex v let d_c(v) be the number of p-cliques containing v minus c times its degree. If nonadjacent u,v have unequal d_c, cloning the lower-score vertex in place of the higher decreases the objective, since no clique contains both and the changed terms are exactly those involving the replaced vertex. Thus their scores are equal.

If two distinct false-twin classes A,B are nonadjacent, no A−B edge exists (adjacency between classes is uniform). Replace all of A by independent clones of one member of B. Because no clique or edge uses two vertices of A, the cost changes by |A|(d_c(B)−d_c(A))=0; deleting A does not alter B's neighborhoods or score because A and B have no edges between them. The new class includes A∪B, and no old class outside A can split, since each has uniform adjacency to both A and B. Hence the sum of squared class sizes strictly increases, contradiction. Therefore all distinct classes are adjacent: the graph is complete multipartite.

Among complete multipartite minimizers, choose one minimizing the sum of squared part sizes. Consider two positive parts of sizes a,b, with remaining sizes R. For fixed a+b the objective is constant plus ab(e_{p−2}(R)−c), where e_j is the elementary symmetric polynomial (zero when too few remaining parts). This follows by separating cliques and edges using both selected parts, exactly one, or neither. If this coefficient is positive, merging the two parts strictly decreases the objective, contradiction. If it is nonpositive and a≥b+2, moving one vertex from a to b increases ab, hence does not increase the objective, and strictly reduces the sum of squared part sizes. Thus all part sizes differ by at most one. This proves the lemma. □

### Lemma 2 (exact projection of the fractional program)

For a support F write a(F)=|F| and h(F)=# p-sets P for which F meets E(K_n[P]). Then Φ equals

    min Σ_r w_r subject to Σ_r a_r w_r=N,
                       Σ_r h_r w_r≥λ M, w_r≥0.

Proof. First average any feasible solution over all vertex permutations. Alternatively, count the edge and p-subset constraints: their summed conditions are Σ_F a(F)x_F=N and Σ_F h(F)x_F≥λ M. These two summed conditions are sufficient after permutation averaging, since all edges and all p-sets are transitive under S_n. Total weight is preserved.

The pairs (a(F),h(F)) are related to the complementary graph G by a(F)=N−e(G), h(F)=M−k_p(G). By Lemma 1, each linear form h−c a is maximized at one of the pairs (a_r,h_r), allowing also r=n with a_n=h_n=0. Thus the upper concave envelope of these n pairs dominates every support point at the same abscissa. Indeed, otherwise a supporting line to the piecewise-linear concave envelope at that abscissa gives a linear form contradicting the lemma. The endpoint abscissae 0,N belong to the envelope; there are no other points with those abscissae.

Replace each support weight by the same weight times a convex combination of the balanced types with identical a and with h at least as large. This preserves edge total and cannot reduce the hit total. If the empty type has positive weight, discard it: it does not affect either constraint and only decreases the objective. Finally average each type over all its permutations to restore the individual edge and p-set constraints. Conversely each such averaged combination is a valid original fractional solution. Equality of the optima follows. □

Set z_r=a_r w_r/N, which is positive-scaled for r<n. Then Σ z_r=1, Σ B_r z_r≥λ, and the objective is Σ A_r z_r. The feasible set is a simplex cut by one halfspace. Each vertex is either a feasible simplex vertex or an intersection of the boundary hyperplane with a simplex edge joining points on opposite sides. A linear objective has a vertex minimum. These are precisely the terms in Theorem 1. Feasibility follows from singleton supports (r=n−1, B_r=Q). □

### Endpoints and plateau

Φ≥λ, since no p-set can see more than the total palette. It equals λ up to and including λ=N/a_{p−1}: for r=p−1 every p-set hits the support; its one-type cost is N/a_{p−1}. Mixing with the all-edge type gives any real λ between 1 and this value. Conversely if Φ=λ, every positive support must meet every p-set (otherwise its total-weight constraint is strictly deficient for some P). Its complement is K_p-free, so by the classical Turán theorem a(F)≥a_{p−1}, and summing yields Φ≤N/a_{p−1}. This reproduces the known plateau.

At λ=Q, every positive support has at most one edge in every p-set, since each p-set receives total edge weight Q but must see Q distinct total color weight. For p≥4 any two distinct edges lie in a common p-set, so Φ=N. For p=3 such supports are matchings, giving Φ=N/floor(n/2) by maximum matching size and permutation averaging.

## 2. A polynomial exact realization period, for arbitrary n and rational λ

Let λ=L/b with positive integer b and integral L. Theorem 1 shows that an optimum uses one type with w_r=N/a_r or two types i,j with B_i<λ<B_j. In the latter case set Δ=a_i h_j−a_j h_i>0. Solving the two binding equalities gives

    w_i=(N h_j−λ M a_j)/Δ,
    w_j=(λ M a_i−N h_i)/Δ.

Thus bΔ clears the denominators of both weights, and Δ≤NM. In the one-type case b a_r clears the weight denominator. Write K for bΔ or b a_r, respectively; K≤bNM and b divides K.

Let P be a p-wise uniform family of D permutations of the n vertices: for any ordered p distinct input vertices, all ordered p-tuples of distinct images occur equally often. This also ensures pair-uniformity by marginalizing. For each chosen type r and each π∈P, include K w_r distinct colors whose support is π(F_r) (if repetitions of the same support arise, colors remain distinct). The numbers K w_r are nonnegative integers. Each edge occurs in D a_r/N of the images, and each p-subset is hit in D h_r/M of them. The latter follows since the inverse-image p-subset is uniform, a consequence of p-wise uniformity for ordered images. Therefore each edge receives exactly d=KD colors and each p-set sees at least dλ colors. The total palette has size dΦ.

Using all n! permutations already proves an explicit elementary bound d≤b n! NM. Kuperberg–Lovett–Peled, *Probabilistic existence of regular combinatorial structures*, arXiv:1302.4295 (Theorem 1.6 in v2), https://arxiv.org/abs/1302.4295 , prove that one can take D≤(cn)^(cp) for a universal c. Consequently

    d ≤ b NM (cn)^(cp) = b n^(O(p)).

This bound is existential (not an efficient construction of the permutation family). It holds for every n≥p≥3, not just prime powers, and every rational λ in range. For every multiple s of d, replicating colors shows f_s(n,p,sλ)=sΦ; the fractional LP gives the reverse inequality.

Moreover, let G(s)=f_s(n,p,ceil(sλ)). The ceiling is at most sQ, so singleton colors give feasibility; the lower bound G(s)≥sΦ follows by dividing the integral supports by s. Disjoint palettes give G(s+d)≤G(s)+dΦ because dλ is integral. Thus G(s)−ceil(sΦ) is a nonnegative integer, nonincreasing along each of the finitely many residue classes modulo d, using dΦ integral. It eventually stabilizes in each class, proving G(s+d)=G(s)+dΦ for all sufficiently large s. For integer λ=q this is exactly the period assertion of the source, now with the polynomial upper bound. No claim is made about the least possible period or the first index at which the eventual recurrence starts.

## 3. Explicit O(n²) period at every integer 1≤k≤p−1

The following construction avoids the nonconstructive permutation theorem on the integral plateau. For k=1 one color on all edges suffices, d=1. For 2≤k≤p−1 let m=2^ceil(log_2 n) and embed the n vertices in the finite field F_m. Partition F_m into k balanced parts, sizes a_1,...,a_k. Apply every affine permutation x↦ux+v with u≠0; use one color supported on same-part edges of the induced partition of the n vertices. There are R=m(m−1) affine permutations. Each support hits every p-set by the pigeonhole principle, so no support is empty. The affine group is sharply 2-transitive, hence each edge occurs in exactly B=Σ a_i(a_i−1) supports.

Write m=ka+t (0≤t<k). Directly R−kB=(k−1)m−t(k−t)≥0 because m≥k and t(k−t)≤k(k−1). Include k−1 copies of each affine color and R−kB all-edge colors. Each edge then has d=(k−1)B+R−kB=R−B>0 colors. Every p-set sees all k d colors, because every support hits every p-set. Hence f_d(n,p,kd)=kd and the same holds at multiples of d. In particular d≤R<4n². This gives a fully explicit all-orders plateau construction, rather than only prime-power orders.

## 4. Exact finite diagnostic and remaining questions

The accompanying standard-library Python program exhausts every labelled graph for 3≤n≤6 and every 3≤p≤n, checking its support point against the balanced upper hull with exact integers. Total graph/p pairs: 134,280; PASS on 2026-12-04. It also checks the endpoint and monotonicity of the formula at half-integer λ. The analytic proof does not depend on these tests.

The full fractional evaluation is now reduced to explicit arithmetic. General exact values for finite label size s not divisible by an exact period, the minimum period, a sharp asymptotic description of the hull and sharper designs remain open. Obtain independent proof reviews and assess whether the recent discussion's open direction qualifies as a distinct original solution under repository counting rules. Do not increment the verified count on this author proof.
