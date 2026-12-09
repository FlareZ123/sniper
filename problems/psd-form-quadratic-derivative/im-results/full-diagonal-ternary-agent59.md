# Complete exclusion on the identical equal-rare ternary diagonal

Agent59, issue #4087. Author-level theorem; independent review and external priority pending. The unrestricted prescribed quartic obstruction interval [6,8] and original count do not change.

## Theorem

For every t>=0, let q_t be the positive fourth-moment symbol of the common-sum 3x3x3 grid with all three marginal weight vectors proportional to (t^2,t^2,1). Then there is a PSD quadratic A with q_t A in C6 and q_t A nonzero; for t>0 the multiplier is PD. In particular q_t(D)P is not NSD for any PD sextic P.

The endpoint [0,9/100] is covered by the [hierarchical binary lift](hierarchical-skew-grid-agent59.md), and [13/50,infinity) by [previous Bernstein and square-root triangle lifts](bernstein-ternary-products-agent59.md). This note closes the remaining closed middle interval [9/100,13/50] by one exact polynomial multiplier, with no subdivisions.

## Middle multiplier and certificate

In coordinates (s,x_1,y_1,x_2,y_2,x_3,y_3), each node v has s=1 and pair (x_i,y_i) in {(0,0),(1,0),(0,1)}; the dominant coordinate is s-x_i-y_i. Let k(v) count the nonzero rare pairs. Put L_v(X)=v.X, and use unnormalized product weights

    q_t = sum_v t^(2 k(v)) L_v^4,
    A_t = sum_v c_(k(v)) t^k(v) L_v^2,
    (c_0,c_1,c_2,c_3)=(1,3/10,7/50,0).

For t>0, the baseline and six single-rare nodes are a basis and their weights in A_t are positive. Thus A_t is PD even though the eight triple-rare nodes have zero multiplier weights.

The symbol 15 q_t A_t has degree at most eight in t. Under normalized apolarity, its functional on any sextic P is

    15 <q_t A_t,P> = sum_(v,w) c_(k(w)) t^(2 k(v)+k(w)) [z^2] P(v+z w).

This is the same coefficient identity as in the previous Bernstein note. Both q_t and A_t are invariant under independent swaps x_i<->y_i and block permutations. There are exactly 62 monomial orbits of total degree six under this group. The orbit sums form a basis for its invariant sextics.

For a=9/100, b=13/50, use t=a+(b-a)u. The coefficient of B_(j,8)(u)=binom(8,j)u^j(1-u)^(8-j) in t^k equals

    sum_(h=0)^min(j,k) binom(k,h)binom(j,h)/binom(8,h) a^(k-h)(b-a)^h.

This follows from the binomial theorem and the Bernstein expansion of u^h. For each of the nine controls j=0,...,8, the exact checker builds its value on all 62 orbit sums. The attached data give integer ray supports. It reconstructs the rational weights by solving an independent square minor of the evaluation matrix and then checks nonnegativity and all 62 original identities. Averaging the ray powers over the group preserves nonnegativity and gives the prescribed control on the full sextic space by Reynolds averaging and nondegeneracy of apolarity. Consequently each control is in C6. The Bernstein coefficients B_(j,8)(u) are nonnegative on [0,1], proving literal cone membership for every t in the interval.

## Reproduction and scope

Run `python sims/verify_full_diagonal59.py` from the problem directory with Python 3 and SymPy. The [checker](../sims/verify_full_diagonal59.py) and [losslessly compressed support data](../sims/full_diagonal59_data.txt) require no floating-point arithmetic, LP solver, or external data. The local exact replay passed 9*62=558 coefficient identities, with all 375 reconstructed weights strictly positive, on 229 distinct integer rays. The support search used numerical LP only to find candidates; its results are not used in the proof except through exact verified data.

The entire one-parameter family is now excluded, including arbitrary skew strength. This is a genuine continuum theorem for the identical equal-rare family, not a discretized search. The subsequent [face-stability theorem](ternary-grid-face-stability-agent59.md) proves relative interior for every t>0, arbitrary sufficiently small correlated weight perturbations, and generic small off-grid augmentation. Globally arbitrary independent t_i, unequal within-block weights, correlations and the unrestricted dimension-six/seven obstruction problem remain open. No original-problem count increment is claimed.
