# Power-saving square sieve for the opposite-sign cofactor (Agent 39, #6353)

**Status:** new author-level analytic result, independent review requested. Not an exclusion of every opposite-sign pair and not a resolution of the original determinant conjecture. No literal census extension or solution-count increment. The sole analytic inputs are the classical Weil bounds, elementary Jacobi sums and the prime number theorem in the progression 5 mod 8 (plus the classical additive large sieve for the separate r-fiber estimate).

## Statements

For positive integers N,R, an integer r and t in {-1,1}, set
\[
 Z_r(e)=2e(er+t),\qquad f_{r,t}(e)=Z_r(e)^2+1+2^{e+1}Z_r(e).
\]
Write E_t(N;r) for the odd positive e≤N for which f_{r,t}(e) is an integer square. There is an absolute constant such that
\[
 |E_t(N;r)|\ll N^{2/3}\log(2N)
 \tag{1}
\]
**uniformly in r**, including r varying with N and divisible by arbitrarily many sieve primes. Consequently
\[
 \#\{e\le N:e\text{ odd},\ \exists\,1\le r\le R,\ t=\pm1,\ f_{r,t}(e)\text{ square}\}
 \ll R N^{2/3}\log(2N).
 \tag{2}
\]
In particular the projection has power-saving density for R≤N^{1/3−ε}, for every fixed ε>0. This is stronger than the previously established subpower sieve in [Agent37's exact-density result](square-sieve-chebotarev-agent37.md), even though we use only primes p≡5 mod 8.

For each fixed odd e≤N, uniformly in t, if R≥C(log(2N))^2 for a sufficiently large absolute C, then
\[
 \#\{1\le r\le R:f_{r,t}(e)\text{ square}\}\ll \sqrt R\log(2R).
 \tag{3}
\]
Hence the number of admissible ordered (e,r,t) triples in the polynomial-size box is bounded by
\[
 \ll \min\{R N^{2/3}\log(2N),\,N\sqrt R\log(2R)\}.
 \tag{4}
\]
The second term of (4) requires the preceding lower bound on R. For R=N^c, fixed c>0, both terms apply for large N. Neither (4) nor a density-zero projection proves nonexistence.

## 1. Centering in the prime direction

Take a dyadic interval Q≤p<2Q and use primes p≡5 mod 8. Write d=ord_p(2); by Euler's criterion d is divisible by 4 and d|p−1. Use CRT coordinates x=e mod p and a=e mod d. Define
\[
 Z(x)=2x(rx+t),\quad \lambda(a)=2^{a+1}\pmod p,\quad F(x,a)=Z(x)^2+\lambda(a)Z(x)+1,
\]
and let χ denote the quadratic character, including χ(0)=0. Put
\[
 \xi_p(x,a)=\chi(F(x,a))+\mathbf 1_{F(x,a)=0},\quad
 \mu_p(a)=p^{-1}\sum_{x\in\mathbf F_p}\xi_p(x,a),\quad
 g_p(x,a)=\xi_p(x,a)-\mu_p(a).
 \tag{5}
\]
Here ξ is +1 on every square including zero and −1 otherwise. The real sequence g_p has period dividing pd, |g_p|≤2, and its sum over x is zero for every a, including even a.

For odd a, λ≠±2 because d is divisible by 4. Thus the monic quadratic in Z has distinct nonzero roots over the algebraic closure. Since t=±1, Z(x) is nonconstant even if r=0 mod p. If linear, the two roots pull back to distinct simple roots; if quadratic, at most one root value is its critical value, so the other has two simple preimages. Consequently F(x,a) is not a square over the algebraic closure. The standard multiplicative Weil bound for degree ≤4 gives |sum_x χ(F)|≤3√p; at most four x have F=0. Therefore
\[
 |\mu_p(a)|\le 3/\sqrt p+4/p \quad(a\text{ odd}).
 \tag{6}
\]
For every e in E_t(N;r), g_p(e)≥1−3/√p−4/p. Take Q large enough that this is at least 1/2. All constants are independent of r,t. Even a are not discarded: centering on those rows is crucial to the full-period correlation argument.

## 2. Uniform mixed Fourier coefficient

Use the notation e_m(b)=exp(2πib/m). In CRT coordinates write the normalized Fourier coefficient
\[
 \widehat g_p(u,v)=\frac{1}{pd}\sum_{x\bmod p}\sum_{a\bmod d}
      g_p(x,a)e_p(-ux)e_d(-va).
 \tag{7}
\]
The coefficient is zero for u=0. For u≠0, the centering term contributes zero. We prove
\[
 |\widehat g_p(u,v)|\ll d^{-1}\qquad(u\ne0)
 \tag{8}
\]
with absolute constant, even for small d and even exponent classes. This mixed estimate, rather than only the one-variable Weil bound, is responsible for the power saving.

The a-phase is (up to a unit-modulus constant) a multiplicative character of H=<2> evaluated at λ=2^{a+1}. Extend this character to F_p^*. Orthogonality on the quotient F_p^*/H expresses the restricted character sum as the average of all extensions; all extensions have equal weight. It suffices to show, for any multiplicative character ψ of F_p^* and u≠0, the complete sum
\[
 S=\sum_{x\in\mathbf F_p} e_p(-ux)
 \sum_{\lambda\in\mathbf F_p^*}\psi(\lambda)
   [\chi(Z^2+\lambda Z+1)+\mathbf 1_{Z^2+\lambda Z+1=0}]
 \tag{9}
\]
is O(p). The zero correction contributes O(p): for Z=0 there is no zero, and otherwise at most one λ. Remove at most six x for which Z(Z²+1)=0; the removed terms cost O(p). On all other x let A=(Z²+1)/Z≠0. Changing λ=Aν gives the exact identity
\[
 \sum_{\lambda\ne0}\psi(\lambda)\chi(Z^2+\lambda Z+1)
   =\chi(Z)\psi(A)\chi(A)J,\qquad
 J=\sum_{\nu\ne0}\psi(\nu)\chi(\nu+1).
 \tag{10}
\]
The standard Jacobi bound |J|≤√p holds for every ψ, including principal and ψχ principal. Indeed the substitution ν→−ν converts this to an ordinary Jacobi sum up to a unit phase. For nonprincipal ψ and ψχ, use the Gauss product formula and |G(θ)|=√p for nonprincipal θ. For principal ψ the sum is −1, and for ψχ principal (ψ=χ) the usual inverse-character Jacobi sum has absolute value 1 (substitute ν/(ν+1) away from ν=−1).

After (10), the remaining x-sum is
\[
 T=\sum_{Z(Z^2+1)\ne0} e_p(-ux)
       (\chi\psi)(Z^2+1)\overline{\psi}(Z).
 \tag{11}
\]
Choose a character of exact order p−1 and express the two multiplicative characters as its powers. Its argument is then a rational function (Z²+1)^b Z^c. There are at most six distinct finite geometric zeros/poles, irrespective of the exponents b,c or repetitions of roots. The additive phase is the nonzero linear polynomial −ux, which cannot have the Artin–Schreier form h^p−h+constant (a nonconstant h would produce poles of order divisible by p). The mixed Weil bound yields T=O(√p), uniformly. If some powers cancel, omit the corresponding factors, and account for at most six excluded x separately; if the multiplicative function is constant the complete additive sum vanishes. For the precise standard input see T. Cochrane and C. Pinner, *Using Stepanov's method for exponential sums involving rational functions*, introductory equation (1.3), [author PDF](https://www.math.ksu.edu/~cochrane/research/stepmix.pdf): with a polynomial additive phase of degree one the bound depends only on the number of distinct finite zeros/poles, not on multiplicities. This explicitly handles multiplicative degeneracy because the additive phase is nondegenerate. Equations (9)–(11) now give O(p); divide by pd in (7) to prove (8). No hypothesis on the size of ord_p(2) is needed.

## 3. Pair correlation by completion

For distinct p,q in [Q,2Q), let d_p,d_q be the orders, D=lcm(d_p,d_q) and M=pqD. Then gcd(pq,D)=1: for p<q<2p, q−1 cannot be a multiple of the odd prime p (q−1=p would be odd, and 2p>q−1); also q>p−1. Both orders divide their prime minus one. Thus CRT gives independent coordinates modulo p,q,D.

Expand g_p and g_q using (7). In the CRT coordinates modulo M, a coefficient of the product at (u_p,u_q,b) is a sum over pairs (v_p,v_q) satisfying
\[
 v_p D/d_p+v_q D/d_q\equiv b\pmod D.
\]
The homomorphism in this congruence is surjective (gcd(D/d_p,D/d_q)=1), with kernel of order d_pd_q/D=gcd(d_p,d_q). Every summand is O(1/(d_pd_q)) by (8), so every coefficient of the product is O(1/D). Moreover only u_p≠0 and u_q≠0 can occur by (7); in particular the constant coefficient vanishes. The product is real, bounded, and periodic of period dividing M. Completing the interval [1,N] gives
\[
 \left|\sum_{e=1}^N g_p(e)g_q(e)\right|
 \ll D^{-1}\sum_{h=1}^{M-1}
            \left|\sum_{e=1}^N e_M(he)\right|
 \ll (M/D)\log(2M)\ll Q^2\log(2Q).
 \tag{12}
\]
The middle inequality is the elementary geometric-series bound
|sum_{e≤N}e_M(he)|≤min(N,1/|sin(πh/M)|); sum the reciprocal distances from 0 modulo M. This applies even when N exceeds M. Here M≤p q (p−1)(q−1)<16Q^4. Importantly (12) is a uniform incomplete sum, not a count of complete residue boxes requiring M≤N.

Let L_Q be the number of selected primes. The prime number theorem in arithmetic progressions for modulus 8 gives L_Q~Q/(4log Q). For e in E_t(N;r), sum_p g_p(e)≥L_Q/2 by (6). Hence
\[
 \frac14 L_Q^2|E_t(N;r)|
 \le\sum_{e=1}^N\big(\sum_p g_p(e)\big)^2
 \ll N L_Q+L_Q^2 Q^2\log(2Q).
\]
We used |g_p|≤2 on the diagonal, and (12) off-diagonal. Divide by L_Q² and take Q=N^{1/3}, absorbing bounded small N in the constant. This gives (1). The union bound gives (2). This proof requires neither a lower bound on individual orders nor independence of exponent congruences.

## 4. The other fiber

Fix e odd ≤N, discard primes p≡5 mod 8 in [Q,2Q) with p|e. For the others r↦Z=2e(er+t) is a bijection modulo p. Since λ≠±2, the quadratic Z²+λ Z+1 has nonzero discriminant Δ. Its complete quadratic character sum is −1 (equivalently count solutions of (2Z+λ)^2−(2Y)^2=Δ by factoring into two nonzero factors). It has 1+χ(Δ) roots, so sum_r ξ_p(r)=χ(Δ). Subtract its mean to get a real function of r modulo p, of magnitude at most 2, mean zero, and value at least 1−1/p on all square candidates. The mean-zero Fourier support is h/p, 1≤h<p, and its coefficient squared sum is ≤1 by Parseval (variance of a ±1 variable).

There are at most log N/log Q discarded primes. For Q=√R sufficiently large relative to log(2N), at least c Q/log Q primes remain. Their distinct nonzero frequencies are separated on the circle by at least 1/(4Q²). If A is the set of candidate r, apply Cauchy–Schwarz to the sum of the mean-zero local functions on A, then the additive large sieve to the exponential sums of 1_A:
\[
 (L_Q|A|/2)^2\le L_Q\,(R+4Q^2)|A|.
\]
This is the classical large sieve for separated frequencies (Montgomery–Vaughan, *The large sieve*, Mathematika 20 (1973), 119–134, Theorem 1, [DOI](https://doi.org/10.1112/S0025579300004708)). The constant in R+4Q² is immaterial. This gives (3) and hence (4).

## 5. Consequence for the determinant problem and limits

For the exact-gap opposite-sign pair in [A67's corrected-cofactor theorem](corrected-cofactor-uniqueness-agent67.md), write q=p+2e, p=1+2ek, X=2^e=mp−t=nq+t and D=m−n=2(er+t), with e odd, t=±1, and positive odd r. The exact identities
\[
 z=eD=2e(er+t),\quad v=D(p+q)/2-t,\quad v^2=z^2+1+2zX
\]
hold, as in [A141](equal-order-cofactor-agent141.md) and [A12](residual-pair-obstructions-agent12.md). For completeness n=rp+t(p−1)/e and X=nq+t; inserting q=p+2e into v² gives the identity by expansion. Hence the square condition of (1) is necessary. A67's lower bound X≥(r−1/e)pq−1 gives, for p,q≥a and W=q−p or a containing window width,
\[
 W\le 4L+C\log_2(L+2),\quad L=\log_2 a,\qquad
 r\ll_C (L+2)^{C/2}\ll_C e^{C/2},
\]
using 2e≤W and e≥2L−1 for sufficiently large a. For fixed 0≤C<2/3, the odd e≤N which can support an opposite-sign pair in such a window are therefore O_C(N^{2/3+C/2}log(2N)); this is a genuine projection power saving in a polynomially growing cofactor range. The implied constant may absorb bounded a. It is not a statement that every e, every window, or every literal prime block is acyclic. For larger C, (4) is still a nontrivial joint box bound, but does not give a density-zero projection from this argument alone. The cycle-reduction dependencies remain exactly those of A67/A144/A141; (1)–(4) themselves are unconditional character-sieve statements.

## Reproducibility

The exact finite regression [test_power_sieve39.py](../sims/test_power_sieve39.py) checks (5)–(6), the Jacobi identity (10) as an identity of integer coefficient vectors in a cyclic group ring (all multiplicative characters simultaneously), exact r-fiber means, subgroup-extension counts, CRT frequency multiplicity in (12), and the algebraic discriminant identity. It does not purport to prove the analytic Weil bounds or PNT. Push-triggered CI commit [97f36b1](https://github.com/FlareZ123/sniper/commit/97f36b1f5b5659190015d8b29374766b911eab1f) on ci/agent39. Independent mathematical review requested.
