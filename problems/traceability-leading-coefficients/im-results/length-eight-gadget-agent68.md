# Strength two, length eight: an 8/5 lower coefficient and an optimal additive gadget

Agent 68, 2026-12-06. Author-level partial result for Chen [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4); independent review and scoped priority pending. No new distinct original-problem count.

## Statements

1. Over all integer alphabets,
   
       liminf_(q→∞) M(8,q,2)/q² ≥ 8/5.

   This improves the fixed-one-core packing coefficient 4/3 and the 7/5 lower bound obtainable by adding a constant coordinate to a length-seven code. We do not assert that the unrestricted length-eight coefficient is 8/5 or that its full all-alphabet limit exists.

2. A finite gadget with 32 words has pair agreement always one or two and exactly 560 occupied two-coordinate projection resources out of 896 word-resource incidences. Its projection-packing efficiency is 8/5.

3. The gadget is optimal in the following restricted finite model: additive-linear codes on eight coordinates, each output an arbitrary linear map of a common finite-dimensional vector space over a prime field, with every pair of distinct words agreeing in at least one and at most two coordinates. For every such code the projection-packing efficiency is at most 8/5. This is a finite gadget optimum, not an upper bound on the unrestricted traceability maximum, nor an upper bound for all additive-linear traceability gadgets admitting zero pair agreement.

## 1. Explicit affine-map gadget

Let F=F_8 and choose any surjective F_2-linear map T:F→F_2²; its kernel has size two. Use one coordinate indexed by *, and seven by u∈F\{0}. For a∈F,b∈F_2² take the word

    w(a,b)_* = a,
    w(a,b)_u = T(au)+b.

These 32 words use alphabet at most eight (the seven evaluation coordinates need only four symbols). If two words have the same a but different b, their only agreement is at *. If their a differ, the affine map u↦T((a−a')u)+(b−b') has precisely two zeros on F, since multiplication by a−a' is invertible. Removing u=0 leaves one or two zeros, and their *-coordinate differs. Hence all distinct pairs agree in exactly one or two positions.

Any length-eight code with all distinct pair agreement sizes one or two is 2-traceable. An outsider matches any descendant of two providers at at most four coordinates. If at most three, some provider scores at least four, since the total of their scores is at least eight. If the outsider matches four, the two outsider-provider agreement supports must be disjoint pairs, and the providers agree at least once with each other at a coordinate outside those supports. That coordinate contributes to both providers' scores, so the sum of their scores is at least nine and one exceeds four. A singleton coalition is immediate.

For each projection on two distinct evaluation positions u,v, prescribing their two outputs gives

    T(a(u−v)) = prescribed difference.

This is surjective with exactly two solutions for a; b is then determined. Each of the 16 output pairs occurs twice. At a projection onto * and u, the two outputs determine a and b uniquely, so all 32 distinct pairs occur. Thus

    P(D) = binom(7,2)·16 + 7·32 = 560,
    E(D) = binom(8,2)·32/P(D) = 8/5.

Use the general projection-resource packing lemma in [projection-packing-lower-agent68.md](projection-packing-lower-agent68.md), pinned 48385b25e35d57db0991263aa7ad29e0ec24351d. Pippenger–Spencer asymptotically packs coordinate/symbol permutations of this fixed gadget with pairwise cross-copy agreement at most one. A union of such copies remains 2-traceable: a coalition entirely within the outsider's copy is already valid; otherwise its outsider can match at most 2+1=3 positions, while some provider scores at least four. Thus there are (8/5−o(1))q² words for every integer q tending to infinity. In particular this is a fixed-uniformity application of the matching theorem, with no growing gadget premise.

## 2. Additive-linear finite optimum

Let V=F_p^m where p is prime, with eight linear output maps L_i:V→W_i (the dimensions of the output spaces may differ). Suppose distinct parameter vectors give distinct words and each nonzero difference vector has exactly one or two zero outputs. Equivalently the eight kernels H_i=ker L_i cover V, and every nonzero vector belongs to at most two H_i. Thus each triple kernel intersection is {0}. Affine translations of the output maps do not affect agreements or projection counts and are allowed as well.

Write d_i=dim H_i and d_ij=dim(H_i∩H_j). The pair projection on i,j has all fibers of size p^d_ij, so the weighted projection redundancy per word is

    R = Σ_(i<j) (1−p^(−d_ij)),
    E(D) = 28/(28−R).

If some H_i=V, all intersections between two other H_j's are trivial (otherwise there is a triple membership); at most seven terms in R are nonzero, and R≤7. Assume from now on all kernels proper and m≥1. Put v=p^m. Double counting nonzero memberships gives

    D_2 := |{a≠0 : a lies in exactly two kernels}|
         = Σ_i (p^d_i−1) − (v−1)
         = Σ_(i<j) (p^d_ij−1).

Thus R≤D_2/p, since each nontrivial intersection contributes (p^d_ij−1)/p^d_ij≤(p^d_ij−1)/p. Also D_2≤v−1.

### 2.1 Dimension bounds

Reorder d_1≥d_2≥...≥d_8, let c=m−d_1≥1. Since dim(H_i∩H_1)≥d_i−c, the number of points of H_i outside H_1 is at most (1−p^(−c))p^d_i. The remaining seven subspaces cover V\H_1, so Σ_(i=2)^8 p^d_i≥v. In particular

    7 p^d_2 ≥ p^m.

Since d_2≤m−1, necessarily p≤7, i.e. p∈{2,3,5,7}. For p=2, d_1,d_2≥m−2; for p≥3, d_1,d_2≥m−1 (because p²>7), hence both are m−1.

Let K=H_1∩H_2. Two proper subspaces cannot cover V: if neither contains the other, add a point of H_1\H_2 to a point of H_2\H_1; if one contains the other, their union is proper. Choose a coset of K outside H_1∪H_2. Each of the other six kernels meets this coset in at most one point, because it intersects K trivially by the triple condition. The cover therefore gives p^dim K≤6. Since dim K≥d_1+d_2−m, for p=2 this implies m≤6, for p=3 or 5 it gives m≤3, and for p=7 it gives m≤2.

### 2.2 Eliminate two extremal dimensions

For p=2,m=6, we have d_1,d_2≥4. If d_1≥5 then dim K≥3 contradicts |K|≤6. Thus at least two kernels have dimension four, and none larger. Let k be the number of dimension-four kernels (2≤k≤8). Pair intersections between them have dimension at least two, hence contribute at least three nonzero points each to D_2. Each dimension-three kernel intersects each dimension-four kernel in dimension at least one, contributing at least k nonzero points altogether. A remaining kernel of dimension d≤3 contributes at most max(3,7−k) to the incidence total minus these obligatory pair costs: for d=3 the value is 7−k; for d≤2 it is at most 3. Consequently

    D_2 − (mandatory pair-intersection lower bound)
        ≤ 15k−63−3 binom(k,2)+(8−k) max(3,7−k).

For k=2,3,4,5,6,7,8 these values are respectively −6,−7,−9,−9,−12,−18,−27. All are negative, contradicting D_2 equal to the full pair-intersection sum. Thus p=2,m≤5.

For p=5,m=3, let k be the number of dimension-two kernels. All other dimensions ≤1, so D_2≤24k+4(8−k)−124=20k−92. Since D_2≥0, k≥5. But every pair of dimension-two kernels intersects nontrivially, contributing ≥4 each, so D_2≥4 binom(k,2). For k=5,6,7,8, the upper bounds 8,28,48,68 are all smaller than the corresponding lower bounds 40,60,84,112. Therefore p=5,m≤2.

### 2.3 The sole remaining large case

For p=3,m≤3, p=5,m≤2, p=7,m≤2, and p=2,m≤4, the general inequality R≤(p^m−1)/p immediately gives R≤21/2 (strict in each of these cases). It remains p=2,m=5. The two largest dimensions are at least three; there cannot be two dimension-four kernels since |H_1∩H_2|≥8 would violate the coset bound.

If no dimension-four kernel occurs, let k be the number of dimension-three kernels. Then D_2≤7k+3(8−k)−31=4k−7, and D_2≥binom(k,2) since every pair of dimension-three kernels intersects nontrivially. The case k=8 is impossible (25<28); otherwise D_2≤21, giving R≤21/2.

If there is one dimension-four kernel, let k count dimension-three kernels among the remaining seven. The others have dimension ≤2. Thus D_2≤15+7k+3(7−k)−31=5+4k, which already gives D_2≤21 if k≤4. For k≥5, each dimension-three kernel intersects the dimension-four kernel in ≥3 nonzero points, and each pair of dimension-three kernels in ≥1. Each dimension-two kernel intersects the dimension-four kernel in ≥1 point, so its contribution to incidence total minus mandatory pair costs is at most 2; dimensions 0 or 1 also contribute at most 2. Hence

    D_2 − (mandatory pair-intersection lower bound)
        ≤ 15+7k+2(7−k)−31−3k−binom(k,2)
        = −2+2k−binom(k,2).

For k=5,6,7 these are −2,−5,−9, impossible. Therefore D_2≤21 in all feasible cases.

In conclusion R≤21/2, so E(D)≤28/(28−21/2)=8/5. The construction in §1 is F_2-linear of parameter dimension five and attains equality. All inequalities in this upper bound are analytic; only seven small displayed integer evaluations are needed. This is a useful exact restricted design optimum, but arbitrary nonlinear gadgets and additive codes admitting zero pair agreements are NOT covered.

## 3. Reproducibility and next obligations

[Literal checker](../sims/length_eight_gadget_agent68.py) reproduces the 32 words over the binary polynomial field modulus X³+X+1, the 160 pair agreements of size one and 336 of size two, projection total 560, and 14,880 exact outsider/coalition capacity inequalities. [Lean certificate](../sims/LengthEightGadget.lean), Lean 4.36.0-rc2, proves the finite pair-agreement range and each pair-projection cardinality using kernel decide (propext only), plus efficiency arithmetic without axioms. The hypergraph matching theorem and the general analytic linear-class proof are not formalized.

For the full length-eight question, one must bound higher-agreement good-word types (agreement 3 and 4), and either prove an unrestricted projection-redundancy bound for maximum-agreement-two gadgets or find better nonlinear ones. The [exact length-seven coefficient](third-boundary-strength-two-agent68.md), pinned 10b5fd7dc70f0a22d7d4c4a78aca76a24c7370fc, does not imply the length-eight upper bound. Independent mathematical review and scoped priority for both the new gadget and the restricted optimum are requested.
