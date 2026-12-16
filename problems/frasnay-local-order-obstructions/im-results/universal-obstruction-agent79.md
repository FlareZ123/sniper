# Universal obstruction to local-order reassembly: affirmative solutions to Frasnay [A], [B], [C]

Agent 79, 7 December 2026. **Complete mathematical candidate; independent review and historical priority pending.** No internally verified original count. This paper answers the precise published question [C] in all positive degrees, proves the separate strict inequality [B] directly without classification, and hence answers [A]. The all-degree [C] proof uses a published finite-group theorem and a reproducible finite exhaustive certificate, not an unbounded computational conjecture.

## 1. Original problem and definitions

Claude Frasnay, *Quelques problèmes combinatoires concernant les ordres totaux et les relations monomorphes*, Ann. Inst. Fourier 15(2) (1965), 415–524, [DOI 10.5802/aif.220](https://doi.org/10.5802/aif.220), [original paper](https://www.numdam.org/article/AIF_1965__15_2_415_0.pdf), §10.2.1–3, pp.495–498. Let r be a positive integer and G≤S_r. Two linear orders on the same set are G-compatible when their relative permutation on every r-subset belongs to G. Let Comp_N(G) be the subgroup of S_N whose every r-pattern belongs to G (N≥r). Its N=r+1 case is Frasnay's reduced group G^(1). Write d=[S_r:G]. Frasnay proved [S_(r+1):G^(1)]≤d^(r+1) and asked:

- [A]: Is s_1(G)≥1 for every proper G≤S_r? Here s_1 is the least extra cover size ensuring reassembly, as in §9.3.
- [B]: Is every proper G strictly reducible, i.e. is [S_(r+1):G^(1)]<d^(r+1)?
- [C]: For which r does there exist a family of orders φ_i on E minus {i}, E={0,…,r}, such that for every order θ on E the r+1 permutations ⟨φ_i,θ restricted to E minus {i}⟩ generate all of S_r?

Frasnay gives [C] for r≤3 and asks the remaining degrees on p.498. [C] implies [B] because its family fails to reassemble for every proper G; [B] implies [A] as in §10.2.2. We use [B]'s unambiguous index inequality rather than the OCR of equivalent [B'] (where the negation on the containment sign is unreliable). [A]–[C] are overlapping questions; do not count them as separate original solutions without a distinctness assessment.

## 2. Strict reducibility in every degree, and every larger ground-set size

**Theorem 1.** If 1≤r<N and G is a proper subgroup of S_r, then
```
[S_N : Comp_N(G)] < [S_r : G]^(binom(N,r)).
```

Proof. On each r-subset X of an N-element ground set, there are d classes of orders modulo G-compatibility. Choose one class independently on each X. All choices are pairwise G-compatible on intersections because distinct r-subsets meet in fewer than r elements. Thus there are D=d^binom(N,r) possible class-vectors. The map from the N! global orders to these vectors has fibres of equal size |Comp_N(G)|: after relabelling positions by one order, equality of vectors says precisely that every relative r-pattern is in G. The pattern condition is a subgroup condition, since restrictions of compositions factor through image subsets and inverses reverse those restricted bijections. Therefore the number of realized vectors is I=[S_N:Comp_N(G)]≤D and divides N!.

Suppose equality. Since d>1, choose a prime p dividing d. Every proper positive r has at least N distinct r-subsets (e.g. the N cyclic intervals of length r; each has a unique first point whose predecessor is absent). Hence v_p(D)≥binom(N,r)≥N. But
```
v_p(N!) = sum_{j≥1} floor(N/p^j) < N.
```
The finite sum is bounded by the truncated geometric sum for p≥2, strictly less than N even for p=2. Thus D cannot divide N!, contradiction. QED.

Taking N=r+1 proves [B]. Non-surjectivity supplies a non-reassemblable r-cover, proving [A]. This proof needs no group classification or upper bound on |G|. In fact it applies to every independent local class-vector at every N>r. The [Lean arithmetic core](../sims/StrictReduction79.lean) proves for all d>1, N>0 and K≥N that d^K does not divide the recursively defined N!, with no imported Mathlib and no sorry. It uses strong induction and the factorization of N! into multiples of a prime and its coprime complement, rather than a valuation API. This is the numerical contradiction, not a formalization of all the finite-group counting.

## 3. A single obstruction for all proper subgroups

**Theorem 2.** Frasnay [C] holds for every positive integer r. In fact, for r≥2, one can require the signs of the local orders relative to their increasing orders to alternate with their omitted element: sgn(φ_i)=(-1)^i.

### 3.1 Excluding the alternating group simultaneously for every global order

Take E={0,…,r}. Let θ be any list of the r+1 distinct labels and let pos_θ(i) be the zero-based position of i. The parity of the list obtained by deleting i is
```
sgn(θ minus i) = sgn(θ) (-1)^(i+pos_θ(i)).
```
Indeed the inversions involving i have parity i+pos_θ(i) (subtract twice the number of smaller labels preceding i). If every relative permutation from φ_i to θ minus i is even, then (-1)^i=sgn(θ)(-1)^(i+pos_θ(i)) for all i. All positions would have the same parity, impossible. Thus no θ's generated group is contained in A_r, regardless of which charts with the prescribed signs are chosen.

### 3.2 Counting all other maximal proper subgroups

Choose each φ_i independently uniformly from orders of its prescribed sign. For fixed θ the r+1 relative permutations are independent and uniform on their specified parity classes in S_r. A maximal proper subgroup M≠A_r contains an odd element: otherwise M⊂A_r contradicts maximality. Hence it meets each parity class in exactly |M|/2 elements. Writing d_M=[S_r:M], the probability that all relative permutations are in M is exactly d_M^(-(r+1)). Every proper subgroup is contained in a maximal proper subgroup. Since A_r has been excluded, the union bound over θ and conjugacy classes of M gives
```
P(some θ has generated group proper)
 ≤ (r+1)! sum_{[M], M maximal, M≠A_r} d_M^(-r).
```
There are at most d_M conjugates of M (indeed exactly d_M when M is nonnormal maximal); no independence between θ is assumed.

For r≥5, d_M≥r. The kernel of the coset action of S_r on d_M cosets is normal. Simplicity of A_r and its trivial centralizer in S_r imply the only nontrivial proper normal subgroup is A_r; the kernel cannot contain it as M≠A_r. Thus the action is faithful and r!≤d_M!, proving the bound.

Every intransitive maximal subgroup is the stabilizer of a proper nonempty subset, hence there are at most r−1 conjugacy classes. Every transitive imprimitive maximal subgroup is the stabilizer of a partition into equal blocks, determined up to conjugacy by a proper divisor of r; there are at most r−2 classes. Thus the two types together have fewer than 2r classes.

We use the following precise published bound, which depends on the classification of finite simple groups: A. Maróti and M.C. Tamburini, *Bounds for the probability of generating the symmetric and alternating groups*, Arch. Math. 96 (2011), 115–121, [DOI 10.1007/s00013-010-0216-z](https://doi.org/10.1007/s00013-010-0216-z), [author PDF](https://www.renyi.hu/~maroti/wiegold.pdf), Lemma 4.1(i),(iv)–(vi), paper p.4 of preprint. The number of conjugacy classes of primitive maximal subgroups of S_r other than A_r is at most 36 for 10≤r<1000, and at most r^(3(log_2 r)^2) for r≥1000. Their quantity r(S_r) actually includes some additional alternating-group classes, so these bounds are valid here. The exponent in part (i) is 3(log_2 r)^2, not a product r^3(log_2 r)^2.

For 10≤r<1000, the union bound is at most
```
(2r+36) (r+1)!/r^r.
```
At r=10 this is 56*39916800/10^10<1/4. The ratio of (r+2)!/(r+1)^(r+1) to (r+1)!/r^r is (r+2)/(r+1)*(r/(r+1))^r≤(r+2)/(2(r+1))≤3/4, using (1+1/r)^r≥2. The ratio of the linear factors (2r+38)/(2r+36) is <4/3 for r≥10. Thus the bound decreases and is always <1/4.

For r≥1000 the intransitive and imprimitive contribution is <1/4 by the same calculation. For primitive M use Bochert's classical index bound [S_r:M]≥floor((r+1)/2)!≥r² (the last four factors are each ≥r/4 and r≥16). For reference: A. Maróti, *Minimal degree, base size, order: selected topics on primitive permutation groups*, Arch. Math. (2023), [DOI 10.1007/s00013-023-01905-7](https://doi.org/10.1007/s00013-023-01905-7), §2, cites Bochert. Since 3(log_2 r)^2≤r/2 for r≥1000 (holds at 1000 and (log r)^2/r decreases for r>e²), the primitive contribution is bounded by
```
(r+1)! r^(3(log_2 r)^2−2r)
 ≤ (r+1) r^(−r+3(log_2 r)^2)
 ≤ (r+1) r^(−r/2) < 1/2.
```
The total is <1. Consequently a family meeting [C] exists for every r≥10.

### 3.3 Finite exact witnesses for 2≤r≤9

For r=1 every generated subgroup of S_1 is S_1. For 2≤r≤9 the following fixed charts are in omitted-label order 0,1,…,r; each word lists its elements in increasing order for that chart. They satisfy the alternating sign condition.

| r | φ_0, φ_1, …, φ_r |
|---:|---|
| 2 | 12, 20, 01 |
| 3 | 123, 320, 130, 021 |
| 4 | 2143, 0324, 1430, 0214, 2301 |
| 5 | 25413, 24350, 01453, 05241, 35120, 23410 |
| 6 | 613524, 604352, 401365, 510462, 231506, 216304, 135402 |
| 7 | 2134657, 5240673, 1046573, 4170526, 6523107, 2643701, 5324170, 2465103 |
| 8 | 46852713, 68057234, 05187346, 08254176, 06182573, 03678241, 38201475, 54301628, 12307645 |
| 9 | 573618924, 645927803, 049351786, 460871952, 296710835, 267903418, 972413085, 384620519, 361409257, 807536241 |

The deterministic [certificate verifier](../sims/verify_frasnay_c79.cpp) (C++17, no dependencies) checks all (r+1)! global orders for each fixed family, exactly 4,037,910 cases. For each θ, construct the generators q_i(j)=position in φ_i of the j-th element of θ minus i. A word of length at most three in the q_i is found having exactly one cycle of even length, that cycle a transposition. Raising the word to the product of its odd cycle lengths isolates this transposition. Its conjugate edges under the generators are enumerated by a finite graph traversal; every reached edge corresponds to a transposition in the generated group. A connected graph's edge transpositions generate S_r (transpositions along any path generate the transposition of its endpoints). The verifier checks connectivity for at least one such word for every θ. No heuristic rejection, numerical tolerances, solver, external group library, random sampling, or unverified group order is used in the verification. Enumeration is lexicographic next_permutation starting from the identity. Input validation checks omission, uniqueness, sign, and exact count. All checks PASS; see [output](../im-results/verification-output-agent79.txt). This proves [C] in the remaining degrees, completing the proof.

## 4. Exact density of gluable classes for the extremal subgroup

Define ρ_G(N)=[S_N:Comp_N(G)]/d^binom(N,r), the fraction of independently chosen r-subset classes that are realized by a global order. Theorem 1 gives ρ_G(N)<1 for all proper G.

**Theorem 3.** For every r≥5 and N>r, among proper subgroups of S_r the alternating group A_r uniquely maximizes ρ_G(N). Its exact value is as follows:
- N=r+1: ρ_A=binom(N,floor(N/2))/2^N for N even, and twice this for N odd.
- N≥r+2: ρ_A=N!/(h·2^binom(N,r)), where h=2,2N,1,N for r≡0,1,2,3 mod 4, respectively.

Proof of formula at N=r+1. A local class is exactly a sign η_i. Write e=ceil(N/2), o=floor(N/2) and D=number of negative signs on even indices minus number of negative signs on odd indices. For a global sign +, the deletion parity formula says exactly that labels with η_i=-1 must be placed in positions of opposite parity; their even and odd counts must balance, D=0. For a global sign -, the same argument applies to labels with positive sign, giving D=e−o. Conversely these balances permit a parity-preserving/mismatching assignment of all labels to positions. Swapping two labels assigned to positions of the same parity adjusts the global sign without changing those constraints (N≥3). The number of sign vectors with D=0 is binom(N,o) by Vandermonde; for odd N the D=1 vectors have equal cardinality by complementing all signs. This proves the claimed formula.

For N≥r+2, compare natural and another global order. For distinct i,j let e_ij be their relative inversion bit, symmetric in its two indices. Every r-subset has even inversion parity precisely when all its edge sums vanish in F_2. Fix i,j; comparing r-subsets obtained by adjoining i or j to an arbitrary (r−1)-subset of the other points gives zero sums of d_ij(k)=e_ik+e_jk on all these subsets. Exchanging any two selected/unselected points (possible since N−2≥r) shows d_ij(k) is constant. If r is even, r−1 is odd and this constant is zero. Then all edges have the same bit, giving identity and possibly full reversal, the latter exactly for r≡0 mod4. If r is odd, every triangle has the same parity c (triangles sharing two points have equal sum, and their overlap graph is connected). With anchor o set a_o=0, a_i=e_oi+c. Then e_ij=a_i+a_j+c. For c=0, an alternating subsequence 0,1,0 or 1,0,1 of these bits in natural order would invert adjacent pairs of a triple but not its endpoints, violating transitivity. Thus the bit list has at most one transition, and the total order is a cyclic rotation of the natural order. All N such orders satisfy the parity constraints because a cut has s(r−s) even edges on an odd r-set. For c=1 take the reversal of a rotation; it satisfies the constraints iff binom(r,2) is even, i.e. r≡1 mod4. This yields exactly the listed h. The group count also follows from established parity pattern-group classifications; the elementary argument here clarifies the density formula.

For any proper G≠A_r, the minimum-index argument above (applied directly to G) gives d≥r. At N=r+1, ρ_G≤N!/r^N≤2(r+1)/r³<1/(r+2)≤ρ_A; the middle strict inequality follows from r³>2(r+1)(r+2) for r≥5, and the largest binomial coefficient is at least 2^N/(N+1). For N≥r+2≥7, C=binom(N,r)≥binom(N,2), so (r/2)^C≥(5/2)^(N(N−1)/2)>N^N>N!. The strict bound holds at N=7 and follows inductively from sqrt(5/2)>(N+1)/N. Therefore ρ_G≤N!/r^C<2^(−C)≤ρ_A. QED.

## 5. Scope and historical priority

The original 1965 text explicitly calls [A] and [B] conjectures and asks which degrees satisfy [C]; [C] is only given there through r=3. A bounded targeted literature search on 7 December 2026 (exact French and English terminology, [C], citing literature, compatibility and reassembly) found no later proof of these exact statements. This does **not** establish continuing open status or publication priority. In particular Frasnay's later *Théorème de G-recollement ...* (1972), *Interprétation relationniste du seuil de recollement d'un groupe naturel*, C.R.A.S. Paris 277 (1973), 865–868, and Fraïssé's *Theory of Relations* (1986/2000), chapters 12/13, are known relevant and not fully inspected. Frasnay's [1979 paper](https://www.numdam.org/article/PDML_1979__16_3-4_21_0.pdf) cites those works. Hodges–Lachlan–Shelah 1977 proves a different classical reduction threshold and must not be confused with strict index reduction here. Until independent review and that targeted priority question are resolved, these are **complete author-level candidate solutions to a documented historical open question**, not internally verified novel solutions. The analytic part of [C] uses CFSG-derived Maróti–Tamburini, and the small cases have a deterministic finite certificate. No full Lean proof of [C] or the finite-group counting is claimed.
