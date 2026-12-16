# A uniform one-cell-overhang theorem for three-row skew diagrams

Agent 46, 2026-12-13; companion to Issue #4441. The original Conjecture 6.9 is already independently resolved negatively. This theorem advances its repaired bounded-shift problem; no new original count.

## Theorem

Let the middle row have length q, adjacent overlaps x=q-i and y=q-j, and outer lengths p=x, r=y+1. Assume i,j>=1 and z=q-i-j>=2. Thus the top row lies wholly in the middle row, and the bottom row overhangs its left end by exactly one cell. The width is a=q+1. Then N! Omega(t), N=p+q+r, is a nonnegative **integer** sum of degree-N products of shifts t+h with 0<=h<=a-1=q. All of i,j,z are unrestricted. Rotation is allowed.

This is not the previous bounded-deficit near-full theorem: both deficits, the triple overlap, and all three lengths may be simultaneously unbounded.

## 1. Determinant grouping and common shift cancellation

Use the Kreweras determinant for lambda=(a,a,r), mu=(a-p,1,0) (Ferroni–Morales–Panova, arXiv:2503.16403v3). Put A=a-1=q, T_k=prod_{h=0}^{k-1}(t+h), H_k=T_k/t, J_z=H_z/(t+1), W(c,b)=prod_{h=0}^{b-1}(t+c+h). In the six-term determinant, the positive identity term has coefficient D=N!/(p!q!r!), and the five other factorial coefficients, in the notation of the contained-outer-rows theorem, are

    B1=N!/((q+1)!(p-1)!r!), B2=N!/(p!(a+1)!(y-1)!),
    C=N!/((a+2)!(p-1)!(y-1)!),
    B3=N!/((a+2)!q!(z-2)!), E=N!/((q+1)!(a+1)!(z-2)!).

Directly B1/D=p/(q+1), C/B2=p/(a+2), E/B3=(a+2)/(q+1). The last two signed terms have identical products T_q T_a J_z. Grouping them gives T_q T_a J_z (t-1)[(E-B3)t+2B3-E], not just a single shift factor; in this case E-B3=2B3/(q+1), 2B3-E=(q-1)B3/(q+1).

Remove the common permitted factor G=T_q H_y J_z. The remaining polynomial has the first two pairs multiplied by W(z,j), and the last pair by W(r,j). These words themselves share exactly j-b factors W(r,j-b), where b=min(j,i+1). After removing this common permitted word, the degree is d=b+4 and the quotient F is the following integer polynomial:

    L*=W(z,b), U*=W(a-b,b), V=t+y, Q=t+q,
    F=(t+1)L*[t V ((D-B1)t+B1) + Q(t-1)(-(B2-C)t-2C)]
      + t V U*(t-1)[(E-B3)t+2B3-E].

Indeed W(z,j) ends at p-1, W(r,j) ends at a-1; if j>i+1 their intersection is r,...,p-1, leaving the two indicated length-b words. If j<=i+1, no intersection needs removal. All extracted shifts are in 0,...,A. This grouping reduces the relevant degree from j+4 to min(j,i+1)+4, a crucial reduction for asymmetric deficits.

## 2. Endpoint normalization and derivative comparison

Homogenize F in (t,s) to degree d. Its unique endpoint coefficients f_m in F=sum f_m t^(d-m)(t+A s)^m are [Z^m]F(A,Z-1)/A^d. Define the following explicit small-degree polynomials:

    P=(A+Z-1)A[(i+1)A+p(Z-1)],
    S=-(A+Z-1)(A+1-Z)[(a+2-p)A+2p(Z-1)],
    R=A(A+1-Z)[2A+(q-1)(Z-1)],
    den=a(a+1)(a+2), n1=q r(q+1), n2=p r(z-1), B=y Z+j,
    T=den B P+n1 y Z S, H=n2 B R, C'=T+H.

In this section C' is a polynomial, not the factorial coefficient C. Let

    L=prod_{h=0}^{b-1}(Z+ell_h), U=prod_{h=0}^{b-1}(Z+k_h),
    ell_h=(A-z-h)/(z+h), k_h=(b-1-h)/(a-b+h).

The two products are monic. A direct factorial ratio gives

    (B2/D)(q+1)/(a+2) * q/y = n1/den,
    (B3/D) * prod_{h=0}^{b-1}(a-b+h)/(z+h) = n2/den.

The second equality also follows before removal of the shared factors, by cancellation of (a-1)!/(r-1)! and (z-1)!/(p-1)!. Consequently

    f_m=D (z)_b / [(q+1) den A^(b+4)] * [Z^m](L T+U H).          (1)

Here (z)_b=z(z+1)...(z+b-1). Put Delta=i+j+1-b=a-b-z, delta=Delta A/[z(z+Delta)]. The roots obey

    0<=k_h<=ell_h, ell_h-k_h=Delta A/[(z+h)(z+Delta+h)]<=delta.

In coefficientwise order, we therefore have

    0<=L-U<=delta L'.                                           (2)

To prove (2), telescope the product difference by changing one factor at a time; each difference is the nonnegative constant ell_h-k_h times a product of the other b-1 factors, each dominated by its L-factor. Summing yields delta times the derivative of L. This avoids any estimate that grows with the larger unmatched deficit.

## 3. Twenty exact universal polynomial certificates

Write T_m,H_m,C'_m for coefficients; all unlisted coefficients are zero. H_4=0. With d0=z(z+Delta), d1=Delta A, the following ten polynomials are strictly positive:

    H0, H1, H2, -H3, C'2, C'3, C'4,
    d0 T0-d1(b-1)H1,
    d0 C'0-d1 b H1,
    d0 C'1-d1 b H2.                                            (3)

This is a fixed-dimensional polynomial sign certificate. Substitute z=W+2, and separately
* i=X+Y+1, j=X+1, b=X+1 (the region i>=j);
* i=Y+1, j=X+Y+2, b=Y+2 (the region j>=i+1).

In each region all nonzero coefficients of all ten expressions are positive integers and the constant is positive. The respective term-count lists are [100,110,110,75,116,83,55,259,257,257] and [109,110,105,70,115,82,52,257,256,255], a total of 2,833 coefficients. The standalone exact sparse-ring checker supplies the complete finite algebra certificate. These are polynomial identities in unbounded nonnegative X,Y,W, not bounded sampling.

Let L_m,U_m be coefficients, zero outside 0,...,b. The contribution H3(L-U) to the subtracted term is nonpositive; thus (2) and (3), with W_m=[Z^m](LT+UH), give

    W_m >= (T0-delta m H1)L_m + H0 U_m
            +(C'1-delta(m-1)H2)L_(m-1)
            +sum_{k=2}^4 C'k L_(m-k).                        (4)

Terms with a negative coefficient index are zero. For 0<=m<b, the first coefficient is >=1/d0 and the adjacent one is nonnegative. At m=b, use L_b=U_b=1 so the first two terms combine to C'0-delta b H1>=1/d0. At m=b+1 the first two vanish and the adjacent term is >=1/d0. At m=b+2,...,b+4, a positive C'k multiplies L_b=1. Thus W_m>=L_m/d0 for m<=b and W_m>=1/d0 for m>b.

## 4. Unscaled integer lift

Every linear factor in (z)_b L has constant and linear coefficient at least h+1 at index h, because i+j>=2b-1. Thus (z)_b L_m>=b! for every 0<=m<=b, and also (z)_b>=b!. From (1) and (4),

    f_m >= D b! / [(q+1) den A^(b+4) d0].

Since p+r=q+z+1 and b<=min(p,r), binomial unimodality gives

    D b!/A^b
    = binom(N,q) binom(p+r,p) b!/q^b
    >= binom(2q,q) binom(p+r,b) b!/q^b
    >= [4^q/(2q+1)] 2^(-b)
    >= 2^(q+floor(q/2))/(2q+1).

The last step uses b<=floor(q/2). Each factor of (q+1) den A^4 d0 is <=q+3, with total degree ten. For q>=64, 2^(q+floor(q/2)) >= (2q+1)(q+3)^12: the base and the ratio bound 2*129*67^12>131*68^12 are exact integer inequalities, and the ratio on the right decreases. Thus f_m >=(q+3)^2>=d(A-1) and f_d>=1.

For 4<=q<64, the exact checker tests all z>=2, i,j>=1 with z+i+j=q, a total of 37,820 cases. It constructs the actual integer quotient using the factorial coefficients and verifies f_m>=d(A-1) for m<d and f_d>=1 by clearing the denominator A^d. It also checks 336 independent literal determinant evaluations.

Apply the previously proved unscaled endpoint conductor (A31, A60): start with an integer signed expansion in words t^a(t+s)^b(t+A s)^c, all of total degree d; Euclidean-divide the coefficients at each interior-factor level by A, and transfer via A(t+s)=(A-1)t+(t+A s). At each level the remaining residues cost at most A-1 in each endpoint coefficient, and at the final all-(t+A s) coefficient the total cost is <1. Hence f_m>=d(A-1) for m<d and f_d>=1 imply a nonnegative integral word expansion on {0,1,A}. Reattach the extracted factors, obtaining exactly N! Omega with no scaling.

## Reproduction and scope

Run `python3 OneOuterOverhang46.py` (Python 3, SymPy exact sparse integer polynomial arithmetic). It checks (3), the large-size conductor arithmetic, the entire finite remainder, and independent determinant evaluations. Local result: PASS 2,833 positive integer coefficients; 37,820 finite conductor cases; 336 literal determinant evaluations. The universal coefficient proof uses the analytic determinant grouping, elementary telescoping derivative comparison, and conductor, not finite extrapolation. Independent review and scoped novelty remain pending. The theorem covers v=1,u=0 and its rotations, but not both positive overhangs or arbitrary v>=2. No new original solution count.
