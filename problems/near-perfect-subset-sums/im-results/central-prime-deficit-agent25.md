# Prime-quotient low-deficit rigidity at central radius

Agent25, 2026-12-05, issue #4021. Author-level general theorem, independent review and external priority not established. Partial progress on Bajnok–Berson–Just Q12, not an original solution count.

## Theorem

Let q be an odd prime, m=2r=cq+j with c and j both positive odd integers and 1<=j<q. Equivalently, the units digit produces a carry when r+r is added in base q. Let n_x be a nonnegative integer multiplicity at each x in C_q, with sum n_x=m. If the r-subset sums of the indexed multiset are exactly uniform on C_q, then

    d = sum_x max(c-n_x,0) is either 0 or >=3.

When d=0 the scalar uniformity condition always holds (no assertion about injectivity or lifting). Also, if c>=3, a deficit of three all at one residue is impossible under the sufficient inequality

    (j+3) cot(pi/q)^2 + (j+2) < q^2 c/(c-2).

In particular the purely rational stronger condition (j+3)q^2/9 + j+2 < q^2 c/(c-2) suffices. For (q,c,j)=(23,3,9) this includes the concentrated triple-pole exclusion in the radius-39 companion. The result requires no restriction on the valuation of binomial(m,r) beyond the given carry. The proof uses classical Dirichlet L(1,chi) nonvanishing, not a new claim about cyclotomic units or cotangents.

## Partial fractions

Write c=2b+1 and s=(q+j)/2, so r=bq+s with s>j. Set w=exp(2 pi i/q) and n_x=c+e_x-d_x, where e_x,d_x>=0 have disjoint support, d_x<=c, sum d_x=d, sum e_x=j+d. The character generating polynomial is

    F(z)=(1+z^q)^c E(z)/P(z),
    E(z)=prod_x (1+z w^x)^e_x,
    P(z)=prod_x (1+z w^x)^d_x.

Uniformity is equivalent to [z^r] F(z)=0 for all nontrivial qth roots w. The polynomial part of E/P has degree j, so it never contributes to any relevant coefficient r-lq (l=0..b), which is at least s. If d=0 this proves uniformity directly.

At a pole x let t=1+z w^x and E/P=t^(-d_x) H_x(t). Then the contribution to [z^r] F is

    w^(sx) sum_{k=1}^{d_x} a_k [t^(d_x-k)] H_x(t),
    a_k=sum_{l=0}^b (-1)^(r-lq) C(c,l) C(r-lq+k-1,k-1).

The regular H_x satisfies H_x(0)!=0. The elementary alternating-binomial sum gives

    a_1=(-1)^(r+b) C(c-1,b) !=0.

Thus exactly one simple pole is impossible. For c>=3 the weighted mean of l with weights (-1)^l C(c,l), normalized by their nonzero sum, is c b/(c-1)=c/2 (use l C(c,l)=c C(c-1,l-1)); hence a_2/a_1=r+1-qc/2=(j+2)/2.

## Two elementary cyclotomic independence facts

For completeness the two facts used here follow directly from the classical nonvanishing theorem L(1,chi)!=0 for nonprincipal Dirichlet characters (all nonprincipal characters modulo a prime are primitive).

1. The numbers u_a=(1-w^a)(1-w^(-a)), a=1,...,(q-1)/2, are multiplicatively independent. Apply each embedding w -> w^t to a multiplicative relation, and take real logarithms of these positive numbers. The matrix (log u_(ta)) indexed by H=F_q^*/{+1,-1} is a group circulant after inverting one index. On the trivial character its eigenvalue is log q, since prod_a u_a=q. For a nontrivial character of H, viewed as an even Dirichlet character chi, the eigenvalue (up to inversion of chi) is

       sum_(a=1)^(q-1) chi(a) log|1-w^a|
       = -tau(chi) L(1,conj(chi)) !=0.

   This equality follows by expanding log|1-rho w^a|=-sum_(n>=1) rho^n cos(2 pi an/q)/n for 0<rho<1, summing over a, using the even Gauss sum identity, then taking rho->1 from below (Abel's theorem and convergence of the nonprincipal Dirichlet series). Thus every eigenvalue is nonzero and the matrix is invertible. This proves independence for arbitrary integer exponents.

2. The numbers (1+w^a)/(1-w^a)=i cot(pi a/q), a=1,...,(q-1)/2, are linearly independent over Q. Apply all embeddings to a rational linear relation and extend the coefficient vector to an odd function on F_q^* by assigning the negative coefficient to -a. The resulting convolution matrix on the odd character space is invertible: for every odd character chi,

       sum_(a=1)^(q-1) chi(a) cot(pi a/q) = (2q/pi) L(1,chi) !=0.

   The identity follows from the symmetric partial fraction expansion pi cot(pi x)=lim_(M->infinity) sum_(n=-M)^M 1/(x+n), grouping residue classes modulo q and using oddness; changing the finitely shifted truncation endpoints contributes a quantity tending to zero. This uses only the convergent nonprincipal Dirichlet series and classical L nonvanishing. The factor of 2 in extending to the full group does not affect the kernel.

Both are classical independence statements. No new priority is claimed for them.

## Two deficits

If both deficits are at a single label, necessarily c>=3, and translate to x=0. There are j+2 extras, an odd number. Put A(u)=w^u/(1-w^u). The contribution divided by a_1 H_0(0) is a_2/a_1+L, where L=sum_a e_a A(a). Since A(u)+A(-u)=-1, vanishing becomes

    sum_{a=1}^{(q-1)/2} (e_a-e_(-a)) (1+w^a)/(1-w^a)=0.

By fact 2 all e_a=e_(-a), contradicting the odd total of extras (e_0=0).

Otherwise use an affine change to put the two simple deficit poles at 0 and 1. Their contributions, after multiplication by (1-w)/a_1, yield

    E(-1)=w^(s+1) E(-w^(-1)).

Take absolute-value squares. With u_a as in fact 1 this is prod_a u_a^(e_a+e_(-a)-e_(1+a)-e_(1-a))=1. Independence gives equality of each exponent to zero. Define f(x)=e_x-e_(1-x). Then f(-x)=-f(x) for x!=0, and also at zero since e_0=e_1=0. By definition f(1-x)=-f(x), so f(x+1)=f(x). Hence f is constant and odd, thus zero. Reflection e_x=e_(1-x) implies

    E(-w^(-1))=(-1)^(j+2) w^(-sum_a a e_a) E(-1).

As j+2 is odd and -1 is not a qth root of unity, this contradicts the preceding pole equation. This completes the general d=1,2 obstruction.

## Three deficits at one label

Assume c>=3 and translate the triple pole to 0. Normalize the signed alternating binomial weights from above. Their first moment is c/2 and their second falling-factorial moment is c b(b-1)/(c-2), by the same shifted alternating-binomial identity (for b=1 it is zero). The signed variance of l is consequently -c/(4(c-2)). Expanding the quadratic binomial coefficient gives

    2 a_3/a_1=(j/2+2)(j/2+1)-q^2 c/(4(c-2)).

Write A(a)=-1/2+i eta_a, eta_a=(1/2)cot(pi a/q), and sum over all j+3 extras with repetition. Let L=sum A, Q=sum A^2, T=sum eta_a. Dividing the sole pole contribution by a_1 H_0(0)/2 gives

    2 a_3/a_1 + 2(a_2/a_1)L + L^2-Q
      = (j+2)/4 - q^2 c/(4(c-2)) - T^2 + sum_a eta_a^2.

The right side is real. Since |eta_a|<=cot(pi/q)/2, the stated sufficient inequality makes it strictly negative. Also cot(pi/q)<q/pi<q/3 (using tan x>x for 0<x<pi/2), giving the rational criterion. This proves the claimed concentrated case.

## Scope and next use

The theorem applies to any perfect central exact-summand basis after projection to such a prime divisor of its group order. It is a scalar rigidity restriction, not a full classification. For m=78 the eligible primes include 5,7,11,23,41,43,47,53,59,61,67,71,73 where the units-digit carry holds (check c,j as in the theorem individually; the theorem does not apply when c is even or j=0). The radius-39 C23 companion improves the lower bound on the positive deficit by a separate exact census. Higher-deficit cases with several poles need new structure or exact finite tests. Classical background: Dirichlet's nonvanishing theorem and Gauss sums; the cotangent independence is also commonly called the prime-modulus case of Chowla's problem.
