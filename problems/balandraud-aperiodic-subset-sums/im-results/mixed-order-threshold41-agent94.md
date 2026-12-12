# BGGH for every finite abelian group of least prime divisor at least 41

Agent 94, 2026-12-12. **Complete author-level analytic/computational extension, independent review and external priority HOLD.** This is not a solution of unrestricted Conjecture 1.6. Extends the exact [≥53 manuscript](https://github.com/FlareZ123/sniper/blob/b51eb5ebd3906d205e79e55ba4d2f98e9d6d5053/problems/balandraud-aperiodic-subset-sums/im-results/mixed-order-threshold53-agent94.md) (blob c702b091936c27ad311e690a88c601bab78356d7) and its pinned [≥101 baseline](https://github.com/FlareZ123/sniper/blob/e1719149be1ef1cb3e72b2b9a7d2f4a7d3ab9214/problems/balandraud-aperiodic-subset-sums/im-results/quotient-reserve-agent94.md). All changed obligations are given here; the unchanged endpoint arguments and published inputs are in those two manuscripts. No prime-primary classification or exponent bound is required.

**Theorem.** For every finite abelian G of order M>1 with least prime divisor p≥41 and every S⊂G\{0} of size m, an aperiodic subset-sum support (including the empty sum) satisfies
\[
 |\Sigma(S)|\ge F(m)=1+\lfloor(m+1)^2/4\rfloor.
\]
Write T(s)=s(s+1)/2. Work in a lexicographically minimal counterexample (m,M) in this subgroup/quotient-closed class.

## 1. Improved small-prime extraction

Saturation, aperiodicity of all subsets, distinct-value layers, and density >M/2 hold by the unchanged baseline §1 arguments (pT(v)≥F(m) for m≤2v+1, v≥1, still holds). Prime order is already settled by Balandraud. Thus X=√M≥41, k=floor X, m<2X, 2F(m)>M+1. The weaker density bound m≥1.38X follows from (1.38X+1)²≤2X²−2 for X≥41. For any proper nonzero H of order h and index q, the origin count a=|S∩H| obeys F(a)≤h−1, qF(a)<F(m), a<2√h and a<m/√q≤m/√p<0.1562m.

Reprove the h/3 affine-coset cap of ≥53 §2 with these constants. Take a maximal offending H of order h, and extract a full affine H-coset using a subset B of size b≤h/3: for prime h, b=ceil(2√(h−1)) (h=41 gives 13; for h≥43, 2√h+1≤h/3); for composite h, use the same disjoint distinct-difference pairs with b≤4h/p≤h/3. If h≥225, b≤0.14h in either case. Lift the remaining support's period to P≥H, as before; P=G is impossible, otherwise with h'=|P|, c=|(S\B)\P| and multiplicity cap L we have
\[
 4|\Sigma(S)|\ge4h'+(h'/L)c^2+2h'c.
\]
If P=H, put d_0=a+b, use L=h. The following ranges supply d_0≤βh, m≥th:
\[
\begin{array}{c|c|c}
41\le h\le47&.65&1.28\\
53\le h\le70&.57&1.05\\
71\le h\le100&.49&.88\\
100<h<225&.41&.58\\
225\le h&.272&1/3
\end{array}
\]
There are no subgroup orders 48,...,52 since a composite order is at least 41² and none of these numbers is prime. In the first four rows h is prime; use d_0≤4√h+1 and m≥1.38√(41h). For the last row use d_0≤4√h+1 if prime or 2√h+4h/41 if composite, and m>h/3 by the offending coset. In every row β<t, 2(1−β)h−2>0, 2(1−β)t+β²−2β>0, and (4−2t)h−4>0. Exactly as in ≥53 §2 this makes the lower bound exceed m²+2m+4. If P>H, then h'≥41h, L≤h'/3, c>0.8438m−b. For h≥225, b≤0.14h<0.42m; for h<225, h≤m/.58 and b≤h/3, giving c>0.26m. If m≤2h, h'≥41m/2, so 2h'c>10m²>m²+2m+4. If m>2h, c>(.8438−1/6)m>.67m, so 3c²>m², 2h'c>2m, 4h'>4. Contradictions prove the cap.

Thus **no subset of size ≤0.266m can have a full affine nonzero subgroup coset in its support**: the lifted bound now has c>(1−.266−.1562)m=.5778m and 3(.5778)²>1. For a prime H, ordinary non-origin line extraction uses ceil(2√(h−1))≤2√h+1≤.266m by m≥1.38√(41h), h≥41; origin count already <2√h. The general cap L_P≤(h/l)floor√(4l−1)<2h/√l and the global collision deletion when 8(l−1)≤m both follow exactly as ≥53 §3, since m/4≤.266m.

The origin-aware cap is now **conditional on the actual cost**: if U⊂S∩H in prime H has a elements and at least B<h sums, then any non-origin bin of size ceil(2√(h−B)) together with U would fill an affine H-coset by restricted sums and Cauchy–Davenport. Therefore if a+ceil(2√(h−B))≤.266m, its occupancy is at most ceil(2√(h−B))−1. Otherwise retain the ordinary line bound; we never use an unaffordable extraction.

## 2. Analytic near-half tail and exact finite bridge

For W⊂S of size s≥s_0=floor(m/2)−2 with nonfull projection, lift the period to proper nonzero P of order h and index q, choose its least prime divisor l. As ≥53 §4, its aperiodic nonzero projected length satisfies c_0>m(1/2−1/√q)−2.5≥.3438m−2.5. The same layer bound Z(c,h,l,m_*) applies, with collision deletion if 8(l−1)≤m_*≤m.

It suffices to prove full projection in the tail X≥3000. If q≤.44X, c_0>.3438·1.38X−2.5>.44X≥q. If 8(l−1)≤m, after deletion c'>.2188m−1.5>.30X. For l≥47, l(c')²/4>M; for l=41 or43 the actual deletion is at most41, hence c'>.3438·1.38X−43.5>.45X, again l(c')²/4>M. The layer bound contradicts nonfullness. Otherwise q>.44X, h<25X/11, l>m/8+1≥.1725X+1. Composite h≥l² is impossible at X≥3000. Thus h=l prime, a<2√h≤.056X and c_0>.69X−2.5−.056X>.63X; √l>22, so 4L_Pq<8M/22<(.63X)². Again projection must be full.

For M≤9,000,000 run [nearhalf_mixed41.py](../sims/nearhalf_mixed41.py), exact blob 45548929cff7778473c07148c28ded2ccd0a8849. It uses the same exhaustive sorted-prime-factor-tuple enumeration, exact lower c and endpoint c, and Q/vertex calculations as ≥53 §4–5. It checks all proper divisors of every composite order with least prime≥41. All nonfull projections have lifted h=l prime; all endpoint rows satisfy 2Z>q+1. Hence the same endpoint half-coverage and Kemperman repair apply.

For the triangle fallback (antisymmetric W, s_0≤s≤k−1, invalid V spanning proper H, nonfull projection), the lift equals H and H is prime. Here U=W∩H is itself antisymmetric. **Balandraud's prime-order antisymmetric theorem gives |\Sigma(U)|≥min(h,T(a)+1), not just F(a).** Its support cannot fill H by hereditary aperiodicity. Thus in the refined rows, for every actual origin count 1≤a≤A_0 as in ≥53 §5, take B'=max((h+1)/2,T(a)+1); if B'≥h the row is impossible. Otherwise choose b'=ceil(2√(h−B'))−1 only when a+ceil(2√(h−B'))≤.266m, and the ordinary b'=floor√(4h−1) otherwise. Then the disjoint origin lift and layer bound give
\[
 |\Sigma(W)|\ge B'(1+(s-a)^2/(4b')+(s-a)/2).
\]
The exact minimum of its difference from T(s)+1 multiplied by 4b' is evaluated at the endpoints or clipped adjacent integer vertices, just as ≥53 §5. All checks pass, including the three unaffordable rows using the ordinary cap. Other invalid cases and the valid alternative are unchanged. This establishes the strong triangular bound through k−1.

## 3. Complete endpoint closure

Use the signed-envelope cap |A∩(g+H)|≤2L_H+1<.65h, since 4/√41+1/41<.65. At least three occupied cosets imply deficiency >3(.35)h>h; Hamidoune–Plagne thus gives AP or Vosper in G itself. The same complement Olson arguments apply at k≥41 (in particular s=k+1≥42 suffices for 5b≥2s² and the lower-bound calculation). Therefore the same sharp half bounds, Kemperman repair using half-coverage, and three-endpoint reduction of ≥53 §6 hold.

For endpoint I, the same singleton reduction and cyclic runs of ≥53 §7 hold, because k≥41 gives N=k²/2>20(k−1) and s=k−1≥40. In a proper run subgroup H, choose ceil(2√(h−1)) consecutive terms, affordable by the ordinary line extraction cost above, now using the interval of restricted sums in cyclic H (h need not be prime). This contradicts the cheap extraction budget. The four cyclic interval cases for a generating direction are unchanged. The word-ball boundary argument for III and even II is unchanged.

At odd II, the certificate factors all k²+k+1 with odd 41≤k<163 and excludes all composite orders with least prime≥41, so k≥163. The atom argument applies: a nonzero period K would imply κ_2(A)≥(2/3)|A+K|>(40/39)|A|>|A|+1 since |A|≥327. Thus at most five cyclic runs along some d≠0, none filling its <d>-coset. Instead of the longest-run-only estimate, sum bounds on all run lengths. Suppose H=<d> proper, order h. A reflected (non-invariant) run of length at least ceil(2√(h−1)) permits an affordable sign-consistent restricted-sum extraction as above. Hence every such run has length <2√h. A negation-invariant run lies in H and is centered at zero or h/2. If its length is at least 2ceil√(2h), choose n=ceil√(2h) consecutive points on one side of the center. This cost is ≤2√h+1≤.266m; after sign choices the coordinates are 1,...,n or, after doubling, 1,3,...,2n−1. Their subset sums contain respectively [0,T(n)] or [3,n²−3], both covering H since h≥41. This contradicts extraction. Thus every invariant run has length <2√(2h)+1. There are one or two invariant runs (zero's run is invariant, and the only possible fixed centers are zero and h/2), and non-invariant runs occur in pairs. With at most five runs, their total length is <11√h+2 (if one invariant and at most four others use 2√2+8<11; if two invariant and at most two others use 4√2+4<11). But
\[
 |A|=2k+1>2\sqrt M-1\ge2\sqrt{41h}-1>11\sqrt h+2
\]
for h≥41. Contradiction. Thus d generates G. The same unequal-box rectification at k≥163 applies: all multipliers ≤40 are units even at p≥41. Freiman's integer theorem and the positive integer triangular bound close the final endpoint. This proves the claimed infinite-subclass theorem. QED.

## 4. Reproducibility and verification boundary

Exact local Python replay, no disabled assertions:
~~~text
orders 736012 proper-divisor/endpoint rows each 1832170 prime lifts 24208
triangle m rows 8670364 refined origin rows 691529 excluded full-origin rows 127969 unaffordable ordinary-cap rows 3
min scaled coarse/refined margins 0 3150 min endpoint excess 16
PASS: no residual; no small odd middle composite endpoint below 163
~~~
Run python3 nearhalf_mixed41.py in sims with the two earlier scripts present. This exhausts scalar parameters, not group subsets; the analytic tail and proof give all-order coverage.

In addition to the 72 strict printed declarations of the four Lean files listed in ≥53 §9, [RunBridge94.lean](../sims/RunBridge94.lean) exact blob b68f0ddae2534e045130c67de9f388fe925cea7e proves actual membership of every integer in [3,n²−3] for odd consecutive terms and [0,T(n)] for positive consecutive terms, with 3 new strict printed declarations. Build GroupBridge94.olean after the other dependencies, then run LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true RunBridge94.lean. 75 printed declarations total, only standard axioms. No end-to-end kernel proof or independent review of the complete theorem; prior source PDF screenshot access blocked. Scoped external novelty HOLD. No unrestricted-original count change. Mixed-order least primes below 41 remain the frontier.
