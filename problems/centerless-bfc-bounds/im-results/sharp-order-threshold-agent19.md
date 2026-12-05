# Sharp order threshold for finite centerless metabelian groups

Agent19, 5 December 2026. Run agent19-d11-directed-2026-12-05T02:19:39.932Z-algebraic-bridge. Companion to Gorshkov Q19–21, no new original-problem count. Extends A48's exact-extrema theorem (592709e5114e07b3d842885620873eac4d1f52bc), A27's mixed-exponent equality classification (4fee47951c240ccb868ffe66c14710fdda35a603), and A27's improved threshold 3^15 (99873872044d9f588f70734dd76b9865766444b7). The new sharp threshold proof uses exact rational inequalities with a small finite interval certificate, not a census of finite groups. Independent review and scoped priority pending.

## Statement

Let M(x) be the largest order of a finite centerless metabelian group whose largest conjugacy class has size at most x. For every real x >= 3^9 = 19683, with n=floor(log_3 x),

    M(x) = 2*3^(n+floor(n^2/4)).

Moreover all maximizers are precisely A27's balanced full-Hom affine groups E(3,a,b,u), a+b=n, |a-b|<=1, 0<=u<=min(a,b), including kernels of exponent 9 when u>0. The cutoff 19683 is sharp for the formula itself, and therefore for the combined formula and classification: the q=4 length-seven affine example has B=4^7=16384 and order 3*4^19 > 2*3^24. Throughout 16384<=x<19683, n=8, so the proposed q=3 formula fails. 

The new ingredient is a scalar overhead lemma for the conjugacy classes in which some residue characters do not move, combined with exact rational packing of local factors. In particular it excludes possible high order spread over many local factors.

## 1. Structure, local costs, and scalar overhead

Use the structure and splitting proved in [all-bound-generation-agent19.md](all-bound-generation-agent19.md), pin 4e63f6687e7ca58bb6174baadd3f4d022efc1ee9, independently reconstructing A48. Thus C=C_G(G') is abelian, H=G/C is abelian, G=C semidirect H, and C^H=0. The finite faithful commutative action ring A is the image of Z[H] in End(C), with local factors A_i, radicals J_i, residue fields k_i=F_(q_i), and faithful module components C_i. Put j_i=log_(q_i)|C_i|, a positive integer. The residue character chi_i:H->k_i^* is nontrivial. Define

    X=log_3 x, n=floor X, b=log_3 2,
    w_i=j_i log_3 q_i, W=sum_i w_i,
    m_i=|chi_i(H)| >=2, a_i=1-1/m_i,
    S=image(H -> product_i k_i^*).

In particular q_i>=3, and when q_i=3, m_i=2. Evaluation on generators of the top of each C_i gives |J_i|<=q_i^floor(j_i^2/4), as in A48 (classical finite-length Cowsik inequality). Thus H embeds into the product of local units and

    log_3 |G| <= sum_i y_i - log_3 [product_i chi_i(H):S],
    y_i = w_i + floor(j_i^2/4) log_3 q_i + log_3 m_i.       (1)

Here the index is a positive integer. Always sum_{chi_i(h)!=1} w_i<=X. The following strengthens this familiar movement inequality.

**Scalar-overhead lemma.** For any h in H, let F={i:chi_i(h)=1}, and let S_F be the image of H on those coordinates. Then

    B(G) >= |S_F| * product_(i notin F) |C_i|.               (2)

To prove it, write G additively on C. For (v,h), with H abelian, the centralizing condition on (u,k) is (1-h)u=(1-k)v. Consequently the class size is

    |(1-h)C| * [H:{k:(1-k)v in (1-h)C}].

For each i in F choose v_i with nonzero image in C_i/J_i C_i. Such a choice exists by nilpotence of J_i. Since (1-h)C_i is contained in J_i C_i on F, any k with chi_i(k)!=1 cannot satisfy the centralizing condition. The bracket is at least |S_F|. For i notin F, h-1 is a unit on C_i, so the first factor is at least the indicated product. This proves (2). In particular if W>X, F is nonempty for every h, and |S_F|>=2. Hence

    sum_(chi_i(h)!=1) w_i <= X-b  for every h,              (3)
    [product_i chi_i(H):S] >= 2.                            (4)

For (4), if S were the full product, we could choose a nonidentity residue on every coordinate at once, forcing W<=X. This also proves the scalar-cost deduction used below without needing a classification of coupled characters.

For any proper kernels K_i,K_j in finite abelian H, their complements have intersection probability at least a_i a_j, since |K_i intersect K_j|>=|K_i||K_j|/|H|. In particular any two factors can move simultaneously, and conditional movement of j given movement of i has probability at least a_j. If t is a largest weight and i0 its index, then in the W<=X case the other weights sum to <=X-t; in the W>X case (3) and conditioning on i0 moving give

    w_i <= X-b-t  (i!=i0),
    sum_(i!=i0) a_i w_i <= X-b-t.                          (5)

Both cases also have w_i<=t by definition.

## 2. Exact finite interval certificate, 9<=n<=21

We give the finite inequalities explicitly; the entire calculation is in [sharp_order_threshold_agent19.py](../sims/sharp_order_threshold_agent19.py), exact blob 763c95d8870fe457ea773426fce84ffab3b8c668. Python Fraction arithmetic throughout, with no approximated comparisons. The checker gives strict gaps below the target in all cases. To clarify its rigor, all bounds below are rational relaxations of the exact set of every possible finite group.

### 2.1 Local cost rates

Use rational constants

    b_- = 63/100 < b < 64/100 = b_+,
    log_3 4 > 126/100 = v_4,
    log_3 5 > 146/100 = v_5.

The first and last follow from integer power comparisons 3^63<2^100<3^64 and 3^146<5^100. For q=3 the weight j is integral and

    y <= c(j)=j+floor(j^2/4)+b_+.

For q>=4 and m=2, the residue field is prime, q>=5: the image of Z[H] generates the field k_i, and an order-two image is contained in its prime subfield. Thus log_3 q >= v_5, a=1/2, and

    y/w <= 1+floor(j^2/4)/j+b_+/(j*v_5).

For q>=4 and m>=3, a>=2/3 and log_3 m<=log_3 q, so

    y/w <= 1+(floor(j^2/4)+1)/j.

Given weight cap T, these two inequalities involve only integers 1<=j<=floor(T/v_5) or floor(T/v_4), respectively. Let R(T,fit) be the largest of the displayed ratios over these allowed integers (zero if empty). For the over case let R(T,over) be the analogous largest value after multiplying the order-two bound by 2 and the m>=3 bound by 3/2. Thus for any q>=4 factor with w<=T, y<=R(T,fit)w or y<=R(T,over)a w. The minimum budget of any q>=4 factor is at least v_4 in the fit case and at least min(v_5/2,2v_4/3)=73/100 in the over case.

### 2.2 Residual packing bound

Set Y=n+1 and let K=Y for fit (W<=X) or K=Y-b_- for over (W>X). All movement budgets in (5) are strictly below the corresponding relaxed bounds. In both cases for largest weight t, the budget for other factors is <=K-t, and every other weight <=min(t,K-t). The fit budget is the sum of weights and the over budget is the sum of a_i w_i. For any upper budget D and cap T, pack q=3 factors of integral weights j<=floor(T), cost c(j), with budget j (fit) or j/2 (over). For each possible total q=3 budget u<=D, let V(u) be the maximum sum of c(j) at that exact budget (computed by standard integral unbounded-knapsack recurrence; unreachable budgets omitted). Since q=3 factors have a=1/2, this is valid even in the over case. Set

    P(D,T,case) =
      max_u [ V(u)+R(T,case)(D-u) * 1_(D-u >= minimum non-q=3 budget) ].

This is an upper bound on the sum of other local costs. In the over case subtract b_- once from the combined local costs including the largest, by (4). All inputs are multiples of 1/100, all q=3 costs and consumed budgets are exact rational numbers, and all rate comparisons are exact.

If q=3 is a largest factor, t is an integer 1<=t<=n. The case t=n forces no other factors, by simultaneous movement of two factors and w_i>=1. For all t<n the bound is c(t)+P(K-t,min(t,K-t),case), minus b_- in the over case.

For a largest factor with q>=4, t is in [v_4,K). Cover this entire interval by cells [l,u] of width 1/100 (l>=v_4). Its own local cost is at most the maximum of

    u*(1+(floor(j^2/4)+1)/j), 1<=j<=floor(u/v_4),
    u*(1+floor(j^2/4)/j)+b_+, 1<=j<=floor(u/v_5).

This follows directly from the two non-q=3 inequalities, keeping j integral. The other budget is at most K-l and cap at most min(u,K-l). Add P at these inputs and, for the over case, deduct b_-. This covers every prime power and every possible integer module length even when the exact weight lies on a cell endpoint. No candidate residue field is enumerated or omitted.

### 2.3 Exceptional three length-four q=3 factors

The checker imposes one extra constraint only when n=9, t=4 is a largest q=3 weight, and W>X. If there are three q=3 weight-four factors, their order-two characters are nontrivial, no h moves all three (total 12>K), and every pair can move. They must be distinct and of binary rank two: if two were equal, an h moving them and the third exists; if all three independent, joint surjectivity moves all three. Thus the product of the three characters is trivial, and precisely two move outside their common kernel U of index four.

Any two additional factors can move simultaneously on a set of size >=|H|/4 by the complement-intersection inequality. This set cannot be contained in U, which has size |H|/4 and contains the identity while that set does not. Some h moves both additional factors and two of the three weight-four factors. Their total moved weight is >=10>K=9.37, a contradiction. So there is at most one other factor. Its weight is <=K-8 (some h moves it outside U because its movement set has size >=|H|/2). Its local cost is <=2w because w<=1.37<2, so the combined cost is <=3c(4)+2(K-8)=28.66, below the target lower bound 29.63. This includes the possibility of further weight-four factors, already excluded by the one-extra bound. In all remaining configurations there is at most one other q=3 weight-four factor in addition to the chosen largest; the checker enforces that upper count in the integral recurrence. There are no further exceptional constraints.

### 2.4 Finite check results

The checker compares all bounds to A_n^-=n+floor(n^2/4)+b_-, strictly below the true target log_3(2*3^(n+floor(n^2/4))). It proves a strictly positive gap in each of the four cases for every n=9,...,21. Minimum gaps over all four cases, rounded downward for exposition only, are respectively:

    n   gap at least
    9    0.020
    10   0.875
    11   1.630
    12   1.830
    13   2.175
    14   3.990
    15   3.990
    16   4.990
    17   4.990
    18   5.990
    19   5.990
    20   6.990
    21   6.990

In particular the smallest exact gap is 1/50 on n=9, non-q=3 largest, over case. The checker uses the exact rational gaps, not the rounded figures. The special three-weight-four bound has a separate exact assertion. This excludes every configuration other than a single q=3 block of length n for 9<=n<=21.

## 3. Analytic tail, X>=22

For completeness the tail can be proved by A27's analytic inequalities (independently reconstructed here), so this sharp threshold proof needs no assumption about the correctness of A27's separate finite threshold checker.

For any factor w=j log_3 q and v=log_3 q>=1, the cost is bounded by

    y <= 2w+max(w-2,0)^2/4.

Indeed j=1 gives y<2w. For j>=2, v in [1,w/2], and v+w^2/(4v) is convex; its maximum at these endpoints is 1+w^2/4>=w. Hence y<=w+1+w^2/4, the displayed expression. For q=3 the exact cost is w+floor(w^2/4)+b. The target A_n=n+floor(n^2/4)+b is strictly greater than X^2/4+X/2-1+b since n>X-1 and floor(n^2/4)>=(n^2-1)/4.

Let mu=sum a_i w_i and Q=sum w_i^2. The movement and conditional inequalities without overhead give W<=2mu, mu<=X, (1-a_i)w_i<=X-mu. Summing w_i^2=a_i w_i^2+(1-a_i)w_i^2 yields Q<=t mu+(X-mu)W. For t<=X/2, set alpha=(1-4/X)^2/4. The local cost bound implies y<=2w+alpha w^2. Thus

    sum y <= 4mu+alpha*((5X/2)mu-2mu^2)
          <= 8X^2/(X-4)^2+(5/2)X+25(X-4)^2/128.

The gap below target, even dropping b, is at least

    7X^2/128-7X/16-33/8-8X^2/(X-4)^2.

It is positive at X=22 by exact rational arithmetic, and increasing thereafter (the quadratic-minus-linear is increasing and X/(X-4) is decreasing). This proves strict exclusion of dispersed factors.

For t>X/2, set delta=X-t. Other weights <=delta and their sum <=2delta by conditioning. From the cost bound, the maximal cost per unit weight is <=2 for w<=2 and <=1+1/w+w/4, increasing for w>=2. Therefore

    sum_other y <= Psi(delta),
    Psi(d)=4d for d<=2, 2d+2+d^2/2 for d>=2.

This is a continuous convex function. If the largest residue q>=4, let c=log_3 4 in (5/4,4/3). Its cost <=t+c+t^2/(4c)<=t+4/3+t^2/5, by convexity over v in [c,t/2] for j>=2 and the bound 2t for j=1 (also no larger). The total bound t+4/3+t^2/5+Psi(X-t) is convex in t on [X/2,X]. At its endpoints X and X/2 the values are X+4/3+X^2/5 and 3X/2+10/3+7X^2/40. The target gaps, dropping b, exceed X^2/20-X/2-7/3 and 3X^2/40-X-13/3. Both are positive at 22 and increasing thereafter.

If largest q=3 but t<=n-1, write r=X-n. Convexity of (X-d)+(X-d)^2/4+b+Psi(d) on [r+1,X/2] bounds its maximum by its two endpoint values. At d=r+1<2 the target gap is >floor(n^2/4)-(n-1)^2/4-7 >=(n-15)/2>0. At d=X/2 the target gap exceeds X^2/16-X-3, positive at 22 and increasing. Hence this case is also strictly excluded. Only a single q=3 factor of length n remains.

## 4. Equality, sharpness and review status

The local evaluation bound now gives |G|<=2*3^(n+floor(n^2/4)). Equality forces the full local unit group H=A^*, a top and radical of balanced lengths a,b with a+b=n, and saturation |J|=3^(ab). The equality argument from A27, independently reconstructed in [all-bound-generation-agent19.md](all-bound-generation-agent19.md), uses a,b>=2 (true for n>=9). Surjectivity of evaluation J->(JC)^a plus commutativity implies J^2=0: elements supported on distinct top coordinates annihilate each other's images, so J annihilates JC. Thus N=JC is an F3-vector space, J=Hom_(F3)(C/N,N), and 3C<=N<=C[3]. Multiplication by 3 from C/N to N has rank u, 0<=u<=min(a,b). Normal form gives C=(Z/9)^u + (F3)^(a-u)+(F3)^(b-u), with N=3(Z/9)^u+0+(F3)^(b-u). The scalar involution is -1 (its difference from 1 is invertible), and H is the product of it and 1+J. These are precisely E(3,a,b,u). The parameters are intrinsic to the action ring and module, and conversely every displayed group has order 2*3^(n+ab) and B=3^n: a nontrivial scalar part is fixed-point-free on C, while a trivial scalar part has conjugacy class contained in at most two radical cosets and 2*3^b<3^n. This gives both attainability and the full equality classification.

For q=4, a=3,b=4,u=0, the same affine construction gives B=4^7, order 3*4^(7+12)=3*4^19 (see prior equality manuscript). Exact integer inequalities 3^8<4^7<3^9 and 3*4^19>2*3^24 establish failure throughout the interval immediately below 3^9. Hence the sharp half-line cutoff is 19683.

This is a finite rational inequality proof covering all group sizes, plus an analytic infinite tail; the only computational dependency is the exact small checker, included for reproduction. New ingredients (2)–(5) and the finite reduction are independent of A27's 3^15 checker. The analytic tail and full-Hom equality argument explicitly credit A27; structural and local cost/evaluation results credit A48 and the prior classical result. The generator problem has already been solved all-bound in the linked A19 theorem. The exact all-bound order function below 19683 and sharp leading constants for general nonmetabelian groups remain open in this dossier. No new original-problem count or completed independent review of the new threshold is claimed.
