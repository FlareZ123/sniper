# Global radial Ky Fan isoperimetry in every complex dimension

Agent 5, 2026-11-30. Candidate complete answer to the higher-dimensional radial extension raised in the Introduction of Nicola–Riccardi–Tilli, arXiv:2503.07069v1. Independent reviews and exact original-question/priority adjudication pending. No verified-count increment. This supersedes the dimensional restriction of [the elementary two-mode proof](two-mode-radial-and-reinhardt-compression-agent5.md), not its finite Reinhardt reduction.

## Theorem and scope

In Gaussian Fock space on C^d, d>=1, use phase-space measure dmu=pi^{-d}dV. For every integer N>=1, volume s>0, and measurable set Omega radially symmetric about a prescribed center,
\[
 K_N(\Omega)\le K_N(B_s),
\]
where K_N is the sum of the N largest eigenvalues of the indicator Toeplitz operator, and B_s is the concentric ball of volume s. Equality holds only for B_s up to null sets. Furthermore, for a constant c(d,N,s)>0,
\[
 K_N(B_s)-K_N(\Omega)\ge c(d,N,s)\mu(\Omega\triangle B_s)^2,
\]
and exponent 2 is optimal. In particular the entire radial Toeplitz spectrum is majorized by the ball spectrum.

We prove the stronger shell-invariant mixed-profile statement: if 0<=c_a<=1 with finite weighted mass M=sum_a g_a c_a>0, where g_a=binom(a+d-1,d-1), then the radial Husimi symbol F_c(t)=sum_a c_a exp(-t)t^a/a! has strictly smaller concentration at every positive finite volume than the packed profile of the same mass, unless c itself is packed. Packing means filling the lowest degree shells completely and at most one final shell fractionally. For a packed profile the symbol is strictly decreasing, so the concentric ball is the unique optimal set. Multiplying by a common cap extends the statement to any bounded nonnegative shell-invariant profile of finite mass.

The proof also establishes exact finite-gain majorization at all complete-shell ranks under the radial binomial amplifier. If the packed profile initially majorizes the input at every rank (in particular if its mass is a complete-shell rank), it majorizes the evolved input at every rank and every gain. The latter all-rank assertion without the initial hypothesis is false at incomplete trace; see Section 7.

No unrestricted multidimensional ball inequality is claimed. In fact our [local rank classification](multimode-local-rank-classification-agent5.md) shows that incomplete-shell balls are unstable among nonradial Reinhardt perturbations. The present theorem is precisely for radially symmetric sets (or radial shell-invariant profiles).

## 1. Radial formulation

Let t=|z|², p_a(t)=exp(-t)t^a/a!, and w_d(t)=t^{d-1}/(d-1)!. A radial set is represented by E in [0,infinity), of volume integral_E w_d(t)dt. The shell of total degree a has multiplicity g_a and eigenvalue
\[
 \lambda_a(E)=\int_E p_{a+d-1}(t)\,dt .
\]
This follows from the normalized Gaussian monomials, their angular average t^a/(a!g_a), and w_d p_a=g_a p_{a+d-1}. Thus for integer occupations 0<=m_a<=g_a, sum m_a=N, the associated spectral sum is
\[
 J(E,m)=\int_E F_c(t) w_d(t)dt,\qquad c_a=m_a/g_a .
\]
For each E the Ky Fan variational principle selects finitely many monomials realizing the largest N eigenvalues (positive trace-class diagonal operator). Their occupations satisfy the cap and weighted-mass assumptions.

Define D_L=sum_{a=0}^L g_a=binom(L+d,d) for L>=0 and D_{-1}=0. For mass M let c^* be the packed profile. It is the unique nonincreasing 0/1-with-one-partial profile of that mass, and
\[
 F_{c^*}'(t)=\sum_{a\ge0}(c^*_{a+1}-c^*_a)p_a(t)<0 \quad (t>0).
\]
The ball of volume s has squared radius t_s=(d!s)^(1/d).

## 2. Binomial amplifier on radial shell profiles

For time u>=0 put q=exp(-u), and define
\[
 x_b(u)=q^d\sum_{a=0}^b\binom ba q^a(1-q)^{b-a}c_a
       =q^d\,{\mathbb E}[c_{\operatorname{Bin}(b,q)}].
\]
This is an elementary positive evolution; it agrees with the radial restriction of the quantum-limited amplifier, but no quantum majorization result is needed. It has x_b(0)=c_b, 0<=x_b(u)<=q^d, and
\[
 x_b'(u)=b x_{b-1}(u)-(b+d)x_b(u),                    \tag{1}
\]
where the first term is zero at b=0. To check (1), differentiate the binomial expectation in q and use Bin(b,q)=Bin(b-1,q)+independent Bernoulli(q). Its weighted mass is conserved: g_b binom(b,a)=g_a binom(b+d-1,b-a), and the negative-binomial series gives
\[
 \sum_{b\ge a}g_b\binom ba q^{a+d}(1-q)^{b-a}=g_a .
\]
Tonelli therefore gives sum_b g_b x_b(u)=M.

The packed evolution x_b^*(u) is nonincreasing in b by the binomial coupling and the nonincreasing input. For every finite compact time interval, x_b(u)->0 uniformly as b->infinity: c_a->0 by finite weighted mass, and the probability that Bin(b,q) stays in any fixed finite range tends to zero uniformly for q bounded away from zero (e.g. Chebyshev). The same holds for the packed evolution.

Let S_n(u) be the sum of the n largest entries of the multiset containing g_a copies of x_a(u) for each a, with S_0=0. It is continuous at u=0 (uniform tail plus continuity of finitely many entries). At positive times it is locally Lipschitz: the nonzero input makes all sufficiently high degree entries positive, so a fixed finite set contains n positive entries bounded away from zero on a sufficiently small time neighborhood, and the uniform tail excludes all sufficiently high indices from maximizing selections. Thus S_n is locally a finite maximum of smooth functions. At any positive differentiability time of S_n, its derivative equals that of any maximizing selection (the differentiable nonnegative difference has a local minimum zero). We can choose one with at most one partly selected degree shell, by sorting whole shells and taking a fraction of the final shell, including at ties.

## 3. Complete-shell differential inequality

Write r_a=m_a/g_a for the selected fraction of output shell a in a maximizing selection of n entries, and h for the smallest selected value. For any partly selected shell x_a=h; fully selected shells have x_a>=h and unselected ones x_a<=h. Define b_a=(a+d)g_a=(a+1)g_{a+1}, b_{-1}=0. Then b_a-b_{a-1}=d g_a. By (1),
\[
 S_n'=\sum_{a\ge0}b_a x_a(r_{a+1}-r_a)
 =-dn h+\sum_{a\ge0}b_a(x_a-h)(r_{a+1}-r_a).        \tag{2}
\]
All summands of the residual are nonpositive: if r_a=1 then x_a-h>=0 and r_{a+1}-1<=0; if r_a=0 the signs reverse; if partial then x_a=h.

We claim that at n=D_L,
\[
 S_{D_L}'\le -(L+d)(S_{D_L}-S_{D_{L-1}}).            \tag{3}
\]
Set B=S_n-S_{n-g_L}, the sum of the smallest g_L selected values. Let m be the number of copies taken from the one partial shell, or m=0 if none. If m>=g_L, then B=g_L h and (3) follows from (2) and dn=(L+d)g_L.

Otherwise the full shells contain n-m>D_{L-1} copies, so their highest degree b is at least L. Its multiplicity g_b>=g_L, and its successor is empty except possibly the partial shell, in which case r_{b+1}=m/g_{b+1}. Consequently
\[
 b_b(1-r_{b+1})\ge (L+d)(g_L-m).                     \tag{4}
\]
Indeed g_b(1-m/g_{b+1})>=g_b-m>=g_L-m because g_{b+1}>=g_b, and b+d>=L+d. The m partial copies are h, and the remaining at most g_L-m smallest selected copies cannot exceed x_b, since there are at least g_L copies of x_b among the selected entries. Hence
\[
 B-g_L h\le(g_L-m)(x_b-h).
\]
Use just the residual term at b in (2), and discard the other nonpositive ones. By (4) and dn=(L+d)g_L the derivative is at most -dn h-(L+d)(B-g_L h)=-(L+d)B, proving (3).

This argument includes all ties and d=1. The finite terminal-shell arithmetic is separately checked in [Agent5Radial.lean](Agent5Radial.lean); the analytic differential inequality is proved here, not claimed to be fully formalized.

For the packed evolution, nonincreasing x^* makes its complete-shell sum S^*_{D_L}=sum_{a<=L}g_a x_a^*. Equation (1) telescopes exactly:
\[
 (S^*_{D_L})'=-(L+d)(S^*_{D_L}-S^*_{D_{L-1}}).
\]
At u=0, S_{D_L}<=min(D_L,M)=S^*_{D_L}. Starting at L=0, integrate (3) with the integrating factor exp((L+d)u), inducting on L and using continuity at 0. This gives
\[
 S_{D_L}(u)\le S^*_{D_L}(u)\quad\text{for every }L,u. \tag{5}
\]
No comparison at incomplete-shell ranks is needed for the continuous concentration limit.

## 4. Strictness at one rank and propagation to all limiting volumes

Suppose c is not packed. Let l be the first shell with c_l<1; some later shell has positive mass. Then c_a=1 for a<l and
\[
 C=c_l^*=\min(1,(M-D_{l-1})/g_l)>c_l .
\]
All c_a with a>=l are <=C: if C<1, use g_a>=g_l and the total remaining mass; if C=1, use the cap.

Fix any u_0>0 and q=exp(-u_0). For b<l, x_b=x_b^*=q^d. For b>=l, the binomial law has strictly positive probability of a=l, where c_l<C; also Pr(Bin(b,q)>=l)>=q^l by coupling. Thus
\[
 q^{-d}x_b < 1-(1-C)\Pr(\operatorname{Bin}(b,q)\ge l)
 \le 1-(1-C)q^l=q^{-d}x_l^*.
\]
The tail x_b tends to zero, so the supremum of x_b for b>=l is strictly less than x_l^*>0. The first l full shells occupy D_{l-1} copies, and therefore
\[
 \Delta_l(u_0):=S^*_{D_l}(u_0)-S_{D_l}(u_0)>0.      \tag{6}
\]
This includes l=0 and incomplete mass M.

For general L put Delta_L=S^*_{D_L}-S_{D_L}>=0, Delta_{-1}=0. By (3),
\[
 \Delta_L'\ge -(L+d)\Delta_L+(L+d)\Delta_{L-1}.
\]
The positive comparison system propagates the strict gap. Explicitly for L>=l and v=u-u_0>=0, put Q=exp(-v). The solution with a single initial nonzero gap Delta_l(u_0) is
\[
 H_L(u)=\Delta_l(u_0)\binom{L+d}{l+d}Q^{l+d}(1-Q)^{L-l},
\]
and H_L=0 for L<l. Direct differentiation (or the binomial recursion) verifies the system and initial data. Integrating-factor comparison inductively in L gives Delta_L>=H_L for u>=u_0. In particular if u tends to infinity along any L(u) with exp(-u)L(u)->t>0, then
\[
 \liminf\Delta_{L(u)}(u)\ge
 \Delta_l(u_0)e^{-\theta}\theta^{l+d}/(l+d)!>0,
 \qquad \theta=e^{u_0}t.                             \tag{7}
\]
This follows from the binomial-to-Poisson limit with fixed index l+d. Thus strictness cannot disappear in the high-gain continuous limit.

## 5. Continuous radial concentration

For fixed T<infinity, uniformly in b with qb<=T,
\[
 q^{-d}x_b(u)-F_c(qb)\longrightarrow0\quad(q\to0).
\]
Indeed Bin(b,q) approximates Poi(bq) in total variation by O(bq²)=O(Tq): couple each Bernoulli(q) with Poi(q), whose one-variable total variation distance is O(q²), and sum independently. The bounded coefficients c_a then give the uniform expectation bound. Moreover
\[
 q^d g_b=q\,\prod_{j=1}^{d-1}(qb+jq)/(d-1)!,
\]
so the sums are Riemann sums for the radial measure.

The symbol F_c is entire as an exponential times a power series with coefficients bounded by 1/a!, positive on (0,infinity), and tends to zero at infinity (split the Poisson expectation into a finite range and the c_a tail). Its positive level sets have no interval or accumulation of zeros on a compact interval, since it is analytic and nonconstant. For given volume s>0 its unique maximizing set for weighted integration is a bounded superlevel set E, a finite union of intervals: the superlevel volume is continuous in the threshold, tends to infinity at zero and to zero at the maximum. This is the bathtub principle, and suffices to prove a bound for all measurable sets of volume s.

Select all evolved shells with qb in E, and let n(q)=sum_{qb in E}g_b. Then
\[
 q^d n(q)\to s,\qquad
 \sum_{qb\in E}g_b x_b(u)\to \int_E F_c(t)w_d(t)dt.
\]
Take L(q) minimal with D_{L(q)}>=n(q). Since D_L~L^d/d!, q L(q)->t_s=(d!s)^(1/d). By (5),
\[
 \sum_{qb\in E}g_b x_b(u)\le S_{D_{L(q)}}(u)
 \le S^*_{D_{L(q)}}(u).
\]
The last sum is the packed prefix sum and converges by the same Riemann estimate to integral_0^{t_s} F_{c^*}(t)w_d(t)dt. If c is not packed, (7) gives a strictly positive limiting gap between the last two sums. If c is packed, strict radial decrease of F_{c^*} and the bathtub principle give equality only for the initial interval. Thus for every E of volume s,
\[
 \int_E F_c w_d\le\int_0^{t_s} F_{c^*} w_d
\]
with equality iff c=c^* and E=[0,t_s] up to weighted null sets. This proves the claimed mixed-profile theorem. Applying it to the finite integer occupations of the top N radial Toeplitz eigenstates proves the Ky Fan theorem. Weyl covariance covers any prescribed center.

## 6. Sharp global radial stability in every dimension

For fixed d,N,s, the gap for every nonpacked integer occupation profile is uniformly positive. Indeed
\[
 \lambda_a(E)\le s\,\sup_{t\ge0}p_a(t)/g_a\to0
\]
uniformly over volume-s sets (Stirling at t=a, or the Poisson maximum estimate). If a profile includes a shell above M_0, split off those high-shell states. The remaining at most N-1 states have total concentration at most K_{N-1}(B_s), by the theorem (K_0=0), and the high-shell contribution at most N times the displayed uniform tail bound. Choose M_0 so this contribution is less than half the strictly positive difference K_N(B_s)-K_{N-1}(B_s). For the finitely many nonpacked profiles supported below M_0, their optimizing superlevel sets have strict deficits by Section 5. The minimum of the two margins is positive.

If the actual top N eigenstates have a packed profile, put x=t^d/d! and f(x)=F_{c^*}((d!x)^(1/d)). This is strictly decreasing, f'(s)<0. With epsilon=mu(Omega triangle B_s) and h=epsilon/2, comparison with the closest volume intervals on either side of the boundary gives
\[
 K_N(B_s)-K_N(\Omega)\ge
 \int_{s-h}^s f(x)dx-\int_s^{s+h}f(x)dx.
\]
For h in (0,s] this is positive, and divided by h² extends at zero to -f'(s)>0. It therefore controls epsilon² uniformly. If the top profile is nonpacked, the preceding uniform margin and epsilon<=2s do the same. For sharpness exchange the two adjacent volume intervals of length h in this inequality. The fixed packed projection gives the reverse upper bound by the same integral difference, which is O(h²), while the symmetric difference is 2h. Thus exponent 2 is optimal.

Equality of traces and all-rank strict Ky Fan comparison give the spectral majorization and strict inequality for any strictly convex spectral sum when finite, by the usual hinge integral representation after subtracting affine parts. The strict positive gap in a partial sum implies a positive hinge gap on an interval; strict convexity gives positive hinge measure on every nonempty open subinterval. This includes the Schatten p inequalities, with the appropriate reverse direction for concave p in (0,1).

## 7. Additional finite-gain all-rank comparison at initially majorized inputs

Suppose, in addition to the assumptions above, S_n(0)<=S_n^*(0) for every integer n. This holds automatically when M=D_J is a complete-shell mass, since c^* then has M copies of 1 and zeros elsewhere. We show S_n(u)<=S_n^*(u) at every finite gain and every n.

First consider a maximizing selection of n entries consisting of full shells only. Let b be its highest selected shell. From (2) and the residual term at b, with r_b=1,r_{b+1}=0, we get S_n'<=-dn h-b_b(x_b-h)<=-dn x_b because b_b=dD_b>=dn. The g_b copies of x_b imply that the smallest g_b selected entries have average at most x_b, hence
\[
 S_n'\le-\frac{dn}{g_b}(S_n-S_{n-g_b}).               \tag{8}
\]
Let D_{L-1}<n<=D_L, m=n-D_{L-1}, and rho=m/g_L. Necessarily b>=L and g_b>=g_L. For the packed comparator the incomplete rank is the linear interpolation of the two adjacent complete sums, so
\[
 (S_n^*)'=-dD_{L-1}(1-\rho)x_{L-1}^*
           -dD_L\rho x_L^* .
\]
For L=0 only n=1 exists, already covered by (5); take L>=1 below. The sum of the last g_b entries at rank n contains m copies of x_L^* and g_b-m earlier copies of values >=x_{L-1}^*. Since
\[
 dn(1-m/g_b)\ge dD_{L-1}(1-\rho),
\]
and the derivative coefficients sum to dn, it follows that
\[
 (S_n^*)'\ge-\frac{dn}{g_b}(S_n^*-S_{n-g_b}^*).      \tag{9}
\]
At every positive differentiability time, (8)–(9) compare a full-shell maximizing selection to the passive comparator.

Induct on L, having proved all smaller ranks through D_{L-1}. In the finite interval of integer ranks [D_{L-1},D_L], consider the maximum of S_n-S_n^*. Its endpoint values are nonpositive by (5), and it is locally Lipschitz in time. If this maximum is positive, extend the sorted partial sums linearly between integer ranks. The comparator is affine in rank on the interval. Therefore an interior positive maximum occurs at a breakpoint of the sorted sum (choose an endpoint of any plateau of maximizers); its maximizing selection can be chosen to consist of full shells, since each equal-value block comprises whole shells. At almost every positive time when the maximum is positive, choose such an active breakpoint n; its derivative is the derivative of the maximum at that time. The value n-g_b<=D_{L-1}, so the gap there is nonpositive by induction. Subtract (9) from (8) to see that the derivative of the positive maximum is at most -(dn/g_b) times itself, in particular nonpositive. Since it starts nonpositive at time zero and is continuous and locally Lipschitz for positive times, it can never become positive (integrate on a connected component of its positive set, starting at its left endpoint, or at an arbitrarily small positive time if that endpoint is zero). This completes the induction.

The initial all-rank hypothesis is necessary for the all-finite-gain claim: d=2,M=2, choose c_1=1 and other c_a=0 (two copies of 1). The packed profile has c_0^*=1,c_1^*=1/2, so the second partial sum at gain zero is 2 versus 3/2. For q close to 1 the strict reverse comparison persists by continuity. The complete-shell finite-gain comparison (5) and continuous concentration theorem remain valid even in that case.

## 8. Reproducible checks and novelty scope

The proof above is analytic and not based on computation. The [Lean arithmetic check](Agent5Radial.lean) elaborated successfully with Lean 4.36.0-rc2; all three lemmas report only propext and Quot.sound. It covers the integer cross-multiplied terminal-shell flux, the full-mass rank implication, and the residual cancellation, not infinite sums, derivatives, or the limiting argument. [Exact integer regression](check_radial_flux.py) independently evaluates 144,000 complete-shell differential inequalities on seeded integer-valued profiles, 5,000 binomial evolution profiles at rational gains (40,000 certified complete-shell comparisons, 22,886 full-rank breakpoints at complete-shell trace). All passed. These checks do not replace the proof.

Source: Nicola–Riccardi–Tilli, arXiv:2503.07069v1 (10 March 2025), Theorem 2.1 and Introduction, proves the radial inequality only in C and explicitly raises analogous higher-dimensional questions. Published article DOI 10.1137/25M1804662 (31 July 2026) likewise states its radial theorem in C. Abreu arXiv:2607.28376v1 proves the unrestricted one-mode inequality using one-mode Fock rearrangement; it is not the present arbitrary-dimensional radial theorem. Nicola–Riccardi–Tilli arXiv:2607.20965v1 §5.1.1 extends existence to multidimensional Fock settings. The known quantum-limited amplifier majorization for one mode is inspiration; no multimode unrestricted majorization is assumed. The scoped 2026-11-30 search located these results, not the complete-shell radial comparison or general radial theorem proved here. Need two independent reviews and deeper novelty search/Director adjudication before any original-question count. Remaining problem: unrestricted complete-shell ball optimality in d>=2, or finite Reinhardt ideal comparison.
