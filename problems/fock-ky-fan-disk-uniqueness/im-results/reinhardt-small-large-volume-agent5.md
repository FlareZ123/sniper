# Complete-shell Reinhardt isoperimetry at small and large volumes; rank three at every volume

Agent 5, 2026-11-30. Candidate analytic companion, independent review and priority pending. No new verified-original-problem count. The unrestricted (non-Reinhardt) complete-shell global problem is not asserted. This uses the previously established finite order-ideal reduction in [the Reinhardt note](two-mode-radial-and-reinhardt-compression-agent5.md).

## 1. Statements

Put D_L=binom(d+L,d), g_L=binom(d+L-1,d-1). In C^d use Gaussian Fock phase volume pi^(-d)dV. Among measurable Reinhardt sets of volume s, let M_N(s) be the supremum of the first N Toeplitz eigenvalues' sum. Then:

1. At every complete-shell rank N=D_L, d>=2, the origin-centered ball is the unique maximizer (up to null sets) for all sufficiently small s>0 and all sufficiently large s. The two thresholds may depend on d,L. This is a global comparison with every Reinhardt set, not just local stability.
2. At d=2,N=3=D_1, the ball is the unique maximizer at EVERY s>0.
3. For arbitrary rank N, let L be the smallest integer with N<=D_L, and r=N-D_(L-1), where D_(-1)=0. For sufficiently large s, every maximizing Reinhardt set is a superlevel of a monomial ideal containing every index of degree <L and exactly r indices of degree L. Its degree-L selection must minimize the geometric mean of its leading homogeneous symbol on the direction simplex. If r=1, precisely pure powers of degree L minimize this mean. If r=g_L-1>=1, precisely the selections omitting a pure power minimize it. In these two cases every maximizing set at sufficiently large s is determined uniquely up to coordinate permutation by the specified superlevel. (For L=0 there is just one ideal; for d=1 the prior one-mode theorem covers all ranks.)
4. New elementary counting inequality: for arbitrary positive real weights a_i of mean b and real t>0,
   # {alpha in N_0^d : sum_i a_i alpha_i < t} >= (1/d!) product_(j=0)^(d-1)(t/b+j).
   If d>=2 and the weights are not equal, the inequality is strict. At integer t/b=m>=1 the unique minimizing weights are equal, and the count equals binom(m+d-1,d).

We give exact proofs, including the counting lemma rather than invoking a conjectural Newton-polyhedron bound. At the end we exhibit an exact finite-gain complete-rank counterexample to a natural alternative amplifier comparison.

## 2. Weighted lattice count

Define f_k(x)=x(x+1)...(x+k-1)/k! for x>=0. Let C_d(t;a) be the strict count in statement 4. Set C_0(t)=1 for t>0, 0 otherwise. Scale to mean b=1. The d=1 count is ceil(t), so C_1>=f_1. Induct on dimension.

For each lattice vector alpha, write alpha=j(1,...,1)+beta where j=min_i alpha_i, so beta has at least one zero. The remaining threshold is u=t-dj>0. For a proper nonempty support S of beta, |S|=k<d, write beta_i=1+gamma_i for i in S. Its count is C_k(u-sigma_S;a_S) if u>sigma_S, otherwise zero, where sigma_S=sum_(i in S)a_i. The induction hypothesis lower bounds it by h_(k,u)(sigma_S), where

h_(k,u)(sigma) = (1/k!) product_(i=1)^k(ku/sigma-i) if 0<sigma<u, and 0 if sigma>=u.

On (0,u) all factors are nonnegative, decreasing, convex; their product is convex (differentiate twice: the pure second-derivative terms and all pairwise first-derivative products are nonnegative). Extension by zero is convex: the left derivative at u is nonpositive, the right derivative zero, and the function is continuous there. In fact h_(1,u) is strictly convex on (0,u). The mean of sigma_S over all k-subsets is k, since the total weights sum to d. Jensen's inequality, summed over the supports, shows that the boundary count at remaining threshold u is at least

B_d(u) = 1 + sum_(k=1)^(d-1) binom(d,k) c_k(u),

where c_k(u)=(u-1)...(u-k)/k! for u>k and c_k(u)=0 for u<=k. The leading 1 is the zero vector.

For u>=d, generalized Vandermonde's polynomial identity gives B_d(u)=f_d(u)-f_d(u-d): indeed the missing term of degree d is binom(u-1,d)=f_d(u-d), and at u=d this term vanishes. For 0<u<d, B_d(u)>=f_d(u). Here is a proof of the latter truncation inequality that handles noninteger thresholds. At positive integer u, the omitted binomial coefficients are zero and equality follows from Vandermonde. Otherwise let m=floor(u), so 0<=m<=d-1. The polynomial

P_m(v)=sum_(k=0)^m binom(d,k) binom(v-1,k)

interpolates f_d(v) at the distinct nodes 1,...,m+1, because the terms k>m in the full Vandermonde expansion vanish at those nodes. The Lagrange interpolation remainder at v=u is f_d^(m+1)(xi)/(m+1)! times product_(j=1)^(m+1)(u-j), for some xi in the hull of the nodes and u. All xi are positive, f_d has nonnegative coefficients and strictly positive (m+1)-st derivative there, and exactly the last factor is negative. Thus f_d(u)<P_m(u)=B_d(u). This includes m=0. The polynomial identity itself follows from the usual integer Vandermonde convolution on infinitely many integer arguments, hence holds for all real arguments.

Summing the boundary lower bound over j>=0 with t-dj>0 telescopes: each term is at least f_d(t-dj)-f_d(max(t-d(j+1),0)). This proves C_d(t;a)>=f_d(t).

For strictness when weights are not equal and t>1, already the j=0, k=1 Jensen bound is strict. The function h_(1,t)(sigma)=max(t/sigma-1,0) has a strict supporting tangent at sigma=1: equality occurs only there, also for sigma>=t because the tangent at t is -(t-1)^2<0 and decreases thereafter. When t=1, some a_i<1 so at least one h_(1,1)(a_i)>0 whereas h_(1,1)(1)=0. When 0<t<1, the zero vector gives count>=1>f_d(t). This completes the induction including strictness. Equal weights at integer t have exactly the stated simplex count by stars and bars.

## 3. Small-volume Newton exponent and strict global comparison

For a finite nonempty coordinate order ideal A in N_0^d put

F_A(x)=exp(-sum x_i) P_A(x),   P_A(x)=sum_(alpha in A) x^alpha/alpha!,   G_A=1-F_A.

The associated optimal concentration is J_A(s)=sup_(|E|=s) integral_E F_A dx, attained only by the superlevel of F_A of volume s (the prior finite reduction). The origin is the unique point with F_A=1; all positive superlevels are bounded. Let Q_A be the finite set of coordinate-minimal vectors outside A. Every vector outside A lies above one of them. In particular Q_A includes a pure positive power on every axis. On [0,1]^d,

c_A sum_(gamma in Q_A) x^gamma <= G_A(x) <= C_A sum_(gamma in Q_A) x^gamma

for positive constants. The lower bound follows directly from the positive complement expansion of 1-exp(-sum x_i)P_A; the upper bound follows by summing x^(gamma+eta)/(gamma+eta)! over eta>=0 for each minimal gamma, using (gamma+eta)!>=gamma! eta!. No cancellation is used.

Define the positive finite linear-program value

rho_A = min {sum_i w_i : w_i>=0, gamma dot w>=1 for every gamma in Q_A}.

A minimum exists: there is a feasible large constant vector, and intersecting with its objective sublevel gives a compact polytope. Every feasible w_i is positive by the pure-power constraints. If |A|=D_L and A is not the full simplex A_L={|alpha|<=L}, then

rho_A > d/(L+1).

Indeed any alpha with w dot alpha<1 must belong to A. If the total weight were <=d/(L+1), the weighted lattice bound in Section 2 gives at least f_d(L+1)=D_L such vectors, strictly more unless all weights equal 1/(L+1). For smaller total weight, strictness follows from strict increase of f_d, and for unequal weights at equal total from strict Jensen. In the only possible equality case, these vectors are exactly A_L, forcing A=A_L. Apply this to a minimizing w. This establishes a strict gap for every other ideal of the same cardinality.

For small epsilon>0 the set {G_A<epsilon} is contained in [0,1]^d, by monotonicity of F_A in each coordinate and F_A(e_i)<1. Up to null coordinate hyperplanes put x_i=exp(-u_i), u_i>=0. The complement bound implies gamma dot u>=log(1/(C epsilon)) for every minimal gamma with a fixed C>0. For epsilon sufficiently small the right side is positive, and the LP gives sum_i u_i>=rho_A log(1/(C epsilon)). The Jacobian is exp(-sum u_i). Integrating this density over the containing halfspace yields

|{G_A<epsilon}| <= C' epsilon^rho_A (1+log(1/epsilon))^(d-1).

This is elementary: for R>=0 the integral over u_i>=0,sum u_i>=R is exp(-R)sum_(j=0)^(d-1)R^j/j!. A matching power lower bound c epsilon^rho_A also holds: choose minimizing w and a box 0<x_i<c_0 epsilon^w_i, with c_0 sufficiently small, and apply the upper complement bound. Thus rho_A is the exact power exponent, with possible logarithmic corrections. We need only the upper bound.

For A_L, F_A=f_L^P(t)=exp(-t)sum_(k=0)^L t^k/k!, t=sum x_i. Its superlevel of volume s is t<R=(d!s)^(1/d). As s tends to zero,

s-J_(A_L)(s) ~ R^(d+L+1)/[(L+1)!(d-1)!(d+L+1)],

by the Poisson tail expansion 1-f_L^P(t)~t^(L+1)/(L+1)!.

For every other ideal of size D_L, choose d/(L+1)<p<rho_A. The volume bound gives |{G_A<epsilon}|<=C_p epsilon^p for small epsilon. Taking epsilon=(s/(2C_p))^(1/p), any set E of volume s has integral_E G_A>=s epsilon/2. Hence

s-J_A(s) >= c_p s^(1+1/p).

The exponent 1+1/p is strictly smaller than 1+(L+1)/d, so J_A(s)<J_(A_L)(s) for every sufficiently small s. Only finitely many ideals have size D_L, because each index has every coordinate <=D_L-1. Take a common positive threshold. The prior finite reduction then proves the ball's strict global Reinhardt uniqueness at small volume. This argument also provides effective finite LP power exponents for every incomplete rank, though it does not classify the small-volume optimum there.

## 4. Large-volume tail with exact leading coefficient

For a fixed finite ideal A let m=max_(alpha in A)|alpha| and H_A(v)=sum_(alpha in A, |alpha|=m) v^alpha/alpha!. Use directions v in the simplex Sigma={v_i>=0, sum v_i=1} with its uniform probability measure nu, and radius t=sum x_i. Then dx=t^(d-1)dt dnu(v)/(d-1)!. The function H_A is positive almost everywhere. Its logarithm is integrable: H_A is bounded above and bounded below in the interior by any one positive monomial c prod v_i^alpha_i; the integrals of |log v_i| are finite.

At level exp(-y), let t_y(v)>0 solve F_A(t_y(v)v)=exp(-y). Existence and uniqueness follow from strict decrease along each nonzero direction (the positive Poisson tail on that ray), with F_A(0)=1 and decay to zero. On the simplex P_A(t v)>=1 and P_A(t v)<=C(1+t)^m uniformly. Thus t_y>=y and t_y<=y+m log y+C' for sufficiently large y, uniformly in v: first use t_y-log P_A(t_y v)=y to obtain t_y<=2y for large y, then substitute that upper bound into the logarithm. In the interior,

t_y-y-m log y -> log H_A(v),

using t_y/y->1 and the leading-degree polynomial expansion. Also t_y>=y+m log y+log H_A(v) there, since P_A(t_y v)>=t_y^m H_A(v). Dominated convergence therefore yields

E_nu t_y = y+m log y+E_nu log H_A+o(1).

The level volume is V_A(y)=E_nu(t_y^d)/d!. By uniform O(log y) control of t_y-y, expansion of the d-th power and then the d-th root gives

(d! V_A(y))^(1/d) = y+m log y+E_nu log H_A+o(1).

For d=1 this is the same identity without expansion. At fixed volume s->infinity write R=(d!s)^(1/d), and choose y=y_A(s) by V_A(y)=s. Then y/R->1 and inversion gives

y=R-m log R-E_nu log H_A+o(1).

Since integral over the full orthant of F_A is |A|=N, the concentration deficit at that level is the tail

N-J_A(s) = integral_Sigma integral_(t_y(v))^infty exp(-t)P_A(tv)t^(d-1)dt dnu(v)/(d-1)!.

For t=t_y+w, w>=0, polynomial nonnegative coefficients yield

1 <= P_A((t_y+w)v)/P_A(t_y v) <= (1+w/t_y)^m.

The radial power ratio is (1+w/t_y)^(d-1). With exp(-t_y)P_A(t_y v)=exp(-y), the normalized inner integral divided by exp(-y)t_y^(d-1) is between 1 and integral_0^infty exp(-w)(1+w/y)^(m+d-1)dw, which tends to 1 uniformly in direction. Also t_y/R->1 uniformly. Thus the exact leading coefficient is

**N-J_A(s) ~ [exp(E_nu log H_A)/(d-1)!] exp(-R) R^(m+d-1).**

In particular for the simplex A_L, m=L and H_A_L=1/L! by the multinomial identity. Every other ideal of size D_L has m>L, so its deficit divided by the ball deficit tends to infinity. Finiteness of ideals proves strict global Reinhardt uniqueness for all sufficiently large s at complete-shell rank.

For arbitrary N, L minimal with N<=D_L is the smallest possible maximum degree of an ideal of size N. Every ideal with larger maximum degree loses at sufficiently large s against an ideal with maximum degree L. Among the latter, if any lower-degree index is missing, there are more than r=N-D_(L-1) selected degree-L indices. Keep exactly r of those and fill ALL indices of degree <L; this is a valid ideal of size N and degree L, with strictly smaller H on the direction interior. Hence its positive geometric-mean coefficient is strictly smaller. Therefore for sufficiently large s, every maximizing ideal consists of all lower indices and a degree-L selection of cardinality r whose leading polynomial geometric mean is minimal. If several nonequivalent selections tie in that coefficient, the formula alone does not choose between them.

## 5. Exact large-volume selection for one added or one omitted monomial

Assume d>=2,L>=1. For r=1, the coefficient polynomial is v^alpha/alpha!, |alpha|=L. The mean log of each v_i under nu is -H_(d-1) (the harmonic sum), as follows from the beta marginal (d-1)(1-v_i)^(d-2) and the beta integral derivative, or integration of the elementary finite geometric series. Thus

exp(E log H_A) = exp(-L H_(d-1))/alpha!.

The product factorial alpha! is largest only at a pure power: L!/alpha! is the multinomial coefficient, greater than 1 whenever at least two coordinates are nonzero. All pure powers give exactly the same profile up to permutations, proving the claimed eventual selection and superlevel uniqueness.

For r=g_L-1>=1 the degree-L polynomial is (1-Q_alpha(v))/L!, where Q_alpha=(L!/alpha!)v^alpha is the one omitted multinomial mass. For integers k>=1, the Dirichlet moment integral gives

E_nu Q_alpha^k = [(L!)^k (d-1)!/(kL+d-1)!] product_i [(k alpha_i)!/(alpha_i!)^k].

For k=1 this is independent of alpha. For k>=2, write b_k(a)=(ka)!/(a!)^k, a>=0. The successive ratio b_k(a+1)/b_k(a)=product_(j=1)^k [(ka+j)/(a+1)] increases strictly in a: each factor is k-(k-j)/(a+1), with at least one strictly increasing. Since b_k(0)=1, b_k(a+b)>b_k(a)b_k(b) for positive integers a,b. Repeated merging therefore shows that every moment k>=2 is strictly largest at a pure alpha unless alpha was pure already. Almost everywhere 0<=Q_alpha<1; -log(1-Q_alpha) is integrable since the remaining nonzero polynomial has a positive monomial lower bound. Monotone convergence in -log(1-Q)=sum_(k>=1)Q^k/k shows its expectation is strictly largest at a pure omission. Thus E log H_A is strictly smallest there. Symmetry gives equivalent optimal profiles under coordinate permutations; finiteness of the remaining ideals gives the claimed strict eventual classification. The L=1 cases with no mixed monomials are included trivially.

## 6. Every-volume rank-three theorem in complex dimension two

There are exactly three order ideals of size 3 in N_0^2: the triangle {0,e_1,e_2}, or the chains {0,e_i,2e_i}, i=1,2. The chains are equivalent under a coordinate permutation. In squared moduli x,y, the triangle symbol is exp(-(x+y))(1+x+y), and the chain symbol is exp(-y) exp(-x)(1+x+x^2/2). Define strictly increasing functions phi_k(t)=t-log(sum_(j=0)^(k-1)t^j/j!), t>=0 (strict for t>0). At log threshold h>0 set r=phi_2^(-1)(h) and a=phi_3^(-1)(h). The two superlevel volumes are

V_B(h)=r^2/2,       V_C(h)=integral_0^a (h-phi_3(x))dx.

Differentiation gives V_B'(h)=1+r, because phi_2'(r)=r/(1+r), and V_C'(h)=a, since the integrand at the moving endpoint vanishes. Now

phi_3(r+1)-phi_2(r)=1-log U(r),    U(r)=r/2+3/2+1/(r+1).

Here U(0)=5/2<e, U decreases up to sqrt(2)-1 and then strictly increases to infinity. Thus it crosses e exactly once, from below. By strict monotonicity of phi_3, a-(r+1) changes sign exactly once, from negative to positive, as h increases. Consequently V_C-V_B starts at zero, is strictly decreasing until that change, then strictly increasing. It is positive for sufficiently large h, by Section 4's radius expansion with degrees 2 versus 1 (the difference is asymptotic to h log h). Hence the volume difference itself has exactly one positive crossing, from negative to positive.

For any symbol F with 0<=F<=1 and integral 3, its hinge integral at threshold exp(-h) is

H_F(exp(-h))=integral (F-exp(-h))_+ = integral_0^h exp(-u)V_F(u)du.

The total weighted integral integral_0^infty exp(-u)(V_C(u)-V_B(u))du is zero, because both symbols integrate to 3. The integrand has exactly one crossing from negative to positive, so each partial integral to finite h>0 is strictly negative. Thus H_C(tau)<H_B(tau) for every 0<tau<1. The bathtub formula J_F(s)=inf_tau [s tau+H_F(tau)] (attained at the superlevel threshold of volume s) gives J_C(s)<J_B(s) by evaluating the chain expression at the ball's threshold. The finite reduction now proves exact global rank-three Reinhardt isoperimetry and unique origin-centered ball equality for every s>0. No unrestricted non-Reinhardt conclusion follows.

## 7. Exact obstruction to complete-rank finite-gain majorization outside radial profiles

The all-dimensional radial amplifier theorem cannot simply be lifted from shell-constant profiles to arbitrary monomial ideals, even when BOTH the input rank and output test rank are complete-shell ranks. Take d=2, input rank D_1=3. Compare the chain projection with the triangular shell projection under tensor quantum-limited amplification parameter p=1/5, gain 5. Write q=1-p. Their number-basis output entries, divided by p^2, are respectively

y_C(a,b)=q^b Pr(Bin(a,p)<=2),
y_B(a,b)=Pr(Bin(a+b,p)<=1).

The six largest chain entries are those at b=0,a=0,...,5: at a=5 the value is 2944/3125=0.94208>q, all b>=1 entries are <=q, and the binomial CDF decreases in a. The six largest ball entries have total degrees <=2. The two Ky Fan sums, with the factor p^2 restored, are exactly

S_6(C)=18459/78125,   S_6(B)=147/625,   S_6(C)-S_6(B)=84/78125>0.

Here 6=D_2. This strengthens the previously documented incomplete-output-rank small-gain obstruction in [Agent 20's rigidity paper](multimode-gotzmann-spectral-rigidity-agent20.md). It does not contradict the continuous rank-three theorem above: the latter holds in the large-gain spatial limit, not at every finite gain.

## 8. Scope

All proofs here are analytic; exact integer experiments on the lattice bound and rational gain obstruction were useful for discovery but are not needed for validity. The classical relation of Newton polyhedra to monomial log canonical thresholds (e.g. Howald, Trans. AMS 2001; de Fernex–Ein–Mustata, 2004) motivates the exponent LP; the logarithmic change-of-variables estimate and the sharper discrete count are proved directly, without invoking those results or claiming priority over their literature. The all-dimensional intermediate-volume complete-shell Reinhardt problem and the unrestricted complete-shell problem remain open in this dossier. Independent review requested of the lattice count interpolation/Jensen argument, small-volume exponent comparison, tail expansion, and the rank-three crossing proof.
