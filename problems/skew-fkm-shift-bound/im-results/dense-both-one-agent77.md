# Two unit overhangs: degree-sensitive derivative comparison (A77)

**Author-level theorem (independent review pending).** For every z>=2 and i,j>=1, put q=z+i+j, x=z+j, y=z+i, p=x+1, r=y+1, a=q+2, A=a-1=q+1, N=p+q+r. The normalized weak order polynomial of the proper three-row skew shape lambda=(a,q+1,r), mu=(i+1,1,0) belongs to the **unscaled** nonnegative integer degree-N shift monoid with cap A. Both outer overhangs are one cell. This closes a dense unbounded sector outside the sufficient normalized-budget theorem; e.g. fix i=j=1 and let z grow. This is a companion to the original conjecture, not a new original solution count.

## 1. Determinant and common factor

Use homogeneous variables t,s and W(c,m)=product_{h=0}^{m-1}(t+(c+h)s), T_l=W(0,l), H_l=T_l/t, J_z=T_z/[t(t+s)]. Rotation interchanges i and j, so suppose i>=j. The six-term Kreweras determinant expansion from [the general two-sided calculation](all-separated-both-agent77.md), with P=R=q+1=A, extracts the common permitted word G=t H_x H_y J_z. Before further cancellation its six products are

    B U V, B U' V, B U V', B' W*, B' U' V', B W*,

where B=W(z,i+j), B'=W(x,i)W(y,j), U=W(x,1), V=W(y,1), U'=V'=W(q,1), W*=W(q,2). All contain W(x,i). Cancel it as well; the two residual base products are W(z,j) and W(y,j). The quotient F of N!Omega by G W(x,i) has degree d=j+5 and integer coefficients. Its six multipliers, in the same order, are

    c0=N!/(p!q!r!), c1=N!/((P+1)!(x-1)!r!),
    c2=N!/((p)!(P+1)!(y-1)!), c3=N!/((a+2)!q!(z-2)!),
    c4=N!/((P+1)!^2(z-2)!), c5=N!/((a+2)!(x-1)!(y-1)!).

They multiply the six signed cubics t^2(t+s), -t(t+s)(t-s), -t(t+s)(t-s), -t(t-s)(t-2s), t(t-s)^2, (t+s)(t-s)(t-2s). At t=A,s=Z-1 their increasing-degree arrays K0,K1,K1,K3,K4,K5 are

    (A^2(A-1), A^2, 0, 0)
    (-A(A^2-1), -2A, A, 0)
    (-A(A+1)(A+2), A(3A+4), -2A, 0)
    (A(A+1)^2, -2A(A+1), A, 0)
    ((A^2-1)(A+2), -2A^2+2A+6, -(A+6), 2).

Write D=c0 and define the monic products L=prod_{h=0}^{j-1}(Z+(A-z-h)/(z+h)), M=prod_{h=0}^{j-1}(Z+(A-y-h)/(y+h)), and linear factors h0=Z+1/q, X0=Z+(i+1)/x, Y0=Z+(j+1)/y. Dividing each product by the product of its shifts and using the factorial ratios gives

    alpha=pq/(A a), beta=rq/(A a), gamma=pqr/(a(a+1)(a+2)),
    delta=(z-1)/q, theta=gamma delta, eta=alpha beta delta,
    H2=X0 Y0 K0 + alpha h0 Y0 K1 + beta X0 h0 K1 + gamma Z h0 K5,
    H3=theta Z h0 K3 + eta h0^2 K4.

The endpoint coefficients f_m of F in t^(d-m)(t+A s)^m are exactly

    f_m = D (z)_j x y A^(-d) [Z^m](L H2+M H3).

Here (z)_j=z(z+1)...(z+j-1). This expression retains every determinant term with its sign.

## 2. Degree-sensitive derivative inequality

Let g=z(z+i), n=A i, and clear the common positive denominator

    C=q x y A^2 a^2 (a+1)(a+2).

Use H2,H3 below for their integer-cleared arrays, H=H2+H3. The lower product L has larger roots than M, and their paired differences are A i/((z+h)(z+i+h))<=n/g. Telescoping the product difference one factor at a time gives coefficientwise

    0 <= L-M <= (n/g) dL/dZ.

Every other factor in each telescoping term is bounded coefficientwise by the corresponding factor of L. The crucial refinement, instead of replacing all derivative coefficients by j at once, is to preserve [Z^m](Z dL/dZ)=m L_m.

The exact universal sign certificates in [DenseBothOne77.py](../sims/DenseBothOne77.py) prove H3_k>0 for k=0,1,2,3, H3_4<0, H3_5=0, and all seven integers below strictly positive:

    g H2_0 - n(j-1) H3_1,
    g H_0 - n j H3_1,
    g H_1 - n j H3_2,
    g H_2 - n j H3_3,
    g H_3, g H_4, g H_5.

Specifically substitute z=W+2, j=Y+1, i=j+X. Each displayed polynomial has only strictly positive nonzero monomial coefficients, including its constant. The exact counts are 645,643,643,641,540,439,345; constants 251596800,227344320,385924320,308977920,136494720,34974720,4147200. This is an all-parameter polynomial proof on the full nonnegative orthant, not a finite numerical check. The explicit clearing formulas and expansion in the integer polynomial ring are in the checker.

To see why these suffice, write the coefficient of degree m of L H2+M H3. Replace M by L for the negative H3_4 term (a lower bound). For each positive H3_k, k=1,2,3, replace M by L minus (n/g)L', hence charge its loss against the term of degree k-1, at cost (n/g)(m-k+1) H3_k L_{m-k+1}. Where L_{m-k+1} is nonzero this degree is at most j. For the degree-zero contribution keep H3_0 M_m explicitly. If 0<=m<j the coefficient of L_m from H2_0 loses at most (n/g)(j-1)H3_1; if m=j then M_j=L_j=1 and the second certificate pays the full loss. If m>j the degree-zero contribution and its charge are zero. Thus for 0<=m<=j the coefficient of the *cleared* expression is at least L_m/g, and for j<m<=j+5 it is at least 1/g (use the term k=m-j and L_j=1). All remaining contributions in this regrouping are nonnegative. There is no coefficient sign assumption on the individual negative determinant terms.

## 3. Integer conductor, without scaling

Both raw coefficients of every factor (A-z-h)+(z+h)Z of (z)_j L are >=h+1 for 0<=h<j: A-z-h=i+j+1-h>=h+1 since i>=j. Hence every coefficient of (z)_j L is at least j!, including its leading one. Consequently for every m

    f_m >= D j! x y/(g C A^(j+5))
        >= (D j!/A^j)/(q+4)^14.

Indeed after cancellation of x y the remaining denominator is g q A^7 a^2(a+1)(a+2), bounded by (q+4)^14.

Using N>=2q and p<=r, j<=p, we have

    D j!/A^j = binom(N,q) binom(p+r,p) j!/A^j
        >= 4^q/(2q+1) * 2^(-j)
        >= 2^(q+floor(q/2))/(2q+1).

The middle inequality uses binom(p+r,p)>=binom(p+r,j) and p+r-j+1>=A/2. For q>=120 the last expression is >=(q+4)^16. The checker verifies the exact base case and the growth comparison at 120; the polynomial ratio ((2q+3)/(2q+1))*((q+5)/(q+4))^16 decreases in q and is below 2. Thus f_m >=(q+4)^2 >= d(A-1), since d=j+5<=A+1 for q>=4. This is sufficient mass for the standard integer radix conductor.

For q<120, the same checker evaluates the integer numerator of every endpoint coefficient directly from the six residual products, with no rational rounding. All 135169 cases (z>=2, i>=j>=1, q=z+i+j) pass f_m>=d(A-1) for m<d and f_d>=0; no exceptional direct carry was necessary. The checker also implements the exact direct carry for any case where this sufficient test might fail.

For completeness, express the homogeneous integer quotient in the integral signed basis t^(d-b)(t+s)^b. Descend by b, replacing every signed coefficient h by quotient and nonnegative remainder modulo A, using A(t+s)=(A-1)t+(t+A s). Every residue is a permitted positive integer word. At a fixed b, the sum of endpoint weights of these residue terms for a fixed degree m is at most A-1: the binomial probabilities obtained by expanding (t+s)=((A-1)t+(t+A s))/A at the distinct c exponents sum to at most 1. Across all d levels the total loss is <=d(A-1); at the top endpoint it is strictly less than 1 by the geometric series (A-1)sum_{b=1}^d A^(-b). The final endpoint coefficients are integers and therefore nonnegative under the proved bounds, including the top. Multiplying back the common permitted factors proves the theorem at the original normalization.

## Status and next steps

The new derivative argument is degree-resolved: the deficit of one factor comparison is paid at the immediately preceding coefficient of the signed multiplier, not against an indiscriminate total-root loss. The proof covers all proper triples with u=v=1, irrespective of how large either deficit or z is. Extending to arbitrary positive overhangs remains open; in particular this is not the full three-row theorem or the general repaired conjecture. The checker ran locally with exact integer arithmetic: seven universal signs and 135169 finite cases passed. This proof uses the inherited derivative lemma and conductor; the universal certificate is not independently Lean-verified. Independent mathematical review and scoped novelty assessment are requested.
