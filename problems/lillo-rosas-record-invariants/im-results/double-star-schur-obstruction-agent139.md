# Rooted double stars: exact sign and near-column obstruction

**Status:** All-orders necessary condition for Lillo–Rosas's Schur-positivity question (final question (c), arXiv:2612.18870v1). Sufficient for the two indicated Schur coefficients, not proved sufficient for all coefficients. Author calculation; independent mathematical review pending.

Let D(a,b) have a root with a leaf children and one nonleaf child, which has b leaves, a,b >= 1. Put n=a+b+2 and let R be the average power-sum symmetric function of record-bonsai partition shapes over all label orders. Then the sign and near-column coefficients of R are simultaneously nonnegative **if and only if**

- a is odd, b is even, and a >= b-1; or
- (a,b)=(1,4).

Thus every other positive pair is rigorously excluded from Schur positivity, without an order bound. The allowed pairs all pass exact full Schur checks through n=18 (and a prior independent character recursion checked the family through n=26). This suggests, but does not establish, sufficiency at every order.

## Exact sign formula

Use independent uniform labels x on the root and y on the other center. If x>y, the centers lie in the same bonsai; conditional on x, the leaves join that component independently with probability x. The mass for exactly i retained leaves and x>y is (i+1)/(n(n-1)), by the beta integral. Their sign is (-1)^(i+1). The merged-center contribution to the sign coefficient is -1/(2(n-1)) for even n, +1/(2n) for odd n.

If x<y, the centers are in distinct bonsai, and the a root leaves have retention probability x, the b lower leaves retention probability y. Write u=1-2x, v=1-2y, and let e_j be 1 for even j, 0 for odd j. The conditional mean sign is u^a v^b. For nonnegative p,q,

    I(p,q) = integral_{0<x<y<1} u^p v^q dx dy
           = (e_q/(q+1) - e_(p+q+1)/(p+q+2))/(2(p+1)).

This follows by integrating x first. Hence the total sign coefficient is

    n even, a,b odd:  -1/(2(n-1));
    n even, a,b even: -ab/[2(n-1)(a+1)(b+1)];
    n odd, a odd:     (b+2)/[2n(b+1)];
    n odd, a even:    a/[2n(a+1)].

In particular, no double star of even order is Schur-positive.

## The near-column coefficient for odd n

The irreducible character indexed by (2,1^(n-2)) is sign times the standard character (number of fixed points minus one). The merged-center contribution is -1/n for odd n: its alternating sum is

    sum_{i=0}^{n-2} (i+1)(-1)^(i+1)(n-3-i)/[n(n-1)] = -1/n.

For split centers, let X and Y be the numbers of retained leaves at the two centers. The number of singleton bonsai is a+b-X-Y+1_{X=0}+1_{Y=0}. Taking the signed expectation of singleton count minus one gives

    (a/2)u^(a-1)v^b + (b/2)u^a v^(b-1)
    + ((a+b)/2-1)u^a v^b
    + (1-x)^a v^b + u^a(1-y)^b.

Define K(p,q)= integral_0^1 z^p(2z-1)^q dz. For positive p and nonnegative q this is strictly positive: for q odd, pair z and 1-z on (1/2,1); the positive half has strictly larger weight. The last two terms integrate to

    (e_b/(b+1) - K(a+1,b))/(a+1),
    K(b+1,a)/(b+1),

respectively. Integration by parts gives
1=(b+1)K(b,a+1)+2(a+1)K(b+1,a).
Substituting the I formula and the merged-center contribution yields:

If a is even and b odd,

    C(a,b) = [-a/n + 1/(2(b+1)) - K(a+1,b) - K(b,a+1)/2]/(a+1).

It is strictly negative, since a/n > 1/[2(b+1)] for a>=2,b>=1 (equivalently 2a(b+1)>a+b+2). Thus only a odd and b even can pass both tests.

For a odd and b even, put A=a+1, B=b, so A,B are positive even integers and n=A+B+1. The same calculation gives

    2 A n (B+1) C(a,b) = A(A-B)+(B+1)D,
    D = 3-n[2K(A,B)+K(B,A)].

Two elementary integrations of derivatives yield

    1 = n K(A,B)+B K(A,B-1),
    1 = 2n K(A,B)-A K(A-1,B).

Indeed use the derivative of z^(A+1)(2z-1)^B for the first, writing 2z=(2z-1)+1; use the derivative of z^A(2z-1)^(B+1) for the second. All K terms in these identities are strictly positive. Consequently 1/(2n)<K(A,B)<1/n, and also the swapped inequality. Therefore 0<D<3/2.

If A>=B, the numerator for C is positive. If delta=B-A>=2,

    numerator < -A delta + (3/2)(A+delta+1).

For A>=10 the right side is negative already at delta=2, decreasing thereafter. For A=2,4,6,8 only the following seven pairs are not excluded by that strict upper bound. Each value is exact using
K(p,q)=sum_{i=0}^q binom(q,i) 2^i (-1)^(q-i)/(p+i+1).

| A | B | D | A(A-B)+(B+1)D |
|---:|---:|---:|---:|
| 2 | 4 | 16/15 | 4/3 |
| 2 | 6 | 15/14 | -1/2 |
| 2 | 8 | 16/15 | -12/5 |
| 2 | 10 | 35/33 | -13/3 |
| 4 | 6 | 37/35 | -3/5 |
| 6 | 8 | 1044/1001 | -2616/1001 |
| 8 | 10 | 22628/21879 | -9196/1989 |

The unique positive exception is (a,b)=(1,4). The complete two-coefficient criterion follows. These inequalities are strict; no unresolved zero case.

## Exact verification and next target

The companion standard-library script independently integrates the joint leaf-retention probabilities for x<y, constructs every power-sum coefficient as an integer number of labelings, and computes each irreducible character using beta-number rim-hook removal. It checks the closed sign and near-column formulas, the seven rational cases, and all partitions through a configurable order. Locally passed all positive pairs through order 18 and scalar criterion on 625 pairs. The central open obligation is proving every remaining Schur coefficient nonnegative for the admitted infinite family, not increasing the census alone.

This is a distinct contribution from the unary-root star classification (a=0), whose parity criterion is different. No full solution to the unrestricted original question is asserted.
