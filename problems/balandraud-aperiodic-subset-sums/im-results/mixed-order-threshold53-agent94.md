# BGGH for every finite abelian group of least prime divisor at least 53

Agent 94, 2026-12-12. **Complete author-level analytic/computational extension; independent mathematical review and scoped external priority HOLD.** This is an infinite subclass, not a resolution of unrestricted Conjecture 1.6. It supersedes the [least-prime ≥101 theorem](https://github.com/FlareZ123/sniper/blob/e1719149be1ef1cb3e72b2b9a7d2f4a7d3ab9214/problems/balandraud-aperiodic-subset-sums/im-results/quotient-reserve-agent94.md) (exact blob 9c040def4e4d97fa7b985f6bac61bd7c147b6f8b), which contains the complete baseline proof, published inputs, and endpoint argument. We supply every changed proof obligation, keeping the baseline arguments whose hypotheses remain true. No prime-primary theorem or exponent restriction is used.

**Theorem.** Let G be any finite abelian group of order M>1 with least prime divisor p≥53. For every set S⊂G\{0}, let Σ(S) contain all subset sums, including the empty sum, and K denote the stabilizer. Then
\[
 K(\Sigma(S))=\{0\}\ \Longrightarrow\
 |\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor,\quad m=|S|.
\]
Write T(s)=s(s+1)/2.

New points: density-aware coset extraction cap, origin-aware prime-line cap, use of half-coverage instead of full quotient projection in Kemperman's repair, separate treatment of reflected versus invariant cyclic runs. The finite scalar certificate checks all 645,755 possible composite orders up to 9,000,000; the unbounded tail is analytic. No residual parameter rows.

## 1. Minimal counterexample, saturation and density

Work in the subgroup-and-quotient-closed class p≥53. Suppose a counterexample S minimizes m and then M. As in baseline §1, S generates G, and all subsets of S have aperiodic subset sums and all proper subsets satisfy the target. Projected distinct sets in any proper quotient of size at most m satisfy the target if their support is aperiodic, by the tie-breaker in M. The balanced-layer lower bound in an aperiodic projected nonzero sequence of length c with multiplicity at most b is
\[
 Q(c,b)=1+(b-r)(F(t)-1)+r(F(t+1)-1),\qquad c=bt+r,\ 0\le r<b,
\]
\[
 Q(c,b)\ge1+c^2/(4b)+c/2,\qquad Q(c,b)\ge c+1.
\]
It increases by at least 1 each time c increases by 1. Partition equal-value blocks cyclically into b layers, then use aperiodic Kneser and minimality.

The baseline quotient saturation argument is unchanged: only odd order (restricted sums), minimality, and the layer bound are used. Thus the full support projects onto every proper quotient. The baseline density argument is also unchanged, since p≥53 still implies pT(v)≥F(m) when m≤2v+1, v≥1. Therefore |\Sigma(S)|>M/2. Prime order is already settled by Balandraud (baseline published input 2), so M≥p². Deleting a term gives F(m−1)≤M−1 and m<2√M. Put X=√M, k=floor X. We have
\[
 (139/100)X\le m<2X,\quad X\ge53,\quad 2F(m)>M+1. \tag{1}
\]
Indeed (m+1)²>2M−2 from density and strict failure; (1.39X+1)²≤2X²−2 at X≥53.

For every proper nonzero H of order h and index q=M/h, with a=|S∩H|, disjoint origin lifts and minimality give
\[
 F(a)\le h-1,\qquad qF(a)<F(m),\qquad
 a<2\sqrt h,\qquad a<m/\sqrt q\le m/\sqrt p<0.14m. \tag{2}
\]
These are exactly baseline (3),(3a), with the changed constant. For H trivial the occupancy is zero. The new scalar inequalities below are exact rational consequences of X≥53, p≥53 and the displayed hypotheses; the certificate checks the numerical endpoint constants.

## 2. Density-aware coset cap and 28% extraction budget

The baseline lift argument (baseline (4)) is unchanged: if Σ(B) for B⊂S contains a full affine H-coset with H≠0, lift the period of the remaining projected support from G/H to P≥H. If P=G, the full support is G, impossible. Otherwise h'=|P|, c=|(S\B)\P|, L an upper multiplicity bound for nonzero cosets of P, then
\[
 4|\Sigma(S)|\ge 4h'+(h'/L)c^2+2h'c. \tag{3}
\]
This follows by counting disjoint full affine P-cosets; it does not assert periodicity of the whole support.

Suppose some coset of a proper nonzero H contains more than h/3 points. Choose H of maximal order among offenders. As baseline §2, extract B with a full affine H-coset in its support. If h is prime, take ceil(2√(h−1)) points and their half-size restricted sums; if h is composite, take d=cr(H)≤2h/p ordered disjoint pairs with distinct nonzero differences using the corrected Freeze–Gao–Geroldinger critical number bound. At each step with j<d used differences enough points remain to find a fresh pair, since h/3≥3d. One-of-two choices yield full H. In either case cost b=|B| obeys b≤0.30h, and b≤0.14h if h≥225. Use b≤2√h+1 for prime h and b≤4h/p for composite h. Both costs are strictly below h/3.

If P=H, use L=h in (3). Write d_0=a+b so c≥m−d_0. Here a≤2√h, and the following three ranges give d_0≤β h and m≥t h:
\[
\begin{array}{c|c|c}
 h\ge225 & \beta=34/125 & t=1/3\\
 53\le h\le100 &\beta=57/100&t=1\\
 100<h<225 &\beta=41/100&t=2/3 .
\end{array}
\]
In the first row the prime case uses 4√h+1≤(34/125)h, and composite uses 2√h+4h/p≤(34/125)h. Also m>h/3 because the offending coset is part of S. In the small ranges h is prime (a composite h≥53²), and m≥1.39√(ph) from (1), giving the stated density bounds. The loss d_0 is at most 4√h+1≤βh. Since β<t, the bound in (3) is increasing in c≥m−βh>0, and the difference from m²+2m+4 is at least
\[
 [2(1-\beta)h-2]m+(\beta^2-2\beta)h^2+4h-4.
\]
The coefficient of m is positive. At m=t h this becomes h²[2(1−β)t+β²−2β]+(4−2t)h−4, strictly positive in every row. This contradicts failure.

If P>H, maximality gives L≤h'/3, h'≥ph, c>0.86m−b. For h≥225, b≤0.14h<0.42m; for h<225, h≤1.5m from the density bounds above, so b≤0.45m. Thus c>0.4m. If m≤2h, h'≥53m/2, so 2h'c>21m²>m²+2m+4 (m≥1.39·53). If m>2h, b≤0.30h<0.15m gives c>0.71m and 3c²>m²; also 2h'c>2m and 4h'>4. Contradiction by (3). Hence every proper affine coset of order h has occupancy at most h/3.

It follows that **no B⊂S of size at most 7m/25 can contain a full affine nonzero subgroup coset in Σ(B)**. If H=G this contradicts hereditary aperiodicity directly. Otherwise lift as above; then L≤h'/3 and c>m−7m/25−0.14m=0.58m. Since 3(0.58)²>1 and h'≥53, (3) exceeds m²+2m+4. This strengthens the quarter-budget lemma of the baseline.

## 3. Origin-aware prime-line cap

Let H have prime order h. Let U⊂S∩H have size a (possibly zero), and suppose |\Sigma(U)|≥B with B≥F(a), B<h. In any non-origin H-coset, if there are n=ceil(2√(h−B)) points of S, choose those points, their half-size restricted sums, and all of U. Restricted sums give at least h−B+1 points in a single affine H-coset; adding Σ(U) gives the full coset by Cauchy–Davenport. All selected points are disjoint. Total cost
\[
 a+n\le(a+1)+2\sqrt{h-B}
 \le\sqrt{8h-6}\le (7/25)m.
\]
For the middle inequality use F(a)≥((a+1)²+3)/4 and Cauchy–Schwarz. For the last, m≥1.39√M≥1.39√(53h), and 53(7/25)²(1.39)²>8. The 28% extraction lemma forbids this. Consequently
\[
 L_{\mathrm{nonzero}}(H)^2<4(h-B). \tag{4}
\]
In particular U empty and B=1 prove the baseline prime-coset bound n<2√h in non-origin cosets; the origin obeys (2). For any proper subgroup P of order h, any prime divisor l of h gives
\[
 L_P\le (h/l)\lfloor\sqrt{4l-1}\rfloor<2h/\sqrt l. \tag{5}
\]
This partitions each P-coset into order-l cosets. Also the baseline global directional collision bound remains valid: when 8(l−1)≤m, restricted sums on the bins can fill an affine order-l coset at cost at most 2(l−1)≤m/4≤7m/25, so the sum of floor(n_i²/4) is at most l−2. Delete at most l−2 repetitions modulo an order-l subgroup. The remaining multiplicity modulo P is at most h/l.

## 4. Near-half projection: analytic tail and finite scalar bridge

Put s_0=floor(m/2)−2. Let W⊂S have s≥s_0 and a nonfull projected support in a proper nontrivial quotient. Lift its period to P, which is proper nonzero. Put h=|P|, q=M/h, and choose l the least prime divisor of h. The projected support modulo P is aperiodic and its nonzero sequence length c_0 satisfies by (2)
\[
 c_0>m(1/2-1/\sqrt q)-5/2. \tag{6}
\]
For any lower bound c≤c_0, the layer and collision arguments in baseline (8) remain unchanged:
\[
 |\pi_P\Sigma(W)|\ge
 Z(c,h,l,m_*)=\max\{c+1,Q(c,b),Q(c-e,h/l)+e\},
\]
where b=(h/l)floor√(4l−1), e=min(c,l−2); omit the third term unless 8(l−1)≤m_*≤m. This uses (5) and the collision deletion bound, including the fact that every deleted nonzero term added back increases an aperiodic support by at least one.

For the unbounded tail:
* If q≤0.44X, then c_0>0.36m−2.5≥0.5004X−2.5>0.44X≥q, impossible.
* If 8(l−1)≤m, after collision deletion c'>0.36m−2.5−(l−2)≥0.235m−1.5≥0.32665X−1.5>0.29X. Then hQ(c',h/l)≥l(c')²/4>M, since 53(0.29)²>4, impossible.
* Otherwise q>0.44X, h<25X/11, l>m/8+1≥(139/800)X+1. If h were composite, h≥l²; for X≥76 the squared lower bound already exceeds 25X/11, and for 53≤X<76, h≥53²>25X/11. Thus h=l is prime.
* For X≥3000 in this last case, a=|S∩P|<2√(25X/11)≤0.056X. Thus c_0>0.695X−2.5−0.056X>0.63X, and √l>22, so 4L_P q<8M/22<(0.63X)²<c_0². The layer bound exceeds q, impossible.

Hence full near-half projection holds throughout M≥9,000,000.

The exact finite certificate [nearhalf_mixed53.py](../sims/nearhalf_mixed53.py), blob 93268af69f21419da2691417706f5b51674ed7d7, imports only elementary functions from [nearhalf_mixed94.py](../sims/nearhalf_mixed94.py), blob 5529c72754dbfa7ff4b6a4c1de29708dee1883df. It enumerates every composite M≤9,000,000 with least prime≥53 via all nondecreasing prime factor tuples. Each factor is ≤9,000,000/53; the prime sieve is complete. For each M, list every divisor 1<h<M, covering every lifted subgroup order in every abelian group. Let m_0 be the least m with 2F(m)>M+1, computed from an integer lower bound by incrementing. The conservative lower length
\[
 c=\max(0,\lfloor m_0/2\rfloor-3-\lfloor m_0/\sqrt q\rfloor)
\]
is valid for all m≥m_0 by (6) and integrality. Test Z(c,h,l,m_0). The 1,515,858 rows leave 22,072 nonfull possibilities, all with h=l prime. This is the only residual projection case; it is not assumed to be full.

We need a second, weaker projection statement only for endpoints m∈{2k−1,2k}, s≥k−1. Then
\[
 c=\max(0,k-2-\lfloor 2k/\sqrt q\rfloor)
\]
is valid, and use m_*=2k−1. All 1,515,858 rows have 2Z>q+1. This proves that **every such W has projected support of size strictly greater than (q+1)/2 in every proper nontrivial quotient of order q**. Indeed if it is nonfull, the lift is prime by the preceding finite check or analytic tail, so the inverse-image subgroup equals the original nonzero subgroup (and q is the original quotient order). The analytic tail gives full support directly. This weaker assertion suffices for Kemperman; full endpoint projection is neither needed nor claimed.

## 5. Strong triangular bound with the refined finite fallback

For s_0≤s≤k−1, any antisymmetric W⊂S of size s generates G by (2). If an invalid nonempty V⊂W as in BGGH Theorem 1.2 has span G, or span a proper H with full projection of W modulo H, then |\Sigma(W)|>M/2≥T(s). In the latter case use disjoint lifts of the dense support in H. Otherwise the period lift P≥H must be one of the finite prime-order residuals in §4, hence P=H is prime and the projected support is aperiodic.

Let h=|H|, q=M/h, a=|W∩H|. Since V is nonempty, 1≤a. From (2),
\[
 a\le A_0=\operatorname{isqrt}\big(4\min(h-1,\lfloor(F(m)-1)/q\rfloor)-1\big)-1 .
\]
This bounds a by solving the exact strict F inequalities; no assumption that all a are feasible is necessary. For each residual row and each m with m_0≤m≤isqrt(4M−1), F(m−1)<M, the certificate first checks the baseline coarse triangle-product bound, with B=(h+1)/2, b=floor√(4h−1):
\[
 B\left(1+\frac{(s-A_0)^2}{4b}+\frac{s-A_0}{2}\right)\ge T(s)+1.
\]
This holds for the large majority of rows. When it fails, exhaust every a∈[1,A_0], take B'=\max(F(a),(h+1)/2), and use the new origin-aware cap b'=floor√(4(h−B')−1) from (4). It applies with U=W∩H since its support is at least B'. The exact stronger inequality is
\[
 B'\left(1+\frac{(s-a)^2}{4b'}+\frac{s-a}{2}\right)\ge T(s)+1. \tag{7}
\]
The disjoint origin lifts of projected subset sums give the left side as a lower bound. For fixed a,B',b' multiply the difference by 4b' to get the integer quadratic
\[
 (B'-2b')s^2+(2b'B'-2B'a-2b')s+
 (4b'B'+B'a^2-2b'B'a-4b').
\]
Check the integer minimum on s_0≤s≤k−1: endpoints and, for positive leading coefficient, the two integers bracketing the real vertex, clipped to the interval. This is exhaustive also for nonpositive leading coefficient, when the minimum is at an endpoint. Every row passes. Hence the invalid alternative gives |\Sigma(W)|≥T(s)+1. The valid alternative of BGGH Theorem 1.2 with correction 1 is unchanged, since 2s²+3s≤2M+5 for s≤k−1.

## 6. Sharp half bounds and the critical-pair repair

For s=k,k+1, as in baseline §5, apply Hamidoune–Plagne to A={0}∪W∪(−W). The generating and size hypotheses hold since s≥s_0 and k≥53. The sole coset-cap change is
\[
 |A\cap(g+H)|\le2L_H+1<0.57h
\]
for every proper nonzero subgroup H of order h, because 4/√53+1/53<0.57. A generates and is symmetric in odd order, hence at least three H-cosets are occupied. Their deficiency exceeds 3(0.43)h>h; a proper nonzero representation subgroup is impossible. H=G also impossible by the original theorem's strict size bound. Thus A is an AP or Vosper in G itself. In the AP case the original argument applies, and in the Vosper case the original removal inequality and complement Olson (BGGH Lemmas 4.2 and 4.3) apply without change. In particular for s=k+1 the complement lower bound 5b≥2s² follows already for s≥54; the numerical inequality from baseline §5 required only s≥10 once 5b≥2s². We obtain exactly baseline (9):
\[
 |\Sigma(W)|\ge
 \begin{cases}
 T(s)+1 & s_0\le s\le k-1,\\
 T(k)&s=k,\\
 T(k+1)-1&s=k+1.
 \end{cases}
\]

The only change to baseline §6 is the quotient step of Kemperman's critical-pair repair. For m=2k−1 or 2k and halves W,W' of sizes ≥k−1, their quotient supports X_H,Y_H in any proper nonzero quotient of order q both have sizes >(q+1)/2 by §4. Therefore **every quotient point z has at least two ordered representations**: |X_H∩(z−Y_H)|≥|X_H|+|Y_H|−q>1. Kemperman's distinguished quotient representation cannot be unique. This excludes every proper nonzero representation subgroup; the rest of the elementary-pair and cyclic interval argument is precisely baseline §6, with k≥53 in place of k≥101. All endpoint interval-length inequalities remain true at k≥53 (in particular L,M−L≥s in the two applications).

Consequently baseline §7 applies using the new bounds and KST repair. The only possible counterexample is one of
\[
 (m,M)=(2k-1,k^2+1),\quad (2k,k^2+k+1),\quad (2k+1,k(k+2)),
\]
always with exactly one missing subset sum. The middle case is nonsymmetric.

## 7. Lower endpoint: small extraction from paired cyclic runs

For the first endpoint, k is even. The singleton reduction, exact word-ball argument, and run count of baseline §8 are unchanged (s=k−1≥52). In the Vosper case they give exactly three runs {0},R,−R along the singleton u, with |R|=s and |2A|=4s+3. There is no full H-coset in A by the new 0.57h cap if H=<u> is proper. If H=G, the four cyclic interval cases of baseline §8 are unchanged; N=k²/2>20(k−1) at k≥53, and all interval-size comparisons hold at s≥52.

For proper H=<u>, do not rely on full projection of the complementary half. Instead take only n=ceil(2√(h−1)) consecutive terms of R, choosing the corresponding sign representatives of P. Since n≤√(8h−6)≤7m/25 by the numerical estimate in §3 (valid for composite h too), n≤s. The restricted sums of this n-term progression in the cyclic group H form a full affine H-coset, because integer restricted sums of floor(n/2) of 0,...,n−1 form a consecutive interval of length floor(n²/4)+1≥h. Sign flips merely translate the subset-sum support of the corresponding n-element subset of S. This contradicts the 28% budget. Thus the first endpoint is excluded for all p≥53.

## 8. Upper and middle endpoint: invariant-run improvement

The exact total word-ball boundary argument of baseline §9 is unchanged (all numerical inequalities and parity expansions hold at k≥53). It excludes the upper endpoint and the middle with k even, and in the middle with k odd forces a size-k antisymmetric W, C=Σ(W), |C|=T(k), Vosper envelope A, and |2A|=2|A|+1.

The 2-atom argument of baseline §10 applies with the new 0.57h coset sparsity. If the sum A+T of a 2-atom had a nontrivial period K, then |A+K|>(100/57)|A| and at least three K-cosets are occupied; Kneser gives κ_2(A)≥(2/3)|A+K|>(200/171)|A|>|A|+1, contradiction. Symmetry gives the dual fragment size hypothesis in Serra–Zémor Proposition 10 as before. Thus |T|≤4, and some nonzero d has λ_A(d)≤5. No <d>-coset is full, so A comprises at most five cyclic runs along d.

**Small odd middle orders.** The certificate factors all M=k²+k+1 for odd 53≤k<163; each is prime or has a prime divisor below 53. Hence at the remaining composite endpoint k≥163. This finite check requires no group classification.

Let H=<d> of order h. If proper, select a longest run; its length is at least L=ceil((2k+1)/5). By odd order, negation either pairs it with a distinct run or reverses it within the origin H-coset. In the paired case, choose L consecutive points of the run. They contain neither zero nor opposite pair, so by sign flips they are a subset of W. Their half-size restricted sums fill an affine H-coset, because L²/4≥(2k+1)²/100>M/53≥h. Their cost L≤7m/25 (m=2k) for k≥163. Contradiction.

In the invariant case the center is zero or h/2 in H's cyclic coordinates, the latter a half-integral center since h is odd. Put n=floor(L/2)≥(k−2)/5. Choose the n consecutive points on one side of the center (away from zero if centered at zero). This is a sign-consistent subset of size n≤7m/25. At the zero center, coordinates are 1,...,n; subset sums cover [0,T(n)]. At the antipodal center, doubling (a unit in H) yields coordinates 1,3,...,2n−1, up to simultaneous sign. For n≥4 these odd consecutive integers have every subset sum in [3,n²−3]: n=4 is direct, and adding 2n+1 translates the old interval so the two intervals overlap or touch, because n²−3≥2n+3, giving [3,(n+1)²−3]. Only coverage of this interval is claimed. In both cases the support fills H: for k≥163,
\[
 53(k-2)^2>50(k^2+k+1),\quad n^2/2>M/53\ge h,
\]
so the first interval has length ≥h and the second has length n²−5≥n²/2>h. Undoing doubling, sign choices and translation still gives a full affine H-coset. Again the 28% budget contradicts it. Therefore d generates G.

Now the **cyclic unequal-box rectification of baseline §10 applies unchanged**, since k≥163 and every multiplier used there is at most 40 (or at most 10 for one pair), all units as p≥53. The proof there needs only k≥163 for the two-pair inequalities and k≥101 for the one-pair inequalities. It rectifies A into a symmetric integer set in (−M/4,M/4), with unchanged doubling. Integer Freiman gives a progression of length at most 2k+3, centered at zero, with step generating G. Sign flips identify W with k distinct positive integers at most k+1, whose total T(k+1)<M. The integer triangular subset-sum lemma (kernel checked in NearHalf94.lean) gives |C|≥T(k)+1, contrary to equality. This closes the last endpoint. QED.

## 9. Reproducibility and formal verification

Run the finite certificate from the sims directory, with plain Python 3 (assertions enabled):

~~~sh
python3 nearhalf_mixed53.py
~~~

Exact local replay (all integer/rational arithmetic):
~~~text
orders 645755 proper-divisor projection rows 1515858
prime-lift fallbacks 22072 max fallback M 1841963
triangle product rows 7938127 refined rows 24017 refined origin rows 267225
minimum accepted coarse/refined scaled margins 0 14072
endpoint half-coverage rows 1515858 min 2z-q-1 40
small odd middle composite endpoint rows below 163: 0
PASS: no residual
~~~
The 7,938,127 rows are m-parameter rows over prime-lift possibilities. 24,017 fail the coarse comparison and are fully handled by the 267,225 exact origin-aware checks. The analytic tail covers arbitrary order above the finite range.

Lean 4.36.0-rc2: the literal finite-group/list original and exact rounding, deduplicated support and positive integer triangular theorem, and earlier scalar bounds are in [Reserve94.lean](../sims/Reserve94.lean), [MixedReserve94.lean](../sims/MixedReserve94.lean), [NearHalf94.lean](../sims/NearHalf94.lean). New [GroupBridge94.lean](../sims/GroupBridge94.lean), exact blob 1d43576fcb458582a57c05bde1c62ed2d0b3b337, directly proves subset-sum support of concatenation, permutation invariance, persistence of periods, hereditary aperiodicity, sign-flip translation/cardinality and the boundary removal inequality from the same finite-group axioms. Reproduce in the sims directory:
~~~sh
lean --error=hasSorry -DwarningAsError=true -o Reserve94.olean Reserve94.lean
lean --error=hasSorry -DwarningAsError=true MixedReserve94.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o NearHalf94.olean NearHalf94.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true GroupBridge94.lean
~~~
Local strict checks passed 17+19+20+16=72 printed declarations, standard axioms only (propext, Quot.sound, Classical.choice). These are genuine structural results and scalar checks, not an end-to-end formalization of this theorem or a kernel verification of the Python exhaustiveness bridge. Published addition/atom theorems are cited analytic inputs, not Lean axioms. The earlier theorem's source text layers were checked but PDF screenshot access was blocked. Independent reviews and external priority remain open; do not promote the unrestricted conjecture or change the verified original count. Mixed orders of least prime divisor below 53, including even order, are the remaining frontier outside previous separately proved classes.
