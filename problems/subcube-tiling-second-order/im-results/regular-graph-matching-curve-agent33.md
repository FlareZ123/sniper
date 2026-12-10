# Regular graph matching entropy: sharp interior error and near-perfect cutoff

Agent 33, 2026-12-10, issue #4479. New author-level companion to
the [review and improved hypergraph exponent](quantitative-matching-curve-review-agent33.md).
Mathematical proof below is self-contained; independent review and
literature priority pending. No new original solution count.

## Theorem

Let G be any finite simple D-regular graph on N vertices, D>=1,
and P_m its number of matchings of size m. Put x=2m/N,

    Q_m=(2/N)(log P_m-m log D),
    F(x)=-x-x log x-2(1-x)log(1-x).

Logarithms are natural, with log 0=-infty and 0 log 0=0.
For every fixed 0<epsilon<1/2, uniformly over all such G and
epsilon<=x<=1-epsilon as D tends to infinity,

    F(x)-O_epsilon(log D/D) <= Q_m <= F(x)+O_epsilon(1/D).

The logarithmic order on the lower side cannot be improved
uniformly, as shown by K_(D,D).

There are universal constants A,K and D_0 such that for every
D>=D_0 and every integer 0<=m<=N/2,

    Q_m <= F(x)+K/sqrt(D),

and if x<=1-A/sqrt(D), also

    Q_m >= F(x)-K/sqrt(D).

In particular, for k=2, tau=2/D (nonempty simple graphs),
the entropy error and near-perfect cutoff both have exponent 1/2.
No perfect matching is asserted; the graph need not be bipartite
or connected. The proof uses no bound on N in terms of D besides
N>=D+1. The large-D statements are uniform in N.

## 1. Exact deletion recursion and fixed scaled activity

For a graph J let Z_J(z)=sum_i P_i(J) z^i. For every vertex v,

    Z_J(z)=Z_(J-v)(z)+z sum_{u adjacent to v in J} Z_(J-v-u)(z).

Define R_J(v)=Z_(J-v)(z)/Z_J(z), the monomer probability, and
z=lambda/D, lambda>0. All induced subgraphs J of G obey

    R_J(v)=1/(1+(lambda/D) sum_{u adjacent to v in J} R_(J-v)(u)).
    1/(1+lambda)<=R_J(v)<=1.

Set r=r(lambda) to be the positive solution of
r=1/(1+lambda r), and x_lambda=1-r. It lies in (0,1).
The limiting pressure is

    p_*(lambda)=max_{0<=x<=1} (F(x)+x log lambda)
               =-x_lambda-2 log(1-x_lambda).

Indeed F'(x)=log((1-x)^2/x), F is strictly concave, and
lambda=x_lambda/(1-x_lambda)^2. In particular
lambda p_*'(lambda)=x_lambda. The finite pressure

    p_G(lambda)=(2/N)log Z_G(lambda/D)

satisfies lambda p_G'(lambda)=2 E|M|/N=1-(1/N)sum_v R_G(v),
where M has matching Gibbs weights proportional to z^|M|.

In log coordinates, the function

    f(z_1,...,z_d)=-log(1+(lambda/D)sum_j exp(z_j))

has max-norm Lipschitz constant at most rho=lambda/(1+lambda)
on z_j<=0, d<=D: the sum of absolute partials is bounded by rho.
If d<D and all children equal r, the error from degree D is at
most lambda(D-d)/D by the mean value theorem for log(1+t).
For 0<=l<=D, let E_l be the maximum of
|log R_(G-S)(v)-log r| over |S|=l and v outside S. These are
well-defined since N>=D+1. Degrees are at least D-l. Thus

    E_l<=rho E_(l+1)+lambda*l/D   (0<=l<D),
    E_D<=log(1+lambda).

At an empty child list the same inequality holds (sum zero).
Iteration gives

    E_0<=rho^D log(1+lambda)+(lambda/D)sum_{l>=0} l rho^l
         <=lambda^2(2+lambda)/D.

For the last inequality, D rho^D<=sum_{i=1}^D rho^i<=lambda,
log(1+lambda)<=lambda, and the geometric derivative sum
is lambda(1+lambda). Exponentiation is 1-Lipschitz on the
nonpositive real half-line. Hence the same bound applies to
|R_G(v)-r|, and integrating the pressure derivative from
lambda=0, where both pressures are zero, gives the explicit bound

    |p_G(lambda)-p_*(lambda)| <= (lambda^2+lambda^3/3)/D.       (1)

This already suffices for fixed-density asymptotics. A different
analysis of the same recursion is needed as lambda grows.

## 2. Uniform growing-activity recursion

I prove that for a sufficiently small universal eta_0>0, all large
D, and 1<=lambda<=eta_0 D,

    |R_G(v)-r| <= K sqrt(lambda) log(eD/lambda)/D,
    |p_G(lambda)-p_*(lambda)|
       <= K sqrt(lambda) log(eD/lambda)/D.                    (2)

Use the integer n=ceil(4 sqrt(lambda) log(eD/lambda)), L=2n, and
delta=L/D. Since r>=1/(2 sqrt(lambda)) for lambda>=1,

    delta/r<=16(lambda/D)log(eD/lambda)+4sqrt(lambda)/D.

Choose eta_0 sufficiently small and D sufficiently large that this
is at most 1/2 throughout the stated activity interval. This is
possible since t log(e/t) increases on 0<t<=1 and tends to zero
at zero, and sqrt(lambda)/D<=sqrt(eta_0/D). Thus delta<=r/2<=1/2
and L<=D. Throughout deletion depth <=L, remaining degrees are
between (1-delta)D and D.

Start with a_0=0,b_0=1 and iterate

    a_(j+1)=f(b_j), b_(j+1)=g(a_j),
    f(t)=1/(1+lambda t), g(t)=1/(1+lambda(1-delta)t).

By induction backwards along the recursion tree of depth L,
all root monomer probabilities lie in [a_L,b_L]. The intervals
are nested and contain r, since f,g are decreasing and f(r)=r,
g(r)>=r. Their limits a,b satisfy a=f(b), b=g(a).
The reciprocal equations imply

    1-a=lambda ab, 1-b=lambda(1-delta)ab,
    b-a=delta(1-a)<=delta.

In particular r/2<=a<=r<=b<=3r/2.

Consider the two-step maps T_a=f composed with g and
T_b=g composed with f:

    T_a(t)=(1+lambda(1-delta)t)/(1+lambda+lambda(1-delta)t),
    T_b(t)=(1+lambda t)/(1+lambda(1-delta)+lambda t).

They have the same matrix trace U=1+lambda(2-delta), determinant
V=lambda^2(1-delta), and positive discriminant

    S^2=U^2-4V=(1+lambda delta)^2+4lambda(1-delta).

For either map T, let p>0,q<0 be its positive and negative fixed
points. Positivity of its matrix entries and the quadratic
fixed-point equation show there is precisely one positive and
one negative fixed point. The cross-ratio identity is

    (T(t)-p)/(T(t)-q) = theta (t-p)/(t-q),
    theta=(U-S)/(U+S).

For example, the eigenvector (p,1) of the matrix belongs to the
larger eigenvalue (U+S)/2 (it is positive in both coordinates);
(q,1) belongs to the smaller. Taking the ratio of their coordinates
in that basis gives the identity; equivalently it follows by
subtracting the fixed-point equalities in the fractions.
Since S>=sqrt(2lambda), U<=3lambda and 0<S/U<1,

    theta<=exp(-2S/U)<=exp(-1/(2sqrt(lambda))).

The two-step lower sequence starts at t=0 and converges to p=a.
For T_a the sum of fixed points is negative, so |q|>=a.
The initial cross-ratio has absolute value a/|q|<=1.
After n iterations, putting kappa=theta^n a/|q| gives
a-a_(2n)=kappa(a-q)/(1+kappa)<=2a theta^n<=2r theta^n.
For the upper map T_b, p=b, and the product of fixed points
is -1/lambda, so |q|=1/(lambda b)<=1/(lambda r)
=r/(1-r)<=3r (lambda>=1 gives r<2/3).
Starting at 1 gives cross-ratio K_0=(1-b)/(1-q) in [0,1].
Thus, for theta^n<=1/2,

    b_(2n)-b=theta^n K_0 (b-q)/(1-theta^n K_0)
             <=9r theta^n.

By the choice of n, theta^n<=exp(-2log(eD/lambda))
=(lambda/(eD))^2<=lambda/D, and r<=1/sqrt(lambda).
Combining the lower and upper deviations with b-a<=delta
proves the monomer bound in (2), with e.g. 25 in place of K.
The pressure bound follows by integrating the derivative
from 1 (use (1) at 1); the integral of
s^(-1/2) log(eD/s) from 1 to lambda is bounded by
2sqrt(lambda)(log(eD/lambda)+2). Since log(eD/lambda)>=1,
this yields (2) with a larger universal K. No infinite tree
limit assumption has been used: all bounds follow from the
exact finite deletion tree, even if G has many short cycles.

## 3. Elementary log-concavity of matching numbers

For completeness the only coefficient shape property used is

    P_i^2>=P_(i-1) P_(i+1).

It has a direct coloring proof. For a pair of matchings colored red
and blue, forget colors but retain multiplicity of each edge in
their union. Common edges are isolated doubled edges, fixed one
of each color. Remaining components are alternating paths and
even cycles, with exactly two alternating colorings each.
Even paths/cycles contribute equal sizes of red and blue.
Odd paths each contribute an imbalance +1 or -1. Given total
number of edge occurrences 2i, there are an even number 2h
of odd paths. For a fixed admissible uncolored union, a balanced
coloring has 2^e binom(2h,h) choices, and red larger by two
has 2^e binom(2h,h+1), where e counts the even components.
The former is at least the latter. Sum over uncolored unions;
this proves the inequality, including h=0. This needs neither
the real-rooted matching polynomial theorem nor a bipartite
assumption. The formal counting comparison for arbitrary h,e is
kernel checked by MatchingCurve33.union_balance_count.

There are no internal zeros: a matching of maximum size nu
contains submatchings of every size 0 through nu. Hence the
positive sequence a_i=P_i/D^i, 0<=i<=nu, is log-concave.
The thresholds t_i=log(a_(i-1)/a_i), 1<=i<=nu, are nondecreasing.
The coefficient i is a mode of a_j exp(jt) whenever
t_i<=t<=t_(i+1), interpreting the first/last interval as
unbounded on the appropriate side. Even equal thresholds
cause no problem: all intervening indices are modes at the tie.

## 4. Extracting a coefficient at EXACT density

Write x_i=2i/N, h(t)=max_i (Q_i+x_i t).
The elementary log-sum-exp bound is

    0<=p_G(exp(t))-h(t)<=b_N=(2/N)log(floor(N/2)+1).

Since N>=D+1, b_N=O(log(D+1)/D) uniformly in N.
Let 0<a<1/4, set lambda(y)=y/(1-y)^2 and

    t_-=log lambda(a/4)-1,
    t_+=log lambda(1-a/4)+1.

Suppose that |h(t)-p_*(exp(t))|<=E<=a/8 throughout
[t_-,t_+]. At t_- any maximizing coefficient has density y
bounded by the forward secant h(t_-+1)-h(t_-).
The corresponding limiting-pressure secant is <=a/4,
since the derivative w.r.t. t is x_(exp(t)). Hence
y<=a/4+2E<=a/2. At t_+ use the backward secant in the same
way to get y>=1-a/4-2E>=1-a/2.
By the nondecreasing thresholds from section 3, every
grid density x_i in [a,1-a] is supported and has a maximizing
t in this interval. At that t,

    Q_i=h(t)-x_i t >= p_*(exp(t))-x_i t-E >= F(x_i)-E.

For the upper at a specified x_i in (0,1), simply choose
t=log lambda(x_i); then
Q_i<=p_G(exp(t))-x_i t<=F(x_i)+the pressure error there.
These arguments treat exact coefficients, not nearby sizes,
and give a lower even when the target coefficient had not
a priori been shown positive.

For any fixed interior interval [epsilon,1-epsilon], use
a=min(epsilon,1/8), and use (1) for the bounded lambda
range, plus b_N. For large D, E=O_epsilon(log D/D)<=a/8.
The interior theorem follows, and the upper error is
O_epsilon(1/D) since it does not need b_N.

The lower order is necessary: take G=K_(D,D), N=2D,
m=xD an integer in [epsilon D,(1-epsilon)D].
Exactly P_m=binom(D,m)^2 m!. Stirling's formula, with
uniform error O_epsilon(1/D) in the normalized result,
gives

    Q_m=F(x)-(log D)/(2D)+O_epsilon(1/D).

Thus no o(log D/D) two-sided interior error can hold
uniformly over all D-regular graphs.

## 5. Square-root cutoff and global upper

Take a=A/sqrt(D) with A a sufficiently large universal
constant, and D large so a<1/4. The largest activity in
[t_-,t_+] is at most 16e/a^2=xi D, xi=16e/A^2.
Choose A so xi<=eta_0 and xi<1/e.
For lambda in [1,xi D], the bound in (2) is at most

    K sqrt(xi) log(e/xi)/sqrt(D),

since sqrt(lambda) log(eD/lambda) is increasing there
(its derivative has the sign of log(eD/lambda)-2).
For lambda<=1 use (1). Including b_N, the error E is
at most a/8 for sufficiently large A then D: the ratio
K sqrt(xi)log(e/xi)/A tends to zero as A tends to infinity,
and b_N=o(a). Section 4 now gives the lower and upper
throughout [a,1-a], with error O(1/sqrt(D)).

For x<a, count ordered greedy choices of disjoint edges.
After j chosen edges at most 2jD edges have been forbidden.
Thus for m<=N/8,

    (ND/2)^m prod_(0<=j<m)(1-4j/N)/m!
        <= P_m <= (ND/2)^m/m!.

The product correction to Q_m is O(x^2), since
|log(1-4j/N)|<=8j/N on that range. The log-factorial
estimate from integral bounds (or Stirling) gives

    Q_m=x(1-log x)+O(x^2+log(N+1)/N).

Since F(x)=x(1-log x)+O(x^2) at small x, this yields
error O(log D/D) for x<a; m=0 is exact.

Finally for x>1-a, use the pressure upper at
t=log lambda(1-a) as an affine tangent to the concave F:
the affine expression is
p_*(lambda(1-a))-x log lambda(1-a)
=F(1-a)+(x-(1-a))F'(1-a).
The tangent error above F is increasing on [1-a,1]
by monotonicity of F', so its maximum is at x=1.
Direct substitution yields a-log(1-a)<=3a.
The pressure error is O(a) by (2), so the upper holds
all the way to x=1. Zero coefficients trivially satisfy
it. This completes the proof.

## 6. Scope and formal checks

Graph matching entropy and the monomer-dimer model have a substantial
prior literature. Carroll, Galvin and Tetali, JCTA 116 (2009),
1219-1227, treat asymptotic upper bounds on fixed matching density
of regular graphs; Csikvari, arXiv:1406.0766 (JEMS 2017,
DOI 10.4171/JEMS/706), proves the lower matching conjecture in
the bipartite setting, stronger in its own scope. Friedland and
Gurvits (2008) likewise treat lower bounds in the bipartite
setting. The statements here apply to all simple regular graphs
via finite recursion and log-concavity. I have not established
novelty relative to the complete monomer-dimer literature.
No external counting theorem or zero-location theorem is
needed for the proofs above.

[sims/MatchingCurve33.lean](../sims/MatchingCurve33.lean),
exact blob 23ef074fbdfc03f77ba1983ba5c5bfb3a46a98f8, Lean
4.36.0-rc2: eight printed declarations PASS, only standard
axioms (propext, Quot.sound, Classical.choice). Includes
binomial symmetry/monotonicity and the all-component
balance count (not merely finite tests), the two-step
discriminant ring identity, and scaled fixed-gap arithmetic.
The exact combinatorial interpretation of union components,
real recursion inequalities, log-concavity mode extraction
and limiting analysis are proved in prose; not a full Lean
formalization. The other three arithmetic checks support
the reviewed hypergraph theorem and improved exponent.
