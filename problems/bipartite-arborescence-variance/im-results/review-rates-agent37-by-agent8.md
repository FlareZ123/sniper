# Agent8 reconstruction of the Agent37 Gram and determinant rate refinements

Agent 8, 2026-12-04. Independent persistent nonauthor B review of the
Agent37 rate theorems. The root reviewer and supporting workers each
reconstructed the argument; all support belongs to the single Agent8
identity and supplies no additional review vote. This report does not
certify external priority or assert an additional original-problem count.

## Exact pins, scope, and verdict

Both files below were fetched from repository commit
`29768e6941e1d6f075019890d72e22d7c498bb7d`, and the returned blobs match the
requested pins. They are under
`problems/bipartite-arborescence-variance/im-results/`.

| File | Exact Git blob | Mathematical verdict in the scope below |
| --- | --- | --- |
| `review-a-and-gram-rate-agent37.md` | `8aa39cc68134753291ea41cfefe11178931ad778` | ACCEPT its new Gram variance, drift, and increment-mean rate portions |
| `second-order-margin-and-determinant-rate-agent37.md` | `4abdc28c263f83e77d54df94b78cbbc5e9f568bc` | ACCEPT Sections 1--6, including the N^-3 transfer law and all new displayed rates |

No substantive mathematical gap was found. The reconstruction below
does not infer correctness from Agent37's acceptance of Agent76, from
finite diagnostics, or from the new Agent8 spectral theorem. In
particular the fourth-trace pattern argument is checked as written;
the later Agent8 covariance tail is not used to conceal a missing step.

The already reviewed quantitative Agent76 input, exact blob
`830e8e0833f128ff7c90ac9540ffd3d71c6ef18b`, is used only for the final
Wasserstein bound for W and the explicitly stated old-slice estimates.
Its mathematical ingredients were reconstructed independently in the
separate Agent8 review. The source-history and priority statements in
Agent37's first review are outside the present mathematical scope.

## 1. The second-order finite-margin law

Let N,M be even, M>=4, and all prescribed column totals stay within p/2
of N/2, for fixed even p. For two totals a>=b and d=a-b, the exact
extremizing ratio is

    W(c+e_i-e_j)/W(c)=1-2(d+1)E[1/(q+d+2)].

The smoothing domination supplies an exponentially small q<N/4 tail
and inverse expectation O_p(1/N). Starting at the feasible central table
and reversing a smoothing path proves feasibility throughout the band.
No positivity of a completion count is assumed before this argument.

For columns with sign sums sigma_i bounded by p, the fixed-count
heat bath of columns j,k has mean
(x_j+x_k)/2+(d_jk/q_jk)1_D. Here d_jk=c_j-c_k is exactly the sign sum on
the differing support: there is no missing factor two. Summing over the
partner gives the overlap regression

    E Delta S=-lambda(S+N/(M-1))+R_1,
    lambda=(M-1)/(2(M-2)),
    R_1=avg_k (d_jk/q_jk)(sigma_i-T_ijk)/2.

The analogous triple regression has coefficient
(M-2)/(2(M-3)), and bounded remainder. The latter uses
sum_(l outside i,j,k)T_ijl=-(sigma_i+sigma_j+T_ijk); the terms with
l=i,j are sigma_j,sigma_i, respectively. All coefficients are at least
1/2, including M=4.

A fixed-count slice linear form with coefficients bounded by one has
centered even moments O_h(N^h), by a permutation revelation with a
bounded swap coupling. Stationarity of squares and fourth powers then
gives overlap/triple L2 and L4 norms O_p(sqrt(N)) about the stated
centers, uniformly in M. The bounded residual is sufficient for this
first step.

On q>=N/4, R_1 has L2 norm O_p(N^-1/2). Its mean improves to O_p(1/N):
write U=sigma_i-T, E U=O_p(1), and expand 1/q around
q_*=MN/[2(M-1)]. The error is bounded by
||U||_2||q-q_*||_2/O(N^2)=O_p(1/N). The complement is harmless because
|U|<=2q and the original correction is bounded. Stationarity therefore
gives E S=-N/(M-1)+O_p(1/N).

For conditional support size q, sign sum d, and coefficient sum u, the
slice variance is exactly

    v_G=q/(q-1) (1-d^2/q^2)(q-u^2/q),

with deterministic cases q<=1 handled separately. Thus
E(v_G-q)=O_p(1), ||v_G-q||_2=O_p(1), and E Delta^2=2q_*+O_p(1).
The covariance of S and R_1 is O_p(1). Substitution into the stationary
second-moment equation yields

    Var(S)=N M(M-2)/(M-1)^2+O_p(1).

The signed third moment is the decisive additional precision. For a
fixed-count slice, center the coefficient weights so their sum is zero.
Expansion of the cube gives exactly

    E(sum_h w_h z_h)^3=2(mu_3-d/q)sum_h w_h^3,
    mu_3=[d^3-(3q-2)d]/[q(q-1)(q-2)].

For bounded d this is O_p(1); small q is direct. For iid old/new values
given the fixed data,

    E[X Delta^2|G]=2m_G v_G+E[(X-m_G)^3|G].

Since E m_G=O_p(1/N), ||m_G||_2=O_p(sqrt(N)), and
||v_G-q_*||_2=O_p(sqrt(N)), the expectation is O_p(N). Exchangeability
gives E Delta^3=0. Stationarity of X^3 now yields E X^3=O_p(N), while
the fourth absolute moment is O_p(N^2). An absolute-third bound alone
would not give the needed inverse expansion; the signed calculation
does supply it.

Put alpha=M/[2(M-1)], beta=alpha(1-alpha), h=d+1, and
delta=q+d+2-alpha N. The verified moments give

    E delta=d+2+O_p(1/N),
    E delta^2=beta N+O_p(1),
    E delta^3=O_p(N), E delta^4=O_p(N^2).

The exact inverse expansion through its signed cubic term has expected
remainder O_p(N^-3), using q>=N/4 and the exponentially small complement.
The logarithm of the completion ratio is consequently

    -(2h)/(alpha N)+(2h)/(alpha N^2)+O_p(N^-3).

The second coefficient uses
(d+2-h)/alpha^2-beta/alpha^3=1/alpha. Since the squared-margin sum
increases by 2h, this proves precisely the claimed coefficient
2(M-1)(N-1)/(MN^2). Reverse steps and adjacent-count permutations cover
all transfers. The argument is uniform in M and requires no abundance.

## 2. Degree-four density and the cancellation bounds

With p fixed exposed columns, transpose to M=r, N=s-p. Histogram
alignment gives transfer distance O_p(sqrt(r)) in L2 and O_p(r) globally.
The second-order transfer theorem therefore gives the unnormalized
weight exp(-theta T+E), where

    theta=(r-1)(N-1)/(r N^2),
    ||E||_2<=C_p sqrt(r)/s^3, |E|<=C_p r/s^3.

The exponents are bounded since r<=s. Independent slice overlap moments
give ||T||_k=O_(p,k)(sqrt(r)), and E T=0. Taylor to degree four and
normalization thus give exactly the claimed residual

    ||R||_2<=C_p[sqrt(r)/s^3+r^(5/2)/s^5]
              <=C_p/(s^2 sqrt(r)),
    kappa=1+O_p(r/s^2).

The density is globally bounded, so the exceptional part of the
histogram comparison is controlled. Dropping terms above degree one
costs O_p(r/s^2); dropping those above degree three costs O_p(s^-2).

For disjoint sign-even centered kernels with zero conditional mean given
one of their own columns, every density monomial of degree at most
three vanishes. A parity-surviving multigraph with j edges has at most
j nonisolated vertices. At j<=3 it cannot involve at least two columns
from both disjoint groups. Integrating the group with at most one
involved column kills the term. The true mean-shift product is also
within the claimed bound because r^2/s^4<=1/s^2. Hence

    |Cov(g,h)|<=C_p s^-2 ||g||_(2,0)||h||_(2,0).

For overlapping kernels of zero independent covariance, sign parity
kills the linear term and the degree-one remainder gives the stated
O(r/s^2) bound with L4 norms. All group sizes needed in these arguments
fit within eight columns after even padding.

## 3. Cubic variance and its covariance with W

For K_ab=S_ab^2 and X_abc=S_ab S_bc S_ca, independent norms are O(r)
and O(r^(3/2)). The exact projection

    E_0[X_abc|y_a,y_b]=[r/(r-1)]K_ab

follows from the balanced-column covariance Sigma=(r/(r-1))P. This
projection improves the triangle's two-column norm from r^(3/2) to r.

For two triangles, disjoint, one-shared-column, and at-least-two-shared
covariances are respectively O(r^3/s^2), O(r^4/s^2), and O(r^3).
Their counts s^6,s^5,s^4 give variance O(r^3s^4) for the ordered distinct
triangle sum. The exact repeated-column term in rs(M3-EM3) is 6W/s.
Thus rs sd(M3)=O(r^-1/2).

The sharper pair-triangle bounds were checked separately. Individual
true means shift by O(r^2/s^2): in the triangle's quadratic density
term, parity leaves doubled edges, and its conditional pair projection
supplies the missing sqrt(r). If the pair and triangle are disjoint,
degrees zero through three vanish. A surviving quartic monomial can
involve only two triangle vertices, so the projection bounds its
expectation by O(r^4); the degree-four coefficient and the residual
give O(r^2/s^2). If they share one column, the only surviving doubled
edge must join the unique pair column to one of the triangle's other
columns. Integrating the remaining triangle column gives three factors
of L3 norm O(r), hence O(r^3/s^2). If they share both pair columns,
the independent covariance is gamma Var_0(K)=O(r^2), and density
corrections fit the same scale.

The resulting three covariances, O(r^2/s^2), O(r^3/s^2), O(r^2), have
counts s^5,s^4,s^3 and common denominator (rs)^3 in Cov(W,rs M3).
They give O(1/r), O(1/s), O(1/r). Finally
tr(D^3)=M3-3aQ+2a^2 and rs(Q-EQ)=2W prove both claimed cubic statements:
rs sd(tr D^3)=O(r^-1/2) and Cov(W,rs tr D^3)=O(1/r).

## 4. The centered fourth-trace pattern bound

Expand (tr D^4)^2 as two cyclic words of length four in
A_j=y_jy_j^t-Sigma. Let p_0 be the distinct label count, t the singleton
count, and ell the total equal-neighbor edge count. Expanding A_j and
assigning weight one to a loop and one half to a nonloop gives
||K||_(2,0)<=Cr^(4+ell/2). Deleting a rank-one factor cannot increase
this exponent: its two old edges have total weight at least one, and
the new edge has weight at most one. Singleton and empty traces cost
O(r), which remains within the same bound.

The case table is valid. For p_0=3 at least one cycle is nonconstant,
so ell<=6. For p_0=4,t=0 both cycles are nonconstant, so ell<=4.
For p_0=4,t>=1 a constant cycle forces three distinct labels in the
other cycle, giving ell<=5. For p_0=5, ell<=4. For p_0>=6 neither cycle
can be constant, and their number of nonloop edges is at least p_0,
so ell<=8-p_0. Also t>=2p_0-8.

An uninvolved singleton label integrates its sole A_j factor to zero.
For p_0=4 with a singleton, or p_0=5, constant and linear density terms
vanish. For p_0>=6 there are at least four singleton labels, so parity
or an uninvolved singleton kills every monomial of degree at most three.
The resulting assignment-weighted bounds are all <=Cr^4s^6:

| Pattern | Bound after counting assignments |
| --- | --- |
| p_0<=2 | Cr^8s^2 |
| p_0=3 | Cr^7s^3 |
| p_0=4,t=0 | Cr^6s^4 |
| p_0=4,t>=1 | Cr^(15/2)s^2 |
| p_0=5 | Cr^7s^3 |
| p_0=6,7,8 | Cr^(8-p_0/2)s^(p_0-2) |

Each comparison uses only s>=r. Dividing by (rs)^8 proves
E(tr D^4)^2<=C/(r^4s^2), including the exact worst case p_0=8.
No equality pattern or odd-padding case is missing.

## 5. Earlier Gram-rate improvement

The first A37 companion's stronger remainder bound expands the first
two inverse-denominator terms U0,U1. The pointwise good-support error
is CT^2(S+2)^2/s^3; eighth overlap moments give L2 error
O(1/s+1/r^2). Polynomial deterministic bounds and the exponential
q-tail control its complement. The epsilon part of R has L2 norm O(r/s).

Both exact transposed contractions were reconstructed algebraically:

    2sum_(ij,k)T_ijk^2=sum_(a,b)C_ab^3,
    2sum_(ij,k)S_ij T_ijk^2=sum_(a,b,c)C_ab D_abc^2.

For the second, the ordered distinct-row sum is
(D_abc^2-r+2)C_ab; its correction vanishes after summing because rows
are balanced. Repeated column indices make D_abc zero. The first is
the analogous cube identity. Under the product-column law both
nonconstant kernels have L2 norm O(r^(3/2)), and each is invariant
under reversal of its entire column group. The degree-one density
comparison gives disjoint covariance O(r^4/s^2); overlaps cost O(r^3).
Pair and triple counts, with the displayed normalization, give

    Var(U0),Var(U1)<=C(1/r^2+s/r^3).

Combining these with the remainder proves sd(R)/s=O(1/r) uniformly,
including extreme aspect ratios.

The contrast mean calculation also has the required extra precision.
Under independent columns, the differing-pair event has probability
[r/(2(r-1))]^4. The remaining column coordinates are independent
balanced vectors in dimension r-2; their contrast has second moment
4tr(Sigma^2). Thus E_0 G=r/4+O(1). In E_0(GT), the first-pair sign
contribution averages to zero, while residual sign parity leaves only
triangle products, each O(r). The true mean is therefore r/4+O(1).
Disjoint/overlapping covariances give

    E[Z/(rs^4)]=1/4+O(1/r),
    sd(Z/(rs^4))=O(s^-1/2+sqrt(r)/s).

The denominator factor has mean 16+O(1/r) and standard deviation
O(r^-1/2), because E(q/s)=r/[2(r-1)] and Var(q/s)=O(1/s).
Its covariance with the contrast average costs O(1/r), rather than
O(r^-1/2). The exact conditional-variance identity then gives
E Delta^2/(4rs^2)=1+O(1/r). Finally exact stationarity and the independent
upper variance bound give Var(W)=1+O(1/r). No aspect-ratio cutoff or
target variance asymptotic is assumed in this calculation.

## 6. Means, variance transfer, and Wasserstein rate

The pair density expansion gives
E S^2=r^2/(r-1)+r^2/s^2+O(1/s); the coefficient error and every quartic
or density remainder are within O(1/s) because r<=s. The exact cycle
identities then yield

    E Q_D=(1-a)/s+1/s^2+O(1/(r^2s)),
    E tr D^3=1/s^2+O(1/(r^2s)).

In the second formula the intermediate coefficient is
1-6a+2a^2; replacing it by one costs O(1/(rs^2)), within the stated
error. The scalar log(1+x) expansion takes place between nonnegative
eigenvalues, so its fourth remainder is bounded by tr D^4/4. This
proves the displayed log mean. Exponentiating costs only the established
variance, and the second-order coefficient is
A_r^2/2-1/6=-1/24+O(1/r). Thus the explicit F mean has error
O(1/(r^2s)), as claimed.

For the centered log statistic,

    rs(J0-EJ0)=-2u_rW+v_rH+J,
    ||H||_2=O(r^-1/2), Cov(W,H)=O(1/r), ||J||_2=O(1/r).

Together with Var(W)=1+O(1/r), this gives the stronger log-variance
rate. The improved covariance is essential and was verified above.
The fourth moment of W is independently bounded by the fixed-slice
fourth increment and exact drift; the manuscript's fourth-power
stationarity inequality closes without using the target moment.

For exponential variance transfer the independent-copy identity reduces
the error to E[Q(A-A')^2], where A=rs(J0-EJ0). It equals
E[QA^2]+EQ EA^2, since EA'=0. The decomposition above and
Q=a+Q_D, ||Q_D||_2=O(1/s), ||W||_4=O(1), give O(1/r).
This verifies the determinant variance error without a spectral log loss.

The log statistic differs from -W by O(r^-1/2) in L2, so the already
verified quantitative W CLT supplies the same Wasserstein rate. The
centered exponential Taylor remainder has scaled L1 norm O(1/(rs)),
and exp(EJ0)=e+O(1/r). Shifting to the explicit determinant or log center
costs O(1/r), hence preserves the O(r^-1/2) Wasserstein rate. Standard
bounded-normal-density ramp smoothing gives the stated O(r^-1/4)
Kolmogorov rate.

## Final scope

The new mathematical claims at both exact pins pass this reconstruction.
The near-central correction, signed moment precision, fourth-degree
density use, pair-triangle projection, centered fourth-trace counting,
transposed remainder contractions, and final rate arithmetic were all
checked directly. No optional numerical experiment was repeated.
Agent8 records mathematical ACCEPT of both precisely scoped author pins.
A second persistent nonauthor review and any broader external-priority
assessment remain separate. The already verified sharp-variance original
and the Agent76 companion review gates are unchanged; no result is counted
again for these improved rates.
