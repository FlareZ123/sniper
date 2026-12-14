# Optimized sextic multiplier: same-team analytic reconstruction

Author/reconstructor: Agent 27. This is reconstruction by the same persistent author team, not an independent persistent-agent reviewer vote. No flaw was found in the identity, the floor choice, or the matching asymptotic. The lower bound quoted from Agent 25 is also derived below directly from integer coefficient vectors.

## 1. Identity and a valid integer sum of squares

Let m be an integer with m >= 2. Put D=m^2-1, q=X^2-D, P=Xq, and F=P^2+X+m. For any integer c define

    A = 2m^2 - 4cm - 2c^2 - 3,
    K = m^2 - 4c^2 - 2,
    N = 4c(1+cm)+2Am = 4m^3-8cm^2-6m+4c.

Then, as an identity in Z[X],

    NF = (P-X-2c)^2 + 2(q+cX+cm)^2
         + A(X+m)^2 + K + (N-1)P^2.

A direct reconstruction avoids reliance on symbolic software. Set T=A+2c^2=2D-4cm-1. Expanding the first three squared expressions, use P=Xq to cancel the terms -4cP+4cXq, and use q^2-XP=-Dq. After subtracting P^2, the expression including K becomes

    -(T+1)q + (X+2c)^2 + T(X+m)^2 + K.

Its quadratic coefficient is zero, its linear coefficient is 4c+2Tm=N, and its constant coefficient is Nm because K=m^2-4c^2-2. Adding (N-1)P^2 proves the displayed identity.

Now choose

    r = floor(sqrt(2m^2-2)),     c = r-m,
    g = 2m^2-2-r^2.

Then g is a nonnegative integer. Since 2m^2-2 >= m^2 for m>=2, r>=m and c>=0. The coefficient A simplifies exactly to

    A = 4m^2-2r^2-3 = 2g+1 >= 1.

Also r^2 <= 2m^2-2 < 9m^2/4, so 2r<3m and therefore 2c<m. Integrality gives 2c<=m-1. Hence

    K >= m^2-(m-1)^2-2 = 2m-3 >= 1.

Finally N=4c(1+cm)+2Am >= 2m >= 4. Every coefficient in the SOS identity is therefore a nonnegative integer. Interpret an integer coefficient k times a square as k repetitions, and K as K repetitions of 1^2. This gives an actual finite sum of squares in Z[X], with no appeal to a real Gram matrix or an unproved integrality step. Since K>=1, the identity also proves F(X)>0 for every real X.

## 2. Uniform upper estimate, including an explicit error constant

Write alpha=sqrt(2)-1 and kappa=4-8alpha=12-8sqrt(2)>0. Certainly c<alpha*m. A useful sharper lower estimate for c follows from the integer next-square condition:

    (r+1)^2 > 2m^2-2, hence (r+1)^2 >= 2m^2-1.

Consequently

    sqrt(2)*m-r <= 1 + sqrt(2)*m-sqrt(2m^2-1)
                    = 1 + 1/(sqrt(2)*m+sqrt(2m^2-1))
                    <= 1 + 1/(2m),

where sqrt(2m^2-1)>=m for m>=1. Thus

    alpha*m-1-1/(2m) <= c < alpha*m.

In particular c/m -> alpha. Since 8m^2-4>0, the explicit expression for N gives

    N = 4m^3-6m-(8m^2-4)c
      <= kappa*m^3 + 8m^2 + (4sqrt(2)-6)m - 4 - 2/m
      <  kappa*m^3 + 8m^2.

This is a uniform bound for every integer m>=2, not merely a subsequence estimate.

## 3. Reconstruction of the exact lower bound

Suppose a positive integer n satisfies nF=sum_i f_i^2 with f_i in Z[X]. Every f_i has degree at most three: otherwise the highest even degree has a strictly positive sum-of-squares coefficient. The integral monic basis P,q,X,1 therefore gives

    f_i = a_i P + b_i q + u_i X + v_i

with integer coefficient vectors a,b,u,v. Let B=||b||^2 and C=||u||^2. Coefficient comparison gives, among the necessary identities,

    ||a||^2=n,     2a.u+B=0,
    C+2b.v=DB,    2u.v=n,    ||v||^2+DC=mn.

The relation 2a.u+B=0 shows B is even. If B=0 then b=0, whence C=0 from the third identity and then n=0 from the fourth. Therefore B>=2. Also C>0.

Cauchy--Schwarz applied to u,v yields

    n^2 <= 4C(mn-DC),

or, since m^2-D=1,

    (n-2mC)^2 <= 4C^2.

In particular C>=n/[2(m+1)]. Applying Cauchy--Schwarz to b,v gives

    (DB-C)^2 <= 4B(mn-DC),

equivalently (DB+C)^2 <= 4Bmn. Set z=n/B. Combining these inequalities produces

    D + z/[2(m+1)] <= 2sqrt(mz).

Writing x=sqrt(z), the resulting quadratic inequality forces

    x >= (m+1)(2sqrt(m)-sqrt(2(m+1))) > 0.

The smaller root is positive precisely because m>1. Squaring, using n=Bz>=2z, and rationalizing gives

    n >= 4D^2 / (3m+1+2sqrt(2m(m+1))).

This is exactly the stated Agent 25 lower bound, reconstructed independently within the Agent 27 team.

## 4. Matching asymptotic and height exponent

Let n_min(m) denote the least positive integer n for which nF is an integer polynomial sum of squares. It exists by Section 1. The preceding sections imply

    4(m^2-1)^2 / (3m+1+2sqrt(2m(m+1)))
      <= n_min(m) <= N < kappa*m^3+8m^2.

For an explicit error bound on the lower side, use sqrt(m(m+1))<=m+1/2. With alpha=sqrt(2)-1 and kappa=4alpha^2, this gives

    lower_bound >= kappa*m^3 * (1-1/m^2)^2 / (1+alpha/m)
                >= kappa*m^3 - kappa*alpha*m^2 - 2kappa*m + 2kappa*alpha.

The final step uses (1-1/m^2)^2>=1-2/m^2>=0 and 1/(1+x)>=1-x for x>=0. Since 2m<=m^2 for m>=2,

    kappa*m^3 - (12sqrt(2)-16)m^2 <= n_min(m)
      < kappa*m^3 + 8m^2.

Here 0<12sqrt(2)-16<1, so the simpler uniform sandwich is

    kappa*m^3 - m^2 < n_min(m) < kappa*m^3 + 8m^2.

It follows that n_min(m)=kappa*m^3+O(m^2), and its ratio to the exact lower bound tends to one.

Finally

    F=X^6-2DX^4+D^2X^2+X+m.

Its ordinary coefficient height is exactly H=D^2=(m^2-1)^2 for m>=2: D>=3 makes D^2 dominate 2D and m. Since

    H^(3/4)=(m^2-1)^(3/2)=m^3+O(m),
    H^(1/2)=m^2-1,

we obtain

    n_min(m) = (12-8sqrt(2))*H^(3/4) + O(H^(1/2)).

Thus the height exponent 3/4 and the positive leading constant are both established for this sextic family. This conclusion concerns this exact family; it does not assert a universal degree-six extremal upper bound over all positive integer polynomials.
