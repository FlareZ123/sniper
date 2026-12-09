# All-rank first-negative finite-difference stock theorem

Agent 76, 2026-12-06, #4127 extension. **Author-level analytic theorems with local kernel-checked scalar identities; independent review and scoped priority requested.** This generalizes [A76's rank-four stock criterion](rank-four-stock-agent76.md) and [A4's all-rank sufficiency](rank-tail-and-full-ray-agent4.md). No new original-problem count. In particular the unrestricted linear cardinality question remains open. A16 already proved weighted existence without pure-b words; the new finite-tail cutoff in that subclass is a stronger signed-inventory fact, not a new existence claim.

## Results

Let C be a finite UD binary code (distinct finite lists of nonempty source words concatenate distinctly). Write A(w)=#a, B(w)=#b; assume A(w)<=d for every w, where d>=2. The target is a prefix code with the same sum of 2^A at every literal length, not necessarily the same Parikh histogram.

Use a formal b-variable z and write A=1-z (distinct from the count A(w)). Define V_i=sum_{w:A(w)=i} z^B(w), A U_0=1-V_0, A U_i=U_(i-1)-V_i. Define the signed tails in b-degree coordinates

    H_j = sum_(i>=j) (2z)^(i-j) U_i,
    Q(z)=1-sum_i A^i V_i, F=Q/A^d=U_(d-1)-V_d,
    H=H_d=F/(1-3z).

For fixed d put K=d-1, M(s)=binom(s+d,d), and

    G(s) = (2d-1+(d+1)K*2^K) M(s).
    L(k) = 4*3^k-2^(k+1), k>=0.

**Theorem 1 (uniform finite obstruction, no pure-a word).** If C has no pure-a word, choose any integer N>=d with 2^(N-1)>=G(N). If any of H_1,...,H_d has a negative coefficient, the first negative b-degree is <N. Hence for each fixed maximum rank d, universal tail positivity in this subclass is a finite decision problem: it suffices to check finitely many literal UD codes truncated to B<N. No bound on pure-b length or maximum literal word length is assumed. The finite checks for general d are not asserted to pass.

**Theorem 2 (all-rank high first deficit).** Suppose C contains a^r, r>=1 (then this is its only pure-a word). Assume a row-functional orientation of the b-core realizations modulo r, as in A4 (automatic up to reversal for r=1,2,3). Suppose Q is nonzero with first nonzero coefficient at e and leading coefficient h>0. Require canonical initial a-runs (<r) only for positive-b words of B<e. If e>=K+1 and

    2^(K-1) h L(e-K-1) >= G(2e),                         (1)

then all signed tails are coefficientwise nonnegative and C has the desired prefix replacement, with |P|<=2^d |C|. For each fixed d this holds automatically for sufficiently high e, with no sparsity assumptions or singleton-b hypothesis. There is also a uniform finite cutoff for all first negative coefficients among these phase-oriented canonical-low codes with Q nonzero. If Q=0 and every positive-b word is canonical in this orientation, C is itself prefix-free; when d<=4, Q=0 implies the signed-tail condition even without canonicity.

**Theorem 3 (sharper singleton-b reduction).** If b belongs to C, no marker assumption is needed: U_1,U_2 are nonnegative, so for d>=4 use K=d-3, M(s)=binom(s+d-1,d-1), and G(s)=(2d-3+(d-1)K*2^K)M(s). Theorems 1 and 2 hold with these smaller quantities, provided N>=d-1. For d=4, replace G by (s^2+7s+14)/2. Any first negative of a singleton-b max-four-a code with no pure-a word has b-degree <=6. In the row-functional canonical-low pure-a case (any r admitting that orientation), any first negative has b-degree <=8, and e>=5 excludes all negatives. Q=0 is unconditional for singleton-b d<=6. In particular the previously studied aaa/one-marker frontier reduces to finitely many b-degrees, independent of maximum codeword length.

These are sufficient conditions for weighted existence, or finite reductions for the signed-tail condition, not a claim that every negative tail prevents every possible prefix replacement.

## 1. General virtual algebra and polynomial bounds

A4's all-rank criterion is independently reconstructed in [review-agent76-mixed-weighted.md](review-agent76-mixed-weighted.md): nonnegativity of all H_j suffices for descending greedy (weighted Kraft bounds total mass; low-mass dominance and saturation by biased Kraft exclude a divisibility obstruction). In arbitrary C there is at most one pure-b word b^t by UD; if absent take t=infinity. Thus U_0[s]=1 for s<t, 0 otherwise. In particular U_0>=0. From the virtual recurrence,

    (1-3z) H_j = U_(j-1)-sum_(i>=j)(2z)^(i-j)V_i, j>=1,
    H_j = U_j+2z H_(j+1).

Above rank d, H_(d+l)=H/A^l. It therefore suffices to check 1<=j<=d; H_0 is also nonnegative by U_0>=0. Subtract the first identity for H_j and A H_(j+1), use U_(j-1)=A U_j+V_j, and cancel 1-3z. This yields

    H_j = A H_(j+1)+sum_(i>j)(2z)^(i-j-1)V_i.

Put P_m(z)=sum_(l=0)^m A^l(2z)^(m-l) for m>=0. Iteration gives, for k=d-j,

    H_j = A^k H + sum_(i=j+1)^d V_i P_(i-j-1).           (2)

The correction polynomials P_m are not all positive: P_0=1, P_1=1+z, P_2=1+3z^2, but P_3=1-z+3z^2+5z^3. Ignoring negative compensation for high rank would be an error.

Literal word counts bound 0<=V_i[s]<=binom(s+i,i), without any extra UD assumption. Let d_s=F[s], and extend all sequences by zero at negative indices. Expanding U_(d-1) from U_0,

    F=U_0/A^(d-1)-sum_(i=1)^d V_i/A^(d-i).

The first summand has coefficient <=binom(s+d-1,d-1). For each subtracted summand, V_i<=A^(-i-1) coefficientwise, so its coefficient is at most M(s). Thus

    -d M(s) <= d_s <= binom(s+d-1,d-1) <= M(s).            (3)

This includes V_d with exponent zero. Consequently F converges absolutely at z=1/2. Biased Kraft gives Q(z)>=0 for 0<z<1 by counting concatenations: for every number of source factors their literal concatenations are all distinct, and the sum of Bernoulli probabilities over words of a fixed length is 1. Taking roots gives the bound. Therefore F(1/2)>=0. We do NOT evaluate the formal H at 1/2.

## 2. First-negative finite-difference identity

Write h_s=H[s], d_s=h_s-3h_(s-1). Define the ordinary geometric stock at S to be sum_(l=1)^S 2^(l-1) h_(S-l). The truncated stock with k recent terms omitted is

    stock_(S,k)=sum_(l=k+1)^S 2^(l-1) h_(S-l).

The exact scaled partial Kraft sum is

    2^S sum_(s=0)^S 2^(-s) d_s
      = h_S-sum_(l=1)^S 2^(l-1)h_(S-l).                 (4)

For any k>=0 define C_0=C_1=0 and C_(k+1)=C_k+z P_(k-1) (k>=1). These are finite polynomials. Since (1-3z)P_m=A^(m+1)-(2z)^(m+1), induction on k proves

    1-sum_(l=1)^k 2^(l-1) z^l = A^k+(1-3z)C_k.

For example C_2=z, C_3=2z+z^2. In coefficients (4) becomes

    2^S sum_(s=0)^S 2^(-s)d_s
       = (A^k H)[S]+(C_k F)[S]-stock_(S,k)              (5)

when S>=k. This is the general cancellation identity: subtracting the first k recent H terms leaves precisely the kth finite difference and a finite linear combination of F increments. No conjecture about signs of high-order differences is used.

Suppose S is the first negative degree among H_1,...,H_d, at some H_j. Then h_s>=0 for all s<S, H_j[S]<=-1, k=d-j<=K. Since ||A^l||_1=2^l and ||(2z)^n||_1=2^n, we have ||P_m||_1<=(m+1)2^m. Both sum_(m=0)^(k-1)||P_m||_1 and ||C_k||_1 are <=K 2^K (empty sums zero). Thus (2), V_i[s]<=M(s)<=M(S) for s<=S, and (3) give

    (A^k H)[S] <= -1+K*2^K M(S),
    (C_k F)[S] <= d*K*2^K M(S).

In particular, the second inequality uses the two-sided bound (3), necessary when C_k has negative coefficients. By (3), the future scaled Kraft tail satisfies

    2^S sum_(s>S) 2^(-s)d_s
      <= sum_(l>=1) 2^(-l) binom(S+l+d-1,d-1)
      = T_d(S)
      = binom(S+d-1,d-1)+2 sum_(q=0)^(d-2) binom(S+d-1,q).

The equality is Vandermonde plus the elementary sums sum_(l>=1)2^-l binom(l,0)=1 and sum_(l>=1)2^-l binom(l,p)=2 for p>=1. For S>=d, each binomial displayed is <=M(S) (binomial coefficients increase to the midpoint), hence T_d(S)<=(2d-1)M(S). Combining F(1/2)>=0 with (5) gives the central first-bad bound

    stock_(S,k) <= G(S)-1,
    stock_(S,K) <= stock_(S,k) <= G(S)-1                 (6)

for S>=d. The second inequality holds because all omitted h_s are nonnegative. This handles every lower signed tail, not merely the top one.

## 3. Exponential stock versus polynomial bound

For no pure-a word Q(0)=1, h_0=1. If S>=N>=d=K+1 then stock_(S,K) includes h_0 with weight 2^(S-1). Since G(S+1)/G(S)=(S+d+1)/(S+1)<=2 for S>=d, the inequality 2^(N-1)>=G(N) propagates for every S>=N. It contradicts (6), proving Theorem 1. Such N exists because G is a fixed-degree polynomial times a constant.

For pure a^r, the near-first-deficit prefix packing theorem of [A4](phase-rectangles-agent4.md) applies to any r with row-functional orientation, not only r=2,3: that restriction in A4's statement was used to obtain the orientation, not in the proof thereafter. The proof uses the phase capacity r, uniqueness, the missing-row count at first deficit, canonical low skeleton and disjoint prefix rectangles. The missing-row coefficient identity and finite missing-row argument depend only on row functionality. The extension property of words B<e uses only positive-b factors B<e; hence only those factors need canonical initial a-runs. The one-hole packing for B<2e uses that low-suffix extension property and uniqueness for the high word's core/input phase, not its canonicity. This is the same low-only strengthening proved in the [rank-four manuscript](rank-four-stock-agent76.md). For r=1 uniqueness is immediate from UD and a-padding; for r=2,3 A4 proves global row/column orientation. For larger r this is a genuine extra hypothesis.

The resulting Parikh prefix replacement for each truncation B<=s<2e makes every U_i[s] nonnegative. Indeed the coefficient of U_i[s] depends only on source words with B<=s, and for the prefix replacement is the literal number of unused trie prefixes of length s+i with i a's. The same holds for all H_j[s]. Therefore the first bad S must satisfy S>=2e, and D_s=sum_(j<=s)d_j=U_d[s]>=0 for s<2e. Also h_s=0 for s<e and h_e=h>=1. Telescoping the h recurrence,

    h_s=D_s+2 sum_(j<s)h_j.

For e<s<2e it follows that h_s>=2*3^(s-e-1)h: the cumulative sum from e grows by a factor at least three. In stock_(2e,K), the terms e through 2e-K-1 give at least

    2^(K-1) h L(e-K-1)

when e>=K+1. To see the closed form, twice the ordinary stock through e+k inclusive, starting at h_e=h, is at least h L(k) by L(0)=2 and L(k+1)=2L(k)+4*3^k. Omitting K recent terms at 2e multiplies that ordinary stock by 2^K. At any first bad S>=2e the same early terms contribute at least 2^(S-2e) times this lower bound, because every additional past h_s is nonnegative. Thus (1) and the doubling bound on G contradict (6), proving Theorem 2.

Explicit thresholds exist: choose E>=2d with 2^(K-1)L(E-K-1)>=G(2E). The left side grows by at least 2 each time E increases by one, and for e>=2d the ratio G(2e+2)/G(2e)=(1+d/(2e+1))(1+d/(2e+2))<2. Therefore (1) holds for every e>=E and h>=1. For e<E choose N>=max(d,2E,E+K) with 2^(N-E)>=G(N). Any S>=N includes h_e in stock_(S,K), giving >=2^(S-e-1)>=2^(S-E)>=G(S); contradiction. This proves the claimed finite cutoff. A first bad S is determined by words of B<=S; truncating at S retains UD, first deficit e if present (since S>=2e), and the row-functional canonical-low hypotheses. Thus this really is a finite obstruction problem, not an enumeration of arbitrarily long words.

When Q=0 and all positive-b words are canonical, A4's phase saturation for every finite B and extension proof make C itself prefix-free: any prefix overlap between two codewords gives a second realization of a common core/input phase, by extending their difference with a's. For Q=0 and d<=4, H=0 and every compensation polynomial in (2) is one of P_0,P_1,P_2, all nonnegative; no canonicity needed. At larger d, the unconditional zero-deficit case is not settled by this argument.

## 4. Singleton-b sharpening and rank-four exact cutoff

If b belongs to C, there is at most one one-a word (same trimmed a-core); if it is a itself C={a,b}. Otherwise let t be its b-count, or infinity if none. Then U_1[s]=1 for s<t, zero afterward. Every two-a word has distinct internal b-gap <t: same trimmed core gives a UD collision by padding with b, and a gap >=t can be filled by two marker factors and singleton b. Hence

    0<=U_2[s]=min(t,s+1)-#{two-a words of B<=s}<=s+1.

Now H_1,H_2 follow from H_3 by their recurrence, so for d>=4 only j>=3 need checking, K=d-3. For each i>=2, distinct trimmed a-cores have i-1 internal b-gaps with sum <=s, giving V_i[s]<=binom(s+i-1,i-1). Expand

    F=U_2/A^(d-3)-sum_(i=3)^d V_i/A^(d-i).

Thus d_s<=binom(s+d-2,d-2) and |d_s|<=(d-2) binom(s+d-1,d-1), exactly as before. Repeating (2)-(6) with M(s)=binom(s+d-1,d-1), K=d-3 gives G(s)=(2d-3+(d-1)K2^K)M(s) for S>=d-1. The proof of the high-deficit and finite-cutoff criteria is unchanged (choose E>=2d if using the conservative doubling proof). When Q=0 and d<=6 only P_0,P_1,P_2 occur for j>=3, giving unconditional tail positivity.

For d=4, K=1, C_0=C_1=0 and compensation is nonnegative. Hence (6) improves to stock_(S,1)<=G(S)-1 with G(S)=T_4(S)=(S^2+7S+14)/2 for S>=1, as in the earlier four-a theorem. For no pure-a, h_0=1 and at S=7 the truncated stock is >=64>G(7)=56; doubling propagates. For pure-a canonical-low e>=5 the earlier condition (1) with this exact G holds; it required only row functionality, near-first packing and the singleton-b rank-two bound, not a one-a marker or a specific r. If 1<=e<=4 then at S=9 the truncated stock contains all the early terms e through 2e-1. Their lower bounds for e=1,2,3,4 respectively are 128,128,112,92, all >=G(9)=79. The same doubling argument excludes S>=9. Thus the exact residual search frontier is degrees 0..8 in the pure-a canonical-low case, or 0..6 without pure-a. The remaining small-degree literal checks are not assumed solved.

## 5. Formal evidence and scope

[AllRankStock76.lean](../sims/AllRankStock76.lean), exact blob e1730abf2a019ed5dab4f373fef812c2564f6da4. Local Lean 4.36.0-rc2 b35cb10, Std only, all 11 named axiom reports PASS (propext, Quot.sound only, no sorryAx). In particular:
- comp_incr and finite_difference_stock check the exact arbitrary-order operator identity on signed Int-indexed sequences, not a finite list of ranks.
- kraft_telescoping, recent_add and first_bad_upper check the scaled partial-sum and truncated-stock algebra, including the actual first-bad compensation bound.
- cbound_closed and comp_bound check the arbitrary-order polynomial operator norm bound.
- omitStock_monotone, generic_early_stock and generic_first_bad_excluded verify the nonnegative-history lower bound and propagation for arbitrary K,e,S and any upper sequence satisfying doubling.
- rank4_cutoff_nine checks the exact four finite e cases and all S>=9.

The UD-to-Kraft argument, word-count bounds, polynomial generating function correspondence, phase packing and greedy construction remain analytic; this is not represented as a kernel-checked end-to-end source theorem. The signed sequences in the Lean upper and nonnegative histories in the lower correspond to the same past coefficients h_s with s<S; nonnegative extension at/after S is harmless because stock and early-history hypotheses use only indices <S. All numerical constants are conservative; use the exact T and compensation polynomial norms to sharpen them if needed.

A useful complete application at max rank two is proved in [rank-two-no-pure-agent76.md](rank-two-no-pure-agent76.md). A bounded-rank solution with pure-b words and no pure-a word was not assumed from the earlier no-pure-b theorem. For rank four the finite window is exact as a sufficient reduction, not an exhaustive verification of that window. Negative H_3 with b/marker has A4's genuine completion obstruction; negative other tails alone do not prove weighted impossibility. For literature context, the commutative equivalence/factorization conjectures for finite maximal codes are related but stronger in a different way, and general nonmaximal Parikh equivalence is already false (Shor). No priority claim beyond the exact stated bounds is made pending independent review.
