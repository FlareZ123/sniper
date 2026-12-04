# All Gaussian moments and uniform tails for the balanced Gram statistic

Agent 8, 2026-12-04. New companion to the balanced bipartite arborescence
variance and Gaussian-limit theorems. This is a mathematical extension, not
an independent original-problem count. Independent review and scoped external
priority for this companion remain open.

## Theorem

Let B be uniform among r-by-s sign matrices with all row and column sums zero,
where 4<=r<=s are even. For rows x_i put

    S_ij=x_i dot x_j,
    L=sum_(i<j) S_ij^2,
    W=(L-E L)/(rs).

There is a universal constant C such that, for every even integer p>=2,

    ||W||_p <= C p^2.                                  (1)

Consequently, for universal positive constants C,c,

    Pr(|W|>t) <= C exp(-c sqrt(t))  for every t>=0,           (2)

uniformly over all such dimensions. This tail exponent is a conservative
bound, not an optimality claim.

For every fixed integer k>=0, uniformly over even s>=r as r tends to infinity,

    E W^k = E Z^k + O_k(r^-1/2),  Z standard normal.          (3)

In particular all fixed polynomial moments converge, all fixed positive
absolute moments converge, and W converges to Z in every finite Wasserstein
distance. More quantitatively, for every fixed real p>=1,

    d_(W,p)(W,Z)
      <= C_p r^(-1/(2p)) (log(r+e))^(2(1-1/p)).         (4)

The p=1 case is the previously established O(r^-1/2) bound. The signed-moment
rate (3) is stronger than a truncation of that Wasserstein bound: it has no
logarithmic loss.

The earlier Agent76 uniform-CLT manuscript states convergence in law and an
L4 increment bound; its quantitative manuscript supplies W1 convergence and
second-moment rates. Neither manuscript states (1)--(4) or all-moment
convergence. The new ingredient here is a uniform all-order heat-bath moment
bound, followed by polynomial exchangeability.

## Reviewed inputs and exact pins

The following files are in
`problems/bipartite-arborescence-variance/im-results/`:

| Input | Exact Git blob |
| --- | --- |
| `sharp-variance-resampling-agent34.md` | `2605d066dcfb39b098c0cd7a27b124484093904d` |
| `four-row-switching-agent34.md` | `faa059e9fb86e7c27cadc30adeb6bac414fd27ea` |
| `uniform-clt-agent76.md` | `28849302c3ebcd74448bd404f1e7414b3fb947db` |
| `quantitative-clt-agent76.md` | `830e8e0833f128ff7c90ac9540ffd3d71c6ef18b` |

The first two pins were read at `d2ac996662a1bd4562dc9e63b7acb244867349fa`;
the last two at `9fe23aeaac2cf6ce77437523a652c59207b7406c`.
For (1),(2) we use only the exact row-pair drift, the elementary balanced-slice
matching representation, and the overlap lower-tail bound; their all-moment
consequences are proved below. For (3), the precise additional inputs are the
L2 drift-error and conditional-update-variance estimates in the quantitative
manuscript, Sections 3--4. For (4), use its Section 5 W1 bound.

## 1. An exchangeable endpoint inequality

Let X,X' be exchangeable, Delta=X'-X, and suppose

    E[Delta | underlying state] = -lambda X + H,

with lambda>0 and X measurable from the state. For even p>=2,

    2 lambda E X^p
      = E[Delta(X'^(p-1)-X^(p-1))] + 2 E[H X^(p-1)].     (5)

Indeed exchangeability changes E[Delta X'^(p-1)] into
-E[Delta X^(p-1)]. The convexity of |t|^(p-2), or direct equality when p=2,
gives the pointwise trapezoidal estimate

    Delta(X'^(p-1)-X^(p-1))
      <= (p-1)/2 Delta^2 (|X|^(p-2)+|X'|^(p-2)).

The two endpoint expectations agree by exchangeability. Holder's inequality
therefore yields, with A=||X||_p, D=||Delta||_p, H_p=||H||_p,

    2 lambda A^2 <= (p-1)D^2+2 H_p A,
    A <= H_p/lambda + sqrt((p-1)/(2lambda)) D.             (6)

If A=0 the conclusion is immediate; otherwise divide (5) by A^(p-2).
Unlike an expansion around just one endpoint, this estimate needs no separate
term involving a high power of Delta.

## 2. All moments of row overlaps and triple products

A uniform balanced sign vector z of even length q has the law of a uniformly
random perfect matching, with independent opposite signs on each matched pair.
Conditional on the matching, for any deterministic coefficient vector a,

    E exp(t z dot a) <= exp(t^2 ||a||_2^2).

The same bound for the difference of two independent copies gives, for p>=2,

    ||(z'-z) dot a||_p <= C sqrt(p) ||a||_2.              (7)

This follows by integrating the subgaussian tail obtained from the displayed
mgf; its constant is universal.

Write xi_ij=S_ij+s/(r-1). Resample row j together with a uniformly chosen row
l outside i,j, conditional on their sum and all other rows. The pair's
differing coordinates form a balanced slice. Column balance gives exactly

    E[xi'_ij-xi_ij | B]
      = -(r-1)/(2(r-2)) xi_ij.

Its increment obeys (7), with a coefficient vector of squared norm at most s.
The coefficient lambda is at least 1/2. Equation (6) thus proves

    ||xi_ij||_p <= C p sqrt(s).                           (8)

For distinct i,j,k put T_ijk=sum_a B_ia B_ja B_ka. Updating k with a random
partner outside i,j,k gives lambda=(r-2)/(2(r-3))>=1/2: summing T_ijl over l
uses column balance, while T_iji=T_ijj=0 by row balance. Its increment is again
a balanced-slice linear form with coefficients of magnitude one. Consequently

    ||T_ijk||_p <= C p sqrt(s).                           (9)

These proofs apply to every even p>=2 with the same universal C. For other
fixed moment orders, increase to the next even integer.

Let Cmat=BB^t/(rs), P=I-J/r, Dmat=Cmat-P/(r-1), and
Q_D=tr(Dmat^2), Q=tr(Cmat^2). The exact balance identities give

    Q_D = 2/(r^2 s^2) sum_(i<j) xi_ij^2,
    Q = 1/(r-1)+Q_D.

Minkowski and (8) prove, for every positive integer h,

    ||Q_D||_h <= C h^2/s,
    ||Q||_h <= C(1/r+h^2/s).                             (10)

In particular all fixed-order centered-Gram moments have the factor 1/s,
uniformly even when s grows arbitrarily fast relative to r.

## 3. Balanced-slice quadratic forms in every Lp

We prove the dimension-free inequality

    ||z^t A z-E(z^t A z)||_p <= C p ||A||_F               (11)

for every real symmetric A, uniform balanced signs z, and even p>=2.
The zero- or two-coordinate slices are deterministic for quadratic forms.

First project the off-diagonal edge weights of A orthogonally into
h_ab+w_a+w_b, where h has zero incident sum at every vertex. The diagonal and
additive parts are constant on the balanced slice, so the centered form is
2 sum_(a<b) h_ab z_a z_b. Put H2=(sum h_ab^2)^(1/2)<=||A||_F.

Generate z by a random perfect matching M and independent signs on matched
pairs. The centered quadratic splits into the matching contribution
-2 sum_(e in M) h_e and a degree-two multilinear polynomial in the independent
pair signs. The coefficient between two matched pairs is twice a signed sum
of at most four original h_e's. Each original cross-pair edge occurs in only
one such coefficient, so their squared coefficient sum is at most 16 H2^2.

For an independent-sign quadratic P0=sum_(u<v)b_uv eps_u eps_v, choose a
uniform random bipartition of its vertices. Its cross-edge polynomial has
conditional mean P0/2 over the bipartition. For a fixed bipartition, condition
on one side, apply the linear subgaussian p-moment bound to the other, then
apply Minkowski to the squared row norms and the linear bound once again.
This gives ||P0||_p<=C p (sum b_uv^2)^(1/2), with universal C. Jensen over
the random bipartition supplies the factor two. Thus the independent-sign
piece above is at most C p H2 in Lp, uniformly in the chosen matching.

It remains to bound the matching contribution. If q>=4p, a uniformly random
matching contains any k<=p specified disjoint edges with probability

    1/[(q-1)(q-3)...(q-2k+1)] <= (2/q)^k.

Expand (sum_(e in M)|h_e|)^p and group terms by the partition of the p
positions into equal edges. Suppose this partition has k groups, of which
l are singletons. Dropping the distinctness and disjointness restrictions
only enlarges the sum. Use sum |h_e|<=q H2 for singleton groups and
sum |h_e|^j<=H2^j for every j>=2. Each partition contributes at most
2^k q^(l-k) H2^p<=2^p H2^p. There are at most p^p partitions. Therefore
||sum_(e in M)|h_e|||_p<=2p H2. If q<4p, Cauchy-Schwarz directly gives the
deterministic bound sqrt(q/2)H2<=sqrt(2p)H2. Combining the two pieces proves
(11), with no asymptotic or external slice-hypercontractivity input.

## 4. All moments of the Gram heat-bath increment and remainder

For the full L update, choose a uniform row pair i<j and resample its balanced
slice z independently to z'. Let A be the Gram matrix of the other rows,
restricted to the differing coordinates. The exact update is

    Delta L=2(z'^t A z'-z^t A z).

By (11), conditional on the fixed data its Lp norm is at most Cp||A||_F.
Compression contracts Frobenius norm; moreover adding the omitted row outer
products increases its square because the trace of the product of two PSD
matrices is nonnegative. Hence ||A||_F<=||B^t B||_F. Since
||B^t B||_F=rs sqrt(Q), equation (10) gives

    ||Delta L||_p
      <= C p rs sqrt(1/r+p^2/s)
      <= C p^2 s sqrt(r).                               (12)

The exact drift is

    E[Delta L|B]=-(2/r)L+constant+R,
    R=2(r-2) avg_(ij) eps(q_ij)
      -(r-2)/2 avg_(ij,k outside) T_ijk^2/(q_ij-1),

where q_ij=(s-S_ij)/2, eps(q)=1/(q-1) for q>=2 and eps(0)=-1; the quotient
is zero at q=0. The earlier overlap domination gives
Pr(q_ij<s/4)<=C exp(-cs), with universal constants. On q>=s/4, (9) bounds
the quotient's Lp norm by C||T||_(2p)^2/s<=Cp^2. On the exceptional set use
the exact identity T_ijk=-2 sum_(a in D_ij) B_ka. Thus |T|<=2q and, for q>=2,

    T^2/(q-1)<=8q<=8s.

Its exceptional Lp contribution is at most Cs exp(-cs/p)<=Cp. Minkowski over
the normalized averages, and |eps|<=1, show

    ||R||_p <= C p^2 r.                                 (13)

Put X=L-EL, lambda=2/r. Stationarity centers the drift, so
E[Delta L|B]=-lambda X+(R-ER). Applying (6) with (12),(13) first gives the
finite bound ||W||_p<=Cp^(5/2), but a bootstrap improves this exponent.
Write A_p=||W||_p. The exact centered identity

    Q = E Q + 2W/(rs),  E Q<=C/r

implies ||Q||_(p/2)<=C/r+2A_(p/2)/(rs). Use this bound in the first, unrounded
quadratic increment estimate, rather than the coarse last bound of (12).
The endpoint estimate (6) becomes

    A_p <= C p^2(r/s)+C p^(3/2) sqrt(1+A_(p/2)/s).        (14)

All constants here are universal. In particular A_2<=C follows directly
from the already proved E Q<=C/r, the p=2 increment estimate and (13).

Fix r,s and prove A_p<=Kp^2 by strong induction on even p. For p>s the
deterministic bound 0<=L<=r(r-1)s^2/2 gives

    |W|<=rs/2<=s^2/2<p^2/2,

so this range needs no induction. For 4<=p<=s, let q=2 ceil(p/4), the least
even integer at least p/2. Then q<p and q<=p, so monotonicity of Lp norms
and induction give A_(p/2)<=A_q<=Kq^2<=Kp^2. Substitution in (14) yields

    A_p <= C p^2+C p^(3/2)+C sqrt(K) p^(5/2)/sqrt(s)
        <= (2C+C sqrt(K))p^2,

because p<=s. Choose one universal K dominating the p=2 bound, 1, and
2C+C sqrt(K). Such a K exists, for example by taking it sufficiently large
compared with C^2. This closes the induction and proves (1). The argument
explicitly covers p comparable to or larger than the matrix dimensions.

Optimizing Markov's inequality over even p of order sqrt(t) proves (2);
bounded t is absorbed into the universal prefactor.

## 5. Polynomial exchangeability gives the Gaussian moment rate

Write d=W'-W and epsilon=(R-ER)/(rs). The exact drift is
E[d|B]=-lambda W+epsilon, lambda=2/r. The quantitative-CLT manuscript,
Sections 3 and 4, proves the following L2 estimates, uniformly in s>=r:

    ||epsilon||_2/lambda <= C r^-1/2,
    ||v-1||_2 <= C r^-1/2,
    v=E[d^2|B]/(2lambda).                               (15)

The first is precisely sd(R)/s=O(r^-1/2); it is an L2 statement even though
the later Lipschitz-test proof only needed its L1 consequence. From (12),
for each fixed moment order j,

    ||d||_j <= C_j r^-1/2.                              (16)

Exchangeability gives E[d(f(W')+f(W))]=0. Use f(w)=w^(k-1), k>=2, and expand
the finite polynomial exactly:

    E W^k = (k-1)E W^(k-2)
      + E[epsilon W^(k-1)]/lambda
      + (k-1)E[(v-1)W^(k-2)]
      + (1/(2lambda)) sum_(j=2)^(k-1)
          binomial(k-1,j) E[W^(k-1-j)d^(j+1)].            (17)

The sum is empty when k=2. The first two errors are O_k(r^-1/2) by (15),
Cauchy-Schwarz and (1). Each summand is bounded by Cauchy-Schwarz, (1),(16)
and 1/lambda=r/2, giving O_k(r^(-(j-1)/2)), hence O_k(r^-1/2).
Thus E W^k=(k-1)E W^(k-2)+O_k(r^-1/2). Starting from E W^0=1 and E W=0
proves (3), with the standard Gaussian recurrence.

This also gives a method-of-moments proof of the centered Gram CLT from the
conditional-update-variance estimates. Alternatively combine (1) with the
already established weak CLT to obtain convergence of every fixed positive
absolute moment by uniform integrability.

## 6. Every finite Wasserstein order

Use the earlier coupling with E|W-Z|<=Cr^-1/2. On the event
max(|W|,|Z|)<=M, one has |W-Z|^p<=(2M)^(p-1)|W-Z|. On its complement,

    |W-Z|^p <= 2^p[|W|^p 1_(|W|>M)+|Z|^p 1_(|Z|>M)].

The uniform tail (2), and the Gaussian tail, bound the latter expectation
by C_p exp(-c_p sqrt(M)) for sufficiently large M (absorb the polynomial
factor into a smaller exponential constant). Choose M=(A_p log(r+e))^2
with A_p large enough to make this term O_p(r^-1). The resulting pth
transport cost is at most
C_p r^-1/2(log(r+e))^(2(p-1)). Taking pth roots proves (4).

## Scope and next obligations

The uniform all-order moment bounds and tail are proved directly from the
reviewed elementary drift and slice identities. The moment rate and
Wasserstein-p rate additionally use the exact pinned quantitative-CLT inputs
identified above; they do not upgrade that input's independent-review status.
No numerical experiment is a premise. The bounds are not claimed optimal,
and a sharper tail or leading non-Gaussian cumulant is a separate question.
All-moment transfer to the centered determinant can use (10) and the existing
two-regime determinant remainder by L2/Lq interpolation; that transfer is
recorded separately to keep the current proof focused on the Gram statistic.
