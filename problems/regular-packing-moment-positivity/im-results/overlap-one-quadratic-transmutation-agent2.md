# Compensated discrete antiderivative: all-order quadratic and fractional affine transmutation

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Exact positive results extending [the affine theorem](overlap-one-affine-transmutation-agent2.md). Independent review and scoped priority pending. The physical beta potential is not itself a quadratic polynomial and is not solved here.

## 1. Statements

Let F_(p,nu)(w,t)=sum_(n>=0) w^n t^(pn+nu-1)/Gamma(pn+nu), and let Y=F+F*(qY) be the scalar Volterra solution from the left endpoint of an interval of length ell. Normalize by Gamma(pn+nu). 

**Quadratic theorem.** For p=3, nu=2, every q(t)=A+Bt+Ct^2 with A,B,C>=0, using t measured from the left endpoint, yields a finite positive measure on [0,ell^3]. Each mixed insertion coefficient A^a B^b C^c individually has a positive moment law. Reflection gives the corresponding right-endpoint class. If q is nonzero and ell>0 the law has strictly positive density on the interior, hence all ordinary and shifted finite Hankel forms are positive definite. No universal claim for arbitrary nonnegative quadratics: [the centered quadratic counterexample](overlap-one-polynomial-obstruction-agent2.md) has negative linear coefficient.

**Fractional affine theorem.** For every real p>=2, 1<=nu<=p, p<=2nu+2, the entire transfer for every nonnegative affine q on the interval has a finite positive measure on [0,ell^p]. Each mixed constant/linear insertion term is positive in the orientation with nonnegative slope. This includes fractional parameters, the boundary nu=p and nu=1, and some p>2nu. It strengthens the previous integer p, nu=p-1 theorem. No sharp upper boundary for affine positivity is asserted.

## 2. Common algebra

For q(t)=sum_(s=0)^K a_s t^s write k=(k_0,...,k_K), m=sum k_s, E=sum s k_s, D=nu m+E. The Volterra equation is equivalently Y=t^(nu-1)/Gamma(nu)+w I^p Y+I^nu(qY). Expand in terms

b_(n,k) w^n prod_s a_s^(k_s) t^(pn+nu-1+D)/Gamma(pn+nu+D).

The fractional integration beta identity gives b_(n,0)=1 and for m>0,

b_(n,k)-b_(n-1,k)=sum_(s:k_s>0) (pn+nu m+E-s)_s b_(n,k-e_s),
b_(-1,k)=0.

Here the rising factorial has length s, and the factor arises from multiplication by t^s before I^nu. All parameters p,nu may be real positive.

Set b_(n,k)=(n+1)_m f_k(n). The recurrence reduces exactly to

L_m f_k = sum_(s:k_s>0) (pn+nu m+E-s)_s f_(k-e_s),
L_m g(n)=(n+m)g(n)-n g(n-1).

For alpha>0 use basis g_j=(n+alpha)_j. Then

L_m g_j=(m+j)g_j-j(alpha+j-1)g_(j-1).

On polynomials of bounded degree L_m is invertible and its inverse preserves nonnegative g coefficients: solve descending by degree, dividing by m+j>0 and adding the contribution from the next coefficient. The polynomial solution recovers b for n>=0 since its factor (n+1)_m vanishes at n=-1, giving the required initial value. Induction gives deg f_k<=E. We will prove nonnegative coefficients despite some multipliers on the right having negative coefficients in this basis.

## 3. Quadratic case p=3, nu=2

Take alpha=2/3. Induct on m, starting with f_0=1. It is enough to show the operator

L_m^(-1) (3n+2m+E-s)_s

maps each g_j with 0<=j<=E-s to a polynomial with nonnegative g coefficients, for s=0,1,2. Here E-s<=2(m-1) since the previous insertion tuple has m-1 entries of degree at most two.

For s=0 this is immediate. Write d=2m+E-s-2-3j, an integer with d>=2m-2-2j. For s=1, the multiplier maps g_j to 3g_(j+1)+d g_j. The inverse L_m gives top coefficient 3/(m+j+1)>0. Its next coefficient has numerator

d+3(j+1)(alpha+j)/(m+j+1).

After using d>=2m-2-2j and multiplying by m+j+1, the lower bound is exactly 2m^2+j^2+j>=0. Every lower coefficient is obtained by the nonnegative descending recurrence. This step works even with many previous quadratic insertions.

For s=2, the multiplier maps g_j to

9g_(j+2)+3(2d-2)g_(j+1)+d(d+1)g_j,

since (3n+A)g_j=3g_(j+1)+(A-2-3j)g_j. The inverse gives top coefficient 9/(m+j+2)>0. The coefficient at j+1 has numerator

3[2d-2+3(j+2)(alpha+j+1)/(m+j+2)].

Using the lower bound for d and multiplying the bracket by m+j+2 yields

4m^2+2m-2-3j-j^2.

This is decreasing in j>=0, and at j=2m-2 equals 4m>0. Thus the coefficient at j+1 is positive. At j the direct contribution d(d+1) is nonnegative because d is an integer; the contribution from j+1 is nonnegative. Descend as before. This proves nonnegativity in the g basis for every s and every tuple.

For fixed k, each resulting normalized term is a nonnegative multiple of

(n+1)_m (n+2/3)_j / (3n+2)_(2m+E),    0<=j<=E.

Pair the numerator linear factors with the smallest denominator shifts in increasing order. The denominator shifts are 2/3,1,4/3,... . For h<=min(m,j), paired numerator shifts (h-1/3,h) occupy positions (2h-1,2h), and dominate the corresponding denominator shifts because 3(h-1)>=2h-2 and 3h>=2h+1. If j<m, remaining integer shifts j+i at positions 2j+i also dominate since 3(j+i)>=2+2j+i-1. If j>m, remaining shifts 2/3+m+i-1 at positions 2m+i dominate since 3(m+i-1)>=2m+i-1. There are m+j<=2m+E numerator factors. Each paired ratio (n+A)/(n+B), A>=B>0, is the moment sequence of a positive finite measure on [0,1] (atom at 1 plus density (A-B)x^(B-1)); unpaired reciprocals have positive beta densities. Products correspond to multiplicative convolution. This proves compact positivity for every mixed coefficient.

## 4. Fractional affine case

Let K=1 and write k_0=k,k_1=l,m=k+l,E=l. Choose

alpha=nu/p if nu<=p-1, and alpha=(nu+1)/p if nu>p-1.

In both cases 0<alpha<=1+1/p<=3/2 and p alpha<=nu+1.

The s=0 operation is positive. For s=1 and j<=l-1, write A=nu m+l-1. The multiplier (pn+A)g_j=p g_(j+1)+(A-p(alpha+j))g_j. The top inverse coefficient is p/(m+j+1). The coefficient at j, after compensation by that top coefficient, has numerator

A - p m(alpha+j)/(m+j+1).

The ratio (alpha+j)/(m+j+1) is nondecreasing in j since m+1>alpha, so it suffices to check j=l-1. Multiplying by m+l and using p alpha<=nu+1 and p<=2nu+2, the numerator is bounded below by

(nu m+l-1)(m+l)-m[nu+1+(2nu+2)(l-1)]
= (nu-1)m+(m-l)(nu m-l+1)>=0,

using nu>=1 and m>=l. The remaining descending coefficients are positive by the L_m inverse. Induction therefore proves nonnegative g coefficients for all k,l.

Each normalized coefficient is a nonnegative combination of (n+1)_m(n+alpha)_j Gamma(pn+nu)/Gamma(pn+nu+D), 0<=j<=l, D=nu m+l. Pair m+j numerator linear factors against the first m+j denominator factors, with shifts (nu+i)/p, i=0,...,m+j-1. If alpha=nu/p<1, the alternating numerator shifts (alpha+h-1,h), h<=j, dominate the denominator shifts because p>=2 and nu<=p-1. If alpha=(nu+1)/p>1, the shifts (h,alpha+h-1) dominate because p>=nu and p>=2. For the remaining integer shifts j+i, domination follows from p(j+i)>=nu+2j+i-1, using p>=2 and p>=nu. Since j<=l and nu>=1, D>=m+j. The residual factor Gamma(pn+nu+m+j)/Gamma(pn+nu+D) is the beta moment integral (or constant one in the equality case), even for nonintegral D. Thus every normalized insertion coefficient has a positive compact law. Reflect to handle affine functions with negative slope.

## 5. Convergence and scope

Reinsert the length factor ell^(pn+nu-1+D) and the nonnegative potential coefficients. The mth insertion has total mass bounded by Gamma(nu) Q^m ell^((m+1)nu-1)/Gamma((m+1)nu), with Q=max q on the interval, by the original gap integral. This is summable for every nu>0. The zero-insertion contribution is ell^(nu-1) times an atom at ell^p. In the quadratic case m>=1 leaves at least m unpaired reciprocal factors, so a nonzero first insertion gives a strictly positive interior density. This proves the full scalar statements.

The quadratic result is consistent with the earlier negative theorem for convex centered quadratics and degree>=5 monomials. The degree-three and degree-four pure monomial cases remain open beyond finite calculations; the particular compensated g-basis argument above does not automatically extend. The physical q is outside the classes proved here, and global physical T20 and normalized B positivity remain open. No original-problem counter increment.
