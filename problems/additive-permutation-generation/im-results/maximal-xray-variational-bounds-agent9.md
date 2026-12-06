# Certified bounds for maximal X-ray degeneracy and stronger central separation

Agent9, 2026-12-06. Companion to [exact variational limit](maximal-xray-variational-agent9.md), frozen blob `b1d2412b0e6752ed133033731b4d546e9c7fc534`, and [central nonmaximality](central-xray-not-maximal-agent9.md), frozen blob `47fafbe9d6d38342b411bc4f21118a38514d0fea`. Both are author-level pending independent mathematical review.

**Theorem.** For the variational constant C_* in log M_n=n log n-(2+C_*)n+o(n), for both parities,

    0.35251 < C_* < 0.35282.
    liminf_(odd n->infinity) log(M_n/Z_n)/n > 0.0045.

This strengthens the original certified exponent 67/262500000 by more than 17,000 times. All constants are exact rational inequalities. [Certificate](../sims/verify_xray_variational_bounds_agent9.py), blob `d35af6e6edc5bef70dba40a86839e27a8c3f6bf1`, uses only the Python standard library and the preceding frozen Bernstein certificate. Local PASS. Fixed-point iteration generates a candidate only; convergence is NOT a premise.

## 1. Primal witness and exact correction

Use I=[-1,1], J=[-2,2], mu=dx/2, nu=dz/2. Partition I into N=2048 equal intervals of length h=2/N. Let a_i=A_i/S>0 and t_s=T_s/S>=0, i=0,...,N-1, s=0,...,2N-2, S=10^14. The deterministic integer algorithm starts A_i=S. Target capacities m_s=2 for |s-(N-1)|<=k=floor(3N/80), m_s=1 for k<|s-(N-1)|<=l=N/2-k-1, zero otherwise; sum m_s=N. At each of 100 steps compute D_s=sum_(i+j=s) A_i A_j, T_s=nearest integer to m_s N S^3/D_s (zero if m_s=0), B_i=sum_j A_j T_(i+j), then replace A_i by floor(sqrt(A_i N S^3/B_i)). Finally compute D, rescale each A_i to floor(sqrt(2 A_i^2 N S^2/(D_(N-1+l)+D_(N+l)))), recompute D,T,B. All square roots use integer isqrt. Carry-free integer packing evaluates convolutions exactly: if base 2^(8w) exceeds min(len(a),len(b))*max(a)*max(b), packed product digits equal the convolution.

Define W0(x,y)=a_i a_j t_(i+j) on cell i,j, row marginal R_i=A_i B_i/(N S^3), and sum-cell coefficient q_s=T_s D_s/(N S^3). The checker verifies |R_i-1|<=epsilon=10^(-11) for every row, max W0<=10, and exact totals. Symmetry gives identical column marginals. To make a genuinely feasible density, mix with constant 1 using theta=4 epsilon:

    W1=(1-theta)W0+theta,
    r_i=(1-theta)R_i+theta, S1=(1/N)sum r_i,
    W_ij=(W1)_ij+1-r_i-r_j+S1.

Both marginals are now exactly 1. The additive correction has absolute value <=3 epsilon, so W>=epsilon>0, W<=11, |W-W0|<=Delta=50 epsilon=5*10^(-10). If m,m0 are their sum densities, |m-m0|<=Delta because every sum-line mu-length is <=1.

For f(t)=t log t with f(0)=0, x,y in [0,11], |x-y|<=Delta, integrate |f'(t)|=|1+log t| to get |f(x)-f(y)|<=Delta*(2+log11-log Delta). Indeed on [1,11] bound by 1+log11; on (0,1] by 1-log t; the integral of -log t over any subinterval of length <=Delta is at most Delta*(1-log Delta). The convex interpolation phi of log(k!) is Lipschitz on [0,11] with constant <=log12. The objective F(W)=integral W log W dmu^2 + integral [phi(m)-m log m] dnu changes by at most Delta*[3(2+log11-log Delta)+2log12]<100 Delta, since mu^2 has mass 1 and nu mass 2. The last inequality is checked by exact log intervals. W0 need not be normalized; F(W0) is only an algebraic enclosure of the feasible W's objective. Therefore C_*<=F(W0)+100 Delta.

## 2. Exact one-dimensional integrals

The cell center sums are z_s=-2+(s+1)h. A line x+y=z has mu-length (1/N)(1-|z-z_s|/h)_+ inside cell i,j with i+j=s, by elementary interval overlap. Thus m0(z) is exactly the piecewise-linear interpolation of q_s at nodes z_s, with zero at z=-2,2. Likewise the convolution d(z)=integral a(x)a(z-x) dmu(x) is the interpolation of d_s=D_s/(N S^2), also with zero endpoints. The checker verifies d_s<11. Neither interpolation is a quadrature approximation.

By the product form,

    integral W0 log W0 dmu^2
       = (2/N)sum_i R_i log a_i + (1/N)sum_(s:T_s>0) q_s log t_s.

Each grid interval in z has nu-mass 1/N times the mean of the function along its linear segment between adjacent node values. For g(t)=phi(t)-t log t, integrate phi by trapezoids after splitting at integer thresholds. The primitive for t log t is G(t)=t^2 log t/2-t^2/4, G(0)=0; its mean on a segment x!=y is (G(y)-G(x))/(y-x), else x log x.

For a dual lower bound use a=b the positive step potential a_i. The dual inequality (7) of the variational proof holds unchanged for positive bounded measurable potentials bounded away from zero (conditional relative entropy requires only measurability and integrability). Hence

    C_* >= (2/N)sum_i log a_i - integral L(d(z)) dnu,

with L(t)=max_(k>=0)(k log t-log k!), attained at floor(t) with the integer tie. For 0<=t<=1, L(t)=0. Split each interpolation segment at integers; on [k,k+1] the primitive is k(t log t-t)-t log k!. Thus both primal and dual integrals reduce to finitely many logs of rational values and exact arithmetic. Each interval's result is outward rounded to denominator 10^18 before summation.

## 3. Directed rational logarithms

For any positive rational x normalize by a power of 2 to y in [1,2). With u=(y-1)/(y+1), use log y=2 sum_(j=0)^127 u^(2j+1)/(2j+1)+remainder, where 0<=u<=1/3 and the remainder is in [0,2*(1/3)^257/(257*(1-1/9))]. The same formula at y=2 encloses log2. With P=2^256 the remainder is <1/P (exact integer check). Positive multiplications and divisions are rounded down for lower bounds and up for upper bounds on grid 1/P; exponent multiples of log2 use correct signed endpoints. Interval operations on rational scalars preserve enclosure. All accepted inequalities compare Fractions. Diagnostic decimals are not used in acceptance.

The exact run encloses dual lower 0.35251392079117927 and primal upper 0.35281355609479170 (display decimals), proving 35251/100000<C_*<35282/100000.

## 4. Stronger central coefficient

Use the positive degree-ten polynomial a(t) of section 5 of the [central-separation proof](central-xray-not-maximal-agent9.md). Its product Q has marginal D(x) with |D(x)-1|<1/30000, by the frozen certificate's exact marginal F and uniform |F-Q| bound. The random-order entropy upper bound (4) there gives

    limsup_(odd n) (log Z_n-n log n+2n)/n
      <= integral log D dmu - 3 integral_0^1 log a(t) dt
      <= 1/30000 - 3 integral_0^1 log a(t) dt.

The checker reconstructs that certificate and Bernstein coefficients b_i. Differentiation of the Bernstein basis bounds a' by B1=10 max |b_(i+1)-b_i| and a'' by B2=90 max |b_(i+2)-2 b_(i+1)+b_i|. Since a>2/3, |(log a)''|<=(3/2)B2+((3/2)B1)^2. Composite midpoint integration on 1024 equal intervals has error at most this bound divided by 24*1024^2 (Taylor integration). Evaluate a at rational midpoints by Horner, enclose log, subtract the rigorous error. The resulting lower bound for 3 integral log a -1/30000 is >35732/100000 (diagnostic 0.3573295551567311). Subtracting the primal upper bound certifies liminf gap >45/10000. No estimate of the central perfect-matching lower coefficient is used.

## 5. Clarification of the variational lower-bound discretization

The regularized density in section 5 of the variational proof is a finite polygonal step function with uniform coordinate marginals a.e. To avoid endpoint-value conventions in section 4 there, choose x_i=-1+(2i-1)/n+alpha_n, y_j=-1+(2j-1)/n+beta_n, i,j=1,...,n, with |alpha_n|,|beta_n|<1/(2n). Choose shifts to avoid every exceptional vertical, horizontal and diagonal line x+y=constant in the finite subdivision: finitely many forbidden affine lines cannot cover the open (alpha,beta)-rectangle. All coordinates remain in I. Sum labels are still exactly indexed by i+j, so the permutation fibre problem is unchanged. Along each selected line, integrands are bounded and piecewise smooth with uniformly bounded variation; the grid covers the integration interval up to endpoints of length O(1/n). In particular all row/column integrals are 1 and all positive sum-copy integrals are m(z_s), with O(1/n) uniform Riemann errors. This is a direct rigorous choice for both parities.

## Status

The bound depends on the exact variational theorem and original weighted-greedy/central entropy arguments. It is an author-level strengthening, not an independent review. No convergence theorem for iterative scaling, optimizer-shape conjecture or floating-point acceptance is required. Actual optimizer profile, closed form of C_*, first finite counterexample and central-fibre lower asymptotic remain unknown. No count change; independent review and historical priority adjudication required.
