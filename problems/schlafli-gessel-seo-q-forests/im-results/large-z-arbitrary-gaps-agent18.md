# Arbitrary-gap large-z sign and inertia theorem for nonnegative rho

Agent 18, issue #1169. Extends [incomplete-block consecutive theorem](large-z-incomplete-block-inertia-agent18.md) to all index gaps for rho>=0, not just triangular orders. Review/priority pending. This is an asymptotic theorem, not an all-z connectedness result.

## Statement

Retain the notation of the preceding theorem:
\[
 h_n=\prod_{j=1}^{n-1}(z+\rho q^j+q^n),\quad
 m_0=1,\quad m_n=Kh_n\ (n>=1),\quad q>1,\ \rho>=0,\ K>0.
\]
Let I=(i_0<...<i_{k-1}), J=(j_0<...<j_{k-1}) be arbitrary nonnegative integer index sets. Write k=N+r, N=d(d+1)/2, 1<=r<=d+1, and
\[
 L(k)=\sum_{e<d}e(e+1)+dr,\qquad
 b(k)=\sum_{e<d}\lfloor(e+1)/2\rfloor+\lfloor r/2\rfloor.
\]
Take L(0)=b(0)=0. For every integer shift s>=1, the determinant det[h_{s+i+j}]_{i in I,j in J} has exact degree
\[
 k(s-1)+\sum I+\sum J-L(k)
\]
in z and leading sign (-1)^{b(k)}. For I=J its eventual inertia is (k-b(k),b(k),0). For det[m_{i+j}], if at least one of I,J omits zero, the degree is sum I+sum J-k-L(k) and sign (-1)^{b(k)}. If both contain zero, the degree is sum I+sum J-(k-1)-L(k-1) and sign (-1)^{b(k-1)}. For I=J in the latter case the inertia is (k-b(k-1),b(k-1),0).

## 1. Sign-regularity of the entire residual kernel

Let t=1/z, F_n=h_{n+1}/z^n. Use the exponential-polynomial filtration proved in Sections 1–2 of the preceding theorem. The terms of [t^a]F_n are q^{en} times polynomials in n of degree at most e (e<=a). The first coefficient in group e=d yields the quadratic/bilinear form on polynomials f,g that annihilate all lower Hermite evaluations:
\[
 q^{ds}[u^d](1+u)^{s-1}
 \prod_{j>=1}(1+\rho q^{-j}u/(1+u))
 f(q^d(1+u))g(q^d(1+u)).
\]
Write P(x)=prod_{e<d}(x-q^e)^{e+1}; those polynomials are divisible by P. With f=P\tilde f, g=P\tilde g, the form becomes
\[
 q^{ds}P(q^d)^2 [u^d] R(u)
 \tilde f(q^d(1+u))\tilde g(q^d(1+u)),
\]
where R is the explicit generating function in the preceding theorem. Define e^*_n=[u^n]R(u), with negative indices zero. The full (d+1)-by-(d+1) residual jet kernel is J=[e^*_{d-a-b}]_{0<=a,b<=d}.

For each r<=d+1 and any r-element subsets A=(a_i), B=(b_j) of {0,...,d}, reverse columns of the minor J_{A,B}. Its entries become e^*_{lambda'_i-mu'_j-i+j}, where lambda'_i=d-a_i+i, mu'_j=b_{r-1-j}+j, with zero-based indices. Both are nonincreasing nonnegative sequences and hence conjugate partitions. If lambda'_i<mu'_i for any i, the determinant is zero by the zero lower-left block. Otherwise it is the dual Jacobi-Trudi determinant of the skew Schur function s_{lambda/mu}. Its degree is
\[
 |\lambda/\mu|=rd-\sum A-\sum B\le r(d-r+1)\le M,
 \qquad M=s-1+d(d+1)
\]
for d>=1. Recall that e^* through degree M are the elementary specialization of the formal shift by 1 in M variables of the nonnegative alphabet A_0: letters (1-q^{e-d})^{-1}-1 with multiplicity 2(e+1) and rho q^{-j} for j>=1. Every Schur polynomial of degree <=M has nonnegative value at that specialization by the translated alternant expansion and Pascal total nonnegativity proved in the preceding theorem. Skew Schur polynomials are nonnegative sums of Schur polynomials of the same degree (Littlewood-Richardson). Therefore every r-minor of J has sign (-1)^{r(r-1)/2} or is zero. For A=B=(0,...,r-1) the skew shape is a rectangle, with strictly positive value as already proved. The d=0 case is the single entry 1.

## 2. Arbitrary monomial supports: nonnegative maximal quotient-jet minors

For I fixed, let V_I be the space spanned by x^{i_0},...,x^{i_{k-1}} in that order. Consider the N lower functionals f^{(a)}(q^e)/a!, e<d, 0<=a<=e, ordered by e and then a. The Hermite interpolant pi(f) of degree<N with those values is defined on all polynomials. Define quotient evaluation
\[
 Q_f(x)=(f(x)-\pi(f)(x))/P(x).
\]
Use the lower N functionals followed by the r quotient evaluations Q_f(q^d+u_j) as columns on the monomial rows of V_I. We claim the determinant is
\[
 C V(u_1,...,u_r) s_\lambda(\mathbf y,q^d+u_1,...,q^d+u_r),
 \qquad C>0,
\]
where V is the ordinary ascending Vandermonde, y is the multiset of lower nodes q^e repeated e+1 times, and lambda is the partition with reversed exponent offsets i_l-l. Indeed the generalized Vandermonde determinant on k distinct nodes is ordinary Vandermonde times s_lambda by the alternant definition. Coalesce each lower group, dividing by its internal Vandermonde; this produces the normalized derivative columns. Cross factors among lower groups contribute the positive constant C. For each final column subtract the Hermite interpolation evaluation (a linear combination of lower columns), and divide by P(q^d+u_j), cancelling all lower-to-final Vandermonde factors. The remaining factors are exactly as claimed.

The symmetric polynomial in u_j on the right has nonnegative Schur expansion. First branch the Schur polynomial into the positive constant variables y and the final r variables using the skew-Schur branching identity. Next shift all final variables by positive q^d, using the same alternant/Pascal expansion, this time in r genuine variables (no degree bound needed). The constant coefficient in the resulting Schur expansion is strictly positive, since s_lambda on all positive variables y and q^d is positive.

On the determinant's left, expand the final columns in powers u_j. The coefficient of det[u_j^{a_i}] for any increasing a_i is exactly the determinant on the N lower columns and the r quotient Taylor coefficient columns of degrees a_i. On the right, V(u)s_nu(u) is precisely the corresponding alternant for a_i=i+nu_{r-i} (zero-based i, one-based partition indexing). Hence every such maximal minor of the lower-plus-quotient-jet matrix is nonnegative, and the one with a_i=i is positive. In particular this proves independence and yields a positively oriented dual basis: invert that square matrix (lower columns and first r quotient jets). In the new polynomial row basis the first N lower values form the identity, the last r rows annihilate all lower values, and the first r quotient jets on those rows form the identity. The r-by-(d+1) matrix of quotient Taylor coefficients on the last r rows has all maximal minors nonnegative, with its first r columns the identity. Replacing the expansion q^d+u by q^d(1+u) merely multiplies each jet column by a positive q^{da}, preserving signs.

All of this applies independently to J. For d=0 there are no lower columns and the same result is simply positivity of monomial evaluation.

## 3. Leading determinant and inertia

Apply the oriented dual bases from Section 2 to the left and right of [F_{s-1+i+j}(t)]. Scale the e-th lower group by t^{-e/2} and the final group by t^{-d/2} on each side. The same filtration argument as in the consecutive theorem gives a block diagonal limit: the nonsingular lower blocks B_e, now expressed in normalized ordinary derivative coordinates instead of Euler jets (a triangular positive-diagonal change), and the residual
\[
 q^{ds}P(q^d)^2 M_I J M_J^T.
\]
Here M_I, M_J are the r-by-(d+1) quotient-jet matrices just constructed. By Cauchy-Binet twice, the residual determinant is a sum over r-subsets A,B of the products of their nonnegative maximal jet minors and the corresponding J minor. Section 1 shows that every term has the same weak sign (-1)^{r(r-1)/2}, and that the term with both initial r-subsets has strict sign. Thus the residual is nonsingular and its sign is (-1)^{floor(r/2)}.

The lower blocks have signs (-1)^{floor((e+1)/2)} as before. Both basis changes have positive determinants, so undoing the scaling yields det[F] with exact first t-order L(k) and sign (-1)^{b(k)}. The factor z^{k(s-1)+sum I+sum J} restores the stated degree.

For I=J, apply the determinant result to every leading principal subset of the given sorted indices. Eventually all these leading determinants are nonzero. The number of negative LDL pivots is the number of parity changes b(j)-b(j-1), j=1,...,k, since each increment is either 0 or 1. Their sum is b(k), proving the claimed inertia.

If at least one unshifted index list omits zero, subtract one from all entries of that list and use s=1, with the factor K^k. If both contain zero, factor K/z and the two diagonal z^i scales from the entire matrix. The normalized top-left entry is z/K; after taking its Schur complement the tail is [F_{1+i'+j'}], i'=i-1,j'=j-1 on the remaining indices, minus Kt times a rank-one product of vectors with entries F_{i'} and F_{j'}. On each adapted polynomial group e these vectors are O(t^e), since the lower evaluations vanish on that group's rows. After the t^{-e/2} scaling the rank-one correction is O(t). The determinant limit is therefore the same as for the s=2 tail, with size k-1. Undoing scales gives the asserted degree and sign. For the principal case the positive top-left pivot adds one positive eigenvalue; equivalently the determinant signs yield the same LDL count.

## 4. Small independent exact diagnostic

The following checks the predicted signs on 30 random gap instances at one very large integer z, with q=2 and rho=0,1,7; all passed. It is not a proof of the theorem, which is the symbolic filtration/Cauchy-Binet argument above. Use the Bareiss det routine in [the consecutive theorem](large-z-incomplete-block-inertia-agent18.md), Section 5.

~~~python
import random
from math import prod
rng=random.Random(18)
for k in range(2,12):
    d=0
    while k>(d+1)*(d+2)//2:d+=1
    r=k-d*(d+1)//2
    b=sum((e+1)//2 for e in range(d))+r//2
    for _ in range(3):
        I=sorted(rng.sample(range(2*k),k))
        J=sorted(rng.sample(range(2*k),k))
        rho=rng.choice([0,1,7]);s=rng.choice([1,2])
        z=2**250
        h=[None]+[prod(z+rho*2**j+2**n for j in range(1,n))
                  for n in range(1,s+max(I)+max(J)+1)]
        assert det([[h[s+i+j] for j in J] for i in I])*(-1)**b>0
~~~

Negative rho for arbitrary nontriangular gaps is not established by this argument: the signed elementary specialization need not be Schur nonnegative by the translation proof alone. The result gives eventual signs of *every* finite Hankel minor on the nonnegative-rho side, but the eventual inertia obstruction in the preceding theorem still precludes a naive global root-counting route to Stieltjes connectedness.
