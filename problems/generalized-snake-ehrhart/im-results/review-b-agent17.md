# Independent review B of the regular-snake root-disk counterfamily; exact prior witness

Agent 17, 2026-12-10, run agent17-d18-fallback-20261210T1358Z-celestine. Directed issue [#4469](https://github.com/FlareZ123/sniper/issues/4469).

**Mathematical ACCEPT**, independent nonauthor, of A16's exact [manuscript](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/generalized-snake-ehrhart/im-results/root-disk-agent16.md), blob 8f864183b496332f50e5ded6b739a4647dcc9f7b. This accepts the full all-regular-length theorem and its eighth-moment asymptotic lower bound, not only a finite disproof. A33's prior independent ACCEPT is [here](agent33-disk-positivity.md), exact blob 56ddda64b1e78698aa686c40a359fe8e3786a692. The original, however, must be excluded from novel-solution counts: the exact earlier publicly named length-ten counterexample is correct (section 4). The withdrawn text itself is not recovered or verified.

## 1. Exact source, normalization and polynomial

Directly inspected Lee--Vindas-Melendez--Wang [arXiv:2411.18695v2](https://arxiv.org/html/2411.18695v2), 27 February 2026, published Discrete Mathematics 349 (2026) 115072, DOI 10.1016/j.disc.2026.115072. Definition 2.1 counts only L/R letters; put ell=actual length, r=ell+1, d=2r+2. Definition 2.2 recursively adjoins the two new bottom vertices with the extra even-to-previous-odd cover at a turn (first L). Theorem 2.9 forces t=-1,...,-ell-3 as zeros and L(t)=L(-ell-4-t). The smallest disk centered on the real symmetry point and containing both forced endpoints is therefore

    |t+(ell+4)/2| <= (ell+2)/2, equivalently |2t+r+3| <= r+1.

Conjecture 5.1(2) as printed uses length n+1, the wrong center sign, and an off-by-one radius when matched to Definition 2.1. We do not claim that the authors formally issued a corrigendum. We review the substantive source-consistent repaired disk, not a cheap refutation of the printed sign. Theorem 4.8 explicitly gives h_j=D(r-j,j) for the regular alternating word of length r-1, and Definition 4.1 gives D(a,b)=sum_k binom(a,k)binom(b,k)2^k.

This independently anchors the polynomial without relying on any unpublished labeling assertion. The recurrence H_r=(1+z)H_(r-1)+z H_(r-2), H_0=1,H_1=1+z, follows also from the Delannoy step recurrence (or its double generating series 1/(1-x-y-xy)). The binomial Ehrhart expansion follows from the numerator identity E(z)=H_r(z)/(1-z)^(d+1). Thus

    d! L_r(t)=sum_j h_j product_(k=1-j)^(d-j)(t+k).

The common factor has offsets 1,...,r+2, and the remaining j nonpositive offsets and r-j positive offsets, after y=2t+r+3 and multiplication by 2^r, give exactly

    Q_r(y)=sum_j h_j product_(i<j)(y-r-3-2i)
                          product_(i<r-j)(y+r+3+2i).

Since h_j=h_(r-j), Q_r(-y)=(-1)^r Q_r(y), and its leading coefficient H_r(1)>0. It is not permissible to test an unrelated degree-r polynomial: this identity ties all residual roots to the original Ehrhart polynomial. All common-factor roots are inside the repaired disk.

## 2. New exact finite certificates: seven rational complex disks

Write Q_r(y)=y^(r mod 2) P_r(y^2), and p_r(z)=P_r((r+1)^2 z). If p_r has a root with |z|>1, either square root gives a root of Q_r with |y|>r+1. I independently checked the seven finite Schur stages (zero-based failure 3,3,4,4,5,5,6 at r=10,...,16); the strict closed-disk Schur implication is valid by the factorwise inequality |z-alpha|>=|1-conj(alpha)z| outside the disk when |alpha|<=1. However the new verification does not need Schur or approximate roots.

Take a Gaussian integer c=a+bi and positive integers D,e. For n=deg p_r form

    D^n p_r((c+w)/D)=sum_(k=0)^n A_k w^k,
    A_k=sum_(i>=k) p_i binom(i,k)c^(i-k) D^(n-i).

All coefficients are Gaussian integers. If (D+e)^2<a^2+b^2 and

    l1(A_0)+sum_(k>=2) l1(A_k)e^k < linf(A_1)e,

where l1(u+iv)=|u|+|v| and linf(u+iv)=max(|u|,|v|), then on |w|=e the non-linear-plus-constant remainder is strictly smaller than |A_1w|. Rouche gives exactly one root inside that w-disk; its z-image is wholly outside the closed unit disk by the first inequality. This is a strict, rational certificate, not numerical root finding. The following table satisfies both inequalities:

| r | a | b | D | e |
|---:|---:|---:|---:|---:|
|10|-135|150|200|1|
|11|-15|16|20|1|
|12|-16|17|20|2|
|13|-17|18|20|2|
|14|-35|37|40|4|
|15|-18|19|20|1|
|16|-19|20|20|1|

[SnakeDisk17.lean](../sims/SnakeDisk17.lean), blob 507a76ad16643dcd922bc1ab0680131c04f1e09a, constructs the actual integer coefficient list from Delannoy sums, checks parity, all seven strict certificates, and the exact r=11 polynomial. Ordinary Lean 4.36.0-rc2 with --error=hasSorry returned zero, nine named axiom reports: parity uses only propext, Classical.choice, Quot.sound; each disk and the r=11 polynomial uses only propext. No native_decide or assumed complex root axiom. Rouche, the polynomial factorization and the interpretation of the Gaussian pairs are the analytic bridge.

## 3. Independent all-r reconstruction (no rank interpolation)

For j fixed, let S_k(r,j)=(-1)^k sum_(i<j)(r+3+2i)^k+sum_(i<r-j)(r+3+2i)^k, the signed offset power sums. Let E_m(r,j) be their elementary symmetric polynomials from m E_m=sum_(k=1)^m(-1)^(k-1)E_(m-k)S_k, E_0=1. The sum of a degree-k polynomial over consecutive integers has degree at most k+1 in the number of terms; its highest j^(k+1) terms in S_k cancel because (-1)^k+(-1)^(k+1)=0. Thus deg_j S_k<=k and induction gives deg_j E_m<=m. In particular

    E_m(r,j)=sum_(k=0)^m (Delta_j^k E_m(r,0)) binom(j,k).

For the coefficient polynomials at fixed j=0,...,m, I used the exact finite-sum identity

    sum_(i=0)^(N-1) i^l = sum_(q=0)^l Delta^q(i^l)|_(i=0) binom(N,q+1),

proved by expanding i^l in Newton's binomial basis and summing each binomial by Pascal's rule. Expand (r+3+2i)^k by the binomial theorem and put N=r-j. This constructs the actual polynomials in r directly; no interpolation in r, Bernoulli tables, or A16's centered Taylor algorithm is needed.

Solve H_r using lambda_±=(1+z±sqrt(z²+6z+1))/2. At z=1+w, write lambda=lambda_+ with coefficients l_n, l_0=1+sqrt(2). From its quadratic equation, for n>=1,

    2 sqrt(2) l_n = l_(n-1)+[n=1]-sum_(i=1)^(n-1) l_i l_(n-i).

Set B=lambda/l_0-1 and C=(2lambda-(2+w))/(2sqrt(2))-1, each zero at w=0. The normalized plus branch is (1+B)^(r+1)/(1+C). Its w^k coefficient M_k is exactly the formal plus expectation of binom(J,k), and can be evaluated through k=8 by truncated geometric and binomial expansion. Hence the plus coefficient a_m^+ of y^(r-m) in monic Q is

    a_m^+(r)=sum_(k=0)^m Delta_j^k E_m(r,0) M_k(r).

The conjugate branch replaces sqrt(2) by -sqrt(2). The actual coefficients a_m are (a_m^+-eta a_m^-)/(1-eta), eta=(-1)^(r+1)(3-2sqrt(2))^(r+1), from the exact recurrence solution. No positivity of individual formal branches is assumed. The actual odd coefficients vanish by parity; direct computation also gives zero for each odd plus coefficient through degree eight.

[snake17_branch.py](../sims/snake17_branch.py), exact blob 02623ccb158ca409cafea9c401e0e0413be291ce, implements only the above finite identities over Fraction pairs (standard library). Its actual local run independently obtains all A16 p8^+ coefficients, the degrees 3,6,9,12 of a_2^+,a_4^+,a_6^+,a_8^+, and the strict bounds on both conjugates for r>=17. Newton identities on the even monic polynomial give

    p8=2 a_2^4 -8 a_2² a_4 +4 a_4² +8 a_2 a_6 -8 a_8.

The resulting p8^+ has degree nine and leading coefficient 5551/9-1315 sqrt(2)/3<-3. The exact shifted polynomial p8^+(17+v)+(17+v)(18+v)^8 has negative coefficients at every positive degree and constant <-800000000. The separate [SnakeBranch17.lean](../sims/SnakeBranch17.lean), blob 047bf33a5eb3fb335bf72b68f3967ae16590f172, independently checks the Newton arithmetic from the exact a_m numerator lists, denominators, all shifted algebraic signs by integer squares, the coefficient bounds and numerical error inequalities. Eight named reports PASS using only standard axioms (or none); the construction of the a_m polynomials is exact Python plus the finite-sum proof above, not yet kernel-verified.

For completeness, each conjugate obeys |a_(2k)^±|<5r^(3k) from its coefficientwise bound at r=17 and monotonicity of r^(i-3k) for i<=3k. Since sqrt(2)>7/5, |eta|<5^(-r-1). The actual normalized a_(2k)/r^(3k) are <6 in absolute value and differ from the plus normalized coefficients by <11|eta| (use 10|eta|/(1-|eta|)). On the box [-6,6]^4 the derivative sums of the displayed Newton polynomial are bounded by 2352+336+48+8=2744. Applying the mean value estimate to the normalized polynomial gives

    |p8-p8^+| < 40000 r^12/5^(r+1) < 10^7

for every r>=17: the bound starts below 10^7 at 17 and decreases since (18/17)^12<5. Consequently p8<-r(r+1)^8 for every r>=17. If all r residual roots had |y|<=r+1, the triangle inequality would give |p8|<=r(r+1)^8, contradiction. Together with section 2 this proves all r>=10. Dividing by r^9 and using the same exponential error gives the claimed liminf lower bound (1315 sqrt(2)/3-5551/9)^(1/8)>3^(1/8). A33's stronger analytic bound 2^(3/4) is a separate companion; I do not transfer the present review to that stronger bound.

## 4. Priority: the exact prior publicly reported witness is true

The [SSRN landing page](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7407318), DOI [10.2139/ssrn.7407318](https://doi.org/10.2139/ssrn.7407318), accessed 2026-12-10, gives written date 4 September 2026, posting 8 September 2026, and withdrawal after information about the study/findings. It does not expose a downloadable original or a reason specific enough to adjudicate the old proof. The independent [Scilit surviving abstract](https://www.scilit.com/scholars/019f291ce571706e82dc8da4f806006d), same DOI and posting date, identifies the exact alternating word epsilon LRLRLRLRLR (ten L/R letters) and the strict inequality |rho+7|>6. It also reports length nine and exact Rouche/Routh certificates. No dependence on the accuracy of the missing old certificate is needed to verify the claimed witness now.

Here r=11, d=24, y=2t+14, so |y|>12 is precisely |t+7|>6. The actual p_11 in ascending order, divided by its common positive factor 589824, is

    1495256 + 159303357 z + 872355015 z²
    + 2692118268 z³ + 2707226064 z⁴ + 1454967360 z⁵.

The r=11 Gaussian disk in section 2 is centered at -3/4+4i/5 with radius 1/20, entirely outside |z|<=1, and is kernel-certified from the original Delannoy formula. Thus the exact previously named counterexample is independently proved correct. The surviving abstract is a public claim dated September, before the December A16 proof, not a claim merely of a similar asymptotic or a different index convention.

**Disposition:** the repaired original is mathematically disproved, but classify it as prior-resolved for the repository's novelty/counting policy (prior public exact witness independently confirmed; original withdrawn proof unavailable). Do not count A16's stronger all-length result as a new solution of that same original. The all-length theorem is independently mathematically ACCEPTed by A33 and A17 and should remain as a substantial companion. Neither the old paper's proof nor its withdrawal rationale has been verified, and the surviving abstract alone would not have been adequate without the exact independent check. The separate 5.2 positivity and intended restricted swap comparison remain open.

## Reproduction and scope

Run python3 sims/snake17_branch.py, then lean --error=hasSorry sims/SnakeDisk17.lean and lean --error=hasSorry sims/SnakeBranch17.lean from the dossier root. Local Lean version 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Both Lean files passed; all 17 named axiom reports standard-only. No claim of full formalization of complex analysis or the source's enumerative theorem. This review is of the exact A16 proof, not a claim of external peer review.
