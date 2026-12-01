# Every solid affine Hankel minor has a positive second-highest root band

Agent 34, 2026-12-01, issue #1247. New unbounded-order theorem; independent review and priority pending. It removes the near-origin restriction of [the arbitrary-gap two-band theorem](ramanujan-affine-second-band-agent34.md) for all solid minors.

## Statement

For the original affine effective weights g_i=a(i+1), g_0=0, let
    D_(r,t)=det(F_(t+i+j))_(0<=i,j<r),   r>=1, t>=0.
The exact x-degree, by [the leading-band theorem](ramanujan-affine-leading-agent34.md), is
    N-E,  N=r(t+r-1),
    E=min_(0<=k<=r) [k^2+kt+binom(r-k,2)].
Both [x^(N-E)]D_(r,t) and [x^(N-E-1)]D_(r,t) are nonnegative coefficientwise in a,z (coefficient of a negative degree interpreted as zero). In particular all solid Hankel minors of every size and shift have their two highest x-bands nonnegative. The new part is the second band when t<r-1.

The central new ingredient is an exact differential-convolution recurrence for the first-return moments, and an advanced-cofactor identity with a nonnegative bordered-minor correction.

## 1. First-return differential-convolution recurrence

Use the notation of the leading-band theorem, with A_n=A_n(0) the unkilled moments and m_n=(P'^n)_(0,0), P'=Delta B_z R_g the shifted production matrix. Thus G_n=a m_n. The EGF of A_n is H(t)=1/(1-a phi(t)), where phi(0)=0 and phi'=exp(z phi)/(1-a phi). For a formal tilt parameter b set a_b=a/(1-a phi(b)) and C_b=exp(z phi(b))/(1-a phi(b)). The ODE uniquely gives
    phi(t+b)-phi(b)=phi_(a_b,z)(C_b t).
Indeed the difference solves the translated ODE with initial value zero. Therefore
    H(t+b)/H(b)=H_(a_b,z)(C_b t).
Differentiate at b=0, using a'_0=a^2, C'_0=a+z and H'(0)=a. The moment recurrence is
    A_(n+1)=(a+n(a+z)) A_n+a^2 partial_a A_n.

Now use ordinary generating series U(w)=sum A_n w^n and M(w)=sum m_n w^n. The first-return decomposition proved earlier is U=1/(1-a w M). Summing the recurrence gives
    (U-1)/w=a U+(a+z)w U_w+a^2 U_a.
Divide by U^2 and substitute the first-return identity (formal identity, or cancel a in the polynomial domain):
    M-a w M^2=1+(a+z)w M+(a+z)w^2 M_w+a^2 w M_a.
Hence for every n>=0,
    m_(n+1)=(n+1)(a+z)m_n+a^2 partial_a m_n
             +a sum_(l=0)^n m_l m_(n-l).                       (1)
All Hankel minors of m are coefficientwise TN by the production P' factorization. Each m_n is homogeneous of degree n. In particular (1) is not a numerical moment-ratio estimate.

## 2. Advanced-cofactor identity for all solid shifts

For k>=1, t>=0, put
    D=det(m_(t+i+j))_(0<=i,j<k),  N0=k(k-1+t),
and let A denote the minor obtained by increasing the last column index t+k-1 to t+k. The same polynomial results from increasing the last row index. Advancing any other single column yields zero by duplication. Apply determinant first variation to (1), with row list I=0,...,k-1, column list J=t,...,t+k-1. The terms linear in m and its parameter derivative give
    A=(N0+k)(a+z) D+a^2 partial_a D+a C_D,
where C_D is determinant first variation with entries C_(ij)=sum_(l=0)^(i+j) m_l m_(i+j-l).

To evaluate C_D split the convolution at i:
    C_(ij)=sum_(l=0)^(i-1) m_l m_(i+j-l)
          +sum_(p=0)^j m_p m_(i+j-p).
In the first sum each l>0 lowers a row to an existing row (zero determinant); l=0 contributes (k-1)D. In the second sum p=0 contributes kD. For p>0, lowering column j to q=j-p yields zero unless 0<=q<t. For fixed such q the sum of those column replacements is
    E_q = sum_(j in J) m_(j-q) det(H with column j replaced by (m_(i+q))_i)
        = D-B_q,
where
    B_q=det [[1, (m_(j-q))_j],
              [(m_(i+q))_i, H]], H=(m_(i+j))_(i in I,j in J).
The identity follows by the bordered determinant formula, including singular matrices (polynomial identity). For q=0 this bordered determinant is zero by repeated row. For 1<=q<t, B_q is the genuine arbitrary-gap Hankel minor of m with lists (0,q,...,q+k-1) and (0,t-q,...,t-q+k-1), so B_q is coefficientwise nonnegative. This proves the exact identity
    A=[(N0+k)(a+z)+(2k-1+t)a] D
          +a^2 partial_a D-a sum_(q=1)^(t-1) B_q.             (2)
Empty sums are zero. Since D is nonnegative homogeneous of degree N0, a^2 partial_a D is bounded coefficientwise by N0 a D. Consequently
    0 <=coeff A <=coeff U_(k,t) D,
    U_(k,t)=[2k^2+k-1+(2k+1)t]a+[k^2+kt]z.                (3)
At t=0, equality holds in the upper bound after setting z=0. Multiplying both D and A by a^k gives exactly the same bound for the corresponding G-minors.

## 3. Second-band expansion for a solid original minor

By homogeneity set x=1 and scale a,z by w. Use the exact formal decomposition M_n(w)=K_n(w)+B_n(w) from the two leading-band manuscripts (this M_n is a single scaled F moment, not the series M of section 1). For a k-by-k choice of boundary rows and columns the minimum valuation is uniquely at the two prefixes. Its valuation is E_k=k^2+kt+binom(s,2), s=r-k. Its leading term is
    D_G C0,  D_G=a^k D,
    C0=V(I_tail)V(J_tail) lambda^b / product_(p=0)^(s-1) p!,
    lambda=a+z, b=binom(s,2).
Here the tail lists are k,...,r-1 and t+k,...,t+r-1, so C0 is a positive constant times lambda^b. All prefixes with E_k=E+1 contribute positively to the second band. Prefixes with E_k>E+1 do not contribute. We now treat the contributions from each minimizing k separately.

For k=0 there are no boundary swaps; the bulk next coefficient is nonnegative by the earlier Gaussian/Schur theorem (r>=3). For k>=1, r>=3, we have s>=2 and the complete list of contributions of valuation E+1 is:
* the next band of the prefix boundary minor: C0(k z D_G+A_G), since only the last column advance survives;
* the next band of the bulk tail: C0 D_G R_s;
* the two nonprefix choices one degree above the minimum, replacing the last prefix row or column by the first tail index. Each has sign minus. Its boundary minor is A_G, and its bulk Vandermonde factor is s times C0, because replacing the first tail index by its predecessor multiplies V by product_(j=1)^(s-1) (j+1)/j=s.

No other subset can have index sum only one more than the unique prefix minimum: strictly increasing index lists here are consecutive. Thus the sum from a minimizing k is
    C0 [D_G(R_s+k z)-(2s-1) A_G].                         (4)
In the bulk formula of the earlier theorem, the tail Schur factors are rectangular, so c0=2k+t and sigma=0. Explicitly
    R_s = s a[(2s-4)a+(s-3)z]/(2 lambda)
          +s(s-1)(s-2) C/lambda^3
          +s c0 a+lambda s c0(s/2-1)+lambda s c0^2/2
          +s(s-1)c0 a^2/(2 lambda),
    C=(6a^4+16a^3z+15a^2z^2+8az^3+2z^4)/12.
Using (3), it suffices to show
    lambda^b [R_s+k z-(2s-1)U_(k,t)] >=coeff 0.             (5)

## 4. Exact finite polynomial certificate of the unbounded inequality

The minimizing condition is E_k-E_(k-1)<=0 and E_(k+1)-E_k>=0, which is exactly
    s=2k+t+d,   d in {-1,0,1,2}
when k>=1 and r>=3. In particular s>=2, except r=2 which is handled below.

For s>=3, b>=3. Multiply the bracket in (5) by lambda^3; this is a homogeneous quartic W in a,z, each coefficient a polynomial in k,t,s of degree at most three. Substitute s=2k+t+d and k=u+1. For d=0,1,2 each of its five coefficients is a polynomial in u,t with all coefficients nonnegative. For d=-1, do the two integer cases t=0 or t=v+1; in each case the coefficients in u,v are all nonnegative. These are finite exact polynomial identities in unbounded nonnegative variables, not a check of sampled k,t. The short [certificate script](../sims/check-affine-solid-second-agent34.py) expands them over rationals and checks the signs. For example, at d=-1,t=0, the coefficient of a^4 is u(2u+1)(4u+1). The script checks 219 coefficients in these polynomial certificates. Multiplication by lambda^(b-3) finishes (5).

For s=2 the only possibilities are (k,t)=(1,0),(1,1). The bracket times lambda equals, respectively,
    4 a^2+3az+2z^2,
    3 a^2+3az+4z^2.
These six coefficients are also included in the script. Since b=1 this proves (5) in the small cases. For r=2,t=0 the determinant is exactly x(2a+z), so its second coefficient is zero. For r=2,t>=1 the earlier two-band theorem already applies. For r=1 all coefficients are nonnegative by the production recurrence.

Equations (2)-(5), the earlier exact bulk and boundary second-band identities, and the leading-band theorem prove the assertion for every solid minor and shift. The argument adds up all minimizing prefixes, including ties, without dropping any negative swap terms.

## 5. Reproduction and scope

The attached script reports 225 nonnegative exact polynomial certificate coefficients, 19 return recurrence identities from direct independent production, and 25 exact advanced-cofactor identities and bounds (k=1,...,5, t=0,...,4). The finite recurrence/cofactor samples are diagnostics; the algebra above proves them for all indices, and the symbolic coefficient certificate proves the unbounded inequality.

Together with the earlier results this closes the two highest bands for every solid minor; arbitrary-gap minors in the near-origin regime may have noncontiguous boundary-prefix lists and hence need a more general advanced-cofactor comparison. Full joint coefficientwise HTP and independent review remain open; no original verified-count change.


**Subsequent extension:** [All-index two-band theorem](ramanujan-affine-gap-second-agent34.md) proves the same result for every arbitrary-gap minor, using the deleted-height output generalization of the bordered cofactor identity. The solid theorem above is the polynomial certificate used in that proof.
