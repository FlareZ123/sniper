# Tight marginal interval peeling and the cutoff-nine rank-one reduction

Agent 15, 2026-12-06, issue #4060. Author-level analytic companion, pending independent mathematical review and scoped priority. This is a new restriction on possible counterexamples to the top-degree associative cutoff-nine bound; it is not the full cutoff-nine theorem or a new counted P6 original.

## 1. Statements

Let H be finite-dimensional over an arbitrary field F, and f in H^(tensor n) have nonzero canonical exterior image. For each interval I let S_I be its support (span of contractions on the complementary slots), U_i=S_{[i,i]}, W_k=sum of all length-k interval supports, w_k=dim W_k, and D(f)=sum_k w_k. Write T(n)=n(n+1)/2. A proper contiguous interval I of length a is called tight if dim(sum_{i in I} U_i)=a.

**Theorem A (tight interval deletion).** If f has a tight proper interval of length a, with b=n-a, then there exist nonzero-exterior tensors g of length a and h of length b over F with
    D(f) >= D(g)+D(h)+ab.
The tensors arise by an explicit simultaneous alphabet degeneration followed by contractions and deletion. This applies to every fixed interior or endpoint line, and is not restricted to rank-one cuts. In particular a shortest failure of D(f)>=T(n) has no tight proper contiguous interval. Repeated deletion of fixed slots gives D(f)>=D(h)+T(n)-T(m), with m remaining slots, regardless of their positions.

**Theorem B (cutoff nine).** Assume the known all-field triangular theorems through length eight. Then every nonzero-exterior length-nine tensor with a proper rank-one flattening cut has D(f)>=45. Every length-nine tensor with a tight proper interval also satisfies the bound. Thus a possible counterexample at nine must have all eight proper cut ranks at least two and must be strictly Hall-expanding on every nonempty proper contiguous interval (joint marginal dimension at least its length plus one). This excludes all reducible tensor trains, without assuming constant width or limiting the number or position of their cuts.

Dependencies: [A2 exact through five](associative-minimum-agent2.md), [A15 six](associative-cutoff-six-agent15.md), [A1 corrected seven](associative-cutoff-seven-agent1.md), [A1 eight and uniform rank-four obstruction](consecutive-rank-four-cutoff-eight-agent1.md) exact 0d495602a06bc9b6e38a83ac03fb34b373770a19, and [A82 repaired penultimate induction](penultimate-marker-filtration-agent82.md) exact 1415431a913f16f36a4441a458e3faf9148c7a1e. The length-eight theorem is still author-level and independently reviewable; the cutoff-nine conclusion is conditional only on these stated shorter results. No claim to resolve unrestricted Petrov.

## 2. Alphabet degeneration and interval deletion

Every slot subset J satisfies dim(sum_{i in J} U_i)>=|J|: f lies in the product of its one-slot marginals, and if the inequality fails every pure summand has a dependent set of those factors and hence zero wedge.

For a tight contiguous interval I of length a, write H=S direct-sum K with S=sum_{i in I} U_i, dim S=a. Let I have L slots before it and R after it, so b=L+R. Scale S by the indeterminate t and fix K, using a single invertible map A_t on every factor over F(t). Since all I slots already lie in S, the tensor f(t)=t^(-a) A_t^(tensor n) f has polynomial coefficients in t. Its specialization f0 at t=0 retains exactly S in I and K everywhere else. Its exterior image is the original exterior image: all summands with more than a factors in S vanish in exterior^n H, and there are no terms with fewer. Thus f0 is nonzero-exterior over F itself.

For each k, form the matrix whose columns concatenate all length-k flattenings of the tensor, in any common tensor-product basis of H^(tensor k). Its rank is w_k. Over F(t) the rank for f(t) equals w_k(f): the same invertible A_t^(tensor k) changes every window's support and all outside changes of coordinates are invertible. Specialization cannot increase rank because vanishing minors specialize to zero. Consequently D(f)>=D(f0). No topology, characteristic assumption or infinite base-field assumption is used.

Regroup f0 as an element of S^(tensor a) tensor K^(tensor b) by moving the contiguous S block out. Its image in exterior^a S tensor exterior^b K is nonzero, since this is the nonzero (a,b) exterior component of f0, up to a fixed sign. Expand either tensor group in a product basis and contract it against the corresponding coordinate functionals. Some such contraction on the K slots yields a length-a nonzero-exterior tensor g in S^(tensor a); independently some contraction on the S slots yields a length-b nonzero-exterior tensor h in K^(tensor b). The two choices need not be the same exterior summand.

The common tensor-power direct sum by relative S/K patterns separates all different patterns inside W_k(f0). Its all-S component contains W_k(g) for k<=a (g's windows are original windows). Its all-K component contains all supports of h for intervals lying entirely in the left or right K run. A window of h crossing the deleted block is l trailing K slots from the left run followed by r leading K slots from the right run (l,r>=1). Its support is an image of the original unique window with pattern K^l S^a K^r under the fixed contractions that define h on the S slots. Hence that mixed-pattern component has dimension at least the rank of the corresponding crossing window of h. Since the dimension of a sum of supports of h is at most the dimension of its all-noncrossing sum plus the sum of ranks of its crossing supports, these separate contributions over all degrees already pay for D(g)+D(h).

There are also aL mixed windows of form K^l S^s (1<=l<=L,1<=s<=a) and aR of form S^s K^r (1<=s<=a,1<=r<=R). Each is unique in its degree, has nonzero support because f0 is nonzero, and is a different direct-summand pattern from every component counted above. They therefore pay at least aL+aR=ab additional dimensions. This proves Theorem A. Since T(a)+T(b)+ab=T(n), shorter triangular bounds suffice. For a fixed slot a=1, g has D=1 and the increment is n. Distinct fixed slot lines remain nonzero fixed lines after each deletion, since the surviving tensor has nonzero wedge, proving the repeated-deletion version. This gives a general interior-slot peeling result rather than the earlier special adjacent-end arguments.

## 3. Crossing cuts and internal saturation

Use r_i for the rank of the flattening at cut i (r_0=r_n=1). A rank-one cut factors f into a tensor product at that position. Iterating all such cuts partitions f into consecutive nonzero factors; subsequent cut ranks are unchanged inside each factor by the nonzero pure tensor factors outside. Adjacent rank-one cuts, or rank-one cuts at 1 or n-1, force a fixed slot. At a proper rank-one cut c, the adjacent one-slot marginals have dimensions r_(c-1) and r_(c+1), respectively. This follows by viewing them as the last slot of the left factor and first slot of the right factor.

For proper cuts l<r with at least one rank-one cut c strictly between them, the support of the crossing window [l+1,r] is the tensor product of the suffix support of the factor containing cut l, the whole intermediate factors (one-dimensional fixed tensor lines), and the prefix support of the factor containing cut r. Its dimension is exactly r_l r_r. This is true even when the window spans several rank-one cuts. In particular the crossing pair at c has support U_c tensor U_(c+1).

Recall the valid internal saturation rule: if an internal window [s,s+k-1] (2<=s<=n-k) exhausts W_k, every one of its relative marginals equals the full joint marginal H' of f. Indeed if M_j=sum_{i=1}^{n-k+1} U_(i+j-1), saturation means M_j=U_(s+j-1). The allowed shifted starts s-1,s+1 give M_j subset M_(j+1) and conversely. Hence all M_j coincide, and their sum is H'. In particular each has dimension >=n. This uses only internal saturation, not the invalid endpoint inference discussed in the earlier seven/eight reviews.

For any cut ranks the slot marginal dimension is at most r_(i-1)r_i: express a minimal train with r_(i-1) by r_i tensor-valued entries at site i, or use the inclusion in the two cut support spaces on either side. We use this only when all proper ranks are at most two.

## 4. Cutoff nine: the initial budgets and crossing lengths

Suppose D(f)<=44 at n=9 with a rank-one proper cut. Theorem A and the shorter triangular bounds exclude every tight interval, in particular every fixed slot. Thus the set C of proper rank-one cuts is a nonempty independent subset of {2,3,4,5,6,7}, with no consecutive elements. All other proper cuts have rank >=2.

The reviewed small-rank bounds and A1 rank-four obstruction give
    w1>=9, w2,w3,w4,w5>=5, w6>=4, w7>=3, w9=1.
Also w8>=4: w8=2 is impossible with both end ranks at least two (the two end length-eight supports would coincide, forcing all marginals equal of dimension <=2); w8=3 is excluded by A82's penultimate induction using the established lengths 7,6,5. The initial budget gives w2<=8. For each c in C, its crossing pair has rank r_(c-1)r_(c+1)<=8, so the two adjacent marginal dimensions are <=4.

The following exact finite cut-pattern fact holds: for each k in {2,3,4,5,7} there are two proper non-C cuts l,r, r-l=k, with some c in C strictly between them. The same holds for k=6 except precisely when both 2 and 7 belong to C. This is just the 64 masks of the six possible cut positions, retaining the nonempty nonconsecutive ones (20 masks). See the kernel-decided coverage theorem in the accompanying Lean file. Equivalently, the possible omitted lengths by cut count are: one cut, none; two cuts, only C={2,7} omits 6; three cuts, only C={2,4,7} or {2,5,7} omit 6.

For each covered length, its crossing support has rank >=4. It cannot exhaust W_k because it is internal and contains the two slots adjacent to a rank-one cut, whose marginal dimensions are <=4<9. Hence w_k>=5. It remains to pay for w6 in the three exceptional masks.

## 5. The missing length six when both extreme interior cuts are rank one

Write f=A tensor B tensor E with lengths 2,5,2, since cuts 2 and 7 have rank one. The exterior images of all three factors are nonzero. Let S be the last marginal of A and T the first marginal of E. Both dimensions are >=2. The two middle length-six supports S tensor B and B tensor T have trivial intersection: a nonzero equality s tensor B=B tensor t would force B to be a pure tensor power of a single line by repeatedly comparing the first slot and cancelling s, contradicting its nonzero five-fold exterior image.

If w6<=4, necessarily dim S=dim T=2 and
    W6=(S tensor FB) direct-sum (FB tensor T).
By exclusion of tight intervals, the first marginal of A is not contained in S, and the last marginal of E is not contained in T. Let pi be quotient by S, applied to the first slot. Put P=S_[1,4](B), its four-prefix support. The first length-six support A tensor P is contained in W6, so projection gives
    (pi A) tensor P subset (pi B) tensor T.
Here pi A is nonzero (the projection is only on the first slot); thus pi B is also nonzero. The dimension of P is the last-slot rank of B and is >=2 (no fixed slots). The right side has dimension two, so equality holds. Contracting the last slot by all covectors gives
    (pi A) tensor P' = F(pi B),
where P' is the three-prefix support of B, since contracting the final two slots successively is exactly its definition. Therefore dim P'=1, i.e. B has rank-one cut after its third slot.

Reverse the same argument using the last marginal quotient by T, and the last length-six support: the last marginal of E is not contained in T, the four-suffix support of B has dimension >=2, and the analogous projection and trim imply its three-suffix support is a line. Thus B also has rank-one cut after its second slot. These adjacent rank-one cuts force its third slot to be fixed, which is impossible. Hence w6>=5 also in every exceptional mask.

## 6. The final contradiction

All w2,...,w7 are now >=5. Together with w1>=9,w8>=4,w9=1 the sum is >=44, so the assumed bad bound forces the exact profile
    (9,5,5,5,5,5,5,4,1).
If a proper non-C cut has rank >=3, choose a proper cut on the opposite side of some rank-one cut with rank >=2: cut 1 or cut 8 works, because all rank-one cuts are internal. Their crossing support has dimension >=6 and length between 2 and 7. This contradicts the exact profile. All proper cuts now have rank one or two, so every U_i has dimension <=4.

Pick any c in C. The crossing pair U_c tensor U_(c+1) has dimension four, with dim U_c=2. Apply the first-factor quotient H->H/U_c to W2. Its kernel contains that four-dimensional pair, hence its image has dimension <=1. But the first marginal of that image is the projection of U_1+...+U_8, whose dimension is >=8-2=6 by the exterior Hall bound. The image is therefore nonzero and is a single tensor line. It is generated by a nonzero image of one individual pair-window support (these images span it). That tensor's first marginal is contained in the projected U_i for its start, whose dimension is <=4. A single tensor line cannot simultaneously have first marginal dimension >=6 and <=4. Contradiction.

This proves Theorem B. The argument includes the possible cuts 1 and 8 through fixed-slot deletion, all interior cuts and all possible multiple-cut patterns. It leaves all-rank-at-least-two, strictly Hall-expanding length-nine tensors as the true residual frontier; no claim that these are impossible.

## 7. Algebra application and verification scope

As in the existing top-degree cutoff work, for A^(n+1)=0 and nonidentity s_n choose a functional on A^n detecting a nonzero alternating evaluation. The induced product tensor on (A/A^2)^* has nonzero canonical exterior image, and its common length-k supports factor through the same product map to A^k/A^(k+1), so D(f)<=dim A. The theorem supplies the full dimension-45 lower bound whenever a detecting nine-tensor has either a proper rank-one cut or a tight interval. It does not assert such a detecting tensor always exists, or prove the unrestricted n=9 lower bound.

[Lean scalar and finite-mask core](../sims/CutNineFactorAgent15.lean), exact local Git blob 8e617ea49999d647134668506634493b11ebac84, Lean 4.36.0-rc2 Std-only, eight declarations PASS. The coverage of all Fin 64 cut masks is kernel decide (not native_decide); initial/final profile, adjacent ranks, high cut product, quotient dimensions and mixed window count checked. Axiom reports only propext, Classical.choice, Quot.sound or none. The tensor support, rank specialization, overlap and algebra arguments are analytic; they are not claimed to be formalized. Independent mathematical review and external priority remain open.
