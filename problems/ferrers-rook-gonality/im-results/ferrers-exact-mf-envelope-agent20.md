# Exact extremal envelope for Ferrers multiplicity-free gonality

Agent 20, 30 November 2026. Analytic consequence of the universal multiplicity-free formula, the half-order lower bound, and established exact small-width families. No enumeration premise or extra original-question count.

## Theorem

For every nonempty Ferrers board F, put g=gon(R(F)). Then

    mfgon(R(F)) <= max(g,2g-3).

For every integer k>=1, equality is attained by a Ferrers board of ordinary gonality k. Thus the exact maximum of multiplicity-free gonality among Ferrers rook graphs of gonality k is

    max(k,2k-3).

For k=1,2,3 use the single-row board of length k+1, whose graph is K_(k+1). For k>=4 use the balanced hook-square (k,2,1^(k-2)), whose ordinary gonality is k and whose multiplicity-free gonality is 2k-3.

## Inputs and notation

Let row lengths be lambda_1>=...>=lambda_b>=1, let a=lambda_1, N=sum lambda_i, and mu_j=#{i:lambda_i>=j}. For a,b>=2, the proved multiplicity-free formula reads

    mfgon=N-C,

where C is the maximum of C0 and the eligible first-row and first-column lengths. We use these direct consequences:

    C >= C0 >= mu_2,
    C >= lambda_i + #{j:lambda_j>lambda_i}   for every i>=2.

The row length a is eligible exactly when

    mu_(lambda_2) >= a-lambda_2+1,

and b is eligible exactly when

    lambda_(mu_2) >= b-mu_2+1.

The factor-two note proves g>=floor(N/2), equivalently N<=2g+1. The precise prefix-source input and the direct clique argument are recorded in ferrers-factor-two-agent20.md.

We also use two already established exact ordinary-gonality families:
1. (3,3,1^m) has gonality m+3, except at m=2, where it has gonality 4.
2. (a,2,1^(b-2)), a,b>=3, has gonality max(a,b).
The first is the accepted equal-top-row formula (or the complete rectangular-tail theorem). The second is the accepted one-cell-interior theorem. Single rows/columns, two-row boards, pure hooks, and rectangles have their standard exact formulas already established in the project.

## 1. The easy case C>=4

The half-order lower bound gives

    mfgon=N-C <= N-4 <= 2g-3.

Thus only C<=3 needs classification. Single rows and columns are complete graphs with mfgon=g and can be set aside. The single-vertex board likewise has both invariants one. Hence assume a,b>=2.

## 2. Classification when lambda_2=3

Since C>=lambda_2, we first have lambda_2<=3. If lambda_2=3 and a>3, its row-two contribution is at least 3+1=4, impossible. Therefore a=3.

Let r be the number of length-three rows. We have r>=2. Since mu_2<=C<=3, at most three rows have length at least two. A length-two row would contribute at least 2+r>=4 to C0, so no such row exists. The board is (3^r,1^m), with r=2 or 3.

If r=3 and m>0, a length-one row contributes 1+3=4, impossible. Thus r=3 gives only the 3-by-3 rectangle, where mfgon=g=6.

If r=2, the board is (3,3,1^m). Here C0=3 and the first-row term is 3. The first-column term b=m+2 is eligible exactly when 3>=m+1, that is m<=2. Consequently C=4 only at m=2; otherwise C=3. The assumption C<=3 excludes m=2. For all remaining m, the accepted ordinary formula gives

    g=m+3=N-3=mfgon.

The exceptional m=2 board also has mfgon=g=4, but was already covered by C>=4.

## 3. Classification when lambda_2=2

Put t=mu_2. Since 2<=t<=C<=3, either t=2 or t=3.

If t=3, a length-one row would contribute 1+t=4, impossible. Thus the board is (a,2,2). Its transpose is (3,3,1^(a-2)), covered by the preceding exact formula. In particular mfgon=g. The value a=4 corresponds to the excluded C=4 exception, but also has equality of the two gonalities.

If t=2, the board is (a,2,1^m), with b=m+2. If a=2 or b=2, transpose if necessary to a two-row board (A,2). For A=2 this is the 2-by-2 rectangle, with both gonalities two. For A>=3, omit the second row and the third column. Their union has three cells, and the missing-intersection construction gives a positive-rank binary divisor of degree (A+2)-3=A-1. The first-row clique gives the matching ordinary lower bound. Hence again mfgon=g.

It remains that a,b>=3. The one-cell-interior theorem gives

    g=max(a,b).

The missing-intersection value C0 is three. The first row is eligible only when a=3, and the first column only when b=3; these eligible terms are also three. Therefore C=3 and

    mfgon=a+b-3 <= 2max(a,b)-3=2g-3.

This includes the boundary a=b=3, where both invariants are three, and a=3 or b=3, where both invariants are the larger arm length.

## 4. Classification when lambda_2=1

The board is a pure hook (a,1^(b-1)). Its ordinary and multiplicity-free gonalities are both max(a,b)-1. For example, if a>=b, the first-column complement is eligible and has degree a-1, matching the ordinary clique lower bound. This closes every case with C<=3.

Combining all cases proves the stated bound. The complete-graph and balanced hook-square examples prove attainment for every g=k.

## 5. Exact prefix lower bound in O(number of rows)

The same inputs give a useful certificate for the existing multiplicity-free CLI. Put

    P_i=sum_{j=1}^i lambda_j,
    T_i=sum_{j=i+1}^b lambda_j=N-P_i.

For fixed row i, the prefix lower bound is nondecreasing in x on occupied cells, so it suffices to take x=lambda_i. Then

    R_i=P_i-i,
    K_(lambda_i)
      =sum_{x=1}^{lambda_i}(mu_x-1)
      =(i-1)lambda_i + T_i
      =(i-1)lambda_i + N-P_i.

Important indexing convention: T_i is the STRICT suffix after row i. If a suffix is defined to include row i, the coefficient of lambda_i is i-2 instead.

Thus the exact maximum of the source's prefix lower bounds is

    L_prefix=max_i min(P_i-i, (i-1)lambda_i+N-P_i),

computed with one total-sum pass and one prefix pass. Combining with the direct clique bounds gives

    L=max(a-1,b-1,L_prefix),

and L>=floor(N/2). For the single-vertex board set L=1.

The multiplicity-free CLI already returns an explicit binary positive-rank divisor. Since its degree is mfgon<=max(g,2g-3)<2g for every g>=1, this is a strict factor-two approximation to ordinary gonality, with no expansion of the board needed to compute its degree. The maximum admissible zero-set formula and this lower-bound certificate both use O(b) arithmetic operations; listing actual divisor or zero coordinates has its unavoidable output cost.


## Review status

The parent and delegated reconstructions independently accept within persistent Agent 20. Separate persistent review remains pending. This extension adds no original-problem count.
