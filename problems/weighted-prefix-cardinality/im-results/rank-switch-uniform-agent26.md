# Uniform bounded output rank for literal rank-two UD codes: reset and switch

Agent 26, 2026-12-15. **Author-level analytic theorem**, independent review and external priority pending. No new original-problem count. This goes beyond the accepted A43/A40/A47 joint linear-cardinality theorem (#5689), which does not establish a bound on output rank. It addresses the constant-output-rank part of #4203 (singleton b) and #5765 (bb), but not exact rank-three feasibility or mandatory literal a-axis preservation.

## 1. Statements

For a nonempty binary word w let A(w), B(w) count its a's and b's, and let W_k(C)=sum_{w in C, |w|=k} 2^A(w). A code is uniquely decipherable (UD) if concatenation of finite lists of codewords is injective.

**Theorem.** There is an absolute integer M such that every finite UD binary code C with B(w)<=2 has a finite prefix-free P with W_k(P)=W_k(C) for every k and B(w)<=M for every w in P. The same conclusion holds when the only permitted exception to B<=2 is the pure word bbb. A pure-b word, if present, is retained literally. A pure-a word of arbitrary length is permitted in C, but need not be retained literally.

In particular |P|<=2^M |C|. If C has no pure-a word and D=C union {a^N} is UD, N>max |w|, apply the theorem directly to D. The short portion has O(|C|) leaves and the weight 2^N is represented by at most 2^M leaves, simultaneously, for **every** such N. Moreover, a single replacement for C without a pure-a word can be chosen to accept any finite set of distinct numerical target depths N>=max |w|+J_* (one target 2^N at each), with uniformly bounded ranks and O(1) additional leaves per depth, where J_* is absolute. This does not assert that a source with several pure-a markers is UD.

Together with [A59's long pure-b theorem](long-pure-b-bounded-b-agent59.md), this also treats arbitrary pure-b marker b^m if all other words have B<=2: all output words apart from that literal marker have an absolute rank cap. For unbounded m the marker itself cannot have an absolute cap, since its unit weight forces its literal realization.

The proof is constructive and does not use unrestricted weighted-prefix existence, the prior O(n) cardinality theorem, an entropy estimate, exact rank-three feasibility, or a lower bound on the defect divided by the number of near-complete low-rank roots.

## 2. Two quantitative UD inputs

Write p=2/3, q=1/3 and
    delta_s(z)=1-sum_{w in C, |w|<=s} z^A(w)(1-z)^B(w),
    delta_s=delta_s(p), delta=delta_K, K=max |w|.
Use K=0 for the empty code. Extend delta_s constantly for s>=K. UD gives all-bias Kraft: for any 0<z<1, the z-Bernoulli masses of the injectively concatenated t-factor lists sum to F(z)^t. The possible concatenation lengths are at most tK, each having total mass at most 1; take t-th roots. Thus every delta_s(z)>=0 and delta_s is decreasing in s. UD permits at most one pure word of each letter.

First suppose C contains b^m, m in {1,2,3}, and put d=max(2,m). Use the two explicitly pinned inputs:
- [A59 first-deficit pressure](first-deficit-phase-pressure-agent59.md), Theorem A, blob d6f1a494bae133ceab8eb92e85a9a4694e23385a: if delta_K(z) has first nonzero coefficient h z^e, then delta>=c(d,m) h p^e. Here c(d,m)=lambda^2 alpha^2 q^(2d-m)/(64mp), lambda=q^(2d+1), alpha=mp q^(m-1)/(1-q^m).
- [A59 defect-norm comparison](defect-norm-repair-agent59.md), Theorem 1, blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a: for F(z)=delta_K(z)/(1-z)^d, ||F||_p<=K(d,m)delta, where ||sum f_s z^s||_p=sum |f_s| p^s.

Both apply to literal finite UD codes with all B<=d, including pure-a words, with the specified pure-b marker. Their constants are independent of lengths and cardinality. The second applies also to every length-truncation containing that marker. If there is no pure-b marker, every concatenation avoids b^5: each constituent contains an a, so a contiguous b-run either lies in one constituent or crosses a single boundary. The disjoint length-five window argument on t-factor concatenations gives F(p)<=(1-q^5)^(1/5), hence delta>=q^5/5. In this case e=0. Choose one positive absolute c<=1 that works in all cases. The first nonzero coefficient of a nonzero delta_K(z) is a positive integer by the all-bias inequality near z=0. Hence for delta>0,
    0<=e<=K,  delta>=c p^e.                                  (2.1)

### Local tail estimate (every cutoff)

There is an absolute C_0 such that, for every s,
    ||delta_s(z)||_p <= C_0 delta_s.                         (2.2)
Indeed when the truncation includes b^m use the defect-norm comparison and multiply by (1-z)^d, whose norm is (1+p)^d. When the truncation has no pure-b marker, the preceding forbidden-run argument applies, and the triangle inequality and Kraft give
    ||delta_s(z)||_p <= 1+sum p^A(1+p)^B <= 1+((1+p)/q)^2.
The empty truncation has norm 1. Thus (2.2) holds uniformly, including delta_s=0. In particular delta=0 implies the diagonal polynomial is identically zero.

Because delta_s(z) is a polynomial of degree at most s, for t in [p,1) we have
    delta_s(t) <= (t/p)^s C_0 delta_s.
Fix s>=3, u>=1 and take t=(u+1)/(u+2). Every later word of length <=s+u has B<=2 (the possible bbb has already occurred), so its t-Bernoulli mass is at least t^(s+u)/(u+1)^2, and t^u>=1/3. Subtract the early Kraft mass at bias t. The count N_s(u) of source words with s<|w|<=s+u satisfies
    N_s(u) <= 3 C_0 p^(-s) delta_s (u+1)^2.                  (2.3)
This also holds for u beyond K-s. Each word of length s+v has p-mass <=p^(s+v), giving, for every J>=0,
    delta_{s+J} <= delta + C_L delta_s p^J (J+1)^2,          (2.4)
where C_L=3 C_0 sum_{j>=1} p^j(j+1)^2, since (J+j+1)<=(J+1)(j+1).
The important feature of (2.3)-(2.4) is uniformity at **arbitrary moving cutoffs**, not just the first-deficit head. This argument uses the norm of the diagonal polynomial directly; it also gives a degree-d polynomial tail estimate for general fixed d after the last exceptional marker. It strengthens/extends the rank-two local slack estimate of [A47](local-slack-tail-and-rank-two-review-agent47.md).

## 3. A stable comparison tree, including bbb

We need a prefix tree P' with the Parikh histogram of a literal subcode C' of C, with all B<=2 except possibly bbb, satisfying
    1-F_{P'}(p) <= C_B delta,                               (3.1)
and agreeing with the entire source histogram through absolute depth e, where the free roots have B<=2.

For m=1,2 this follows from [A59 deletion repair](defect-norm-repair-agent59.md), Theorem 2, and the initial head calculation in [A43](balanced-rounding-rank-two-agent43.md). We give the stock argument here, also covering m=3. In a-degree s let d_s,v_s count rank-one and rank-two source words respectively. Put u_s=1 if no pure-a word has A<=s, and 0 otherwise. The signed stocks are
    H_s=H_{s-1}+u_s-d_s,
    J_s=J_{s-1}+H_s-v_s,   H_{-1}=J_{-1}=0.
These are the signed free rank-one and rank-two stocks at a-degree s. If m<=2, f_s=[z^s]delta_K(z)/(1-z)^2=H_s-v_s. If m=3, f_s=[z^s]delta_K(z)/(1-z)^3=J_s-1_{s=0}; the literal bbb removes precisely one rank-three root at a-degree 0. Reflect rank one and rank two successively by deletion:
    c_s=max(0,d_s-u_s-r1_{s-1}),
    r1_s=r1_{s-1}+u_s-d_s+c_s,
    d'_s=max(0,v_s-r1_s-r2_{s-1}),
    r2_s=r2_{s-1}+r1_s-v_s+d'_s.
The previous accumulated rank-one deletions are nonnegative, so
    c_s+d'_s <= max(0,v_s-H_s).                             (3.2)
To see this directly, set x=H_s+sum_{t<s}c_t. If x<0 then c_s=-x and r1_s=0, so c_s+d'_s<=v_s-x<=v_s-H_s. Otherwise c_s=0 and r1_s=x>=H_s. Select arbitrary available literal roots in the retained rank counts; these recurrences are exactly the binary Pascal expansion in (A,B) coordinates. Higher ranks have no required payments, except bbb, which has its available literal root.

For m<=2, (3.2) is bounded by |f_s|, and before e, H_s=v_s>=0, J_s=0. For m=3, d_0=v_0=0, H_0=J_0=1. At s=1 there are at most two one-b words ab,ba; if a occurs there is at most one, since a ba=ab a is ambiguous. Hence H_1>=0. Also J_1=f_1>=0 since f_0=0 and the first nonzero coefficient is positive. Thus no deletion at s=0,1. For s>=2, v_s-H_s=f_{s-1}-f_s. The deletion cost in Bernoulli mass is at most q(1+p)||F||_p, and no deletion occurs before e. The rank-three stock after accounting for bbb is the cumulative sum of f_s, so it vanishes before e, as do the higher stocks. This is the exceptional bbb reflection used in [A52's pure-axis extension](pure-axes-linear-agent52.md), with the same nonnegative first two degrees. These facts give the stated exact initial head through absolute depth e: a deleted word has A>=e and B>=1; every rank>=3 node there would have A<e and zero free stock. In the m<=2 case free ranks at e are at most one. For no pure-b marker, take C' containing only the optional pure-a word; e=0 and (3.1) follows from the absolute gap.

If delta=0 then all f_s=0, no deletion is made, and this is already the desired exact Parikh-prefix replacement. Suppose henceforth delta>0. Choose C_B>=1 uniformly using the norm comparison and preceding bounds. For every depth k, the free reference-tree mass of rank>=3 is at most C_B delta: no such root has a future P' leaf below it (all P' leaves have rank<=2, except bbb at depth 3, which is already paid whenever a rank-three root is possible). Thus each such root is a disjoint cylinder inside the permanent uncovered part of P'.

## 4. Ordered unit bundles: high-first payment with bounded tail error

Represent a finite available set of roots all at depth k by its counts of rank b=B(w). A rank-b coin has mass p^k 2^-b. Expansion sends each coin to children of masses p and q times its mass, with ranks b and b+1. Use units u=p^k/4 at k>=2. A rank-zero coin has value 4 units, rank one has value 2, and all ranks>=2 are dyadic divisors of one unit. The ordinary target w=W_k/2^(k-2) is an integer; at k=3 if bbb is present, first pay its one literal coin, then w=(W_k-1)/2. At earlier depths before any pure-b marker, demands are even in integer W_k, so the unique all-b root (weight 1) cannot have been selected; bbb is available. The k=1 payment is exact Parikh. The same parity observation forces literal b or bb when either occurs.

**Bundle lemma.** For any finite stock of coins of ranks>=2, there is an ordered disjoint list of U=floor(total mass/u) full unit bundles such that for every b>=2 the first floor(T_b/u) bundles consist entirely of rank>=b coins, where T_b is the total mass of these coins. Construct the list upward from the smallest denomination: at each rank concatenate the ordered carried groups first, then the native coins, pair consecutive groups to double their value, and leave the last unpaired group unused. Unpaired groups are not discarded from the free tree. For a fixed b, the number of groups consisting solely of native rank>=b coins is a prefix count. At rank b it equals floor(T_b/(p^k 2^-b)); every further pairing floors half this prefix count. Iterating floors gives exactly floor(T_b/u). All bundles are disjoint. This proves the lemma, including inventories with gaps in their denomination support.

**Exceptional first head.** The exact head at e satisfies the rank-one/sole-axis invariant below except when m=3, e=2, H_1=0 and the axis survives: the free roots are then aa,bb. Adopt the explicit [A106 repair](pure-axes-independent-review-agent106.md) (blob ad33be301b61e25513c7c3bdee72e29665d693ad). Here J_1=0, v_1=1 and 1<=f_2=J_2=u_2-d_2-v_2<=1, forcing u_2=1,d_2=v_2=0. At depth 3 the four available roots are aaa,aab,bba,bbb. Pay bbb and bba exactly, and aaa iff the pure-a source word is a^3. The rank-one aab survives, and the invariant is established. This is an exact Parikh payment. It obeys (4.1) since the full available mass is p^3(1+1/2+1/4+1/8)<2p^3; it lies within the first L steps before any discards. If the axis was already absent there is no exceptional invariant condition. The diagnostic includes A106's literal UD witness {ab,ba,bbb,abb}.

**Payment lemma.** Fix T>=6. If the stock of ranks>=T can pay the ordinary target (its mass is at least w u), select the first w unit bundles; all selected ranks are >=T. Call this a high-only step (including w=0). Otherwise use the following mixed payment. Maintain the invariant: while the pure-a axis is free, either it is the sole free root and preceding payments are all exact Parikh, or at least one free rank-one root survives. If the pure axis is available and w>=4, select it; otherwise leave it available. Write r for the remaining ordinary target and n1 for the available rank-one count. Select z=min(r,U), reduced by at most one so r-z is even, from the beginning of the unit-bundle list; select (r-z)/2 rank-one coins.

Here are all sufficiency details. For any available rank-one root after expansion when the pure axis is absent, its parent was rank one and supplies a rank-two coin. If the axis was present with another rank-one root, expansion provides at least two rank-one and one rank-two coins. Removing bbb does not remove a rank-two coin. Thus whenever a positive rank-one pool is needed and the pre-expansion stock was not the sole axis, U>=1. If no rank-one coin exists, the sufficient total mass directly gives U>=r. After selecting the axis when w>=4, sufficient remaining mass gives r<=U+2n1. If w<4 and the axis is withheld, the two expanded rank-one coins and rank-two coin suffice even without the axis. The parity adjustment exists (if r>U and adjustment is needed then U>=1), and r<=U+2n1 ensures (r-z)/2<=n1. The sole-axis exceptional case has an exact prior Parikh profile; subtract it from all-bias Kraft. The cylinder of a^(k-1) has mass t^(k-1), so at the next depth there is no rank-two-or-higher demand (as t->0), and at most one rank-one and the optional rank-zero word. Select their literal children exactly. This preserves the invariant, except that it can also exhaust the free tree only in the complete case. When the pure axis survives a mixed payment from a nonsingular stock, w<4, hence at most one of the at least two expanded rank-one roots is used. A high-only payment uses no rank-one roots. The invariant therefore persists. Later discards only remove rank>=T roots, and reserves below will never remove the last rank-one root or the pure axis. The initial head is exact, so induction applies. There is no assumption of contiguous rank support.

**Tail error.** Denote the absolute prepayment mass of ranks>=b by T_b^-, and the postpayment mass by T_b^+. Denote the full source mass of this layer by W=W_k/3^k. For b>=2, the selected unit bundles pay at least u min(z,floor(T_b^-/u)) from the indicated tail (temporarily omit bbb). Rounding the tail mass down loses less than u, and adjusting z for parity loses at most u. An axis payment has mass at most p^k, so
    T_b^+ <= max(0,T_b^- - W) + 2 p^k.                     (4.1)
Indeed the error without bbb is at most p^k+2u; paying bbb first can add at most p^k/8. For b=1, the only non-tail coin is the axis, so the same bound holds; for b=0 it follows from exact payment. The sole-axis and k=1 cases satisfy (4.1) directly. On high-only failure, after the exceptional marker levels have passed,
    T_T^- < W, hence T_T^+ <= 2 p^k.                         (4.2)

## 5. Comparison and reset/switch

Begin with the exact source-matching head of P' through depth e. At later levels use the payment lemma, provided total mass suffices, permitting discards as specified below. Compare to the reference tree P' advanced to the same depth. For b>=1, expansion sends tail masses X_b,X_{b-1} to p X_b+q X_{b-1}; for b=0 it preserves total mass. A reference payment is no larger than W, so its retained tail is at least max(0,reference prepayment tail-W). If every actual tail is bounded above by its reference counterpart plus E, expansion preserves that common error (p+q=1) and (4.1) adds at most 2p^k. Discarding actual coins only decreases tails. Induct from the common head:
    T_b(actual,k) <= T_b(reference,k) + 2 sum_{j=e+1}^k p^j.
The error is at most 4p^e<=4delta/c. By (3.1), at every reached depth k the actual retained rank>=3 mass is bounded by
    C_H delta,  C_H=C_B+4/c.                              (5.1)
In particular the high-rank free mass is controlled by the absolute deficit, even if the free rank-one pool at the first defect is arbitrarily large.

Choose fixed L>=3 with 4p^L<=c/4, and T>=max(6,L+3). Process L relative levels after e without discards. At depth e+L the maximum rank is at most 2+L<=T-1. From then on, after every non-high-only step discard the whole retained rank>=T pool permanently. A discard is not a selected leaf: its cylinder is unused forever. By (4.2) the sum D_k of discarded masses up to any k satisfies
    D_k <= 2 sum_{j>e+L} p^j =4p^(e+L)<=delta/4.             (5.2)
Consequently the next payment always has enough total mass: the actual residual after prescribed payment would be delta_k-D_previous>=3delta/4>0. This simultaneously justifies the induction of Section 4, the comparison, and the discard bounds. At a reset the free rank is at most T-1. The actual scalar residual is exactly delta_k-D_k.

Stop this procedure (switch) at the first k>=e+L with delta_k<=M_0 delta, where M_0>=max(4,2(C_H+1)) is fixed. It must eventually switch since delta_K=delta and we allow auxiliary empty layers. Crucially, every rank before the switch is bounded by an absolute constant, regardless of the total number of processed layers.

Let s be the initial cutoff e+L or any reset depth before switching. If delta_s>M_0 delta then by (5.1)-(5.2) the rank<=2 mass at s is at least delta_s/2. If the next J steps are high-only, no coin of rank<T has been selected or discarded in them. Every descendant of these low roots whose suffix of length J contains exactly r=T-3 additional b's has final rank<=T-1, and all its ancestors in these J steps have rank<T. All these descendants therefore survive. Their mass is at least
    (delta_s/2) p^J binom(J,r) 2^-r.
Choose an absolute integer J>=r with
    (1/2) binom(J,r) 2^-r >= 2 C_L (J+1)^2;                (5.3)
such J exists because r>=3. For Z=C_L delta_s p^J (J+1)^2, the actual surviving mass at s+J is at least 2Z, but (2.4) gives delta_{s+J}<=delta+Z. Actual surviving mass is at most delta_{s+J}. Thus Z<=delta and delta_{s+J}<=2delta, forcing the switch no later than the J-th consecutive high-only step. A reset payment itself is at most one expansion after a run of fewer than J high-only steps. Therefore every selected or retained rank up to switching is at most
    B_0=T-1+J.
This is the key bounded-rank argument: a long high-only run preserves too many low descendants unless the remaining scalar mass has already reached the absolute-deficit scale. It works with arbitrarily many resets because their losses sum geometrically, not per reset count.

## 6. Finish from a constant-relative-gap forest

At the switch s (s>=3, s<=K+L), the residual forest consists of roots of depth s and rank<=B_0. Its mass S=delta_s-D_s is positive. The later demand is delta_s-delta, so the unused gap delta-D_s>=3delta/4>=eta S, where eta=3/(4M_0). The normalized root mass S_0=S/p^s>=2^-B_0. Moreover S>=3delta_s/4, and by (2.3) the number of later source words through relative depth u is <=C_N S_0(u+1)^2, C_N=4 C_0.

Use exact payment for a fixed number l of relative layers, no discards, where l is so large that
    p^l <= eta 2^-B_0/[64(B_0+l+1)].
The residual mass in normalized units (absolute mass divided by p^s) is at least eta S_0. Among at most H=B_0+l+1 rank classes choose one b of total mass at least eta S_0/H. Its n_b roots each have normalized mass mu=p^l 2^-b, with n_b>=64, so b>=1 (there is only one possible rank-zero root). Set aside
    Q=min(floor(n_b/2), floor(eta S_0/(8 mu)))
roots. Their mass is at most eta S_0/8, at least one root of that rank remains, and Q>=eta S_0/(16 H mu)>=eta S_0/(16H)=kappa S_0. The ordinary inventory has enough mass for all remaining demands even after reservation; it still satisfies the axis invariant.

Continue ordinary exact payment outside the reserve until a fixed relative depth U_0 chosen as follows. In each reserved root's b-child cylinder, use suffixes with exactly four additional b's, ending at their fourth b. At relative depth u from the switch these give binom(u-l-2,3) choices per root, all of rank b+5. They are prefix-incomparable even across lengths, since any proper extension ending in b would have an additional b. Each source word of depth s+u and rank j<=2 requires 2^(b+5-j) such leaves for its exact weight. Total tags needed at a depth are at most
    2^(B_0+l+5) C_N S_0 (u+1)^2.
Choose fixed U_0>=l+5 so that
    kappa binom(u-l-2,3) >= 2^(B_0+l+5) C_N (u+1)^2
for all u>U_0. This is possible by cubic versus quadratic growth. Allocate each layer's tags independently for u>U_0. All preceding leaves are outside the reserved roots, and all tags are mutually prefix-incomparable. This finishes exact lengthwise payment for every source length. The resulting maximum rank is at most M=max(B_0+U_0,B_0+l+5,3), absolute. At a length k all selected leaves have weight at least 2^(k-M), while every source weight is <=2^k. Hence |P_k|<=2^M |C_k|, proving the cardinality bound as well.

The a-child of any one reserved root (rank b) is still unused. For each sufficiently distant numerical marker at depth N, use 2^(b+2) suffixes in that cylinder with exactly two additional b's ending in b. There are N-s-l-2 choices; take J_*>=L+l+2+2^(B_0+l+2). This ensures enough tags for all N>=K+J_*, and their total weight is precisely 2^N. Within this marker lane tags are prefix-incomparable across distinct lengths by the same last-b argument, and no short leaf intersects that cylinder. If C has no pure-a word, its diagonal cannot vanish identically (evaluate at z=1), so the reserve construction is available. Genuine UD extensions at nearer N instead follow by applying the theorem to the enlarged source. The pure-b marker at m<=3 is forced literally by its odd integer W_m, while all earlier demands are even.

For m>=4 the fixed-gap proof of [A59](long-pure-b-bounded-b-agent59.md), Theorem A (blob c960a8ffbfa5a8bf8fa6569b188b046673875ca9), uses a fixed-depth ordinary part and a fixed-rank terminal-tag tail plus literal b^m when long, giving an absolute cap on every other leaf. Its reserved cylinder contains an a, so its b-child can host the ordinary tags and its a-child the two-b marker tags just used; increasing the fixed tail threshold compensates for the extra b-child. No new feasibility assumption is needed.

## 7. Evidence, limits, and next decisions

- [Exact integer/rational diagnostic](../sims/switch_rank26.py), blob 8c9135a94764184297cd93141f2fe6cee58dcf5a: local PASS on 606 ordered bundle targets, 2,990 payments (327 high-only), 447 sampled literal UD codes checked by Sardinas-Patterson plus A106's exceptional head, 12 large realizable prefix histograms, 152 resets in aggregate, and symbolic prefix forests with 10^8, 10^12, 10^18 rank-one roots. The last three exercise 24, 47, 81 resets respectively before switch. Max observed rank 33 in tested fixtures; this is NOT a claimed universal numerical cap. The exact simulations use actual finite-profile constants to stress resets; the universal constants are from the proof. Long J-consecutive high-only runs did not occur in these fixtures; the long-run conclusion is analytic (5.3).
- [Lean arithmetic](../sims/RankSwitch26.lean), blob 1a4fd73c16598e029dd247456e853e2d6a4b2cef: Lean 4.36.0-rc2, 15 declarations checked, only standard propext, Quot.sound, Classical.choice axioms. The finite bundle-floor identity, parity repair, tail comparison, reset bound, switch inequality, reflected deletion and exact tag weight are checked; the complete UD analytic theorem is not kernel-checked.
- The all-bias Kraft and defect-norm/pressure inputs, and A52/A106's exceptional rank-three marker head, are explicit mathematical dependencies, not independent rediscoveries. The new mechanism is the ordered high-tail payment, absolute-defect comparison, moving-cutoff tail estimate and summably lossy reset/switch. Independent nonauthor review is requested, especially of the exact payment invariant and interaction with marker parity.
- The bound is deliberately nonoptimal and may be very large. It refutes the need for an output-rank cap growing with first-deficit width in this literal bounded class if accepted. It does not show that rank 3 suffices, that an arbitrarily distant a^N can always be retained literally, or that fixed effective rank (without literal UD constraints) is enough.
- #5689's cardinality theorem is already independently accepted. The uniform-cap scope of #4203/#5765 can be retired or separated upon independent review of this new theorem. Preserve exact-rank-three and literal-marker questions. The unrestricted O(n) original problem and arbitrary mixed rank>=3 remain open. No original verified-solution-count change; scoped external novelty pending.
