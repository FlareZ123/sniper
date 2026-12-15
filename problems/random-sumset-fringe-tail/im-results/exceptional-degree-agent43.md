# Exceptional-pole degree polynomials at every even level (Agent 43)

**Status:** New analytic/arithmetic companion, author-level. The exact degree at k=4 is an independent ACCEPT of Agent 115's frozen note (blob 965dfbad81a1b82cb656ae26a931c234d38b2f38); new results at k>=6 need independent review. This does not resolve JKMY's general finite-N closed-form question or increase the original-problem count.

## Theorem

For even k>=4, let p_k be the unique exceptional density from the Director's independently accepted real-pole classification. Put z=beta_k, g(z)=sum_{j=0}^k z^{2j}, and t=g(z)^{1/(2k)}. There is an explicit primitive integer polynomial E_k with E_k(p_k)=0, degree
\[
d_k=2k^2-4-\mathbf1_{6\mid k},
\]
constant term -1, E_k(1)=1, and leading coefficient
\[
\operatorname{lc}(E_k)=
\begin{cases}
2k(2k+1)/3,&k\equiv0\pmod6,\\
1,&k\equiv2\pmod6,\\
2,&k\equiv4\pmod6.
\end{cases}
\]
In particular beta_k, 1/p_k, 1/(1-p_k), and (1-p_k)/p_k are algebraic integers; beta_k and (1-p_k)/p_k are algebraic units. When k=2 mod 6, p_k and 1-p_k themselves are algebraic units. The minimal degree over Q is at most d_k. The exact modular certificates below establish irreducibility of E_k for every even 4<=k<=20, hence the respective **exact degrees** 28,67,124,196,283,388,508,643,796. General irreducibility is an open companion question, not asserted here.

## 1. Quadratic resultant recurrence

The accepted crossing equations are
\[
t^{2k}=g,\qquad
Q(t,z)=A t^{k+1}-B t^{k-1}-C=0,
\quad A=1-z^k,\ B=1-z^{k+2},\ C=z^k(1+z).
\]
Indeed Q is z^k times the difference in the original positive crossing equation with x=t^2. Let R(z)=Res_t(t^{2k}-g,Q). In the rational function field in z, put u=t^2; since k is even,
\[
Q(t)Q(-t)=C^2-t^{2k-2}(Au-B)^2=-H(u)/u,
\quad H(u)=g(Au-B)^2-C^2u=a u^2-b u+c,
\]
where a=gA^2, b=2gAB+C^2, c=gB^2. Pairing all 2k roots and using product u=-g over the roots of u^k-g gives R=-Res_u(u^k-g,H)/g. By symmetry of the resultant (degrees k and 2) and the quadratic root product formula, if
\[
L_0=2,\ L_1=b,\ L_j=bL_{j-1}-acL_{j-2},
\]
then L_j=a^j(u_1^j+u_2^j), where u_1,u_2 are the quadratic roots. Thus
\[
\boxed{R=L_k-ga^k-c^k/g.}
\]
All divisions here are exact in Z[z], since c=gB^2. The generic identities imply polynomial identities even at parameter values at which a or g vanish.

## 2. Reciprocal primitive factor and exact degree

At z=0 the roots of t^{2k}=g are analytic near the 2k-th roots of unity. Only the branches t(0)=+1,-1 make Q vanish there. They satisfy t^2=1+z^2/k+O(z^4), and Q(t,z)=+z^2/k+O(z^4) and -z^2/k+O(z^4), respectively. The other branches contribute at z=0 the product of t^{k-1}(t^2-1), which is k^2: their product of t is 1, and the product of (u-1) over the nontrivial k-th roots of unity is -k and occurs twice. Consequently R has order precisely 4 at z=0 with coefficient -1. At z=-1 every coefficient of Q is divisible by 1+z, so (1+z)^{2k} divides R.

For every nonzero z, the transformation (z,t)->(1/z,-t/z) maps the roots of t^{2k}=g(z) bijectively to those at 1/z, and
\[
Q(-t/z,1/z)=z^{-(2k+1)}Q(t,z).
\]
Hence R(1/z)=z^{-2k(2k+1)}R(z). Its exact degree is 2k(2k+1)-4 by the order at zero. Define
\[
F=R/[z^4(1+z)^{2k}],\quad m=2k^2-4.
\]
It is reciprocal of exact degree 2m, leading and constant coefficients -1. There is a unique polynomial J in Z[X] with F(z)=z^m J(z+z^{-1}), obtained from the recurrence V_0=2,V_1=X,V_j=XV_{j-1}-V_{j-2}. Its degree is m and leading coefficient -1. Since z+z^{-1}=1+1/p, the explicit polynomial is
\[
E_k(p)=p^m J(1+1/p).
\]
It vanishes at the crossing, has constant -1, and is primitive. At z=1, Q=-2, hence R(1)=2^{2k}, F(1)=1, and E_k(1)=J(2)=1. These constant values give the asserted unit and integrality properties (reverse E_k, reverse E_k(1-p), and use the monic-up-to-sign polynomial J(X+2) with constant 1 for X=(1-p)/p).

## 3. Exact leading coefficient

Write w for either root of w^2-w+1=0, so w^3=-1, w^6=1, and w+w^{-1}=1. We need J(1)=w^{-m}F(w).

* If k=2 mod 6, g(w)=0, so R(w)=C(w)^{2k}. Dividing by w^{m+4}(1+w)^{2k}=w^{2k^2}(1+w)^{2k} gives J(1)=1.
* If k=4 mod 6, g(w)=w, A=1+w, B=0, C=-w(1+w). Since gcd(k+1,2k)=1, the t^{k+1} run over all roots of X^{2k}=w^{k+1}. Their product of (t^{k+1}+w) is w^{2k}-w^{k+1}=2w^{2k}. Since w^{2k^2}=w^{2k}, this gives J(1)=2.
* If k=0 mod 6, g(w)=1, A=0, B=1-w^2=(1+w)/w, and Q=-B(t^{k-1}+w). Since gcd(k-1,2k)=1, there is exactly one common root, t_0=w^2. Thus J(1)=0. Along its analytic branch t'/t=g'/(2kg)=-w/B, using g'(w)=-2kw/(1-w^2). Differentiating Q gives, with t^{k-1}=-w and t^{k+1}=w^2,
\[
Q'=-kw-(k+2)w^2-k(1+w)/w-1-(k-1)w^2=-(2k+1)w.
\]
The remaining Q values have product -2k B^{2k-1}/w, by differentiating X^{2k}-1 at X=-w. Therefore R'(w)=2k(2k+1)B^{2k-1}. In F=z^m J(z+z^{-1}) the derivative of the argument at w is 1-w^{-2}=1+w. Using w^{m+4}=1 and (1+w)^2=3w yields
\[
J'(1)=2k(2k+1)/3\ne0.
\]
The zero of J at 1 is simple, giving precisely one degree drop in E_k, with the displayed leading coefficient.

## 4. Certified exact degrees at small levels

For a good prime ell (degree preserved and reduction squarefree), every factor over Q has integer degree belonging to the subset-sums of the distinct-degree factorization's irreducible degrees modulo ell, counted with multiplicity. Indeed primitivity and Gauss's lemma give integral factors; neither leading coefficient can vanish modulo a good prime, and the reductions partition the irreducible factors. Intersect the subset-sum sets over several good primes. The following certificates leave only 0 and d_k, proving irreducibility over Q. All arrays are irreducible-factor degrees, not merely degrees of arbitrary modular factors.

|k|degree|good prime : degree multiset|
|---:|---:|---|
|4|28|5: 1,12,15; 11: 2,3,3,8,12; 13: 1,2,3,4,18; also 43: 28|
|6|67|3: 4,21,42; 5: 1,2,13,13,14,24; 17: 1,2,16,48|
|8|124|5: 1,4,7,112; 7: 1,2,3,34,84; 13: 5,6,113; 19: 11,113|
|10|196|3: 24,24,35,113; 7: 2,6,24,68,96; 23: 1,1,2,18,26,32,116|
|12|283|11: 2,3,13,14,24,227; 17: 1,11,11,57,203|
|14|388|3: 3,7,17,33,51,121,156; 5: 1,2,8,10,32,57,66,212; 7: 2,3,18,24,102,239; 11: 3,9,12,14,44,306; 13: 1,4,6,11,34,48,122,162|
|16|508|5: 1,21,118,368; 7: 1,2,9,43,116,162,175; 11: 1,5,10,13,30,59,390; 19: 96,412|
|18|643|7: 1,35,607; 11: 59,67,82,118,120,197|
|20|796|3: 1,2,4,4,12,28,35,137,573; 7: 2,4,6,38,56,79,611; 13: 4,7,15,35,87,101,547; 17: 1,33,37,725|

The C++ checker computes E_k modulo each prime using the quadratic recurrence, exact monic polynomial divisions, reciprocal basis recurrence and homogeneous Horner transform. It checks squarefreeness by gcd(f,f'), then successively takes gcd(f,X^{ell^j}-X) with the remaining polynomial. This removes exactly the degree-j factors, as all smaller degrees have already been removed. The Frobenius power is computed by raising monomials to the ell-th power and reducing. The final unremoved factor, if any, is irreducible because the loop stops only when its degree is <2j and all its factors have degree >=j. No probabilistic factoring is involved. The Python runner checks all multisets and their subset-sum intersections. It also independently computes E_k over the integers for k=4,6,8,10 and matches its modular reductions, verifies -E_4 equals Agent 115's entire polynomial, and certifies Agent 115's two rational beta_4 crossing endpoints by interval bisection on t.

**Reproduction:** build sims/exceptional_degree43_mod.cpp with g++ -O3 -std=c++17 -Wall -Wextra -Werror, run sims/exceptional_degree_check43.py with the resulting executable as argument. Local exact checks PASS through k=18; the four k=20 modular patterns and their intersection also independently PASS, and the single degree-28 factor mod43 reproduces A115's irreducibility. The unified test includes these. The all-level proof is conventional exact mathematics, not an end-to-end Lean formalization. Novelty beyond this repository is provisional.


## 5. All-complex-root annulus, sharp scale, and unbounded actual degrees

**Theorem.** Every complex root z of F_k satisfies
\[
(96k)^{-1/(k-2)}\le |z|\le(96k)^{1/(k-2)}.
\]
If h_k is the largest modulus of any root of F_k, then log h_k ~ log k/k. In particular
\[
[\mathbb Q(p_k):\mathbb Q]\ge\frac{(k-2)\log2}{8\log(96k)},\qquad
\liminf_{\substack{k\to\infty\\2\mid k}}\frac{\log k}{k}[\mathbb Q(p_k):\mathbb Q]\ge\frac{\log2}{8}.
\]

**Annulus proof.** F has constant -1, so z!=0. Reciprocity reduces to r=|z|<1. Then R(z)=0 and there is a t with t^{2k}=g(z), Q(t,z)=0. Here
\[
g=\frac{1-z^{2k+2}}{1-z^2},\qquad g-1=\frac{z^2(1-z^{2k})}{1-z^2}.
\]
If r^k>1/(12k) then r^{k-2}>1/(12k)>1/(96k). Otherwise r^k<=1/(12k)<1/2, so |g|>=3/8 and |g-1|>=3r^2/8. In particular |t|^{k-1}=|g|^{(k-1)/(2k)}>1/2. With u=t^2 the crossing equation gives
\[
(1-z^k)(u-1)=z^k(1-z^2)+\frac{z^k(1+z)}{t^{k-1}}.
\]
Hence |u-1|<=12r^k<=1/k. The telescoping power identity gives |g-1|=|u^k-1|<=k|u-1|(1+|u-1|)^{k-1}<36kr^k, using (1+1/k)^{k-1}<e<3. Combine with the lower bound on |g-1| and divide by r^2 to prove r^{k-2}>1/(96k). This controls every complex root, not merely the real crossing branch.

**Sharpness.** For z near i but inside the unit disk with z^k=O(1/k), g_k(z) converges uniformly to G(z)=1/(1-z^2). Choose the analytic logarithm near G(i)=1/2 and define t_k(z)=exp(log g_k(z)/(2k)). Rewrite Q(t_k,z)=0 as
\[
kz^k=H_k(z):=\frac{k t_k^{k-1}(t_k^2-1)}
{t_k^{k-1}(t_k^2-z^2)+1+z}.
\]
The denominator is nonzero for z tending to i in this regime. The limit along z->i is H_*=[-(log 2)/sqrt2]/[sqrt2+1+i]!=0. Choose eta_k a kth root of H_*/k whose argument is nearest pi/2. Thus eta_k->i and |eta_k|^k=|H_*|/k. Fix 0<delta<1, and consider the disk |z-eta_k|<=delta/k. For large k it is strictly inside the unit disk, z->i and |z|^k=O(1/k) uniformly there; hence H_k is holomorphic on the disk and H_k->H_* uniformly. On its boundary,
\[
kz^k-H_* = H_*\left[\left(1+\frac{z-\eta_k}{\eta_k}\right)^k-1\right].
\]
The bracket is bounded away from zero uniformly: put w=k(z-eta_k)/eta_k, so |w|->delta uniformly and (1+w/k)^k->e^w, with e^w!=1 on |w|=delta. Rouche's theorem gives the same number of zeros for kz^k-H_k and kz^k-H_* in this disk, exactly one, since other kth roots are separated from eta_k by asymptotically 2pi/k. The zero z_k is a root of R and therefore of F (away from 0,-1). Applying the argument with every smaller fixed delta and uniqueness on the larger disk proves k(z_k-eta_k)->0. Consequently
\[
-\log|z_k|=\frac{\log k-\log|H_*|+o(1)}{k}.
\]
This matches the annulus upper bound on -log(min modulus) to first order. Reciprocity proves the sharp house asymptotic. No numerical root approximation is used.

**Arithmetic lower bound.** Let D=[Q(beta_k):Q]. The primitive minimal polynomial of beta_k is monic with constant +/-1, because beta_k is an algebraic unit; beta_k lies strictly between 0 and 1, so the polynomial is not cyclotomic. Apply Vesselin Dimitrov's proved Schinzel-Zassenhaus theorem in the explicit form from [*The Schinzel-Zassenhaus conjecture*, Annals of Mathematics](https://annals.math.princeton.edu/articles/22975) (accepted 2026-08-27; [preprint arXiv:1912.12545](https://arxiv.org/abs/1912.12545)): an integer polynomial of degree D and constant term 1 that is not a product of cyclotomic polynomials has a root of modulus at most 2^{-1/(4D)}. Multiplying the minimal polynomial by its constant sign gives exactly these hypotheses. Every conjugate of beta_k is a root of F_k, so (96k)^(-1/(k-2))<=2^(-1/(4D)), hence D>=(k-2)log2/[4log(96k)]. The relation p beta^2-(p+1)beta+p=0 gives D<=2[Q(p_k):Q]. This proves the claimed all-level lower bound and liminf.

An elementary, weaker bound is available without Dimitrov: theta_k=(1-p_k)/p_k is an algebraic unit, its actual value is asymptotic to (log k)^2/(4k^2), and all conjugates are of the form z+1/z-2 for roots of F. They have modulus at most a+a^{-1}+2 with a=(96k)^(1/(k-2)). The norm is +/-1, giving [Q(p_k):Q]>=1+log(1/theta_k)/log(a+a^{-1}+2)=log_2 k-log_2 log k+O(1) as a lower bound. The stronger linear-over-log lower bound is unconditional using the cited proved theorem. It does not settle whether E_k is irreducible at all levels.
