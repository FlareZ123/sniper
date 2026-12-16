# Unbounded one-sided overhang: a one-factor peel theorem (A130)

**Author-level theorem (2026-12-13).** Let a connected three-row skew shape have middle length q=z+i+j, top length p=z+j, bottom length r=z+i+v, outer width a=q+v, with i,j>=1, z>=2, v>=1. Thus the top row lies in the middle row, the bottom overhang is v, and z is the triple overlap. Put k=min(j,v), b=min(j,i+v). If

    i >= z+k,

then N! Omega(t), N=p+q+r, belongs to the nonnegative integer shift monoid with cap a-1, at the original normalization. All four parameters may be unbounded. Rotation gives the other one-sided orientation. This is a new region of the repaired companion, not a new original-problem count. The cases v=1 or j<=7 follow from A46; the new proof below handles v>=2, j>=8. Independent review and scoped external novelty remain pending.

## 1. Endpoint identity

Use the exact determinant and double-common-factor cancellation of [A46](bounded-one-side-agent46.md). For completeness let y=z+i, A=a-1, W(c,l)=product_{0<=h<l}(t+c+h), T_l=W(0,l), H_l=T_l/t, J_z=H_z/(t+1). The six terms of Kreweras' determinant, with lambda=(a,a,r), mu=(a-p,v,0), have factorial coefficients

    D=N!/(p!q!r!), B1=D*p/(q+1),
    B2=N!/(p!(a+1)!(y-1)!), C=B2*p/(a+2),
    B3=N!/((a+2)!q!(z-2)!), E=N!/((q+1)!(a+1)!(z-2)!).

They are integers and E/B3=(a+2)/(q+1). After extracting the permitted word T_q H_y J_z W(q,v-k) W(r,j-b), the quotient F of degree d=k+b+3 is

    (t+1) W(z,b)[t W(y,k)((D-B1)t+B1)
                     - W(a-k,k)(t-1)((B2-C)t+2C)]
    + t W(y,k) W(a-b,b)(t-1)[(E-B3)t+2B3-E].

All extracted shifts are at most A. Homogenize F in (t,s) to degree d. The coefficients f_m in the real endpoint basis t^(d-m)(t+A*s)^m are [Z^m]F(A,Z-1)/A^d. Define

    P=(A+Z-1)*A*((i+1)*A+p*(Z-1)),
    S=-(A+Z-1)*(A+1-Z)*((i+v+2)*A+2*p*(Z-1)),
    R=A*(A+1-Z)*((v+1)*A+(q-v)*(Z-1)),
    den=a(a+1)(a+2), n1=q*r*(q+1), n2=p*r*(z-1).

For a positive integer c let L(c,l)=product_{0<=h<l}(Z+(A-c-h)/(c+h)). Set V=L(y,k), Q=L(a-k,k), L=L(z,b), U=L(a-b,b) (the same letter L denotes the polynomial when without arguments). Write (c)_l for the rising factorial. The two factorial cancellations of A46 give exactly

    f_m = D*(y)_k*(z)_b/((q+1)*den*A^d) * [Z^m] W,
    W=den*V*L*P+n1*Q*L*S+n2*V*U*R.                         (1)

Here (B2/D)(q+1)/(a+2)*(a-k)_k/(y)_k=n1/den and (B3/D)*(a-b)_b/(z)_b=n2/den. All four monic products have nonnegative coefficients.

## 2. Peel one factor, not all k factors

Write F_- for the coefficientwise nonpositive part of any polynomial F. Because U<=L coefficientwise, the R contribution is bounded below by V*L*R_-: first discard R's positive coefficients, then multiply U<=L by R_-<=0. Also Q=Z*Q', V=(Z+(A-y)/y)*V' and Q'<=V'. Indeed after dropping the final zero-root factor from Q and the first factor from V, the remaining k-1 roots of Q are at most their corresponding roots of V. The root function c -> (A-c)/c is decreasing and y+1<=a-k. The case k=1 is the empty product.

The coefficient arrays of P,S,R are

    P0=(A-1)*A*((i+1)*A-p),
    P1=A*((i+1)*A+p*(A-2)), P2=A*p;
    S0=-(A*A-1)*((i+v+2)*A-2*p),
    S1=-2*(A*A*p+(i+v+2)*A-3*p),
    S2=(i+v+2)*A-6*p, S3=2*p;
    R0=A*(A+1)*((v+1)*A-q+v),
    R1=A*((A+2)*(q-v)-(v+1)*A), R2=-A*(q-v).

R0>0, S0<0, S1<0, S3>0. Let Cbar=den*P+n2*R_-, and

    B=(A-y+y*Z)*Cbar+y*n1*Z*S_-.

Since Q'<=V', multiplication by S_- reverses the order. Consequently

    W >= (L*V'/y)*B + n1*Q*L*(2*p)*Z^3                    (2)

coefficientwise. No estimate of the full difference L-U is needed, and no coefficient of S or R of uncertain sign is implicitly assumed positive.

**Universal sign certificate.** Every coefficient B0,...,B3 is at least A^4 if i>=z+k. Set C0=den*P0, C1=den*P1+e1*n2*R1, C2=den*P2+e2*n2*R2, where e1,e2 in {0,1} select the nonpositive part. Similarly e3 in {0,1} selects S2. The four coefficients are

    (A-y)*C0,
    y*(C0+n1*S0)+(A-y)*C1,
    y*(C1+n1*S1)+(A-y)*C2,
    y*(C2+e3*n1*S2).

Subtract A^4 from each, checking respectively 1,2,4,4 sign choices. Substitute z=W+2, and either

    j=Y+1, v=j+V, i=z+j+X;
    v=V+2, j=v+Y, i=z+v+X.

X,Y,W,V are arbitrary nonnegative integers. The first parametrizes j<=v, the second v<=j with v>=2. The 22 resulting integer polynomials have strictly positive constant and every nonzero coefficient positive: respectively 3,551 and 3,595 nonzero coefficients, minimum constants 41,364 and 268,191. The executable exact sparse-ring certificate is [OneSidedPeel130.py](../sims/OneSidedPeel130.py). This is a proof on two unbounded orthants, not bounded parameter sampling.

It follows from (2) that every endpoint coefficient is positive, including the top one from the last term. In particular even without the next section the real endpoint cone is proved in this whole region.

## 3. Integer conductor and coefficient mass

Use the established [unscaled three-shift conductor](contained-outer-rows-agent46.md): an integer homogeneous degree-d polynomial with f_m>=d(A-1) for m<d and f_d>=1 is a nonnegative integer sum of words on {0,1,A}. Briefly, start from the signed integer basis with shifts 0 and 1. Euclidean-divide interior-factor multiplicities by A, replacing groups of A by the identity A(t+s)=(A-1)t+(t+A*s); retain residues in 0,...,A-1. At each interior-factor level the cost in any real endpoint coordinate is at most A-1, by the binomial-probability sum; the total cost in the all-A coordinate is strictly less than 1. Endpoint remainders are integers and nonnegative under these bounds.

For V' after scaling, each raw factor A-y-h+(y+h)Z, 1<=h<k, has both coefficients at least k: j+v>=2k and y=z+i>=k. Each raw factor A-z-h+(z+h)Z, 0<=h<b, has both coefficients at least h+1 since i+j+v>=2b and z>=2. Thus each coefficient of (y)_k*(z)_b*V'*L/y is at least k^(k-1)*b! (there is at least one product for each degree). By (2), and the monicity of Q,L in its last term, let

    M=D*k^(k-1)*b!/A^(k+b).

Then

    f_m >= M*A/((q+1)*den)       (0<=m<d),
    f_d >= M*2*p*q*r*k/(den*A^3).

For the second inequality use (y)_k>=k^k and (z)_b>=b!. Thus the following two exact inequalities suffice:

    D*k^(k-1)*b! >= d*(A-1)*(q+1)*den*A^(k+b-1),
    D*k^(k-1)*b!*2*p*q*r*k >= den*A^(k+b+3).                (3)

Here d<=q+1<=a, using k<=i, b<=j, z>=2. A stronger, convenient sufficient condition for both is M>=(a+2)^6.

## 4. All q>=80, with v unbounded

We have D=binom(q+a+z,q)*binom(a+z,p). In the second binomial the smaller part is z+b; its larger part is >=(a+z)/2. Also

    k<=i, b<=i+k, b<=j,
    k<=(q-4)/2,
    b<=min(q-4-k,floor((q-2+k)/2)),
    b+k/2 <= 5q/6.

Indeed i>=z+k and 2b<=i+j+k=q-z+k, and b+3k<=5i implies 6b+3k<=5(i+b)<=5q.

For q>=80 reserve six of the first binomial's q factors. The first k ratios (a+z+h)/h are at least A/h, the next q-k-6 ratios at least (q+h)/h, and the final six at least a/q. For the second binomial use A/(2h) on the first b ratios and at least 2 on its remaining z ratios. Multiplication gives

    M >= (a/q)^6 * binom(2q-6,q-6)/binom(q+k,k)
                    * 2^(z-b) * k^(k-1)/k!.              (4)

For 80<=q<512, test k=1,...,floor((q-4)/2) and b=maximal=min(q-4-k,floor((q-2+k)/2)). The checker proves the v-independent exact inequality

    binom(2q-6,q-6)*k^(k-1) >=
       64*q^6*binom(q+k,k)*k!*2^(b-2)

in all 62,856 cases. By z>=2, (4) gives M>=64*a^6>=(a+2)^6. For q>=512 the crude estimates of each of the q-k-6 middle ratios by 2 and k^(k-1)/k!>=2^floor(k/2)/k yield

    M >= (a/q)^6 * 2^(floor(q/6)-7)/q.

Use 2^floor(q/6)>=2^13*q^7, checked for q=512,...,517 and extended in six-steps by (q+6)^7<2*q^7 (valid for q>=512). Again M>=64*a^6.

## 5. All q<80, including the infinite overhang tails

We may assume j>=8,v>=2; otherwise apply the established one-cell or bounded-deficit theorem. The smallest possible q is 14. For fixed q,z,j (and i=q-z-j), the part 2<=v<j with v<=i-z is finite. The checker verifies both (3) for all 286,340 such cases.

For v>=j the region requires i>=z+j. Here k=b=j and d=2j+3. The following monotonicity reduces the infinite tail to its first value v=j:

    D/A^(2j+5) is nondecreasing for a>=q+j.

To prove this, differentiate logarithmically in real a and multiply by A. The factorization of D into q factors a+z+h (1<=h<=q) and p factors a+c (1-j<=c<=z), with fixed factorial denominators, gives two sums of A/(a+c). In the second, the j-1 terms with c<=-1 are >=1; Jensen's inequality for the remaining terms, and for the first sum, gives the lower bound

    j-1 + 2*A*q/(2*a+2*z+q+1)
        + 2*A*(z+1)/(2*a+z).

The last two terms increase in a. At a=q+j put q=2z+2j+X, j=8+Y, z=2+W. Subtract 2j+5, clear the two positive denominators, and the resulting integer polynomial has 20 nonzero coefficients, all positive (constant 9990). This is checked in the same exact certificate. Thus the derivative is nonnegative.

Write L0=D*j^(j-1)*j! evaluated at a0=q+j, A0=a0-1, den0=a0(a0+1)(a0+2). The checker verifies the stronger starting inequalities

    L0 >= d*(q+1)*den0*A0^(2j),
    L0*p*q*j >= den0*A0^(2j+2)

for all 9,920 tail starts. They imply (3) for every a>=a0: after division by A^(2j+5), the right side of the first inequality in (3) is bounded by d*(q+1)*(den/A^3)/A^2, which decreases with A. For the second the right side is bounded by (den/A^3)/(p*q*j), since r=a-j>=A/2. This also decreases with A. The ratio den/A^3=(1+1/A)(1+2/A)(1+3/A) is decreasing. Monotonicity of the left side proves both for the whole unbounded tail.

Reattach the extracted factors after the integer conductor. This proves the claimed integer shift cap without scaling N! Omega.

## Reproduction and limits

Run python3 sims/OneSidedPeel130.py from the problem directory with SymPy installed. Actual local output:

    sign region: 11 3551 41364
    sign region: 11 3595 268191
    monotonicity: 20 9990
    middle size inequalities: 62856
    small-size finite cases: 286340 unbounded tails: 9920
    PASS: all one-sided peel regions with i>=z+min(j,v)

The new proof is author-level, with independent review pending; it does not claim the general one-sided region i<z+min(j,v), the both-positive-overhang region, or the repaired conjecture for arbitrary rows. There is no new original-problem count. The key reusable advance is to peel only one factor from Q and V, keeping the other factors monic and nonnegative, rather than expanding a degree growing with j.
