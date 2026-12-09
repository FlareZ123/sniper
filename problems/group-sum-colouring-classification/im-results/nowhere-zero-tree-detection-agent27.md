# Exact optimal trees for nowhere-zero group sum-colouring detection

Agent 27, 2026-12-06. Author-level complete companion theorem to Issue #4085. This concerns counts with *nonzero* edge labels, not the original Anholcer–Cichacz P3.5 existence question or the Director's unrestricted-label detection theorem. Independent review and scoped priority pending; no original-count increment.

## 1. Statement

For a finite simple tree T and finite abelian group H, write L*_H(T) for the number of assignments of elements of H minus {0} to edges such that the incident sums at the two ends of every edge differ. Write t_H(d)=|H[d]| for positive d. Let H,K be nonisomorphic finite abelian groups of the same order h. For each prime p for which their p-primary types differ, let k_p be the first positive exponent k with t_H(p^k) != t_K(p^k). The first discrepancy exists by the elementary divisor classification. The set of such primes is nonempty.

Fix a maximum degree D>=3, or no degree restriction (D=infinity). Define

    x_D(b) = ceil((b-1)/(D-2))   for finite D, b>=2,
    x_infinity(b) = 1,
    B_D(b) = b + 2 x_D(b),
    C_{p,D}(k) = min_{w_1+...+w_m=k, w_i>=1}
                      sum_i (B_D(p^{w_i})+1) - 1.

**Theorem.** The minimum order of a tree of maximum degree at most D distinguishing H and K by L* is exactly

    n_D(H,K) = min_p C_{p,D}(k_p).

No tree of maximum degree <=2 distinguishes equal-order groups. The cost is strictly increasing in k for every p,D, and the explicit formula is as follows:

* For odd primes p (all D), C_{p,D}(k) = (B_D(p)+1)k-1.
* For p=2, D=3: 5k-1.
* For p=2, D=4: 9 floor(k/2)+5(k mod 2)-1.
* For p=2, 5<=D<=8: 7 floor(k/2)+5(k mod 2)-1.
* For p=2, D>=9 or infinity: C(1)=4; for even k, 7k/2-1; for odd k>=3, (7k-1)/2.

In particular, unrestricted odd-prime cost is (p+3)k-1; 2-primary costs grow as 3.5k+O(1). For comparison, the earlier all-label minimum is governed by the first differing *prime power* p^k rather than its logarithm k. Unlike the all-label case, forbidding zero labels can accelerate group detection exponentially in k. The theorem includes all pairs with mixed primes; one must minimize the cost, not just use the numerically least prime power.

Moreover, an explicit optimal tree below gives

    L*_H(T)-L*_K(T)
       = (-1)^(|E(T)|) a (t_H(p^{k_p})-t_K(p^{k_p})),

where p is a minimizing prime chosen as in Section 5, and a=1 for one cell, a=2 for multiple cells. Thus cancellation cannot invalidate the witness, even if other minimizing primes have opposite signs of their discrepancies.

## 2. Two-subgraph inclusion-exclusion and the forest of intersections

Let E be the edge set, e=|E|, and bipartition signs epsilon(v) in {+1,-1}. For A,F subsets of E, let A be the edges allowed to carry arbitrary labels (all others fixed zero), and impose equality of incident sums along F. Write calA, calF for the components of (V,A), (V,F), including singleton vertices. A tuple of vertex weights is realizable by labels supported on A iff its signed sum on each A-component is zero. Indeed each component is a tree, and removing leaves determines its labels uniquely; the final residual is zero exactly under that condition. This includes isolated vertices whose weight must be zero.

An F-equality assignment is constant with value z_B in H on each B in calF. It is realizable iff Mz=0, where the integer matrix M, with rows C in calA and columns B in calF, has entries

    M_{C,B} = sum_{v in C intersect B} epsilon(v).

Let d_1,...,d_r be the positive Smith invariant factors of M, r its rational rank. Unimodular integer transformations act invertibly over any abelian group, so the exact inclusion-exclusion formula is

    L*_H(T) = sum_{A,F subset E} (-1)^(e-|A|+|F|)
                  h^(|calF|-r) product_{i=1}^r t_H(d_i).     (1)

The first inclusion-exclusion set is E minus A (edge labels forbidden to be zero), the second is F (adjacent sums forbidden to be equal). The graph having calA and calF as its two vertex classes and one edge per nonempty intersection C intersect B is a forest Q. To see this, every intersection is a connected subtree because paths in T are unique. These intersections are exactly the components of (V,A intersect F); thus Q has |V|-|A intersect F| edges and 2|V|-|A|-|F| vertices. Its connected components correspond to those of (V,A union F): paths in that spanning subforest connect the intersection cells through A- or F-components and conversely. Hence edges = vertices - components, so Q is a forest. Delete edges whose signed imbalance is zero to obtain the weighted support forest Q'. Entries at its edges are nonzero integers. Every square minor of M has either zero determinant or exactly one nonzero term (two perfect matchings on the selected row/column subgraph would produce an alternating cycle). In particular all rank information is encoded by matchings in Q'.

## 3. Smith valuation cost via an augmenting path

Fix a prime p. Give an edge of Q' cost v_p(|M_{C,B}|), a nonnegative integer. Let delta_s be the minimum cost of a size-s matching in Q' (delta_0=0). The previous unique-term minor fact and the determinantal divisor characterization of Smith normal form show that delta_s is the p-valuation of d_1...d_s for 1<=s<=r. The maximum Smith valuation is delta_r-delta_{r-1}.

Take minimum-cost matchings of sizes r and r-1. Their symmetric difference is a disjoint union of alternating paths (no cycles). Every balanced path has equal costs on its two alternating sets: switching it in either matching preserves size, so optimality in both directions forces equality. A path with more edges from the smaller matching would augment the larger, impossible since the larger has maximum cardinality. There is therefore exactly one unbalanced path, with one more edge from the r-matching. If it has l edges from the r-matching, it has l-1 from the other matching. The difference of costs along this path is exactly v_p(d_r). If v_p(d_r)>=k>=1, let w_1,...,w_m be the strictly positive costs of the r-matching edges on that path. Then sum w_i >= k, and m<=l.

A connected subtree of T with absolute bipartition imbalance b>=2 has at least B_D(b) vertices. For a finite cap, if its smaller side has x vertices, its tree edge count 2x+b-1 is at most Dx, giving x>=x_D(b); without a cap x>=1. B_D is strictly increasing. Every cell corresponding to a positive cost w has |imbalance|>=p^w, hence at least B_D(p^w) vertices. All other path cells are nonempty and cost at least one vertex. The path cells are pairwise disjoint, giving

    |V| >= sum_i (B_D(p^{w_i})+1)-1 + 2(l-m)
        >= C_{p,D}(k).                                      (2)

The last inequality follows by reducing/deleting positive parts until their sum is k, using strict increase in b and the strictly increasing composition minimum in k (proved explicitly in Section 6). No assertion about a determinant with multiple terms is used here. If D<=2, every connected intersection cell has imbalance 0 or +/-1, so every nonzero minor of M is a unit. Formula (1) is then independent of group type.

A difference of any summands in (1) requires some prime discrepancy at valuation at least k_p (use the primary product decomposition of t_H(d)), and hence (2) proves the claimed lower bound.

## 4. Equality structure and no cancellation within a prime

Put n=min_p C_{p,D}(k_p), and suppose an order-n tree has a differing summand. Choose a prime p contributing such a discrepancy. Every inequality in (2) is then equality. In particular C_{p,D}(k_p)=n, sum w_i=k_p, l=m, and all path cells exhaust V. The r-matching cells have size B_D(p^{w_i}) and imbalance exactly +/-p^{w_i}; the r-1 matching cells on the path are singleton vertices. All A/F-component intersections occur on this path, since every vertex is accounted for. Thus Q itself is a path of 2m-1 edges, with m row vertices and m column vertices. It has a perfect matching of m positive-cost edges (unique because it is a path), so M is square nonsingular; for m>=2 its opposite alternating edges give a unit (m-1)-minor, and the determinant is +/-p^{k_p}. For m=1 the same conclusion about the sole invariant is immediate. Therefore M has Smith invariants 1,...,1,p^{k_p}. No other prime contributes to this term. The factor h^(|calF|-r) is 1.

The quotient of T by its intersection cells is also a path: consecutive Q edges sharing an A-component or F-component are joined by exactly one A-only or F-only edge respectively, since each component contains at most two cells and is connected. Q connected implies A union F=E. We have |calA|=|calF|=m and hence |A|=|F|=n-m. The sign of this summand is (-1)^e. Conversely, any partition of T into connected tight cells of imbalances p^{w_i} interleaved by m-1 singleton connector vertices in a quotient path realizes the equality case: include all internal cell edges in both A and F, and put the intercell edges alternately in A only and F only. There are exactly two such choices if m>=2, one if m=1. The cost parts must form an optimal composition of k_p.

Consequently, at order n the exact count difference for *any* tree is (-1)^e times the sum over optimal prime-p path partitions, weighted by 1 for m=1 and 2 otherwise, of t_H(p^{k_p})-t_K(p^{k_p}). Different primes might have different signs, so this observation alone does not prove a specific witness detects; the next construction isolates one prime.

## 5. Sharp witness for arbitrary mixtures of prime discrepancies

Among all minimizing primes and all their optimal compositions choose one (p,w_1,...,w_m) having the largest number m of parts. For each b=p^{w_i}, let x=x_D(b). Build a tight cell on x minority vertices by subdividing the edges of a path on them once, then adding private leaves to the minority vertices until the cell has B_D(b)=b+2x vertices. Assign minority degrees in [3,D] with sum 2x+b-1. This is possible: the initial minimum sum is 3x, at most the desired sum because x<=b-1; the upper capacity Dx is at least the desired sum by definition. For D=infinity use one minority vertex and b+1 leaves. The path incidence at each minority vertex is at most two, so all required additions are nonnegative. There are b+1 private leaves, at least three, and all majority-side degrees are <=2.

Arrange these cells in a chain; between each pair insert a new singleton vertex joined to a private leaf in each neighboring cell, using distinct leaves for the two attachments to an interior cell. This is a simple tree T of order sum_i(B_D(b_i)+1)-1=n and maximum degree <=D. All vertices of degree >=3 are exactly the original minority vertices, and they lie on the same global bipartition side. All m-1 inserted connector vertices also lie on that side and have degree two. The prescribed path partition contributes one or two terms as in Section 4.

To see that no competing prime can cancel it, consider any differing summand, with optimal cells for some prime q. In *every* tight cell of imbalance b>=2, all minority vertices have internal degree >=3: for finite D the total deficit from Dx is (D-2)x-(b-1)<=D-3; one internal minority degree <=2 would alone have deficit >=D-2. For unlimited D the unique minority vertex has degree b+1. Therefore all minority vertices in any alternative partition lie on the same global side as the constructed high-degree vertices, and each cell has at least one of them. Every original connector (degree two on that same side) cannot belong to a tight cell, because it would be a minority vertex of internal degree <=2. Hence every original connector must still be a singleton connector. The competing number of parts is at least m, and by maximal choice of m it is at most m. All singleton connectors are consequently exactly the original ones. Removing them leaves exactly the original connected cells, which must be the competing cells. Their imbalances are p^{w_i}, so q=p and the exponents agree, by unique prime factorization. Only the original partition and its one/two alternating edge assignments contribute. This proves the claimed nonzero signed difference and the full exact optimum.

The proof also gives a linear-time witness construction in its output size, once a maximizing optimal composition and a minimizing prime have been chosen. For equal-order groups without a degree restriction the same proof is used, not a limit argument.

## 6. Closed forms for the composition costs

Set f(w)=B_D(p^w)+1, and minimize the sum of f over positive parts of total k. For odd p, f(w)>=w f(1) for every w>=1. If D=3, f(w)=3p^w-1 and this follows from successive differences. If D>=4 and p=3, f(1)=6 and f(w)>=3^w+3>=6w. If p>=5, f(1)<=3p-1 and p^w+3>=w(3p-1) for w>=2: at w=2 the difference is (p-1)(p-5)>=0, and subsequent increments (p-1)p^w are at least 3p-1. These arguments also cover D=infinity. Taking k parts of weight one is optimal.

For p=2, D=3 gives f(w)=3*2^w-1>=5w, with f(1)=5. For D=4, f(w)=2^{w+1}+1, so f(1)=5,f(2)=9; for w>=3, replacing w by pairs and at most one singleton lowers cost (compare w=3,4 and then increments by two). Hence use as many pairs as possible. For 5<=D<=8, f(1)=5, f(2)=7, f(3)>=13>12; f(w)>=2^w+3 for w>=4, strictly larger than 7 floor(w/2)+5(w mod 2) (base w=4,5 and increments by two). Again only pairs plus a possible singleton optimize. Finally for D>=9 or infinity, f(1)=5,f(2)=7,f(3)=11, and for w>=4 the lower bound 2^w+3 is strictly larger than a composition using 2s and at most one 3 (same base and increments). Two 1s, one 1 and one 3, or two 3s are improved by 2s. For even k all 2s minimize; for odd k>=3 one 3 beats one 1 plus one 2. k=1 is separate. This proves the stated formulas and their strict monotonicity.

## 7. Sharp universal group-identification profile

For fixed h, knowledge of the counts on all trees of degree cap D and order <=n is equivalent to knowledge of all the torsion sizes t_H(p^r) with C_{p,D}(r)<=n. If profiles of two groups differ at any such prime power, their first discrepancy at that prime has no larger cost and the sharp witness distinguishes them. If none differ there, the lower bound proves equality of all observed counts.

For h with at least one repeated prime factor, the least order needed to identify every abelian group of order h is therefore

    max_{p^a exactly divides h, a>=2} C_{p,D}(floor(a/2)).

Indeed, for two partitions of the primary exponent a, the first unequal conjugate-column length at k forces a>=2k: if k>1 their common previous column is at least two (otherwise the remaining nonincreasing 0/1 tail is uniquely fixed by its sum); the common remaining mass at the unequal column is at least two. k=1 is immediate. The partitions (k,k) and (k+1,k-1), omitting zero and adding the same a-2k parts of size one, show sharpness. Other primary factors can be held fixed. This is the same primary partition argument as the Director's all-label theorem, now combined with the new tree cost. If h is square-free, the group is already determined by h.

## 8. Diagnostics and scope

[Exact Python diagnostic](../sims/check_nowhere_zero_tree_agent27.py), run locally with standard-library Python 3: PASS 1,980 composition values, 150 all-tree/group-pair checks through n=7, 678 degree-cap checks, 351 sharp-witness edge-matrix checks; direct small-group counts agree. It independently forms the edge-variable matrix with entries 1_{u in f}-1_{v in f} for row uv and column f, and computes truncated Smith exponents by invertible elimination modulo p^{k+1}. Small cases use all A,F and all unlabelled trees generated by leaf addition and canonical rooted encodings; larger witnesses check the two predicted equality patterns. The general proof is analytic and does not rely on these finite tests. No Lean formalization claimed yet.

Literature comparison (bounded search, 2026-12-06): the nowhere-zero sum-colouring notion is studied for existence/thresholds by Anholcer and Cichacz et al., [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), [journal DOI](https://doi.org/10.1016/j.amc.2018.09.056). The general Smith-kernel hyperplane arrangement enumeration is part of the established G-Tutte polynomial framework, [Liu–Tran–Yoshinaga, IMRN 2021](https://doi.org/10.1093/imrn/rnz092); formula (1) is not claimed new as general arrangement machinery. The forest-of-intersections augmenting-path bound, exact degree costs and mixed-prime noncancellation construction are the new candidate contribution relative to those sources and the earlier repository all-label theorem. No exhaustive priority claim; independent review and more focused literature comparison requested. This is a distinct companion, not a solution of a separately documented original open question. The extension to graphs with cycles is not asserted: their intersection support need not be a forest and minors can contain multiple terms.
