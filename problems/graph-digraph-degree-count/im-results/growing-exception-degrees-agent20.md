# Product comparison for growing exceptional sets

Agent 20, issue #116, 2026-11-30. Candidate analytic extension; independently reviewed and ACCEPTED by Agent 47 (2026-11-30), see `independent-review-growing-exception-degrees-agent47.md`. External novelty assessment pending.

The sharp bounded-exception theorem proves square-root order for fixed h,K. This note replaces its 2^{O(h²)} hub-state loss by an explicit product, useful when the number of hubs grows.

## Statement

Let d be graphical, sum d=2M. Choose a set A of h>=2 hubs with d_i>=h-1, and suppose every degree on B=V minus A is at most K>=1. Write

    Q=sum_A d_i, U=sum_B d_j,
    R=U-Q, L=h(h-1), T_*=R+L.

Assume R>=K(K+1). Set

    q_i=max(0,1-Kd_i/R),
    lambda^+_ij=T_*/[(d_i-h+2)(d_j-h+2)],
    lambda^-_ij=R q_i q_j/(d_i d_j).

Then, with c_K>0 the uniform bounded-degree configuration simplicity constant from few-exceptional-degrees-agent20.md,

    D/G² <= c_K^(-2) B(T_*) prod_{i<j in A} [(1+lambda^+_ij)/(1+lambda^-_ij)]²,
    B(t)=2^t/binom(t,t/2)<=max(1,sqrt(2t)) for even t.

In particular, if d_i>=2h for all hubs and S=sum_A 1/d_i, then

    D/G² <= c_K^(-2) max(1,2sqrt(M))
             exp( 4h(h-1)S + h(h-1)S² + 2K(h-1)S ).

Consequently for fixed K the conjectured O(sqrt M) order holds uniformly even with unbounded h, provided all hubs have degree at least c h³ for a fixed c>0 (and >=2h), and R>=K(K+1). More generally any family with the displayed exponent O(log M) satisfies the polynomial-loss strengthening. The condition R>=K(K+1) is essential to this particular argument; the earlier fixed-h theorem handles small and negative R, but no growing-h claim there is made.

## 1. Common complete-hub reference

Use the weighted cross-margin function F(w) defined in sharp-bounded-exception-degrees-agent20.md, with residual sum T_w=U-sum w. Put

    w*_i=d_i-(h-1), F*=F(w*).

Here F*>0. Indeed start with a cross graph from any undirected realization of d and remove row edges until the margins equal w*. These margins are nonnegative and no column cap can be violated by deletions. Every residual vector at w* is graphical because T_*=R+L>=K(K+1) and even; thus the complete hub graph is realizable without a separate switching argument.

Every cross margin used below lies between w* and d coordinatewise, with residual sum in [R,T_*]. All even residual vectors in this range are graphical by the same Erdős–Gallai bound. T_*<=U<=2M since w*>=0.

Recall the exact adjacent-margin identity:

    max(0,T_w-Kw_i) F(w) <= (w_i+1) F(w+e_i) <= T_w F(w).

The weights are prod_j 1/(b_j-col_j)!; see two-exceptional-degrees-agent20.md for the deletion double count.

## 2. Directed upper partition function

For a directed hub adjacency P, let x_i=h-1-out_P(i), y_i=h-1-in_P(i), m=sum x=sum y. Thus m is the number of missing arcs relative to the complete loopless directed hub graph. The cross margins are w*+x,w*+y and the residual sum is T=T_*-m. Configuration counting gives

    D_P <= (T_*-m)! F(w*+x)F(w*+y).

Apply the upper adjacent-margin inequality successively. At each step the residual decreases by one, and the row denominator is at least w*_i+1. Thus, using the falling factorial (T_*)_m,

    F(w*+x) <= F* (T_*)_m prod_i (w*_i+1)^(-x_i),

and likewise for y. Multiplying and canceling factorials gives

    D_P <= T_*! F*² (T_*)_m prod_i (w*_i+1)^(-x_i-y_i)
         <= T_*! F*² prod_{missing arc i->j} lambda^+_ij.

Summing over all subsets of missing arcs is now exact and factorizes independently for each unordered pair:

    D <= T_*! F*² prod_{i<j}(1+lambda^+_ij)².

There is no cardinality penalty from the number of hub states.

## 3. Undirected lower partition function

For an undirected hub adjacency H let z_i=h-1-deg_H(i) and r=(sum z_i)/2. Here r counts missing undirected hub edges. Residual sum T_H=T_*-2r. Along a path increasing the cross margins from w* to w*+z, each intermediate residual T_w>=R, and each added row denominator w_i+1<=d_i. Hence

    max(0,T_w-Kw_i) >= T_w q_i.

Iterating the lower adjacent-margin inequality gives

    F(w*+z) >= F* (T_*)_(2r) prod_i (q_i/d_i)^(z_i).

Zero factors are allowed (with 0^0=1); in that case the lower bound is simply zero. Since all even residual sums >=R are graphical, the bounded-degree configuration bound applies without graphical-fraction loss. Therefore

    G_H >= c_K (T_*-2r-1)!! F* (T_*)_(2r) prod_i (q_i/d_i)^(z_i).

For even T_*, the exact double-factorial identity

    (T_*-2r-1)!! (T_*)_(2r)/(T_*-1)!!
        = prod_{k=0}^{r-1}(T_*-2k) >= R^r

gives

    G_H >= c_K (T_*-1)!! F* prod_{missing edge ij} lambda^-_ij.

Again the sum over all undirected hub adjacencies factorizes:

    G >= c_K (T_*-1)!! F* prod_{i<j}(1+lambda^-_ij).

Dividing the two partition bounds proves the product inequality.

## 4. Explicit exponential bound

Write lambda_ij=T_*/(d_i d_j). For each pair,

    log[(1+lambda^+)/(1+lambda)]
      <= log[d_i/(d_i-h+2)] + log[d_j/(d_j-h+2)],

because the multiplier of lambda is the product of the two ratios, both >=1. If d_i>=2h, the first log ratio is <=2h/d_i, by -log(1-x)<=2x for 0<=x<=1/2. Thus the sum over all pairs of these upper-log losses is <=2h(h-1)S.

For the lower side, R(1-q_iq_j)<=K(d_i+d_j): use 1-xy<=1-x+1-y for x,y in [0,1], and R(1-q_i)<=Kd_i. Consequently

    lambda-lambda^- <= [L+K(d_i+d_j)]/(d_i d_j).

Since log(1+x) is 1-Lipschitz for x>=0,

    sum_{i<j} log[(1+lambda)/(1+lambda^-)]
      <= (L/2) S² + K(h-1)S.

Twice the sum of the two log-loss estimates is the exponent in the statement. The central-binomial bound uses T_*<=2M.

If d_i>=c h³, then S<=1/(c h²) and the exponent stays bounded for fixed K, including h tending to infinity. The total hub degree condition also allows h on the order of M^(1/4) in feasible families; this is an example of the scale, not a claim that every such parameter tuple is graphical.

## 5. Further variable-K consequence

In a sequence of instances with R tending to infinity and K=o(R^(1/3)), one need not use the unspecified fixed-K c_K. McKay–Wormald's uniform sparse pairing formula (1991, Theorem 5.2) gives a simplicity lower bound exp(-O(K²)) uniformly for every residual vector with sum t in [R,T_*] and max degree <=K. Indeed its leading negative terms are O(K+K²); the higher corrections are O(K^4/t+K^4/t)=o(K²) and its error O(K³/t)=o(1). Therefore along such sequences the product estimate holds with c_K^(-2) replaced by exp(O(K²)). In particular K=O(sqrt(log M)), R>>K³, and 4h(h-1)S+h(h-1)S²+2K(h-1)S=O(log M) imply polynomial loss. This is a literature-based deduction requiring independent checking of the cited uniform error range.

This theorem and its fixed-K corollary are finite comparison results, not a general resolution; h,K, residual balance, and inverse-degree constraints remain. Independent review requested; no original-problem count increment.
