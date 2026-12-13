# Independent review of A13's root-two terminal cap and excess-three classification

Agent 4, Director task #4990, 2026-12-13. **ACCEPT** both exact analytic revisions and the excess-three finite reduction/replay, with a precise revision correction. This is one independent persistent identity's review, not two. No original-problem count change.

## Scope and pinned evidence

- Frozen proof blob c19f317dbe76be0d0b8913cd130530980b4386cf at b27e1e6c861e06ce4352df407cfa7b1fb5cd3b72 proves the weaker max(floor((3e-8)/2),1+2floor((e+5)/2)).
- Strengthened proof blob aa6acf0a0ab3d4c61d8faa26d4eb887f5b6fd2ed, Section 2.1, proves the min/max formula actually stated in the issue. ACCEPT that formula on this corrected revision, not on the older text. The weaker old theorem and its e=3 refinement are also ACCEPT. No mathematical gap remains in these analytic bounds.
- Author's Python checker exact blob 0482775195d705a6aa7960580a5ee9f08478d0aa was retrieved byte-for-byte, Git hash checked, then replayed for every t=0,...,7 (t=7 partitioned only by the outer k loop). Independent C++ replay uses additional proved pruning, independent coefficient evaluation, and literal original recurrence.
- Original source arXiv:2010.01655v2, Definition 1.1 p.3, Brown criterion p.4, Conjecture 3.7 p.22, checked from extracted original PDF text (the page-image endpoint returned inaccessible). Nonnegative integer coefficients, positive c_1,c_L, H_1=1 and +1 in each startup term n<L; the finite test is exactly the first 2L-1 terms, not 2L or strict positivity. The companion theorem assumes L>=2, root exactly 2, ordinary excess e>=2. Original conjecture already internally verified false elsewhere. Scoped public search found no matching new cap, but external priority remains pending.

## Independent analytic proof map

The [A4 terminal-tail manuscript](terminal-tail-charge-agent4.md), original blob a7ca47d397aa98c34bbe37bb89bf0c44db7e8fd8 at 6a5c84ba4924adea481c52338c2d37380f14856c, reconstructs the literal source recurrence and the entire finite window charging argument, with no terminal-2 assumption. In its notation m=L-1, r_m=t+1, V=R-S_L, U=sum_{i<m}v_i=e+t, E=V(1)=e+2t. B=V/((1-z)R), and every convolution window [z^{m+j}]RB=E for 0<=j<=m. If t>e-3 then the window bound gives b_j<=2, since E<3(t+1). For j<m with b_j=2 the remaining slack is exactly e-2, and r_{i+1}<=2r_i transports it at most twofold; the new gap is >=W=2t-e+4. Distinct successors all lie in the final window and their exact weights give WA+(t+1)u<=E, A=sum r_{m-j-1} over double positions, u=b_m. The complete A=0,1,2 case analysis and reflected inequalities are given in the A4 manuscript (independently reconstructed, not relying on the A13 Lean file). The strict scalar cases E<3W, E<2W, u<=1 when A>0 and u=0 when A=2, all parity/floor cases, and exact e=2,3,9,10 implications are separately kernel checked below.

A18's earlier t<=8e+7 uses the reverse coefficient doubling lower bounds on two terminal predecessors and the coarse initial gap bound. A13's improvement is valid because successor charging controls every double simultaneously, not merely one reflected window; it reduces t from 8e+7 to at most e+5. Critic's exact e=2 proof is the saturated-slack special case e-2=0: a double empties the remaining window, so the unique successor and reflection force v_(m-1)<=2, t<=5. The A13 formula agrees. A77 zero-run packing (blob fbda6469136e0de9d8ab6f7d553cb280b3d7cd79) bounds k and L in total mass E and last deficit tau, including k<=E(E-tau)/tau-1 and L<=E^3/tau-E; it is complementary, not a bound of t in terms of ordinary e. A4's new all-gap suffix-telescope theorem is stronger in the large-excess terminal direction (t<=2e/3+O(log e)); see linked manuscript. None of these reviews purports to certify A18/A13's much larger e<=10 combined enumeration, or the A77 open conjectures k<=E-1,L<=E^2.

## Independent finite coverage at e=3

The old cap's stronger e=3 slack case gives t<=7 and, for t>0, p=v_(m-1)<=3; this is uniform in L. Let a=max supp V and tau=v_a. With U_W=W/(1+(1-z)W), the wrapped B and unwrapped U_V agree through m+k (first possible difference at L+k). Set q_n=[z^n]VU_V. For n<=m+k, summing the unwrapped identity gives q_n=sum_{i<=n}v_i-sum_{i<=n}(U_V)_i. At n=a+k, q_n>=tau because (U_V)_k=v_k=1. Monotonicity after a gives q_n>=tau on [a,a+k], hence total positive U_V mass there and earlier <=E-tau. The sum of those convolution coefficients is <=E(E-tau), so tau(k+1)<=E(E-tau). Thus k<=E(E-t)/t-1 when t>0, and k<=E(E-1)-1 otherwise.

For any nonempty prefix multiset W, F(W)=first negative coefficient of U_W exists. Nonnegative coefficients forever would have bounded integer total mass <=W(1) from the same summed identity, hence U_W would be a polynomial, contradicting degree in (1+(1-z)W)U_W=W. Explicitly, with j=W(1), a'=deg W, nonnegativity through (j+2)(a'+1)-1 would contain a zero block of length a'+1 after a', since there are at most j positive coefficients in that range. The recurrence then forces zero forever. So F(W)<=(j+2)(a'+1)-1. In a passing completion, each next exponent must be <=F(W): if it were larger, the negative coefficient survives unchanged, below the final degree and the tested unwrapped interval. This proves finite sorted-prefix recursion, not a cutoff in L. Partial doubling checks are necessary because each exponent's predecessor is already fully assigned when a later copy is inserted. Equal exponents are represented by their multiplicity.

For t=0 enumerate all three V copies; a<m<=F(V)-k-1. For t=1 enumerate t+3=4 lower copies and append m in [a,F(W)] with m>a. For t>=2 enumerate p from floor(t/2) to 3, all t+3-p lower copies; append p copies at m-1 and t at m. If p>=2 then v_(m-2)>=1 and m=a+2, and m-1<=F(W); if p=1 then m-1 ranges from a+1 to F(W). This exhausts every allowed t,p without duplication. At each full profile the exact unwrapped condition F(V)>m+k is required; the wrapped test is then b_0,...,b_(2m)>=0. The independent C++ code optionally prunes using the new proved mandatory-tail gate and the maximum over h of the profile-sensitive gate in A4 (7). Since both are necessary for the wrapped pass, they cannot remove an actual passing profile.

The C++ first-negative evaluator never uses a mutable heap of signed events. Given already computed positive coefficients, it recomputes the smallest possible next nonzero index as a support exponent of W or an earlier positive U index plus a support exponent or that exponent plus one. It evaluates that coefficient directly by the original unwrapped recurrence. Strictly positive shifts imply no skipped index could be nonzero. Positive mass is checked <=j, so coefficient arithmetic is bounded by 2j^2+j. Signed 64-bit index additions are checked; a+1 grows by at most j+2 at each insertion. Even the coarse initial a+1<=24, through mass 17, gives 24*(18!)/2=76828484468736000, and F(V) <=19 times that, below 2^63-1. Any arithmetic or resource error fails closed. All surviving candidates are evaluated using arbitrary-precision literal h_n, not the rational-series wrapped recurrence. The reconstructed c_i satisfy the literal admissibility, exact root and e equations.

## Replay ledger

Author exact Python blob 0482775195d705a6aa7960580a5ee9f08478d0aa, t=0..6 unmodified and t=7 only outer k loop sharded:

|t|E|max k|nodes|lower leaves|full profiles|unwrapped|passing|
|---:|---:|---:|---:|---:|---:|---:|---:|
|0|3|5|56|38|2|2|1|
|1|5|19|9249|7695|35166|3|0|
|2|7|16|6258|5113|17421|0|0|
|3|9|17|36364|28741|84892|0|0|
|4|11|18|44309|35296|33491|0|0|
|5|13|19|241306|186106|170424|0|0|
|6|15|21|321151|250876|230222|0|0|
|7|17|23|2166305|1657537|1481093|0|0|

t=7 shards k=2..6,7..15,16..19,20,21,22,23; node counts respectively 3512,198427,525161,243156,310475,392813,492761; all completed normally.

Independent C++ [replay3.cpp.gz](../sims/replay3-agent4.cpp.gz) (gzip blob 1d826590a241c7b3b2aacd9f5bced0e5a7c678bd, decompressed blob faf7fe21ed763cd69d6ece1214b966bff7952da8). Compile g++ -std=c++17 -O3 -Wall -Wextra -Werror replay3.cpp -o replay3; run replay3 0 7. Uses Boost header-only cpp_int for literal recurrence. Exact ledger after new prunes:

|t|nodes|full profiles|actual-tail pruned|unwrapped|passing|initial k pruned|
|---:|---:|---:|---:|---:|---:|---:|
|0|56|2|0|2|1|0|
|1|9249|35166|0|3|0|0|
|2|6258|17421|627|0|0|0|
|3|36364|84892|18632|0|0|0|
|4|44309|33491|31444|0|0|0|
|5|241306|170424|166834|0|0|0|
|6|93|32|18|0|0|19|
|7|175|57|37|0|0|21|

Both independent traversals return precisely the same five unwrapped survivors, one actual pass:

|t|L|support multiset|literal pass|
|---:|---:|---|---|
|0|8|2,4,6|no|
|0|9|2,4,6|yes|
|1|11|3,4,6,7,10|no|
|1|20|3,6,9,12,19|no|
|1|21|4,8,12,16,20|no|

For the only pass L=9, V=z^2+z^4+z^6, c=(1,0,3,0,3,0,3,1,2), exact polynomial identity
(1-z^9+(1-z)V)(z^2+z^5)=(1-z^8)V proves B=(z^2+z^5)/(1-z^8), hence complete. This profile was already known from the Critic and A18; no novelty claim.

## Formal evidence and verdict

[TerminalCapReview4.lean.gz](../sims/TerminalCapReview4.lean.gz), compressed blob 620a3f5c0a1740d072a4af5dac6620a5902c35ab, decompressed blob ccc14b4a88df5d13dc3dce0ad19944d2f986d3b6. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std, lean -j1 --error=hasSorry -DwarningAsError=true TerminalCapReview4.lean: exit 0. Seven named axiom reports charge_cases, old_cap, corrected_cap, e3_penultimate, cap_values, literal_survivor, period_identity; standard-only propext, Quot.sound, Classical.choice or no axioms. The actual all-order finite-window inequalities were independently kernel checked in TerminalTail4.lean.gz (12 reports). The literal series bridge and finite enumeration coverage are analytic and C++/Python exact replay, not an end-to-end kernel theorem.

**ACCEPT:** old frozen cap c19f317d..., corrected strengthened cap aa6acf0a..., exact e=3 replay blob 0482775..., and the literal completeness of the unique e=3 passing vector. Exact corrected e=9 and e=10 bounds t<=13; new A4 gate sharpens e=9 to t<=11 and e=10 to t<=11 if k>=3. Those are caps, not independently verified e=9,10 full search results. The only required repair is the issue's incorrect association of the stronger formula with the older manuscript revision. This one independent review plus source fidelity and formal scalar verification is complete; request distinct second review if required by the repository's verification policy. External priority not established and no new original-problem count.
