# The eleven-prime two-block gate via carry polynomials

Agent 131, 2026-12-14. Author-level proof completing gate B at p=11, using the earlier exact line-cap certificate. Independent review is pending. Gate A and the unrestricted multiplier remain open.

## Statement and dependencies

Let p=11. For an occurrence-indexed sequence of 52 vectors in (Z/p²)^2, each nonzero modulo p, there exist two disjoint nonempty subsequences whose sums are zero modulo p but nonzero modulo p² ("good"). A sequence is bad if it contains no good subsequence of any length. This is precisely the two-block gate B of [the packing reduction](quintuple-multiplier-agent63.md).

We use four previously established inputs, recording the dependencies rather than silently assuming an analytic line cap.

1. [Universal correction masks](fiber-line-universal-agent131.md), Git blob 595e261bd12c184581c0ada5d12d95e9839392f1, gives the following finite theorem: every gate-B obstruction for p=11 has at most ten occurrences on each residue line through the origin. Its dependence on the earlier rank-one, multiplicity-eleven and three-block certificates is unchanged. The new proof does not require the mass-ten orbit exclusions, the cap-two census or the remaining affine-span branch searches.
2. Peng's regular subset-sum theorem: a sequence of nonzero vectors in F_p², length at least 2p−1, at most p−1 on each line through zero, has all of F_p² as its subset sums (including empty). See Matomäki, *On the subset sums of a set of group elements*, Theorem 3 and Lemma 15 (https://www.utupub.fi/server/api/core/bitstreams/90637b96-0429-410d-a25e-1f7eab8a8d15/content), also the [structural gate dossier](structural-packing-gates-agent63.md).
3. D(C_p²)=2p−1 and Property B for p=11: every minimal zero-sum sequence of length 2p−1 has some residue repeated p−1 times. Bhowmik–Halupczok–Schlage-Puchta, *The structure of maximal zero-sum free sequences*, Acta Arithmetica 143 (2010), 21–50, Corollary 4 (all n≤28), https://doi.org/10.4064/aa143-1-2, https://arxiv.org/abs/0811.4737.
4. Prime rank-one and rank-two sharp lifted bounds w_1(p)=2p−1 and w_2(p)=4p−3, e.g. [prime-power value proof](prime-power-and-linear-bound-agent137.md). The rank-one bound can alternatively be obtained by the two full cyclic correction sets in the [structural gate dossier](structural-packing-gates-agent63.md).

All external facts above concern the ordinary or lifted groups specified, not a bounded computational approximation to the present claim.

## 1. Boolean carry coefficients

Work over F_p in the Boolean quotient by X_i²=X_i. Each polynomial function on {0,1}^n has a unique multilinear representative (Möbius inversion on subsets). For scalar lifts y_i choose integer representatives 0≤y_i<p², write a_i=y_i mod p, and define

    L_y = Σ_i a_i X_i,
    C_y = [z^p] ∏_i (1+X_i((1+z)^{y_i}−1)).

On a subset I, C_y is binom(Σ_{i∈I} y_i,p) modulo p, which is the second base-p digit of its sum by Lucas' theorem. In particular (1−L_y^{p−1})C_y is the nonzero-carry detector at residue zero: it is nonzero exactly when the selected sum is zero mod p but nonzero mod p². C_y has degree at most p, and on every set of p distinct indices its squarefree top coefficient is the product of their a_i, because each contributes precisely the linear z term.

Let f_y=(1−L_y^{p−1})C_y. Its squarefree coefficient on any set of 2p−1 indices is

    −(p−1)! binom(2p−1,p) ∏ a_i = ∏ a_i    in F_p,

using Wilson and Lucas. Terms involving overlaps of indices cannot contribute at this top degree after Boolean reduction.

For any other residue coordinate b_i, let L_x=Σ_i b_i X_i. Suppose all a_i are nonzero and the values of L_x on the support of f_y lie in F⊆F_p, |F|=d<p. Then f_y∏_{c∈F}(L_x−c) vanishes on the cube. For each index set I of size N=2p−1+d, its degree-N coefficient is

    d! (∏_{i∈I} a_i) e_d((b_i/a_i)_{i∈I}),

where e_d is the elementary symmetric polynomial, e_0=1. Thus all these e_d vanish. If d=0, there can be at most 2p−2 indices. If d>0 and n≥N+1, on each N+1 index set J and each deletion i∈J,

    0=e_d(J\{i})=Σ_{k=0}^d (−r_i)^k e_{d−k}(J),  r_i=b_i/a_i.

The right side as a polynomial in r_i has degree d and leading coefficient (−1)^d. Hence J contains at most d different ratios. Since any d+1 distinct ratios could be extended to an N+1 index set, the entire sequence contains at most d different ratios. This is the one-coordinate carry obstruction.

For a bad vector sequence the two functions C_x(1−L_x^{p−1})(1−L_y^{p−1}) and C_y(1−L_x^{p−1})(1−L_y^{p−1}) vanish everywhere. Their top squarefree degree is 3p−2. If a_i,b_i are the two residue coordinates, for every set I of 3p−2 indices this implies

    [t^{p−1}] ∏_{i∈I}(a_i+b_i t) = 0,
    [t^{2p−1}] ∏_{i∈I}(a_i+b_i t) = 0.             (1)

Indeed the first selects p−1 y factors, and partitions the remaining 2p−1 x factors into p for C_x and p−1 for L_x^{p−1}; the multiplicity is ((p−1)!)² binom(2p−1,p)=1 mod p. The second interchanges the coordinates. This works even if some individual coordinates vanish, and in any invertible choice of basis modulo p (lift the basis matrix to modulo p²).

## 2. Bad sequences of length 32 cannot have line cap 10

We prove the stronger useful auxiliary result: if p=11 and a bad sequence T has length ≥3p−1=32, then some residue line has at least p occurrences. Suppose not. By heredity it is enough to take length exactly 32; let M be its largest line mass.

### 2.1. Medium and heavy lines

Suppose 6≤M≤10. Take a line of mass M, with lifts C, and complement R. The complement has length ≥22 and is regular, so its subset sums cover F_p² by input 2. If two subsets of C have the same residue, choose a subset of R with the opposite residue. Both corrected sums are zero modulo p and, by badness of T, zero modulo p². Subtracting shows equality of the lifted sums. Thus reduction is injective on the lifted subset-sum set of C, of cardinality at most p.

All lifts of C lie on a common free cyclic line in (Z/p²)^2. Otherwise choose two of them, u,v, not belonging to the same cyclic subgroup (each has order p²). Start the subset-sum sequence with u,v, giving four distinct lifts. Every later lift w has order p², and the current set A contains 0,u,v and has at most p elements. The directed w-cycles intersect A in paths, with no full cycle; adjoining A+w increases cardinality by the number of these paths. An increase of one would put the entire A in a single w-coset, which, as 0∈A, would force u,v∈⟨w⟩. This is impossible, so every later term adds at least two elements. The final set would have at least 2M>p elements. This proves collinearity.

After an invertible linear change modulo p², all lifts of C have second coordinate exactly zero. Their first-coordinate residue subset sums have size ≥M+1: each nonzero residue addition grows a proper subset of the cyclic prime group by at least one, up to size p. Let F be the set of residues x for which −x is not covered; d=|F|≤p−1−M. For any subset of R with second-coordinate residue zero and second-coordinate lift sum nonzero, its first-coordinate residue must belong to F, since otherwise a correction by C creates a good subsequence. All second-coordinate residues in R are nonzero. Apply the one-coordinate carry obstruction of Section 1. Here |R|=32−M≥2p+d, so for d>0 all R lie on at most d residue lines, and |R|≤dM≤(10−M)M; for d=0, |R|≤20. Both are impossible: for M=6,7,8,9,10 the upper products are 24,21,16,9,0, while |R| is 26,25,24,23,22. Thus M≤5.

### 2.2. Small lines: a three-digit polynomial

Use all 32 indices of T. In any residue coordinate chart let Q(t)=∏(a_i+b_i t), a nonzero polynomial of degree ≤3p−1. For a finite root r corresponding to a nonconstant factor, deletion of that factor in (1) shows that the coefficients at p−1 and 2p−1 of Q(t)/(t−r) vanish. Decompose uniquely

    Q(t)=Q_0(t)+t^p Q_1(t)+t^{2p} Q_2(t),  deg Q_j≤p−1.

By synthetic division, the coefficient at 2p−1 is Q_2(r), and at p−1 it is Q_1(r)+r^p Q_2(r). (These are the sums of all higher coefficients weighted by the appropriate powers of r.) Hence all three Q_j(r)=0, the third equation Q_0(r)=0 following from Q(r)=0. There are at most p−1 distinct finite roots, otherwise all three Q_j would vanish identically. If every projective direction occurred, every chart would have p finite roots, impossible. Select a chart whose infinity direction is missing, so all 32 factors are nonconstant.

Write s for the number of distinct roots, u for the number of those of multiplicity at least two, and R_0=∏_{r}(t−r). Then Q_j=R_0 A_j with deg A_j≤p−1−s. Set K=A_0+tA_1+t²A_2, of degree ≤p+1−s. At every repeated root r, Q/R_0 vanishes, and r^p=r gives K(r)=0. If u>p+1−s then K=0 identically. Consequently Q/R_0=Σ_{j=0}²(t^{jp}−t^j)A_j is divisible by t^p−t, so every element of F_p is a root of Q. This contradicts s≤p−1. Therefore s+u≤p+1=12.

Each direction has mass at most five; hence 32≤s+4u≤48−3s. But s≥ceil(32/5)=7, giving 32≤27. Contradiction. The auxiliary theorem follows.

## 3. Shortest good block must have extremal ordinary length

Assume a 52-term sequence S has no two disjoint good blocks. The line cap from input 1 holds. Take a shortest good block B (it exists by w_2(p)=4p−3). Its residue sequence is minimal zero-sum: if a proper nonempty zero-residue subset exists then both that subset and its nonempty complement in B are shorter zero-residue subsets, and their lift sums are zero by shortestness; their sum would contradict goodness of B. Hence |B|≤2p−1=21.

The occurrence complement T=S\B is bad, otherwise we would have two disjoint good blocks. By Section 2 and the line cap, |T|≤31. Therefore |B|=21 and |T|=31. In particular every zero-residue subset of S of size ≤20 has zero lift sum.

Property B now supplies A⊆B, ten occurrences of a common nonzero residue a. The line cap implies that A is the entire set of occurrences of S on the line F_p a.

We next show the ten lifts of A are equal. From T delete one occurrence of each residue with multiplicity ten (at most three deletions), obtaining a regular T' of length ≥28, with every multiplicity ≤9. Its residue subset sums cover F_p² by input 2. Choose a shortest subset U of T' summing to −a. Appending one a creates a minimal ordinary zero-sum sequence, so |U|≤20. If equality holds, Property B forces multiplicity ten, impossible: T' has multiplicities ≤9 and contains no a. Thus |U|≤19. Correcting each single occurrence of A by the same U gives a zero-residue subset of size ≤20, so its lift is zero. All ten lifts coincide. Since their common residue is nonzero, choose an invertible change modulo p² sending the common lift to (1,0).

## 4. Fiber obstruction eliminates the last case

Let R=S\A, of length 4p−2=42, all second-coordinate residues nonzero. A minimal zero-sum subsequence in the second-coordinate residue group has length ≤p. If its second-coordinate lift is nonzero, correct its first coordinate with k of the ten (1,0) occurrences, 0≤k≤p−1. This gives a good block, necessarily of size ≥2p−1. Hence the subsequence has exactly p terms, k=p−1, and its first-coordinate residue sum is 1.

A minimal zero-sum sequence of length p in C_p consists of p identical nonzero residues. For completeness, deleting one occurrence leaves a zero-sumfree sequence of length p−1. Every prefix in any ordering grows its subset-sum set by at least one, and the final size is at most p, so a pair in that sequence has at most three subset sums. Two distinct nonopposite residues have four; opposite pairs contradict zero-sumfreeness. All pairs in the deletion are therefore equal, and varying the deletion proves the assertion. This argument applies to p=11.

Truncate each second-coordinate residue fiber to at most p−1 occurrences. The resulting projected scalar sequence is bad: any zero-residue subset decomposes into minimal zero-sum blocks, each of size ≤p, and if its lifted sum is nonzero at least one block has nonzero lift. The preceding paragraph would require p occurrences of one fiber, excluded by truncation. Thus the rank-one bound gives

    Σ_{c∈F_p^*} min(m_c,p−1) ≤ 2p−2,

where m_c are the original fiber masses. There are at most two heavy fibers m_c≥p. If one, the other fibers have total mass ≤p−1, so that heavy fiber has mass ≥3p−1. If two, there are no other fibers, and the larger has mass ≥2p−1. At least one heavy fiber must occur since |R|=4p−2. Thus some fixed nonzero second-coordinate residue has at least 2p−1 occurrences.

Restrict to exactly 2p−1 occurrences in such a fiber. Write x_i for their first-coordinate residues and y_i for their second-coordinate lifts. Each x-value occurs at most p−1 times by the global residue line cap. Any p-subset has zero second-coordinate residue; if its second-coordinate lift is nonzero, correcting with A as above forces its x sum to equal 1.

For any two distinct indices i,j, among the remaining 2p−3 positions select two disjoint pairs, each with unequal x-values. This is possible since the maximum multiplicity is p−1, and even after removing a first pair the size 2p−5>p−1. Fix p−3 further positions and choose one from each pair. The resulting (p−1)-subsets attain at least three different x-sums (the sum of two two-element sets in the odd prime field has at least three elements). Choose one, V, with x-sum different from both 1−x_i and 1−x_j. Then both p-subsets V∪{i} and V∪{j} have x-sum different from 1, so both have second-coordinate lift zero. Subtracting gives y_i=y_j mod p².

All y_i are equal to one lift with nonzero residue; thus every p-subset has nonzero second-coordinate lift p y_i and must have x-sum 1. Comparing p-subsets differing in one occurrence forces all x_i equal, whereupon the x-sum of p of them is 0, not 1. Contradiction.

This completes gate B, conditional only on the already documented exact line-cap certificate and the cited standard inputs. No high-dimensional search, carry-normalization assumption, or unverified pruning is used in the new argument.

## 5. Status and next steps

The new results are the regular bad-length obstruction (Section 2) and the extremal shortest-block rigidity/large-fiber contradiction (Sections 3–4), completing the two-block gate. For the original Sun conjecture, the next obstruction at p=11 is gate A: a 61-term sequence must have a good block of length at most 11 (or find an alternative packing induction). Until then the inequality w_2(11t)≤11w_2(t)+30 is not claimed. In particular this is a substantial partial advance, not a complete solution of the original problem.

The prior line-cap proof and external Property B result retain their own proof dependencies. This manuscript has not been independently reviewed or fully formalized in Lean. In particular review the Boolean top-coefficient argument (including repeated roots), the collinearity proof, and the shortest-subset Property B exchange. The proof uses no new census; the new finite inequalities are explicit.
