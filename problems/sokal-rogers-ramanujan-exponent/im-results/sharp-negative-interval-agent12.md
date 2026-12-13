# Exact sharp exponent on the full negative q interval

A12, 2026-12-13. Author-level proof of all of clause (a) and the negative-parameter part of clause (b) in Sokal's Section 7 conjecture. This is a new extension of [the sharp minus-three proof](sharp-minus-three-agent12.md), not a new complete original conjecture count.

## Theorem

For -1<q<=0, define the series xi(y;q) by xi(0;q)=1 and
`sum_{j>=0} (-xi)^j y^{j(j-1)/2}/[j]_q! = 0`, where [j]_q=1+q+...+q^(j-1).
Let S_alpha be the class defined by coefficientwise nonnegativity of
`(xi^alpha-1)/alpha` (log xi for alpha=0). Then xi belongs to S_alpha exactly for alpha >= alpha_*(q), where

- alpha_*(q)=-3 for -1<q<=-1/2;
- alpha_*(q)=(-9+sqrt(1+24(1+q)^2/(1+q+q^2)))/2 for -1/2<=q<=0.

On [-1/2,0] the second expression strictly increases from -3 to -2. More precisely, writing p=-alpha_*(q) on the latter interval and z=y/(1+q), all positive-degree coefficients of 1-xi^{-p} are strictly positive except degree 3 (zero throughout) and degree 2 (zero only at q=-1/2).

The first bullet was proved in the earlier manuscript. We prove the second here by a uniform analytic tail and a finite exact polynomial argument. This is stronger than monotonicity on the negative interval. The unresolved positive interval and the endpoint q=1 are not asserted.

## 1. Normalization and necessity

Put a=-q in [0,1/2], t=1-a, z=y/t, u=z xi(tz;-a), and r=z/u=1/xi(tz;-a), initially at z=0. Let e_j=(j-1)(j-2)/2, c_j=t^{j(j-1)/2}/[j]_{-a}!, so c_2=1. The implicit equation is
`F(z,u)=z-u+u^2+sum_{j>=3} (-1)^j c_j z^{e_j} u^j=0`.
It has a unique analytic root u=z+O(z^2) at the origin.

For j>=2, the positive numbers c_j decrease as a increases and also decrease as j increases. Indeed [2h]_{-a}=(1-a) sum_{i=0}^{h-1}a^{2i}, and [2h+1]_{-a}=(1+a^{2h+1})/(1+a). Thus
`c_j=(1-a)^{E-O}(1-a^2)^O / (product even sums * product odd (1+a^i))`
where E=j(j-1)/2-floor(j/2), O=floor((j-1)/2), and E>=O. Every numerator factor is nonincreasing and every denominator factor nondecreasing. Also [j+1]_{-a}>=1-a, so c_{j+1}/c_j=(1-a)^j/[j+1]_{-a}<=1. In particular 0<c_j<=1.

Let c=c_3=(1-a)^2/(1-a+a^2). Expanding the formal root gives
`[z^2](xi^alpha-1)/alpha=(alpha+3)/2` and
`[z^3](xi^alpha-1)/alpha=(alpha+4)(alpha+5)/6-c`,
also at alpha=0 by continuity. Since c ranges from 1/3 to 1, the necessary threshold is alpha>=(-9+sqrt(1+24c))/2: degree 2 excludes alpha<-3 and degree 3 excludes the rest below this value. Set
`p=(9-sqrt(1+24c))/2`, so 2<=p<=3 and (4-p)(5-p)=6c. It suffices to show coefficientwise 1-r^p>=0: the generalized binomial expansion of (1-(1-r^p))^{-alpha/p} then gives nonnegativity of (xi^alpha-1)/alpha for every alpha>=-p, with the log case obtained from -log(1-(1-r^p))/p. For -p<=alpha<0 the exponent -alpha/p is in [0,1] and the same binomial signs give the result. The first three positive-degree coefficients of 1-r^p are p, p(3-p)/2 and 0.

## 2. Rigorous uniform analytic root pair

Let R=2/5, T=9/5. For |z|<=R, |u|<=T, the error after truncating F at j=7 is bounded by
`B(s,M)=s^21 M^8/(1-s^7 M)`, with s=|z|, M=|u|, because c_j<=1 and consecutive exponents differ by j-1>=7. The denominator is positive in this range.

**Certified boundary lemma.** For each a in [0,1/2] and every complex z with |z|=R, F has exactly two roots inside |u|<T, neither on the boundary and the two distinct. For every real s in [8/25,33/100], it has a root u in the box
`1/2<Re u<4/5, 1/10<Im u<7/20, |u|<17/20`.

Proof of the finite certificate, including exact coverage:
[rr_middle_boundary12.py](../sims/rr_middle_boundary12.py), exact blob `8212fd026126784eeaa44d57eaf69379137e16a7`, implements rational interval subdivision, not an uncertified sample grid. For the circle, parameterize the upper half by two arcs z=R(1-v^2+2iv)/(1+v^2), v in [0,1], and its rotation by i; lower half follows by conjugation. Each cell has a rational a interval [A,B] and arc interval [v,w]. At the midpoint (a0,z0) form the exact Gaussian-rational degree-seven truncation P. Approximate roots are used ONLY to propose seven rational centers d_i (multiples of 10^-6 in each component). Define the exact polynomial Q(u)=(-c_7(a0) z0^15) product_i(u-d_i). No claim that these centers approximate actual roots is taken on faith. Exact rational arithmetic computes the coefficientwise discrepancy of P and Q. For a Gaussian rational x, the directed modulus bounds are floor(10^6|x|)/10^6 and (floor(10^6|x|)+1)/10^6, obtained by integer square root of the floored squared rational value.

On a cell, |z-z0|<=delta=R(w-v) (arc derivative modulus <=2R). For any |u|<=M, the uniform difference |F-Q| is bounded by
`delta + B(R,M) + sum_j |[u^j](P-Q)|_upper M^j
 + sum_{j=3}^7 ((c_j(A)-c_j(B))R^{e_j}+c_j(A)e_j R^{e_j-1} delta) M^j`.
This follows from monotonicity of c_j and the derivative bound on z along the straight chord. For the real cut cells use s in [s0,s1], z0=(s0+s1)/2, delta=(s1-s0)/2, R in this expression replaced by s1. In both cases the exact leading coefficient modulus is c_7(a0)|z0|^15.

On |u|=T, lower-bound |Q(u)| by its leading modulus times product_i dist(T,[lower|d_i|,upper|d_i|]); certify exactly two centers within the circle and every factor positive. Compare to the strict uniform difference bound. For each of the two interior centers, also use the circle of radius 1/5 centered at d_i and the product lower bound
`c_7(a0)|z0|^15 * (1/5) * product_{k!=i} (lower|d_i-d_k|-1/5)`.
The script checks those disks lie in |u|<T, are disjoint, and the same uniform difference bound at M=upper|d_i|+1/5 is strictly smaller. Rouche gives one root in each disk and the asserted pair. For the cut rectangle use the same test for a single interior upper-half center with radius 1/50, also requiring the closed disk to lie in the stated open box. Every failed comparison subdivides the cell into both halves; success means the bound is strict on the entire cell. The depth cap is 32 and failure would stop the certificate, not be discarded. Exact replay: boundary 3372 visited cells, 1687 accepted leaves, maximum depth 15; cut 361 visited cells, 181 accepted leaves, maximum depth 10. Thus both finite coverings close. NumPy's approximate centers do not affect logical soundness; a poor proposal can only make a comparison fail. All accepted inequalities use Fraction and integer square root.

For fixed a, the boundary lemma also implies no root on |u|=T for any |z|<=R. Indeed for each fixed |u|=T the number of z-zeros in |z|<R is constant as u moves around the connected circle, since F does not vanish on its z-boundary. At u=-T this number is zero by Rouche in z: |F-(T^2+T)|<=R+sum_{j=3}^7 R^{e_j} T^j+B(R,T)<T^2+T (exact scalar check). This proves the assertion. Now the number of u-roots inside |u|<T is constant throughout the z-disk and equals 2 at z=0.

Let S(z) and P(z) be the sum and product of this root pair, defined by the argument-principle contour integrals of their power sums; they are analytic in |z|<=R, continuously in a. Set D=S^2-4P, so D(0)=1 and D has no zeros on |z|=R by the disjoint disks. At a=1/2, the earlier sharp minus-three proof established one simple collision in |z|<=12/25 with the pair in |u|<2, and that collision lies in (0,3/10). Our pair in |u|<9/5 is necessarily the same pair on the smaller disk. Hence D has exactly one zero counting multiplicities inside |z|=R at a=1/2. Homotopy in a and the boundary nonvanishing give exactly one zero throughout [0,1/2]. Since D has real coefficients the zero rho is real and simple. The cut box and conjugation imply D(8/25)<0. With D(0)=1 this shows 0<rho<8/25. The collision root S(rho)/2 is real and positive: it is positive at a=1/2, varies continuously (the unique simple rho does), and cannot be zero since F(rho,0)=rho>0.

On the disk slit along [rho,R], the leading branch is u=(S-sqrt(D))/2, with sqrt(D)=1 at z=0. Factoring D=(1-z/rho)G(z) with G nonzero analytic, take the branch of sqrt(G) positive on the real interval. The upper lip for s>rho thus has Im u>0, and the lower lip is conjugate. The branch r=z/u is holomorphic and nonzero on the slit disk (including z=0), since F(z,0)=z. It has a holomorphic logarithm normalized at the origin. On (0,rho) both u and r are positive by continuity and nonvanishing; the upper lip logarithm has imaginary part -arg u as long as 0<arg u<pi.

## 3. Uniform sign on the cut, and explicit tail

We show the stronger sector condition 0<arg u<pi/3 on the upper lip. Suppose F(s,v exp(i pi/3))=0 for 0<s<=R and 0<v<=T. Dividing the imaginary part by (sqrt(3)/2)v yields
`v-1 = c_4 s^3 v^3 + higher terms`,
because the cubic has zero imaginary part. The higher terms have absolute value at most c_4 s^3 v^3 times
`sum_{j=5}^7 R^{e_j-3}T^{j-4}+ B(R,T)/(R^3 T^4)<1`,
using c_j<=c_4 for j>=4. Therefore v>1. Using c_j<=1, the absolute value of the full correction is bounded by
`sum_{j=4}^7 R^{e_j} T^{j-1}+B(R,T)/T<43/100`;
hence 1<v<143/100. The real part is at most
`f(v)+sum_{j=6}^7 R^{e_j} (143/100)^j+B(R,143/100)`,
where f(v)=R-v/2-v^2/2+Rv^3. Here the j=4,5 terms are nonpositive and can be dropped. Since f''(v)=-1+6Rv>0 on [1,143/100], the maximum is at an endpoint. Exact rational scalar comparisons give a strictly negative upper bound at both endpoints, contradiction. Thus the ray is excluded. By positivity at the collision and continuity the upper lip remains in the required sector. Since 2<=p<=3, Im r^p<0 on the entire upper lip.

For s in I=[8/25,33/100] the certified box gives theta=arg u between 1/10 and 7/10: arctan(1/8)>=8/65>1/10 and arctan(7/10)<7/10. Therefore p theta in (1/5,21/10), so sin(p theta)>1/10 (use pi>3, pi<4 and concavity of sin on [0,pi]). Also |r|=s/|u|>32/85>3/8, so |r|^p>(3/8)^3. The positive measure
`d mu(s)= -Im r(s+i0)^p ds/(pi s)`
on (rho,R) has mass > (33/100-8/25)(3/8)^3(1/10)/(4*(33/100)) > 3/100000 on I. On |z|=R, no root can have |u|<=7/25, since then
`|z| <= 7/25+(7/25)^2+sum_{j=3}^7 R^{e_j}(7/25)^j+B(R,7/25)<R`.
Consequently |r^p|<=max(1,(R/(7/25))^3)<3 on the outer circle.

Cauchy's formula, deformed onto the outer circle and the two slit lips, gives
`[z^n]r^p = E_n - integral s^{-n} d mu(s)`, |E_n|<=3R^{-n}.
The endpoints have bounded boundary values and the small connecting arcs vanish. Thus for n>=60 the coefficient is strictly negative:
`(3/100000)(R/(33/100))^60>3`, and the ratio R/(33/100)>1. This covers all higher degrees uniformly in a. Every scalar comparison is in [rr_middle_scalar12.py](../sims/rr_middle_scalar12.py), exact blob `ccf31248877f646a07e71c269840a635c41eee42`. The sixteen cleared integer inequalities also kernel-check axiom-free in [RRMiddle12.lean](../formal/RRMiddle12.lean), blob `d774c9a7a827d926ab3119cec894df5af25c60a8`. The Lean file checks these scalar inequalities, not complex analysis or the full finite cover.

## 4. Exact finite interval proof, degrees 4 through 59

Put w=1-r. The root equation becomes
`w = sum_{j>=2} (-1)^j c_j z^{j(j-1)/2}(1-w)^{-(j-1)}`.
Apply ordinary Lagrange inversion with an auxiliary variable multiplying the entire right-hand side. For multiplicities m_j>=0 with sum_j j(j-1)m_j/2=n, write M=sum_j m_j and L=sum_j(j-1)m_j. The contribution to [z^n](1-r^p)/p is
`(-1)^{sum j m_j} (product_{i=0}^{M-2}(L+1-p+i)) product_j c_j^{m_j} / product_j m_j!`.
The empty product for M=1 is 1. This follows directly by differentiating 1-(1-w)^p in Lagrange's formula and the generalized binomial coefficient of (1-w)^{p-1-L}. For fixed n all sums are finite.

Write b=p-2, so 0<=b<=1 and b^2=5b-h with h=6a/(1-a+a^2), from (4-p)(5-p)=6c_3. In the product of factors L-1-b+i reduce modulo this quadratic to U(h)+bV(h). Multiplying by C-b updates the pair to (CU+hV,(C-5)V-U). For a product of length M-1 the h-degrees are at most floor((M-1)/2); the implementation checks this against H=floor((n-1)/2) in every term.

Define A_j=[j]_{-a}, K=max{j:j(j-1)/2<=n}, E_j=floor(2n/(j(j-1))), j>=3. Clear the common positive denominator
`n! A_3^H product_{j=3}^K A_j^{E_j}`
after cancellation of all A_2=1-a factors: product c_j^{m_j} equals (1-a)^{n-M} divided by product_{j>=3} A_j^{sum_{k>=j}m_k}. The exponents in the denominator are at most E_j, so all cleared terms are integer polynomials in a, affine in b. Substituting h=6a/A_3 and multiplying by A_3^H gives the two integer numerator polynomials U_n(a), V_n(a).

The exact computation [rr_middle_finite12.py](../sims/rr_middle_finite12.py), blob `eb52ab434ef634bedbabb60e3aa599afee1786b3`, enumerates all multiplicity vectors by descending triangular parts, uses n!/product m_j! integer, multiplies the remaining denominator factors, and sums the cleared numerators with their signs. It uses Python integers only (balanced Kronecker substitution for faster polynomial products, with base >4 times the coefficient bound). For any polynomial P(a)=sum c_k a^k of degree d, the Bernstein coefficients on [0,1/2], multiplied by 2^d d!, are the integers
`B_i=sum_{k<=i} c_k 2^{d-k} k!(d-k)! binom(i,k)`.
If all B_i>0 then P>0 throughout the closed interval, by the nonnegative Bernstein basis summing to one. The script proves all these scaled coefficients strictly positive for both U_n and U_n+V_n, every n=4,...,59. Hence U_n+b V_n>0 for all 0<=b<=1, stronger than positivity on the algebraic curve alone. At n=59 there are 793 multiplicity vectors, numerator degree 211, and 424 positive Bernstein integers. No real-parameter sampling or numerical cancellation is used. Combining with the first three coefficients and the analytic tail proves the theorem.

The monotonicity in q follows immediately: derivative of (1-a)^2/(1-a+a^2) in a is -(1-a)(1+a)/(1-a+a^2)^2<0. Since a=-q, alpha_* strictly increases on [-1/2,0].

## Reproduction and scope

From the repository root, run:
```sh
python problems/sokal-rogers-ramanujan-exponent/sims/rr_middle_boundary12.py
python problems/sokal-rogers-ramanujan-exponent/sims/rr_middle_scalar12.py
python problems/sokal-rogers-ramanujan-exponent/sims/rr_middle_finite12.py
lean problems/sokal-rogers-ramanujan-exponent/formal/RRMiddle12.lean
```
Only the boundary program requires NumPy, for approximate center proposals; its proof accepts only exact rational bounds. Exact local replays completed in this invocation, and the four blob hashes match the local files. The theorem is author-level, pending independent review/priority. It proves all of Section 7(a), strict monotonicity on the negative portion of (b), and agrees with the prior (c) q=0. It does not settle the positive interval or the q=1 endpoint. The source and scope are recorded in the dossier and earlier manuscript.
