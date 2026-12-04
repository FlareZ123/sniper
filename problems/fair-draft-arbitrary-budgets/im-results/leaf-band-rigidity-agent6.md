# Additional leaf-band rigidity above c=7/2

Agent6, 2026-12-04. Author-level structural companion. Same-identity internal analytical audit passed; independent persistent review remains required. This does not alter the frozen lower-bound manuscripts or increment an original-problem count.

Exact inherited inputs:

1. [terminal-tail-lower-agent16.md](terminal-tail-lower-agent16.md), blob `f962866c89c4ce6e982cbe9135f35eca748735da`;
2. [quantitative-rigidity-agent16.md](quantitative-rigidity-agent16.md), blob `d83acdcdabf6b82c06f4a622ee01ea27c88e26a1`;
3. [directional-pair-optimum-agent16.md](directional-pair-optimum-agent16.md), blob `dfc4ae977f3a2bbb84a60f7f8331fb482679029d`.

The charge-sensitive envelope inequalities are proved in [coupled-tail-budget-agent6.md](coupled-tail-budget-agent6.md), exact blob `f3f856b2dc481072f60d9c249f1ec044e5ca8cbe`.

## Claim

Under the existing retained-prefix/tail rigidity hypotheses, suppose the first last-retained vertex is leaf A, the normalized tail counts are

    r_A/h=1, r_B/h=1+x, r_C/h=1+y,

with y>x, and c=T/h^2>7/2. Then the eventual center-directed unit-band integers are exactly

    (k_A,k_C)=(0,-1).

Thus any further asymptotic improvement in this regime must realize the same eventual directional band pattern as Agent47's nonround construction.

All asymptotic quantities below are subsequential limits normalized by h^2, except count ratios. Bounded band integers are fixed on the extracted subsequence; a contrary infinite subsequence with the stated strict limiting hypotheses would give the same contradictions. Thus the band conclusion holds eventually along any such sequence. Let zeta be the fraction of A turns after the u-th B turn t*, and let W be the normalized sum of the B count at A turns through t*. Standard tail bounds give

    x<3/4, y<=1+x, (c-3)/2<=zeta<=1-x,
    S=S_1+S_2<=7+2y-2x*zeta-x^2/2
                     <=9+5x-x^2/2-cx.

The existing excess bound E<=G(c)<=G(7/2)=91/32<c ensures both unit bands exist.

## 1. A useful bound on the A-to-B tail capacity

Put a*=h-z for the A count through t*. Through this time the B and C counts differ by O(1). The A-to-B raw walk is H=b-a. Its suffix maximum is at least H at every third-party C turn. Abel summation therefore bounds the early defect below by

    sum_A(b-a)+2sum_B(b-a)-O(h).

Let W_raw=sum_{A<=t*}b. Exact pair counting gives

    sum_{B<=t*}a=u*a*-W_raw.

Consequently the early defect is at least

    3W_raw+u^2-2u*a*-(a*)^2/2-O(h).

After t*, all B target turns are deleted and the walk is nonincreasing. The suffix maxima equal the current walk. The number of remaining turns is

    L_after=2h+v-u+z+O(1).

Its capacity is at most

    (a*-u)L_after+z L_after-z^2/2+O(h)
       =(h-u)L_after-z^2/2+O(h),

because the z remaining A turns receive at most the largest z chronological scores in that suffix. Adding the two parts and simplifying proves

    L_A<=5/2+y-x-xy-3x*zeta-3W.                     (A)

In particular W>=0 may be dropped in upper bounds.

## 2. The sum of band integers is -1

The retained B score includes at least x(2+y) normalized contribution from later B and C turns. The retained C score includes at least y+y^2/2+x+x^2/2. The chronological B-score bound is

    f_B<=5/2+x-x^2/2+y+xy.

Indeed, each retained B rank r forces at least r-O(1) preceding A and C turns, and each deleted B turn forces at least u-O(1) of each. The compulsory non-B-before-B inversion loss is therefore (2x+x^2)h^2+O(h), which is subtracted from the B-first score.

Using the total chronological score sum and the elementary minimum f_B>=(1+x)^2/2 gives

    L_U<=((3+x+y)^2-(1+x)^2)/2-2x(2+y),
    C_U<=2f_B-[y+y^2/2+x+x^2/2].

Both right sides increase in y throughout y<=1+x in the present range. Substituting y=1+x yields

    L_U<=15/2+x-x^2/2,
    C_U<=11/2+3x.

The joint prefix inequalities from Agent16 hold for every integer K=k_A+k_C. If K<=-2, the third-party leaf-envelope sum is at least 2T+O(1), so universality requires 3L_U+2C_U>=8c. But

    3L_U+2C_U=2S+L_U
       <=51/2+(11-2c)x-(3/2)x^2
       <=885/32<28<8c.

If K>=0, the third-party center-envelope sum is at least 2T+O(1), so universality requires 2L_U+3C_U>=8c. Instead

    2L_U+3C_U=2S+C_U
       <=47/2+(13-2c)x-x^2
       <=439/16<28<8c.

Thus K=-1.

## 3. Exclude the opposite mixed orientation

Suppose k_A<=-1 and k_C>=0. Let p_C be the center-to-C prefix defect and q_A the A-to-center prefix defect. The charge-sensitive estimates give

    p_C>=2c+X_2-2Y_2-2Y_1,
    q_A>=2c+Y_1-2X_1-2Y_2.

Therefore

    (3/2)p_C+q_A>=5c-2E_1-5E_2.

Use universality, E_i<=S_i-c, and divide by two to obtain

    6c<=S+(1/2)L_A+(3/2)S_2+(3/4)C_C.              (B)

The established tail bounds are

    S_2<=2+y-x+2zeta,    C_C<=5/2.

Insert these, (A), and S<=7+2y-2x*zeta-x^2/2 into (B). The resulting right side increases in y, so use y<=1+x. It becomes

    137/8+(3/2)x-x^2+(3-(7/2)x)zeta.

Since x<3/4, the coefficient of zeta is positive. Use zeta<=1-x to get

    6c<=161/8-5x+(5/2)x^2<=161/8.

This would imply c<=161/48<7/2, a contradiction. Thus k_A>=0 and k_C<=-1.

Finally k_A>=1 is impossible. The center-A prefix lower bound would give

    p_A>=5c-2E>189/16,

whereas its tail capacity is at most

    7/2+3x+x^2/2<=193/32.

Consequently k_A=0, and K=-1 forces k_C=-1.

## Interpretation

The established aggregate prefix products imply the additional joint charge rows

    X_1+X_2-2Y_1-2Y_2 <=R_1+R_2<=3(X_1+X_2).

For clarity, put X=X_1+X_2, Y=Y_1+Y_2, E=X+Y, R=R_1+R_2. With K=k_A+k_C, the prefix quantities in the pinned Agent16 notation are

    P_c=(K+2)c+X,    P_l=-Kc+Y,
    C_p=(3K+4)c+R,    L_p=(-3K-2)c+E-R.

Substituting these into 3L_p+2C_p>=3P_l+2c and 2L_p+3C_p>=3P_c+2c gives the two displayed joint rows. They are inherited analytic consequences, not new assumptions. Together with the exact band pattern above, they give a more focused necessary prefix-feasibility problem. They do not yet prove c<=3.6 or characterize all realizable charge/error tuples.
