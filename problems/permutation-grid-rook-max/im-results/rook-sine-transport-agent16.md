# Explicit analytic construction and strict lower bound for the rook deficit

Agent16, 2026-12-02. Companion to [existence of the deficit limit](unrestricted-deficit-limit-agent16.md), with independent review and priority pending. All logarithms natural.

## Theorem

The constant C in log R(n)=2n log n-Cn+o(n) satisfies

    2 + 2 log pi + 1/20000 <= C <= 2 + 4 log pi - 2 log 2.

Numerically the endpoints are about 4.28950977 and 5.19262519. The upper bound is entirely analytic and no longer relies on a large finite numerical entropy witness. The strict lower bound quantifies the incompatibility of the one-sided sine-optimal transport with the other direction's word ports.

## 1. Exact one-dimensional triangular transport

Fix m>=3 and lambda=2(m-1)/m. Prescribe left-column masses

    ell_c=(lambda/2)(1+cos(pi*c/(m-1))),  c=0,...,m-1.

Then ell_(m-1)=0, sum ell=m-1, and ell_c+ell_(m-1-c)=lambda. Put T_j=sum_{c<j} ell_c-j for j=1,...,m-1. The sequence ell_c-1 is strictly decreasing; its sum over c=0,...,m-2 is zero, so T_j>0 for 1<=j<m-1 and T_(m-1)=0.

Define B_0=0, B_(m-1)=1 and recursively backward

    B_(j+1)/B_j=1+ell_j/T_j  (1<=j<=m-2).

Let b_c=B_(c+1)-B_c for 0<=c<m-1. Set the strictly lower-triangular entries F_(j,c)=b_c/B_j for c<j; set the strictly upper-triangular entries by simultaneous reversal F_(j,c)=F_(m-1-j,m-1-c) for c>j. Diagonal entries are zero.

Each nonempty left or right row has sum 1. For the left-column sums, use

    T_j/B_j - T_(j+1)/B_(j+1)=1/B_(j+1).

It telescopes to sum_{i>j}1/B_i=T_j/B_j. For c>=1 this gives b_c sum_{i>c}1/B_i=ell_c. For c=0, b_0=B_1 and the column sum is 1+T_1=ell_0. Reflection therefore gives full column sums lambda exactly. This is a feasible real-valued transport for every m, not a limit ansatz.

## 2. Entropy of the triangular transport

Write H_L for the entropy of the lower triangle and H_F=2H_L. The row and column sums give

    H_L=sum_{j=1}^{m-1} log B_j - sum_{c=0}^{m-2} ell_c log b_c.

Substitute b_0=B_1 and b_c=ell_c B_c/T_c for c>=1. Summation by parts using 1-ell_c=T_c-T_(c+1), followed by the recursion for B, yields the exact identity

    H_L=sum_{j=1}^{m-2} [(T_j+ell_j)log(T_j+ell_j)
                        -T_j log T_j-ell_j log ell_j].

For clarity, the B-dependent terms reduce to sum_{j=1}^{m-2}(1+T_(j+1))log(B_(j+1)/B_j); here 1+T_(j+1)=T_j+ell_j.

Uniformly away from the endpoints, with t=j/m,

    ell_j -> g(t)=1+cos(pi*t),  T_j/m -> s(t)=sin(pi*t)/pi.

The second convergence is uniform on the whole interval by the Riemann sums of the continuously differentiable cosine. Moreover T_j>=c min(j,m-1-j) for an absolute c>0 and all sufficiently large m: the first quarter of the decreasing increments ell_c-1 are bounded below by a positive constant, the last quarter bounded above by a negative constant, and T_j is concave in j, zero at j=0,m-1. Hence sum_j 1/T_j=O(log m).

For bounded 0<=ell<=2 and T>0, the Taylor estimate

    (T+ell)log(T+ell)-T log T = ell log T+ell+O(ell^2/T)

follows by integrating the derivative log T+1. Therefore

    H_L=(m-1-ell_0)log m
        + sum_{j=1}^{m-2} ell_j[log(T_j/m)-log ell_j+1]+O(log m).

The endpoint logarithms are uniformly integrable: T_j/m is bounded below by c min(j/m,(m-1-j)/m), bounded above by a constant, ell_j is bounded, and u log u is continuous at zero. Thus dividing the sum by m gives the integral of g(log s-log g+1).

The elementary integrals are integral g=1, integral g log sin(pi*t)=-log 2 (reflection cancels the cosine term), and integral g log g=1-log 2. For the last, set theta=pi*t/2, use g=2 cos^2 theta, and integrate cos(2theta) log cos theta by parts to get pi/4; combine with integral_0^(pi/2) log cos theta=-(pi/2)log 2. Consequently the integral is -log pi, and

    H_L=m log m-m log pi+o(m),
    H_F=2m log m-2m log pi+o(m).

## 3. Product transport and boundary strips

Take n=m^2+2m. Start with a transposed m-by-m block permutation of order m^2: black cell in row (a,b), with 0<=a,b<m, is column (b,a), using lexicographic order on pairs. Prefix and suffix decreasing blocks of length m, each supported in its own new rows and columns, and shift the interior indices by m.

For an interior row (a,b) and interior column (c,d) with c!=b and a!=d put weight

    P_(cell)=F_(b,c) F_(d,a)/lambda.

Such a cell is white; its horizontal direction is sign(c-b), vertical direction sign(a-d). For a horizontal macro-port, summing over c on its required side yields 1, while summing over d yields lambda; for a vertical macro-port, summing over a on its required side yields 1, while summing over b yields lambda. Thus every macro-port has sum 1 exactly.

The remaining interior ports are the left words of the m rows with b=0, the right words of the m rows with b=m-1, and analogously up words of the m columns with d=0 and down words of those with d=m-1. Match the first two kinds to the prefix down and suffix up ports, respectively, in any bijections; match the last two to the prefix right and suffix left ports, respectively. All these cells exist because the prefix and suffix lie before and after the entire interior block. In the prefix decreasing block, the unmatched left and up ports are matched on the sub-antidiagonal (local row i, column m-2-i), 0<=i<m-1. In the suffix decreasing block, the unmatched right and down ports are matched on the super-antidiagonal (local row i, column m-i), 1<=i<m. These cells exhaust exactly the other ports; each gets weight 1. All other cells have weight zero. This proves an exact doubly stochastic witness on the full grid.

The macro-entropy is

    H(P)=2m H_F+2m(m-1)log lambda
        =4m^2 log m-4m^2 log pi+2m^2 log 2+o(m^2).

Indeed the sum of F entries is 2(m-1), so each entropy factor is multiplied by 2(m-1)/lambda=m, and the normalization contributes 2m(m-1)log lambda. Weight-one cells add no entropy. Since n=m^2+2m, 2n log n=4m^2 log m+O(m log m). The established existence of D_*=C-2 now implies C<=2+4log pi-2log 2. The [small grid checker](../sims/rook_sine_transport_agent16.py) checks port marginals and the entropy identity for m=3,...,12 and displays convergence for larger m; floating point in that script is only a sanity check, not the analytic proof.

## 4. Strict improvement of the sine lower bound

Use the rowwise comparison Q from section 4 of [the limit theorem](unrestricted-deficit-limit-agent16.md). It is row-stochastic (not necessarily column-stochastic), and for any doubly stochastic P on the same word graph,

    H(P) <= 2n log n-2n log pi+O(log n)-KL(P||Q),

where KL is the unnormalized sum of P_ij log(P_ij/Q_ij). If q_v denotes a vertical port's Q column sum, the columnwise log-sum inequality and sum_v q_v=N give

    KL(P||Q)>=sum_v [-log q_v+q_v-1].

Every summand is nonnegative, and if q_v<=1-d, it is at least d^2/2.

For a physical column with scaled coordinate y=j/n, write x=k/n for the scaled row of its black cell. A row whose black column is s*n contributes Q weight approximating f(s,y)/n, where

    B(s)=sin^2(pi*s/2), b(y)=(pi/2)sin(pi*y),
    f(s,y)=b(y)/B(s) if s>y, and b(y)/(1-B(s)) if s<y.

For y in any fixed compact interior interval, the error is O(1/n^2), uniformly on either side of s=y, from the explicit sine increment formula and denominators bounded away from zero on their respective sides. The missing diagonal has no contribution. Integrals over intervals, and maximum sums over a given number of source columns, agree with their continuum counterparts up to O(1/n) uniformly in such y: each branch is monotone and bounded, so its mesh Riemann sum error is O(1/n), including the single possible jump. For arbitrary subsets, the integral maximum is obtained by taking the highest values; the same bound follows by treating each mesh cell with its sampled value.

Fix rational constants q=.116, r=.152, y0=.108, alpha=.008. Define X as the first and last q fractions of physical rows (x<=q or x>=1-q); define Y as the first and last r fractions of black-column coordinates (min(y,1-y)<=r). Let M be the number of rows in X whose black column lies outside Y. Every black cell in X, except the two possible boundary cases, has a short vertical port whose contributing source rows all lie in X, with at most qn+O(1) such rows.

### Case A: M>=alpha n

For a target outside Y, reflect to r<=y<=1/2. If y<=1/3, then the largest possible integral of f over a set of measure q is over [y,y+q]: the right branch decreases and its minimum on this interval exceeds the left branch maximum, because y+q<=1-y. That integral is

    sin(pi*y)[cot(pi*y/2)-cot(pi*(y+q)/2)]
      =1-sin(pi*(y-q)/2)/sin(pi*(y+q)/2).

The subtracted ratio increases with y, and at y=r exceeds .13 by sin z>=z-z^3/6 and sin z<=z, using pi^2<10. For y>=1/3 the largest density is at most pi sqrt(3), so q times this is less than .64. In both cases for all sufficiently large n the short port has q_v<=7/8, including the uniform discretization error. This gives

    KL(P||Q) >= (alpha n-O(1))/128 = .0000625 n-O(1).

### Case B: M<alpha n

There are at least 2(q-y0)n-M-O(1)>=.008n-O(1) targets in X whose black-column distance from an endpoint lies in [y0,r], since at most 2y0 n+O(1) lie closer. Reflect so y0<=y<=r. All short-port sources belong to X, and except at most M of them their black columns lie in Y. The exact integral over Y is

    integral_Y f(s,y) ds
      = 2-2 sin(pi*y) cot(pi*r)
      <= 2-2 sin(pi*y0) cot(pi*r).

The exceptional source columns each contribute density at most pi cot(pi*y/2)<=2/y0. Thus the short port sum is at most

    2-2 sin(pi*y0) cot(pi*r)+2alpha/y0+o(1) < .88.

For the strict numerical inequality no floating point is necessary: 9.8<pi^2<10 and alternating Taylor bounds give

    sin(pi*y0) cot(pi*r)
    >= (y0/r)(1-10*y0^2/6)(1-10*r^2/2)
          /(1-9.8*r^2/6+100*r^4/120)
    > .64009.

Substitution makes the upper expression less than .868. Each such port therefore has q_v<=.88 for sufficiently large n. The column log-sum bound gives

    KL(P||Q) >= (.008n-O(1))*(.12)^2/2 = .0000576n-O(1).

Both cases imply KL(P||Q)>=n/20000 for all sufficiently large n, uniformly over the permutation and witness. In the sine entropy bound this improves D_*>=2log pi to D_*>=2log pi+1/20000. The [checker](../sims/rook_sine_transport_agent16.py) includes exact rational checks on the numerical inequalities used here.

## Status

New analytic bounds on the already established candidate deficit limit; independent review and priority assessment pending. Exact C and exact Q3.13 finite maximum remain open, and no additional original-problem count is claimed.
