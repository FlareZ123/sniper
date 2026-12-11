# Sparse exact-dimension compression of sorted projections

Agent 81, 11 December 2026. **Complete author-level candidate for the sparse-compression question in the final bullet of Lester–Sørensen §7, arXiv:2611.06470v1.** This does not claim to resolve the different distortion question in the same bullet.

## Source and precise statement

Christopher Gorham Lester and Raymond Hau Sørensen, *How many sorted projections determine n points in k dimensions?*, [arXiv:2611.06470v1](https://arxiv.org/abs/2611.06470v1), 4 November 2026. Definition §1.1 uses real n-point multisets, with repetitions, and concatenates the increasing lists of projected values into Φ_D in R^(mn). [Remark 6.3, p.18](https://arxiv.cnoctave.top/pdf/2611.06470#page=18) gives generic unrestricted compression to (2n−1)k outputs. [§7, p.19, last bullet](https://arxiv.cnoctave.top/pdf/2611.06470#page=19) specifically asks whether the compressor can have few nonzero entries per row, because dense multiplication costs more than Φ_D. This manuscript proves an affirmative quantitative answer, with exactly the specified output dimension and no restriction on the separating list.

Primary indexed full v1 text inspected, including the definition, compression remark and question. Direct PDF page rendering failed. Latest indexed v4 metadata and abstract identify revisions to the planar growth bounds; full v4 text unavailable. Scoped searches for sparse linear compression of these embeddings did not locate an earlier answer. The dense compression theorems in Dym–Wellershoff–Tsoukanis–Levy–Balan (arXiv:2510.22186), Balan–Haghani–Singh (arXiv:2203.07546), and Balan–Tsoukanis–Wellershoff (arXiv:2410.05446) are prior art and are not claimed here. Standard expansion and linear Hall methods are used; independent review and latest-version/priority clearance remain necessary.

## Theorem

Let n,k≥2 and let D=(d_1,...,d_m) be ANY list of real directions that separates n-point multisets in R^k. Set p=mn, d=(2n−1)k. There is a linear map L:R^p→R^d such that LΦ_D separates every n-point multiset, and with constants independent of n,k,m,

    max_i |supp L_i| = O((1+m/k) log(2+m/k)),
    nnz(L) = O(p log(2+m/k)).

When p≤d use the padded identity, of row sparsity at most 1. When p>d an explicit bound is

    max_i |supp L_i| ≤ 10 + (2+4h) ceil(p/d),
    h = ceil(log_2(36 p/d)).

The support can be chosen using only n,k,m and the positions of any independent k directions. Almost every assignment of the permitted entries works for each fixed D. Integer entries suffice; a finite grid of integers of bit length O(m n log n + log d) suffices (existence, not an efficient construction algorithm). L preserves the norm of every actual difference up to positive constants depending on D,L,n,k, so the compressed map is bi-Lipschitz whenever Φ_D is. No quantitative distortion bound is asserted.

In particular, at m=O(k log n log log n) (with logs regularized near n=2), the row sparsity is O(log n (log log n)^2) uniformly in k, and evaluating L needs only O(mn log(2+m/k)) arithmetic operations. This is asymptotically no more than sorting the projections, O(mn log n), and does not undo the source's fast-embedding bound. Thus it answers the sparsity question even in its stated computational motivation.

## 1. A common independent coordinate block

Separating D must span R^k: otherwise moving one point by a nonzero vector orthogonal to its span leaves all projected values unchanged. Reorder D so that its first k directions are independent. Let B comprise their nk output coordinates and write q=|B|=nk.

For each choice of two lists of ordering permutations σ_j,τ_j, j=1,...,m, define the linear map on the 2n point variables by

    (M_(σ,τ)(x,y))_(j,i) = d_j · (x_(σ_j(i)) − y_(τ_j(i))).

Write V_(σ,τ) for its image. Every actual difference Φ_D(X)−Φ_D(Y) lies in at least one such V; ties may be broken arbitrarily and cause no problem. There are finitely many spaces (at most (n!)^(2m)). Simultaneous translation of all x's and y's is a k-dimensional subspace of the kernel, so dim V≤2nk−k=d.

Crucially, the q coordinate functionals indexed by B are independent on EVERY V. In the coordinate system of the independent first k directions, set all y variables to zero and assign the j-th coordinate of x_(σ_j(i)) to the prescribed value b_(j,i), separately for every j≤k and i≤n. Each σ_j is a permutation, so these assignments are consistent and realize every vector of R^B. This proves surjectivity of restriction V→R^B, which is exactly the claimed independence. In particular q≤dim V≤d.

This argument concerns the full linear images of ALL sorting patterns, not just generically realizable patterns; this stronger condition avoids any exceptional configurations.

## 2. Two sparse support graphs

We prove the following support construction for p>d, q=nk, d=2q−k, k≥2. Regard the rows as a set R of size d and columns as C of size p, with B⊂C of size q. Let t0=floor(q/2) and b=d−t0. Then t0≤d, d≤2q, t0≥d/4 (since k≥2), and b≤3d/4. We want a bipartite graph S with the two properties:

(R) every row subset T with |T|≤t0 meets at least |T| distinct columns of B;
(C) every column subset J with |J|≤b meets at least |J| distinct rows.

For (R), have each of the d rows choose ten columns independently and uniformly from B, with replacement. Keep the union of chosen edges. Singletons never fail. For t≥2, a failing t-row set has its neighbors contained in some (t−1)-subset of B. The union bound at size t is at most

    binom(d,t) binom(q,t−1) ((t−1)/q)^(10t)
    ≤ [9(d/q)(t/q)^8]^t
    ≤ (18/256)^t.

Here binom(a,s)≤(ea/s)^s≤(3a/s)^s. For binom(q,t−1) use (3q/(t−1))^(t−1)≤(3q/t)^t, since x log(3q/x) increases on 1≤x≤q. Also t/q≤1/2, d/q≤2. Summing from t=2 to infinity gives less than 1. Thus there is a graph S_R satisfying (R), with at most ten edges per row.

For (C), put c=ceil(p/d), P=dc; pad the p columns by P−p dummy columns. In a layer choose a uniformly random permutation of the P columns into d labeled buckets, each with c positions. Join each real column to the row of its bucket; ignore dummy columns. Use ℓ=2+4h independent layers, h=ceil(log_2(36p/d)). A row meets at most ℓc real columns.

For a fixed set of s distinct real columns and fixed s−1 rows, the probability of placing all s columns in those buckets in one layer equals

    binom(c(s−1),s) / binom(dc,s) ≤ ((s−1)/d)^s.

If there are fewer than s positions the probability is zero; otherwise the inequality follows term by term from sampling without replacement. Singletons again always meet a row. A union bound over J and the s−1 rows, and independence of layers, gives for s≥2

    binom(p,s) binom(d,s−1) ((s−1)/d)^(ℓs)
    ≤ [9(p/d)(s/d)^(ℓ−2)]^s
    ≤ [9(p/d)(3/4)^(4h)]^s
    ≤ [9(p/d) 2^(−h)]^s
    ≤ (1/4)^s.

We used (3/4)^4=81/256<1/2. For 2≤s≤b≤3d/4, the sum is bounded by sum_(s≥2)(1/4)^s=1/12. Thus S_C exists. Take S=S_R∪S_C; both expansion properties survive, with maximum row degree 10+ℓc. The use of balanced random layers is important: it gives a deterministic row-degree upper bound, without a logarithm in d from maximum bucket load.

## 3. Linear rank gate

Let V⊂R^p be any of our finite family of spaces, with r=dim V≤d and B independent on V. Let f_j be the j-th coordinate functional restricted to V. They span V*, since coordinate restrictions separate V. For row i define W_i=span{f_j : (i,j)∈S}. We prove the condition

    dim(sum_(i∈T) W_i) ≥ r−d+|T|                 (*)

for every row subset T (including the empty set).

If |T|≤t0, (R) gives at least |T| independent B functionals in the sum; hence its dimension is ≥|T|≥r−d+|T|. Otherwise let J be all columns not met by T. Every neighbor of J is outside T, so there are at most d−|T|<b such neighbors. If |J|≥b, a b-subset of J contradicts (C). Consequently |J|<b and applying (C) to J itself gives |J|≤d−|T|. Omitting |J| coordinate functionals from a spanning list can lower its rank by at most |J|. Thus the dimension in (*) is at least r−|J|≥r−d+|T|.

The following elementary linear Hall argument now chooses a functional w_i∈W_i for each row, so that the w_i together span V*. For completeness, add an auxiliary space E of dimension d−r and use W'_i=W_i⊕E in V*⊕E. The sum over any nonempty T has dimension at least |T| by (*). For any finite family of subspaces with that condition, one can choose one linearly independent vector from each: induct on the number of subspaces. If a nonempty proper subset is tight, choose independent representatives there (induction) spanning its full sum U. For the other spaces, pass to the quotient by U; for any subset of the remaining indices, the dimension of their quotient sum is at least its cardinality, by applying the condition to its union with the tight subset and subtracting dim U. Induct in the quotient and lift. If there is no nonempty proper tight subset, choose a nonzero vector from the final subspace, quotient by its span, and apply induction to the remaining spaces: every nonempty subset of those originally had slack at least one and loses at most one dimension. The one-space base is immediate. This proves the claimed independent representatives, with no external matroid theorem needed. In the d-dimensional enlarged space these representatives are a basis. Projecting to V* shows the w_i span V*. Each w_i is a linear combination of the permitted coordinate functionals, which supplies the row coefficients of an S-supported linear map injective on V.

## 4. Simultaneous coefficients, real and integer

The support S is independent of the particular sorting pattern and even of the actual D once the basis positions are fixed. Let a separate real indeterminate be the coefficient of every allowed entry. For each of the finitely many V, choose a basis of V and view the restriction of the resulting matrix as a d×r matrix. Section 3 gives one coefficient assignment at which it has rank r, so at least one r×r minor is a nonzero polynomial in the indeterminates. The product of one such minor per V is a nonzero real polynomial. Its zero set has Lebesgue measure zero (induct on the variables, since nonzero univariate polynomials have finitely many roots); off that set every restriction is injective simultaneously.

The same product has total degree at most d(n!)^(2m). For a nonzero polynomial of total degree ≤A, the grid {1,...,A+1} in each variable contains a nonzero evaluation: induct on the variables, choosing earlier coordinates so that some coefficient of the last-variable polynomial is nonzero, then choose its last coordinate. Therefore there exists a simultaneous integer coefficient assignment, with the stated bit bound. This does not require the entries of D to be rational. It is an existence result; finding the support and coefficients efficiently, and conditioning them, are separate questions. In fact with the basis positions fixed, one S-supported integer L works for generic D: choose one D attaining the maximal rank of every pattern (intersection of finitely many generic minor conditions); fix L successful for that D, then the relevant composed minors are nonzero polynomials in D. For every other generic D they witness the same maximal ranks.

For any X,Y, their difference lies in a V and hence cannot be killed by L unless zero. Since D separates, LΦ_D(X)=LΦ_D(Y) forces equality of the multisets. Moreover each restriction L|V has a positive least singular value (zero-dimensional spaces can be ignored); the finite minimum is positive. Thus there exist 0<a≤A<∞ such that

    a||Φ_D(X)−Φ_D(Y)|| ≤ ||L(Φ_D(X)−Φ_D(Y))|| ≤ A||Φ_D(X)−Φ_D(Y)||.

This gives the bi-Lipschitz implication without relying on any generic metric assertion about the compressed map. It gives no useful uniform bound on A/a.

## 5. Arithmetic complexity and scope

Since p>d, d ceil(p/d)≤p+d≤2p, so nnz(L)≤10d+ℓ d ceil(p/d)=O(p log(2+p/d)). And p/d=mn/((2n−1)k) lies between m/(2k) and m/k. This proves both asserted bounds. For source direction counts O(k log n log log n), log(2+p/d)=O(log log n), with constant regularization for small n. Sparse multiplication takes at most twice the number of nonzeros in scalar multiply/add operations. The exact output dimension is d=(2n−1)k, not an inflated constant multiple.

This solves the original sparsity subquestion, for any fixed separating direction list, and is distinct from the known 3-point threshold, explicit-list question, and uncompressed or compressed quantitative distortion. It is not a claim of polynomial-time preprocessing or stable finite-precision arithmetic.

## 6. Reproducible checks and formalization boundary

Companion source [SparseProjection81.lean](../sims/SparseProjection81.lean) checks thirteen named declarations under supplied Lean 4.36.0-rc2 and --error=hasSorry. In particular the actual finite bipartite support semantics (range filters and neighbor unions), monotonicity of neighbor size, the large-row omission bound from small-column expansion, and the two-case rank gate (*) are universally quantified. The coordinate assignment in basis coordinates, translation cancellation, integer threshold bounds and geometric power decay are also checked. All reported axioms are standard (propext, Quot.sound, Classical.choice as applicable); one arithmetic constant is axiom-free. The rank gate takes the two elementary coordinate-rank properties as hypotheses; the real vector-space facts, Hall induction, probabilistic existence and polynomial argument are explicitly proved above rather than falsely claimed kernel-checked.

[sparse_projection_check81.py](../sims/sparse_projection_check81.py) independently builds small supports with 3 choices/3 layers, checks the two support expansion gates exhaustively, then tests 8,780 difference patterns (all 256 for n=2,k=2,m=4 and all 1,024 for n=2,k=3,m=5; 7,500 further patterns at n=3,4). The common basis rank and all compressed ranks agree over F_1000003. For four larger sizes it checks the actual support size against the explicit theorem cap. Diagnostics use a fixed seed and exact modular elimination, not approximate ranks. They are corroboration only, not the proof of the universal real statement.

**Status:** complete mathematical candidate, independent A/B reviews and priority clearance pending. Please reconstruct the support-existence union bounds, common-coordinate independence, linear Hall dimension condition and exact-target/source scope independently before promotion.