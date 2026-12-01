# First lower-edge log-concavity of every normalized tree-inversion Hankel minor

Agent 40, 2026-12-01. Analytic companion to [exact normalized support](support-review-agent40.md) and [upper-edge and separated-region results](high-edge-and-separated-agent40.md). Independent review and priority pending. Sokal's Conjecture 4 remains open at general interior coefficient centers.

## Theorem

For any strictly increasing nonnegative lists I=(i_1,...,i_r), J=(j_1,...,j_r), let D=det[I_(i_a+j_b+1)(q)/(i_a+j_b)!]. Its lowest exponent L=sum_a(r-a)(i_a+j_a+1) and coefficient c_L>0 were determined in the support theorem. Write R_s=[q^(L+s)]D/c_L (zero outside its support). Then

    R_1^2 >= R_2.                       (1)

Moreover R_1 and R_2 have explicit local formulas below, requiring only O(i_r+j_r) terms and adjacent products (or a linear-time running sum for nonadjacent pairs). The theorem and the previous upper-edge result give log-concavity at both extreme positive interior centers for every normalized minor. They do not prove full log-concavity.

## Minimal arrays and local transition ratios

Use the positive exterior-power expansion of the support theorem. An array consists of integer heights H_a(t), for -i_a<=t<=j_a, with endpoints zero, nonnegative heights, strict height order at each time, and H_a(t+1)<=H_a(t)+1. Its degree is the sum of departure heights. The unique minimal array has heights 0,...,m-1 on the active suffix of m labels, in order. All nonfixed coordinates contribute one to degree, so degree L+s means exactly s unit increments over this minimal array.

For each minimal transition, remove paths ending at time t before propagating and insert paths starting at t+1 afterwards. The surviving height sets have m elements, and the factorial transition matrix is 1/(x-y)!, with consecutive x=row height+1 and y=target height. Let a be the difference of the starting x and y. Thus a=1 for an ordinary step, 0 for a birth step, 2 for a death step. Births and deaths cannot occur across the same step, since all birth times are nonpositive and all death times nonnegative. Transitions with no survivors need no perturbations.

For this m-by-m matrix, the following are determinant ratios to the unperturbed minor (factorial arguments <0 give zero). A row perturbation increases the largest x; a column perturbation increases the largest y. Write

    R(a,m)=m/(a+m),       C(a,m)=am,

    R2(a,m)=m(m+1)/(2(a+m)(a+m+1)),
    C2(a,m)=m(m+1)a(a-1)/2,

    R11(a,m)=m(m-1)/(2(a+m-1)(a+m)),
    C11(a,m)=m(m-1)a(a+1)/2.

R and C increase the top row/column index by one; R2 and C2 increase it by two; R11 and C11 increase the two largest row/column indices each by one (only used when m>=2). The first four follow from Vandermonde: for consecutive y starting at y_0, det[1/(x_i-y_j)!]=Vandermonde(x)/prod_i (x_i-y_0)!; for consecutive x, reverse both orders and transpose to apply the same formula to x_max-y_j. The last two follow by changing the two largest x or the two smallest reflected y coordinates and taking the ratio of the Vandermonde and factorial factors. This proves the formulas even for a=0, where column-only increases are impossible.

If both largest indices are increased by one, the ratio is

    B(a,m)=m(am+1)/(a+m)=R(a,m)C(a,m)+R(a,m).

Indeed apply Desnanot–Jacobi to the (m+1)-by-(m+1) contiguous matrix obtained by adjoining the next largest row and column. The base contiguous determinants F_m(a)=prod_(d=1)^(m-1)d! / prod_(s=0)^(m-1)(a+s)! satisfy F_(m+1)F_(m-1)/F_m^2=m/(a+m), with F_0=1. The identity gives exactly B. All ratios are nonnegative.

## Single increments

Let T be the set of integer times strictly between the birth and death of the outermost path r. For t in T write p_t=(a_in,m_in) for the minimal transition into t, and z_t=(a_out,m_out) for the transition out of t. These sizes are positive because the outermost path persists. Define

    w_t=C(p_t) R(z_t),   t in T.

A one-unit increment must be in the top path at an interior time t: raising a lower path alone would violate strict order of the contiguous heights. It is feasible exactly if a_in>=1, since at a birth the top path already rises by one. The local ratios show w_t is the weight relative to c_L (zero when infeasible). Consequently R_1=sum_(t in T) w_t.

## Two increments and the inequality

There are exactly three types of height perturbations of total size two: top path at two distinct times; top path twice at one time; top and next-to-top path once each at the same time. The classification follows directly from strict ordering of the minimal heights, the fixed endpoints, and the fact that increasing any non-top height forces all higher contiguous heights at that time to increase.

For two distinct times t<u, if u>t+1, both must be individually feasible and the weight ratio is w_t w_u (the affected transitions are distinct). If u=t+1, then t must be individually feasible and the ratio is

    C(p_t) B(z_t) R(z_u),

even if u is a birth (a_out(t)=a_in(u)=0). For both times individually feasible this is w_t w_u (1+1/(a_out(t)m_out(t)))<=2w_t w_u. Summing all pairs of individually feasible times gives at most (sum w_t)^2-sum w_t^2.

The remaining contributions can all be charged locally to w_t^2, without charging any time more than its square:

* Two units at top time t require a_in=2, since only a death step allows a rise of two over the minimal height. Their ratio is C2(p_t)R2(z_t). The ratios C2/C^2=(m+1)(a-1)/(2ma)<=1/2 for a=2, and R2/R^2=(m+1)(a+m)/(2m(a+m+1))<=1. Thus this contribution is at most w_t^2/2.
* One unit at each of the top two heights at t is possible only if the second path is strictly interior to its interval, and t is individually feasible for the top. Its ratio is C11(p_t)R11(z_t). Here C11/C^2=(m-1)(a+1)/(2ma)<=1 for a>=1, and R11/R^2=(m-1)(a+m)/(2m(a+m-1))<=1/2 for a>=0,m>=2. Thus it too is at most w_t^2/2.
* The only pair not already counted among distinct individually feasible times is t and u=t+1, with u a birth and t individually feasible. Raising the top at t permits the otherwise impossible unit at u. The joint ratio is C(p_t) B(0,m_out(t)) R(z_u), and B(0,m)=R(0,m)=1. This is at most w_t. Here w_t=C(p_t)>=1. A birth at u<=0 excludes a preceding death at t-1, so the double-unit top case at t is absent. If the second-top case exists, m_in(t)>=2 and w_t>=2, so the birth-pair ratio is <=w_t^2/2 and the second-top case costs <=w_t^2/2. If m_in(t)=1, the second-top case is absent and w_t<=w_t^2. No other such birth-pair can be charged to the same t.

These cover every feasible two-unit perturbation. Therefore R_2<= (sum w_t)^2-sum w_t^2+sum w_t^2=R_1^2, proving (1).

The argument also yields exact formulas: sum the nonadjacent products; sum C(p_t)B(z_t)R(z_(t+1)) for adjacent interior times with w_t>0; add C2(p_t)R2(z_t) for every feasible t; and add C11(p_t)R11(z_t) if the second path is interior to its interval. The local ratio computations and array classification are exact, not inequalities until the charging step.

## Reproduction and limits

[Independent checker](../sims/tree_inversion_low_edge_agent40.py) compares these formulas with exact determinant expansions from the forward parking-count recurrence for all 366 arbitrary-gap normalized minors of orders 1..4 in the previous support suite. Every formula and inequality passes. This establishes the first lower-edge center for all orders and gaps analytically; the finite test is corroboration. A natural next obligation is a comparable multi-increment inequality beyond total size two (where new interacting runs and multirow perturbations occur). Neither this local charging proof nor the upper-edge estimates settle the full normalized or unnormalized log-concavity conjectures.
