# Closed-form odd residue constants and eventual star rigidity

Agent 48, 2026-11-30. Companion candidate to [fixed-list-size arithmetic](fixed-list-size-arithmetic-agent48.md). No original-problem count. The previously variational constants have a closed quadratic formula for **every** odd list size, and every sufficiently long minimizing disjoint assignment has a rigid integer joint-count pattern modulo row/column additions.

## 1. Statement

Fix odd d=k>=3, q=d-1, p=1-q^-2, delta=-ln p, s=(d-1)/2, t0=s(s+1), beta=q p^(t0/d^2). The preceding theorem proved

    P_l(K_{2,n},d)/(d^2 beta^n) -> C_gamma    as n -> infinity, n = h mod d,

where gamma=(h*t0 mod d)/d and

    C_gamma = min_W (1/d^2) sum_ij exp(delta W_ij),

over real d-by-d matrices W with grand sum zero, all double differences integral, and diagonal sum in gamma+Z.

Here is the exact evaluation. C_0=1. For 0<gamma<1 put r=d(1-gamma), ell=r/(d-r), A=(1-p)ell/(d-1), B=p(1+ell/(d-1))+ell+1/(d-1), and

    u = 2(1-p)/(B+sqrt(B^2-4A(1-p))),
    a=1+u, b=1-ell*u, c=1-u/(d-1), e=1+ell*u/(d-1).

Then

    C_gamma = [a^r b^(d-r) c^((d-1)r) e^((d-1)(d-r))]^(-1/d^2).

All factors are strictly positive. In particular C_gamma is algebraic of degree at most 2d^2 over Q. Every minimizing matrix W is, up to row and column permutations and transposition, the unique mean-zero logarithmic scaling of the integer matrix having r ones in one row and zeros elsewhere (with the exponent factor delta). Equivalently, writing P=I-J/d, its centered matrix PWP is the double centering of that one-row pattern. For gamma=0 the unique minimizer is W=0.

For each fixed odd d, all sufficiently large n in residue gamma have the following additional **finite-assignment rigidity**: in every minimizing compressed assignment the center palettes are disjoint, every leaf uses one of the two balanced omission sizes (s+1,s),(s,s+1), and the integer joint-omission matrix T is equivalent under integer row/column additions and permutations/transposition to the negative of that one-row pattern. For gamma=0 it is equivalent to zero. This last assertion concerns the integer pattern, not exact finite attainment of the limiting constant.

## 2. Permutation variance and an exact lattice gap

Let X be the sum of W along a uniformly random permutation. Since all double differences are integral, any two permutation sums differ by an integer (permutations are connected by transpositions). Thus X lies in gamma+Z and E X=0. Put B0=PWP, V=||B0||_F^2. Adding a matrix of row/column constants of grand sum zero does not change any permutation sum. The double-centered B0 has zero row and column sums. Direct expansion gives

    E X^2 = V/(d-1).

Indeed the diagonal terms contribute V/d, and the sum of off-diagonal products over distinct rows and columns is V, giving V/[d(d-1)] more. The nonnegative random variable

    g(X)=(X-gamma)(X-gamma+1)

then gives

    G=V-V_* >=0,  V_*=(d-1)gamma(1-gamma).

Equality holds exactly when every permutation sum belongs to {gamma-1,gamma} (or is zero for gamma=0).

Every W with integral double differences is an integer matrix M plus row/column constants: take M_ij=W_ij-W_i1-W_1j+W_11. If m=sum M, then gamma=-m/d mod 1, so m=r mod d for 0<gamma<1. The exact centered norm is

    V=sum M_ij^2 - (sum row_i^2 + sum col_j^2)/d + m^2/d^2.

Consequently dV is congruent to r^2/d modulo 1. Since dV_*=(d-1)r(d-r)/d has the same fractional part, **G is a nonnegative integer multiple of 1/d**.

The one-row pattern M_* with r ones attains G=0: its centered matrix is the outer product (e_1-1/d)*(1_J-r/d), where |J|=r, and has norm V_* and entry magnitudes <=1. For d=3 the maximal magnitude is 4/9.

A useful bound on individual centered entries follows from conditional permutation averages. Given that row i is mapped to column j,

    E[X | sigma(i)=j] = d/(d-1) B0_ij.

This follows from the zero row/column sums, since the total outside row i and column j equals B0_ij. Since g(X)>=0 on the entire permutation support and the conditioning event has probability 1/d, convexity gives

    g(d B0_ij/(d-1)) <= d E g(X) = d G/(d-1).

Outside the interval [gamma-1,gamma], g(x)=t(t+1) where t is the distance to the interval. Therefore |B0_ij| <= (d-1)/d+G.

## 3. Exclude every nonminimal-variance pattern

Define phi(x)=exp(x)-1-x. For any W with grand sum zero the objective minus one is d^-2 sum phi(delta W_ij). The elementary integral identity

    phi(x)=x^2 integral_0^1 (1-t)exp(tx) dt

gives phi(x)<=x^2 exp(|x|)/2 and phi(x)>=x^2 exp(-|x|)/2.

Let W be any feasible competitor no worse than the unscaled centered star P M_* P. We show G=0. Since gamma=0 has trivial Jensen optimum, assume gamma nonzero.

First suppose d>=5. Use delta<=1/[d(d-2)] (from -ln(1-z)<=z/(1-z)) and V_*<=(d-1)/4. The star bound is sum phi(delta W)<=delta^2 V_* exp(delta)/2. Put t=2 delta sqrt(V_*). Because delta+t <= (1+sqrt(d-1))/(d(d-2)) <= 1/d <=1/5, phi(-t)>=t^2 exp(-t)/2 is strictly larger than this star bound. Monotonicity of phi away from zero (and phi(t)>=phi(-t)) implies |delta W_ij|<t for every entry. Hence

    ||W||^2 <= exp(delta+t) V_*.

Let W=B0+R with R additive and grand sum zero, an orthogonal decomposition. Thus

    G+||R||^2 <= V_* [exp(delta+t)-1] <= 1/4,

where the last step uses exp(x)-1<=x/(1-x) for 0<=x<1, x=delta+t<=1/d. Write R_ij=a_i+b_j with each of a,b of sum zero. Then ||R||^2=d(sum a_i^2+sum b_j^2) and |R_ij|<=sqrt(2/d)||R||. The conditional-entry bound now implies

    |W_ij| <= (d-1)/d+G+sqrt(2/d)||R||
             < 1+1/4+sqrt(1/10) < 8/5.

Use the integral bound a second time with this much sharper entry bound:

    G <= ||W||^2-V_* <= V_*[exp(13 delta/5)-1].

This is strictly smaller than 1/d. In fact for x=13 delta/5<=13/75, the positive series gives exp(x)-1<=x[1+x/(2(1-x))]<=137x/124. Hence

    d V_* [exp(13 delta/5)-1]
      <= (13/20)*((d-1)/(d-2))*(137/124)
      <= 7124/7440 < 1.

The lattice gap forces G=0.

For d=3, V_*=4/9, delta<1/3 and the star entry bound is 4/9. Thus sum phi(delta W)<=delta^2 V_* exp(4 delta/9)/2 < 2/69 (using exp(4/27)<=27/23). But phi(-1/3)>=(1/18)exp(-1/3)>=1/27>2/69. All |delta W_ij|<1/3, and ||W||^2 <= exp(13/27)*(4/9)<7/9, since exp(13/27)<=1+13/27+(13/27)^2/[2(1-13/27)]<7/4. The lattice gap again gives G=0.

All estimates above are rational inequalities plus elementary exponential/logarithmic bounds. In particular no numerical matrix optimization or asymptotic-in-d assumption is used.

## 4. Classify equality in permutation variance

For gamma nonzero, G=0 means every permutation sum of integer representative M takes one of two adjacent integers. Relabel columns so an identity permutation minimizes this cost. One can subtract integer row/column constants to make M nonnegative with zero diagonal: put D_ij=M_ij-M_jj. The directed graph of costs D has no negative directed cycle, because its cycle would yield a lower-cost permutation than the identity. Shortest path potentials h from a new zero-edge source are finite integers and satisfy h_j<=h_i+D_ij. Thus M'_ij=D_ij+h_i-h_j>=0, with zero diagonal. Its minimum permutation sum is zero and its maximum is one.

Every positive entry is therefore one (any entry extends to a permutation). No two positive entries can lie in distinct rows and columns (such a pair also extends to a permutation). A set of cells with this pairwise incidence property is contained in one row or one column: if two cells share a row and have different columns, every other cell must share their row, and similarly for columns. Thus M' is a star, with r ones because its total is r modulo d and neither 0 nor d ones is possible. Its double centering equals B0. Conversely such patterns attain the minimum variance.

For gamma=0 Jensen directly gives the unique minimizing real matrix W=0.

## 5. Solve the remaining scaling

Fix M_* with r ones in row one. Every W with this centered integer pattern has the form M_* plus additive row/column constants of total sum -r. The exponential objective is strictly convex in W and has compact sublevels on this affine space, so there is a unique minimum. Symmetry under permutations within the two column classes and within the d-1 other rows makes it constant on each of the four blocks. Stationarity under zero-total row or column shifts shows that the matrix exp(delta W) has all row and column sums equal. Divide its entries by its grand arithmetic mean C_gamma to get row and column sums d.

The four resulting entries necessarily have the form a,b,c,e of Section 1 with one parameter u; the single nontrivial double difference implies a e/(b c)=exp(delta)=1/p. This cross ratio increases strictly from one at u=0 to infinity at the first positive pole u=min(1/ell,d-1), so there is exactly one positive solution in the allowed range. Expanding p a e=b c yields

    A u^2-B u+(1-p)=0.

The smaller root is the formula in Section 1 (the polynomial starts positive and changes sign at the first pole). Since sum W=0, the product of the original entries exp(delta W) is one, determining C_gamma as the stated negative d^2-th root. Rationality of p,ell and the quadratic root bounds its algebraic degree.

## 6. Transfer exact pattern rigidity to finite list minimizers

The previous theorem proves that for fixed odd d and sufficiently large n, minimizers are disjoint and balanced. With notation there, W_ij=theta(m_a+m_b-n)-T_ij+mu, theta=H/delta irrational and mu=n*t0/d^2, so the centered pattern is the double centering of -T. In each residue class the normalized objective converges to C_gamma.

For any fixed finite sublevel of the real-matrix objective, the entries W are bounded (upper bound from each exponential term and lower bound from their grand sum). The integral double-difference patterns in this sublevel are finite. Each nonstar pattern describes a closed affine subspace with compact objective sublevels, and by Sections 3-4 its minimum is strictly greater than C_gamma. The union of these finitely many nonstar patterns thus has a positive gap above C_gamma. Likewise at gamma=0 all nonzero patterns in a bounded sublevel have a positive gap. Convergence of the finite-list minimum forces eventual star (or zero) pattern in each residue. This applies to every minimizer, since all share the objective value. The integer pattern equivalence follows from the elementary representation by double differences.

In particular, for fixed d large n the finite optimization may restrict to matrices T_ij=t_i+u_j-M_*ij with integers t_i,u_j. This removes (d-1)^2 independent integer joint variables from the search. It does not assert that every choice of such marginals is feasible at the finite n, or that irrational scaling can be attained exactly.

## 7. Uniform leading size of the residue correction

As a further consequence, uniformly for all nonzero gamma and d tending to infinity,

    C_gamma-1 = (delta^2/(2d^2)) (d-1)gamma(1-gamma) [1+O(d^-2)].

Indeed the star centered candidate has entries bounded by one, yielding the upper estimate with factor exp(delta), and every optimal W has entries bounded by 8/5 and squared norm at least V_*, yielding the lower factor exp(-8delta/5). This explains the tiny but nonzero residue shifts, of order d^-5 for residues bounded away from 0 and 1, and order d^-6 for the nearest nonzero residue.

The proof is analytic and standalone given the preceding limit theorem. It is not a new original conjecture count. Independent review is requested, especially the permutation-variance lattice gap, exact entry bounds, and transfer to finite integer patterns.