# Reverse singleton endpoint tie when the tied inner arm is a single cut

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem, using [symmetric transfer](two-source-single-edge-outer-agent74.md) blob 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7 and [A53 hull bound](zero-component-hull-agent53.md) blob 904b4dc726234b65b3e2f00f75b3b9db13713475. Complements [opposite-singleton closure](endpoint-short-inner-agent74.md) blob 40ff6162f2d15618cc1dee47f4a41db956e5ae1d. Same weighted pruning and rank-one boundary reduction; independent review pending, no original 5.3 count.

**Theorem.** For the rank-two four-run weighted path minus^L plus^P minus^Q plus^R, assume S=D<T, L=P=1. The boundary factor is nonzero for every prime-power field and arbitrary Q,R and positive integral masses. Thus when the tied inner arm is one cut (P=1), either singleton outer arm suffices. Here Q=1 is already covered by reflection of the all-field short-fork theorem, and R=1 by the opposite-singleton closure. Assume Q,R>=2 below.

## 1. Exact paired and competitor factorizations

Write a=a_1, b=b_1<...<b_R<B_1<...<B_Q=B, v_j=b_j-b, v=v_R, S=A_1=D=a+b, T=sum B_j>S, E=T-S, M=S+B+c, c>0. Let x=q^(1/M). In the symmetric transfer set

    U=L0/F_L(x^a)=-x^S(1-x^(M-b))/(1-x^S),
    N=H/[x^S(1-x^(2M)) F_L(x^a)].

Then

    N=(R0/x^S)[U/(1-x^(2M))-1/(1-x^(M-a))]
       -(U/x^S)J_R
       -sum_j W'_j F_R(x^b_j) x^v_j/(1-x^(S+v_j)).

For C_j=M-b_j, the paired middle/last terms have common numerator

    (1-x^(C_j+v_j))(1-x^(S+v_j))
      -x^v_j(1-x^S)(1-x^C_j)
      =(1-x^v_j)(1-x^(M+a)),

since C_j+S+v_j=M+a. The j=1 term vanishes. For j>1, the W'_j factor (1-x^(-v_j))^(-1) cancels (1-x^v_j), leaving -x^v_j times W'^*_j, the weight of the list b_2,...,b_R. Now multiply N by (1-x^S)/(1-x^(M+a)). The remaining first bracket transforms by the exact identity

    (1-x^S)/(1-x^(M+a)) *
      [1/(1-x^(M-a))-U/(1-x^(2M))]
       = (1-x^(M+b))/[(1-x^(M-a))(1-x^(2M))].

Indeed the numerator after clearing the other denominators is
(1-X)(1-XCD)+X(1-C)(1-D)=(1-XC)(1-XD)
with X=x^S, C=x^(M-b), D=x^(M-a). This also cancels the b_1 denominator in R0. Thus the exact normalized expression N' is

    N' = (-1)^(Q+1) x^E /
             [(1-x^(M-a))(1-x^(2M)) P_B prod_(j>1)(1-x^(M+b_j))]
       -sum_(j>1) W'^*_j x^v_j F_R(x^b_j) /
             [(1-x^(M-b_j))(1-x^(S+v_j))],                 (1)

where P_B=prod_k(1-x^B_k). All removed factors are nonzero and the rational functions have integral convergent series at x=0 in the p-adic embedding. In the first sum each W'^*_j has nonnegative order, with W'^*_2 constant 1.

## 2. First tie and its full correction window

Let g=v_2>0. The least degree of the first term in (1) is E with unit coefficient, and that of the last sum is g with coefficient -1. Thus E=g is necessary for a zero, with no restriction on the other gaps in advance.

Now T=S+g>2b_R (Q>=2 and each B_k>b_R). Since b_R>=b+g>g, this forces b_R<S. In particular every v_j<S. All reciprocal denominator corrections of the second term start strictly beyond S: M-b_j>S, M-B+b_j>S, S+v_j>S. The first term's nonconstant corrections start at B_1 or later, because M-a=B+c+b>B, and B_1>b_R>v. Using sum_(j>1) W'^*_j x^v_j=sum_(j>1) x^v_j, (1) becomes

    N' = (-1)^(Q+1) x^g -sum_(j>1) x^v_j + O(x^(v+1)).

For odd Q the x^g terms cancel exactly, leaving a unit at v_3 if R>=3. For even Q the coefficient -2 is a unit at odd p. The only other cases are R=2 and binary even Q.

## 3. R=2 and long binary arms

If R=2, T>=2B_1 and T=S+g<S+B_1 imply B_1<S. In (1), the paired term with j=2 (whose W'^* is 1) has no correction through B_1, whereas the first term's first correction is exactly +x^B_1 times its signed leading coefficient. Hence

    x^(-g) N'=-1+(-1)^(Q+1)(1+x^B_1)+O(x^(B_1+1)).

For odd Q the first nonzero coefficient is a unit. For even Q, a hypothetical zero in q=2^f forces M=f B_1 by comparing v_2(2) with v_2(x^B_1). Let d=B_1 in this case. Since Q B_1<T=S+g<2M=2fd, Q<=2f-1; the pruned internal count I=Q+3<=4f contradicts A53.

For R>=3 and even Q, the critical binary zero requires d=v_3-g>0 and M=fd. Exact x^d=2 carries in the correction-free window force v_j=g+(j-2)d for 2<=j<=R: after combining two equal lowest terms, the next gap must equal the carried exponent, or its smaller exponent or the carry itself is a unique lowest unit. The same induction as in the opposite-singleton proof applies, since all gaps are <=v and all omitted coefficients integral of higher degree. Consequently (R-2)d<v<B_1<M, so R<=f+1, and Qd<QB_1<T<2M gives Q<=2f-1. Thus I=R+Q+1<=3f+1<=4f, again impossible. This completes the all-field result.

## 4. General P=1 reduction (for further work)

For both outer arms long retain u_i=a_i-a, v_j=b_j-b, C_j=M-b_j and the same S=D=A_1. Before dividing by F_L (which is no longer a singleton), the normalized H/(x^S(1-x^(2M))) admits the exact form

    (-1)^(Q+1) x^E J / [P_B prod_j(1-x^(M+b_j))]
    +sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) F_R(x^b_j) /
      [(1-x^S)(1-x^C_j)(1-x^(S+u_i+v_j))(1-x^(M-S+a_i))],
    J=J_L-L0/(1-x^(2M)).

This follows from the same partial fraction decomposition of -L0/x^S and the same paired numerator, with U=x^(u_i+v_j). In particular the pair i=j=1 vanishes identically; omitting denominator corrections and F_R gives the exact polynomial 1-C_U C_V by the nonnegative moment identities. This two-variable reduction is not a claimed noncancellation proof for arbitrary L,R. The first gap can have multiplicity two, and successive cross-sums can create new carries; those cases need additional control.

## 5. Formal evidence

[Lean certificate](../sims/ForestReverseSingleton74.lean) blob adecaf7a800f8b43f5d4ae5a1cf2b4d8ec68466d, local Lean 4.36.0-rc2 b35cb10, six named declarations kernel PASS with standard axioms only. Both paired and competitor numerator identities are checked over Int, the strict correction windows and combined binary arm count over Nat. The p-adic arguments, analytic transfer and hull theorem remain analytic dependencies. No computational experiment is a proof premise. The remaining reverse singleton with P>=2, general both-long outer arms, and other residual ties remain open.
