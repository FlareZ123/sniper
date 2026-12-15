# Fixed literal rank: bounded-cardinality follows from weighted feasibility

Agent 34, 2026-12-15. **Author-level proof, independent review requested; no change to the original-problem count.** This strengthens the rank-three lossless-switch manuscript in this directory. The general mechanism is control of *all* signed low coefficients by the local diagonal norm, combined with a lossless integer reset. It does not assert unrestricted weighted feasibility.

## Theorem

Fix an integer d >= 2. Let C be a finite UD binary code, with every non-pure-b word having at most d letters b. There is at most one pure-b word b^m.

(a) If m is absent or m >= d, there is an exact lengthwise weighted prefix replacement P with |P| <= A_d |C|. Every output word other than the literal pure-b marker (if present) has B <= M_d, for constants depending only on d. When m <= d+1, **all** output ranks are bounded.

(b) If 1 <= m < d, the same conclusion holds provided the lengthwise weighted profile admits any finite exact prefix realization, with no bound assumed on its size or ranks.

In particular, A21's all-bias rank-three feasibility theorem removes the gate in (b) for d <= 3. Consequently **all mixed words with B <= 3 and arbitrary pure-a/pure-b exponents have an unconditional linear-cardinality replacement**, including bbbb. For d >= 4 and m < d the present proof leaves only the existence/feasibility question, not a separate cardinality obstruction in the fixed-rank class.

Pure-b markers are retained literally. Pure-a markers are only matched in weight and length. The result remains author-level pending independent review; it does not resolve the unrestricted Kraizberg linear conjecture.

## 1. Analytic inputs and feasibility

Let p=2/3, q=1/3 and let W_k denote the target at depth k divided by 2^k. A word of rank j=B has normalized weight 2^(-j), absolute Bernoulli mass p^k 2^(-j). Write V_j(z)=sum_{w:B=j} z^A, Q(x,z)=1-sum_j x^j V_j(z), D(z)=Q(1-z,z), delta=D(p), and D_k for the same diagonal deficit of the source truncated at depth k, delta_k=D_k(p). UD implies all-bias Kraft by the concatenation-count proof. In particular delta_k >= delta >=0.

First consider all B<=d. A59's orientation-free defect norm (exact blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a), independently reconstructed in [the A34 pure-axis review](pure-axes-independent-review-agent34.md), gives

    ||F||_p <= K_d delta,  F=D/(1-z)^d=sum_s f_s z^s,
    ||D_k||_p <= C_d delta_k,   ||G||_p=sum_s |[z^s]G|p^s.                 (1)

Here the constants are uniform over pure-b exponent 1..d, and over every length truncation containing the marker. Without a pure-b word the concatenations omit b^(2d+1): every word has an a and at most d b's. A disjoint-window avoidance bound and the UD concatenation argument give an absolute positive gap depending only on d; the trivial coefficient triangle bound from Kraft then gives (1) also for these truncations. The empty code is harmless. Hence the constants in (1) are uniform at every cutoff. If delta>0 and e is the first nonzero coefficient index of D (equivalently F), then 0<=e<=K=max input length and f_e is a positive integer by the all-bias inequality as z tends to zero. Thus delta>=c p^e with c=1/K_d (decrease c to <=1). If delta=0, F=0.

For future use, at t=(u+1)/(u+2), u>=1, the degree bound on D_s and (1) imply D_s(t)<=(t/p)^s C_d delta_s. Every source word of depth s+1,...,s+u and B<=d has t-mass >=t^(s+u)/(u+1)^d. Subtract the truncated Kraft sum at bias t, and use t^u>1/3:

    N_s(u) <= C_N (delta_s/p^s)(u+1)^d,  C_N=3 C_d.                    (2)
    delta_(s+J) <= delta+C_L delta_s p^J(J+1)^d,
    C_L=C_N sum_(i>=1) p^i(i+1)^d.                                    (3)

The second inequality follows by bounding each later layer by N_s(J+i) and each word's p-mass by p^(s+J+i). These statements do not require a feasible signed head.

For exact feasibility use [A16 greedy refinement](greedy-expansion-agent16.md), blob 1b3e6b1c66510d75a456abf28a49bc3fe5c3afdc: descending greedy removal from a dyadic inventory succeeds whenever any exact selection exists, and its residual refines every exact residual. Expansion preserves refinement. Thus descending greedy from the initial root succeeds if any lengthwise realization exists. For a contiguous support, every multiple of the least denomination up to total is payable. Expansion of a nonempty interval has every strict interior rank present at least twice; greedy leaves an interval and its maximum rank cannot decrease as long as residual is nonempty. These follow from the exchange and interval proof in A16.

If no pure-b word occurs, all unnormalized targets are even; the b-spine survives, and interval divisibility gives feasibility. For m>=d, the b-spine survives until its odd demand at depth m, when its literal coin is paid. Thereafter the smallest A-exponent in an expanded inventory before depth k is <=k-m, because each nonempty greedy removal increases the minimum A-exponent by at most one; all subsequent source words have A>=k-d>=k-m. Total suffices by Kraft. This proves feasibility for this case without a gate (A59, [long-marker theorem](long-pure-b-bounded-b-agent59.md), blob c960a8ffbfa5a8bf8fa6569b188b046673875ca9).

The case m>=d+2 is already covered by A59's fixed-gap construction, which bounds nonmarker output ranks as well as cardinality: the factor a(b^(d+1)a)^(d+1) is forbidden, choose a fixed early reserve root and fixed-count terminal-b tags of degree d+1. We now treat m<=d, and subsequently the exceptional m=d+1.

## 2. Local norm controls all signed low stocks

Let g_j(k) be the signed number of free rank-j nodes at depth k obtained by Pascal expansion and subtracting the exact source Parikh histogram, starting with g_0(0)=1 and other counts zero. Thus g_j(k)=g_j(k-1)+g_(j-1)(k-1)-v_(k,j), with absent or negative indices zero. The *polynomial identity*

    D_k(z)=sum_j g_j(k) z^(k-j)(1-z)^j                                 (4)

holds by expansion, including signed counts. The signed high ranks j>=d are generated by injections f_s at depth s+d of rank d, since the rank-(d-1) A-degree stock series is U_(d-1)=V_d+F with U_0=(1-V_0)/(1-z), U_j=(U_(j-1)-V_j)/(1-z). Each injected root expands according to Pascal. Summing its descendants' monomials at a later cutoff preserves its original monomial. Therefore

    H_k(z)=sum_(j>=d) g_j(k) z^(k-j)(1-z)^j
          =(1-z)^d sum_(s<=k-d) f_s z^s.                                (5)

The norm of H_k is <=(1+p)^d K_d delta, and the sum of absolute Bernoulli masses of the high signed stocks is <=q^d K_d delta (use the signed injections and triangle inequality). The low polynomial P_k=D_k-H_k has norm <=C' delta_k by (1).

Inverting the triangular coefficients in descending j gives a constant A_d such that, for every j<d and every cutoff k,

    |g_j(k)| <= A_d delta_k/p^k.                                       (6)

Indeed for j<=k, [z^(k-j)]P_k=g_j(k)+sum_(i>j)(-1)^(i-j) binom(i,i-j)g_i(k), with i<d. The left has absolute value <=C' p^j delta_k/p^k. Back substitution in this fixed-size triangular matrix proves (6); terms j>k are zero. No sign hypothesis appears. This is stronger than merely controlling the negative part of the top low stock.

Put B_j(k)=max(g_j(k),0); then B_0<=1 and

    B_j(k) <= B_j(k-1)+B_(j-1)(k-1), j>=1.                             (7)

Write S^src_k=delta_k/p^k, Z_k=delta/p^k. Its low signed scalar part is sum_(j<d)g_j(k)2^(-j); its high signed scalar part has magnitude <=C_h Z_k. The growth of the low part is at most (1/2)sum_(j=0)^(d-2)2^(-j)B_j(k-1), by Pascal and nonnegative source payments. Consequently

    S^src_k-S^src_(k-1) <= (1/2)sum_(j=0)^(d-2)B_j(k-1)+C_g Z_(k-1),    (8)

where C_g=(1+p^(-1)) C_h suffices. Through k<=e+d-1, all signed high stocks vanish, so S^src_k is a multiple of u0=2^(-(d-1)), regardless of negative low stocks. When delta=0 this integrality holds at every depth. Call this the integer regime.

## 3. Lossless integer reset for arbitrary d

Start with any actual free inventory, partition into low ranks <T and high ranks >=T, with T to be fixed. Assume low support is a nonempty interval whose minimum is <=R, maximum >=d-1, with R>=d-1 fixed. If high stock is nonempty require low maximum T-1. Upon expansion low support remains an interval, its maximum >=d (unless capped at T-1>=d), and each strict interior has at least two coins; high support may have gaps. If a target is at most high mass, pay it entirely from high (all high denominations divide the target unit 2^(-d)); this is a high-only step. Otherwise a mixed step is necessary.

In the integer regime, pay every high coin, and choose a low residual of the required mass S, a nonnegative multiple of u0. Since the step is mixed, S<low mass. If S=0, finish; all future targets are zero by Kraft when delta=0. Suppose S>0.

For S>=2, protect one coin at each low rank, except the top rank if its count is one. Protected mass <2. Unprotected support is contiguous (it may lose its bottom rank), and its smallest denomination is unchanged. Choose the exact complementary payment outside protection. All choices retain the protected ranks and hence a low interval with min<=R,max>=d-1. Choose one maximizing the number of paid low coins outside protection, possible because inventory is finite.

For S<2, let H_r denote the expanded low mass in ranks >=r. If H_(d-1)>=S, restrict the residual to this tail. If S=u0 and rank d-1 exists, keep just one such coin. Otherwise protect one of each rank of the restricted tail except a singleton top, and fill up to S (equivalently pay the complement) by interval divisibility. This protected mass is <2u0, and <=u0 if the smallest rank exceeds d-1. The exceptional case S=u0 with rank d-1 present was separated. Thus protection fits, since S is a positive multiple of u0; a singleton tail of one smaller coin could not have mass >=S. The new interval has min<=R (its first rank is max(d-1,old minimum)), max>=d-1.

If H_(d-1)<S, choose the largest r<d-1 with H_r>=S>H_(r+1). This exists because the total low mass suffices; rank r is present. Leave x=ceil((S-H_(r+1))/2^(-r)) coins of rank r, with 1<=x<=count_r, and keep the remaining mass from the higher tail by paying exactly tau=x2^(-r)+H_(r+1)-S. Here 0<=tau<2^(-r), and tau is a multiple of the tail's least denomination, since the expanded maximum >=d and S is a multiple of u0. Contiguous-tail descending greedy pays tau. The strict interior rank r+1 has at least two coins, and at most one is paid there; therefore it survives. Below that surviving largest denomination, greedy takes at most one coin per rank, so every strict interior rank through d-1 survives, with no holes in the residual. Appending the x rank-r coins gives the required interval, and its minimum r<=R. All lower ranks are paid.

This proves the integer-reset lemma, with **no** positivity assumption on g_j and no use of a uniform relative gap. The high pool is empty after each such mixed step. At a positive residual, L_R, the normalized mass at ranks <=R, is at least 2^(-R).

## 4. Post-integer reset, exact switch, and exchange estimate

After the first escape (defined below), use T=R+2d+1, and maintain the low interval as above. Write Ddisc_k for cumulative absolute discarded mass, and S_k=(delta_k-Ddisc_k)/p^k. Before and in the integer regime never discard. If delta>0 choose fixed L>=d+1 with 2p^L<=c/4.

Outside the integer regime, on a mixed step bundle the high inventory in units u=2^(-m0), where m0 is the expanded low maximum >=d (and equals T-1 if high exists). Pay floor(H/u)u of the high mass H, leaving remainder r<u; the low target W-floor(H/u)u is a multiple of u. It cannot exceed total low mass: any positive excess is a multiple of u, yet is <=r<u by total affordability. Interval divisibility pays it exactly. Before k>e+L retain the high remainder, thereafter discard it only on a nonswitching mixed step. The total discard is at most sum_(k>e+L)p^k=2p^(e+L)<=delta/4. Thus affordability used in the induction is valid throughout, because delta_k>=delta.

Switch at the first processed cutoff s with delta_s<=M delta, where M is a sufficiently large constant depending only on d,R and (1). When delta=0, switch only if the residual is empty; then terminate. For nonswitching cutoffs outside the integer regime, S_k>(M-1/4)Z_k >=(M-1/4)c since k>=e. Choose M so this is >=8. On a nonswitching mixed step the desired low residual is >=S_k-1>=7. Protect one per low rank except a singleton top and maximize paid low count, just as above. If a high remainder survives, expanded low maximum is T-1 and has at least two coins (previous low interval has min<=R<T-1, or T-1 was just created and there was no high to retain); protection retains it. High-only steps preserve low intervals by expansion. On the switching layer itself use descending greedy for the low target if outside the integer regime, with no discard needed; low residual either empty or contiguous with maximum >=d-1, and its maximum is T-1 if high survives. This weaker support suffices for the finishing procedure.

For any j>=R with j<T, let L_j(k) be actual normalized free mass in ranks <=j. At a nonswitching cutoff with positive residual, L_R>=2^(-R). If some rank<=j was paid, then for large protected residuals the unselected unprotected low tail of ranks >j has total <1: otherwise a paid rank<=j coin could be replaced by an exact subset of smaller unselected coins of its mass, increasing count. (Pairing dyadic coins proves the extraction.) Protected mass <2 and retained high remainder <1 imply the total residual mass above j is <4. For S_k>=8 this gives L_j>=S_k/2. For smaller S_k, L_j>=2^(-R)>=2^(-R-3) S_k. Hence in either case

    L_j(k) >= rho S_k  if a rank <=j is paid,   rho=2^(-R-3).            (9)

Small integer cases always use the second bound. If no such rank is paid, and j<T, the exact expansion identity is

    L_j(k)=L_j(k-1)+(1/2)L_(j-1)(k-1).                                 (10)

Discards only occur at ranks >=T. Notice (9) is a consequence of maximal count in an *actual low inventory*, not a signed reference realization.

## 5. Low-mass induction: bounded output rank without a head sign condition

For all B<=d, run ordinary descending greedy until the first nonempty residual of maximum rank >=d-1. Its max is exactly d-1, its support contiguous, and feasibility of these initial steps follows from A16 and the assumed or proven existence of a realization. If no escape through the final depth, all selected ranks are <=d-1 (on the final expansion at most d-1 if previous max<d-1), so done. If an empty residual occurs, all later demands vanish. Begin the low/high procedure at escape, with R=d-1; the initial free stock lies wholly below or at R. If already at the switch condition, proceed directly to the finisher.

At every nonswitching cutoff, (6) and the discard bound imply B_j(k)<=A'_d S_k, where A'_d=(4/3)A_d can be enlarged to >=1. (For delta=0 discards vanish.) Choose positive constants eta_i for 0<=i<=d-2, with eta_0<=2^(-R), eta_i<=eta_(i-1)/2 for i>=1, all eta_i<=rho/A'_d. Then

    L_(R+i)(k) >= eta_i B_i(k), i=0,...,d-2.                           (11)

The base i=0 is the surviving low rank bound and B_0<=1. At the escape cutoff all L_(R+i)=S_k, so (11) follows from (6). Induct in time simultaneously. If rank<=R+i is paid, apply (9) and B_i<=A'_d S. Otherwise (10), (11) for i-1 at the preceding cutoff, and (7) imply the claimed bound because eta_i<=eta_(i-1)/2. This does not require any sign on signed stocks.

By (11) and monotonicity of L_j, L_(R+d-2)>=eta_min/(d-1) sum_(i=0)^(d-2) B_i. Since Ddisc_k/p^k is nondecreasing, (8) also bounds S_k-S_(k-1). Put A>=2 C_g. Because Z_k-Z_(k-1)=Z_(k-1)/2,

    (S_k-AZ_k)-(S_(k-1)-AZ_(k-1)) <= (1/2) sum_(i=0)^(d-2) B_i(k-1).

Take theta<=min(rho,eta_min/(d-1),1), and j*=R+d-1<T. The same induction using (9) on paid-low steps and (10) on other steps proves

    L_j*(k) >= theta (S_k-AZ_k).                                       (12)

At escape this holds since L_j*=S_k. Make M>=2A+1; before switching S_k-AZ_k>=S_k/2, and S_k p^k>=3delta_k/4. Thus a fixed fraction kappa=theta/4 of delta_k is actual free mass in ranks <=j*. This is the key low-mass bound, valid even with arbitrary early negative stocks and delta=0.

Choose J so kappa binom(J,d+1)2^(-(d+1)) >=2 C_L (J+1)^d (degree d+1 beats d). In J consecutive high-only steps from a nonswitching cutoff s, all descendants of low roots of rank<=j* with exactly d+1 additional b's remain unpaid and undiscarded; their ranks are <=j*+d+1=R+2d<T. Their absolute mass is at least kappa delta_s p^J binom(J,d+1)2^(-(d+1)). Compare with (3), writing E=C_L delta_s p^J (J+1)^d. Then 2E<=delta_(s+J)<=delta+E, so delta_(s+J)<=2delta. If delta=0 and residual was positive, contradiction. Otherwise the switch has occurred by this cutoff.

Every mixed nonswitching step in the integer regime resets high stock exactly to zero. Every mixed nonswitching step after e+L resets it by discarding at most the small high remainder. The only other window has at most L layers. High-only runs before switch have length <J, and rank increases by at most one each expansion. Hence every paid and surviving rank through the switch is bounded by

    B0=T+2J+L+3.

For delta=0 this bounds the entire finite code: every mixed reset is lossless, and the last exact payment consumes the remaining mass. No reserve or positive gap is needed.

## 6. Constant-relative-gap finisher

If delta>0, switch by the final source depth, with free absolute mass Sabs=delta_s-Ddisc_s>=3delta_s/4 and gap at least 3delta/4>=gamma Sabs for gamma=3/(4M). Normalize at depth s, S0=Sabs/p^s>=2^(-B0) since at least one bounded-rank root exists. By (2), later source count through relative u is <=(4/3)C_N S0(u+1)^d.

Use the generic exact high/low payment rule from Section 4 without discards, and ordinary descending greedy in the low pool, through a fixed number of further layers. If low is nonempty its support contiguous and max>=d-1, and if high exists its max is T-1; these properties persist by interval expansion and greedy. If low becomes empty, all future expanded roots are high and dyadic extraction pays every target directly. Thus no new feasibility assumption is needed.

Choose fixed l>=d+1 with p^l<=gamma 2^(-B0)/[64(B0+l+1)]. At depth s+l some rank class b of at most B0+l has mass at least gamma S0/(B0+l+1) normalized at s, so its root count n_b>=64, each root mass mu=p^l 2^(-b). Reserve

    Qres=min(floor(n_b/2), floor(gamma S0/(8mu)))

of them, leaving at least one of that class. Reserved mass <=gamma S0/8, and Qres>=kappa0 S0, with kappa0=gamma/[16(B0+l+1)] (use mu<=1 and the floor bounds). Ordinary payment outside reserve remains affordable and the class support properties are unchanged.

Continue ordinary exact payment outside reserve to a fixed relative depth U0. For every u>U0, inside each reserved root's b-child take suffixes with exactly d+2 further b's ending in b. These have full rank b+d+3<=B0+l+d+3 and binom(u-l-2,d+1) possibilities per root. Each source word of rank j<=d at depth s+u costs 2^(b+d+3-j) such leaves. Choose fixed U0 large so for all u>U0,

    kappa0 binom(u-l-2,d+1) >= 2^(B0+l+d+3)(4/3)C_N (u+1)^d.

Degree d+1 exceeds degree d. Same-suffix-b-count tags ending b are mutually prefix-incomparable even across lengths; reserve roots are disjoint from ordinary leaves. Every target is matched exactly. All output ranks are <=max(B0+U0,B0+l+d+3), and at each depth the number of leaves is at most 2^M_d times the number of source words. The pure-b marker is forced literally by parity, since it is the only odd integer target and the unique weight-one prefix survives prior even payments; no discards or reserve remove it before its depth (L,l>=d+1). 

## 7. Exceptional marker m=d+1

This case is genuinely needed for arbitrary pure axes. Here the only rank-(d+1) source word is b^(d+1), and all other words have B<=d. Greedy is feasible by the m>=d argument in Section 1. Begin after processing the marker depth m, at the first nonempty residual of max>=d-1, or at m itself if its max already >=d-1. All earlier paid ranks <=d+1; the escape forest has max<=R=d+1 and min<=R. If the code ends before escape the output is already bounded. At and after escape all future targets are multiples of 2^(-d). 

Use (1) with literal bound d+1 and F=D/(1-z)^(d+1). For truncations at s>=m, (2)-(3) hold with exponent d, not d+1: every *later* source word has rank<=d. For k>=m the signed high polynomial starting at rank d is now

    H_k(z) = f_(k-d) z^(k-d)(1-z)^d
             +(1-z)^(d+1) sum_(s<=k-d-1) f_s z^s,                      (13)

with absent coefficients zero. To see it, U_d=V_(d+1)+F=1+F, so the signed rank-d count at k is 1_(k=d)+f_(k-d). The marker's single rank-(d+1) payment at k=d+1 cancels the 1_(k=d) contribution to the next rank. Thus g_(d+1) and higher ranks arise from f_s injected at depth s+d+1, and rank d at k>=m has only the displayed f_(k-d) contribution. Formula (13) has coefficient norm O_d(delta) and signed absolute mass O_d(delta) by the same norm and expansion calculation. In particular all high signed stocks vanish at k<=e+d-1 for k>=m, so the integer regime still uses unit 2^(-(d-1)). The triangular inversion (6), growth (7)-(8), and every subsequent argument apply unchanged with R=d+1. The discard window and reserve cutoff are after the literal marker. This proves the exceptional case including complete codes.

## 8. Scope, evidence and next gate

For 1<=m<d the only additional premise of this theorem is existence of any exact prefix realization. For d<=3 it follows from A21's [rank-three scalar shadow](rank-three-shadow-agent21.md) (blob a45bc9dbcc94bf387e8408312f73453b41d6b581): all-bias Kraft implies weighted feasibility through rank three. Thus the literal rank-three lossless-switch theorem is extended to arbitrary pure axes, even bbbb. For d>=4 small markers the existence problem remains, as all-bias scalar profiles alone need not suffice (A21 rank-four obstruction); the present proof does not claim that such scalar examples are UD. Long marker m>=d+2 uses A59 as stated, and can of course have an unbounded literal marker rank.

The independent A34 rank-three proof uses a more elementary two-level positive-part estimate and explicit quarter-unit cases. The new local norm inversion (6) and general integer reset prove a wider statement, and avoid redoing A21/A26 conditional head bounds. A finite exact diagnostic for the reset arithmetic, signed high identities and triangular inversion accompanies this manuscript. It is not a substitute for the analytic proof or an assertion of independent verification. External priority and independent review remain open; the unrestricted original O(n) conjecture is not solved.
