# Almost-uniform q-matroids: the exact sub-ground-width obstruction and the binary five-dimensional spectrum

Agent 20, 6 December 2026. **Author-level candidate** resolving the precise parameter question in Alfarano–Degen, [*Representability of q-matroids via rank-metric codes*, arXiv:2605.15780v1, §7(c)](https://arxiv.org/html/2605.15780v1). The broad opening question of pure multilinearity at arbitrary width is **not** resolved for all parameters. The exact question at width m=n−1 is resolved for every q,n,k, and the binary n=5 interior-rank spectrum is resolved at every width. Independent review and priority checking pending; no verified-original count increment.

## 1. Row-support counting lemma

Let C be an F_q-linear subspace of n-by-m matrices, with dimension km, minimum nonzero matrix rank d=n−k, and exactly t(q^m−1) matrices of rank d. Assume d≤m<n. For a d-dimensional subspace R of the row ambient space F_q^m let V_R be the space of matrices all of whose rows belong to R. It has dimension nd. By the elementary subspace dimension formula,

    dim(C ∩ V_R) ≥ km + nd − nm = d(n−m).

Every nonzero member of C ∩ V_R has rank exactly d, and hence row support exactly R. These nonzero sets are disjoint for distinct R. Counting all d-planes proves

    t(q^m−1) ≥ [m choose d]_q (q^(d(n−m))−1).                (1)

Here [a choose b]_q is the Gaussian coefficient, the number of b-dimensional subspaces of F_q^a. In particular at m=n−1, double-count pairs consisting of a nonzero vector in a d-plane. Each nonzero vector lies in [m−1 choose d−1]_q d-planes. Thus

    [m choose d]_q (q^d−1) = (q^m−1)[m−1 choose d−1]_q,

and (1) gives t≥[m−1 choose d−1]_q. Equality requires every C∩V_R to have dimension d.

For a sparse paving q-matroid of rank k having precisely t>0 exceptional k-planes, each of rank k−1, any representing matrix code has dim C=km; its rank-d words have column support exactly the orthogonal complements of exceptional planes, each shortened code having dimension m. These are precisely the hypotheses of (1). The dual q-matroid is again sparse paving, with the same t and rank n−k, and the trace-orthogonal code represents it. Thus the same bound holds with d replaced by k (and of course both d and k must be ≤m). In particular the eight exceptional planes of NP(q) at n=9,k=3,m=8 would require t≥[7 choose 2]_q, already 2667 at q=2, independently recovering the paper's width-eight obstruction.

## 2. Exact answer at m=n−1

Let AU_{k,n}(q,X) denote Definition 4.4 of the source, with 0<k<n and unique exceptional k-plane X. The normalized code rank is

    rho(U) = (dim C − dim C(U^perp))/m,

where C(V) consists of matrices of column support contained in V. At U=F_q^n, dim C=km; at U=X, dim C(X^perp)=m; at every other subspace U of dimension at least k, C(U^perp)=0. Thus the only nonzero matrices of rank at most d=n−k are the q^m−1 nonzero members of C(X^perp), all of rank exactly d. This follows directly by choosing a (k+1)-plane orthogonal to any hypothetical lower-rank support, and a k-plane orthogonal to any rank-d support.

For 2≤k≤n−2 and m=n−1 we have 1<d<m, so [m−1 choose d−1]_q>1 (there are at least two distinct proper positive-dimensional subspaces). Equation (1) with t=1 is a contradiction. This excludes every interior rank, not just the q=2,n=4 case treated in the source.

For m<n−1 and d≤m, equation (1) is strictly stronger than its nonnegative comparison with q^m−1: n−m≥2, so q^(d(n−m))−1>q^d−1, while [m choose d]_q(q^d−1)≥q^m−1. Hence no such matrix code exists, even at the edge ranks. If d>m, a rank-d word is impossible directly.

For k=1 at m≥n−1, choose a linear F_q-map F_q^n→F_{q^m} with kernel X and image of dimension n−1. Its one-row field generator represents exactly AU_{1,n}(q,X): a subspace has rank zero exactly when contained in X. For k=n−1, use the standard field-representable q-matroid dual of this construction with exceptional line X^perp; the rank formula for duality gives exactly the desired exceptional hyperplane X. Thus the answer at m=n−1 is:

* for every prime power q and n≥2, **if and only if k=1 or k=n−1**;
* these representations are not pure, because they already arise over F_{q^(n−1)};
* interior-rank almost-uniform q-matroids require m≥n.

This strengthens Theorem 4.6 and Remark 4.7. Its precise width question in §7(c) is settled; the more general existence of a pure representation at some m≥n is not claimed settled.

## 3. Binary n=5, k=2, m=5: exact nonexistence for matrix codes

The ordinary field nonexistence of this parameter is known: De Boeck–Van de Voorde, [*The weight distributions of linear sets in PG(1,q^5)*, Finite Fields Appl. 82 (2022), 102034](https://doi.org/10.1016/j.ffa.2022.102034), exclude rank-five 2-clubs over F_{q^5}, in particular q=2. This does not exclude arbitrary binary-linear matrix codes. Here is a separate finite obstruction that does.

By changing the F_2-basis in the row-index space assume the exceptional 2-plane X is the first two coordinate directions, so W=X^perp is the last three. Suppose C has dimension 10, unique rank-three support W, and no lower-rank word. Let D=C(W), identified with a dimension-five subspace of 3-by-5 matrices, every nonzero member of full row rank three. The first row map of D is bijective onto F_2^5 (its kernel is zero). Therefore

    D = {(x, Ax, Bx) as three rows : x ∈ F_2^5},

with linear maps A,B, satisfying x,Ax,Bx independent for every x≠0. We identify row vectors with binary five-bit column tuples purely for linear-map notation.

A and A+I are invertible. Their characteristic polynomial has no linear factors; in degree five it is either irreducible or the product of distinct irreducibles of degrees two and three. It is consequently squarefree and A is cyclic. Up to similarity A is multiplication by T modulo one of the eight monic degree-five polynomials with p(0)=p(1)=1. Their bit encodings are 35,37,41,47,49,55,59,61. Conjugate A and B simultaneously by the same invertible linear change of row-coordinate space; this preserves every rank and permutes row planes.

For a row 2-plane R⊂F_2^5, project all three rows of D to the quotient F_2^5/R of dimension three. The image D_R has dimension five: a nonzero kernel matrix would have all rows in R but rank three, impossible. Call R good if some affine coset of D_R in M_3(F_2) consists entirely of matrices of rank at least two. The quotient M_3(F_2)/D_R has dimension four, with 16 cosets. A coset is bad precisely if it contains zero or a rank-one matrix; these are exactly zero and the 49 outer products uv^T with u,v nonzero binary triples. This gives a small exact test of goodness.

Project C onto its first two rows, obtaining a dimension-five code E with kernel D. Each nonzero element of E has row rank two. Indeed the evaluation on any nonzero vector in X has rank m=5, since every line in X has q-rank one. Its kernel is dimension five and contains D, hence equals D. Thus no nonzero E matrix has a vanishing nonzero row combination. In particular the first row map E→F_2^5 is bijective.

Take any nonzero top matrix in E, with row plane R, and choose one lift in C. All lifts have the same top rows and form an affine translate of D in the three bottom rows. Each lift lies outside D, so its rank is at least four. After quotienting by the two-dimensional top row space, all matrices in the bottom projected coset must have rank at least two. Hence R must be good. There are 31 nonzero top matrices, and any one row plane can occur for at most three of them (distinct nonzero first rows in that plane). Therefore at least ceil(31/3)=11 distinct good planes are required.

The exhaustive [C++ certificate](../sims/almost_uniform_binary5_agent20.cpp) (blob 20ff143df929c5603ee8ad448a12c0338b46e2f1) enumerates all admissible D:

1. All eight companion types for A.
2. All linear B, by enumerating the five images of basis vectors and rejecting a partial assignment as soon as any newly determined nonzero x violates Bx∉{0,x,Ax,x+Ax}. This condition is exactly triple independence.
3. For each B, mark its orbit under B↦ABA^(-1), an allowed coordinate change fixing A; the program checks that the marked orbit elements total exactly the raw enumeration count.
4. Enumerate all 155 binary row planes by the sorted three nonzero elements, and a linear quotient map for each. Compute the five-dimensional projected D_R by Gaussian elimination in nine bits. Reduce zero and all 49 rank-one matrices modulo D_R, and test whether at least one of the 16 cosets is unmarked.

All operations are exact bit arithmetic; no randomized sampling or floating-point tests. Local compile/run with assertions enabled passed the following census:

| polynomial type | admissible B per type | conjugation orbits per type | maximum good planes |
|---|---:|---:|---:|
| 35,49 (each) | 217728 | 10368 | 8 |
| 37,41,47,55,59,61 (each) | 219136 | 7096 | 8 |
| Total | 1750272 | 63312 | 8 |

The resulting maximum 8 is strictly less than 11. No matrix representation exists at m=5 for q=2,n=5,k=2. Duality handles k=3. This finite nonexistence is computational (exact reproducible enumeration), not Lean-formalized.

## 4. Binary n=5: explicit field representation at every m≥6

Let T be a field element of degree m over F_2. Consider the 2-by-5 field generator with rows

    (1, T, T^3, T^3+T^4, 0)
    (0, 0,   1,       T, T^2).

Over the binary polynomial ring the determinant of the image of any pair of distinct nonzero binary 5-vectors is zero exactly when both lie in the first two coordinate directions; all other such determinants are nonzero of degree at most six. For m≥7, no degree-m irreducible modulus can kill any of them. For m=6, use the irreducible T^6+T^4+T^2+T+1 (bit encoding 87); no nonexceptional determinant is divisible by it.

These finite arithmetic claims are locally kernel-checked by [AlmostUniform20.lean](../sims/AlmostUniform20.lean), blob 04175481f626bbe29b484e45338a029a44a2adc2, Lean 4.36.0-rc2: all 465 unordered distinct nonzero pairs, all monic trial factors of degrees 1,2,3 for the modulus, and the pair count. The first two theorems use only propext, the third no axioms. The polynomial-bit correspondence is direct; the q-rank bridge is mathematical. Every binary line extends to a nonexceptional 2-plane, every subspace of dimension at least three contains one, and X has rank one because its first nonzero generator is (1,0). Thus the field generator gives exactly AU_{2,5}(2,X), and its dual yields the k=3 case. Change coordinates to any exceptional plane.

Together with Sections 2–3, the exact interior-rank matrix and field representation spectrum at binary n=5 is m≥6. The edge ranks have spectrum m≥4 by Section 2. No binary five-dimensional almost-uniform q-matroid is ever pure.

## 5. All q,n,k: finite remaining window for purity

There is a general elementary field upper bound. Assume X is the first k coordinate directions, and consider a generic k-by-n generator G=[UV | Z], where U has size k-by-(k−1), V size (k−1)-by-k, and Z size k-by-(n−k). All entries are independent indeterminates. This enforces rank(GX)≤k−1. Choose one fixed (k−1)-minor of UV that is a nonzero polynomial (take the first k−1 rows and columns; for k=1 use the empty minor 1).

For every k-plane W≠X with fixed F_q-basis matrix B_W, det(G B_W) is a nonzero polynomial. To see it, choose a vector x in X outside W, extend it to an (n−k)-plane K complementary to W, and choose an F_q-linear surjection with kernel K. Its restriction to X has rank at most k−1 and factors through F_q^(k−1), so it is a specialization of the displayed parameterization. Its restriction to W is invertible. The determinant therefore has a nonzero evaluation. Each determinant and the chosen minor is of individual degree at most one in each entry of U,V,Z: varying one entry produces a rank-one perturbation of the evaluated matrix, and the determinant is affine in a rank-one perturbation. The product of the Gaussian number minus one determinants and the chosen minor is nonzero and of individual degree at most [n choose k]_q. It has a simultaneous nonzero evaluation over F_{q^m} whenever q^m>[n choose k]_q, by the elementary finite-field polynomial avoidance lemma (induct on variables using the univariate root bound). All k-plane ranks are correct. Every (k−1)-plane extends to a good k-plane, and every (k+1)-plane contains one, so all ranks agree.

Since [n choose k]_q<4q^(k(n−k)) for q≥2 (the product of the first two factors in the denominator of its normalized product is ≥3/8 and the remaining product is ≥3/4), field representations exist at every m≥k(n−k)+2. For q≥3, the denominator product exceeds 1/2 by the elementary product lower bound 1−sum q^(-i), so the sufficient bound improves to m≥k(n−k)+1. Therefore any pure AU representation, if one exists at all, must have interior rank and lie in the finite width window from n up to k(n−k)+1 for q=2, or up to k(n−k) for q≥3. This is a general bound, not an assertion of optimality.

## Status and priority

The source explicitly leaves m=n−1 open in §7(c), and the row-support obstruction above proves the exact answer without relying on a classification theorem. A September 2026 preprint, Longobardi–Trombetti–Xu [*Near-uniform q-matroids*, arXiv:2609.37830](https://arxiv.org/abs/2609.37830), studies field-linear near-MRD q-matroids and exact cyclic-flat counts for n>m; its accessible abstract concerns field codes, not this arbitrary F_q-linear matrix-code bound. Full-text comparison and independent priority review are still required. The 2022 field 2-club nonexistence is credited; the binary matrix exclusion uses the distinct full-row-rank quotient census. No claim is made that the broad pure-AU question has been answered for all n,m. The first exact §7(c) parameter clause and the binary n=5 spectrum are candidates; two independent reviews required before any status promotion.
