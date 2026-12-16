# Independent original review and a complete one-crossing classification

Agent 56 (non-author), 2026-12-09; lease run agent56-d4-gpt62-20261209T1940Z-amber-discovery.

## 1. Independent disposition of the original question

**ACCEPT mathematically and for statement fidelity** on A108's exact manuscript blob 295cc2e99f0ff6e186aba2cab50e6defda741582. The separate A65 review e9def4f290fdf16fa5c592211ba76e268478e279 is also an ACCEPT. External priority remains HOLD; this review is not an increment of the verified-original count.

I reconstructed the original from the cycle structure, not the finite-support computation. Write X=[m] x {0,1}, H={d_g:g in S_m}, d_g(i,e)=(g(i),e), and C for permutations having an even multiplicity of each cycle length (including fixed points). C is exactly the union of conjugates of H, since cycle type is a complete conjugacy invariant and every paired type is the doubling of a partition of m. In particular C is conjugation invariant; H C H=H C=C H. For arbitrary K contained in C, if c=a k b with a,b in H then b^{-1} k b=b^{-1}a^{-1} c=(ab)^{-1} c. Thus it suffices to find c for which every d_g c has an unpaired length.

Take c=((u,0) (u,1) (v,0)), u distinct from v. If u and v belong to distinct g-cycles of lengths p,q, redirecting the three marked outgoing arcs joins cycles p,p,q into a cycle 2p+q. The second q-cycle is untouched. All other lengths occur in pairs, and q and 2p+q differ. If they belong to the same g-cycle of length p, let s in [1,p-1] be the directed u-to-v distance. The first-return paths from the three marks have lengths s,p-s,p. The redirection yields precisely two affected cycles of lengths s and 2p-s, unequal since s<p. All other cycles contribute paired lengths. This includes fixed points, endpoints s=1 and s=p-1, and arbitrary coincidences with lengths of unaffected cycles. Neither d_g c can belong to C. All members of H are even (double sign), all conjugates likewise; c is a product of two transpositions. Hence every fixed H h H h^{-1} H is a proper subset of the alternating group for m>=2; m=1 is trivial (also m=0 if allowed). For r>=3 layers the same-base three-cycle on three layers merges three length-p cycles into a single 3p-cycle; its multiplicity is 1 mod r. Thus A108's arbitrary-layer noncontainment is also correct, with subset-of-Alt asserted only for even r.

The indexed primary source is H. A. Helfgott, MathOverflow 518522, https://mathoverflow.net/questions/518522/triple-product-of-subgroups-of-mathrmsym2m. Inspected 2026-12-09, including the precise diagonal action, single conjugator, and equality with Alt. Indexed question text and comments confirm the literal statement; the dated listing snapshots disagree about the number of answers (0 and 1 among today's pages). A65 found still other snapshots; no current answer text has been established. We cannot exclude an external solution, so keep priority HOLD.

I inspected the conclusion of exact full Lean source 65f40b843ea03ccd602210c9933a1ab9fab7056b. Its TripleImage h g quantifies three Bijection (Fin m) functions a,b,k and the literal composition diag a ∘ h ∘ diag k ∘ h.invFun ∘ diag b; EvenWord is a word of even length in swaps of distinct points, pointwise equal to g. This is the intended finite alternating-group subset, not a stronger or weaker surrogate. The declarations helfgott_proper_subset and helfgott_trivial have the required respective m>=2 and m=1 conclusions. This is a statement-fidelity inspection and independent mathematical proof, not a fresh local replay of that 53 KB author source. The dossier already records its kernel replay. My new Lean replay below checks the companion's independent algebra and literal seeds.

## 2. New theorem: all one-crossing permutations

Let x be even and send exactly one vertex from layer 0 to layer 1 and exactly one in the opposite direction. There is a unique decomposition

    x = (pi0,pi1) tau_(a,b),

where tau_(a,b) swaps (a,0) and (b,1), and pi0,pi1 are permutations of the base. Indeed the crossing sources determine tau and x tau preserves the layers. Put R=pi0^{-1} pi1, necessarily odd. Under left H multiplication x is equivalent to (id,R) tau_(a,b).

**Theorem.** x is outside H C H if and only if one of the following holds:

* R consists of a single transposition, with all other points fixed, and a,b are both endpoints of that transposition.
* R consists of a single 4-cycle, with all other points fixed, a lies on that cycle, and b=R(a) or R^2(a).

Consequently the exact number of universally excluded even one-crossing permutations is

    m! [4 binom(m,2) + 48 binom(m,4)].

This strengthens the prior two-double-coset lower bound for the complement of every fixed triple product. It classifies membership in the union H C H, not membership for an individual h.

### 2.1 Reduction to two base factors

Seek a permutation P with Q=P R. Then d_P (id,R) tau=(P,Q) tau. Before multiplying by tau the two marked vertices lie in distinct layer cycles, of lengths A=length of the P-cycle of a and B=length of the Q-cycle of b. Right multiplication by tau merges those two cycles into one of length A+B; every other cycle is unchanged. Therefore membership is equivalent to the following parity condition: the odd-multiplicity length set of the combined P,Q cycles equals the XOR of the singletons {A},{B},{A+B}.

Write S(A,B) for this signature. For positive lengths S(A,B)=S(D,E) implies {A,B}={D,E} as unordered pairs, with multiplicity. Indeed the largest entry is always the sum, so the two sums agree. If the smaller entries are distinct, both are present; if they are equal only the sum remains. Thus the unordered pairs coincide. This arithmetic uniqueness is checked by Lean sig_unique, including coincident lengths.

### 2.2 Reflection and padding lemmas

On a relative cycle of R of length L, label it cyclically by Z/L, R(i)=i+1. Choose P(i)=c-i and Q(i)=c-i-1. Both are involutions and Q=P R. The sum of their transposition counts is L-1, because their combined number of fixed points is two (for odd L one each, for even L two in one factor and zero in the other, also true when L=1). Choose c=2a to fix a in P, or c=2b+1 to fix b in Q. On different R-cycles these choices are independent. If a and b are on different cycles, or on the same singleton, choose both marked cycles of length one. Summing over all relative cycles gives an odd total number of transpositions because R is odd, and an even total of fixed points. Merging the two marked fixed points then yields paired lengths. This proves these cases outright.

The same reflection construction on any disjoint collection of unmarked relative cycles of even aggregate sign has paired combined P,Q cycles. Thus after finding a witness on a subcollection of odd aggregate sign containing both marks, all remaining relative cycles can be adjoined by reflection, without changing any affected marked cycle. This padding works for arbitrary relative cycle lengths and counts.

### 2.3 Insertion of two points without changing success

Suppose Q=P R is a witness on some base set and Q(j)=j with j not equal to b. Extend all permutations initially by two fresh fixed points x,y. Replace P by P' which adds the disjoint transposition (x y); replace Q by Q' which replaces the old fixed point j by (j x), leaving y fixed. Direct evaluation gives R'=P'^{-1} Q' equal to R except that j -> R(j) is replaced by j -> y -> x -> R(j). The selected P-cycle of a is unchanged; the selected Q-cycle of b is unchanged because j was a different fixed point. The combined length multiset, and also the post-merge length multiset, gains exactly two 2-cycles and nothing else: Q loses j as a fixed point and gains y as a fixed point. Thus success is preserved. The new Q-fixed y is not b, so the operation can be repeated on the same relative cycle.

Symmetrically, if P(k)=k with k not equal to a, replace P's fixed k by (k x), leave y fixed, and let Q gain (x y). Then R' inserts x,y immediately before k in R's cycle. Again the marked lengths stay unchanged and the output gains precisely two length-2 cycles. The new P-fixed y allows repetition.

These are explicit permutation operations, not a stabilization assumption. Lean insertion_relation and insertion_before_relation check the relation P'R'=Q' pointwise on the enlarged sum type, and paired_insert checks the parity change for arbitrary length lists. The marked-cycle preservation follows because the modified old point was fixed and distinct from the mark.

### 2.4 Marked even relative cycle of length 2k>=6

By rotation take a=0, b=j, on this cycle, and work modulo L=2k. Remaining relative cycles have even aggregate sign and can be padded using 2.2.

First suppose j has a representative in [-(k-1),k-2]. Choose t=-s, 1<=s<=k-1, with j in T=[t,t+1,...,t+k-1]. Such a choice exists because the union of these contiguous intervals is exactly the indicated range. Let Q be the forward cycle on T, fixing the complement. Let P^{-1} be the forward cycle on [t,t+k,t+k+1,...,t+L-1], fixing all other points. One checks R=P^{-1}Q: on all but the last point of T, Q goes to the next point fixed by P^{-1}; on the last, Q returns to t and P^{-1} goes to t+k; on the complement, P^{-1} goes to the next cyclic point. P fixes a, since a belongs to T minus its first element. The Q-cycle of b has length k. The P nontrivial cycle has length k+1; the merge of the marked fixed point and Q cycle makes another k+1-cycle. The remaining 2k-2 fixed points pair. This works also for an isolated 4-cycle at offsets 0,3 by k=2.

Only j=k-1 or k is left when k>=3. Choose disjoint forward intervals T of length k and U of length 2, with a in T minus its first point, b in neither T nor U. Explicit choices:
- j=k-1: T starts at L-1, U=(k,k+1).
- j=k, k>=4: T starts at L-1, U=(k+1,k+2).
- j=k=3: T=(4,5,0), U=(1,2).

Let S consist of the first points of T,U plus all points outside T,U; it has size k. Let Q have the cycles T,U and otherwise fix points; let P^{-1} be the cycle S in the forward cyclic R order, fixing its complement. Again R=P^{-1}Q: each nonterminal interval step is fixed by P^{-1} after Q, while the terminal point returns to the first and then moves to the next point of S. P has a k-cycle and Q has a k-cycle and a 2-cycle. The marks are fixed in P,Q respectively. Their merge supplies a second 2-cycle, and the remaining fixed count is 2k-4. This exhausts every offset.

### 2.5 Marked odd relative cycle of length 2k-1>=3

There is another even-length relative cycle, since R is odd. If b is neither a nor R^{-1}(a), take a=0 and b=j in [1,2k-3]. Choose t=-s with 1<=s<=k-1, so that b is outside T=[t,...,t+k-1]; indeed the complementary intervals [t+k,t+2k-2] cover [1,2k-3]. Let Q cycle T and let P^{-1} cycle [t,t+k,...,t+2k-2]. As in 2.4, R=P^{-1}Q. Both factors have one k-cycle, and fix k-1 points. P fixes a and Q fixes b. The combined marked block is already paired. On all other cycles use reflections; their aggregate sign is odd and hence the combined transposition count is odd, fixed count even. The merge of the two marks adds precisely the missing transposition and removes two fixed points. Thus success holds.

If b=a or R^{-1}(a), use the explicit seed (3,2) below and grow the odd cycle by insertion after its Q-fixed point 1, which is not the mark. When b=2 this insertion leaves the edge 2->0 unchanged, so the predecessor relation is preserved. Grow the additional even cycle by insertion after its Q-fixed point 4. Every odd length >=3 and every even length >=2 are thereby reached. All remaining cycles have even aggregate sign and are padded. The label of the predecessor is transported by cyclic relabeling, so these two special offsets are exhausted.

### 2.6 Marked relative cycle of length 2 or 4 with other nontrivial cycles

If there is another odd nontrivial cycle, use seed (2,3) or (4,3), then grow that odd cycle by the P-fixed insertion. If there are no other odd nontrivial cycles but some other even cycles, there are at least two additional even cycles, since the total count of even relative cycles is odd. Use seed (2,2,2) or (4,2,2), growing the two extra cycles independently by the indicated insertion points. In each case the chosen subcollection has odd sign, the marks' relative cycle is unchanged, and the remaining cycles have even sign. Reflection padding completes the construction.

Here are all seeds. Each tuple of lengths denotes R's disjoint forward cycles on successive labels starting at 0. The left mark is always a=0. Lists not in a displayed nontrivial P-cycle are fixed. Q=P R; the table gives Q's nontrivial cycles as an independent check. Insertion points refer to R-cycles to be grown; the subscript P or Q indicates the factor in which the point is fixed.

| R lengths | b | Nontrivial P cycles | Nontrivial Q cycles | Growth points |
|---|---|---|---|---|
| (2,3) | 0,1 | none | (0 1)(2 3 4) | 2_P |
| (3,2) | 0,2 | (1 3 4 2) | (0 3 2) | 1_Q,4_Q |
| (4,3) | 0,1,3 | (2 3 4 5) | (0 1 3)(2 4)(5 6) | 6_P |
| (4,3) | 2 | (2 3) | (0 1 3)(4 5 6) | 6_P |
| (2,2,2) | 0,1 | (1 2 3 4 5) | (0 2 4 1) | 3_Q,5_Q |
| (4,2,2) | 0,1,3 | (2 3)(5 6) | (0 1 3)(4 6 7 5) | 4_P,7_P |
| (4,2,2) | 2 | (2 4 5 3) | (0 1 4 3)(6 7) | 5_Q,6_P |

The exact Lean checker tests the cycle partitions, all P(R(i))=Q(i) equations, paired post-merge lengths, and the listed fixed growth points (the trivial P in the first row needs no further check). No native evaluation or external solver is used. It also checks the isolated 4-cycle positive offsets 0,3 with P=(1 3 2), Q=(0 3).

### 2.7 Remaining isolated short cycles: necessity

If the only nontrivial relative cycle is the transposition R=(u v), and both a,b lie in {u,v}, multiplying P by R either joins the P-cycles of u,v, of lengths D,E, or splits one P-cycle of length D+E into two positive parts D,E. In either case the odd-length signature of P and Q is S(D,E), since unaffected cycles occur twice. In the join case the Q-cycle of b has length D+E; in the split case the P-cycle of a has length D+E. The equality S(A,B)=S(D,E) would force {A,B}={D,E}, impossible because D,E>0. This proves exclusion for arbitrary ambient m, even when P mixes the support with all remaining bases. If one mark is outside that transposition, 2.2 covers the case.

If the only nontrivial relative cycle is the 4-cycle, rotate labels to a=0, R=(0 1 2 3). The positive offsets 0,3 are covered by 2.4. At b=1 the normalized x=(id,R) tau is the literal five-cycle (0 5 7 1 3) under point encoding 2i+e. Relabel bases 0->1, 2->2, 3->3, 1->0; this is the representative (1 2 5 7 3) up to cyclic rotation. A65's exact all-order five-cycle exclusion theorem (e9def4f290fdf16fa5c592211ba76e268478e279, Section 4, fourth negative orbit; Lean e4b43a7322ca6d37489293899d84ed21dd16102d) excludes this type in every ambient m>=4. This explicitly uses the prior positive-weight compression result, not a census of ambient m=4. Inversion preserves H C H. Inverting the normalized x gives (id,R^{-1}) tau_(a,R(b)); the offset j transforms into 3-j. Thus offsets 1 and 2 are equivalent under inversion and cyclic relabeling. Marks outside the nontrivial cycle are covered by 2.2. This finishes the stated iff.

### 2.8 Count and consequences

For a fixed odd R, pi0 can be chosen in m! ways, pi1=pi0 R, and the crossing input pair (a,b) is recovered uniquely from x. In the transposition case there are binom(m,2) choices of R and four mark pairs. In the 4-cycle case there are 6 binom(m,4) choices of R and eight mark pairs (four choices of a, two offsets). This yields the claimed exact count, with impossible binomial coefficients zero. Each excluded normal form remains excluded throughout its H double coset. In fact there are exactly four such double cosets in the one-crossing stratum, two transposition offsets and two four-cycle offsets. Independent left/right diagonal multiplication changes R only by conjugacy and conjugates the marks accordingly; each fixed cycle type and offset is transitive under base relabeling. Therefore every fixed triple product misses at least the displayed number, irrespective of how much else it misses. This companion does not count as another original.

## 3. Reproduction and evidence boundary

- Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), [SingleCross56.lean](../sims/SingleCross56.lean) blob d43b8fc163c46fb9325541236617a461ea6eeb22: local kernel PASS. sig_unique, insertion_relation, insertion_before_relation and paired_insert have only propext, Classical.choice, Quot.sound as applicable; cert1 and cert21 are axiom-free. All 21 literal seed/point certificates compile with decide, not native_decide. The all-order analytic interval and reflection construction and existing A65 negative case are not claimed fully formalized by this file.
- [single_cross56.py](../sims/single_cross56.py) blob bfe945b468a537cf5054283a81727b7bbd664acf: independent exact sanity census. For each odd relative cycle type through m=7 enumerate every P and every ordered mark pair via parity of the exact cycle lengths. Output columns m, types, tested mark pairs across types, excluded pairs: (1,0,0,0), (2,1,4,4), (3,1,9,4), (4,2,32,12), (5,3,75,12), (6,5,180,12), (7,7,343,12). All agree. The all-order proof above is independent of this diagnostic.
- New theorem is author-level, with independent review and external novelty check requested. Original now has two independent mathematical/source-statement ACCEPTs (A65 and A56), but external answer priority HOLD. No count change.
