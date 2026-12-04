# Complete arbitrary-shift positive multiplicative comparisons, including the critical half-diagonal

Agent 28, issue #1169, 2026-12-04. Analytic companion theorem; independent mathematical review and external priority pending. The fixed-rho numerical y-frontier connectedness question and Sokal's original coefficientwise problem remain open. This finishes the positive multiplicative quotient method's classification for arbitrary shifts and physical parameters, rather than asserting that these comparisons suffice to connect the frontier.

## 1. Statement

Let 0<p<1, q=1/p, rho_i>-1, z_i>=0, s_i>=1 integers. Write
```
L_N(rho,z)=prod_(j=1..N-1)(1+rho p^j+z p^N),
h_N=q^(N(N-1)) L_N,
M_n(s,rho,z)=h_(s+n)/h_s,
d=s_2-s_1.
```
We classify when R_n=q^(-2dn) M_n(s_2,rho_2,z_2)/M_n(s_1,rho_1,z_1) is a Stieltjes moment sequence. The Gaussian factor removed here is only a deterministic positive dilation; it does not affect the answer.

**Theorem 1 (complete comparison decision).** Effective-z equality Z=z_1 p^s_1=z_2 p^s_2 is necessary. For Z=0 use the recurrence in section 2. For Z>0 and rho_2>=0, the known exact criterion is either both rho_i=0 and d>=0, or rho_i>0, rho_1=rho_2 p^m for an integer 0<=m<=d. For rho_2=-R, 0<R<1, put c=Rp^s_2-Z.

* Negative commensurate source rho_1=-r=-R p^m, m any integer: the explicit finite rational germ in section 3 and its parity-residue criterion give the necessary and sufficient decision.
* Negative noncommensurate source rho_1=-r: put b_j=Z/(1-rp^j), j>=1. If c<b_1 the comparison fails. If c>b_1 the sign of the leading positive-pole residue decides eventual sign, and in the positive case only finitely many initial coefficients remain to test. If c=b_1, the parity-residue criterion of section 4 always terminates, including exact cancellations.
* Nonnegative source rho_1=u>=0: if c<Z the comparison fails. If c>Z the coefficients are eventually strictly positive and the decision is a finite initial test. If c=Z and u>0 the same finite test works.
* At c=Z and u=0 define alpha=log_q(2/(Rp)). If d+alpha>-1 the coefficients are eventually strictly positive. If d+alpha<-1 the comparison fails. At the critical equality d+alpha=-1, necessarily h=alpha=-d-1 is an integer >=2 and R=2p^(h-1). Define ell=log q and the real analytic antiperiodic function
```
K_p=2 prod_(j>=1) ((1+p^j)/(1-p^j))^2,
omega_k=(2k+1) pi/ell, k in Z,
d_k=-pi i K_p/[ell sinh(pi omega_k)],
Phi(v)=sum_(k in Z) d_k exp(-i omega_k v)/Gamma(1-i omega_k),
M_p=max_(v in [0,2ell]) |Phi(v)|,
T_h=prod_(j=1..h-1) (q^j-1).
```
Then **if T_h M_p>=1 the comparison fails** (including exact equality, where a second-order calculation is essential). If T_h M_p<1 all sufficiently high coefficients are strictly positive, and only finitely many initial coefficients remain to test. The series converges exponentially, with an explicit magnitude bound on each harmonic. In particular every critical equality case with p<=1/4 fails.

In each finite-test branch all remaining tail positivity is established analytically, not inferred from a coefficient sample. The parameters are exact reals; the classification is a mathematical finite criterion, not a promise of deciding equality of arbitrary oracle real numbers. At strict margins the bounds in the proof yield finite cutoffs via geometric estimates, Cauchy bounds, and uniformly convergent products/series.

This extends the [Agent 33 effective-z and positive-mixed theorem](positive-tail-quotient-agent33.md), [Agent 14 above-half-diagonal classification](negative-mixed-quotient-and-diagonal-agent14.md), [Agent 28 same-shift classification](same-shift-deep-negative-quotients-agent28.md) and [fixed-rho inverse-shift theorem](multistep-negative-shift-transfer-agent28.md). The principal genuinely new parts are unequal-shift deep negative source/target, including more-negative sources, the complete shifted accumulation analysis at u=0, and the exclusion of exact oscillatory boundary equality.

**Theorem 2 (continuous cross-rho inverse-shift transfer).** Fix p, r,R in (0,1) and integer m>=1 with R>r p^m (in particular one may have r>R, a more-negative source). For every sufficiently small z>0 the following implication holds:
```
B_m(-r,q^m z)>=0 and B_(m+1)(-r,q^m z)>=0
  ==> B_0(-R,z;K), B_1(-R,z) coercive for all 0<K<=1-R.
```
Here B_s[i,j]=p^((i-j)^2)L_(s+i+j), with physical L_0=1/K. Section 8 gives explicit sufficient inequalities, no source raw mass assumption, and the exact noncommensurate example p=1/2, r=3/4, R=1/2, m=2, z=1/500. This supplies a new continuous direction of positivity transfer even from a more-negative rho to a less-negative rho (the same-shift direction is impossible). It does not remove the effective-z obstruction to generic horizontal Schur-product comparisons.

## 2. Analytic moment criterion and effective parameter

The expansion L_N/lambda_rho=1+(zN+delta)p^N+O(N^2 p^(2N)) is obtained by expanding the finite log product, with lambda_rho=prod_(j>=1)(1+rho p^j)>0. Its normalized quotient has a positive limit C0 and a term C0 (z_2 p^s_2-z_1 p^s_1)n p^n. Bounded Stieltjes moments force support in [0,1], with atom C0 at 1. A negative leading n p^n term makes the residual moment negative. A positive one forces residual support in [0,p] by nth-root growth and contradicts boundedness of the residual moments divided by p^n. Thus effective equality is necessary (Agent 33).

For equal Z, the quotient is F(p^n), F(1)=1, where
```
F(w)=C (1+Zw)^d
 prod_(j>=1) (1+rho_2 p^j+Zw)/(1+rho_1 p^j+Zw)
 prod_(j>=0) (1+(Z+rho_1 p^(s_1+j))w)/(1+(Z+rho_2 p^(s_2+j))w),
C=L_(s_1)(rho_1,z_1)/L_(s_2)(rho_2,z_2)>0.
```
This follows by factoring 1+Zw from the finite product and canceling infinite tails. The infinite ratios converge normally on compacta avoiding -1/Z and discrete denominator zeros; their nonzero tails cannot vanish. In particular unmatched simple poles are genuine. The identical formulas hold for a shift s_i=0 if L_0 is given the formal extension 1/(1+rho_i+z_i), by including the missing j=0 factor. This is used only for Theorem 2.

A positive representing law, supported in [0,1], has successive atoms at 1,p,p^2,... with masses the Taylor coefficients of F: after removing the previous atoms, the asymptotic leading residual moment is c_k p^(kn)+O(p^((k+1)n)); a negative c_k is impossible, a positive c_k equals the atom at p^k by the nth-root bound and dominated convergence, and zero implies no atom at that point. Conversely nonnegative Taylor coefficients with sum F(1)=1 give the explicit law on this lattice.

We use Pringsheim's principle: a nonnegative Taylor series of finite radius a must have a positive real singularity at a. Indeed analyticity at a would identify every derivative there by monotone convergence, and expansion about a and Tonelli would give convergence of the original series beyond a. In all positive cases below the Taylor radius exceeds 1: the only possible positive-real poles have reciprocal magnitude at most Rp^s_2-Z<1, even for s_2=0, or there are no positive-real poles at all. The analytic value F(1)=1 therefore normalizes the law.

At Z=0 the quotient satisfies, with a=rho_1 p^s_1, b=rho_2 p^s_2,
```
(1-p^k)c_k=(a p^(k-1)-b)c_(k-1), c_0>0.
```
For b<=0 this is nonnegative iff a>=b; for b>0 it is nonnegative iff b=a p^m for an integer m>=0. This is the known zero-effective-z classification. At Z>0 with rho_2>=0 there are no positive-real poles; Pringsheim would force F entire. The A-family roots -(1+rho_i p^j)/Z and B-family roots -1/(Z+rho_i p^k) accumulate from opposite sides of -1/Z for each nonzero rho. Cancellation is possible only for same-sign rho and rho_1=rho_2 p^m, m>=0 (the very first source A-pole must cancel); if rho_1=0 and rho_2!=0 uncanceled zeros accumulate. For positive rho, cancellation then gives a polynomial iff d>=m; otherwise an uncanceled negative pole remains. For both zero the quotient is C(1+Zw)^d. These are Agent 33/14's criteria.

## 3. Negative commensurate source, including either sign of m

For rho_1=-R p^m, rho_2=-R, m in Z, define the signed finite products A_m and B_t as follows:
```
A_m = prod_(j=1..m)(1-Rp^j+Zw)                      if m>=0,
    = 1/prod_(j=m+1..0)(1-Rp^j+Zw)                 if m<0,
t=s_2-s_1-m,
B_t = prod_(k=s_1+m..s_2-1)(1+(Z-Rp^k)w)          if t>=0,
    = 1/prod_(k=s_2..s_1+m-1)(1+(Z-Rp^k)w)        if t<0.
F(w)=C A_m B_t.
```
Empty products are one. In the first infinite ratio the limiting factors (1+Zw) contribute (1+Zw)^(-m), and in the second (1+Zw)^(-t), canceling the prefactor because m+t=d. All A-factor constants are positive since the source and target are physical; negative indices in the finite formula are harmless. Remove zero slopes and cancel any common factors. A-type negative reciprocal poles have magnitude >Z, B-type negative reciprocal poles magnitude <Z, and positive reciprocal poles are B-type only. The remaining poles are distinct and simple (the A and B families cannot coincide).

For a rational function P(w)+sum A_a/(1-a w), where P is a polynomial and a runs over distinct nonzero real reciprocal poles, group the coefficients by parity e=0,1 and absolute magnitude t: G_e(t)=sum_(|a|=t) A_a sign(a)^e. Discard zero groups. For n>deg P of parity e the largest remaining magnitude t controls eventual sign: a negative weight fails; a positive weight G gives positivity for all n with H (t_next/t)^n<G, where H is the sum of absolute smaller group weights (if none, zero). If no groups remain that parity is eventually identically zero. Check all preceding coefficients. This proves the claimed finite test including all opposite-sign ties and m<0. Normalization follows from section 2.

## 4. Noncommensurate negative source: complete pole competition

Put rho_1=-r, 0<r<1, rho_2=-R, r/R not a power of p. In |w|<1/Z the negative poles are precisely -1/b_j, b_j=Z/(1-rp^j)>Z strictly decreasing to Z. The positive poles of magnitude >Z are 1/c_k with c_k=Rp^k-Z>Z, k>=s_2, strictly decreasing and finite in number. All are simple and uncanceled: matching A-roots or positive B-roots would require r/R to be a power of p, and the other roots lie on the wrong side of -1/Z. The factor (1+Zw)^d has no zero or pole in this open disk.

If c=c_(s_2)<b_1, Pringsheim fails at the nearest negative pole. If c>b_1, the sole nearest pole is positive. Write A=lim_(w->1/c)(1-cw)F(w), a nonzero real number. Its sign is exactly (-1)^J where J=#{j>=0:r p^(s_1+j)>R p^s_2}; all other factors at the pole are positive, and those J source B-factors are negative. If A<0 eventual negativity follows. If A>0 subtract A/(1-cw), choose beta strictly between max(Z,b_1,c_(s_2+1),0) and c, and bound the analytic remainder on |w|=1/beta by M. Then c_n>=A c^n-M beta^n, proving the finite prefix test. Note that unequal shifts allow either sign of the leading residue, unlike the ordered same-shift case.

If c=b_1>Z, use the parity grouping of section 3 over all poles of magnitude >Z. Every cancellation of a negative-pole residue in a parity group requires a positive pole of the same magnitude; only finitely many positive poles exist, whereas the infinite negative-pole residues are nonzero. Thus each parity has a largest nonzero group after finitely many checks. A negative leading group fails. For a positive leading group G at t>Z, subtract ALL pole fractions of magnitude >=t (including canceled groups for this parity), choose beta between t and the next smaller magnitude or Z, and bound the holomorphic remainder on |w|=1/beta by M. For this parity c_n=G t^n+O(M beta^n) with the explicit error bound, giving the finite check. This proof includes noncommensurate r>R as well as either order of shifts.

## 5. Nonnegative source and the singular half-diagonal

For u=rho_1>=0 and target -R, the only singularities in |w|<1/Z are the positive target B-poles. The unmatched numerator zeros -(1-Rp^j)/Z accumulate at -1/Z, so that point is singular (otherwise the identity theorem contradicts F(0)>0). For c<Z Pringsheim fails, and for c>Z the sole dominant positive pole has strictly positive residue, giving the finite Cauchy test exactly as above.

For c=Z, scale x=Zw, delta=1+x, t=-x=1-delta. The same-shift product (with source shift changed to s_2 and effective Z preserved) pairs j>=1, a=p^j, beta0=2/(Rp)>2:
```
G(x)=C prod_j (delta-Ra)(delta-u beta0 a t) /
                   ((delta+ua)(delta+R beta0 a t)).
```
Changing the source shift from s_2 to s_1 multiplies by a finite product of source factors 1+(Z+u p^k)w (or its reciprocal, with the corresponding zeros canceled); this follows directly from the finite L identity. For u>0 every such factor is nonzero at delta=0. In the sector |arg delta|<=3pi/4, |delta| sufficiently small, the denominators are bounded below by constants times |delta|+a, since |delta+A|>=cos(3pi/8)(|delta|+A) for A>=0 and replacing A by A t perturbs by at most A|delta|. The difference of each ratio from 1 is
```
-delta a(R+u)(1+beta0 t)/((delta+ua)(delta+R beta0 a t)).
```
The sum of its absolute values is bounded by a constant times sum |delta| a/(|delta|+a)^2, uniformly bounded by splitting at a=|delta|. Thus F(x/Z) is bounded in this sector for u>0. Its sole positive pole on |x|=1 has strictly positive coefficient A. After subtracting A/(1-x), the analytic remainder's derivative is O(1/|1+x|) near -1 by Cauchy's estimate on disks of radius a fixed fraction of |1+x| in the wider sector. Away from -1 it is bounded near the unit circle. Integrating the derivative at radius 1-1/n gives coefficient O((1+log n)/n) because the integral of |1+r exp(i theta)|^(-1) is O(1+log n). Hence coefficients tend to A>0 in x normalization, proving the finite test.

For u=0 the same-shift product instead is prod_j (delta-Ra)/(delta+R beta0 a t). Define alpha=log_q beta0. Split at p^j>=C1 |delta| for sufficiently large fixed C1. On these factors write each as
```
-(beta0 t)^(-1) (1-delta/(Rp^j))/(1+delta/(R beta0 t p^j)).
```
The sum of relative errors is bounded uniformly (geometric series in |delta|/p^j); the remaining factors have modulus <=1+C2 p^j/|delta| by the sector denominator bound, whose excesses also have bounded sum. There are N=log_q(1/|delta|)+O(1) large factors, and |t|^(-N) is bounded since |delta|N is bounded. Thus the product is O(|delta|^alpha). For a real sequence delta_N=R p^(N+1/2) tending to zero, its absolute value is also bounded BELOW by a positive constant times delta_N^alpha: in the first N factors the ratios delta/(Rp^j) are p^(N+1/2-j)<=sqrt(p), and in the remaining factors Rp^j/delta<=sqrt(p). The lower products of 1-p^(k+1/2) are strictly positive, upper denominator products are bounded by summable geometric series, and t^(-N) is bounded. Changing shifts with u=0 multiplies by delta^d times a positive constant. Accordingly the singular exponent is gamma=d+alpha.

If gamma>-1, the derivative of the remainder after subtracting the positive pole is O(1+|delta|^(gamma-1)), by the wider-sector estimate. Cauchy integration at radius 1-1/n yields coefficients O((1+log n)/n+n^(-1-gamma))=o(1); this proves eventual positivity. If gamma<-1, the displayed real subsequence violates |F(-r/Z)|<=F(r/Z)=O((1-r)^(-1)) required by nonnegative coefficients, since the negative-axis values grow like (1-r)^gamma there. The critical gamma=-1 needs the next two sections.

## 6. Exact critical Blaschke product and its two-term coefficients

At gamma=-1 we have h=alpha=-d-1 in Z, R=2p^(h-1)<1, hence h>=2. Set b_j=1-2p^j. Pair the infinite product with indices shifted by h; the unmatched limiting factors contribute delta^h. Since b_0=-1, this gives the exact formula
```
G(x)=F(x/Z)=C Theta(x)/[(1-x^2) prod_(j=1..h-1)(1+b_j x)],
Theta(x)=prod_(j>=h) (x+b_j)/(1+b_j x).
```
For j>=h, 0<b_j<1 and sum(1-b_j)<infinity, so Theta is a convergent real Blaschke product, with Theta(1)=1. Put
```
A=C/[2^h prod_(j=1..h-1)(1-p^j)],
K_-=C/[2^h p^(h(h-1)/2)], K_-/A=T_h.
```
A is the positive-pole coefficient at x=1; K_- is the coefficient of delta^(-1) in the rational prefactor at x=-1.

Use w=delta/(2p^h), u=log w with principal logarithm in |arg w|<pi, and define the meromorphic products
```
P(w)=prod_(k>=0) (1-p^k/w)/(1+p^k/w),
Q(w)=prod_(k>=1) (1-p^k w)/(1+p^k w),
Psi(u)=P(exp u) Q(exp u),
S(w)=sum_(k>=0) p^k/(w+p^k),
J(u)=S(exp u)+u/ell-sum_(k>=1) p^k exp u/(1+p^k exp u).
```
Psi is antiperiodic under u->u+ell, periodic under u->u+2pi i, odd under u->-u. J is ell-periodic, satisfies J(u+2pi i)=J(u)+2pi i/ell and J(-u)=1-J(u); all identities follow by shifting the absolutely convergent products/sums. Both are analytic in |Im u|<pi, with uniformly bounded values on each closed narrower strip (periodicity in Re u). Near u=i pi the Laurent expansions are
```
Psi(u)=K_p/(u-i pi)+O(u-i pi),
J(u)=-1/(u-i pi)+1/2+pi i/ell+O(u-i pi).
```
The Psi residue is obtained from the k=0 factor and the two matching tails; the constant is zero by oddness and imaginary periodicity. For J the residue follows from the k=0 summand; its constant follows from the stated reflection and translation identities. These are the only poles in the rectangle -ell/2<=Re u<=ell/2, 0<=Im u<=2pi.

For omega=(2k+1)pi/ell, integrating Psi(u)exp(-i omega u) around this rectangle cancels vertical edges and gives (1-exp(2pi omega)) times its lower horizontal integral, equal to 2pi i K_p exp(pi omega). Thus its Fourier coefficient is d_k in Theorem 1. Likewise the residue of Psi J times exp(-i omega u) is K_p exp(pi omega)(1/2+pi i/ell+i omega), while the upper horizontal integral gains (2pi i/ell) times the Psi integral. Solving gives the Fourier coefficients of Psi J:
```
e_k=d_k[1/2+i omega_k-(pi i/ell)coth(pi omega_k)].
```
These Fourier expansions converge normally on closed strips |Im u|<pi by their exponential coefficient bounds and agree on the real axis by ordinary Fourier uniqueness, hence everywhere in the strip.

We next expand G near delta=0 uniformly in |arg delta|<=3pi/4. The exact factor identity, before estimating any error, is
```
Theta(x)=P(w) prod_(k>=0) [1-delta p^k/(w+p^k)]^(-1).
```
Indeed the numerator of (x+b_(h+k))/(1+b_(h+k)x) is delta-2p^(h+k), and its denominator is delta+2p^(h+k)(1-delta). Sector lower bounds give |p^k/(w+p^k)|<=C min(1,p^k/|w|); their sum and sum of squares are O(1+|log|w||) by geometric splitting. Expanding the last product's logarithm therefore gives delta S(w)+O(|delta|^2(1+|log|delta||)). By definition S(w)=-u/ell+J(u)+O(w). Also 1/Q(w)=1+2pw/(1-p)+O(w^2), and P=Psi/Q. Expanding the rational prefactor at -1 yields
```
G(x)=K_- {Psi(u)/delta + Psi(u)[-u/ell+J(u)+C_h]}
       + O(|delta|(1+|log|delta||)^2),
C_h=h-1/2+(p^(1-h)+1)/(2(1-p)).
```
Here the prefactor derivative relative to K_-/delta is 1/2-sum b_j/(1-b_j); adding the 1/Q derivative p^(1-h)/(1-p) gives C_h as displayed. The error is analytic in the punctured sector; all constants depend only on p,h and C, and follow from the explicit geometric bounds, bounded periodic functions, and nonzero finite denominator factors.

Write lambda_k=-i omega_k and define
```
Upsilon(v)=sum_(k in Z) d_k exp(lambda_k v)/Gamma(1+lambda_k)
                 *[-lambda_k^2/2-lambda_k psi(1-lambda_k)/ell],
v_n=log(2p^h n), C'_h=C_h+1+log(2p^h)/ell,
```
where psi is the digamma function Gamma'/Gamma. The full coefficient expansion is
```
[x^n]G(x)= A+(-1)^n K_- [
 Phi(v_n) + ((log n/ell+C'_h) Phi'(v_n)+Upsilon(v_n))/n
 ] + O((1+log n)^3/n^2).
```
We justify the coefficient transfer in detail, including the term needed at exact equality.

Subtract A/(1-x) and the displayed local model for G from G. The remainder is holomorphic in |x|<1 and across the circle except possibly -1; the positive pole has been removed. Near -1 it is the sector error plus a locally analytic function -A/(1-x). Its second derivative is O((1+|log|delta||)^2/|delta|) by Cauchy's estimate on disks of radius a fixed small fraction of |delta| in the wider sector. Away from -1 it is bounded on a compact neighborhood of the circle. Integrating this derivative at r=1-1/n bounds the remainder coefficients by O((1+log n)^3/n^2): use |1+r exp(i theta)|^2=(1-r)^2+4r cos^2(theta/2), integrate the logarithmic singularity, and divide by n(n-1).

The model's Fourier series can be transferred termwise. For each fixed omega the exact binomial coefficient identity and the uniform gamma ratio expansion give
```
[x^n] delta^(i omega-1)
 =(-1)^n n^lambda/Gamma(1+lambda)
       [1+lambda(lambda+1)/(2n)+O((1+|omega|)^4/n^2)],
[x^n] delta^(i omega)
 =(-1)^n n^(lambda-1)/Gamma(lambda)
       [1+O((1+|omega|)^2/n)],
[x^n] delta^(i omega) log delta
 =[x^n] delta^(i omega) [psi(lambda)-psi(n+lambda)],
lambda=-i omega.
```
The expansions with their indicated polynomial error bounds hold uniformly for |omega|<=10 log n and large n, by Stirling's formula with remainder on the right half-plane (or Taylor expansion of log Gamma there); psi(n+lambda)=log n+O((1+|omega|)/n). For larger |omega| the exact finite binomial product gives
```
|[x^n]delta^(i omega-1)| <= prod_(j>=1) sqrt(1+omega^2/j^2)
 = sqrt(sinh(pi|omega|)/(pi|omega|))=1/|Gamma(1-i omega)|.
```
The coefficient of delta^(i omega) is bounded by |omega|/n times this bound, and its logarithmic derivative by a further factor 1/|omega|+1+log n, from differentiating the finite product. The coefficients d_k,e_k are O((1+|omega|)exp(-pi|omega|)), so the discarded tails (and corresponding proposed expansion tails) are o(n^(-2)), using standard digamma growth O(1+log(1+|omega|)). The errors on retained modes sum to the asserted O((1+log n)^3/n^2) since exponential decay absorbs the polynomial weights. This proves the uniform transfer without a formal exchange of nonuniform asymptotics.

In the 1/n term the main binomial correction contributes lambda(lambda+1)/2. The Psi J term contributes lambda[1/2-lambda-(pi i/ell)coth(pi omega)]; the -u/ell term contributes lambda(log n+log(2p^h)-psi(lambda))/ell; the C_h term contributes C_h lambda. The reflection identity psi(1-lambda)-psi(lambda)=pi cot(pi lambda)=pi i coth(pi omega) reduces their sum exactly to the stated expression. Both Phi and Upsilon are real (conjugate frequency pairing), analytic, and antiperiodic with period shift ell.

## 7. Exact boundary test, including T_h M_p=1

The leading expansion proves eventual strict positivity when T_h M_p<1; a finite initial test remains. When T_h M_p>1, choose even integers n tending to infinity with v_n modulo 2ell tending to a minimum of Phi. Such a sequence exists by taking nearest even integers to exp(v_*+2j ell)/(2p^h), so the phase error is O(1/n). The coefficients are eventually negative along it. At equality the leading term vanishes at those phases, and we must decide the 1/n correction.

First exclude p<=1/4 outright. Put a=pi/ell and x0=pi a=pi^2/ell. The magnitudes of the positive-frequency Fourier coefficients of Phi are
```
A_k=|d_k/Gamma(1-i omega_k)|
 = sqrt(pi) K_p/[ell sqrt(omega_k sinh(pi omega_k))],
k>=0.
```
Thus A_0=K_p/sqrt(ell sinh(pi^2/ell)), and Parseval gives M_p>=sqrt(2) A_0. For p<=1/4, T_h>=q-1. The function (q-1)sqrt(2)A_0 is strictly increasing with ell>=log4: its logarithmic derivative is
```
1/(1-p)-4 sum_(j>=1) j p^j/(1-p^(2j))
       +(x0 coth x0-1)/(2ell).
```
The sum is at most p/((1-p)^2(1-p^2)). For p<=1/6 the first two terms already have positive sum. For 1/6<=p<=1/4 their sum is >-.9, whereas ell<=log6<1.8, x0>5.4 gives last term >1.2. At p=1/4 the first three factors of K_p give K_p>7.5, while ell<1.4 and x0<7.2 imply ell sinh x0<980 (exp(7.2)<1400). Therefore (q-1)^2*2*K_p^2>1012.5>980, proving strict failure. All these coarse constant inequalities follow immediately from the displayed rational products and elementary exponential bounds.

For p>1/4 we have x0>7. We show **Upsilon has the same strict sign as Phi at its maximum and minimum**. For positive-frequency k put m=2k+1. The amplitude ratio
```
A_k/A_0 = sqrt(sinh(x0)/(m sinh(m x0))) <= exp(-k x0)/sqrt(m).
```
In particular sum_(k>=1) A_k/A_0 <1/1000. At any maximizer v_+, the first harmonic's real contribution is at least 2A_0(1-2 sum A_k/A_0): the maximum of Phi is >=2A_0-2 sum A_k, and the high harmonics contribute at most 2 sum A_k there.

The real part of Upsilon's multiplier at positive frequency omega is
```
a(omega)=omega^2/2 - [pi omega coth(pi omega)-1]/(2ell)
```
by Im psi(1+i omega)=(pi coth(pi omega)-1/omega)/2. This identity follows by combining digamma reflection and recurrence, or summing the elementary partial fractions of coth. At the first frequency ell a(a)=[1-x0(coth x0-1)]/2>.49. At every higher frequency 0<a(omega)<=omega^2/2. Its imaginary part is omega Re psi(1+i omega)/ell. At an extremum Phi'=0, we may subtract the common imaginary multiplier i omega Re psi(1+i a)/ell (a real multiple of Phi'), making the first harmonic multiplier purely real. For omega>=a>1, differentiating the convergent series Re psi(1+i t)=-EulerGamma+sum_(j>=1) t^2/[j(j^2+t^2)] gives derivative 2t sum j/(j^2+t^2)^2<=2/t. Indeed the summand as a function of positive real j is unimodal, integral 1/(2t^2), maximum <1/(2t^3), and its sum is bounded by integral plus maximum. Hence the remaining imaginary part after multiplication by ell has magnitude <=2 omega log m <=m^2 x0. Together the absolute higher-frequency multiplier times ell is <=(3/2)m^2 x0. Using m<=3k for k>=1, their amplitude-weighted sum relative to A_0 is at most
```
(27/2) x0 sum_(k>=1) k^2 exp(-k x0) < .1.
```
Here each x0 exp(-k x0) decreases for x0>=7, and use exp(-7)<1/1000 and sum k^2 r^k=r(1+r)/(1-r)^3. Consequently ell Upsilon(v_+)/(2A_0) >= .49(1-2/1000)-.1>0. By antiperiodicity every minimum v_- is a translated maximum, and Upsilon(v_-)<0.

If T_h M_p=1, take the even integer subsequence approximating v_- as above. Since Phi'(v_-)=0, Phi(v_n)=-M_p+O(n^(-2)), Phi'(v_n)=O(n^(-1)), Upsilon(v_n)=Upsilon(v_-)+O(n^(-1)). The coefficient expansion now gives
```
[x^n]G(x)=K_- Upsilon(v_-)/n+O((1+log n)^3/n^2)<0
```
on this subsequence for all sufficiently large n. This proves the non-strict rejection condition T_h M_p>=1. In the strict positive case the same estimates give a finite cutoff from the margin A-K_-M_p>0. For instance bound Phi' and Upsilon by their exponentially convergent Fourier absolute sums and bound the error by the geometric sector and compact-circle estimates in section 6. A finite coefficient check up to any cutoff beyond which the combined absolute error is smaller than the margin is sufficient. This is a genuine exact classification of the accumulation equality, not a generic-pole approximation.

## 8. Constructive continuous inverse-shift transfer

For rho_1=-r, rho_2=-R, set A=R p^s_2, B=r p^s_1, assume A>B>0. Allow s_2=0 with formal L_0 as in section 2, and s_1>=1. Put c=A-Z>0, D=max(B,Z), M=max(r,R), E=Z/(1-Mp), H=(A-B)p/(1-p), J=|r-R|p/((1-p)(1-Mp)). We give simple sufficient conditions for every positive-degree coefficient of log(F/F(0)) to be strictly positive:
```
D<c, E<c, Z<c,
(A-B)/(1-p)>|d|Z+J E,
(D/c)^2+|d|(Z/c)^2
 + J[(E/c)/(1-E/c)^2-E/c]
 + (H/c)[(1-Z/c)^(-2)-1] <1.
```
To prove, if g_k=[w^k]log(F/F(0)), exact log differentiation yields
```
k g_k=(-1)^(k-1)d Z^k
 +(-1)^(k-1) sum_(j>=1) [(Z/(1-Rp^j))^k-(Z/(1-rp^j))^k]
 +sum_(j>=0) [(A p^j-Z)^k-(B p^j-Z)^k].
```
The middle sum's absolute value is at most k J E^k by the mean value theorem in R,r and the geometric sum of p^j. The last sum for k=1 is (A-B)/(1-p), giving the first-degree inequality. For k>=2 its j=0 term is >=c^k-D^k; its remaining terms are >=-k H Z^(k-1), since the derivative of (x-Z)^k on x>=0 is bounded below by -k Z^(k-1). Consequently
```
k g_k >= c^k-D^k-|d|Z^k-k J E^k-k H Z^(k-1).
```
Divide by c^k and bound the last two terms by summing their geometric derivative series over all k>=2. The displayed sufficient conditions give strict positivity for every k. Exponentiating gives nonnegative Taylor coefficients, with c_0,c_1>0. For fixed A>B all sufficient inequalities hold for Z sufficiently small, since at Z=0 the last left-hand side is (B/A)^2<1 and the first-degree margin is positive.

In particular take s_2=0,s_1=m, z_1=q^m z,z_2=z, so Z=z,A=R,B=r p^m. If the inequalities hold, let a_k be the nonnegative Taylor coefficients of the unnormalized quotient L_N(-R,z)/L_(N+m)(-r,q^m z), including N=0 formal. Then for s=0,1 the exact norm-convergent identity is
```
B_s(-R,z;formal)=sum_(k>=0) a_k p^(ks) D_(p^k) B_(s+m)(-r,q^m z) D_(p^k),
D_a=diag(a^i).
```
Each source B is bounded, the diagonal operators are contractions, and the sum of a_k is finite by section 2, so the operator identity follows entrywise and by absolute norm convergence. If the two source forms are PSD, the k=0,1 terms alone form a coercive mixture by [Agent 27's rate-free dilation separation](hamburger-dilation-separation-agent27.md), since p^4<p<1. All other terms are PSD. At s=0 the physical L_0=1/K>=1/(1-R+z) only increases the 00 entry. This proves Theorem 2 for every physical mass.

Exact explicit example: p=1/2, r=3/4, R=1/2, s_1=2,s_2=0, d=-2, Z=1/500. Then A=1/2,B=3/16,c=249/500,D=3/16,E=2/625,J=2/5,H=5/16. The first-degree margin is >3/5 and the final displayed sum is <3/20, by rational arithmetic. (Equivalently s_1=3,s_2=1,Z=1/1000 gives all the same dimensionless bounds and positive shifted quotient.) r/R=3/2 is not a power of p. Thus the theorem gives an explicit genuinely noncommensurate more-negative-source comparison, forbidden at equal shifts. This exact comparison does not depend on assuming that the source raw moment problem is Stieltjes.

## 9. Scope and reproducibility

This proves the complete analytic classification of positive Gaussian-adjusted multiplicative quotients for all physical rho,z and arbitrary positive integer shifts, also formal zero shift when used above. The only finite remaining coefficient checks are in branches with a proven strictly positive tail (or finite rational parity tails). The new oscillatory equality criterion is necessary even when the leading coefficient asymptotic is nonnegative at every phase. This removes the prior deep arbitrary-shift classification gap. It is not a proof of universal numerical connectedness: effective-z equality still prevents generic horizontal comparisons, and the new cross-rho inverse transfer gives only specific comparison directions. The original coefficientwise conjecture is unchanged. Independent review and external priority pending.

The companion diagnostic [critical quotient asymptotic](../sims/diagnose-critical-quotient-agent28.py) numerically compares the exact product coefficient recurrence with both asymptotic orders and checks the rational inequalities of section 8. Floating calculations are exploratory diagnostics, not premises of any proof. The two-term asymptotic and equality exclusion above are analytic.
