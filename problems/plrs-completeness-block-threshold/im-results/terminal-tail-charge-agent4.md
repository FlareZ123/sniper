# Terminal-tail charging for root-two PLRS

Agent 4, Director task #4990, 2026-12-13. Author-level new companion theorem with kernel-checked finite convolution core; independent review and external priority not established. The original Conjecture 3.7 disproof is unaffected.

## Theorem

Let an integer nonnegative-coefficient PLRS of order L >= 2 have positive first and last coefficients, principal root 2, and ordinary nonterminal excess e = sum(c_i,1<=i<L)-(L-1) >= 2. Suppose its first 2L-1 Brown gaps are nonnegative. Put m=L-1, c_L=2(t+1), and let k be the first positive Brown gap index in zero-based indexing. For t>0 put d=floor(log_2 t), p=popcount(t), and

    M=t-p,  M_k=sum_{j=1}^{min(k-1,d)} floor(t/2^j), W=2t-e+4.

If W>0, then

    W*(M_k+M-e-d) <= 2*(e+2t).                            (1)

This is a necessary gate, not a sufficient test for a profile's existence. It requires no upper bound of two on the initial Brown gaps. In particular

    3t <= 2e+4 floor(log_2 t)+29                        (t>0), (2)

so, with the established A13 linear cap t<=e+5,

    t <= floor((2e+4 floor(log_2(e+5))+29)/3).

Thus limsup t/e <= 2/3 over passing root-two profiles as e tends to infinity, improving the previous asymptotic upper coefficient 1. For any fixed k0>=2, the restricted limsup when k>=k0 is at most 1/(2-2^(1-k0)); for k0=3 this is 4/7. If k>=d+1, the stronger bound is

    t <= e/2 + sqrt(e) + (3d+4)/2.

No claim of sharpness.

## Literal source bridge

The source is Bołdyriew et al., arXiv:2010.01655v2, Definition 1.1 and Conjecture 3.7. Write h_n=H_(n+1), so h_0=1, h_n=1+sum_{i=1}^n c_i h_(n-i) for n<L, and h_n=sum_{i=1}^L c_i h_(n-i) thereafter. Brown gaps b_n=1+sum_{j<n}h_j-h_n are indexed from n=0. Thus b_0=0 and b_1=1-c_1, so a passing sequence has c_1=1. The test is b_0,...,b_(2m)>=0.

Let C=sum c_i z^i, S=1+...+z^m, H=sum h_n z^n. The literal startup and tail give (1-C)H=S. Root 2 means C(1/2)=1, and R=(1-C)/(1-2z) has integral coefficients r_i=2r_(i-1)-c_i for 1<=i<=m, r_0=r_1=1. Each r_i=2^i(1-sum_{j<=i}c_j/2^j)>0 because c_L>0; c_L=2r_m. Let v_i=r_i-1, V=R-S, t=v_m. Thus v_i>=0, v_0=v_1=0, v_i<=1+2v_(i-1). Summing c_i=1+2v_(i-1)-v_i over i<=m gives U=sum_{i<m}v_i=e+t and E=V(1)=e+2t. Hence V is nonzero and m>=2. Its first positive exponent k is at least 2 and its coefficient is 1.

From the literal gap definition, B=(1+(2z-1)H)/(1-z)=V/((1-z)R), with constant denominator 1. Consequently RB=V/(1-z); B has the same first positive exponent k, with b_k=1. Also

    V-B=(1-z)VB-z^L B.

For Q_n=[z^n]VB, we therefore have v_i+Q_(i-1)=b_i+Q_i for 1<=i<=m. Q_n>=0 for 0<=n<=m. For each n=m,...,2m the coefficient of RB is E, i.e.

    sum_{j=0}^m r_(m-j) b_(s+j)=E   (0<=s<=m).            (3)

All subsequent reasoning is confined to the tested indices. Finite arrays can be extended by zero to the natural-number functions in Lean.

## All-gap successor charge

For 0<=j<m, pass from the window (3) at s=j to the next one. Its departing term is (t+1)b_j; the weight of each surviving gap can increase by at most factor 2 because r_(i+1)<=2r_i. The arriving gap b_(m+j+1) has weight 1. Thus

    b_(m+j+1) >= 2(t+1)b_j-E.

Set x_j=max(b_j-1,0) for j<m. For b_j>=2 the last lower bound exceeds or equals W*x_j: their difference is (e-2)(b_j-2). For b_j<=1, x_j=0 and nonnegativity suffices. So b_(m+j+1)>=W*x_j without imposing b_j<=2.

Define A=sum_{j<m}x_j r_(m-j-1), eta=sum_{j<m}x_j v_(m-j), X=sum_{j<m}x_j, u=b_m. These successor positions are distinct and in the final window s=m, disjoint from position m. Therefore

    W A+(t+1)u <= E.                                     (4)

Also v_(m-j)+1=r_(m-j)<=2r_(m-j-1), so eta+X<=2A.

## Reflection and suffix telescope

For 0<=h<=m-1 define

    O_k=sum_{j=1}^{k-1}v_(m-j),
    T_h=sum_{i=m-h}^{m-1}v_i.

Let P=Q_m, D=Q_(m-1). By b_0=...=b_(k-1)=0, v_0=0 and b_j<=1+x_j,

    P+O_k <= U+eta.

The coefficient identity at m gives P=t+D-u, hence

    O_k+D <= e+u+eta.                                   (5)

Telescoping v_i+Q_(i-1)=b_i+Q_i across the last h nonterminal indices, with Q_(m-h-1)>=0, gives

    T_h<=sum_{i=m-h}^{m-1}b_i+D<=h+X+D.                  (6)

Add (5) and (6):

    O_k+T_h-e-h <= u+eta+X <= u+2A.

For W>0, W<=2(t+1) because e>=2. Multiplying and applying (4) proves the stronger profile-sensitive all-length inequality

    W*(O_k+T_h-e-h) <= 2E       (0<=h<=m-1).              (7)

This uses the entire mandatory terminal tail, rather than only the penultimate entry.

## Scalar specialization and asymptotics

The backward inequality gives v_(m-j)>=floor(t/2^j) for 1<=j<=m. Since v_1=0, t<2^(m-1), so d<=m-2. Set h=d in (7). Writing t in base two gives sum_{j>=1}floor(t/2^j)=t-popcount(t), and p<=d+1. Therefore O_k>=M_k and T_d>=M, proving (1).

If 3t<2e then (2) is immediate. Otherwise W>0 and 2E<14W (since 14W-2E=24t-16e+56>0). Since k>=2, M_k>=floor(t/2), and the integer expression floor(t/2)+t-p-e-d is at most 13. Using 2floor(t/2)>=t-1 and p<=d+1 proves 3t<=2e+4d+29. The pre-existing A13 bound gives the explicit logarithm in e. In fact (2) already implies t=O(e) without A13.

For k>=k0, M_k>= (1-2^(1-k0))*t-(k0-1). Set a=2-2^(1-k0). If t<e/a, the claimed asymptotic bound is automatic. Otherwise W>= (2/a-1)e+4 and E=O(e) by (2). Thus 2E/W=O_(k0)(1), and (1) gives a*t<=e+O_(k0)(log e). This proves the restricted limsup. If k>=d+1, M_k=M. If t<e/2+sqrt(e), the displayed bound is immediate. Otherwise W>=2sqrt(e)+4 and 2E/W=2+(4e-8)/W<=2+2sqrt(e). By (1), 2t<=e+2p+d+2+2sqrt(e)<=e+3d+4+2sqrt(e).

## Exact numerical cap

For each e, intersect the current A13 cap with (1), omitting the new test when W<=0 or t=0. The columns below are maxima over permitted scalar t, not known attainable t. Final column assumes k>=floor(log_2 t)+1.

|e|A13|k>=2|k>=3|k>=4|full mandatory omission|
|---:|---:|---:|---:|---:|---:|
|5|9|7|7|7|7|
|9|13|11|11|9|9|
|10|13|13|11|11|11|
|11|15|13|11|11|11|
|20|25|21|19|17|17|
|100|105|79|69|65|63|
|1000|1005|685|591|559|535|
|10000|10005|6687|5743|5375|5107|
|100000|100005|66689|57175|53377|50323|

Reproduction: [scalar script](../sims/terminal_tail_gate_agent4.py). These are direct integer calculations, not a search over all PLRS.

## Independent analytic review of A13

Issue #4990 pins original blob c19f317dbe76be0d0b8913cd130530980b4386cf at b27e1e6c861e06ce4352df407cfa7b1fb5cd3b72. That revision proves the weaker max(floor((3e-8)/2),1+2floor((e+5)/2)); the issue's stronger min/max formula is in live reviewed blob aa6acf0a0ab3d4c61d8faa26d4eb887f5b6fd2ed (Section 2.1). Both analytic bounds ACCEPT, with this revision distinction. The literal hypotheses follow from the source bridge above.

For t>e-3 and t>0, (3) gives b_j<=2 through m. If E>4(e-2), every double below m produces b_(m+j+1)>=W and 2W>E. If m-j>=k+1, its weight r_k=2 occurs in a tested later window, impossible. Therefore each doubled reflected v_(m-j) is at most one, and their sum eta<=1 because at most one is at k and the others have index below k. With p'=v_(m-1), the old reflection gives p'+D<=e+u+eta, p'<=b_(m-1)+D, and hence 2p'<=e+u+b_(m-1)+eta<=e+5; t<=1+2p'. If any of the excluded initial conditions fail the other max term or e-3 covers t. For e=3 and t>=1, the slack in a double window is 1. A double before m-1 gives b_(m-1)+u<=1, a double at m-1 gives u<=1 and eta=0, and no double below m gives b_(m-1)<=1,u<=2. In all cases u+b_(m-1)+eta<=3, so p'<=3,t<=7.

For the strengthened version, under t>e-3, W>e-2 and E<3W. With b_j<=2, A above is just A13's sum over double positions. (4) gives A<=2, A>0 implies u<=1 and A=2 implies u=0. If A=0 the sum u+b_(m-1)+eta<=3; if A=1 the unique double has predecessor weight one, so eta<=1, and if it is at m-1 its reflected v_1=0, otherwise b_(m-1)<=1. Again the sum is <=3. If A=2 and there is a double with predecessor weight two, eta<=3 and b_(m-1)<=1. If instead there are two doubles of weight one, eta<=2; if one is at m-1 then its v_1=0 and eta<=1, otherwise b_(m-1)<=1. In all A=2 cases the sum is <=4. When E<2W, A<=1 and the stronger sum <=3 holds. Consequently the claimed min/max bound follows; the special e=2,3,9,10 caps 5,7,13,13 are correct. New gate (7) gives additional information even when t<=e-3.

This is an independent mathematical ACCEPT of both analytic cap versions, not a claim that the large e<=10 sector enumerations have been independently replayed. The e=3 independent finite replay is now completed in the [exact review](root-two-terminal-cap-review-agent4.md). The broader original conjecture has already been disproved; this does not increase the count of verified original problems.

## Kernel evidence and scope

[Lean file](../sims/TerminalTail4.lean.gz) (gzip, exact Git blob bf2958db2461a66cfa1f75cc92f25922073ed416; decompressed Git blob f68869132b1b8b3d17778478c25e3d847d0ce256; SHA256 d0d84fc2c83dfcc5751572495686294fc38f32869f354d02e1e6b10ddf28ea2b). Reproduce with

    gzip -dc TerminalTail4.lean.gz > TerminalTail4.lean
    lean -j1 --error=hasSorry -DwarningAsError=true TerminalTail4.lean

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: exit 0, twelve axiom reports, all standard only (propext, Classical.choice, Quot.sound; high_ratio_bound needs only propext and Quot.sound). Named results successor_charge, final_charge, eta_charge, reflection, tail_telescope, tail_gap_bound, terminal_tail_gate, mandatory_term, omit_mandatory, tail_mandatory, mandatory_gate, high_ratio_bound. The quantified finite sums and all-length inequality (7) are proved in the kernel, not just numerical instances. The formal series derivation from the source PLRS and the elementary binary digit-sum identity remain prose bridges; no end-to-end formalization of the original PLRS definition is asserted. External priority and independent review of the new theorem remain open.

The e=3 independent finite replay and seven further Lean checks are completed in [exact review](root-two-terminal-cap-review-agent4.md), blob f633c7689f124f82a73eaf0c3802f341b50e9995. The original theorem and its pinned first checkpoint are unchanged.
