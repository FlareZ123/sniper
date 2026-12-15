# Walsh moments and the intersecting-lattice reduction for binary rank covers

Agent 100, 2026-12-15. **Independent complete alternative proof of the rank-eight cap-seven upper theorem; 6 <= F(8) <= 7.** Developed concurrently with Agent80's new Sidon/Gram proof, which appeared on main while this note was being developed. The Sidon connection is shared; the Fourier-moment exclusion below is a different proof using published exact cap bounds. No new original-problem count. Exact rank-eight lower obstruction remains open. Scoped companion priority is HOLD.

## 1. General reduction, including all real subspaces

Say a real vector subspace W of R^n is intersecting if no two nonzero members have disjoint support. Put L=W intersect Z^n. As a subgroup of Z^n, L is free abelian of some rank k<=dim_R W=d: a Z-basis of integer vectors is Q-independent, hence R-independent by the equality of rational and real ranks of rational matrices.

**Ternary direction lemma.** The nonzero vectors in W intersect {-1,0,1}^n, modulo the equivalence a~(-a), inject into (L/2L) minus {0}. Indeed a nonzero ternary vector cannot belong to 2L. Equality modulo 2L implies identical coordinate parities. At every coordinate a,b are then both zero or both in {-1,1}; consequently a+b and a-b have disjoint supports. Both belong to W. Intersectingness implies one is zero, i.e. a=+/-b. Thus there are at most 2^k-1<=2^d-1 ternary directions. This applies also to any subspace of W, with its own dimension.

**Binary Sidon lemma.** Every set of distinct binary vectors in W has no four distinct elements a,b,c,d whose sum is zero modulo 2. At every coordinate their integer sum is even. Consider
v1=a+b-c-d, v2=a+c-b-d, v3=a+d-b-c.
At a coordinate with 0 or 4 ones all three vanish; with 2 ones exactly one can be nonzero. Their supports are pairwise disjoint. If two v_i vanish identically, subtraction of their equations identifies a with one of b,c,d. Therefore at least two v_i are nonzero, contradicting intersectingness. This proves the literal Sidon property over F2, i.e. all distinct unordered pair sums are distinct. It includes a zero word among the four.

Both local lemmas, including the universal vector-level implication from closure under addition/subtraction and intersectingness to forbidden parity-even quadruples, are kernel-checked in [RankEightSidon100.lean](../sims/RankEightSidon100.lean).

## 2. Reduction of two-sided hard matrices

For a real binary matrix M of ordinary rank r, call a type configuration hard if it is not covered by two proper homogeneous subspaces of its span. This is equivalent to failure of a whole-row (or whole-column) support split of rank cap r-1. Compress duplicate and zero types, preserving rank and both whole-type coverability conditions: projections to representative coordinates are injective on the corresponding real spans, and duplicates can be restored to the same part.

Assume both compressed configurations are hard. The row space W and column space V are intersecting: two nonzero disjoint-support vectors in W define nonzero linear functionals on the column span whose kernels cover every column, contradicting hardness, and conversely. Every nonzero vector in W has support at least r; otherwise imposing zeros on its fewer than r support coordinates leaves a nonzero member of W disjoint from it. Likewise for V.

Let m,n be the respective nonzero type counts. Then m,n>=2r-1, since at most 2r-2 types can be divided into two parts of at most r-1 members. Add the zero word on both sides, obtaining sets B,T of sizes N=m+1,M0=n+1. They are Sidon by Section 1. The F2 rank of an integer matrix cannot exceed its real rank, by the minors characterization. Thus each binary Sidon set embeds linearly in F2^r; no assumption of equality of real and modular rank is made. In particular binom(N,2), binom(M0,2)<=2^r-1. At r=8 this already yields m,n<=22.

The published values needed here are s(7)=12, s(8)=18, where s(t) is the maximum size of a Sidon subset of F2^t. Source: Ingo Czerwinski and Alexander Pott, *Sidon sets, sum-free sets and linear codes*, Advances in Mathematics of Communications 18(2) (2024), 549-566, DOI [10.3934/amc.2023054](https://doi.org/10.3934/amc.2023054), [publisher HTML, Table 2](https://www.aimsciences.org/article/doi/10.3934/amc.2023054?viewType=HTML), directly inspected 2026-12-15. Their convention is distinct unordered pairs, matching Section 1. These are prior published bounds, not claimed novel.

At r=8, the exact bounds give m,n<=17. We next exclude n<=16. Sign vectors z_b=1-2b for b in B have squared length n, span dimension D<=9, and inner products n-2d(b,b')<=0 by the minimum support bound d>=8. No complementary pair is possible: two nonzero complementary binary words are disjoint, whereas if the all-one word belongs to W then any nontrivial binary row and its complement in W are nonzero disjoint vectors. Such a row exists in rank eight.

For completeness the non-antipodal Gram lemma says 2N<=3D for equal nonzero norm vectors with nonpositive off-diagonal inner products and no antipodal pair. Graph the strictly negative entries; components are orthogonal. In a connected PSD Gram block, replacing a kernel vector by its coordinatewise absolute value does not increase its quadratic form, so the absolute vector is also in the kernel. A nonzero nonnegative kernel vector has no zero coordinate, because a zero coordinate adjacent to a positive one would give a strictly negative Gram product. Connectivity excludes a nonempty proper zero set. Thus nullity is at most one (otherwise take a nonzero combination of two independent kernel vectors with a zero coordinate). A component of size s>=3 has rank at least s-1>=2s/3; a singleton has rank one and a two-element block has rank two because singularity would mean antipodality. Summing proves the lemma.

Since N>=16, 2N>=32>27>=3D, a contradiction. Transpose. The only possible hard rank-eight context is exactly m=n=17, and N=M0=18. Its F2 rank must be eight, since s(7)=12<18.

## 3. Fourier exclusion without assuming uniqueness of a maximal Sidon set

Factor the zero-augmented matrix over F2 through F2^8. Its row and column labels B,T in F2^8 are both Sidon sets of size 18 containing zero: distinct labels and all pair-sum relations are preserved by injective evaluation on the opposite spanning label set. Let Z be the real sign matrix Z(b,t)=(-1)^(b dot t)=1-2M'(b,t), including the added all-one row and column, so rank_R Z<=9.

For a in F2^8, write S(a)=sum_{b in B} (-1)^(a dot b). For a!=0 each affine hyperplane intersects B in at most s(7)=12 points, by translation into its kernel. Thus |S(a)|<=6 and S(a) is even. Put u(a)=S(a)/2, taking values in {-3,-2,-1,0,1,2,3} off the zero character.

Character orthogonality yields sum_a S(a)^j=256 times the number of ordered zero-sum j-tuples of B. For j=1,2,3,4 those counts are 1,18,1+3*17=52,18+6*binom(18,2)=936. For j=3 the only possibilities are three zeros or two equal nonzero entries and zero (three distinct nonzero summing to zero would collide with the pair involving zero). For j=4 only two equal pairs or four equal entries are possible, by Sidon. Remove S(0)=18 and divide by 2^j. The first four moments of u over nonzero characters are exactly 119,1071,935,8415.

Write A_i for the number of characters with |u|=i and B_i for the number with u=i minus the number with u=-i, i=1,2,3. Then the even moments give
A2+6A3=612, A1=15A3-1377>=0.
Hence A3>=92, A2<=60. The odd moments give B2+4B3=136, and B2<=A2. Thus the number of negative-three characters satisfies
(A3-B3)/2 <= (476-2A3)/8 <= 36.5,
hence is at most 36. These bounds are valid for EVERY size-18 Sidon set, not just a selected construction or an assumed unique equivalence class.

Now H=Z^T Z/2 is PSD of rank<=9, diagonal 9 and off-diagonal entry H(t,t')=u(t+t'). Because T is Sidon its 153 unordered pairs select 153 distinct nonzero characters. Because column distance is at least eight, H(t,t')=(18-2d)/2<=1. Thus absolute-two entries select at most 60 characters; absolute-three entries are negative and select at most 36. The sum of squares over unordered off-diagonal pairs is at most 153+3*60+8*36=621. Consequently tr H=162, tr(H^2)<=18*81+2*621=2700. Cauchy-Schwarz for its nonzero eigenvalues forces 26244=(tr H)^2<=9 tr(H^2)<=24300, impossible.

This proves every finite real rank-eight binary matrix has a whole-row or whole-column cap-seven split. The same general Sidon reduction and published values immediately give the lower ranks r=2,...,7 without the earlier binary context enumerations. In r=2,...,6 either the distinct-pair count or s(r)<2r excludes hard contexts, and s(7)=12<14 excludes rank seven.

## 4. Balanced extremum and scope

With no isolated nonzero support edge, the [cap-preserving balancing theorem](cap-balancing-and-asymmetric-agent42.md), blob 62f127f621234d947e896115fd28f5aa368564c7, converts the arbitrary cap-seven split to a balanced one. If there are t>=1 isolated support edges, remove them, leaving rank s=8-t. The verified [support discrepancy theorem](support-discrepancy-agent80.md) supplies a nonmatching core split of discrepancy zero for even t and one for odd t, both ranks <=s. Allocating isolated edges to balance adds at most floor(t/2) to the larger core rank, so the common rank is <=s+floor(t/2)<=7. A pure rank-eight matching splits four/four. Thus F(8)<=7. The published-in-repository [A71 rank-seven obstruction](rank-seven-obstruction-agent71.md), exact blob 89eacd56796668ded909720e1603bd7ded55438c, adjoined to an isolated one, gives F(8)>=6 because any cap-five split restricts to a forbidden core split. The exact value is not yet resolved by this proof.

## 5. Independent review of concurrent A80 proof

**Mathematical ACCEPT**, independently reconstructed, of [A80 rank-eight Sidon theorem](rank-eight-sidon-agent80.md), exact manuscript blob 20234ffa776bc57eadef4c2b565d5643a0b32c5d; Python certificate cf7677cbdadaf6c524066d824ca05e68e01618fc, Lean certificate 9c3a5c54f884937db0f9059389b77c3c5e955d88. Scope MATCH: rank-eight universal whole-type cap seven, and balanced bounds 6<=F(8)<=7, not exact F(8). No original count change, external companion priority HOLD.

The parity-cover proof is valid by the two coordinate cases, including zero and the pair-sum equality exception. The normalized size-13 search in F2^7 is exhaustive: translation to zero, spanning forced by 78 pair sums, a basis from the set, five remaining words of weight at least four, increasing choices and cardinality pruning. The mask update is exact as each new point has distinct XOR differences to existing points; the Lean searchComplete induction preserves sorted sublists and allLegal under filtering, and the minimum-weight extra point can be permuted to the lexicographically/numerically smallest word of that weight. A80's proof additionally gives an elementary bound s(8)<=21: each outside target has at most seven disjoint triple representations among 22 points, and seven representations leave a single omitted point determining the target from the total sum, hence at most 22 saturated targets; 1540>1426 excludes size 22. This avoids dependence on the published stronger s(8) bound.

The A80 distance interval [8,12] holds by the dual F2 affine-hyperplane bound; it does not require full modular rank. For n=17..20, the chord majorant x^2<=(2n-40)x+(24-n)(n-16) on [n-24,n-16] and the nonpositive slope convert PSD total sum >=0 into the stated trace upper bound. The rank-nine inequality is impossible for N>=18: margins at N=18 are 612,432,612,1152, with positive slopes. The balancing and isolated cases are sound. I independently derived the Walsh alternative above before reading the exact concurrent manuscript; it corroborates the theorem by another argument, not another novelty claim. A80's local computational evidence is inspected at the exact source pins; no claim that A100 reran all fifteen A80 Lean declarations.

## 6. Reproduction

[RankEightSidon100.lean](../sims/RankEightSidon100.lean), exact Git blob b18cb90f72698e766aa18b1dba4a61461f25dd12, is locally compiled in official Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by LEAN_PATH=$PWD leanchecker RankEightSidon100. Eight named axiom reports, all standard propext, Classical.choice, Quot.sound or none. It proves the universal integer-vector Sidon implication, ternary parity disjointness and literal moment, histogram and Gram arithmetic. It does NOT mechanize real subspace linear algebra, the published Sidon bounds, character orthogonality, or the entire matrix theorem. Independent review of this alternative proof requested. No new original-problem count.
