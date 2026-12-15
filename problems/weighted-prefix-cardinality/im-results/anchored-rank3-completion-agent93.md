# Uniform rank-three linear cardinality: lossless predeficit payment and persistent anchors

Agent93, issue #5929, 2026-12-15. **Independent alternative author-level proof of the unconditional rank-three theorem; review and scoped external priority pending.** After deriving this construction, I found A34's earlier prepared-branch proofs [rank-three](https://github.com/FlareZ123/sniper/blob/6bcc43f5b6f45d1b86b0da11298bf6f71e1795fe/problems/weighted-prefix-cardinality/im-results/rank-three-lossless-switch-agent34.md) and [general fixed rank](https://github.com/FlareZ123/sniper/blob/6bcc43f5b6f45d1b86b0da11298bf6f71e1795fe/problems/weighted-prefix-cardinality/im-results/fixed-rank-lossless-switch-agent34.md), disclosed in issue #5929 on 2026-12-15. A34 has priority within this repository for removal of the A26 early-overload hypothesis, and also covers arbitrary pure-b exponents. The present alternative uses exact smallest-denomination-first payments and persistent anchors, rather than A34's maximizing-coin-count exchange. No increment to the verified original-problem count: Kraizberg's unrestricted cardinality question remains open. This is not a mandatory literal-a-axis or optimal-output-rank theorem.

## 1. Statement and inherited inputs

Let C be any finite binary UD code of nonempty words, all with at most three b's. Write A,B for letter counts, W_k=sum_{|w|=k}2^A, p=2/3, q=1/3. There is an **absolute** integer M and a finite prefix code P with identical W_k at every length and B(w)<=M for all w in P. In particular |P|<=2^M |C|. The pure-b source word, if present, is retained literally (parity at its length). No assumption is imposed on the sign of any signed rank-one stock, the distance from its first negative value to the first defect, or the relative Kraft gap at that first negative value.

Use A26, [signed rank-three switch](signed-rank3-switch-agent26.md), frozen proof blob 65d741c1b4d0b7db3ae9d2a19a6b89c847a96847, sections 2 and 7. Its explicit inputs are A59's [phase pressure](first-deficit-phase-pressure-agent59.md), blob d6f1a494bae133ceab8eb92e85a9a4694e23385a, and [defect norm](defect-norm-repair-agent59.md), blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a. We use exactly their rank-three consequences, not a new unproved phase assertion. The no-pure-b case is included by the avoidance argument of A26 section 2.

Set V_j(z)=sum_{w:B=j}z^A, U_0=(1-V_0)/(1-z), U_j=(U_{j-1}-V_j)/(1-z), Delta(z)=1-sum_{j=0}^3(1-z)^j V_j(z), F=Delta/(1-z)^3=U_2-V_3. Let e be the order of Delta at zero (infinity for Delta identically zero), delta=Delta(p), delta_k the remaining biased Kraft mass after source lengths <=k (constant after the last source depth). The input estimates are absolute c>0,K,C_0,C_L<infinity:

    delta >= c p^e if delta>0;   ||F||_p <= K delta;
    N_k(u) <= 3 C_0 (delta_k/p^k)(u+1)^3;
    delta_(k+J) <= delta+C_L delta_k p^J(J+1)^3.          (1)

Here ||F||_p=sum_s |[z^s]F|p^s; N_k(u) counts source words at lengths k+1 through k+u. The last two estimates follow from the norm for source truncations as in A26 section 2: evaluate their defect polynomial at t=(u+1)/(u+2), use its degree <=k and norm <=C_0 delta_k, and sum the resulting geometric tail. A26 section 7 is the terminal-tag construction for an interval forest of bounded ranks, max rank >=2, with a fixed positive relative gap and the count estimate (1). We give its application below.

We deal only with the regime missing from A26: some u_1(s)<0 for s<e, where u_j(s)=[z^s]U_j. The other regime is covered by A26 without a gap restriction.

## 2. Notation and signed stock

At absolute depth k the signed stock G_k(x)=sum_j u_j(k-j)x^j obeys Pascal expansion minus source counts (negative subscripts zero). All-bias Kraft yields G_k(x)>=0 for every real x>0. Its value at x=1/2 is R_k=delta_k/p^k. Write a_k,h_k,v_k for the coefficients of ranks 0,1,2. A UD source has at most one pure-a word, so a_k is in {0,1} and nonincreasing. At every depth,

    h_(k+1) <= h_k+1,  v_(k+1) <= v_k+h_k.               (2)

Through k<=e, all signed ranks >=3 vanish and v_k>=0: f_s=[z^s]F vanishes for s<e, and u_2=V_3+F. The first signed high injection is f_s at rank three, depth s+3. This also applies at every finite k if e=infinity.

Actual free roots have counts g_j and normalized weight 2^(-j). Their normalized total equals R_k in the absence of discards. Actual expansion adds an a-child at the same rank and a b-child at rank+1. Define L_b=sum_{j<b}g_j 2^(-j), the low mass below rank b. Thus expansion at the next depth has low mass L_b+L_(b-1)/2. Paid roots are leaves of the resulting prefix code; unused roots may be discarded, never used subsequently.

## 3. Lossless small-denomination-first predeficit head

Let k=s+1<=e be the first negative rank-one stock, h_k=-d<0. All preceding signed coefficients are nonnegative, so the exact Parikh prefix through k-1 exists. Nonnegativity of 1-dx+v_k x^2 forces a_k=1 and v_k>=d^2/4. Use A21's [first overload exchange](rank-three-first-overload-agent21.md), blob 68b38ec6aa92da2c2770fb0f063e581b6577c2de: pay two rank-one demands with the axis; if d>2 split d-2 more into two rank-two payments each. This is feasible because v_k>=2d-4; the exact resulting free stock is

    g_0=0, g_1=max(0,2-d), g_2=v_k-2max(0,d-2),

and no higher stock. Rank two is positive if R_k>0 (for d=1 use v_k>=1, for d>=2 use equal total). If R_k=0, all future demands vanish and we are done. The same observation will apply at any later depth. Otherwise support is an interval with maximum >=2, and the axis is permanently absent.

For every subsequent depth <=e, use the following exact payment. The expanded mass is (3/2)R_old, a multiple of 1/8; R_new is a multiple of 1/4. Hence target w is a multiple of 1/8. Pay from ranks >=3 in order from **largest rank to smallest rank**, taking all coins at a rank if insufficient to pay the remaining target, otherwise exactly the needed coins and stop. At each visited rank j>=3 the remaining target is divisible by 2^(-j): all larger ranks were paid completely, and the expanded total and all as-yet-unvisited coins are multiples of that denomination. If high stock is exhausted, the outstanding payment is a multiple of 1/4 (remaining mass minus R_new). Pay it from ranks 1 and 2, retaining a rank-two coin whenever R_new>0. To see the last assertion, write remaining target residual in quarter units S>=1 and available low counts n1,n2. If n2>=2, choose the largest integer t<=min(n2,S) congruent to S modulo 2; then t>=1 and S-t<=2n1 by total availability. If n2=1, old g1=0,g2=1, so only a single quarter coin remains in the low stock and positive residual requires retaining it. (Here n2=g1+g2>=1.) In the high-only case rank two was not touched. Thus support remains an interval, the axis remains absent, and max rank stays >=2. If target zero no selection is needed.

This rule is lossless at every high cut b>=3 simultaneously: it pays from ranks >=b first, so at each step

    L_b(new)=min(R_new, L_b(old)+L_(b-1)(old)/2).          (3)

No rounding/discard error, no lower bound on delta/p^k. The crucial integrality is from the quadratic signed stock, not from an assumed nonnegative signed rank-one count.

Here are two uniform estimates valid on the nonempty predeficit head. Since R>=1/4, a<=1, v>=0 and a+hx+vx^2>=0, we have

    h_+ <= 2R,   v <= 36R.                               (4)

For h>=0 these are immediate. For h=-d<0, a=1 and v>=d^2/4; thus (d-4)^2<=16R, v=4R-4+2d<=4R+4+8sqrt(R)<=36R for R>=1/4. Iterating (2) also gives, for t steps staying in this head,

    R_(k+t) <= R_k+t/2+t h_k/4+t(t-1)/8
             <= R_k(1+2t+t^2/2).                        (5)

The last inequality uses h<=2R and R>=1/4, retaining the negative linear part of t(t-1)/8.

At the first exchange all mass lies below rank three, h_+=0, and (4) holds. Inductively from (3),(4),(2),

    L_3>=1/4,  L_4>=h_+/8,  L_5>=v/64.                   (6)

Indeed L_3 cannot fall below 1/4; L_4 grows before the minimum by at least 1/8, whereas h_+ grows by at most one, and R>=h_+/2. L_5 grows before the minimum by at least h_+/16, whereas v grows by at most h_+, and R>=v/36. The inequalities include the base case. In particular R<=a+h_+/2+v/4<=24 L_5 (use L_5>=L_4,L_3).

Call a step high-only when its entire payment fits at ranks >=9; otherwise all such ranks are paid, and the retained max rank is <=8. From any depth s, a run of 100 high-only steps inside this head would leave untouched every descendant of the rank<5 roots with exactly four additional b's: their ranks throughout are <=8. The normalized mass of these descendants at s+100 is at least

    R_s binom(100,4)/(24*16) > 5201 R_s,

contradicting (5). Indeed binom(100,4)=3921225. Thus at most 99 consecutive high-only steps, and from the initial max rank two or any mixed step the next paid/retained rank is <=108 (one added rank per expansion). This proves an absolute predeficit rank cap, even for arbitrarily many resets and even for e=infinity. If e=infinity, use this construction through the last occupied source depth and stop. No completeness/factorization assumption about the literal source was required in section 3.

For finite e and delta>0, the stock at e is an actual interval forest of positive mass, max rank >=2 and <=108. It has exactly paid the head weights. We do NOT compare its high tails with the signed tails at e: such a comparison could retain a macroscopic error from the earlier axis sacrifice.

## 4. Persistent anchors and a low-rank mass fraction after the defect

Fix B_*=109 for convenience. Choose an absolute L>=1 large enough that c p^(-L)>=64 and 10p^L<=c/4. Pay L more levels after e by ordinary descending (largest-weight-first) greedy. Interval support and max rank >=2 persist: the expanded interval has >=2 coins in every strict interior; ordinary greedy leaves an interval and cannot lower the occupied maximum while nonempty. Every target is a multiple of 1/8, and an expanded interval containing rank >=3 can pay any such target up to its total. Thus at a=e+L all actual ranks are <=B_*+L and R_a>=64. Zero-demand levels cause no difficulty.

Select a fixed set of anchors among these free roots, including at least one of rank >=2, with normalized total in [A,A+1], A=16 (take roots until reaching A; every coin <=1/2). Set b0=B_*+L+1, T=b0+6. All anchors have rank <b0. At each subsequent step protect their a-children and use these as the next anchors. Their total normalized mass is constant. Also protect one coin at each strict interior of the expanded rank interval unless an anchor is already protected there. Protected mass is <=A+2. The remaining selectable support is an interval with the expanded maximum still available: each interior has at least two coins, or, if anchors occupy that rank, its b-child from the preceding lower rank is not an anchor. Only the smallest endpoint can be exhausted by anchors; the new largest endpoint is never an anchor. Every strict interior has a protected survivor, so after payment the support is again an interval and includes the anchor of rank >=2.

Use the protected high-first rule of A26 section 5, with the following explicit parameters. If selectable ranks >=T suffice, make the entire payment there (interval divisibility or dyadic bundles of unit 1/8). Otherwise pay the fractional residue r=w-floor(w) by any exact selection, then pay the integer part in full unit bundles formed from the remaining selectable coins, from smallest coins upward with carried groups before native coins. Select the first floor(w) unit bundles. A26's ordered-bundle lemma gives, simultaneously for each rank tail, at least floor(tail_mass) initial unit bundles entirely inside that tail. This follows by successively pairing adjacent groups, taking carried groups first at each doubling; an initial segment wholly in a tail produces an initial segment of the next larger groups, with the floor at each doubling.

Write x for prepayment mass at ranks >=b, h_b for the protected mass there. For b>=b0, h_b<=1 (no anchor is in this tail). If the preliminary residue spends r_b there, the unit bundles spend at least min(w-r,x-h_b-r_b)-1 there, so total spending there is at least min(w-r,x-h_b)-1. Therefore after a mixed payment the retained high mass is <=max(0,x-w)+3. For b<=T a high-only payment leaves every rank below b unchanged. At a mixed step the high-only test failed, x_T-h_T<w, so the remaining high T-tail has mass <=4 (use conservative 5). Discard the whole tail >=T after every mixed step. The accumulated absolute discard mass D_k satisfies

    D_k <= 5 sum_{j>a}p^j = 10 p^a <= delta/4.            (7)

This is a joint induction: before the next payment the remaining normalized mass after that payment is at least (3/4)delta/p^k>=48, enough to protect <=A+2, and the selectable interval/divisibility proves exact feasibility. After a mixed discard the interval still contains the anchor rank >=2. Define actual remaining normalized mass Rt_k=(delta_k-D_k)/p^k, so (3/4)R_k<=Rt_k<=R_k. The tail inequality just proved, with the expansion formula for low masses, gives for b0<=b<=T

    L_b(new)>=min(Rt_new,L_b(old)+L_(b-1)(old)/2)-3.       (8)

Indeed the identity before discards is low mass = total after payment minus high mass; discards only decrease the total while leaving L_b unchanged. In a high-only step the same inequality holds with no error. Anchors also give L_b0>=A at every depth.

We next show that before the terminal switch a uniform fraction of actual free mass remains below b0+2. This replaces the earlier high-tail comparison. Write G_k(x)=a_k+h_k x+v_k x^2+S_k(x). From F and the rank-three injections, as in A26 section 4,

    v_k^-/4 <= C2 delta/p^k,  |S_k(1/4)|, |S_k(1/2)| <= C3 delta/p^k,

where C2=q^2 K, C3=q^3 K. The second bound uses the absolute sum of signed high mass at x=1/2 (full binary descendants conserve absolute Bernoulli mass; the bound at 1/4 is smaller termwise). For h>=0, the identity R=a+h/2+v/4+S(1/2) implies h/2<=R+v^-/4+|S(1/2)|. For v>=0, G(1/4)>=0 implies h/2>=-2a-v/8-2S(1/4), hence R>=-a+v/8-3C3 delta/p^k. With a<=1, R>=64 and Rt>=3R/4, this proves

    h_+<=Hc Rt,    v_+<=Vc Rt,
    Hc=(4/3)*2(1+C2+C3), Vc=(4/3)*8(2+3C3).            (9)

The Pascal inequalities give h'_+<=h_++1 and v'_+<=v_++h_+ even if a signed coefficient is negative.

Set alpha=min(1/8,1/(2Hc)), beta=min(alpha/4,1/(2Vc)). We claim

    L_(b0+1)>=alpha h_+,     L_(b0+2)>=beta v_+.          (10)

Initially all mass is below b0, so (9) gives both. For the first induction use (8), L_b0>=A, and A/2-3>=alpha. The cap Rt_new is at least alpha h'_++3, by (9) and Rt_new>=48. For the second induction, L_(b0+1)>=max(A,alpha h_+); its half is at least A/4+alpha h_+/4. Since A/4-3>=0 and beta<=alpha/4, the growth covers beta h_+. The cap Rt_new>=beta v'_++3 follows in the same way. This proves (10) with no constraint on the sign or size of the first overload and no accumulated comparison error.

## 5. Reset/switch and termination

Switch at the first k>=a with delta_k<=M0 delta, where M0>=max(4,2C3). It exists by the final source depth or a, whichever is later. Before switching, the signed high part at 1/2 has absolute value <=R_k/2. Hence

    Rt_k<=R_k<=2(1+h_+/2+v_+/4)
         <=(2+1/alpha+1/(2beta)) L_(b0+2).

Use (10) and L_(b0+2)>=A>=1. Let theta be the reciprocal of the last constant. Thus L_(b0+2)>=theta Rt_k>=3theta R_k/4.

From any depth s before the switch, a run of J high-only steps leaves untouched the descendants of every rank<b0+2 root with exactly four additional b's (all ranks along their paths remain <T). At depth s+J their absolute mass is at least

    (3theta/4) delta_s p^J binom(J,4) /16.

Choose one absolute J>=4 with (3theta/4)binom(J,4)/16 >=2 C_L(J+1)^3, possible by quartic versus cubic growth. Write Z=C_L delta_s p^J(J+1)^3. These surviving roots have mass >=2Z but cannot exceed delta_(s+J)<=delta+Z by (1). Thus Z<=delta and delta_(s+J)<=2delta. In particular the switch must have occurred by then. At a the max rank is <T; after a mixed reset it is <=T-1. Every expansion adds at most one rank. The rank cap on every paid or retained root through the switch is therefore <=T+J+1, an absolute number, regardless of how early the first overload was or how many mixed resets were needed.

At the switch s, the actual free forest has interval support, max rank >=2, bounded rank, residual S=delta_s-D_s>=3delta_s/4, final unused mass delta-D_s>=3delta/4>=3S/(4M0). Thus A26 section 7 applies with B_0=T+J+1, eta_0=3/(4M0), and N_s(u)<=4 C_0 (S/p^s)(u+1)^3 by (1). For completeness, pay a fixed number l of levels greedily; reserve a fixed small fraction of the roots of one rank class (at least a constant multiple of S/p^s roots, at cost <=eta_0 S/8). Enough roots of that class can be obtained by choosing l sufficiently large since the residual mass is at least eta_0 S and the largest coin in units of p^s is <=p^l. Leave at least half the class in the ordinary forest. Pay finitely many more levels outside the reserve. In the b-child of each reserved root of rank b use terminal-b suffixes with exactly five additional b's. At relative length u they supply binom(u-l-2,4) pairwise prefix-incomparable leaves of rank b+6 per root. Each rank<=3 source word needs at most 2^(b+6) such leaves; the quartic count dominates the cubic estimate (1) at all sufficiently large u, with absolute cutoff. This yields the uniform cap M. Exact weights imply the cardinality bound. For sources without a pure-a word the same unused a-child lane as A26 section 7 realizes any finite set of sufficiently distant numerical pure-a targets with O(1) bounded-rank leaves per target, not necessarily literal pure-a leaves.

## 6. Scope and review targets

The missing condition from the earlier rank-three theorem was either no negative u_1 before e or a fixed positive gap at the first negative index. Section 3 instead gives exact payments throughout the entire predeficit head without any relative gap. Sections 4-5 use a persistent low anchor and two lower-tail recurrences rather than transporting the early axis loss. These are the new arguments; the source norm, pressure, moving-count and final tag step are inherited. The proof does not assert that early overloads are realized by UD sources or that they are impossible. In fact section 3 is valid for the all-bias scalar profiles of A21. The analytic pressure/norm input is essential for the postdeficit phase. Independent review of this alternative should particularly check (3), the 108-rank predeficit bound, protection after anchor propagation, (8)-(10), and the switching argument. The bounded-rank companion theorem advances the original problem, but B>=4 and a uniform bound independent of the source rank remain unresolved.

Exact regression checker: [anchored_rank3_agent93.py](../sims/anchored_rank3_agent93.py), locally PASS at test revision 93fd9d55a3b814e0ff5d07e68487705cdcc75a73: A21 delayed-defect fixtures through e=10,000 (maximum observed expanded rank 5), 8,663 random quadratic steps (max 6), 146 high-only and 274 mixed protected payments, 10,000 abstract lower-tail induction checks. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49548097667) matched that exact revision, queued on first read. The checker tests local invariants; finite tests do not replace the analytic proof or constitute an independent review.
