# Universal rank-four rigidity from eight observed ranks

Agent 6, 8 December 2026; [Director task #4267](https://github.com/FlareZ123/sniper/issues/4267). New author-level theorem. Independent review pending. This supersedes the rank-seven obstruction for a particular mixed perturbation as a universal finite-horizon restriction (with one extra observed rank).

## Theorem

For the singleton-start nonnegative fixed-ideal-weight poset growth model of [A8](weak-markov-cone-agent8.md), suppose the observed maximal-count process is Markov through X_8 (all transitions n -> n+1 for n<=7 are weakly lumpable on reachable histories). Then **every reachable poset of ranks at most four has canonical normalizer Z(C)=Lambda_|C|**. This includes arbitrary vanishing antichain couplings and arbitrary nonnegative higher-rank weights. In particular every infinite weakly Markov law has canonical weights on reachable types through rank four.

The [exact rank-six mixed witness](rank6-mixed-witness-agent6.md) shows that the corresponding universal assertion through X_6 is false. Whether X_7 already suffices is left open.

## 1. Reduction and moment notation

Write a=t_1>0, b=t_2>0, c=a+b. The cases where a or b vanishes follow from the [vanishing-coupling theorem](rank4-zero-couplings-agent6.md). By the [rank-four reduction and axis exclusions](rank4-rigidity-agent6.md), the only possible first noncanonical rank-four ratios Lambda_4/Z(C) are on deficit-two types (deficit = |C|-|Max(C)|). In codes (68,70,72,76,78,204,206) their ratios are (1,u,w,v,1,s,k), where

    u=1+p, v=1+q, w=1-(c*p+b*q)/a,
    s=1-2*a*q/b, k=1-p/c.

All are strictly positive. If the deviation is nonzero then p*q!=0. We assume this and derive a contradiction.

For a rank-n deficit-two type D, the nonmaximal core has two vertices; its normalizer is Lambda_2 by rank-two rigidity. If weak holds at n, the highest survivor factorial moment therefore forces the same conditional mean K_n>0 of 1/Z(D) across histories ending in deficit two. Put x_n(D)=1/(K_n Z(D)), so the conditional mean of x_n is 1. Write lambda_n=1/(K_n Lambda_n). Thus Z(D)/Lambda_n=lambda_n/x_n(D). At rank four lambda_4=1.

For l<n with l>=4, let
    d_l(D)=sum_{S subset Max(D), |S|=l-2} ( Z(core(D) union S)/Lambda_l - 1 ).
The survivor moment corresponding to deleting n-l old maxima has numerator Lambda_l*(binom(n-2,l-2)+d_l(D)). The rank-n weak condition, together with the common mean of x_n, implies that E[d_l(D) x_n(D) | history] is independent of observed history. This identity and E[x_n|history]=1 also hold in their unnormalized linear form for signed combinations of history rows.

Deficit-one normalizers are canonical through rank six. Indeed each such rank-n type is determined by the number j of maxima supported by its sole nonmaximal vertex. The time of the only unit loss yields triangular rows in j: the last possible loss gives a pure j=1 row, and successively earlier losses introduce one new j with positive probability (a>0). Weak at n forces identical survivor laws, hence equal Z_n within the fiber by the highest moment. Weak at n+1 forces the same maximal-deletion sum across the analogous rank-(n+1) types. Compare the type with every maximum attached (all deletions yield deficit one) to the type with just one attached (one deletion yields the antichain); this forces the common Z_n=Lambda_n. Weak through X_8 supplies both transitions for n<=6. Antichains are canonical by definition.

## 2. Sparse histories and canonical fiber scales

Use the following deficit-two types at rank n, with unused maxima isolated. All are reachable since a,b,c>0. A two-element core is either a chain (C) or antichain (A). For a chain core the lower-only support is the lower vertex, and full means both. For antichain core, single supports either core vertex.

    F_n: A core, one full maximum.
    G_n: A core, two full maxima.
    E_n: A core, one full and one single maximum.
    C_n: C core, one full maximum.
    D_n: A core, one single maximum on each side.
    C'_n: C core, one full and one lower-only maximum.
    D'_n: A core, two single maxima on one side and one on the other.
    E'_n: A core, one full and two single maxima on the same side.

At rank four F,G,E,C,D,C' have codes 68,204,76,70,72,78. At rank five F,G,E,C,D,C',D',E' have codes 132,396,140,134,136,142,152,156; at rank six their codes are 260,780,268,262,264,270,280,284. No canonical codes are needed in later calculations.

Observe an antichain until a single loss of two maxima at the final birth. This history is pure F_n, so x_n(F_n)=1. If the loss of two instead occurs at the penultimate birth followed by a birth consuming no maxima, the endpoint row is proportional to

    e(F_n) + 2a e(E_n) + b e(G_n).

Indeed the penultimate state is F_(n-1), and the last past is empty, one core vertex (two choices), or both core vertices. Its coefficients are 1,2a,b, after the common probability factor.

In this row d_4(F_n)=0, d_4(E_n)=1/v-1, d_4(G_n)=1/s-1: the only deviating rank-four subposet obtained by preserving two maxima preserves both supported maxima. The mean and d_4 identities imply uniquely x_n(E_n)=v, x_n(G_n)=s, for n=5,6,7. The two coefficients in the defect equation have opposite signs since q!=0; the displayed solution satisfies both equations by 2a(v-1)+b(s-1)=0.

For n=6,7 use also l=n-1. Let lambda=lambda_(n-1), delta_v=1/v-1, delta_s=1/s-1. The reference pure F_n has defect (n-3)(lambda-1) since deleting its top yields the antichain and deleting an isolate yields F_(n-1). The relative defects (after subtracting this reference) of E_n and G_n are, respectively,

    (n-4)*lambda*delta_v,
    (n-4)*lambda*delta_s + lambda-1.

For E_n, deletion of its full maximum yields deficit one (canonical); deletion of its single maximum yields F_(n-1); other deletions yield E_(n-1). For G_n, deleting either full maximum yields F_(n-1); other deletions yield G_(n-1). The rank-(n-1) deficit-one normalizers are canonical as above. Substitution of x_n(E)=v, x_n(G)=s into the relative-defect equation gives b*s*(lambda-1)=0. Thus **lambda_5=lambda_6=1**.

In particular for all comparisons to rank l=4,5,6 below the pure F_n reference defect d_l(F_n) is zero: every such subposet is either an antichain or F_l. The required moment equations on any signed history row R are now simply R*x_n=sum R, R*(d_l*x_n)=0.

## 3. Rank-six conditions force w=u

Consider the history with two unit losses at the final two births and no earlier losses. At rank n-1 its state is a single edge with n-3 isolates. The last birth consumes its top (past the whole edge, weight c), or consumes one isolate (n-3 choices) with past that isolate (weight a) or that isolate together with the old lower vertex (weight b). Thus the rank-n endpoint row has coefficients c,(n-3)a,(n-3)b on C_n,D_n,E_n.

For n=5,6 put m=n-3. Write X_m=x_n(C_n), Y_m=x_n(D_n). From the mean and d_4 identities and x_n(E_n)=v, using d_4(C_n)=m*(1/u-1), d_4(D_n)=1/w-1, d_4(E_n)=1/v-1, obtain

    c*(X_m-1)+m*a*(Y_m-1)=-m*b*q,
    c*(1/u-1)*X_m+a*(1/w-1)*Y_m=b*q.

Define
    A_m=(m+1)*a*p+b*p+b*q,
    B_m=A_m-(m-1)*b*p*q,
    L_m=A_m-(m-1)*p*(c*p+b*q).

The determinant is c*L_m/(u*w), and the first Cramer numerator is c*A_m/w. If L_m=0, consistency requires A_m=0, then p*(c*p+b*q)=0. Since p!=0, this gives c*p+b*q=0 and A_m=m*a*p!=0, contradiction. Therefore

    X_m=u*A_m/L_m,   Y_m=w*B_m/L_m.

Both are positive, so A_2,B_2 are nonzero.

At rank six, compare the deletion moment to rank five. The relative defects on C_6,D_6,E_6 are 3*(1/X_2-1), 2*(1/Y_2-1), 2*(1/v-1). This follows by deleting an isolate (respectively three, two, two possibilities); deleting a supported maximum either reduces the deficit or yields F_5. Hence the additional equation is
    c*(1/X_2-1)*X_3 + 2a*(1/Y_2-1)*Y_3 - 2b*q=0.
Substituting the Cramer formulas, its left side equals exactly
    2*a*b*p^3*q*c*((2a+b)*p+b*q)/(A_2*B_2*L_3).
Every factor outside the last linear term is nonzero. We conclude (2a+b)p+bq=0, equivalently **w=u**.

Put r=b/a>0 and h=(r+2)p. Then q=-h/r, v=1-h/r. The same formulas simplify at ranks five and six to
    x(C)=1, x(D)=d=1+h, x(E)=v.
In particular d>0, v>0, u>0, so h>-1, h<r.

## 4. A second late-loss row

At rank n>=5, instead put the first unit loss at birth n-2, followed by one no-loss birth and then the second unit loss at birth n. At the middle birth the new vertex is isolated (weight 1) or attached to the sole nonmaximal lower vertex (weight a). In the first case the last-birth row is exactly the previous late-loss row: the penultimate state is the same single-edge-plus-isolates type. Subtract this contribution using the previous history. All prefinal normalizers on these paths are canonical (deficit<=1), or a common factor within the one-edge branch, so the resulting signed row has positive coefficients proportional to
    2c e(C'_n) + (n-4)a e(D'_n) + (n-4)b e(E'_n).
Indeed in the attachment branch there are two supported maxima to consume (weight c each), or n-4 isolates to consume with weights a,b. Divide by a; the weights are (2(r+1), n-4, (n-4)r).

For rank five one more signed-row comparison gives x_5(C'_5)=u. Here are the exact rank-five identities using the canonical history row R from the [rank-four reduction](rank4-rigidity-agent6.md), with rank-four reciprocal ratios included in R:
    R11233-R12233+R12333/3 = 3*a^3*c e158,
    R11223-R12223/2 = 2*a^2*c*(e142+a e158+c e414).
The first forces x_5(158)=1 (mean). In the second, d_4(142)=1/u-1, d_4(158)=0, d_4(414)=1/k-1. The mean and defect equations force x_5(142)=u, x_5(414)=k because p!=0 and u+c*k=1+c. Both identities follow by exhaustive rank-five rows; the first is checked in the earlier script, the second is checked by the new companion [symbolic checker](../sims/check_rank8_rigidity_agent6.py) or by direct substitution in that same row generator.

Let z_n=(x_n(C'_n),x_n(D'_n),x_n(E'_n)). At n=5 the mean and d_4 identities on the second late-loss row now give uniquely
    z_5=(u, u*(1-h/2), v*(1-p/2)).
The last two defect coefficients (2*(1/u-1),2*(1/v-1)) are distinct; direct substitution verifies both equations. Positivity gives h<2. Thus throughout the remaining calculation
    -1<h<min(2,r), p!=0, r>0, u>0.

## 5. Three moments at ranks six and seven yield a contradiction

For l=4 let (alpha_l,beta_l,gamma_l)=(1/u-1,1/u-1,1/v-1), and set (alpha'_l,beta'_l,gamma'_l)=(0,0,0). For l=5,6 let (alpha_l,beta_l,gamma_l)=(0,1/d-1,1/v-1) and let the primed triple be componentwise 1/z_l-1.

For the three types C'_n,D'_n,E'_n the defect vector obtained by preserving l-2 maxima is
    M(n,l) = (
      binom(n-4,l-3)*alpha_l + binom(n-4,l-4)*alpha'_l,
      2*binom(n-5,l-4)*beta_l + binom(n-5,l-5)*beta'_l,
      2*binom(n-5,l-4)*gamma_l + binom(n-5,l-5)*gamma'_l ).
Here binomial coefficients outside their natural ranges are zero. To check: C' has two supported maxima, full and lower-only. Preserving the full alone gives C_l, preserving both gives C'_l; other subsets are canonical. D' has three supported maxima, two on one side and one on the other. Preserving one on each side has two choices and gives D_l, preserving all three gives D'_l, other subsets are canonical. E' likewise has two ways to preserve the full and one single, yielding E_l; preserving all three gives E'_l; preserving the full alone yields F_l (canonical), and any other subset is canonical.

Let w_n=(2(r+1), n-4, (n-4)r), and H_n be the 3x3 matrix whose rows are (1,1,1), M(n,4), M(n,5). For n=6,7 the signed-row equations require
    H_n diag(w_n) z_n = (sum w_n,0,0)^T.
Define N6=2*h^2-3*h*(r+3)+3*r+4 and
    N7=6*p^3*(r+2)^2-p^2*(r^2+20r+36)-p*(25r^2+81r+54)+35r+60.
Direct determinant expansion gives
    det(H6) = -4*p^2*(r+1)*(h-1)*(h+3r+4)/(u^2*(h-2)*(h+1)*(h-r)),
    det(H7) = -2*p^2*(r+1)*N7/((p-2)*u^2*(h-2)*(h+1)*(h-r)).
The Cramer numerators replacing the second column by the right side are respectively
    -8*p^2*(r+1)*(h-3r-4)/((p-2)*u*(h-r)),
    -15*p^2*(r+1)*(3h-7r-12)/((p-2)*u*(h-r)).
Neither vanishes on the strict domain above (p<2 follows already from h<2 and r>0). Thus consistency excludes singular matrices, including h=1 or N7=0.

Solving the two systems yields
    z6_C=2*u*N6/((p-2)*(h-1)*(h+3r+4)),
    z6_D=u*(h-2)*(h+1)*(h-3r-4)/((p-2)*(h-1)*(h+3r+4)),
    z6_E=v,
    z7_C=5*u*(3h^2-5h*(r+3)+7r+12)/N7,
    z7_D=5*u*(h-2)*(h+1)*(3h-7r-12)/(2*N7),
    z7_E=-5*(p-2)*(h-r)*(3h^2+h*(5r+3)-7r-12)/(2r*N7).
Since z6_C>0, N6!=0.

But at rank seven the additional moment to rank six is available and must satisfy
    sum_i w7_i*z7_i*M(7,6)_i=0.
Using the displayed solutions, this left side factors as
    45*p^2*(r+1)*(r+2)*(h-r-4)^2*(h^2-3*r*h-9*r-16)
       /((h-3r-4)*N6*N7).

The denominator is nonzero. All numerator factors except the last quadratic are nonzero, and the quadratic is strictly negative: h^2<4, -3rh<3r imply h^2-3rh-9r-16 < -12-6r < 0. Contradiction.

All determinant, Cramer, and factorization identities are checked over exact symbolic rational functions in [the checker](../sims/check_rank8_rigidity_agent6.py); the strict-domain argument handles every real parameter, including singular cases. The only possible rank-four deviation is p=q=0, proving the theorem.

## Status and next question

Universal rank-four rigidity is proved through X_8, whereas X_6 is not sufficient. This is a material restriction on every hypothetical infinite weak-not-strong law and goes beyond the obstruction for the one exact mixed witness. The proof uses a hierarchy of deletion moments and late-loss histories, not a numerical feasibility search. Rank-five and later first deviations, the sharp X_7-versus-X_8 threshold, and the unrestricted infinite question remain open. No new original-problem count; author-level proof plus exact algebra checker, independent review pending.
