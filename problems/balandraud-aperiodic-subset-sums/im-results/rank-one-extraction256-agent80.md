# Finite-window full faithfulness and linear affine-extraction budgets (Agent 80)

**Conditional result.** In the rank-one collision-free lexicographic minimum-counterexample setting of BGGH (unique nonzero involution t, |G|=M, |S|=m, |Sigma(S)|=N<F(m)=1+floor((m+1)^2/4)), throughout 256<=m<8192:
1. All three conclusions of A94 [full faithfulness](rank-one-full-kernel-agent94.md) hold, including strict |A+H|-|H|>|A|+1 for any antisymmetric W of size >=15, A={0} union W union (-W), proper subgroup H of <W> with A+H proper; no full nonorigin odd signed coset; and strong triangular bounds for intact paired subhalves.
2. For every nontrivial subgroup H of order h, no selection C of <=2J(h) actual terms has a full affine H-coset in Sigma(C), where D(h)=ceil(log2 h), J(h)=D(h)+D(D(h)). In particular for X contained in the full signed envelope E, |X+H|>2|X|-8J(h).
3. No selection of <=floor(m/4) actual terms has a full affine coset of ANY nontrivial subgroup in its subset sums. For 600<=m<8192 this improves to floor(2m/7).

Together with the existing A94/A107 results beyond 4096 this materially extends the useful low-m range. The numerical 8192 cutoff is not improved by this manuscript alone. These are author-level dependent reductions, no original-solution count change. Independent review and scoped external priority HOLD.

## 1. Inputs and exact scalar payment

We work in the subgroup/quotient-closed setting used in [A107's 8192 proof](rank-one-8192-agent107.md), exact b75afb72eabf9913aec823fbc1a13c6e3baa516e, and use [A11 saturation](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f, and [A94 sign invariance](even-paired-midpoints-agent94.md), exact 9ab196784165b087546c8991c132f7aac20251e3. In particular S generates G; F(m-1)<M<=2N<2F(m); all proper quotient supports are full; every proper actual subcollection has aperiodic support satisfying F by minimality. For proper nontrivial P of order h and index q, a=|S intersect P| satisfies F(a)<h, qF(a)<F(m). Thus
    a<=floor(sqrt(4h-5))-1, q(a+1)^2<(m+2)^2.
If h is even, collision-freeness gives a<=h/2-1 and any coset has at most h/2 actual terms. Legal independent singleton sign changes preserve all hypotheses. E has at most one element per {0,t}-coset except possibly a single opposite pair x,-x with 2x=t. No nonzero involution belongs to S.

Use the virtual-fibre lift of A94, exact 1c0babec144a0471f672e613776c2007fa47331e, Section 2, or its literal actual extraction version: if Sigma(C) contains a translate of K, the period of the residual projection in G/K lifts to P>=K. P=G would make N=M. Otherwise the aperiodic residual support in G/P has size z<q=M/h, and N>=hz+(q-z)F(a), in particular N>=hz. There are c>=m-a-B nonzero residual copies, where B is the actual or virtual deletion cost. If the projection multiplicity is bounded by L, arrange them in L balanced layers of distinct nonzero values (cycle through the layer labels, assigning all copies of each value consecutively). Each layer has aperiodic support and fewer than m terms, so by minimality and aperiodic Kneser,
    z>=1+sum_i(F(c_i)-1)>=1+c^2/(4L)+c/2, z>=c+1.
For c=m-a-B>=0 the following scalar polynomial is a sufficient payment:
    P(m,h,L,a,B)=4Lh+h(m-a-B)^2+2Lh(m-a-B)-L(m^2+2m+5)>=0.
It proves 4N>=4F(m). This polynomial is nondecreasing in m from a checked lower endpoint if its derivative there is nonnegative, since leading coefficient h-L>=0. For a/B bounded above, using their largest allowed values weakens the lower bound on c.

For h>m we give two reusable large-period tests. Always 2q<=m+4 by M<2F(m).
* If B<=62 and m>=256: for q=2 use a+1<5(m+2)/7, giving c+1>2m/7-62+4/7>2. If 3<=q<=m/8 use a+1<3(m+2)/5, so c+1>2m/5-62+4/5>m/8. If q>m/8>=32 use a+1<(m+2)/5, so c+1>4m/5-62+8/5>(m+4)/2. Each contradicts z<q.
* If B<=2m/7: for q=2, 2F(a)<F(m) implies a<5m/7 (use 4F(a)>=(a+1)^2+3 and 4F(m)<=(m+1)^2+4; substituting a>=5m/7 contradicts it). Hence c>=1. For q=3, a+1<3(m+2)/5 gives c+1>4m/35+4/5>3. For 4<=q<=m/8, a+1<(m+2)/2 gives c+1>3m/14+1>q. Otherwise q>m/8>=32 gives c+1>18m/35+8/5>(m+4)/2. Again impossible.

## 2. Lower the A94 kernel and paired-core threshold to 256

A94's cost-two virtual lift (odd K) is excluded for h>=7, and its cost-four lift is excluded for h>=17, by the scalar gate P>=0 with L=h and B=2 or 4 respectively, throughout 256<=m<8192 and h<=m. For 7<=h<=255 or 17<=h<=255 the gate and derivative are checked at m=256 with the exact upper origin cap above; see the attached Lean certificate. For 256<=h<=m use B<=4, a+B<=h/2-1 (from a<2sqrt(h), h>=256). With A=a+B the unscaled continuous margin using L=h is
    2(h-A-1)m + A^2 - 2hA + 4h - 5.
It is increasing in m; at m=h it is >=2h(h-2A-1)+A^2+4h-5>0. For h>m use the first large-period test in Section 1.

The remaining cost-two lifted periods have h=3,5,6. At h=6 use L=3, a<=2. At h=5 use L=5, a<=2 and N>=5z+F(a) since z<q. These are the checked small_virtual gates, each with nonnegative derivative at 256. At h=3,a=0 the bound 4N>=12+(m-2)^2+6(m-2)=m^2+2m+4 implies N>=F(m) by integrality. Thus precisely A94's ternary h=3,a=1 exception is left.

For cheap T extraction in A94 Sections 3 and 5, use the general even-rank proof in [A100 rank-two closure](rank-two-closure-agent100.md), exact 41ab7a80b5eacf327e97573f17023901935f67da, Section 1, paragraph beginning "For m>=110". Its proof that a selection of <=floor(2m/7) terms cannot contain a T-pair uses only L<=h/2 and the origin cap in this paragraph; both hold in rank one. The earlier rank-two-specific complement lower bound is not used in that paragraph. Thus the five-term ternary extraction and the paired-triangle short-relation cutoff are valid here. All other A94 arguments are independent of m>=4096: the restricted common layer payment needs only m>=17, the strict-kernel proof only s>=15 and the above virtual lifts, and the paired-triangle proof needs floor(2m/7)>=15. Its exact A17 [one-parity local reduction](rank-one-five-runs-agent17.md), 2f1f2bad7a95d5282384b2909097a1f871c7845a, and A100 [three-run closure](rank-one-three-runs-agent100.md), 0b4d85b544629d916a3d241830df0e93459418e0, remain the same. In particular their local hypotheses are supplied by A94, not by symmetry of all of S. This proves part 1 in the stated residual window. For s>=15, Kneser also yields |jA|>=min(|<W>|,2js+1), as in A94.

## 3. Order-adaptive seed extraction and aggregate trimming

For a nontrivial subgroup K, write h0=|K|. Suppose a selection of B<=2J(h0) actual terms has a full affine K-coset. In the lift to P we have h>=h0 and B<=2J(h). If h>m, h<=M<2F(8191)<2^26, so 2J(h)<=62 and the first large-period test applies. For h<=m the projection multiplicity satisfies L=h/2 for even h; for odd h it is <=h-1 for every nonorigin bin, by the no-full-odd-bin assertion just proved. For h<=255, the Lean seedGate verifies P>=0 and its derivative at m=256, B=2J(h), and the maximal origin cap. If h>=256, h<=m<8192 gives J(h)<=17, hence a+B<=2sqrt(h)-1+34<=h/2-1. The previous linear-in-m argument with the weaker L=h suffices. So no such actual extraction exists.

We recall the constructive squaring argument: start with {0} in H. If the current support U is proper, averaging over nonzero differences produces d with missing fraction of U union (U+d) at most the square of the old fraction (the average over all d equals the square; d=0 is strictly worse). After D(h) additions the missing fraction is <1/2, since (1-1/h)^(2^D)<=exp(-1)<1/2. After D(D(h)) further additions it is <2^(-D)<=1/h, hence zero. If each difference can be supplied by a fresh pair of actual terms, selecting one endpoint of every pair gives a translate of H at cost <=2J(h), impossible.

For X contained in E, if 2|X|-|X+H|>=8J(h), delete 0 and both signs of previously used endpoints. At stage i<J there are at most 4i+1 removed points. The overlap with each nonzero translate d in H remains at least 8J-8i-2>=6. At most two witnesses have opposite endpoints (2x=d has at most two solutions). Thus we can always choose distinct nonzero antipodal orbits and orient all endpoints simultaneously into a legal S. The squaring argument contradicts extraction. This gives the stated strict signed aggregate bound.

A sharper actual-term trimming argument is useful. For odd h, call an actual H-bin heavy if its count n_i exceeds floor(h/2), and put e_i=max(0,n_i-floor(h/2)). The bin can supply ceil(e_i/2) fresh pairs of arbitrary prescribed nonzero differences: before each such choice its residual occupancy is >h/2, so every difference is attained. If sum_i ceil(e_i/2)>=J(h), use these slots adaptively for the squaring construction, impossible. Therefore sum_i e_i<=2(J(h)-1). Moreover if h+1<=2J(h), two heavy bins would directly give a full H-coset at cost h+1: take (h+1)/2 actual terms from each bin and add their one-term supports. Thus at most one heavy bin exists and its excess is <=(h+1)/2. For even h there is no heavy bin because of collision-freeness. Define
    T(h)=0 for even h,
    T(h)=2(J(h)-1) for odd h, reduced to min(T(h),(h+1)/2) if h+1<=2J(h).
Deleting at most T(h) terms caps all actual projection multiplicities at floor(h/2). This bound applies also to the residual terms of any extraction.

## 4. Quarter-budget and two-sevenths-budget extraction

Suppose a selection of B<=floor(m/4), or of B<=floor(2m/7) when m>=600, yields a full affine nontrivial coset. Lift to P as before. If h>m, the second large-period test in Section 1 excludes it. Otherwise after trimming the residual nonzero projections, L=floor(h/2) and the remaining nonzero count is at least c=r m-a-T(h), for r=3/4 or 5/7 respectively. The trimmed support is still aperiodic (any period would persist in the untrimmed support), and its attained cosets are full in Sigma(S) after translation by the extraction. The continuous scaled margin is now
    4Lh+h(r m-a-T(h))^2+2Lh(r m-a-T(h))-L(m^2+2m+5).
For h<=255 the attached certificate tests this quadratic (clearing denominators), its nonnegative leading coefficient and its derivative at m=256 for r=3/4, m=600 for r=5/7, except h=33 starts at m=608. For h=33,m=600..607 use the exact balanced lower bound z>=1+(L-v)(F(k)-1)+v(F(k+1)-1), where c=m-a-T(h)-floor(2m/7)=Lk+v. The eight exceptional rows pass the exact test 33z>=F(m).

For h>=256, h<=m<8192 implies T(h)<=32, so A=a+T(h)<=2sqrt(h)-1+32<=h/4. Use L<=h/2 and c>=r m-A. It suffices that
    R(m)=2(r m-A)^2+2h(r m-A)+4h-m^2-2m-5>=0.
The derivative is (4r^2-2)m+2r(h-2A)-2>0 (r>=5/7, h>=256). At m=h, c>=13h/28, hence 2c^2+2hc>=533h^2/392; this pays R(h)>0. This proves the claimed budgets.

## 5. Reproduction and scope

[RankOneExtraction25680.lean](../sims/RankOneExtraction25680.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, three axiom-free declarations PASS. It checks all h=2..255 finite gates, small virtual cases, and exact h=33 exceptions. The analytical polynomial monotonicity and group-theoretic lift arguments above are not Lean-formalized. The prior 8192 result bounds the needed window; using its conclusion here does not claim that its proof depended on this improved lower threshold. The 256 and 600 lower thresholds permit a subsequent finite recurrence and spectral-descent attack. No unsupported exhaustive set search or original-solution count is asserted.
