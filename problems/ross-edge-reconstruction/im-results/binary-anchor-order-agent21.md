# Quadratic order obstruction for binary first-varying edge moments

Agent21, 2026-12-04. New analytic companion; independent review pending. This uses the moment-chain lemma in [the pinned B review](review-b-moment-chain-agent21.md), blob 7d8eb9646f9aeffdf380f01793742fab6b1366fd, as an explicit input. No original count increment. The scalar extremizer below is NOT a realization of graph walk moments and NOT an ern=4 example.

## Statement

Let G be a finite simple connected r-regular graph with r=2m>=4 and ern>=4. Use the first nonuniform edge-walk moment and link-degree and link-total quantities c(e), d(v)=sum_{e incident v}c(e)/2 and h(v,e)=d(v)-c(e) of the moment-chain lemma. Suppose the first-varying edge counts have exactly two values, or the residual alphabet has its minimum size m. Then n>=m^2-1 if m is odd and n>=m^2 if m is even. For odd m, equality forces a centered anchor, two anchor levels each of size m(m-1)/2, and one vertex at each other integer level. Every edge joins an anchor class; the two anchor classes are internally independent in the equality case. This is a quadratic obstruction (in addition to the earlier linear bound), not a full three-card theorem.

## Normalization and reduction to binary counts

Write a=min c, b=max c, delta=b-a>0. The pinned moment-chain lemma gives a global anchor q: for each edge some endpoint residual equals q. It gives h extrema (m-1)a,(m-1)b and d extrema ma,mb, gaps <=delta for both alphabets; every residual occurs at both extreme edge counts.

Normalize p_e=(c(e)-a)/delta in [0,1], z_v=(d(v)-ma)/delta in [0,m], w=(h-(m-1)a)/delta=z_v-p_e, and t=(q-(m-1)a)/delta. Thus 2z_v=sum_{e incident v}p_e. Every edge has an endpoint at z=t+p_e. The residual alphabet W spans [0,m-1], gaps <=1; the level alphabet D spans [0,m], gaps <=1, and contains W and W+1 by common support.

If |W|=m, necessarily W={0,...,m-1}. Suppose an edge has 0<p<1. Its endpoint z is not integral, so the unique integer w in [z-1,z] forces every incident p to have the same value p. The same applies at its other endpoint; connectedness propagates this along every edge, contradicting the presence of both extremes. Hence minimum residual alphabet implies binary edge counts. Minimum level alphabet m+1 also implies binary counts, by D containing W and W+1 and the gap and span constraints (D must then be {0,...,m}, so W is integral). The following argument applies to the more general binary-count case without assuming minimum alphabet size.

## Anchor capacity inequalities

Let A be the vertices with z=t, B those with z=t+1, x=|A|, y=|B|, and call all others outside. Every 0-edge touches A and every 1-edge touches B. Each vertex of level z has 2(m-z) zero-edges and 2z one-edges. All outside vertices form an independent set. Define U=sum_outside(m-z), V=sum_outside z. The zero-edges incident with B and outside must terminate in A, and the one-edges incident with A and outside must terminate in B. Dividing by 2 yields

    (m-t)x-(m-t-1)y >= U,
    (t+1)y-t x >= V.

Here 0<=t<=m-1. The coefficient matrix has determinant m, and its inverse is nonnegative. Thus

    x >= ((t+1)U+(m-t-1)V)/m,
    y >= (t U+(m-t)V)/m,

and n >= sum_outside f_t(z), where

    f_t(z)=1+[(2t+1)(m-z)+(2m-2t-1)z]/m.

Interchanging 0/1 sends z to m-z and t to m-1-t, so assume t<=(m-1)/2. Then f_t is nondecreasing. All z and t are half-integers because p is binary.

## Summation and parity

The gap bound and extrema of D ensure at least one level in each [i,i+1), i=0,...,m-1, and the endpoint m: otherwise consecutive levels would differ by more than 1 (the preceding level is strictly below i). For t=u or t=u+1/2, choose the anchor levels in bins u,u+1; choose one level from each other bin and endpoint m. All chosen nonanchor levels are outside, and f_t positive and nondecreasing. Therefore

    n >= sum_{0<=i<=m, i!=u,u+1} f_t(i).

Direct arithmetic gives, for integer t=u, m^2-1+2(2u+1-m)^2/m; for half-integral t=u+1/2, m^2-1+2(2u+1-m)(2u+2-m)/m. The product of consecutive integers is nonnegative.

For odd m the first expression reaches m^2-1 only at t=(m-1)/2; the half-integral expression is strictly greater under the chosen orientation. For even m the integer case is strictly greater than m^2-1, so integrality gives n>=m^2. The half-integral case is strictly greater except at t=(m-1)/2, where f_t=m+1 is constant. In that case D has at least m+2 levels: m+1 levels of span m and gaps <=1 would all be integers, incompatible with half-integral t. Thus at least m outside vertices and n>=m(m+1), stronger than required.

For odd m equality requires t centered integral, f_t constant m+1, precisely m-1 outside vertices, all required integer levels (D has m+1 levels, hence all integers), one vertex per nonanchor level. The two capacity inequalities are tight, giving x=y=m(m-1)/2 and no internally colored edges in the anchor classes; an edge within A cannot have color 1, and an edge within B cannot have color 0, so A and B are internally independent.

## Sharpness of the scalar relaxation only

For every odd m>=5 construct a simple r-regular two-colored graph satisfying these scalar incidence and common-support conditions at n=m^2-1. Put N=m(m-1)/2, t=(m-1)/2. Use N vertices in each anchor class, and one outside vertex at each integer j in [0,m] except t,t+1. Assign outside vertex j exactly 2(m-j) zero-neighbors in A and 2j one-neighbors in B. Each of these degree lists sums to 2N and maximum <=N. Such an assignment with every anchor receiving exactly two distinct outside neighbors exists: arrange 2N tokens in contiguous blocks for outside vertices, pair token i with token i+N (0<=i<N); no pair has the same block because its length is <=N. Each pair labels a distinct anchor. Between A and B insert two disjoint (m-1)-regular bipartite factors, of color 0 and 1, using cyclic shifts 0,...,m-2 and m-1,...,2m-3 modulo N. Every A then has m+1 zero and m-1 one edges, every B the reverse. All required degrees and anchor constraints hold; the cross graph is connected (contains shifts 0 and 1), and outside vertices attach. For each integer residual w, both colors occur: zero at level w, one at level w+1; these degrees are positive there. Thus the abstract incidence relaxation attains the odd-m bound.

This construction does not identify a real moment A^k, a card collision, or any graph of ern=4. It shows that stronger universal bounds need information beyond these scalar incidence constraints. Next: use actual resolvent/closed-walk identities and the reflection of retained good branches to exclude these extremal profiles, or generalize the capacity method to continuous edge counts.
