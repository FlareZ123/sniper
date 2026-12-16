# Doubly contained outer rows: an unbounded partial-overlap theorem (A46)

**Author-level companion theorem.** Let a connected three-row skew diagram have normalized outer width q, with middle row of length q, top and bottom rows of lengths p=q-i and r=q-j, both contained horizontally in the middle row, and both proper (i,j>=1). Suppose their common overlap z=q-i-j is at least two. Then its normalized weak order polynomial N! Omega(t), N=p+q+r, has an unscaled nonnegative integral degree-N shift-word expansion with shifts in [0,q-1]. The lengths, both overlap deficits and triple overlap are all unbounded. This is a new partial-overlap family outside the earlier nontriple, short-row, fully overlapped middle and aligned equal pair cases. It is not a new original-solution count. Independent review and scoped novelty remain pending.

## 1. Exact determinant quotient

Rotation lets us suppose i>=j>=1. Put A=q-1, d=j+3, T_k=prod_{h=0}^{k-1}(t+h), H_k=T_k/t, J_z=H_z/(t+1), W(b,n)=prod_{h=0}^{n-1}(t+b+h). The diagram is (q,q,r)/(i,0,0). Expand the classical Kreweras determinant det binom(t+lambda_u-mu_v-1,lambda_u-mu_v-u+v). Let

    D=N!/(p!q!r!), B1=Dp/(q+1), B2=Dr/(q+1),
    C=Dpr/((q+1)(q+2)),
    B3=N!/((q+2)!q!(z-2)!), E=N!/((q+1)!^2(z-2)!),
    K=E-B3=B3/(q+1).

All six coefficients and K are integers. The first four determinant products group as T_q H_p H_r times the quadratic
    D t^2-(B1+B2)t(t-1)+C(t-1)(t-2).
The last two group as T_q^2 J_z times K(t-1)(t+q), since E/B3=(q+2)/(q+1). Cancelling the permitted word G=T_q H_r J_z yields the exact integer degree-d quotient

    N! Omega=G F,
    F=(t+1) W(z,j) [D t^2-(B1+B2)t(t-1)+C(t-1)(t-2)]
        + K t W(r,j)(t-1)(t+q).

The forbidden individual shift q occurs only in the signed expression; the final expansion will have shifts at most A. Note that p=z+j, r=z+i and N=2q+z.

## 2. Endpoint normalization and eight universal polynomial signs

Homogenize F in t,s, and write F=sum f_k t^(d-k)(t+A s)^k. Put B=(q+1)(q+2) and

    b2=B-(p+r)(q+2)+pr,
    b1=(p+r)(q+2)-3pr, b0=2pr,
    P(Z)=(A+Z-1)[b2 A^2+b1 A(Z-1)+b0(Z-1)^2],
    R(Z)=A(A+1-Z)(qZ-1),
    den=q(q+1), num=pr(z-1), tau=num/den.

Let P_k,R_k denote coefficients (out of range zero). Set
    l_h=(i+j-1-h)/(z+h), k_h=(j-1-h)/(r+h), 0<=h<j,
    L(Z)=prod_h(Z+l_h), U(Z)=prod_h(Z+k_h).
Both products are monic, nonnegative coefficientwise, and U<=L. Factorial cancellation gives exactly
    K/D * B * prod_h(r+h)/prod_h(z+h) = pr(z-1)/(q(q+1))=tau.
Evaluating at t=A,s=Z-1 and factoring out the leading products gives

    f_m = D (z)_j / (B A^(j+3)) [Z^m](L P+tau U R),

where (z)_j=z(z+1)...(z+j-1). The coefficient signs of R are negative, positive, negative, zero: R0=-qA, R1=A(q^2+1), R2=-qA.

The following eight explicit integer polynomials are strictly positive in the entire stated region:

    P0, P2, P3,
    C0=den P0+num R0, C1=den P1+num R1, C2=den P2+num R2,
    E_low=4z den P0+2z num R0+j(2i+j-1)den P1,
    E_top=zr C0+iAj den P1.

This is a fixed-dimensional exact polynomial sign certificate: substitute j=1+Y, i=j+X, z=2+W, q=z+i+j. Every nonzero coefficient in Z[X,Y,W] is strictly positive and the constant is strictly positive. The respective term counts are 48,20,9,110,80,55,154,203 (679 in total). The [standalone checker](../sims/ContainedOuterRows46.py) specifies and expands these eight explicit polynomials over the integers. This proves their signs for every nonnegative X,Y,W, rather than sampling shapes.

## 3. Uniform coefficient inequality

Write L_m,U_m for coefficients. Since i>=j, k_h<=l_h/2 for every h (cross-multiply the displayed fractions). Thus U_m<=2^{-(j-m)}L_m for 0<=m<=j. Also
    l_h-k_h=iA/[(z+h)(r+h)].
For each index the P2 L_(m-2)+tau R2 U_(m-2) contribution is nonnegative, by P2>=0, C2>0 and L>=U.

For 0<=m<j, R0<0 implies
    P0 L_m+tau R0 U_m >= (P0+tau R0/2)L_m.
If P1>=0 the remaining contributions are nonnegative, and the last bound is >=P0 L_m/2, by C0>0. If P1<0, discard the positive R1 contribution and use the elementary symmetric ratio
    L_(m-1)/L_m <= sum_h l_h/(j-m+1)
                  <= j(2i+j-1)/(4z)
(the first ratio is zero for m=0). To see the first bound, expand e_a e_1: each product of a+1 distinct factors occurs a+1 times, and the repeated-index products are nonnegative. Now E_low>0 yields
    [Z^m](LP+tau UR) >= L_m/(4z den).
This lower bound also holds when P1>=0.

For m=j, use L_j=U_j=1 and pair the P1/R1 terms:
    [Z^j](LP+tau UR) >= C0/den + (C1/den)U_(j-1)
                              + P1(L_(j-1)-U_(j-1)).
If P1>=0 this is >=1/den. Otherwise the difference is sum_h(l_h-k_h)<=iAj/(zr); E_top>0 gives >=1/(zr den).

For m=j+1, the leading P1/R1 pair is C1/den>0 and the P2/R2 and P3 contributions are nonnegative. For m=j+2 similarly use C2/den; for m=j+3 the coefficient is P3>0. There are no other indices. Thus all coefficients are positive, with the following convenient uniform margin: for m<j, W_m=[Z^m](LP+tau UR)>=L_m/(4zr den); for m>=j, W_m>=1/(4zr den).

## 4. Integer conductor, large and small sizes

For 0<=m<j, (z)_j L_m is a coefficient of prod_(h=0)^(j-1)[i+j-1-h+(z+h)Z]. Every individual constant or linear choice in factor h is at least h+1 because i>=j, z>=2. Thus each coefficient is at least j!. For m>=j, (z)_j>=j!. The preceding margin gives for all m
    f_m >= D j! / (4zr den B A^(j+3)).

As p=z+j<=r and p+r=q+z, we have
    D j!/A^j = binom(N,q) binom(p+r,p) j!/A^j
       >= binom(2q,q) binom(p+r,j) j!/A^j
       >= 4^q/(2q+1) * 2^(-j)
       >= 2^(q+floor(q/2))/(2q+1).
Here binom(p+r,p)>=binom(p+r,j) by monotonicity up to the middle; its falling product has each factor at least (p+r-j+1)>q/2. For q>=64, 2^(q+floor(q/2))>=4(2q+1)(q+2)^11. The base is the exact integer inequality 2^96>=4*129*66^11; at each increment the left grows by at least 2, the right by at most (131/129)(67/66)^11<2, verified by cross multiplication. Since 4zr den B A^3<=4(q+2)^9, we get f_m>=(q+2)^2>=d(A-1) for every m. (The bound is deliberately conservative.)

For completeness the 19,375 cases 4<=q<=63 are exhausted by j=1,...,floor((q-2)/2), i=j,...,q-j-2. The checker expands the exact integer numerator of every f_m with denominator A^d and verifies f_m>=d(A-1) for m<d, f_d>=1. All pass. It also checks 200 literal determinant evaluations on small cases independently of the endpoint sign argument.

Apply the exact unscaled integer conductor (A31): any homogeneous integer polynomial of degree d with rational endpoint coefficients f_m>=d(A-1) for m<d and f_d>=1 is a nonnegative integral sum of words on {0,1,A}. Here is the full argument. Expand the polynomial in the signed integer basis t^(d-b)(t+s)^b (substitute s=(t+s)-t). For G_(a,b)=t^a(t+s)^b(t+A s)^(d-a-b), descend in b from d to 1. Euclidean-divide the coefficient by A, retain residue 0,...,A-1 and carry the quotient via
    A G_(a,b)=(A-1)G_(a+1,b-1)+G_(a,b-1).
At a fixed level b, the sum of residue contributions to any endpoint coordinate is <=A-1: expanding (t+s)=(1-1/A)t+(t+A s)/A gives distinct binomial probabilities as a varies, a sub-sum of total one. All retained levels cost <=d(A-1) per coordinate. For the final coordinate only a=0 can contribute, and the total cost is <=(A-1)sum_(b=1)^d A^(-b)<1. Thus the remaining endpoint multiplicities (b=0) are nonnegative integers. Multiplication by G proves the theorem at the original normalization.

## Reproduction and limits

Run python3 ContainedOuterRows46.py (Python standard library plus SymPy for the eight symbolic expansions). Local output: PASS universal sign certificate [48,20,9,110,80,55,154,203] total 679; PASS finite conductor cases 19375, literal determinant evaluations 200. This is an exact computer-assisted polynomial sign proof with a complete finite remainder. The analytic coefficient comparison and determinant bridge are prose, not claimed Lean-formalized. The remaining partial-overlap problem includes one or both positive outer overhangs, and z<2 outside earlier sectors. No original count change.
