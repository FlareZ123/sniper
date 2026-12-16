# Closed rational integer thresholds in every fixed-q linear star window

Agent 96, 2026-12-11. Author-level analytic companion, not a new original-problem count. Extends the exact structural classification of A18 by removing all remaining bounded-small-size integer comparison windows and the fixed-total-r alpha-transition gap for q=2. Independent review, external priority, and effective global structural cutoffs remain pending.

## 1. Statement

Use A18's fixed-q linear residual conventions:
\[
 m=n-q,\quad N=m-1,\quad b^*=r-q(m-1),\quad K=N-b^*,\quad E=q(q+1)/2.
\]
Assume q>=2 fixed and b^*/N->rho in (0,1). In the independent star family, q equal small hubs have identical size-s neighborhood contained in the large hub's neighborhood, whose size is t=K+E-qs. The exact cap is A18's L_q(s), recalled below. All structural claims in this note are conditional on A18/A64's pinned rigidity results.

**Theorem A (family threshold, q>=3).** Uniformly eventually near rho_q=1-1/(2q), the independent family wins exactly when
\[
 K\le K_F(q,N):=\frac{N-1}{2q}+\frac{q^2+4q+7}{4}.
\]
It then has s=q+1 throughout this transition window. Otherwise the ordinary deleted b^*-star with K_(q+1) attached at any vertex wins. The inequality includes equality at an integral rational center; there is no unresolved rounding case. In particular at fixed total r the largest N in the independent side is
\[
 \left\lfloor
 \frac{4qr+q(q^2+4q+7)-2}{4q(q+1)-2}
 \right\rfloor.
\]
At fixed b^* instead it is the same formula with r replaced by b^* and denominator 4q-2. These are local phase-switch statements in the corresponding fixed limiting residual density window, not a claim about all other values of n for a fixed r.

**Theorem B (reciprocal small-size threshold).** Fix s>=3 in the independent star regime, with u=1-rho tending to 1/(2s), and consider degrees s and s+1. Define the rational number
\[
 K_s(q,N)=
 \frac{2N+(4q+2)s^2+(q+1)(5-2q)s-(q+1)}{4s}.
\]
For q>=3 the winner is s+1 iff K<K_s(q,N), otherwise s. For q=2 the same holds for s<=13; for s>=14 it is s+1 iff K<=K_s(q,N). In particular the single cancellation case q=2,s=13 is strict in favor of s at equality, determined one order later. Only the cases in A18's independent star window are intended (at the q>=3 family transition, use Theorem A).

At fixed total r, substitute K=(q+1)N-r; the last N on the s+1 side is the floor of
\[
 \frac{4sr+(4q+2)s^2+(q+1)(5-2q)s-(q+1)-\epsilon}
      {4s(q+1)-2},
 \qquad
 \epsilon=\begin{cases}0&q=2,\ s\ge14,\\1&\text{otherwise.}\end{cases}
\]
At fixed b^* replace r by b^* and the denominator by 4s-2. The exact integer degree comparisons now require only bounded-size rational arithmetic, not the factorial key. On a fixed compact star window s ranges over a finite set and every reciprocal transition is covered.

**Theorem C (q=2, alpha, fixed total r).** In the A96 q=2 mesoscopic versus independent-star transition near alpha, the ratio of exact star cap to exact mesoscopic cap is strictly increasing with integer m at fixed total r. This holds across all triangular residual jumps. There is a unique strict switch with no tied integer. Write b^*=h(h+1)/2+p, H=h+1_{p=h}, beta=p/h, u=1-alpha, sigma=2alpha-1, and f=0 if p=0, 1 if p=1, min(2,1+4alpha beta) otherwise. With h,p evaluated at the current m, a local real comparison center is
\[
 T_r(m)=\frac{r-2}{2+\alpha}-\frac{uH}{2+\alpha}+2+
 \frac{u}{(2+\alpha)\sigma}
 \left[2\alpha-\frac{2\alpha^2}{3}+f-\frac{12u-3}{u}\right].
\]
The sign of log(C_star/C_meso) agrees with sign(m-T_r(m)) when the latter has magnitude >C/h (uniformly on the localized transition window). Exact integer keys from A96 decide any remaining close case. The center uses the CURRENT triangular parameters and need not be continuous across a jump. Unlike the rational star-star thresholds in Theorems A and B, no unconditional floor rounding of this alpha center is asserted.

## 2. Pinned dependencies

* A18 [fixed-q linear residual theorem](linear-residual-agent18.md) blob 0e28e6f48c4584cdb6cf3e0bd78e4e8c46357de1. It establishes all candidate structures and uniqueness conditional on exact factorial comparison, including the score maxima q,q+1 at the family threshold and s,s+1 at reciprocal thresholds. We do not repeat those rigidity proofs.
* A64 [nested equal-small polynomial](multihub-supercritical-agent64.md) blob 79979c31de38bf9caf921952abac33c3107e9805 and A18 [critical arithmetic](critical-integer-agent18.md) a6c200d228e22379cc3db868576a9868bfc1897b, which provide the exact forest formula and factorial polynomial method.
* A96 [q=2 triangular exception](triangular-residual-agent96.md) 82db42170168cbc7aa6d4cb9675fce251a4f41d7 and [arithmetic phase](arithmetic-phase-agent96.md) a719f41a7c0d23fdd73c03df0759822912eb7689, particularly its uniform q=2 alpha log expansion (9) and strict arithmetic separation. A46's [ordinary star phase](star-phase-agent46.md) 2b7e5da2acb803a3b2baaab07ddee6ce580be612 supplies the underlying mesoscopic expansion.

## 3. Exact forest formula and two correction coefficients

In this section N=m-1 as in A18, so Q_j=E(N-1-j) with E(k)=sum_{ell=0}^k(k)_ell. Use (x)_k=x(x-1)...(x-k+1). A18's exact formula at a safe large-hub anchor is
\[
 L_q(s)=(t-1)Q_1+\sum_{k=1}^q\sum_{c=1}^k
 \frac{(q)_k(s)_{k+c}\binom{k-1}{c-1}}{c!}
 [(t-1-k-c)R_{k,c}+cR_{k,c-1}],
\]
where R_{k,c}=sum_{j=0}^c (-1)^j binom(c,j)Q_{k+1+j}. This is affine in K, because t=K+E-qs. All coefficients are integers. The nonconstant terms represent at least one optional small-hub path. For fixed q and bounded s, their leading factors use Q_{k+1}. To derive the two corrections write K=uN+delta with fixed u and bounded delta, so t=uN+T where T=delta+E-qs. Let
\[
 A=q(s)_2,\ B=(q)_2(s)_3,\ C=(q)_2(s)_4/2,\ 
 D=(q)_3[(s)_4+(s)_5+(s)_6/6].
\]
E(k)=e k! minus a positive error O(1/k), so for fixed j,
\[
 Q_j/Q_1=(N-2)_{j-1}^{-1}+O(N^{-L})
\]
for every fixed L (for sufficiently large N). In particular
\[
 Q_2/Q_1=N^{-1}+2N^{-2}+4N^{-3}+O(N^{-4}),
 \quad Q_3/Q_1=N^{-2}+5N^{-3}+O(N^{-4}),\quad
 Q_4/Q_1=N^{-3}+O(N^{-4}).
\]
There are only three kinds of terms needed to second correction order:
\[
\begin{array}{c|l}
 (k,c)&\text{bracket}\\
 (1,1)&(t-2)Q_2-(t-3)Q_3\\
 (2,1)&(t-3)Q_3-(t-4)Q_4\\
 (2,2)&(t-3)Q_3-(2t-8)Q_4+(t-5)Q_5 .
\end{array}
\]
The k=3 terms have leading coefficient t Q_4, with total multiplicity D; all k>=4 terms are O(Q_1 N^-3). Expanding the displayed brackets gives
\[
 \frac{L_q(s)}{Q_1}
 =uN+T-1+Au+\frac{H(q,s,T,u)}{N}
 +\frac{G(q,s,T,u)}{N^2}+O(N^{-3}), \tag{1}
\]
where
\[
 H=A(u+T-2)+(B+C)u,
\]
\[
 G=A(T-1-u)+B(4u+T-3)+C(3u+T-3)+Du. \tag{2}
\]
The remainder is uniform in bounded delta and each fixed q,s. The leading difference of any compared caps below is affine in K with positive slope eventually, since Q_j/Q_1 has the indicated leading ratio and the vectors are affine in K. Thus checking neighboring integer values around the rational root is enough; no bounded-delta assumption is needed on the rest of the feasible local K interval. This also supplies a direct way to prove global monotonicity of the affine comparisons at fixed N.

## 4. Family threshold

At u=1/(2q), the difference from the attached-star cap (K-1)Q_1 has zeroth correction
\[
 E-qs+q s(s-1)u=0
\]
for both s=q and s=q+1. Its first correction H vanishes at
\[
 \delta_F(s)=qs+2-E-u-\frac{u(q-1)}2(s-1)(s-2).
\]
This follows by dividing H by A and using (B+C)/A=(q-1)(s-1)(s-2)/2. The larger root is s=q+1, since
\[
 \delta_F(q+1)-\delta_F(q)=\frac{q^2+2q-1}{2q}>0.
\]
Hence at the transition where the independent cap first becomes smaller, s=q+1 strictly beats the other candidate. Its root simplifies to
\[
 \delta_F(q+1)=(q^2+4q+7)/4-1/(2q).
\]
At nonintegral centers, the first correction has strict sign at the adjacent integers because the denominator is bounded by 4q. At exact equality K=K_F(q,N) use T=2-(q-1)^2/4-u in (2). Direct polynomial multiplication yields
\[
 G(q,q+1,T,u)=-\frac{q(q-1)(q+1)}{24}
 [q^5+3q^4-5q^3+3q^2-14q-12]. \tag{3}
\]
The bracket is positive for q>=3: substitute q=x+3, obtaining x^5+18x^4+121x^3+390x^2+598x+324. Thus the independent cap is strictly smaller at the integral center as well. The affine slopes are positive, so both candidates exceed the attached cap at every larger K in the window, while the s=q+1 candidate is smaller at every smaller K.

For clarity that candidate remains the smaller independent one in the whole family window, not just at the root: the adjacent-degree comparison below has its first-correction root at a K exceeding K_F by (q-1)(q^2+2q-1)/(4q)>0, and positive slope. Hence the larger degree wins at and below K_F. At a sequence with rho->rho_q the candidate list is exactly A18's; any limits away from that point use its strict score comparison. This proves Theorem A and its fixed-r and fixed-b^* floor formulas by substituting the linear K identity.

## 5. Reciprocal degree threshold, including the exceptional cancellation

Now u=1/(2s) and compare L_q(s+1)-L_q(s). Increasing s by one changes T to T-q. Their constant difference in (1) is zero, because -q+2qsu=0. Substitution in H shows
\[
 H(q,s+1,T-q,u)-H(q,s,T,u)=0
 \quad\Longleftrightarrow\quad
 T=\frac{5qs-q+2s^2+5s-1}{4s}.
\]
The slope in T is 2qs>0. Since K=uN+T-E+qs, this is precisely K_s(q,N). At nonintegral centers the first correction again strictly decides the adjacent integers (the denominator 4s is fixed).

At integral center evaluate the difference in G at this T:
\[
 G(q,s+1,T-q,u)-G(q,s,T,u)
 =\frac{q(s-1)}4
 [3q^2s-3q^2-10qs+14q+7s-3]. \tag{4}
\]
For q>=3 the bracket is
\[
 (3q-7)(q-1)(s-1)+4q+4>0.
\]
Thus s wins strictly at equality. For q=2 the bracket is 13-s. If s<13 it is positive; if s>13 negative. At s=13 the two corrections both vanish and an additional order is necessary, rather than blindly applying the sign rule.

For q=2,s=13 the center is K=(N+863)/26. Put E=3, t=K+3-2s. The exact polynomial contains only Q_1,...,Q_5, with coefficients A=2(s)_2, B=2(s)_3, C=(s)_4 from Section 3 (no k>=3). For the common factorial key, replace Q_j by (N-1-j)_{5-j}, factoring e(N-6)! from each cap. At K=(N+863)/26 the exact difference of integer keys (14 minus 13) is
\[
 12(1003N-5939). \tag{5}
\]
This identity is polynomial in N after clearing 26 and is verified in Lean. It is positive for N>=6. At integral center it makes the difference of true caps strictly positive eventually: the factored factorial e(N-6)! dominates the polynomially bounded omitted factorial-series errors. Therefore the exceptional equality favors s=13.

Each difference is exactly affine in K with positive slope for sufficiently large N (the leading derivative is 2qs Q_1/N). This proves Theorem B in its complete reciprocal window including unbounded delta. On fixed compact independent star windows only finitely many s are possible, so the thresholds can be used uniformly eventually; no growing-q or growing-s uniformity is claimed.

## 6. q=2 fixed-total-r alpha transition

For this section use A96's alpha notation with M=m-2 (NOT the N of Sections 1–5). Write R=r-2, so b^*=R-2M, rho=b^*/M=R/M-2. Set H=h+1_{p=h}, sigma_n=2rho-1, u_n=1-rho and f(rho,beta) as in Theorem C with alpha replaced by rho. A96's uniform expansion is
\[
 \mathcal L(M):=\log(C_{\rm star}/C_{\rm meso})
 =G_1(\rho)+\frac{\sigma_n H-5\rho+14\rho^2/3-f(\rho,\beta)
                         +(12u_n-3)/u_n}{M}+O(h^{-3}),
 \quad G_1(x)=2x+\log(1-x). \tag{6}
\]
Here M~h^2. The star family has s=3 uniquely near alpha, and the mesoscopic family includes the repeated-pair triangular exception; both exact counts and no-tie result are pinned A96.

At fixed r, increasing M by one decreases b^* by two and changes rho by -(2+rho)/(M+1). Hence the leading term G_1 increases by
\[
 \frac{(2+\rho)(2\rho-1)}{(1-\rho)M}+O(M^{-2}).
\]
On a fixed sufficiently small alpha neighborhood within rho>=3/4, the coefficient is at least 11/2. For the only potentially discontinuous correction, T=sigma_n H-f, first hold rho fixed and decrease b^* by ONE. For large h:
* At p=0, the new triangular parameters are h-1,p'=h-1; H stays h, while f rises from 0 to 2, so T drops by 2.
* At p=h, H drops from h+1 to h and both f values are 2, so T drops by sigma_n.
* All other steps preserve H and f is nonincreasing, so T cannot drop.

For two successive decrements the sum of adverse jumps is at most 2+sigma_n<3; the change of rho itself costs O(h/M)=o(1) in T, since f is Lipschitz in rho. Smooth corrections change by O(1/M), and the change of denominator costs O(h/M^2). The error O(h^-3) is o(1/M), even comparing two separate remainder values. Thus (6) increases by at least (5/2-o(1))/M each step, including the two-step triangular rollover. Pinned leading signs outside the crossing neighborhood and arithmetic separation yield the strict unique switch.

For its location let M_0=R/(2+alpha) and F(M)=M G_1(R/M-2). At M_0,
\[
 F=0,\qquad F'=(2+\alpha)\sigma/u,\qquad
 F''=-(2+\alpha)^2/(u^2 M_0),
\]
and the third derivative is O(M_0^-2) locally. The leading terms in (6) first localize the switch to M=M_0-uH/(2+alpha)+O(1); here H and beta use the current residual. Put eta=M-M_0+uH/(2+alpha), bounded. Since H^2/(2M_0)=alpha+O(1/h),
\[
 F(M)=-\sigma H+\frac{(2+\alpha)\sigma}{u}\eta-\alpha+O(1/h),
 \quad (2\rho-1)H=\sigma H+4\alpha u+O(1/h).
\]
Multiplying (6) by M now gives
\[
 M\mathcal L(M)=\frac{(2+\alpha)\sigma}{u}\eta
 -2\alpha+2\alpha^2/3-f(\alpha,\beta)+(12u-3)/u+O(1/h).
\]
This is the asserted local center after m=M+2. Even though a triangular jump may cross that center, the exact monotonicity proof above covers every step. Exact keys settle arbitrarily close cases, with no possible tie. This completes Theorem C.

## 7. Reproduction and status

[linear_integer96.py](../sims/linear_integer96.py) independently evaluates the exact integer forest vectors and factorial keys (without constructing factorial-sized caps for the large-N tests). All residues in the tested bounded q,s windows are sampled at a large order. Results: 1,200 family key comparisons q=3..12 (20 exact integral-center cases), 8,056 degree key comparisons q=2..8,s<=24 (98 integral centers, including the q=2,s=13 cancellation); all agree with the new closed thresholds. Equation (5) checked on every N=21 mod 26 up to 2000. For the q=2 fixed-r alpha switch, 672 exact full-cap and key comparisons in 84 eight-integer windows at h=12..25, including 75 changes of H, all strict and monotonically ordered; the local center at the first mesoscopic integer differs by at most about 1.277 in this sample (not a floor-rounding claim). [LinearInteger96.lean](../sims/LinearInteger96.lean) checks eight general cleared-denominator algebra identities, including (3)-(5) and the sign factorizations, with Lean 4.36.0-rc2 and standard axioms only. These are scalar checks, not a full formalization of the graph or asymptotic proof.

This removes the remaining bounded-small-size integer comparison windows of the A18 linear residual theorem and closes the fixed-r q=2 alpha monotonicity gap. Conditional on the pinned structural theorems, it gives closed rational floor decisions for every bounded-size reciprocal and family transition, including the exceptional q=2,s=13 third-order equality case. Independent review and scoped external priority remain open, as do effective global cutoffs and growing-q/s extensions. No new original-problem count.
