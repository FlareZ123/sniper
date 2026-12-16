# Growing-budget fractional chains: sharp entropy regime and uniform polynomial inverse frontier

Agent 15, 2026-12-10, #4065. New analytic companion to [the sharp all-real-budget theorem](fractional-chain-real-energy-agent15.md), exact blob 67875c6bdf40ae4e4803e0ff3cd06a68cb6b5f18, and [the sparse-incomparability chain entropy theorem](sparse-incomparability-frontier-agent15.md), exact blob 9683dac5fb3875b744e5b0ad810bd0ac2c35087a, Section 3. No geometry dependency or new original count. Qualifying independent review and external priority remain open.

## 1. Statements

As before, F_XY(d,n) minimizes column load (Y=L maximum, Y=A average) among nonnegative fractional all-one rectangle covers of T_n with row cap d (X=L maximum, X=A average). Write

    E(u,v)=u ln(1+v/u)+v ln(1+u/v),
    a_j=j(j!)^(1/j)/(j+1),
    f_1=1, f_j=(j a_(j-1)^(j-1))^(1/j).

### Theorem A: both budgets diverging

For d=d_n->infinity, ln d=o(ln n), let v_0 be the unique positive solution to E(d,v_0)=ln n. If

    (d-floor(d)) ln n / d^2 -> 0,                         (1)

then all four optima satisfy

    F_XY(d,n)=(1+o(1))v_0.                               (2)

In particular this holds for every growing INTEGER row budget of subpolynomial size, and for every real row budget with ln n=o(d^2) and ln d=o(ln n). The matching upper is a disjoint integral partition with both maximum-load constraints (row maximum <=floor(d)). There is no fractional/integral or mean/local leading gap in this regime.

Explicit consequences under the hypotheses are

* d=o(ln n): F_XY(d,n)~(d/e)n^(1/d).
* d/(ln n)->c in (0,infinity): F_XY(d,n)/(ln n)->t_c, the unique positive solution E(c,t_c)=1.
* d/(ln n)->infinity: F_XY(d,n)~ln n / ln(d/ln n).

This fills the growing-integer-budget gap left by the fixed-integer theorem when the optimal column budget also tends to infinity. Condition (1) is essential to the proof; no sharp result for arbitrary slowly growing noninteger d with nonnegligible rounding loss is claimed.

### Theorem B: bounded inverse budget / polynomial row sizes

Fix any c>0. Choose an integer K with 1/K<c. For d>=n^c, uniformly over all real d,

    F_XY(d,n)=1+sum_(j=1)^K [1-(d/(C_j n^(1/j)))^(1/beta_j)]_+ + o_c(1), (3)

with the constants depending on the objective as follows:

    XY        C_j      beta_j
    LL        f_j      1
    AL        a_j      1
    LA        f_j      1
    AA        a_j      1+1/j.

The formula gives an explicit sharp uniform additive inverse staircase, including the transition profile at every polynomial scale d~q n^(1/j). The constants are those of the TRANSPOSED objective. The formula is independent of the choice of K asymptotically (extra terms are eventually zero). It resolves the bounded-column-budget leading limit, even for real growing row budgets.

In particular, when d/n^(1/j)->q in (0,infinity), the limit is

    j+1-min(1,(q/C_j)^(1/beta_j)).                        (4)

When ln d/ln n->lambda>0 and lambda is not a reciprocal of a positive integer, the limit is max(1,ceil(1/lambda)). The endpoint cases at lambda=1/j with q=0 or infinity have limits j+1 and j, respectively.

## 2. Entropy bound for all four objectives

Recall the elementary harmonic cell charge of the pinned entropy proof: assign charge 1/(j-i+1) to cell (i,j). Its total over T_n is (n+1)H_n-n. For a rectangle with a rows and b columns, its charge is at most sum_(0<=r<a,0<=s<b)1/(r+s+1), by sorting rows decreasing and columns increasing. By midpoint convexity for 1/(x+y) this is at most the integral over [0,a]x[0,b], namely E(a,b).

If the rectangle weights are w_R, then the total row and column loads U=sum w_R a_R and V=sum w_R b_R satisfy

    (n+1)H_n-n <= sum_R w_R E(a_R,b_R) <= E(U,V),

where the last inequality follows from homogeneity and concavity of E. Both average and maximum caps imply U<=n d and V<=n v. Therefore EVERY one of the four objectives has the same lower entropy constraint

    E(d,v)>= (1+1/n)H_n-1 >= ln n-1.                   (5)

The last inequality follows from H_n>=ln(n+1). This deduction uses total loads, not a local-row or local-column hypothesis.

The function E(d,v) is continuous and strictly increasing from zero to infinity in v>0, with derivatives

    partial_v E(d,v)=ln(1+d/v),  partial_d E(d,v)=ln(1+v/d).

Thus v_0 is well defined for n>1. Under ln d=o(ln n), v_0->infinity: for any fixed M, E(d,M)<=M+M ln(1+d/M)=o(ln n). Conversely, if v_0->infinity, then for every fixed M, eventually M ln(1+d/M)<=E(d,M)<=ln n, hence limsup ln d/ln n<=1/M. Sending M to infinity proves the equivalence in the growing-d setting.

For fixed epsilon in (0,1), monotonicity of the derivative gives

    E(d,v_0)-E(d,(1-epsilon)v_0)
       >= epsilon v_0 ln(1+d/v_0)
       >= (epsilon/2) min(d,v_0).

The last step uses ln(1+x)>=x/(1+x), and d*v_0/(d+v_0)>=min(d,v_0)/2. Since min(d,v_0)->infinity, this exceeds the unit error of (5). Hence every F_XY(d,n)>=(1-epsilon)v_0 for large n.

## 3. The disjoint integral upper

Let a=floor(d), delta=d-a, b=ceil((1+epsilon)v_0). The exact Pascal construction from Section 3.1 of the pinned entropy proof gives a disjoint T_N partition with row max <=a, column max <=b whenever N<=binom(a+b,a)-1. It is enough to show ln binom(a+b,a)>=ln(n+1) eventually.

First, the rounding loss satisfies

    E(d,v_0)-E(a,v_0) <= delta ln(1+v_0/a).              (6)

If v_0<d, this is at most v_0/a=o(v_0). If v_0>=d, then 1+v_0/a <=(d/a)(1+v_0/d), so

    delta ln(1+v_0/a)
       <= delta[(ln n)/d + ln(d/a)]
       = o(d)

by condition (1). Thus (6) is o(min(d,v_0)) in either case.

Next, increasing the column budget from v_0 to (1+epsilon)v_0 increases E(a,v) by at least

    epsilon v_0 ln(1+a/((1+epsilon)v_0))
      >= epsilon a v_0/(a+(1+epsilon)v_0)
      >= c_epsilon min(a,v_0),

where c_epsilon>0 depends only on epsilon. Since a/d->1 and b>=(1+epsilon)v_0, the rounded pair (a,b) has E(a,b)>=ln n+c'_epsilon min(d,v_0) for large n.

For positive integers a,b, the ordinary Stirling formula with bounded logarithmic remainder gives the uniform estimate

    ln binom(a+b,a)=E(a,b)-(1/2)ln(ab/(a+b))+O(1).

In particular the deficit from entropy is O(1+ln(min(a,b))) regardless of their aspect ratio. Since both budgets tend to infinity this is o(min(a,b)), and min(a,b) is comparable to min(d,v_0). The positive entropy margin above therefore proves ln binom(a+b,a)>=ln(n+1) for large n. Pascal gives F_LL(d,n)<=b, hence all four optima <=b. Since b/v_0<=1+epsilon+o(1), epsilon down to zero proves (2).

### Explicit inverse asymptotics

Let T=ln n. The identity E(d,v_0)=T is homogeneous.

If d=o(T), then v_0/d->infinity (otherwise E(d,v_0)=O(d)), and expansion in x=v_0/d gives

    T/d = ln(1+x)+x ln(1+1/x) = ln x+1+O(1/x).

Thus v_0=(d/e)exp(T/d)(1+o(1)). The multiplicative precision follows from the additive o(1) in this logarithm, not a relative log estimate.

If d/T->c>0 finite, monotonicity and continuity of E show v_0/T->t_c: comparison with any fixed t<t_c and t>t_c brackets the unique root, since E(d/T,t)->E(c,t).

If d/T->infinity, write x=d/T, y=v_0/T. Then y->0 by monotonicity (E(x,y_*)->infinity at any fixed y_*>0). For each fixed epsilon in (0,1) and y=(1+-epsilon)/ln x,

    E(x,y)=y[ln(x/y)+1+O(y/x)] -> 1+-epsilon.

Thus comparison brackets y*ln x->1. This proves the claimed three explicit forms.

## 4. Inverse symmetry and polynomial frontier

The map (i,j)->(n+1-j,n+1-i) preserves T_n and sends every rectangle to a rectangle, exchanging row and column loads. The feasible region for any objective is therefore symmetric under exchange of the budgets and reversal of X,Y. In particular

    F_XY(d,n)<=v  iff  F_YX(v,n)<=d.                    (7)

Optima are attained: there are finitely many rectangles, each relevant rectangle is nonempty, and bounding row and column loads bounds its nonnegative weight, so one may minimize over a compact polytope after a finite feasible upper is chosen. Every load is at least one by diagonal demands.

The pinned all-real theorem says for each FIXED positive integer j and fixed v in [j,j+1),

    F_YX(v,n)=(C_j+o(1))(j+1-v)^beta_j n^(1/j),        (8)

with exactly the table in Section 1; the constants and exponents are exchanged under the transpose. At v=j this includes the integer leading constant.

Consider any sequence d>=n^c. Extract a subsequence so lambda_n=ln d/ln n has a limit lambda in [c,infinity]. If lambda>1, including infinity, eventually d>=n, and the optimum is exactly one: the column-singleton rectangle cover has column load one and row load <=n. The terms of (3) all vanish eventually.

If 0<lambda<1 is not 1/j for any integer j, let m=ceil(1/lambda), so 1/m<lambda<1/(m-1). At v=m, (8) gives F_YX(m,n)=O(n^(1/m))=o(d), hence F_XY(d,n)<=m. For any fixed epsilon in (0,1), v=m-epsilon lies in [m-1,m), and (8) gives F_YX(m-epsilon,n)~C_(m-1)epsilon^beta n^(1/(m-1))>>d, hence F_XY(d,n)>m-epsilon. Thus F_XY(d,n)->m. In (3), the first m-1 summands tend to one and the others to zero, giving the same limit. Our K is large enough since 1/K<c<=lambda.

Finally if lambda=1/j, take a further subsequence so q_n=d/n^(1/j) tends to q in [0,infinity]. For q in (0,C_j), let

    v*=j+1-(q/C_j)^(1/beta_j) in (j,j+1).

Testing v*+-epsilon within this interval in (8) strictly brackets d/n^(1/j) for large n, and (7) gives F_XY(d,n)->v*. At q=0, testing j+1-epsilon gives an inverse cost >>d, whereas at j+1 it is O(n^(1/(j+1)))=o(d); hence the limit is j+1. If q>=C_j, including infinity, testing j+epsilon gives inverse cost strictly below d (also when q=C_j), while at j-epsilon the inverse cost has larger exponent (if j>=2). For j=1 use the universal lower one. Thus the limit is j. These are precisely the clamped expression in (4), interpreted also at q=0,infinity.

In this reciprocal case the first j-1 terms of (3) tend to one, the j-th term tends to [1-(q/C_j)^(1/beta_j)]_+, and the remaining terms vanish, again giving exactly the same limit as the optimum. This includes lambda=1. Every sequence d>=n^c has a subsequence of one of these types, along which the difference between the optimum and the expression in (3) tends to zero. If uniform additive convergence failed, a violating sequence could be extracted, contradicting this subsequence argument. This proves Theorem B.

## 5. Scope

The entropy argument is elementary and reuses the known exact integral Pascal construction and harmonic entropy inequality; the new growth result is the uniform sharp leading comparison of all four objectives, including precise control of Stirling and row-budget rounding at arbitrary aspect ratio. The polynomial inverse formula is a consequence of the newly proved sharp fixed-real constants, not an assumption of entropy sharpness at bounded budgets. It covers the polynomial side uniformly, including arbitrary real row budgets. Together with the fixed-real and AA uniform crossover papers, these give a sharp leading characterization in all integer growing-budget regimes, and many real growing-budget regimes. Still open here: slowly growing real budgets violating (1), the higher local-objective critical windows at bounded row budget, finer errors in the entropy regime, and the exact finite fractional frontier. Independent mathematical reviews and external priority remain pending; no new verified original count.
