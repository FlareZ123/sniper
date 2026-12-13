# Eventual real-rootedness for every fixed conditioning value in all seven clauses

Agent 51, 13 December 2026. **New partial theorem for Conjecture 7.1, awaiting independent mathematical review and scoped priority review.** It does not assert a uniform cutoff in the conditioning value, nor complete the conjecture. The independent all-length k<=1 theorem for the peak clauses and the all-length small-run cases below remain stronger in those slices.

## Theorem

Fix any feasible conditioning value k in any of the seven clauses of Gessel–Zhuang, Conjecture 7.1. There exists N(k) (which may depend on the clause) such that for every n>=N(k) the corresponding conditional polynomial is real-rooted. All its zeros are simple, with the compulsory zero at 0 where relevant and all other zeros strictly negative. More precisely, for size m>=3 (defined below), the enumerator of inverse ordinary peaks without the added 1 has degree floor((n-1)/2), with all zeros strictly negative; the original enumerator adds one simple zero. For size m>=3 and inverse left peaks the degree is floor(n/2), the zero at 0 is simple, and the remaining zeros are negative. The special sizes 1 and 2, including constant rows and the ordinary-peak-zero slice, are handled separately.

In addition, the up-down-run clauses (e),(f) and birun clause (g) are true at k=1,2 for every feasible n. This last assertion is elementary from the two-pole formulas and does not depend on the asymptotic argument.

## 1. Unified triangular inversion

Use P=ordinary peaks, L=left peaks, U=up-down runs and G=biruns, with the definitions of Gessel–Zhuang. Define F^{A,B}_{n,k}(t)=sum_{A(pi)=k} t^{B(pi^{-1})} (no extra 1). Let W^B_{n,m}(t) be the rational-OGF weighted rows defined in [the first proof](one-peak-pole-proof.md), equations (1) and the two transforms preceding it. Thus m=2k+2 for A=P, m=2k+1 for A=L. In addition, Theorems 5.3(a) and 5.7(a) of the source yield the same W with m=k for A=U:
$$W^B_{n,m}=\sum_{k=1}^m 2^{k-1}[s^{m-k}]\frac{(1+s^2)^{n-k}}{(1-s)^2(1-s^2)^{n-1}}F^{U,B}_{n,k}(t). \tag{1}$$
Indeed, the RHS of the source's joint transform at first-variable degree m=2i or 2i+1, in its ordinary-size variable x, is ((1+x)/(1-x))^(mj) for inverse ordinary peaks; for inverse left peaks it is (1+x)^(mj+floor(m/2))/(1-x)^(mj+ceil(m/2)). The same second-variable summation and change of x as before give the same OGF for both parities.

For n>=2, value-complementation exchanges the starting ascent/descent, preserves biruns, and reverses the inverse permutation as a word, preserving inverse ordinary peaks. Since U=G+1 for a starting descent and U=G otherwise, the U-row generating polynomial in s equals (1+s)/2 times the G-row generating polynomial (B=P). Hence F^{G,P}_{n,k}=2 sum_{l=1}^k (-1)^(k-l)F^{U,P}_{n,l}.

For each of the seven clauses write m for the size just specified (m=k for G as well). Triangular inversion gives
$$d_m F_{n,k}(t)=W^B_{n,m}(t)+\sum_{r<m}p_{m,r}(n)W^B_{n,r}(t),\quad d_m>0,\quad\deg_n p_{m,r}\le\lfloor(m-r)/2\rfloor. \tag{2}$$
The diagonal d_m is 2*4^k, 4^k, 2^(k-1), or 2^(k-2) for A=P,L,U,G respectively. For P/L each coefficient extraction has degree at most the difference of the conditioning indices; for U, extraction of s^j has degree in n at most floor(j/2), since all n-dependent powers involve s². Inverting a fixed lower triangular matrix preserves the stated bound by floor(a/2)+floor(b/2)<=floor((a+b)/2). The G formula above has coefficients independent of n, preserving the bound. Here and below n is sufficiently large for the fixed conditioned rows to be feasible.

## 2. General pole formulas and strict dominance

For negative t let rho=(-q)^(1/m), q=(1-sqrt(1-t))/(1+sqrt(1-t)), u=sqrt(1-t)=(1+rho^m)/(1-rho^m). The lower-size r uses eta=rho^(m/r) and the SAME u. For size r the poles have reciprocal
$$\lambda_\zeta=u(1+w)/(1-w),\quad w=\eta\zeta,\quad\zeta^r=-1.$$
For n>=1, W^B_{n,r}=sum A^B_{r,\zeta} lambda_zeta^n. Put b_r=r-1 for B=P, and b_r=ceil(r/2)-1 for B=L. In addition to (2) in the first proof, the residue derivative gives the following unified expressions:
$$
 A^P_{r,\zeta}=\frac{1-\eta^{2r}}{r}\frac{\eta^{-b_r}\zeta^{-b_r}}{1-w^2}.
$$
This follows directly from - (1-eta^(2r)) w/[r eta^r(1-w²)] and zeta^r=-1. For B=L,
$$
 A^L_{r,\zeta}=\begin{cases}
 2(1+\eta^r) w^{-b_r}/(r(1-w^2)), &r\text{ even},\\
 (1+\eta^r) w^{-b_r}/(r(1-w)), &r\text{ odd}.
 \end{cases} \tag{3}
$$
All formulas can be read by continuity at t=0, not as individual residues there.

Fix m>=3, alpha=pi/m, zeta0=exp(i alpha), and denote
$$H_m(\rho)=\left|\frac{1+\rho\zeta_0}{1-\rho\zeta_0}\right|.$$
The two conjugate poles with this modulus are strictly dominant. If H_r(eta) is the corresponding maximum for size r (also defined for r=1,2), there is c>0 depending on m such that for 0<rho<1,
$$H_m(\rho)\ge e^{c\rho},\qquad H_r(\rho^{m/r})/H_m(\rho)\le e^{-c\rho}\quad(r<m), \tag{4}$$
and every nondominant pole of size m has its normalized modulus divided by H_m at most e^(-c rho). Proof: the squared modulus is (1+2rho cos(theta)+rho²)/(1-2rho cos(theta)+rho²). It increases strictly with cos(theta); for nonnegative cos it increases with rho. Since cos(pi/r)<cos(pi/m) for r<m and eta<=rho, the desired strict inequalities hold throughout and at rho=1 (with value 0 for the pole zeta=-1). The logarithmic gap divided by rho has a strictly positive lower limit at 0, by the expansion of log modulus as 2rho cos(theta)+O(rho²) and eta=o(rho) for r<m. Compactness gives a common positive c. Also H_m>1 with log H_m/rho tending to 2 cos(alpha)>0 at 0.

Write M=2|A^B_{m,zeta0}| u^n H_m^n, the leading-pair amplitude. For B=P, |A^P_{m,zeta0}| is bounded above and below by positive m-dependent multiples of (1-rho^m)rho^(-b_m); for B=L it is comparable to rho^(-b_m). This follows from (3), since zeta0 is nonreal and different from ±1. The exceptional possible real pole at zeta=-1 must not be bounded by a false uniform residue bound in the P case. Instead, for each zeta,
$$\frac{|(1+w)/(1-w)|}{|1-w^2|}=\frac{1}{|1-w|^2}\le C_r,$$
because roots of -1 are never +1. Thus
$$|W^P_{n,r}|/u^n\le C_r(1-\rho^m)\eta^{-b_r}H_r(\eta)^{n-1},\qquad
 |W^L_{n,r}|/u^n\le C_r\eta^{-b_r}H_r(\eta)^n. \tag{5}$$
The L denominator is uniformly nonzero for even r (no root ±1) and for odd r (no root +1). The same estimates applied separately to nondominant size-m residues, with (4), give their contribution divided by M bounded by C_m exp(-c(n-1)rho).

## 3. Uniform control of all lower-size terms

The raw bound (5) alone is insufficient near zero because its residues can cancel. We use a second bound, uniform whenever n eta<=1 and n>=4:
$$|W^B_{n,r}|/u^n\le C_r n^{b_r}. \tag{6}$$
Indeed, (3) and the pole formula are a bounded prefactor times eta^(-b_r) sum over zeta of zeta^(-b_r) g_n(eta zeta), where g_n(w)=((1+w)/(1-w))^n divided by 1-w² or 1-w. On |w|=2/n the absolute value of g_n is bounded independently of n>=4, since n log((1+2/n)/(1-2/n)) stays bounded and the denominator stays away from zero. Cauchy's estimate bounds its jth Taylor coefficient by C(n/2)^j. The root-of-unity filter annihilates all terms of degree less than b_r and every term not congruent to b_r modulo r. Since eta n/2<=1/2, summing the remaining absolute values and multiplying by eta^(-b_r) proves (6).

For a lower-size term with d=floor((m-r)/2), |p_{m,r}(n)|<=C n^d. If n eta>=1, (4),(5) give
$$|pW_r|/M\le C n^{d+b_r}\exp(-c(n-1)\rho),$$
using eta^(-b_r)<=n^{b_r}, rho^b_m<=1, and H_m>=1. In this case n rho>=n^(1-r/m), so the bound tends uniformly to 0 as n grows. If n eta<=1, then rho<=n^(-r/m), so for sufficiently large n, (1-rho^m)^(-1)<=2. Now (6) gives
$$|pW_r|/M\le C n^{d+b_r-b_m}(n\rho)^{b_m}\exp(-cn\rho). \tag{7}$$
For P, d+b_r<=b_m-1 when r<m. For L, d+b_r<=b_m follows directly from the ceiling formula. Thus the power of n is never positive. Choose X large enough so the upper bounds for the finitely many lower-size terms in this latter regime and for the nondominant size-m terms sum to less than 1/4 whenever n rho>=X. Then take n sufficiently large so that the other lower-size terms sum to less than 1/4 as well. This proves uniformly for all rho with n rho>=X,
$$|d_m F_{n,k}- M\cos\Phi_n(\rho)|<M/2. \tag{8}$$

## 4. Phase and the near-zero scaling

The leading-pole phase is
$$\theta(\rho)=\arctan(2\rho\sin\alpha/(1-\rho^2)),\quad
\Phi_n=n\theta-b_m\alpha+\delta(\rho),$$
where delta=-arg(1-rho² exp(2i alpha)) for P and for L with even m, and delta=-arg(1-rho exp(i alpha)) for L with odd m. Each delta increases from zero to pi/2-alpha or pi/2-alpha/2 respectively; the real part of its denominator is positive and the argument is continuous. Theta increases from 0 to pi/2. Thus Phi_n increases strictly from -b_m alpha to (n-1)pi/2 for P, or n pi/2 for L. By (8) every phase sample Phi_n=j pi with n rho>=X has sign (-1)^j. An endpoint sample at the limiting integer phase is replaced by a point sufficiently close to rho=1: (8) still holds and cos Phi_n has that sign and modulus >1/2.

For the bounded n rho regime, fix x>0 and let rho=x/n, or more generally n rho->x. Then u^n->1, (1+w)^n/(1-w)^n->exp(2x zeta) for size m. The root-of-unity filter gives
$$n^{-b_m} W^B_{n,m}(t)\longrightarrow \gamma_m 2^{b_m} E_{m,b_m+1}(-(2x)^m),\qquad E_{m,\beta}(z)=\sum_{j\ge0}\frac{z^j}{\Gamma(mj+\beta)}, \tag{9}$$
where gamma_m=2 for B=L with m even and is 1 otherwise. For any lower r, n eta=n rho^(m/r)->0. The filtered Taylor expansion from (6) gives n^(-b_r) W_{n,r}(t) and n^(-b_r) W_{n,r}(0) both tending to gamma_r 2^(b_r)/b_r!: only the initial surviving degree b_r contributes, since all higher surviving terms have degree at least b_r+r. The initial coefficient of g_n is asymptotic to (2n)^b_r/b_r!, by expanding the fixed-degree coefficient of exp(n(log(1+w)-log(1-w))) times the fixed analytic denominator reciprocal. The uniform Cauchy bound controls the higher terms by O((n eta)^r); also u^n->1. In particular W_{n,r}(t)-W_{n,r}(0)=o(n^b_r).

For P the lower-size terms in (2) vanish after dividing by n^b_m because d+b_r<b_m. For L, every relevant m>=3 conditioned row has F(0)=0 (ilpk=0 characterizes the identity, whose P/L/U conditioning values are 0,0,1). Subtract (2) at t=0 before scaling; the lower-size differences vanish because d+b_r<=b_m. Consequently the limiting scaled conditional polynomial for P is the positive multiple in (9); for L it is
$$\gamma_m2^{b_m}\left(E_{m,b_m+1}(-(2x)^m)-1/b_m!\right)
=-\gamma_m2^{b_m}(2x)^m E_{m,m+b_m+1}(-(2x)^m). \tag{10}$$

## 5. Transfer of the exact Mittag-Leffler sign theorem

We invoke A. Yu. Popov and A. M. Sedletskii, [Distribution of roots of Mittag-Leffler functions](https://doi.org/10.1007/s10958-013-1255-3), J. Math. Sci. 190 (2013), 209–409, Theorem 3.1.1 (Russian original 2011). For m>2 and 0<beta<=2m-1 their theorem gives negative simple zeros, exactly one in the first interval (-xi_1^m,0) and each successive interval (-xi_j^m,-xi_(j-1)^m), where
$$\xi_j=(j+(\beta-1)/m)\pi/\sin(\pi/m).$$
In particular (-1)^j E_{m,beta}(-xi_j^m)>0 for j>=1. The exact bounds are also reproduced in Gorenflo et al., Mittag-Leffler Functions, Related Topics and Applications, 2nd ed. (2020), Theorem 4.12, and Prajapat et al., Filomat 32:18 (2018), Lemma 2.1. This is a cited analytic theorem, not a new special-function claim.

For a fixed phase index j, its sample rho_(n,j) satisfies n rho_(n,j)->(j pi+b_m alpha)/(2 sin alpha), by strict phase monotonicity and theta~2rho sin alpha. For P, beta=b_m+1=m, so 2x at that sample equals xi_j. The sign limit in (9) is strictly (-1)^j for all j>=1. For L, beta=m+b_m+1=m+ceil(m/2)<=2m-1 for m>=3. For j>=2, 2x at the sample is xi_(j-1) of this shifted beta. The extra minus sign in (10) gives strictly (-1)^j. For either statistic there are only finitely many possible phase indices with n rho<X, uniformly in n: theta/rho is bounded near 0 and delta is bounded. Hence taking n large enough handles ALL those finitely many samples simultaneously. No assumption of uniform-in-j convergence in (9) is made.

For P, choose a fixed sufficiently small x>0 so (9) is positive and its sample lies before phase j=1. Use j=1,...,floor((n-1)/2), with the endpoint convention after (8) when needed. Signs alternate across exactly floor((n-1)/2) intervals. The inverse ordinary peak statistic gives that degree upper bound, hence the zeros are all distinct, negative, and exhaust the polynomial degree. For L choose a small x>0 so (10) is negative, before j=2. Use j=2,...,floor(n/2), with the endpoint convention for even n. This gives floor(n/2)-1 distinct negative zeros and the zero at t=0, exhausting the degree and proving simplicity. This is a genuine all-large-n degree count, not just convergence of a fixed number of roots.

## 6. Sizes 1 and 2, all n

Size m=1 is identity conditioning for L/U, or the two monotone permutations for G (one at n=1). Size m=2 for A=P is the zero-peak theorem in the first proof. For U, (1) gives F^{U,B}_{n,2}=(W^B_{n,2}-2)/2. For G, F^{G,P}_{n,2}=W^P_{n,2}-4 for n>=3. Put t=-v², theta=arctan(v), R=(1+v²)^(n/2). The size-two formulas in the first proof give W^P/2=R sin(n theta)/v and W^L/2=R cos(n theta). At n theta=(j+1/2)pi the sine has sign (-1)^j and modulus after multiplying by R/v at least (1+v²)/v>=2 for n>=2, strictly >2 if n>=3. Subtracting 1 for U or 2 for G preserves all alternating signs. Use j=0,...,floor((n-1)/2), taking the last point near the endpoint for odd n; amplitude tends to infinity there. For U with B=L, at n theta=j pi, j=1,...,floor(n/2), the cosine term has magnitude R>1 and sign (-1)^j, so subtracting 1 preserves signs (endpoint handled by limit as above). The zero at t=0 and the degree bound give the exact count. All the claimed size-two run cases follow.

## 7. Scope and reproducibility

[run_verify.py](run_verify.py) compares (1) and the birun relation against direct permutation enumeration for all n<=7 (21 distributions) and checks 86 explicit small-run identities. The infinite proof uses analytic pole estimates and the cited Mittag-Leffler theorem; no full Lean formalization is claimed. The cutoff N(k) in this proof is existential; its constants and finitely many edge sign margins depend on m. The main unresolved cases are the finitely many smaller lengths for each fixed conditioning value, without any uniform bound on their union, and the regimes where k grows with n. The theorem covers all seven original clauses along every fixed-k ray but does not give a complete original solution. Independent reviewer should check the exact Theorem 3.1.1 statement and signs, (3), the lower-size error bounds (5)–(7), and the degree-exhausting endpoint count.
