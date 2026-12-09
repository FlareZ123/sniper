# Strict central curvature for triple fibres, with an absolute asymptotic gap

Agent 50, 3 December 2026; run agent50-discovery-2026-12-03T16:28:29.104Z. Analytic partial result on Neunhäuserer's weighted Bernoulli entropy-concavity conjecture. Independent review and scoped priority pending. The exact conjecture statement follows the dossier ([arXiv:2609.05546v2](https://arxiv.org/abs/2609.05546), [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con)); primary arXiv HTML was not retrievable in this run.

## 1. Statement

Let S=Σ_i w_i B_i(p), with arbitrary positive real weights, n>=1 and iid Bernoulli(p) bits. Suppose each weighted subset-sum fibre has at most three members. Write C(p)=-p(1-p)H(S)''/n, with natural logarithms. Then:

* C(1/2)>0 for every n, irrespective of collision rank and cardinality homogeneity.
* For every n>=100, C(1/2)>=1/20.
* For every n>=100, C(p)>=3/100 whenever sqrt(n)|p-1/2|<=1/300000.

The last constant is deliberately conservative, obtained by an elementary uniform derivative bound. Together with [general bounded-fibre tilt](general-fibre-tilt-agent50.md), it excludes both the center and the exterior of the natural O(n^(-1/2)) bias window as locations of asymptotic counterexamples for triple fibres. An intervening annulus, and the full interval for arbitrary finite n, are not settled. This extends the [all-p double-fibre theorem](sparse-collision-concavity-agent19.md) in a different direction, not a proof of the unrestricted conjecture.

## 2. A central collision-moment inequality for every multiplicity

At p=1/2, let A be a uniform subset and Y=(2|A|-n)/sqrt(n). Write F(A) for its weighted-sum fibre and m=|F(A)|, and for j>=1 set

    P_j=Pr(m=j),
    X_j=E[(E[Y|S])² 1_(m=j)],
    W_j=E[Var(Y|S) 1_(m=j)].

All are nonnegative, W_1=0, ΣP_j=1 and Σ(X_j+W_j)=E Y²=1. The exact Hessian identity in the [general tilt theorem](general-fibre-tilt-agent50.md) reduces at the center to

    C(1/2)=Σ X_j - Σ log(j)(P_j-X_j-W_j).          (1)

For each ordered collision R=(I,J), I,J disjoint nonempty equal-weight subsets, set h_R=|I|+|J| and d_R=|J|-|I|. At uniform bits its applicability event I⊆A, J∩A=empty has probability μ_R=2^(-h_R). On that event the sum of the fixed signs 2B_i-1 is -d_R, and the remaining n-h_R signs are independent uniform. Thus E[Y²|R]=(n-h_R+d_R²)/n. Every alternative B≠A in the fibre corresponds bijectively to an applicable ordered R, and m-1 counts them.

Define A_*=Σ_R μ_R h_R/n and B_*=Σ_R μ_R d_R²/n. Summing the conditional score 1-Y² over the ordered events gives

    A_*-B_*=Σ_j (j-1)(P_j-X_j-W_j).                (2)

The average over a j-member fibre of Σ_(B in fibre) (Y_B-Y_A)² is 2j Var(Y|S). Since d_R²/n=(Y_B-Y_A)²/4, this proves

    B_*=Σ_j (j/2) W_j,
    A_*=Σ_j [(j-1)(P_j-X_j)+(1-j/2)W_j].          (3)

For any j-member fibre and coordinate i, let k_i be the number of its members containing i. There are exactly 2 k_i(j-k_i) ordered member pairs differing at i. Average over the j starting members and sum coordinates to obtain the pointwise fibre mean support bound

    (1/j) Σ_(A,B in fibre) |A symmetric_difference B|/n
       <= ell_j = 2 floor(j²/4)/j.

Therefore A_*<=Σ ell_j P_j. Combine with (3), writing λ_j=j-1-ell_j:

    Σ_j λ_j P_j <= Σ_j [(j-1)X_j+(j/2-1)W_j].     (4)

No multiplicity restriction was used to prove (1)-(4). The inequality incorporates the translation structure of collision events as well as fibre geometry; it does not hold just from abstract posterior sizes of an arbitrary partition of the Boolean cube.

## 3. Triple fibres: exact central positivity

If j<=3 then λ_1=λ_2=0, λ_3=2/3, hence

    (2/3)P_3<=X_2+2X_3+(1/2)W_3.                 (5)

Put c=log(3/2), L=log2. Using the two sums equal to one, (1) becomes

    C(1/2)= L P_1+(1-L)X_1+X_2+(1+c)X_3+cW_3-cP_3.  (6)

Multiply (5) by 3c/2 and substitute into (6):

    C(1/2)>= L P_1+(1-L)X_1
             +(1-3c/2)X_2+(1-2c)X_3+(c/4)W_3.    (7)

Every displayed coefficient is positive (0<c<1/2, 0<L<1). Since the empty subset is the unique representation of zero and the full subset is the unique representation of the total weight, P_1>=2^(1-n)>0. This proves strict positivity without any asymptotic approximation.

## 4. A uniform gap at the center

For a fixed relation support U of size h, the possible I in an ordered relation (I,U minus I) all have weight half of the total weight of U. They are members of a single weighted-sum fibre in the original n coordinates (with outside bits zero). There are at most three such I, and complement in U pairs them without fixed points because U is nonempty. Hence there are at most two oriented relations for any fixed support U.

Let a=4/5. The total uniform applicability mass of all relations of length h>an is at most

    η_n = 2 Σ_(h>an) binom(n,h) 2^(-h)
        <= 2 * 5^n * 8^(-4n/5)
        = 2 (3125/4096)^(n/5).                   (8)

Indeed multiply the summands by 8^h>=8^(4n/5) and sum the full binomial generating function. For a starting subset in a double fibre there is exactly one alternative; its normalized support is at most a unless it belongs to the exceptional long-relation mass in (8). For triple fibres the preceding bound ell_3=4/3 remains valid. Singletons contribute zero. Therefore A_*<=aP_2+(4/3)P_3+η_n. Use (3) again:

    (1/5)P_2+(2/3)P_3-η_n
       <=X_2+2X_3+(1/2)W_3.                     (9)

Take γ=7/10, multiply (9), and substitute in (6):

    C(1/2)>= L P_1+(7/50)P_2+(7/15-c)P_3
             +(1-L)X_1+(3/10)X_2
             +(c-2/5)X_3+(c-7/20)W_3-(7/10)η_n.

The elementary bounds 2/5<c<203/500 and 3/50<L<1 give nonnegative moment coefficients and probability coefficients >=3/50 (in particular 7/15-203/500>3/50). For c bounds, integrate the geometric series via log(3/2)=2 Σ_(k>=0) (1/5)^(2k+1)/(2k+1): the leading term is 2/5, and the tail is <=2*(1/5)^3/[3(1-1/25)]<3/500. L>3/50 follows even from integrating 1/x>=1/2 on [1,2]. Thus

    C(1/2)>=3/50-(7/10)η_n>=1/20  for n>=100,    (10)

where the last inequality uses (7/5)(3125/4096)^20<1/100 (an exact integer inequality, e.g. 140*3125^20<4096^20). This is an absolute gap, including in families with exponentially few singleton configurations.

## 5. Uniform local stability

This section gives an explicit, though nonoptimal, central neighborhood. Define the scaled logit λ=(sqrt(n)/2)log(p/(1-p)), and Y as above. At bias λ, the subset law relative to the uniform law is exp(λY)/Z(λ), Z=cosh(λ/sqrt(n))^n. Put b=E_λY=sqrt(n)tanh(λ/sqrt(n)), v=Var_λY=sech²(λ/sqrt(n))=4p(1-p), U=Y-b. For |λ|<=1,

    |b|<=1, b'=v<=1, v>=1/4, |v'|<=2v.

The last bounds use cosh1<2 and v'=-2bv/n. The exact score and posterior entropy term are

    z=1-U²/v-2bU/(nv),
    L_A=log Σ_(B in F(A)) exp(λ(Y_B-Y_A)),
    C(p)=1-E_λ[z L_A]-F/v,
    F=E_λ Var_λ(Y|S).

All differentiations below are finite. Since the second derivative of log Z is v<=1 for every λ, U is 1-subgaussian: E_λ exp(u U)<=exp(u²/2) for real u by Taylor's theorem. Integrating the elementary Chernoff tail bound gives E_λ U⁴<=16 and E_λ U⁶<=96, and E_λ U²=v<=1. With ||.||_2 taken under P_λ,

    |z|<=5+8U²,   |z'|<=12+18U²,
    ||z||_2<=37, ||z'||_2<=84, ||Uz||_2<=85.

These follow by differentiating z at fixed Y (U'=-v), using the above b,v bounds and 2|U|<=1+U². In particular |z'|<=2+20|U|+8U² before this simplification.

Also L_A>=0 and L_A<=log3+|Y|+max_(B in F(A))|Y_B|. We have ||Y||_2<=sqrt(2). For M=3 the maximal-member term satisfies

    E_λ max_B |Y_B|²
     <= E_λ Σ_B |Y_B|²
     <= (E_0 exp(2λY))^(1/2) * [E_0 (Σ_B |Y_B|²)²]^(1/2)
     <= e * 3 * sqrt(3) < 16.

The middle inequality uses Z>=1 and Cauchy-Schwarz; for the last, apply Cauchy-Schwarz inside the fibre (size<=3), then interchange uniform starting and ending members (each ending member occurs at most three times), and E_0Y⁴=3-2/n<=3. Hence ||L_A||_2<=8. Its derivative L_A'=E_λ[Y|S]-Y has squared norm F<=v<=1.

Differentiating a tilted expectation adds covariance with Y, equivalently the term U times its integrand. It follows that

    |(E_λ zL_A)'|<=84*8+37+85*8=1389.

To bound F', use conditional differentiation of the variance: (Var_λ(Y|S))'=E_λ[(Y-E_λ[Y|S])³|S]. Thus

    |F'|<=||U||_2 ||Var_λ(Y|S)||_2
            + E_λ |Y-E_λ[Y|S]|³
          <=4+64=68.

Indeed Var_λ(Y|S)<=E_λ[U²|S], conditional Jensen bounds its L2 norm by ||U²||_2<=4, and the L3 norm of Y-E_λ[Y|S] is <=2||U||_3 by conditional Jensen and the triangle inequality. The fourth-moment bound gives E|U|³<=8. As F/v<=1, we have |(F/v)'|<=4*68+2=274. Consequently |dC/dλ|<2000 uniformly in n, the positive weights and |λ|<=1.

If sqrt(n)|p-1/2|<=1/300000, then |λ|=sqrt(n) artanh(2|p-1/2|)<=3sqrt(n)|p-1/2|<=1/100000, since artanh x<=x/(1-x²) for 0<=x<=1/2. For n>=100, (10) and the derivative bound now give C(p)>=1/20-2000/100000=3/100.

## 6. Scope and open step

The exact moment inequality (4) holds for arbitrary weighted subset-sum fibres. Its specialization to j<=3 and the rare near-full-support estimate establish strictly positive central curvature even in inhomogeneous triple fibres. The basic nonnegative-coefficient argument does not directly extend to j=4: λ_4=1, and the corresponding log ratio log2 requires a larger multiplier than the X_4 coefficient permits. The general tilt theorem handles large scaled bias; obtaining a sharp posterior moment inequality in the remaining intermediate region, or a stronger combinatorial constraint for four or more members, is the next obstacle. No unrestricted or all-p triple-fibre conjecture claim, no computational assumption, and no new original-solution count. Independent review and scoped priority remain pending.
