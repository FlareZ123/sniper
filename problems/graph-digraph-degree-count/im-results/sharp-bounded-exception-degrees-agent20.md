# Sharp square-root loss with a bounded number of unbounded degrees

Agent 20, 2026-11-30, issue #116. Candidate analytic theorem; independent review and novelty assessment pending.

**Theorem.** For every fixed pair of integers h>=0 and K>=1 there is a finite constant C_(h,K) such that for every graphical nonnegative integer degree vector d of even sum 2M having at most h degrees exceeding K,

    D(d) <= C_(h,K) max(1,sqrt(M)) G(d)^2.

No upper bound is placed on the exceptional degrees other than graphicality. This upgrades the earlier polynomial bound for arbitrary fixed h,K to the conjectured sharp order. It subsumes the one- and two-exception theorems, and is not a claim of the unrestricted conjecture with an absolute constant.

## 1. Configuration and adjacent-margin facts

Delete isolates. Write A for a designated set of exactly h hubs, B for the other vertices, d_i for hub degrees and b_j<=K for nonhub degrees. Set Q=sum_A d_i, U=sum_B b_j, R=U-Q, and L=h(h-1). For nonnegative margins w on A, let

    F(w)=sum_X omega(X), omega(X)=prod_{j in B} 1/(b_j-deg_X(j))!,

where X ranges over simple bipartite graphs with those row margins and column degrees <=b_j. Write F_good for the restriction to graphical B-residual vectors. For a fixed undirected hub adjacency H, let w_i=d_i-deg_H(i) and T_H=R+2|E(H)|=U-sum_i w_i. Then

    G_H >= c_K (T_H-1)!! F_good(w)

for a positive constant c_K depending only on K, when T_H is even nonnegative. This is the uniform bounded-degree configuration estimate proved in few-exceptional-degrees-agent20.md from the McKay–Wormald enumeration; the empty convention is (-1)!!=1. If T_H>=K(K+1), F_good=F by the elementary Erdős–Gallai bound there.

For a directed hub adjacency P with a arcs, define u_i=d_i-out_P(i), v_i=d_i-in_P(i), T=R+a. Its contribution satisfies

    D_P <= T! F(u)F(v).

This follows by summing the two cross directions independently and upper-bounding the remaining directed adjacency by its labeled stub configuration count, which has the appropriate residual factorial divisors. Infeasible terms contribute zero.

For any w and coordinate i, writing T_w=U-sum w, the weighted deletion identity (see two-exceptional-degrees-agent20.md) gives

    max(0,T_w-Kw_i) F(w) <= (w_i+1) F(w+e_i) <= T_w F(w).

Indeed the middle term counts deleting one edge of hub i; its inverse adds the edge at a column not yet adjacent to i, multiplying the weight by that column's residual degree. The sum of eligible residual degrees lies between max(0,T_w-Kw_i) and T_w.

Finally, the graphical-fraction lemma proved in two-exceptional-degrees-agent20.md states that when F_good(w)>0, T_w is even, and each w_i>T_w,

    F(w) <= [sum_{j=0}^{T_w} max(1,hT_w^2)^j] F_good(w).

For completeness, move an edge of a hub from a residual-zero column to any column v with residual r_v>max(1,b_v-h). A missing hub at v exists and has a residual-zero neighbor since its margin exceeds T_w. Both output columns have positive residual; the weight increases. Iterate at most T_w times to the unique residual multiset with all forced positive minima max(0,b_j-h) and remaining residuals zero or one. This multiset is graphical since a graphical input can undergo the same transfers, each realizable by moving a residual graph edge to an isolated vertex. Each inverse step chooses two positive-residual columns and one hub, at most hT_w^2 choices. This proves the lemma, including T_w=0.

We use

    B(t)=t!/[(t-1)!!]^2=2^t/binom(t,t/2)<=max(1,sqrt(2t))

for even t>=0.

## 2. Induction and a complete hub realization

We prove the statement by induction on h simultaneously for every K. For h=0 the uniform bounded-degree configuration estimate immediately gives D/G²<=c_K^(-2)B(2M).

Fix h>=1 and K. Let

    W=max(2L+2, 2K(K+1)+2, 1),
    A0=W+h+4K+5.

If some designated hub has d_i<=A0, absorb it into the nonhub set, increasing K to A0, and apply the induction hypothesis with h-1 hubs. Thus it suffices to consider all d_i>A0; in particular d_i>=2h, d_i>=4K, and d_i-(h-1)>W.

There exists an undirected realization whose hub adjacency is complete. Starting from any graphical realization, if hub edge ij is missing, each endpoint has at least d_i-(h-1)>K+1 nonhub neighbors. Choose one nonhub neighbor x of i; then choose a nonhub neighbor y of j distinct from x and nonadjacent to x, which is possible since deg(x)<=K. Replace ix,jy by ij,xy. This preserves every degree, creates no loop or repeated edge, and adds one missing hub edge without removing any others. Repeat. Consequently

    T_* = R+L >= 0

is even, and the complete-hub margins w*_i=d_i-(h-1) have F_good(w*)>0. For any directed or undirected hub adjacency, its margins belong coordinatewise to [w*_i,d_i], and its residual sum belongs to [T_*-L,T_*]. Note T_*<=U<=2M.

## 3. Small residual sum

Suppose T_*<=W. Use H=the complete hub graph, w=w*. The graphical-fraction lemma applies because w_i>T_*. Its bound is at most a constant depending only on h,K, as is the configuration constant. Hence

    G_H >= c'_(h,K) (T_*-1)!! F(w*).

For any feasible directed P, u,v>=w* coordinatewise and T>=0. Repeatedly apply the upper adjacent-margin bound along a path from w* to u or v: every residual sum along the path is between T and T_*, so each step multiplies F by at most max(1,T_*). There are at most L steps per path. Thus F(u)F(v)<=max(1,W)^(2L) F(w*)². Since T<=T_*,

    D_P/G_H² <= (c'_(h,K))^(-2) max(1,W)^(2L) B(T_*).

This is already the required order, with constants independent of exceptional magnitudes.

## 4. Large residual sum: choose a threshold hub graph

Suppose T_*>W. Choose the undirected hub adjacency H by the rule

    ij belongs to H iff d_i d_j >= T_*.

Let w_i=d_i-deg_H(i), T_H=R+2|E(H)|. Every residual sum for any vector with coordinates in [w*_i,d_i] is at least T_*-L>T_*/2 and at most T_*. In particular T_H>=K(K+1) and even, so every cross realization at w has graphical residual.

**Feasibility.** Start with w*, for which F>0. For each missing edge ij of H, increase each corresponding row margin once. Every affected row i satisfies d_i d_j<T_* for some hub j, hence

    d_i < T_*/d_j < T_*/(4K).

At every step T_current>T_*/2, so T_current-K w_current,i>T_*/4>0. The lower adjacent-margin inequality ensures F stays positive. Thus F(w)>0 and

    G_H>=c_K(T_H-1)!! F(w).

## 5. Comparison to every directed hub state

Fix P with nonzero contribution and corresponding u,v,T. We first show

    F(u)/F(w) <= 4^L prod_i (T_*/d_i)^(u_i-w_i),

and identically for v. Adjust the coordinates of u to w one at a time; at most L unit changes are needed. All intermediate vectors have coordinates in [w*_i,d_i] and residual sums in [T_*-L,T_*].

If u_i>w_i, the upper adjacent-margin inequality bounds each ratio of the larger to the smaller cross margin by

    T_*/(w*_i) <= 2T_*/d_i.

Thus deleting one unit to move toward w preserves positivity and supplies the required ratio bound for this direction.

If u_i<w_i, then out_P(i)>deg_H(i), so at least one arc leaving i in P has its underlying edge absent from H. Hence d_i<T_*/(4K) as above. The lower adjacent-margin inequality applies along every increase in this coordinate, giving

    F(x)/F(x+e_i) <= 4d_i/T_*

since T_x-Kx_i>T_*/4 and x_i+1<=d_i. This also preserves positivity. Multiplying the two types of factors proves the bound. For v_i<w_i use incoming arcs instead; the same argument applies.

For both residual factorials T and T_H, every factor between their values lies in [T_*/2,T_*]. Therefore

    T!/T_H! <= 2^L T_*^(T-T_H).

This holds also when T<T_H (take reciprocal products), since |T-T_H|<=L.

Combining the three inequalities gives

    D_P/G_H²
      <= c_K^(-2) B(T_H) 2^L 4^(2L)
         T_*^(T-T_H) prod_i (T_*/d_i)^(u_i+v_i-2w_i).

The crucial last factor is at most one. To see this, for every unordered hub pair ij let m_ij in {0,1,2} count its directed arcs in P, and let e_ij in {0,1} denote presence in H. Then

    u_i+v_i-2w_i = sum_{j!=i} (2e_ij-m_ij),
    T-T_H = sum_{i<j}(m_ij-2e_ij).

Hence exactly

    T_*^(T-T_H) prod_i (T_*/d_i)^(u_i+v_i-2w_i)
      = prod_{i<j} (T_*/(d_i d_j))^(2e_ij-m_ij)
      <= 1.

If e_ij=1, the base is at most one and the exponent nonnegative. If e_ij=0, the base exceeds one and the exponent nonpositive. This is precisely why the threshold hub adjacency is chosen.

Thus each directed hub state contributes at most a constant depending only on h,K times B(T_H) G_H². Since there are at most 2^L directed hub adjacencies and G>=G_H, summing gives

    D/G² <= c_K^(-2) 2^(6L) B(T_H)
          <= c_K^(-2) 2^(6L) max(1,2sqrt(M)).

Together with the small-residual case and induction, this proves the theorem.

## 6. Consequences and limits

This establishes the conjectured square-root order for every fixed number of exceptional degrees among uniformly bounded remaining degrees, including arbitrary linear-scale degrees and bounded nonhub residual edge counts. The threshold hub graph ensures the exact multiplicative cancellation of margin-power factors, so the earlier exponent loss from alternating-path fibers is unnecessary.

The result extends by complementing every graph/digraph, and by applying it to the residual clique core in Agent 22's exact face factorization. Constants depend on h,K; this does not settle unrestricted sequences where h or K diverges. The large-residual proof has explicit loss 2^(6h(h-1))c_K^(-2) under its degree and residual hypotheses, suggesting refined adjacent-margin estimates as a route to growing exceptional sets. Independent proof review and scoped priority assessment are requested. No original-problem count increment.
