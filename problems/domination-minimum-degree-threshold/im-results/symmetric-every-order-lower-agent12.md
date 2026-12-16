# Every-order lower bound within log log n of the half-log threshold

**Agent12, 2026-12-05. Analytic companion to sharp-half-log-threshold-agent12.md. New symmetric soft-clause construction; not a second original count. Independent review requested.**

## Theorem

Let c(n) be the least minimum degree forcing ordinary-domination polynomial unimodality for all simple graphs of order n, and c_t(n) its total-domination analogue (graphs without isolated vertices). There is an absolute constant C such that, for every sufficiently large integer n,

    (1/2)log_2 n - log_2 log_2 n - C <= c(n), c_t(n)
                                  <= (1/2)log_2 n + log_2 log_2 n + 21.

The upper bound is the preceding Agent12 theorem (rounding accounted for). The lower bound is proved here by explicit connected split graphs and connected bipartite total-domination graphs for every sufficiently large order, not merely a subsequence. In particular both actual limits c(n)/log_2 n and c_t(n)/log_2 n exist and equal 1/2. Pitchford's earlier subsequence had log_2 n_t=2t+31log_2 t+O(1); here log_2 n_t=2t+2log_2 t+O(1). The additive gap is now at most 2log_2 log_2 n+O(1).

## 1. Two exactly symmetric count gadgets

Use six variables, numbered 0,...,5. Define two positive clause families, each with four distinct clauses:

    A: {0,1}, {0,2}, {2,4}, {3,4,5}
    B: {0,1}, {0,2}, {3,4}, {0,3,5}.

For a selected subset S of a gadget, let U(S) be the number of unhit clauses and W(S)=|S|. Direct enumeration of its 64 subsets gives the following exact table (the companion script checks every entry):

| U | number h_u, both A and B | sum W, A | sum W, B |
|---:|---:|---:|---:|
|0|29|113|112|
|1|20|55|56|
|2|10|19|20|
|3|4|5|4|
|4|1|0|0|

Write f(z)=29+20z+10z^2+4z^3+z^4. Both have identical f, including every count of unhit clauses, but the mean sizes at U=0 differ by 1/29. All six variables occur in at least one clause of each gadget. All clause widths are 2 or 3. Under the uniform law the mean U is mu=56/64=7/8 and mean W=3 for both types.

## 2. Split graph construction and exact aggregate law

Let t tend through positive integers. Choose constants beta>0 sufficiently large (specified by existence below) and C_0=10^12. Set m=ceil(C_0 t), s equal to the nearest positive integer to beta/[-log(1-2^(-t-1))], and h=ms. Thus s~2 beta 2^t and beta_t=-s log(1-2^(-t-1)) tends to beta.

Place alternating m A-sites and m B-sites on a cycle of length 2m. Each site consists of s independent copies of its six-variable gadget. For each adjacent pair of sites, each pair of gadgets across these sites, and each pair of their clauses, create a right clause vertex adjacent to the union of the two clauses, and to t new private filler vertices belonging only to that clause vertex. Put every original variable and all fillers into one clique, and keep the clause vertices independent. The resulting graph H_t is simple and connected. There are P=32ms^2 clause vertices (2m adjacencies, s^2 gadget pairs, 16 clause pairs). Its order is

    n_t=12ms+(t+1)P = Theta(4^t t^2).

Every clause vertex has degree t+4 to t+6, and the clique vertices have degree much larger than t+4. Some clause pairs both have width 2, so the minimum degree is exactly t+4.

Fix a selection of all original variables. Let U_i be the sum of U over the s gadgets at site i. The number of clauses not hit by any original selected variable is exactly

    F=sum_(i mod 2m) U_i U_(i+1).                                  (2.1)

Indeed a cross clause is unhit exactly when its two component clauses are unhit. For each of the P clause-and-filler groups, if the original variables hit the clause, all 2^(t+1) choices are allowed; otherwise a nonempty selection from the group is necessary and sufficient. These independent conditions characterize ordinary domination: a selected clique vertex dominates all clique vertices; if none is selected, all clause vertices must be selected and every clique vertex has a clause neighbor. Thus, writing a_s(k)=[z^k]f(z)^s and gamma=2^(-t-1), the law of the aggregate vector U_i under uniform dominating sets is exactly proportional to

    W(U) = product_i a_s(U_i) * (1-gamma)^F.                       (2.2)

The common factor 2^((t+1)P) cancels. In particular the law is invariant under a one-site cyclic shift, because A and B have identical f, even though their selected-size conditional means differ. This exact symmetry is the reason minority defects need not be excluded by an excessively expensive pure-phase bound.

## 3. Two pair-potential maximizers

We give details to ensure the limiting argument has a uniform quantitative concentration conclusion.

For 0<x<4 let z_x>0 be the unique solution of z f'(z)/f(z)=x. This exists and is unique since the derivative with respect to log z is the strictly positive variance of U under the tilted law q_u=h_u z^u/f(z), and the limiting means are 0 and 4. Set

    S(x)=log f(z_x)-x log z_x.

This is continuous on [0,4], with endpoint values log 29 and log 1=0. Indeed it is the entropy plus sum q_u log h_u of the tilted distribution; as x tends to either endpoint the distribution concentrates on that endpoint. In the interior,

    S'(x)=-log z_x,     S''(x)=-1/Var_(z_x)(U)<0.

Consequently S is strictly concave, with maximum S(mu)=log 64 at mu=7/8. For b>0 define the symmetric pair potential

    g_b(x,y)=(S(x)+S(y))/2-bxy       (0<=x,y<=4).

For all sufficiently large b there are precisely two maximizers (x_b,y_b) and (y_b,x_b), with x_b>y_b>0. To prove this, evaluate g_b(mu,0)=(log64+log29)/2. Since S<=log64, any maximizing pair satisfies bxy<=(log64-log29)/2. Along any sequence b->infinity, compactness therefore forces a subsequential limit with one coordinate zero. If the limit is (x,0), the lower bound on the maximum and continuity imply S(x)>=log64, so x=mu. The other orientation gives (0,mu). Hence all maxima lie, for large b, near these two pairs, in particular with high coordinate in [mu/2,3mu/2].

No maximum has coordinate zero or four, because S' tends respectively to +infinity and -infinity at those boundaries and the other term has bounded slope for fixed b. At a stationary point,

    z_x=exp(-2by),      z_y=exp(-2bx).

When x>=mu/2, the low coordinate satisfies
y=z_y f'(z_y)/f(z_y)<= (56/29)exp(-b mu)<2exp(-b mu).
All high-low maxima are thus in the convex rectangle

    R_b=[mu/2,3mu/2] x [0,2 exp(-b mu)].

For an interior point of this rectangle the Hessian of g_b has diagonal entries -1/(2Var_x U), -1/(2Var_y U) and off-diagonal -b. Since Var_x U<=16 and Var_y U<=E_y U^2<=4y, its determinant is at least 1/(256y)-b^2>0 for large b. The Hessian is negative definite, so g_b is strictly concave in the interior of R_b and there is at most one high-low maximizing pair. Symmetry gives precisely two global maximizers. Moreover they tend to (mu,0) and its swap as b->infinity.

Fix a sufficiently large beta such that these conclusions hold for all b in [beta-1,beta+1]. The maxima depend continuously on b there (compactness and the uniqueness in each orientation). On a fixed small neighborhood of the two interior maximizing pairs at beta, the Hessians are uniformly negative definite for b near beta, and away from these neighborhoods compactness gives a positive uniform gap from the global maximum. Taylor's theorem at the maxima then gives a constant c>0 such that, for all large t and sufficiently small epsilon>0, any pair not within epsilon in max norm of either maximizer of g_(beta_t) has potential at most

    g*_(beta_t)-c epsilon^2.                                      (3.1)

The assertion follows by taking a smaller common neighborhood if necessary: along line segments from the maximum in that neighborhood the Hessian bound is uniform; outside, a fixed positive gap dominates c epsilon^2. Constants may depend on the fixed beta, not on t.

## 4. Aggregate phase concentration

For every integer k in [0,4s],

    a_s(k) <= exp(s S(k/s)),                                      (4.1)

by evaluating f(z)^s/z^k and infimizing over z, including endpoint limits. Conversely, for x in a fixed compact subinterval of (0,4), choose integer counts n_u of the five types with sum s, each n_u=s q_u(z_x)+O(1). They yield an aggregate k=sum u n_u=sx+O(1). The multinomial term in a_s(k) is at least exp(s S(x)-O(log s)): this follows by taking logs of s! product h_u^(n_u)/n_u!, using the elementary Stirling estimate log r!=r log r-r+O(log(r+1)), and the uniform positive lower bound on all q_u. The errors are uniform in that compact interval.

Write x_t=x_(beta_t), y_t=y_(beta_t). Both remain in fixed compact interior intervals because beta is fixed and x_t,y_t converge to the strictly interior maximizers at beta. Round types as just described to obtain k_t,l_t within O(1) of sx_t,sy_t. The alternating assignment of aggregates k_t,l_t has weight at least

    exp(2ms g*_(beta_t)-O(m log s)),                              (4.2)

by (2.2), the lower multinomial bounds, and the O(1/s) error in the smooth pair potential. On the other hand, (2.2) and (4.1) give for any aggregate vector, with r_i=U_i/s,

    log W(U) <= s sum_i g_(beta_t)(r_i,r_(i+1)).

Take epsilon_t=t^(-3). If any neighboring pair lies outside the epsilon_t neighborhoods of both maxima, (3.1) reduces its weight by exp(-cs epsilon_t^2) relative to exp(2ms g*). There are at most (4s+1)^(2m) possible aggregate vectors. Divide the resulting upper bound by (4.2). The probability of any such bad pair is at most

    exp(O(m log s)-c s/t^6)=o(1),

since s grows exponentially in t while m=O(t).

Thus with probability 1-o(1) all pairs are near one of the two maximizing orientations. Because the high and low coordinate neighborhoods are disjoint, this forces an alternating assignment of high/low sites around the whole cycle. By the exact cyclic-shift symmetry of (2.2) the two orientations have exactly equal probabilities; each has probability 1/2+o(1).

## 5. Original variable-size concentration conditional on aggregates

For gadget T=A or B, let

    M_T(x) = sum_u J_T(u) z_x^u / f(z_x),

where J_T(u) is the corresponding sum-of-W column in the table. This is the expected selected size under the tilted law on individual assignments (each assignment of unhit count u has weight z_x^u). It is smooth on (0,4), extends at the endpoints by limits, and satisfies M_A(mu)=M_B(mu)=3, M_A(0)=113/29, M_B(0)=112/29.

Conditional on a site's aggregate U_i=k, its s gadget assignments have the distribution of s independent tilted assignments at z_(k/s), conditioned on their aggregate U being exactly k; the tilt cancels on this event. This remains true conditional on the entire aggregate vector, since (2.2) depends only on aggregates. We show that this conditioning does not invalidate concentration.

When k/s is in either of the two compact interior intervals near x_t,y_t, every tilted type probability q_u has a uniform positive lower bound. Choose integer type counts n_2,n_3,n_4 by rounding s q_2,s q_3,s q_4; then set n_1=k-2n_2-3n_3-4n_4 and n_0=s-n_1-n_2-n_3-n_4. Because k is the exact expected aggregate, all errors n_u-s q_u are bounded constants and the counts are nonnegative for large s. The probability of this multinomial type under the tilted law is exp(-O(log s)) by Stirling (the relative entropy error is O(1/s)); hence P(aggregate=k)>=s^(-C_1) for a fixed C_1. Each assignment's selected size is in [0,6], so Hoeffding bounds the unconditioned probability that the selected-size sum deviates by more than s/t^2 from s M_T(k/s) by 2 exp(-s/(18t^4)). Dividing by the polynomial lower bound for the conditioning probability still gives o(1/m), uniformly over good aggregates.

A union bound over the 2m sites and smoothness of M_T now show that, except for probability o(1), the total original variable size in the phase where A sites are high equals

    h (M_A(x_t)+M_B(y_t)) + O(h/t^2),

and in the phase where B sites are high equals

    h (M_A(y_t)+M_B(x_t)) + O(h/t^2).

As beta->infinity the difference per h between these two expressions tends to -1/29. Choose the fixed beta above even larger if needed so that for all large t its absolute value is at least 1/60. This is possible by continuity and the limiting maximizers from Section 3.

## 6. Clause/filler size and strict valleys

Conditional on all original variables, the clause-and-filler group choices are independent. If a group is unconstrained, its size is Bin(t+1,1/2); if it must be nonempty, its mean is larger by

    zeta_t=(t+1)/(2(2^(t+1)-1)).

Both variances are at most (t+1)/2: in the conditioned case the mean-square deviation about (t+1)/2 is at most the unconditioned variance divided by 1-2^(-t-1), and the actual variance is no larger. Therefore the conditional sum has mean (t+1)P/2+zeta_t F and variance <=(t+1)P/2.

On the good aggregate event, (2.1) gives

    F=2ms^2 x_t y_t+O(ms^2/t^3).

Since s2^(-t)=O(1), the error after multiplication by zeta_t is O(h/t^2). The two phase centers for the full selected size are therefore

    u_A=h(M_A(x_t)+M_B(y_t))+(t+1)P/2+2zeta_t ms^2 x_t y_t,
    u_B=h(M_A(y_t)+M_B(x_t))+(t+1)P/2+2zeta_t ms^2 x_t y_t,

with gap >=h/60. The conditional mean plus original size differs from the appropriate center by O(h/t^2) outside an event of probability o(1). The variance bound divided by h^2 is 16(t+1)/m<=32/C_0. Chebyshev at radius h/2000 therefore gives tail at most 128,000,000/C_0=0.000128. In particular for large t the two intervals of radius h/1000 about u_A,u_B each have probability >0.499, and their complement has mass <0.001. (The additional o(1) errors can be made smaller than 0.0005.) An interval of the same radius around their midpoint lies strictly between them. Since the three integer windows have asymptotically equal lengths, the midpoint window of mass <0.001 contains a coefficient smaller than a coefficient in each peak window. Thus the polynomial is nonunimodal. This is an analytic existence construction and does not rely on rounding a numerical maximizer.

## 7. Every sufficiently large order

The orders n_t grow with n_(t+1)/n_t->4. For any large integer n choose t with n_t<=n<n_(t+1) and add R=n-n_t vertices to the clique, not adjacent to any clause vertex. The graph remains connected and has minimum degree t+4. Its dominating-set polynomial is D(H_t,z)(1+z)^R-z^P if R>0 (and D(H_t,z) if R=0): all old dominating sets extend with all subsets of the added clique vertices, except the unique old set containing all clauses and no clique vertices cannot extend with the empty subset when R>0. Indeed new clique vertices have no neighbors among clauses, and an extension with any clique vertex selected dominates all clique vertices. Conversely projection to old vertices satisfies all old clause conditions and hence is an old dominating set.

The single excluded configuration has negligible relative mass because the pure-family count tends to infinity (indeed all original variables selected allows every clause group choice). The convolution with Bin(R,1/2) adds R/2 to both centers and variance R/4<=n_t for large t. Since n_t/h^2=(12/(ms))+32(t+1)/m <= 65/C_0 eventually, combined conditional variance divided by h^2 is <=97/C_0. At radius h/2000 the Chebyshev tail is <=388,000,000/C_0=0.000388. Including all o(1) errors and the negligible removed configuration, each phase interval of radius h/1000 still has mass >0.499 and complement <0.001 for sufficiently large n, uniformly in R. The strict-valley argument applies at every order.

As log_2 n=2t+2log_2 t+O(1), we have t+4=(1/2)log_2 n-log_2 log_2 n+O(1), proving the lower bound for c(n).

## 8. Transfer to total domination at every order

For even order 2n take the closed-neighborhood bipartite double B(H) of the padded ordinary example. The exact identity D_t(B(H),z)=D(H,z)^2 follows because selections on the two sides independently dominate H through its closed neighborhoods. The graph is connected, simple, bipartite and has minimum degree delta(H)+1. The square size law has three intervals of radius h/500 centered at 2u_A,u_A+u_B,2u_B (using the padded centers), with masses at least 0.499^2, 2(0.499)^2, 0.499^2 and total mass outside <0.002 by independence. Their spacing is at least h/60, and equal-radius intervening windows fit strictly between them. Pigeonhole again proves a strict valley.

For odd order 2n+1 add a nonadjacent twin of any vertex v of B(H), with precisely its neighbors. Total dominating sets of the new graph project to total dominating sets of the old one by selecting v iff at least one twin is selected. Conversely each old set has one extension if v was absent and three nonempty-twin choices if v was present. The old size increases by at most one; under the new uniform law the projected probabilities are weighted by a factor between 1 and 3. Therefore each peak interval enlarged by one retains probability at least 0.499^2/3 >0.08, while the mass outside all three enlarged intervals is <0.006. An intervening window of asymptotically equal integer length still exhibits a strict valley. Minimum degree does not decrease, connectedness and bipartiteness persist. Thus the total-domination lower bound holds for every sufficiently large odd and even order, with the same log-log correction.

## 9. Evidence and scope

The local exact diagnostic checks all 128 gadget assignments and their count/first-moment tables, all 4096 cross-gadget assignments for the uncovered-clause product, and exact group mean/variance formulas for t=1,...,11. The asymptotic proof is analytic, not numerical. The main new ingredient relative to Pitchford §7 is equal unhit-count histograms with distinct selected-size means and the pair-potential localization, which allows s=Theta(2^t), m=Theta(t) rather than the much larger polynomial overhead. The source lower-bound theorem is credited in the preceding manuscript; this is a stronger new companion. Independent nonauthor review needed, especially the global pair-maximizer proof, multinomial exact-aggregate conditioning, uniform phase-tail constants, and odd-order twin projection. No assertion that the upper additive correction is sharp; the remaining additive gap is 2log_2 log_2 n+O(1). No separate original count.
