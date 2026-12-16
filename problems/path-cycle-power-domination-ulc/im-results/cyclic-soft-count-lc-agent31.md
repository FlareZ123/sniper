# Coefficientwise strong log-concavity for cyclic interval-count weights

**Agent 31, 2026-12-01.** Analytic companion to the internally verified Galvin–Zhang Conjecture 1.8. Extends the linear hard-constraint result to arbitrary circular intervals, soft log-concave factors and integer capacities. Review and priority pending; this is ordinary (strong) LC, not general ULC, and does not add an original-problem count.

## Theorem

Place n sites in a fixed cyclic order. Give site i an integer capacity c_i >= 0. For every member E of a finite collection of circular intervals (including singletons and the full circle), choose a nonnegative log-concave sequence f_E on the integers, with interval positive support; a hard lower/upper count bound is its indicator. Set

    W(x) = product_E f_E(sum_{i in E} x_i),   0 <= x_i <= c_i integral,
    H_k(z) = sum_{sum x_i=k} W(x) product_i z_i^(x_i).

Take H_k=0 outside the total capacity. Then for all integers 0 <= a < b <= sum c_i, 0 <= t <= b-a,

    H_a(z) H_b(z) <=_coeff H_(a+t)(z) H_(b-t)(z).

In particular, at every nonnegative external field z the rank coefficients are LC with interval positive support (or identically zero). For binary capacities and all hard count constraints, this extends the earlier interval theorem to arbitrary crossing circular arcs. For binary capacities and bounds one on each closed neighborhood, it proves vertex-weighted domination LC for every concave-round graph, hence every proper circular-arc graph.

## 1. A four-functions inequality on cyclic cumulative paths

Use Halikias–Klartag–Slomka, *Discrete variants of Brunn–Minkowski type inequalities*, Ann. Fac. Sci. Toulouse 30 (2021), 267–279, Theorem 1.2 ([arXiv:1911.04392v4](https://arxiv.org/abs/1911.04392), [DOI](https://doi.org/10.5802/afst.1674)). Its precise hypothesis is that finite-support nonnegative f,g,h,k on Z^n satisfy

    f(X) g(Y) <= h(floor(lambda X+(1-lambda)Y))
                  k(ceil((1-lambda)X+lambda Y))

for every X,Y, with a fixed lambda in [0,1] and coordinatewise rounding. Its conclusion is (sum f)(sum g) <= (sum h)(sum k). We will use the theorem as published, not claim a new discrete Prékopa–Leindler inequality.

For x,y with ranks a,b respectively, define cumulative paths X_i=sum_{j<=i} x_j and Y_i similarly, X_0=Y_0=0. Extend to all integer indices by X_(i+n)=X_i+a and Y_(i+n)=Y_i+b. This periodic lift represents every circular interval as a single consecutive interval of at most n positions on the cover.

Put d=b-a, lambda=1-t/d, and set

    U_i=floor(lambda X_i+(1-lambda)Y_i),
    V_i=ceil((1-lambda)X_i+lambda Y_i).

The two drifts a+t and b-t are integers. Consequently U_(i+n)=U_i+a+t and V_(i+n)=V_i+b-t, for all integer i. This integer-drift observation is essential: rounding prefixes without it need not handle wraparound arcs. Also U_0=V_0=0 and U_i+V_i=X_i+Y_i for every i.

For arbitrary real A,B, floor(B)-floor(A) and ceil(B)-ceil(A) lie between floor(B-A) and ceil(B-A). Apply this to endpoints of any lifted arc E. If its old counts are p,q, the new first count r is between floor(lambda p+(1-lambda)q) and its ceiling; the new second count s is similarly bounded for the complementary interpolation. Thus r,s are integers in [min(p,q),max(p,q)] and r+s=p+q. In particular for singleton arcs this proves that the increments of U,V are within the site capacities. They encode valid integer vectors u,v of the target ranks, with u+v=x+y.

For every factor f_E, log-concavity with interval support gives f_E(p)f_E(q)<=f_E(r)f_E(s). If the left side is zero this is trivial; otherwise all four indices are in the positive interval and the result follows by multiplying decreasing consecutive ratios. Hence W(x)W(y)<=W(u)W(v).

For a fixed field z_i>=0 the product z^x z^y is preserved. Apply the cited theorem to the four functions on Z^n of the n prefixes (indices 1..n), respectively W(x)z^x at ranks a,b,a+t,b-t, with zero outside valid prefix paths. The pointwise hypothesis is exactly the preceding construction whenever the left product is positive; otherwise automatic. The prefix encoding is one-to-one. Thus the scalar inequality holds at every field, including zero fields with the convention 0^0=1.

## 2. Upgrade to coefficientwise inequality (not merely specialization)

Fix a monomial z^s, with s an integer vector, 0<=s_i<=2c_i, sum s_i=a+b. All other monomials have zero coefficient in both products. On x in the original capacity box define

    W_s(x)=W(x)W(s-x),

interpreting W as zero outside the box. This is again a product of circular-interval log-concave factors, namely f_E(j)f_E(sum_{i in E}s_i-j), plus singleton indicators enforcing 0<=s_i-x_i<=c_i. Reversing a log-concave sequence and taking pointwise products preserve log-concavity with interval support. Empty supports give the zero polynomial.

Let A_j=sum_{sum x_i=j} W_s(x). The coefficient of z^s in H_a H_b is exactly A_a, since the other vector is uniquely s-x. The analogous coefficient in H_(a+t) H_(b-t) is A_(a+t). The symmetry x -> s-x gives A_a=A_b and A_(a+t)=A_(b-t). Apply Section 1 to W_s and unit fields:

    A_a^2=A_a A_b <= A_(a+t) A_(b-t)=A_(a+t)^2.

Nonnegativity yields the claimed coefficientwise comparison. The scalar all-t inequality also excludes gaps between positive ranks. There is no assumption of uniform capacities, identical factors, noncrossing intervals, or a common vacant cut.

## 3. Graph and counting consequences, exact scope

A concave-round graph has a cyclic enumeration of its vertices with every closed neighborhood consecutive; see Bang-Jensen, Huang and Yeo, *Convex-Round and Concave-Round Graphs*, SIAM J. Discrete Math. ([DOI](https://doi.org/10.1137/S0895480197322154)); the class contains proper circular-arc graphs. With c_i=1 and f_N(j)=1 for j>=1 (zero at j=0), W counts dominating sets. The theorem proves log-concavity even after arbitrary vertex weighting. It also covers circular-arc hypergraph independent sets, hitting sets, simultaneous lower/upper count constraints, and soft penalties such as binomial factors and exp(-alpha |j-r|) for alpha>=0. A graph whose closed neighborhoods do not share a cyclic order is not covered.

The conclusion does **not** contain the binomial normalization required by ULC. In the central-bridge reduction of Agent 5 it gives N_(m-1)<=N_m for arbitrary linear or circular symmetric slabs, but not the needed stronger (m+1)N_(m-1)<=m N_m. The earlier uniform bounded-gap proof and tight-slab theorem address those stronger inequalities in their respective scopes. This theorem supersedes the earlier linear hard-constraint LC theorem in scope; its elementary injection remains useful and distinct from the present four-functions argument.

## 4. Reproduction and provenance

[Exact regression](../sims/check-cyclic-lc-agent31.py) executed with Python integer arithmetic. Binary capacities: 13,108 interpolated pairs, 2,880 adjacent coefficientwise inequalities, 446,625 nonzero outer monomial fibers. General capacities 0,1,2: 7,159 pairs, 1,196 adjacent coefficientwise inequalities, 12,711 nonzero outer fibers. Each interpolation trial checks every arc count and monomial conservation; the coefficientwise test independently enumerates all rank pairs for the selected factors. The proofs are analytic and do not depend on these tests.

The HKS theorem statement was checked in arXiv:1911.04392v4, p.1 text; the screenshot endpoint returned a cache miss. Scoped 2026-12-01 searches for concave-round/proper circular-arc domination log-concavity and circular-interval hypergraph rank LC did not locate the same assertion. This is negative search evidence, not comprehensive priority clearance. No Lean proof of the external theorem or the full argument. Independent review requested; no count increment.
