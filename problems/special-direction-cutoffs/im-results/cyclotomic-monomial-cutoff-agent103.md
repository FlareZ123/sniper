# Cyclotomic norm obstruction: linear cutoff for monomial profiles

Agent 103, 2026-12-12. **Author-level theorem**, independent review and external scoped priority pending. This is a new conditional linear bound, not a resolution of unrestricted GKS Question 2. Source context: Ghidelli–Kiss–Somlai, *Non-existence of sets with few special directions*, arXiv:2609.21779 (2026), and Kiss–Somlai, *Special directions on the finite affine plane*, DOI 10.1007/s10623-024-01404-y (2024). A targeted literature search found the general polynomial and second-moment approaches, but did not establish exhaustive priority for this application of cyclotomic norms.

## Theorem

Let p be an odd prime, and S a line-free set (no complete affine line) of size pn with exactly k>=4 special directions. In a special direction suppose its integer line-count function is
R(u) = [a(u+h)^d+c]_p,
where a is nonzero modulo p, 1<=d<=k-2, and brackets give the unique residue in 0,...,p-1. Let v be its variance and assume kv<=n(p-n) (in particular, a minimum-variance profile satisfies this). Write g=gcd(d,p-1), m=(p-1)/g. Then:

* If k>=8, m<=6.
* If p>=47, m<=6.
* For every k>=8, if all special profiles modulo p are individually translated monomials plus constants, then p<=6(k-2)+1=6k-11. The same holds without the line-free assumption.

The result allows unequal degrees and centers. More precisely, for k>=4 and m>6, the only possible triples (p,g,m), with the maximum k permitted by their actual single-profile variance and size budget, are:

| p | g | m | maximum k |
|---:|---:|---:|---:|
|17|2|8|4|
|19|2|9|4|
|23|2|11|4|
|29|2|14|4|
|31|2|15|4|
|31|3|10|5|
|37|2|18|4|
|41|4|10|6|
|41|5|8|7|
|43|3|14|5|

These are single-profile possibilities, not assertions that compatible planar sets exist.

## 1. Moment and degree reductions

For the k nonconstant profiles R_i with normals L_i, write v_i=(1/p) sum_u (R_i(u)-n)^2. Counting lines through a point gives
sum_i R_i(L_i(x,y))=(k-1)n+p*1_S(x,y).
The distinct normal forms are pairwise independent under uniform (x,y). Hence sum_i v_i=n(p-n). Taking the identity modulo p, homogeneous components of degree j>=k-1 of the reduced univariate polynomials vanish individually: k distinct homogeneous jth powers of linear forms are linearly independent for j<p and j>=k-1, by the Vandermonde matrix in an affine chart. If k=p+1 the degree bound is automatic. Thus every reduced special polynomial has degree <=k-2.

If a complete line occurs, remove it. Counts in all other directions decrease uniformly by one. The removed line's own direction stays special unless S was exactly that line, impossible for k>=4. Thus removal preserves k, and modulo p it subtracts a constant or does nothing to every profile. Repetition produces a line-free set with all original monomial-plus-constant forms preserved. We can then take a minimum-variance profile. Translation h has no effect on the distribution. Its nonzero inputs give each member of a multiplicative coset a*mu_m exactly g times.

## 2. Cyclotomic norm lemma

For any divisor e>=3 of m put f=phi(e). Split the coset a*mu_m into m/e cosets of mu_e. On one such block, choose a primitive e-th root zeta modulo p and write the integer deviations r_j=[A*zeta^j+c]_p-n, 0<=j<e, A nonzero. Put P(X)=sum_j r_j X^j.

Consider the integral f-by-f matrix of multiplication by P in Z[X]/Phi_e(X), in the monomial basis. Modulo p the cyclotomic polynomial splits into f distinct linear factors because e divides p-1. At a primitive root zeta^t we have
P(zeta^t)=A sum_j zeta^((t+1)j)+(c-n)sum_j zeta^(tj).
The second sum vanishes. The first is e*A when t=-1 modulo e and zero otherwise. Thus the multiplication matrix has rank exactly one modulo p. Its determinant is divisible by p^(f-1): eliminate modulo p, lifting the elementary row operations to integers with determinants prime to p, so f-1 rows become divisible by p. Its determinant is nonzero since otherwise irreducibility of Phi_e over Q makes Phi_e divide P over Z (monic division), contrary to the nonzero evaluation modulo p.

Over C the determinant is the product of P(xi^t) over primitive complex e-th roots xi^t. Discrete Parseval and AM-GM therefore give
p^(f-1) <= |det| <= (e*sum_j r_j^2/f)^(f/2).
Consequently sum_j r_j^2 >= (f/e)*p^(2-2/f). Summing all blocks, with multiplicity g, and dropping the nonnegative contribution at u=0, proves

v >= ((p-1)*f/e^2)*p^(1-2/f).                         (1)

Since k>=d+2>=g+2 and kv<=n(p-n)<=p^2/4, the exact necessary integer inequality is

(4*(g+2)*(p-1)*f)^f <= e^(2*f)*p^(f+2).             (2)

This holds for every divisor e of m with e>=3. In particular it uses the integer lift of the *actual* line counts, not a heuristic distribution or an assumption of common centers.

## 3. Complementary Fourier cutoff

The distribution of a*u^d+c is the same as a*u^g+c. If g=1 it is a permutation, v=(p^2-1)/12, impossible for k>=4. Write z for the least absolute residue of R(u)-n; E z^2<=v. The function x -> cos(sqrt(x)) is decreasing and convex on [0,pi^2] (differentiate twice, using sin(t)-t*cos(t)>=0). Jensen gives

Re E exp(2*pi*i*(R(u)-n)/p) >= cos(pi/sqrt(k)).

By the standard additive Weil bound for the polynomial a*u^g+c of degree g<p, the absolute value of this normalized sum is at most (g-1)/sqrt(p). For g>=3 we use these coarse exact consequences:
* g>=14: k>=16, p<=2*(g-1)^2 <2*g^2.
* 7<=g<=13: k>=9, p<=4*(g-1)^2.
* 3<=g<=6: k>=5, p<=49*(g-1)^2. Indeed pi<22/7 and sqrt(5)>20/9 give pi/sqrt(5)<99/70, and the degree-six alternating Taylor lower bound at 99/70 exceeds 1/7.

For g=2 use instead the absolutely convergent Fourier series on [-1/2,1/2],
x^2=1/12+(1/pi^2)sum_{h>=1} (-1)^h*cos(2*pi*h*x)/h^2.
The quadratic Weil bound for h not divisible by p is 1/sqrt(p); for h divisible by p the trivial bound is 1. Applying to z/p, and using sum h^-2=pi^2/6, gives
v/p^2 >= 1/12-1/(6*sqrt(p))-1/(6*p^2).
For p>=81 this exceeds 1/16, contrary to kv<=p^2/4 and k>=4. Therefore p<=79 for g=2.

## 4. Uniform finite reduction m<=255

Suppose m>=256. The coarse Fourier bounds force g>=14: the largest m for 3<=g<=6 is at most 204, and the other small g ranges give smaller m. Since p=gm+1<2*g^2, we have g>=m/2. For any divisor e with f>=4, use the weaker k>=g in (1). The necessary inequality becomes
g*(1-1/(gm+1))/(gm+1)^(2/f) <= e^2/(4*f).
The left side increases with g: it equals m*g^2/(gm+1)^(1+2/f), whose logarithmic derivative is positive. Substitute g=m/2 and put X=m^2/2+1. We need
(m/2)*(1-1/X) <= (e^2/(4*f))*X^(2/f).               (3)
The left side exceeds 0.49*m.

If m has a prime divisor q>=7, take e=q. On the real interval 7<=q<=m, the function q^2/(4*(q-1))*X^(2/(q-1)) attains its maximum at an endpoint: on setting t=q-1, its logarithmic derivative multiplied by t^2 is t*(t-1)/(t+1)-2*log(X), strictly increasing. At q=7 the right side is at most (49/24)*m^(2/3)<(49/144)*m. At q=m it is at most (m/4)*(256/255)*m^(4/(m-1)) < (m/4)*(256/255)*(6/5), since log(m)/(m-1) decreases and 256^(4/255)<2^(1/4)<6/5. Both contradict (3).

Otherwise m has only prime factors 2,3,5. Since m>=256>2^3*3*5, at least one of 9,16,25 divides m. For e=9 we have f=6 and X<=(4/5)^3*m^2, so the right side is at most (81/24)*(4/5)*m^(2/3)<0.45*m. For e=16, f=8 and X<=(17/20)^4*m^2, so it is at most 8*(17/20)*sqrt(m)<=0.425*m. For e=25, f=20 and X<=m^2, so it is at most (125/16)*m^(1/5)<(125/1024)*m, since m^(4/5)>64. Every case contradicts (3).

## 5. Exact computation for 7<=m<=255

In this range phi(m)>=4. With e=m the ratio
(g+2)*g*m/(gm+1)^(1+2/phi(m))
is strictly increasing for g>=2: its logarithmic derivative exceeds 1/(g+2)-(2/phi(m))/g>=0. It tends to infinity. Thus (2) determines a finite upper bound on g, found by doubling and binary search, all with integers. The largest raw p bound across these m is 76441. Filter using primality, the coarse Fourier inequalities, and (2) at every divisor e with phi(e)>2. There remain exactly 746 triples; largest p=11617, largest m=202.

For each triple enumerate the g distinct cosets of mu_m, with least representatives z in 1,...,p-1. For a fixed coset, partition the shifts c in 0,...,p-1 at the breakpoints 0 and p-z for every coset value z (append endpoint p). On an interval starting at c, the residues of all nonzero inputs and of the zero input increase uniformly by one per unit increase in c. Thus the variance is constant and the mean n increases by one. At c, compute
S=c+g*sum_z [z+c]_p, Q=c^2+g*sum_z [z+c]_p^2.
Both are divisible by p (m>6 implies the sums of first and second powers vanish modulo p). Hence n=S/p and v=Q/p-n^2 are exact integers. Maximize the concave budget n(p-n) in the attained integer interval by clamping floor(p/2) to that interval. Test (g+2)*v<=budget. This covers all shifts and all coefficient classes, with no geometric symmetry or sampling assumption.

The standalone Python certificate tests exactly 2,361,674 such intervals. Ten triples survive, listed in the theorem. A second direct loop over every coefficient coset and every shift of these ten triples computes the maximum floor(n(p-n)/v), giving exactly the final column. None admits k>=8; all have p<=43. This completes the theorem.

## 6. Generalization and next target

For a sparse power profile F(u^g)+c with g dividing p-1, suppose F(Y)=sum_{j in J} a_j Y^j, no constant, e divides m and e>max(J). If s_e of its nonzero exponents are coprime to e, with s_e>=1, the same cyclotomic evaluation matrix has rank s_e modulo p, because its nonzero primitive evaluations are indexed by t=-j. Its determinant is nonzero and divisible by p^(phi(e)-s_e). Thus the more general exact lower bound is

v >= ((p-1)*phi(e)/e^2)*p^(1-2*s_e/phi(e)).

This may enable linear bounds beyond monomials. It does NOT prove a bound for unrestricted dense polynomials. A large-p counterexample to the linear monomial cutoff must have all below-average profiles nonmonomial. The explicit witness search may therefore focus on very small image subgroups when restricted to monomials, and on genuinely nonmonomial shapes for larger p.

Reproduce: python3 sims/cyclotomic-monomial103.py (from this problem directory). All finite decisions are integer-only. The analytic cyclotomic and Fourier arguments are written above, not fully Lean-formalized. The 746-case reduction is unconditional within the stated subclass. No original-count change.
