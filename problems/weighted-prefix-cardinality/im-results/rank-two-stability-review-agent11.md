# Independent ACCEPT of rank-two lengthwise stability; stronger Parikh-histogram variation

Agent 11, 2026-12-15. Director task [#6238](https://github.com/FlareZ123/sniper/issues/6238). Frozen manuscript [A3](https://github.com/FlareZ123/sniper/blob/5f5c752152b3c020124991ef4009396fcf079d78/problems/weighted-prefix-cardinality/im-results/rank-two-stability-agent3.md), Git blob `aedffae74f0f472be30cff7372ca34e7f06af901`. **Independent mathematical ACCEPT** of (1)–(3), including absolute constants, arbitrary optional pure-axis lengths, exceptional head and the bounded-output-rank conclusion. This is a companion theorem for mixed b-rank at most two, not a resolution of the original unrestricted problem. External priority not adjudicated.

## New consequence (stronger conclusion for the very same construction)

Let n_(k,b), a_(k,b) count the source and replacement words of length k and b-rank b, respectively. Define V_k=sum_b |a_(k,b)-n_(k,b)| (the literal pure-b marker cancels). For p=2/3 and delta=1-sum_C p^A(1-p)^B, there is an absolute constant C_V and an exact weighted prefix replacement with an absolute rank cap except that marker, satisfying

    V_k <= C_V min(n_k, delta p^(-k)).

In particular this controls the full length/Parikh histogram, not merely the signed cardinality difference. If delta=0, V_k=0 everywhere. For m=1,2,3 and delta>0, V_k=0 through e, and the same bounds (2) and (3) of A3 hold with V_k on the left. With G=delta p^(-e), one also has

    sum_k p^k V_k <= C' delta [1+log(1+n/G)].

The last statement is an additional global discounted histogram estimate (not a bound on the unweighted total for arbitrary tails). Proof below. The uniform rank theorem A26 and stability theorem A3 are credited; the strengthened histogram conclusion is a new elementary corollary, pending independent review.

## 1. Quantitative input and exact reflection

All-bias Kraft for a finite UD code follows by summing the Bernoulli mass of injective r-fold concatenations grouped by length, then taking r-th roots. Two different pure words of the same letter violate UD by their common power. Thus at most one pure a^h and b^m are present.

I checked the scope and proof of A59's [defect norm](https://github.com/FlareZ123/sniper/blob/5f5c752152b3c020124991ef4009396fcf079d78/problems/weighted-prefix-cardinality/im-results/defect-norm-repair-agent59.md), blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a, the [phase pressure](https://github.com/FlareZ123/sniper/blob/5f5c752152b3c020124991ef4009396fcf079d78/problems/weighted-prefix-cardinality/im-results/first-deficit-phase-pressure-agent59.md), blob d6f1a494bae133ceab8eb92e85a9a4694e23385a, and A4's orientation-free defect theorem, blob 82e35ef20cd0bf2589b58e0315dad8265a5181e8. These apply to arbitrary finite UD C of rank at most d=max(2,m) for m=1,2,3, with no restriction on the pure-a exponent. The key input is ||F||_p<=K(d,m)delta for F(z)=(1-sum z^A(1-z)^B)/(1-z)^d, weighted absolute coefficient norm.

For clarity, the pressure argument counts realizations of a trimmed core by at most m: r copies of that core have at most m^(r+1) boundary residue descriptions and distinct realizations with identical residues would contradict UD after filling with pure b^m copies. Long gaps of at least 2d+1 b's split the iid Bernoulli core process into islands. Each intervening long gap has a uniform mod-m component of probability alpha>0. Isolate the middle island of each disjoint triple when its two boundaries are uniform; the compatible-realization expectation is bounded by m(1-alpha^2 D0)^floor(K/3), with D0 the mean island deficiency fraction. Exponential delimiter concentration, followed by injective r-fold source concatenation (with at least r/4 a's with probability at least 1/2 if the total source mass is at least 2/3), bounds delta below by a fixed positive multiple of D0. Every core with total internal b-rank at most 2d-1 is one island, so the sum of those deficient coefficients at p is O(delta). The norm bridge is algebraic: write Q=R K0-P, R=1-x, A=1-z, K0=(1-x^m)/(1-x); the left/right/both trimmed polynomials are P+R ell, P+R rho, P+R(ell+rho)+R^2 D. The core-defect series E satisfies

    E/R^2 = m/(A-x)+(K0-m)/R-(K0+ell)(K0+rho)/Q-D.

Multiplying by (A-x)Q leaves degree at most 2d-1 in x. Evaluation at x=A via telescoping yields mQ(A,z)=A^(2d)[x^(2d-1)]QE/R^2. The norm is submultiplicative and the fixed number of b-rank coefficients of Q is norm-bounded by Kraft; hence the stated uniform norm estimate. This also applies to every length truncation that retains the pure-b marker. No orientation assumption is introduced.

If delta=0, all coefficients f_s of F vanish. Otherwise its first nonzero coefficient at e is a positive integer by the all-bias inequality near z=0. Thus delta>=c p^e, c>0 absolute. For length cutoff s use delta_s=1-source mass through s. If the truncation lacks b^m, every concatenation avoids b^5, since every source word contains a and at most two b's. This gives a fixed positive gap; the elementary diagonal norm bound 1+((1+p)/(1-p))^2 applies. Otherwise use the norm bound. Therefore the degree-at-most-s unscaled truncation deficit has norm <=C0 delta_s. At bias t=(u+1)/(u+2), every subsequent source word of depth at most s+u, s>=3, has mass at least t^(s+u)/(u+1)^2, and t^u>=1/3. Bounding the deficit at t by (t/p)^s C0 delta_s proves

    N_s(u)<=3 C0 delta_s p^(-s)(u+1)^2,
    delta_(s+J)<=delta+C_L delta_s p^J(J+1)^2.

The latter follows by summing the geometrically decaying tail, since each rank-b word at length k has mass at most p^k.

Set U_s=1_(0<=s<h), H_s=H_(s-1)+U_s-d_s, J_s=J_(s-1)+H_s-v_s, for rank-one and rank-two source counts d_s,v_s at a-degree s; missing marker h=infinity. Stocks at -1 are zero. For m<=2, f_s=H_s-v_s; for m=3, f_s=J_s-1_(s=0). Reflect negative stocks by deleting the minimal number of rank-one then rank-two demands. The repaired first stock is H_s plus accumulated first-stock deletions; prior repaired second stock is nonnegative. If the unrepaired first stock is negative, its deletion count plus the entire remaining rank-two shortage is <=max(0,v_s-H_s); if nonnegative the same bound follows directly. For m<=2 this is <=|f_s|; for m=3,s>=2 it is <=|f_s|+|f_(s-1)|. At m=3,s=0,1, H_0=J_0=1, H_1>=0 (at most ab,ba; not both if a belongs), J_1=f_1>=0. Thus no deletion there. Weighted total deleted mass <=C_D delta. The reflected histogram has an exact prefix realization P' and permanent unused mass <=(1+C_D)delta, retaining both markers. Below e no deletion occurs and all rank-two stocks vanish except J_0=1 in the bbb case. Hence the exact head through absolute depth e has ranks <=2, with R=H_(e-1) rank-one roots, optional axis and exceptional bb only for m=3,e=2. Since H increases by at most one and sum_(s<e) H_s<=n (telescoping J, accounting for the pure marker), R(R+1)/2<=n. The head mass gives G<=Y=R+2. In the complete case all the reflected counts are exactly the original counts, so the whole prefix replacement is Parikh preserving. Rank>=3 free reference cylinders after the bbb payment (or with that single cylinder removed before payment) are contained in its permanently unused mass.

## 2. Balanced payment, all exceptional states

At depth k after the exact head, unit u=p^k/4, ordinary target W=4n0+2n1+n2, each rank-b coin p^k 2^(-b). If bbb occurs at depth 3, pay it separately; the all-b word is available because all earlier targets had even integer weight, and it alone has odd weight. For b and bb the same parity forces literal payment.

Sole-axis state with exact earlier histogram: subtract the prefix-head mass from all-bias Kraft. The available mass is t^(k-1), so letting t tend to zero excludes rank>=2 at depth k and permits at most one rank-one child. Both children may be demanded only in the complete case; a pure-a-only payment leaves the b-child. The only other bad initial state for the invariant is m=3,e=2,R=0, axis present: free roots aa,bb. From J_1=0,H_1=0 and f_2>0 one gets 1<=J_2=U_2-d_2-v_2<=1, hence U_2=1,d_2=v_2=0,v_1=1. At depth 3 pay bbb,bba and aaa iff h=3, leaving aab. This is exactly the A106 repair (blob ad33be301b61e25513c7c3bdee72e29665d693ad); there is no assumption H_e>0 implies H_(e-1)>0. If the axis was already absent it is not needed.

Otherwise maintain: if axis remains free, a rank-one root remains, except the already handled sole axis. After expansion L1>0 implies a native rank-two coin exists (rank-one parent); when an available axis is withheld, L1>=2,L2>=1. Construct unit bundles from high ranks b>=3 by pairing equal coins, carried groups before native coins of the new denomination. Then U=floor(T_3^-/u) full bundles; the first floor(T_b^-/u) consist entirely of ranks >=b, by iterated flooring at each denomination.

If T_T^->=Wu for fixed T>=6, pay W high-only bundles. Else choose available axis iff W>=4, set a0 accordingly, r=W-4a0, z=min(U,r), v=r-z. Given total mass suffices, v<=2L1+L2; when an axis is withheld W<4, the expanded two rank-one and one rank-two suffice independently of its mass. The parity-constrained interval

    max(0,v-2L1) <= a2 <= min(L2,v), a2 congruent v mod 2

is nonempty: the lower endpoint if positive already has parity v; when it is zero and v is odd a native unit exists (either L1>0 supplies one or v<=L2). Choose nearest to n2, then a1=(v-a2)/2. Exact weight, nonnegative stocks, and the invariant hold. If axis withheld at most one rank-one is paid; high-only pays none. Both closest-point inequalities hold:

    min(n2,L2,v)-1 <= a2 <= max(n2,0,v-2L1)+1.

Moreover a2>n2+1 forces the positive lower endpoint and a1=L1. These are the new non-greedy-payment facts needed for A3's two-sided control. The separate A52 baseline theorem already has its two nonauthor ACCEPTs; I do not count this as another review of it.

## 3. Two-sided control and stronger histogram inequality

Post-payment tail mass T_b, reference T'_b. Expansion sends T_b to pT_b+qT_(b-1), preserving any common additive error. At b=0 actual target is at least reference; b>=3 reference pays none except the separately matched marker. At b=1 at most 4u of axis choice is lost; at b=2 put ref2<=n2 for reference unit payments. If z=r, z+a2>=W-4; else z=U and closest-point lower bound gives

    z+a2 >= min(ref2,floor(T_2^-/u))-5.

Including fractional floor, residual <=max(0,T_2^- -ref2 u)+6u, whereas reference residual is exactly T_2'^- -ref2 u>=0. High-only improves the bound. Singular exact states have expanded mass <2p^k. Discards only decrease tails. Thus induction from common head gives T_b(k)<=T'_b(k)+2 sum_(j=e+1)^k p^j <=T'_b(k)+4p^e. This remains true at prepayment by expansion. After excluding bbb, high-rank mass <=C_H delta, C_H=1+C_D+4/c. Thus z<=4 C_H delta p^(-k).

Actual total mass differs from reference only by previously deleted reference demands already paid by the actual construction and discarded actual mass, altogether <=(C_D+1/4)delta (discard budget proved below). Subtracting axis (one coin) and rank>=2 tails proves L1>=n1-O(delta p^(-k)), including omitted reference first-rank demand. For the reverse rank-one count comparison D1, expansion increases it by at most one. If a2>n2+1 all L1 are consumed, so D1<=0 after payment. Else the weight equation gives a1>=n1-3-z/2; reference pays at most n1. Consequently max(0,D1(k)) <=max(0,D1(k-1))+4+z/2. Using delta>=cp^e, sum the geometric bound to obtain D1(k)<=C1 delta p^(-k). Subtract this upper count, axis and high tail from total mass to get L2>=n2-O(delta p^(-k)). With these two stock lower bounds, the closest-point inequalities imply

    a2-n2 <=5+2E1,  n2-a2<=5+E2+z,

where E_i are nonnegative bounds for n_i-L_i. For high-only a2=0,n2<=W=z. Thus |a2-n2|=O(delta p^(-k)) in all ordinary states. Special exact states have zero histogram discrepancy.

Once rank cap B0 before switch is established, high-leaf count H_c<=2^B0 C_H delta p^(-k). The exact ordinary weight identity implies not just the signed count identity in A3 but

    2(a1-n1)=-4(a0-n0)-(a2-n2)-z,
    V_k=|a0-n0|+|a1-n1|+|a2-n2|+H_c
       <=3|a0-n0|+(3/2)|a2-n2|+z/2+H_c.

The same separate literal marker cancels exactly, including bbb at k=3. Since |a0-n0|<=1<=delta p^(-k)/c, the asserted full-histogram bound follows up to the switch. No cancellation between signs is used.

## 4. Reset, switch, and terminal tags

A26's [uniform rank switch](https://github.com/FlareZ123/sniper/blob/5f5c752152b3c020124991ef4009396fcf079d78/problems/weighted-prefix-cardinality/im-results/rank-switch-uniform-agent26.md), blob e32bdee5e297fdad0c27699c5c22f8dc0ad936b7, remains applicable with this precise payment. On failed high-only, put B=floor(T_T^-/u)<W. B<=U and ordered bundles pay min(z,B) units from this tail. Since z=min(U,W-4a0), at most three full units plus a fractional unit remain. Choose absolute L>=3 with 4p^L<=c/4 and T>=max(6,L+3). Through e+L use no discards; ranks <=L+2<T. After any mixed payment beyond it, discard retained rank>=T tail, mass <=2p^k. Total discard <=4p^(e+L)<=delta/4. Simultaneous induction is valid because the residual after paying each required depth would be delta_k minus previous discards >=3delta/4; no circular assumption of feasibility.

Switch first s>=e+L with delta_s<=M0 delta, M0>=max(4,2(C_H+1)). Extending empty layers ensures existence. At reset/start before switch rank<=2 free mass is >=delta_s/2. If J consecutive high-only payments occur, all descendants of these roots with r=T-3>=3 new b's stay below T and survive. Their mass >=delta_s p^J binom(J,r)2^(-r)/2. Choose absolute J large enough that binom(J,r)2^(-r)/2>=2C_L(J+1)^2. The moving-cutoff upper bound forces delta_(s+J)<=2delta. This bounds the number of consecutive high-only levels and yields B0=T-1+J through the switch.

Surviving mass S=delta_s-D_discard>=3delta_s/4, remaining gap >=eta S with eta=3/(4M0), and S/p^s>=2^(-B0). Remaining source count through relative u is <=C_N(S/p^s)(u+1)^2. Advance absolute l more levels with p^l<=eta 2^(-B0)/(64(B0+l+1)). Of H=B0+l+1 ranks one has mass >=eta S/(H p^s) normalized; each root there has mu=p^l 2^(-b), so >=64 roots and b>=1. Reserve Q=min(floor(n_b/2),floor(eta S/(8p^s mu))) of them. Q>=eta S/(16H p^s) and reserved mass <=eta S/8; neither axis nor last rank-one is reserved. The ordinary payment remains feasible. Pay through an absolute relative U0. Beyond it use suffixes in each reserved b-child with exactly four additional b's ending in b: binom(u-l-2,3) tags per root, rank b+5. These are prefix-incomparable across lengths (proper extension ending in b raises b-count), and disjoint from ordinary leaves. Each source word needs at most 2^(B0+l+5) tags of that depth; cubic supply dominates quadratic demand uniformly for large absolute U0. Hence a finite exact weighted prefix replacement with absolute cap M=max(B0+U0,B0+l+5). The a-child marker lane remains unused; genuine nearby UD extensions use the theorem itself and the cap. No need for exact rank three or literal pure-a retention.

After switch, ordinary output count <=2^M n_k, and n_(s+u)<=C delta p^(-s)(u+1)^2<=C' delta p^(-(s+u)). Thus V_k<=O(delta p^(-k)) also there. Everywhere V_k<= (2^M+1)n_k. This proves the claimed minimum bound; geometric summation up to e+t gives O(G(3/2)^t), and the chosen t in A3 gives O(Y+n_far)=O(sqrt(n)+n_far). For the discounted sum instead set t=max(0,ceil(log_(1/p)(n/G))); each of the next t terms p^k V_k is O(delta) and the tail is at most O(n p^(e+t))=O(delta). This proves the new logarithmic discounted estimate.

## 5. Remaining marker cases

If m=0 or m>=4, the pattern a(b^3 a)^3 is forbidden in a concatenation: no b^m can fit its b-runs and all chunks of other factors contain at least one of its four a's, each with at most two b's, whereas it contains nine b's. Disjoint blocks of length 13 give absolute positive gap >=p^4 q^9/13, q=1-p. A59 [long marker theorem](https://github.com/FlareZ123/sniper/blob/5f5c752152b3c020124991ef4009396fcf079d78/problems/weighted-prefix-cardinality/im-results/long-pure-b-bounded-b-agent59.md), blob c960a8ffbfa5a8bf8fa6569b188b046673875ca9, uses fixed early greedy payment and a constant-depth reserve with cubic terminal-tag supply. It retains b^m by odd-weight uniqueness and a reserve containing a, bounds all ordinary output ranks absolutely. Ordinary source count at k is <=sum_(b<=2) binom(k,b)=O((k+1)^2); the pure marker cancels. Therefore V_k<=O(n_k) and V_k<=O(delta p^(-k)), since delta is bounded below and p^(-k) dominates the quadratic. Empty and pure-only dictionaries can be taken as their own replacements. The complete case cannot be in the fixed-gap regimes. This covers all marker and tail cases of (1)–(3).

## 6. Reproducible checks and verdict

[Lean source](../sims/RankStability11.lean) exact blob 49c535c00080d18ed5526f4d89d8cff4ef714ff4; [independent exact finite checker](../sims/rank_stability11.py) blob 0463837167376f3892be1830ce87eba1ed303fb6. Both were pushed to [ci/agent11 exact head](https://github.com/FlareZ123/sniper/commit/598a363302a4016df78e1730d337b4a7a0c6b530); [push workflow run](https://github.com/FlareZ123/sniper/actions/runs/49515365060) matched that exact SHA, queued when observed. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: strict compile with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay PASS; ten named declarations depend only on standard axioms (propext, Classical.choice, Quot.sound). Formal statements are the parity interval, closest-point bounds, exact balanced payment, cardinality identity, rank-one increment, rank-two paid floor and two-sided discrepancy, axis invariant, reset-unit bound and full histogram inequality; they do not encode literal UD or the analytic pressure/finisher proof. Python exact enumeration PASS 256 ordered bundle inventories, 267480 payments including 8448 high-only and 259032 mixed; finite diagnostic, not proof.

I find no gap in A3's proof of (1)–(3). The explicit stronger V_k proof above gives additional mathematical content; it is not a new original-problem count. In particular unrestricted B, optimal rank 3 and general literal pure-a-axis preservation remain open. No external novelty claim.
