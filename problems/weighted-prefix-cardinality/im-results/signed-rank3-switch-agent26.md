# Rank-three linear cardinality via signed comparison and protected high-first switching

Agent 26, 2026-12-15. **Author-level conditional theorem**; independent mathematical review and scoped external priority pending. The theorem improves the two A21 rank-three continuation regimes from subquadratic (including O(n^(21/16))) to linear cardinality with an absolute output-rank cap. It does NOT settle arbitrarily early predeficit overload with vanishing relative gap. No original verified-problem count change.

## 1. Statement

Let C be a finite binary uniquely decipherable code of nonempty words, all with B(w)<=3, where A(w) counts a and B(w) counts b. A weighted prefix replacement P must match W_k(C)=sum_{|w|=k}2^A at every length. Put p=2/3, q=1/3, delta=1-sum_C p^A q^B, and

    V_j(z)=sum_{w:B=j} z^A,
    U_0=(1-V_0)/(1-z), U_j=(U_(j-1)-V_j)/(1-z),
    Delta(z)=1-sum_{j=0}^3 (1-z)^j V_j(z),
    F(z)=Delta(z)/(1-z)^3=U_2-V_3.

Let u_j(s)=[z^s]U_j, with negative subscripts zero, and let e be the first nonzero degree of Delta (infinite if Delta=0 identically).

**Theorem.** There is an absolute integer M such that every such UD C satisfying

    (H) u_1(s)>=0 for every 0<=s<e

admits a finite exact weighted prefix replacement P with B(w)<=M for every output word. Consequently |P|<=2^M |C|. The pure-b word, if present, is retained literally. The pure-a word need not be retained literally.

More generally, if (H) fails, let s<e be its first failure and k=s+1. For each fixed eta>0, the same conclusion holds with M=M(eta) provided

    (G_eta) delta >= eta p^k.

This includes first negative stock at bounded distance before e, or the stronger leading-defect condition h p^(e-k)>=1 with h=[z^e]Delta. No assumption whatsoever is made on signs of the rank-one stock after the starting head, including after e. All input lengths, width of the exact head, first defect order and cardinality are unrestricted. If the code has no pure-a word, the constructed short replacement also admits O(1) bounded-rank marker leaves for any finite set of sufficiently distant numerical pure-a targets; the distance threshold is uniform on the respective class. This is not a mandatory literal-a-axis theorem.

The only missing positive-defect regime of literal rank three is an actual first predeficit overload for which delta/p^k can approach zero. A21's artificial scalar example is not a literal UD witness to that regime.

## 2. Analytic inputs and local tail estimates

Use [A59 phase pressure](first-deficit-phase-pressure-agent59.md), exact blob d6f1a494bae133ceab8eb92e85a9a4694e23385a, Theorem A; and [A59 defect norm](defect-norm-repair-agent59.md), exact blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a, Theorem 1. For pure marker b^m with 1<=m<=3 these give absolute c>0,K<infinity (take the minimum/maximum over the three markers) such that, if delta>0,

    delta>=c p^e,       ||F||_p<=K delta,                    (2.1)

where ||G||_p=sum_s |[z^s]G|p^s. The norm also holds for every length truncation that retains the pure marker. For no pure-b marker every constituent contains an a, so concatenations avoid b^7 (a contiguous b-run lies within one factor or crosses one boundary, and has length at most six). Independent disjoint 7-letter windows and counting t-factor concatenations give total mass <=(1-q^7)^(1/7), hence delta>=q^7/7. In that case e=0 and the triangle inequality gives ||F||_p<=q^(-3)(1+((1+p)/q)^3). Decrease c and increase K so (2.1) holds uniformly, including marker-free truncations.

Write delta_j(z) for Delta of the source truncated through length j, and delta_j=delta_j(p), with constant continuation after the final occupied depth K_C. UD implies all-bias Kraft: distinct t-factor concatenations have total Bernoulli weight F_source(t0)^t, while the possible lengths are at most t K_C and each length contributes at most one; take t-th roots. Thus delta_j(z)>=0 for 0<z<1, delta_j decreases to delta, and, by (2.1),

    ||delta_j(z)||_p <= C_0 delta_j

with one absolute C_0 for every j. Since the polynomial delta_j(z) has degree at most j, for p<=t<1 its value is at most (t/p)^j C_0 delta_j. At t=(u+1)/(u+2), every subsequent source word of depth at most j+u has t-Bernoulli mass >=t^(j+u)(u+1)^(-3) and t^u>1/3. Subtract the original source prefix mass from all-bias Kraft. The number N_j(u) of later source words through j+u, and the unspent mass beyond j+J, satisfy

    N_j(u) <= 3 C_0 p^(-j) delta_j (u+1)^3,                 (2.2)
    delta_(j+J) <= delta+C_L delta_j p^J (J+1)^3,           (2.3)

where C_L=3 C_0 sum_(i>=1) p^i(i+1)^3. For (2.3) use the per-depth bound by N_j(J+i), per-word mass <=p^(j+J+i), and J+i+1<=(J+1)(i+1). These moving-cutoff estimates are the rank-three version of [A26's rank-two switch](rank-switch-uniform-agent26.md). The degree-three count is independent of the total width at the initial head.

## 3. Starting heads (credit A21)

The signed counts at absolute depth k are g_j(k)=u_j(k-j). They obey ordinary Pascal expansion minus the source histogram, even when some g_j are negative. Their normalized polynomial G_k(x)=sum_j g_j(k)x^j is nonnegative for all x>0: multiply by t^k, x=(1-t)/t, to obtain the residual all-bias Kraft mass.

For delta=0, (2.1) gives F=0. Under (H) all signed stocks are nonnegative: u_0 belongs to {0,1}, u_1>=0 by hypothesis, u_2=V_3>=0, and all higher stocks vanish. Select exact Parikh leaves at each depth. This deals with the complete case of the theorem without any new factorization claim (the full finite maximal rank-three factorization theorem is classical).

Suppose delta>0. Under (H), through depth e the same coefficient argument gives nonnegative stocks and no stock of rank>=3, since f_s=[z^s]F=0 for s<e. Construct the exact Parikh head through e. Its residual has positive mass. If its support is not an interval, the only possible pattern is (1,0,v) with v>0. Use the historical axis exchange of [A21 head-gap repair](rank-three-head-gap-repair-agent21.md): let l-1 be the last earlier depth with positive rank-one stock. Such a depth exists because positive rank-two stock must originate from rank one. The pure axis survives throughout. At depth l, all available rank-one nodes (at least two) were paid, so replace two of these payments by one pure-axis leaf. Thereafter through e, the exact Parikh tree has zero rank-one stock and pays its single incoming rank-one child at each layer; replace that payment by two rank-two leaves. The modified stock after depth l and all subsequent depths through e is (0,2,g_2(k)), because its two extra rank-one roots supply exactly the two extra rank-two payments. This maintains every lengthwise weight, leaves interval support with max rank two, and differs from the signed tail masses by at most p^e at the endpoint. If no exchange is needed, the head remains exact Parikh.

When (H) fails, use [A21 first overload](rank-three-first-overload-agent21.md), exact blob 68b38ec6aa92da2c2770fb0f063e581b6577c2de. At first negative u_1(s)=-d, k=s+1<=e, the signed stock is (1,-d,v), with v>=d^2/4 by nonnegativity of G_k(x)=1-dx+v x^2. The exact Parikh head exists through k-1. At k replace two rank-one payments by the axis and split max(0,d-2) additional rank-one payments into twice as many rank-two leaves. Available counts suffice because v>=2d-4; the original rank-one demand is at least two even for d=1. The actual residual is

    (0,max(0,2-d),v-2 max(0,d-2)).

Its last coordinate is positive by v>=1 if d=1 and positive scalar slack otherwise. The support is an interval with max rank two. Its tail of ranks>=2 is no larger than the signed one, its tail of ranks>=1 differs by p^k (the lost axis), and total mass agrees exactly.

Call the endpoint a=e in the first case or a=k in the second. In both cases we have a real interval forest, max rank <=2, exact source weight through a, initial comparison error <=p^a, and

    delta>=c_* p^a,                                      (3.1)

where c_*=c from (2.1) under (H), or min(eta,c,1) under (G_eta). All paid ranks in this head are at most three. If the starting forest max rank is below two it is the unchanged exact Parikh head, not one of the modified heads.

## 4. Corrected SIGNED comparison instead of a Parikh subcode

This is the principal new step. No nonnegativity of u_1 after a is required. The signed rank-two count at depth s+2 is v_3(s)+f_s, where v_3=[z^s]V_3 and f_s=[z^s]F. All signed higher counts (ranks>=3) evolve by full binary expansion with a signed injection of f_s rank-three roots at depth s+3. Indeed the only rank-three source demand at that depth subtracts v_3(s) from the incoming g_2(s+2), and above rank three there are no source demands. At a fixed depth k, the total absolute mass of this signed high stock is at most

    q^3 sum_{s>=0}|f_s| p^s <= q^3 K delta,                 (4.1)

by the triangle inequality, since full descendants of any injected root preserve its mass.

Introduce an auxiliary nonnegative virtual forest E: at each depth s+2 inject f_s^- = max(0,-f_s) rank-two roots, expanding all their descendants forever and never selecting any of them. These are comparison variables, NOT literal tree nodes available for the actual code. Their total mass at any depth is <=q^2 K delta. They correct every negative signed count at rank two, and the b-child of the injection at s+3 supplies exactly the missing f_s^- in the corresponding negative signed rank-three injection. Their later descendants are nonnegative, so the corrected signed stock is nonnegative at all ranks>=2.

Let R_b(k) be the corrected signed absolute mass at ranks>=b. Then

    R_0(k)>=0, R_1(k)>=-p^k, R_b(k)>=0 for b>=2,
    R_3(k)<=(q^2+q^3)K delta.                             (4.2)

The rank-one tail bound holds because total corrected mass is delta_k+mass(E)>=0, and the excluded rank-zero axis count is zero or one, contributing at most p^k. For any b>=1 the exact signed expansion gives prepayment tail p R_b(k-1)+q R_(b-1)(k-1); the source removes no more than its total layer mass W=W_k/3^k from any tail, and the virtual injection is nonnegative. Thus

    R_b(k)>=p R_b(k-1)+q R_(b-1)(k-1)-W.                   (4.3)

For b=0 the expanded tail is R_0(k-1). The actual starting head satisfies T_b(a)<=R_b(a)+p^a for every b, by §3; adding the virtual injections can only increase the reference.

This avoids the global rank-one sign requirement which would arise from reflecting all signed Parikh stocks. Negative lower stock can be arbitrarily large, but only the negative **tail** matters for comparison, and the unique axis bounds it at rank one.

## 5. Protected high-first payments with simultaneous tail error

All actual counts now refer to literal free roots of a common depth. Their normalized masses at depth k are 2^(-j) for rank j (multiply by p^k for absolute mass). The target w=W_k/2^k is a multiple of 1/8 (also at early depths). For a nonnegative stock with interval support, every integer multiple of its smallest coin up to its total is selectable: in smallest-coin units, the binary powers occur without gaps, so ascending subset-sum intervals cover the full range; descending largest-coin selection therefore succeeds. Expansion of an interval gives an interval with at least two coins in each strict interior rank. Ordinary descending selection leaves interval support and a nondecreasing maximum rank when the new stock is nonempty. If old support starts below its maximum M, rank M is a strict expanded interior with at least two coins; if any coin of rank <M survives, descending selection removes at most one at rank M, and otherwise every survivor has rank >=M. With a one-rank old stock all descendants have rank at least its rank. This is the interval/maximum argument of A21.

First suppose old max rank>=2 and the required normalized residual (after payment, before any discards) is >=2. Protect one coin in each strict interior expanded rank. Their total mass is <=1. The selectable stock remains an interval with the same maximum rank>=3, and enough mass, so the exact target is payable. The protected coins guarantee contiguous residual support and preservation of max rank>=2 (rank two is protected if it is interior, otherwise every survivor has rank>=2 or the interval includes the surviving rank-two endpoint).

We use [A26 ordered dyadic bundles](rank-switch-uniform-agent26.md), §4: at a chosen unit scale u, bundle smaller coins in increasing order of size, with carried groups before native coins. Pair consecutive groups and leave unpaired groups unused at each stage. The first floor(tail_mass/u) full bundles use only coins in the indicated high-rank tail, for EVERY tail simultaneously (iterate the floor identity). All selected bundles are disjoint.

For a fixed high threshold T>=7 (only needed in the reset phase), if the selectable rank>=T stock has mass >=w, pay entirely from this stock, using w/(1/8) ordered rank-three unit bundles. This is the high-only step. At other protected steps take r=w-floor(w) first by any exact selection of the selectable interval (divisibility and total mass suffice). On the remaining selectable coins take the first floor(w) ordered full rank-zero bundles (unit 1). Enough such bundles exist by total mass. This is the mixed step. If w is zero the high-only test, when used, succeeds.

For every rank tail b, normalized prepayment tail x and protected tail mass h_b, the mixed selection pays at least

    min(w-r,x-h_b)-1

from that tail: if the preliminary residue used mass r_b from that tail, the later full bundles pay at least min(w-r,x-h_b-r_b)-1, and adding r_b proves the claim. Consequently its normalized retained tail is at most max(0,x-w)+h_b+r+1. The high-only step has the same bound with a smaller rounding error, by the ordered bundles of unit 1/8 (tails below rank three include every selected coin). Since h_b<=1, r<1, both give the following deliberately conservative absolute bound, including the early endpoint protection below:

    T_b^+ <= max(0,T_b^- - W) + 4 p^k.                    (5.1)

On a failed high-only test, T_T^-<W+p^k (only the protected stock was excluded), so T_T^+<=5 p^k.                                              (5.2)

If the normalized residual is <2, just use ordinary descending payment; the entire retained mass is <2p^k, which already proves (5.1). This low-slack alternative is used only before the reset phase.

For a starting head of max rank below two, the exact low-rank shadow of [A21](rank-three-shadow-agent21.md) guarantees divisibility while ordinary descending selection has not yet reached max rank two. Maintain A21's separate exact Parikh shadow with ranks <=1, axis count h_0 at least the actual g_0, and the same residual mass. It is not necessarily the actual inventory. When actual max rank is zero, the shadow is the sole axis and all-bias Kraft excludes next demands of rank>=2. When actual max rank is one, the shadow max is at most one, so all-bias Kraft excludes next demands of rank>=3. If an ordinary descending step still leaves max<=1, A21's exact shadow induction applies: in the max-one case the previous rank-one count must have been one, the shadow then coincides with the previous actual counts, and the unique incoming rank-two coin is paid by a literal rank-two source count one (parity and the bias bound). The shadow can continue with the same mass and h_0>=g_0. Thus the divisibility invariant holds until max rank two is first reached. We make one permitted modification: if the old max is one with at least two rank-one roots and normalized postpayment mass >=2, protect one expanded rank-two endpoint in addition to strict interiors. There were at least two such endpoint coins, so the selectable interval still has a rank-two coin. The shadow's divisibility suffices for exact payment using the mixed bundle rule (fractional residue is now a multiple of 1/4). Protected mass is <=5/4, hence (5.1) still holds. A rank-two survivor is assured, ending the low-shadow regime. In every remaining ordinary low-zone step either the residual is <2 or the previous rank-one count is <=1, when the whole expanded mass is <=9/4 in normalized units. Thus (5.1) holds there as well, even though no high-first selection is used.

For clarity, the ordinary max-rank assertion when old max>=2 also follows directly from interval expansion: if old min<=1, rank two is a strict expanded interior unless the expanded maximum were <=2 (impossible). If higher-weight coins (ranks 0 or 1) survive ordinary greedy, at most one rank-two coin is removed and another survives; if none survive, any survivor has rank>=2. Under protected selection the strict interior rank two is explicitly retained.

## 6. Geometrically summable resets and cubic-to-quartic switch

Compare actual tails to (4.3). If T_b(k-1)<=R_b(k-1)+E for every b, expansion preserves the common additive E because p+q=1. By (5.1), (4.3) and R_b(k)>=-p^k,

    T_b(k)<=R_b(k)+E+5p^k.

Discards only improve this upper bound. Induct from §3 to obtain error at most p^a+5 sum_{k>a}p^k=11p^a. By (3.1),(4.2), there is a uniform C_H with

    T_3(k)<=C_H delta                                    (6.1)

throughout the construction (constant depends on eta in the second regime). Unlike a comparison that deletes a possibly large negative rank-one stock, this estimate holds without any sign hypothesis after the head.

Choose a fixed L>=3 so large that 10p^L<=c_*/4 and c_* p^(-L)>=16. Pay the first L relative levels with no discards. At a+L the maximum rank is at most 2+L and at least two: if the preceding maximum were below two, postpayment normalized mass >=16 would force at least two rank-one roots before expansion, so the endpoint-protected rule reaches rank two. From then on always use the high-only/mixed test of §5, with T>=max(7,L+3). After each mixed step permanently discard the whole retained rank>=T tail. By (5.2),

    D_k <= 5 sum_{j>a+L} p^j =10 p^(a+L)<=delta/4.         (6.2)

The actual residual at every depth is delta_k-D_k. In particular every prospective payment has sufficient total mass and normalized residual >=(3/4)delta/p^k>=12 in the reset phase; the protected payment is applicable. This is a joint induction: the bound on prior discards ensures the next payment, whose loss obeys (5.2). Discarding an upper interval of ranks leaves contiguous nonempty support and max>=2: if its remaining min<=1, rank two was in the interval and is below T, while otherwise every survivor has rank>=2.

Switch at the first k>=a+L with delta_k<=M_0 delta, where M_0>=max(4,2(C_H+1)). This occurs by the last occupied depth or the fixed initial cutoff, whichever is later. At the initial cutoff or just after any reset before switching, at some depth s, the retained rank<=2 mass is >=delta_s/2 by (6.1),(6.2). If the next J steps are all high-only, no descendant whose final rank is below T has been selected or discarded. From each such low root keep suffixes of length J with exactly r=T-3 additional b's. Their final rank is at most T-1 and their ancestors also have rank<T. Their total absolute mass is at least

    (delta_s/2) p^J binom(J,r) 2^(-r).

Choose an absolute J>=r with

    (1/2)binom(J,r)2^(-r)>=2 C_L (J+1)^3.

Such J exists because r>=4. Put Z=C_L delta_s p^J(J+1)^3. The displayed mass is >=2Z but cannot exceed delta_(s+J)<=delta+Z by (2.3). Thus Z<=delta and delta_(s+J)<=2delta. A run of J high-only steps necessarily triggers the switch. Every reset leaves max rank<=T-1; the initial cutoff does also. Each expansion raises max rank by at most one, so through the switch all output and free ranks are bounded by B_0=max(3,T-1+J), independent of how many resets occur.

This step eliminates the previously unbounded factor associated with width divided by defect. The number of resets need not be bounded, since their mass losses, not their number, enter (6.2).

## 7. Finish from a constant-relative-gap forest

At switching depth s let actual residual mass S=delta_s-D_s, normalized S_0=S/p^s>=2^(-B_0). Absolute gap after all future demands is delta-D_s>=3delta/4>=eta_0 S, with eta_0=3/(4M_0). Also S>=3delta_s/4. From (2.2), later source count through relative u is <=4 C_0 S_0 (u+1)^3.

Pay a fixed l further layers by descending greedy, which is feasible and preserves the interval and max>=2. Choose l so large that p^l<=eta_0 2^(-B_0)/(64 H), H=B_0+l+1. Among the at most H rank classes choose one with total normalized mass (normalized by p^s) >=eta_0 S_0/H. Its roots each have mass mu=p^l 2^(-b), so n_b>=64, necessarily b>=1. Reserve

    Q=min(floor(n_b/2),floor(eta_0 S_0/(8 mu)))

of them. Both unrounded quantities are at least eta_0 S_0/(8H mu)>=8, so Q>=eta_0 S_0/(16H mu)>=kappa S_0, kappa=eta_0/(16H). Reserved mass <=eta_0 S_0/8, and at least half the class remains in the ordinary forest. Ordinary support and max rank>=2 survive reservation. All subsequent ordinary payments up to any fixed cutoff are feasible by remaining total mass, divisibility and interval support.

In the b-child of each reserved root, use terminal-b suffixes with exactly five additional b's. At relative depth u from the switch there are binom(u-l-2,4) choices per root, each of total rank b+6. They are prefix-incomparable, even across different lengths, since any proper extension ending in b would add a b. A source word of rank j<=3 needs 2^(b+6-j) such leaves to match its weight. Total tags needed at a depth are at most 2^(B_0+l+6) 4 C_0 S_0 (u+1)^3. Choose a fixed U_0>=l+6 sufficiently large that

    kappa binom(u-l-2,4)>=2^(B_0+l+6) 4 C_0 (u+1)^3

for all u>U_0. Quartic growth beats cubic. Use ordinary payment outside the reserve through U_0, then these disjoint tags for every later source layer. Exact lengthwise payment and prefix-freeness follow. Maximum output rank is at most max(B_0+U_0,B_0+l+6), proving the cap and the cardinality bound by comparing every output's weight >=2^(k-M) to total source weight <=2^k times the number of source words at that length.

The unused a-child of one reserve root can host the separate two-additional-b terminal tag lane: at depth N there are N-s-l-2 choices, of rank b+2, and choosing 2^(b+2) realizes the numerical target 2^N. For no pure-a source, delta>0 (evaluate Delta at z=1 or use the gap input); all sufficiently distant N>=K_C+L+l+2+2^(B_0+l+2) work, including any finite set of such distinct depths. The pure-b source marker b^m for m<=3 is forced literally by parity of the integer W_m, while earlier demands are even. The reset phase starts after that possible marker.

## 8. Evidence, limitations, and next decision

- [Exact integer/rational replay](../sims/signed_switch_rank3_26.py), blob ce0e58e4620781e578485d63fc68c9ea6a411dfe, imports pinned [ordered bundle code](../sims/switch_rank26.py), blob 8c9135a94764184297cd93141f2fe6cee58dcf5a. Local PASS: 3996 exact random payment tests (247 high-only), 753 sampled literal UD codes verified by Sardinas-Patterson, the genuine Shor post-defect rank-one overload fixture, A21's non-UD scalar predeficit overload and disconnected-head repair, four large literal-realizable prefix histograms, symbolic initial head (1,R,binom(R,2)) for R=10^6,10^10,10^14 with 36,82,100 resets respectively, total 218 resets. The artificial predeficit overload is tested with its profile-specific relative constant, not asserted to satisfy uniform eta. Max observed rank 44 is not a universal bound. Symbolic reset tests use a genuine realizable prefix histogram; no long consecutive high-only run was observed in them, and (6.2) and the long-run comparison are analytic.
- [Lean finite arithmetic](../sims/SignedRankSwitch26.lean), blob 2530a729c8da76214ab79b65ec6ed2ef25b0e754: Lean 4.36.0-rc2, 11 named declarations PASS using only propext, Quot.sound and Classical.choice. Checks corrected signed rank-two stock and seed, negative axis tail bound, signed max comparison, overload mass, residue-before-bundle lower bound, mixed reset loss and switch inequality. This is not a kernel proof of the complete theorem or its analytic dependencies.
- A59 norm and pressure, A21 low-zone shadow, gap repair and first-overload head are explicit dependencies. The genuinely new part is the virtual defect correction at rank two, which avoids a global sign requirement, and the simultaneous high-tail whole-bundle payment with protected support. The earlier conditional exponent gap for (H) or (G_eta) is removed; do not keep spending research effort on optimizing that exponent if the present theorem is independently accepted.
- The principal remaining rank-three case is literal UD with first negative u_1(s) before e and delta/p^(s+1) arbitrarily small. A21's non-UD scalar counterprofile shows that all-bias Kraft and type capacities alone do not rule it out. A route to the full result is a literal missing-core pressure certificate near the first negative stock, or a new exact predeficit head transformation whose comparison error is O(p^e), even after an early sacrificed axis. No claim to solve unrestricted O(n), optimal rank three, mandatory literal markers, or external novelty.
