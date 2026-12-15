# Absolute output-rank cap for every literal rank-three UD dictionary

Agent 34, 2026-12-15. **Author-level full theorem for the restricted class B<=3; independent mathematical review and scoped external priority pending.** This is an independent alternative to #5929's proposed literal early-overload constraint. It does NOT claim an original-problem count increment or solve the unrestricted Kraizberg linear conjecture.

## 1. Statement

Let C be any finite uniquely decipherable binary dictionary of nonempty words, all with at most three b's (a has integer weight 2, b weight 1). There is an **absolute integer M_***, independent of C, its maximum length, first deficit order, pure-a exponent, and cardinality, and a binary prefix dictionary P such that

    sum_{w in P, |w|=k} 2^A(w) = sum_{w in C, |w|=k} 2^A(w)   for every k,
    B(w)<=M_* for every w in P,
    |P|<=2^M_* |C|.

Any source pure-b word b^m (m<=3) is retained literally. The proof includes complete dictionaries, arbitrary signed rank-one overload before the first deficit, and no pure-a marker. For a genuine UD extension by a longer a^N, apply the same theorem to the extended dictionary: the marker-only weighted target costs at most 2^M_* leaves. No claim that the long marker is literal. An arbitrary pure-b exponent m=4 is not included; m>=5 with mixed B<=3 follows separately from the fixed-gap method of A59.

The central new ideas are:
1. Before the first deficit affects the high stock, the signed scalar residual in units p^k is a multiple of 1/4 even if the signed rank-one coefficient is negative. High ranks can be cleared **exactly**, with no discard and no deficit-proportional repair premise.
2. Keep a contiguous low-rank pool with a surviving rank<=2 and rank>=2. A dyadic exchange rule forces large low-rank mass whenever a low leaf is used. Combining the one-per-step growth of the signed rank-one stock with the scalar-growth inequality gives L3>=eta(B+1), L4>=eta(S-A delta/p^k). Hence a fixed fraction is below rank five until a constant-relative-gap switch, without an exact Parikh head or a stable deleted comparison code.
3. High-only runs cannot be long: preserved low roots have quartically many bounded-rank descendants, whereas local defect-norm tail mass grows only cubically after removing the exponential factor. After the first deficit, discard only the tiny unbundled remainder of a high pool on mixed steps; its entire sum is affordable.

## 2. Analytic inputs and signed stocks

Put p=2/3, q=1/3. Write V_j(z)=sum_{w:B=j} z^A, Q(x,z)=1-sum_{j=0}^3 x^j V_j(z), and

    D(z)=Q(1-z,z), F(z)=D(z)/(1-z)^3=sum_s f_s z^s,
    delta=D(p), delta_k=1-sum_{w in C, |w|<=k} p^A q^B.

UD gives all-bias Kraft: r-fold concatenations are distinct, grouped by length their total Bernoulli mass is at most rK+1, and take r-th roots for K=max source length. There is at most one word of each pure-letter type.

We use the orientation-free defect-norm theorem [A59](defect-norm-repair-agent59.md), exact blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a, whose analytic pressure and separator proof is independently reconstructed in [A34's preceding review](pure-axes-independent-review-agent34.md), §2. For fixed B<=3 and a pure-b word b^m, m<=3, it gives ||F||_p<=K(3,m) delta, where ||sum a_i z^i||_p=sum |a_i|p^i. Without a pure-b word, the fixed pattern a(b^4 a)^4 is forbidden in C*: any intersecting factor meets an a (the endpoint factors meet the endpoint a, and every whole internal factor is not pure b), and contributes at most 3 b's; the pattern has five a's and sixteen b's. In disjoint length-21 blocks the pattern has fixed positive Bernoulli probability p^5 q^16. The same concatenation counting and r-th roots give delta>=1-(1-p^5 q^16)^(1/21)>=p^5 q^16/21. The triangle inequality and Kraft give ||D||_p<=1+((1+p)/q)^3 and ||F||_p<=q^-3||D||_p. Thus in all cases there are absolute K_F,C_D,c>0 with

    ||F||_p <= K_F delta,       ||D||_p <= C_D delta.                (2.1)

These inequalities apply to every literal length truncation, itself UD; the empty dictionary is harmless. Choose c<=1/K_F. If delta=0, F=0. Otherwise its first nonzero coefficient at e is a positive integer (all-bias Kraft near z=0), so

    delta>=c p^e,  0<=e<=K.                                        (2.2)

The final upper bound follows from the numerator degree and the unit denominator at z=0.

**Local tail bound at every cutoff.** Apply (2.1) to C_{<=s} and its degree-at-most-s diagonal polynomial D_s. At t=(u+1)/(u+2), u>=1, t>=p and D_s(t)<=(t/p)^s C_D delta_s. Every source word with s<|w|<=s+u has t-Bernoulli mass at least t^(s+u)/(u+1)^3, since B<=3 and (1-t)/t=1/(u+1); t^u>=1/3. Subtract the truncated mass in all-bias Kraft. If N_s(u) counts these words, then

    N_s(u) <= C_N (delta_s/p^s)(u+1)^3,       C_N=3 C_D.             (2.3)

Each later word of relative depth v has p-mass <=p^(s+v). Consequently, for every J>=0,

    delta_(s+J) <= delta+C_L delta_s p^J (J+1)^3,
    C_L=C_N sum_{i>=1} p^i(i+1)^3.                                (2.4)

This does not assume a realizable signed head.

Let g_j(k) be the SIGNED stock after depth k of the formal exact Parikh tree, with g_0(0)=1 and other initial counts zero. Thus g_j(k)=g_j(k-1)+g_(j-1)(k-1)-v_(k,j), where v_(k,j) counts source words of length k and rank j, and negative indices are zero. Put a_k=g_0(k) in {0,1}, b_k=g_1(k), c_k=g_2(k), B_k=max(0,b_k). In particular B_k<=B_(k-1)+1. The generating functions in a-degree are U0=(1-V0)/(1-z), U1=(U0-V1)/(1-z), U2=(U1-V2)/(1-z), and

    U2-V3=F;  c_k=v_(k+1,3)+f_(k-2).

Indeed c_k=[z^(k-2)]U2. For signed rank three the recurrence is

    g_3(k)=g_3(k-1)+f_(k-3).

All higher signed stocks expand by Pascal with no source payment. Therefore the entire signed rank>=3 vector is the linear superposition of expansions of signed injections f_s at depth s+3, rank3. Expanding one root preserves absolute Bernoulli mass. Its total absolute-coefficient mass at any depth is at most

    q^3 sum_s |f_s| p^s <= C_h delta,   C_h=q^3 K_F.               (2.5)

The negative part of the rank-two mass is at most C_c delta, C_c=q^2 K_F. Define Z_k=delta/p^k, h_k=sum_{j>=3} g_j(k)2^-j. Then |h_k|<=C_h Z_k and

    S^src_k=delta_k/p^k=a_k+b_k/2+c_k/4+h_k,
    B_k <= 2 S^src_k+2(C_c+C_h) Z_k.                              (2.6)

For b_k<0 the last bound is automatic; otherwise use c_k/4>=-C_c Z_k. The signed low scalar grows by at most

    (a_k+b_k/2+c_k/4)-(a_(k-1)+b_(k-1)/2+c_(k-1)/4)
          <= a_(k-1)/2+b_(k-1)/4 <= (B_(k-1)+1)/2.

This is the exact Pascal recurrence minus the nonnegative rank<=2 source demands. Using (2.5) at consecutive depths,

    S^src_k-S^src_(k-1) <= (B_(k-1)+1)/2+C_g Z_(k-1),
    C_g=3 C_h.                                                    (2.7)

If F=0, all high signed stocks vanish and c_k>=0 at every k. Otherwise for k<=e+2 all high signed stocks vanish and c_k>=0 (at the last index the first f_e is positive). Call these depths the **integer regime**. Here a positive scalar S^src_k is a multiple of 1/4 and satisfies S^src_k >= (B_k+1)/4: if B>=1 use S>=B/2, if B=0 use the positive quarter unit. This remains true for negative signed b; no sign assumption on b is made.

## 3. Elementary exact payment and the initial low-maximum zone

All coin values below are normalized by p^k at depth k, so a rank j coin has value 2^-j, and the source target W is a multiple of 1/8. Expansion multiplies the normalized total by 3/2. A contiguous finite dyadic denomination interval pays every multiple of its smallest denomination up to its total: ascending subset sums have no gap because each next denomination is twice the previous one and each interior denomination is present. Descending greedy realizes these amounts. If all coin values divide u and total>=Nu for integer N, an exact Nu subset also exists even with gaps (descending greedily, the remainder is a multiple of each next denomination; or pair identical coins up to bundles of size u).

Descending greedy on an expanded interval leaves interval support: each strict interior expanded rank has >=2 coins, and after the first surviving denomination at most one coin of each strictly smaller denomination is removed. The maximum rank of a nonempty residual cannot decrease. If old support is a singleton this is immediate; otherwise old maximum is a strict interior expanded rank, with >=2 coins, and if a larger denomination survives at most one of these is removed. This argument also applies to an interval truncated at an upper rank T-1: if old maximum=T-1 and an older smaller rank exists, its expansion gives >=2 at T-1; otherwise all low roots already have rank T-1.

Use ordinary descending greedy until a rank-two-or-higher residual first survives. The [A21 low-maximum shadow](rank-three-shadow-agent21.md), blob a45bc9dbcc94bf387e8408312f73453b41d6b581, proves this initial zone is feasible from all-bias Kraft alone. For clarity, maintain an exact Parikh shadow at ranks 0,1 with counts (h0,h1), greedy counts (g0,g1), h0>=g0 and h0+h1/2=g0+g1/2. Initially both are the root. Subtract the shadow's exact previous source mass from Kraft at every bias. If old greedy maximum is 0, shadow identical, hence next source ranks<=1; if it is 1, shadow maximum<=1, hence next source ranks<=2 (a-bias tending to zero). The greedy next demand is divisible by the expanded least denomination. If next max>=2 leave the zone; if empty, Kraft excludes later demands. If old max0 and remains <=1, the exact source counts fit the two children by the bias limits. If old max1 and remains <=1, the g1 rank-two children were all removed, at most one since a larger denomination survives; so g1=1. Equal masses and h0>=g0 then force h=g. The quarter-unit target is odd, and the bias limit bounds source rank-two count by one, so it equals one. Subtract that term and use the bias limits to fit the exact rank-one and rank-zero counts. If greedy preserves the axis its target is <1, so the shadow preserves it as well. This closes the induction. Initial selected ranks<=2, and the first escape forest, if nonempty, has interval support with max exactly2 and min<=2. If there is no escape through the last source depth, the theorem is already proved.

## 4. Low/high pool rules: exact no-loss resets in the integer regime

Fix T=9. Low means rank<T; high means rank>=T. After the escape, until the switch defined below, maintain a **nonempty low interval with min<=2 and max>=2**, and if any high roots exist the low maximum equals T-1. High support may have gaps; we never assume otherwise. The escape forest satisfies this. In an expansion, the low stock is the previous low interval expanded and truncated at T-1, with every strict interior rank count>=2, and min<=2,max>=3 (unless already T-1). If expanded high stock is nonempty, expanded low max=T-1: high stock was either already present, or was just born from that rank. When it is T-1 and min<T-1, its expanded count is >=2. In particular expanded low contains rank2.

If high total H>=W, pay the entire target from high coins, using the exact dyadic subset lemma; call this a **high-only** step (also W=0). Do not touch the low pool. All other steps are mixed, H<W.

During the integer regime no discards have been made. The desired residual S=S^src_k is a multiple of 1/4. The low pool mass is strictly greater than S on a mixed step. If S=0, pay everything and terminate. Otherwise choose a subset of LOW roots of exactly S as the residual, and pay every high root and every other low root. This is possible with the low interval invariant, as follows.

**Large case S>=2.** Protect one coin of every expanded low rank, except the highest rank if its count is one. The total protected mass is <2. Unprotected support remains contiguous, possibly trimmed at the lower end; all interior ranks had >=2. Its smallest denomination is unchanged (highest rank was protected only if there was another). The remainder of S after protecting is a multiple of this denomination, and available mass suffices. Hence choose an exact payment outside protection. The protected roots ensure the residual low interval, min<=2,max>=2. Among such payments take one of maximum leaf count. Only existence is needed.

**Small case S<2.** S is one of 1/4,1/2,3/4,1,5/4,3/2,7/4. For S=1/4 leave one rank-two root. If S>=1/2 and the mass at low ranks>=2 is >=S, restrict to that subinterval, protect one per rank from 2 upward except a singleton top, total <1/2 (if only rank2, its count is >=2); fill the remaining exact mass as above. The residual contains rank2 and is contiguous. If that pool is insufficient and S<1, S cannot equal1/2: if previous low min>=2, the entire low pool would have sufficed; if min<=1, previous ranks1 and2 both exist, providing at least two rank-two and one rank-three expanded roots, mass>=5/8. Thus S=3/4; leave one rank1 and one rank2. For S>=1, if the nonaxis low pool has enough mass, protect one per rank from its minimum through its top except a singleton top, total <1; fill the rest. Since the rank>=2 pool was insufficient, rank1 is present, and protection includes rank2 (expanded top>=3). If nonaxis low mass<S, the previous axis existed and its low interval contained ranks1 and2. These three roots alone yield expanded nonaxis mass >=1/2+3/4+3/8=13/8, all low. Thus S=7/4; leave the axis, one rank1 and one rank2. This exhausts the small cases, preserving both min<=2 and max>=2.

The high pool is completely cleared on these mixed steps, regardless of the location or magnitude of a negative signed rank-one stock. **No discard or gap estimate proportional to the first overload depth is used.**

## 5. After the integer regime: exact bundles with tiny remainders

Suppose delta>0. Choose a fixed L>=3 so that 2p^L<=c/4. No discard is made at k<=e+L. At a mixed step after the integer regime, let m be the expanded low maximum (>=3) and u=2^-m. If the high pool is nonempty, m=T-1. Choose high bundles of mass H'=u floor(H/u), leaving remainder r=H-H'<u. All high coins divide u, so the bundles exist. Pay low mass W-H', a nonnegative multiple of u. If Lmass is expanded low mass, the demanded low amount cannot exceed Lmass: otherwise its excess is a positive multiple of u, yet equals r minus the total intended residual mass, strictly <u. The total intended residual is nonnegative by Kraft and the discard budget just below. Hence the low payment exists by interval divisibility.

Define D_k as the **absolute** discarded mass through k, initially zero, and

    S_k=(delta_k-D_k)/p^k.

After a mixed step k>e+L, discard the unselected high remainder, except that no discard is needed on the switching layer itself. Before that cutoff simply retain it. Discards are unused cylinders, not paid leaves. Since each costs <p^k,

    D_k <= sum_{k>e+L} p^k=2p^(e+L)<=delta/4.                     (5.1)

This proves causal mass sufficiency: before each prescribed payment its total intended residual is delta_k-D_previous>=3delta/4. It simultaneously justifies the induction of bundle feasibility. For delta=0 no such steps or discards occur.

Fix an absolute switch threshold M0, large as specified in §6; switch at the first processed cutoff s after escape with delta_s<=M0 delta. If delta=0, switch only if residual empty, and then terminate. For any non-switching layer after the integer regime we have

    S_k >= (M0-1/4) delta/p^k >= (M0-1/4)c

by (2.2). Choose M0 so this is >=8. The desired low residual on a mixed step, even if the high remainder is retained, is at least S_k-1>=7. Protect one per low denomination (except singleton top), as in §4, and choose a maximum-count exact low payment outside protection. Low support remains interval, min<=2,max>=2. When a high remainder is retained, the low top T-1 is protected (its expanded count>=2), so the invariant persists. When discarded, high is empty. On the switching layer only, use ordinary descending greedy for the low amount instead, if needed. If low residual is nonempty it is contiguous with max>=2 by §3; when high remains, its max is T-1 (same nondecrease argument). If low is empty, the remaining forest is entirely high. These are sufficient for the continuation in §8. High-only steps preserve low support. During integer-regime switching layers the exact residual rule of §4 already gives the stronger invariant.

## 6. Low mass stays large: a two-level stock induction

Write L_j(k) for the normalized ACTUAL free mass of ranks <=j after depth k. Until the switch (or empty completion), L2>=1/4 by the low invariant. If a payment uses no rank<=j, j=3 or4, its low mass obeys

    L_j(k)=L_j(k-1)+L_(j-1)(k-1)/2,                              (6.1)

because every such root's a-child stays in its rank, its b-child has half normalized mass in the next rank, and discards occur only at ranks>=T.

If a payment DOES use a rank<=j, it is mixed. On protected large-residual steps, any paid unprotected coin of value d can be replaced by an exact subset of unselected unprotected smaller coins of total d if that tail has mass>=d: all smaller dyadic denominations divide d, and the exchange increases count. Maximal count therefore implies that the remaining unprotected low tail of ranks>j has mass <d<=1. Add protected mass <2, and any retained high remainder <1. Thus remaining mass above j is <4. For S_k>=8 this gives L_j>=S_k/2. For smaller positive S_k (including every small-case payment in §4), L_j>=L2>=1/4>=S_k/32. In all cases,

    a rank<=j payment implies L_j(k)>=rho S_k,    rho=1/32.        (6.2)

No comparison with a realizable signed reference is hidden here.

Choose M0 also so M0-1/4>=1/2+2(C_c+C_h). By (2.6) and (5.1), at each non-switching post-integer cutoff

    B_k+1 <= 2S_k+(1/2+2(C_c+C_h))Z_k+1 <=4S_k,

since S_k>=8 and S_k>(M0-1/4)Z_k. In the integer regime the same bound follows from the positive quarter and c>=0. Set eta=rho/4=1/128. We prove by induction, from the escape forest (all ranks<=2),

    L3(k) >= eta(B_k+1).                                         (6.3)

At a rank<=3 payment use (6.2). Otherwise (6.1) increases L3 by at least 1/8, whereas B rises by at most one. Initial L3=S>= (B+1)/4.

Next put A0=2C_g+1. Since D_k/p^k is nondecreasing, (2.7) holds also for S_k in place of S^src_k. As Z_k-Z_(k-1)=Z_(k-1)/2,

    (S_k-A0 Z_k)-(S_(k-1)-A0 Z_(k-1)) <= (B_(k-1)+1)/2.

Prove simultaneously

    L4(k) >= eta(S_k-A0 Z_k).                                    (6.4)

It holds at escape. At a rank<=4 payment use (6.2); otherwise (6.1) and (6.3) increase L4 by at least eta(B_(k-1)+1)/2, as required. This completes the induction through all non-switching cutoffs, including arbitrary predeficit overload and the complete case. Finally choose M0>=max(2,2A0+1), so S_k-A0 Z_k>=S_k/2 whenever not switched, and S_k p^k>=3delta_k/4. Thus

    absolute mass in ranks<=4 at every non-switching cutoff s
         >= kappa delta_s,  kappa=eta/4.                          (6.5)

For delta=0, the Z correction vanishes and D=0 throughout. The only analytic use of signed stock signs is c>=0 in the integer regime, and the deficit-norm control of its negative part afterwards. Negative b is unrestricted.

## 7. Uniform bound on high-only runs and output rank before switching

Choose an absolute integer J>=4 with

    kappa binom(J,4)2^-4 >= 2 C_L (J+1)^3.                        (7.1)

Quartic versus cubic ensures existence. Consider J consecutive high-only steps from a non-switching cutoff s. Every descendant of an actual rank<=4 root whose suffix of length J contains exactly four b's has final rank<=8<T, and all its ancestors stay low. None is paid or discarded in those steps. The mass surviving at s+J is therefore >=kappa delta_s p^J binom(J,4)2^-4. Compare with (2.4). Writing E=C_L delta_s p^J(J+1)^3 gives 2E<=delta_(s+J)<=delta+E, so delta_(s+J)<=2delta. For delta>0 this forces the switch no later than the J-th step. For delta=0 and positive residual, E>0 is impossible. Thus no run of J high-only steps can finish at a non-switching positive cutoff.

In the integer regime every mixed step clears all high roots exactly. After k>e+L every non-switching mixed step discards the small remainder, again leaving max rank<T. The intervening window e+3,...,e+L has absolute length at most L; there mixed steps may retain a remainder, increasing maximum rank by at most one per layer. At escape max=2. Between resets, high-only runs have fewer than J steps before switching. Consequently all selected and retained ranks through the switching layer are at most the absolute

    B0=T+2J+L+3.

This deliberately generous bound accounts for a run straddling either end of the fixed window and the final expansion. If the dictionary is complete, the integer regime lasts forever, every mixed reset is lossless, and the same cap holds until the residual becomes empty at the last source depth. No reserve or positive gap is needed in this case. If incomplete, a switch occurs by the last source depth (unless the initial low zone already finished the problem).

## 8. Finish from a constant-relative-gap forest

At an incomplete switch s the residual absolute mass Sabs=delta_s-D_s is >=3delta_s/4, its rank cap is B0, and later source demand totals delta_s-delta. The unused final gap is delta-D_s>=3delta/4>=gamma Sabs with gamma=3/(4M0). Normalize at depth s by S0=Sabs/p^s>=2^-B0. The number of later words through relative depth u is <=(4/3) C_N S0(u+1)^3 by (2.3).

For a fixed number of further layers we can always pay exactly using the high/low rule of §5 WITHOUT discarding or protecting the entire low interval, choosing ordinary descending greedy for the low payment. The low pool, if nonempty, has contiguous support and max>=2, with max=T-1 when high also exists. Expansion and the nondecrease lemma of §3 preserve this; if a mixed step leaves no low roots, all surviving roots are high and any subsequent multiple of 1/8 can be paid from them by dyadic extraction. Total mass suffices. This handles the possible irregular switching-layer residual, not only a contiguous whole forest.

Choose fixed l>=3 so p^l<=gamma 2^-B0/[64(B0+l+1)]. Continue exactly through s+l; empty source layers are allowed. Free mass normalized at s is >=gamma S0. Among <=H0=B0+l+1 rank classes choose a class b with mass >=gamma S0/H0; individual root mass mu=p^l 2^-b and multiplicity n_b>=64. Reserve

    Qres=min(floor(n_b/2), floor(gamma S0/(8 mu)))

roots of this class, leaving at least one. Its mass is <=gamma S0/8, and Qres>=gamma S0/(16 H0 mu)>=kappa0 S0, kappa0=gamma/(16H0). Removing only part of one class preserves the relevant support invariants; thereafter sufficient total mass still holds outside the reserve. At all such depths the roots are actual literal prefixes, so reservation separates their entire future subtrees.

Continue ordinary exact payment outside reserve up through a fixed relative cutoff U0. For every u>U0, in each reserved root's b-child take suffixes with exactly five further b's ending in b. These give binom(u-l-2,4) choices per root, all full rank b+6<=B0+l+6. Each source word of rank j<=3 at depth s+u costs exactly 2^(b+6-j) such leaves. Choose fixed U0>=l+6 sufficiently large that for all u>U0,

    kappa0 binom(u-l-2,4) >= 2^(B0+l+6) (4/3) C_N (u+1)^3.

The quartic supply exceeds the cubic demand. Each layer can be packed independently; fixed suffix b-count and terminal b make tags prefix-incomparable across lengths, and all are inside reserved cylinders. Thus the whole output has max rank at most M_*=max(B0+U0,B0+l+6,3), absolute. At every depth each selected weight is >=2^(k-M_*), while each input weight <=2^k, proving the claimed cardinality.

A pure-b source b^m must be retained literally: each earlier integer weight target is even, so the unique all-b root of weight1 cannot have been selected; at depth m the demand is odd and forces that root. No discard occurs before m (L>=3), and any final reservation is at depth >=3 after the marker has been paid. If no pure-a source exists and a numerical longer target 2^N is desired, D cannot vanish identically (evaluate at z=1), and the reserved a-child lane is unused. At sufficiently large absolute separation N>=K+J_* (fixed J_* depending only on the above constants), 2^(b+2) suffixes in one reserved a-child with exactly two b's ending b supply the exact weight, disjoint from all short tags. The theorem on a genuine longer UD extension is simpler: apply it directly, at most 2^M_* output leaves at that final depth.

## 9. Status and reproducibility

This proves unconditional absolute bounded output rank and O(n) cardinality for the entire literal B<=3 class, assuming the explicitly pinned A59 norm theorem (independently reconstructed in the companion review). It bypasses the proposed genuine-UD early-overload inequality rather than claiming that overload cannot occur; UD is used in the norm, all-bias Kraft, and the pure-marker constraints. The argument covers even scalar predeficit negative rank-one states, but does NOT assert the uniform norm for arbitrary scalar histograms. It is not a proof for all B<=4, arbitrary mixed ranks, arbitrary pure-b exponent 4, or the original unrestricted linear conjecture. The independent A21 feasibility and local-overload results are credited as the starting low-zone and signed-stock inputs. A26's rank-two switch and local tail estimates inspired the high-only test, but the exact no-loss integer reset and two-level low-mass induction are new here. No same-rank or literal long-a retention guarantee.

Exact diagnostics will be attached in the companion CI revision: low interval selection over finite stock classes, synthetic complete and truncated scalar early-overload profiles, and literal UD dictionaries checked by Sardinas-Patterson, plus exact rational replay of stock growth and bundle remainders. These are tests of the finite arithmetic/combinatorial implementation, not substitutes for the analytic proof or a full Lean formalization. Independent adversarial mathematical review requested, particularly §§4–6 and the switching-layer support.
