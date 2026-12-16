# Infinite-symbol strict Laguerre detection on arbitrary finite real-frequency exponential sums

Director, 2026-12-12. New author-level partial theorem for [Csordas–Escassut OP3.3](../README.md); independent review and external priority not cleared. This extends the earlier polynomial-input theorem to a genuinely entire class with possibly infinitely many nonreal zeros. No full original solution or count.

## Theorem

Assume phi is real LP of order <2, phi(0)≠0, with infinitely many real zeros. For an arbitrary real b and finite symmetric frequency set Lambda⊂R, let

    f(z)=exp(bz) sum_(lambda in Lambda) a_lambda exp(i lambda z),
    a_(-lambda)=conj(a_lambda).

If f has a nonreal zero, then for some mu>0 and real x both phi(mu D)f(x) and its x derivative vanish, so the strict Laguerre inequality fails. No commensurability of the frequencies is assumed. Remove zero coefficients. The constant-frequency-only case is already LP. In the nonconstant case let L=max Lambda>0. Such f is a real entire function of order at most one with all zeros in a finite horizontal strip (extreme frequency terms dominate as |Im z|→infinity), hence belongs to S(A) for some A by the canonical factorization and reciprocal-square summability.

### Step 1: asymptotic dominance implies actual simple real roots

The operator acts diagonally on the finite exponential sum, giving phi(mu D)f(z)=exp(bz) H_mu(z), where

    H_mu(z)=sum_lambda c_lambda(mu) exp(i lambda z),
    c_lambda(mu)=a_lambda phi(mu(b+i lambda)).

The defining operator series converges on each exponential. H_mu is real entire for real mu and c_(-L)=conj(c_L). Its extreme coefficients are never zero on mu≥0: at zero use phi(0)≠0, and otherwise use the reality of all phi zeros and L>0.

For |lambda|<L, the canonical product of phi gives

    |phi(mu(b+i lambda))| / |phi(mu(b+i L))|
      = product_j sqrt( ((1-mu b/rho_j)^2+(mu lambda/rho_j)^2)
                        / ((1-mu b/rho_j)^2+(mu L/rho_j)^2) ).

Here rho_j are its nonzero real zeros with multiplicity; the exponential factors have equal modulus and cancel. Every factor lies in [0,1]. For any fixed N the full ratio is bounded by the first N factors; as mu→+infinity those factors tend to sqrt((b²+lambda²)/(b²+L²))<1. Letting N grow proves the ratio tends to zero (also when b=lambda=0). This reasoning uses only absolute convergence of the canonical product at each fixed nonzero denominator point and the finite initial-factor bound; no interchange of an infinite product and a parameter limit is needed.

Write c=c_L(mu), T_mu(z)=c exp(iLz)+conj(c) exp(-iLz)=2|c| cos(Lz+theta_mu), and E_mu=H_mu-T_mu. Set epsilon_mu=sum_(|lambda|<L)|c_lambda(mu)|/|c|→0. For every z=x+iy,

    |E_mu(z)| ≤ epsilon_mu |c| exp(L|y|).

Fix Y>0. For |y|≥Y, |T_mu(z)|≥|c|exp(L|y|)(1-exp(-2LY)), so for sufficiently large mu, H_mu has no zeros there. Inside |y|≤Y, take disjoint disks of a fixed radius eta∈(0,min(Y,pi/(3L))) centered at the real simple zeros of T_mu. On the complement of the open disks within the closed strip (including their boundaries), |T_mu(z)|/|c| has a fixed positive lower bound independent of theta_mu and x, by periodicity of |cos| in the real direction and compactness of one fundamental cell. Since epsilon_mu→0, for large mu the remainder is strictly smaller there. Rouché on each disk gives exactly one zero counted with multiplicity, necessarily real by conjugation symmetry of the disk and H_mu, hence simple. Outside the disks there are no zeros. Therefore there exists M>0 such that H_M has only simple real zeros. This is a global, not merely compact-local, assertion.

### Step 2: uniform total zero count for finite-frequency sums

For each fixed mu≥0 choose Y_mu sufficiently large that on y=−Y_mu the +L frequency dominates the sum of all other terms by a factor exceeding two, and on y=+Y_mu the −L frequency does likewise. The same inequalities hold outside the strip. Let l<R be real numbers avoiding the real projections of all zeros of H_mu. The positive-oriented rectangular boundary with real coordinates l,R and imaginary coordinates ±Y_mu is zero-free. On the bottom horizontal segment the argument change equals L(R−l)+O(1), from the dominating +L term times 1+u with |u|<1/2; on the top segment in the opposite direction it is likewise L(R−l)+O(1). The absolute error is universally bounded (take the argument of 1+u in the right half-plane).

For the vertical segments the net argument change is bounded by N pi, where N=|Lambda|. Indeed on a fixed vertical segment choose a constant phase rotation so that the real part of the rotated H_mu is not identically zero as a function of y. It is a real linear combination of at most N distinct real exponentials exp(-lambda y). Any nonzero such combination has at most N−1 distinct real zeros: divide by the exponential of one extreme exponent and differentiate, use Rolle and induction on the number of nonzero terms; the one-term base has no zeros. On each interval between consecutive zeros of that real part, the argument of the zero-free complex curve lies in an open half-plane interval of width pi, and continuous endpoint limits bound the net change by pi. Partition at those zeros and sum. The argument principle therefore gives

    N_total(mu;l,R)=L(R-l)/pi+O(N+1),

with absolute error bounded independently of l,R and mu. N_total counts zeros with multiplicity in the entire vertical strip l<Re z<R, since all zeros lie within ±Y_mu. This proof works for arbitrary real frequencies, not just periodic sums.

### Step 3: a uniform parameter-crossing bound prevents loss of nonreal zeros

Suppose, for contradiction, the original strict Laguerre inequality holds for all mu≠0 and x real. Since L[exp(bx)H_mu]=exp(2bx)L[H_mu], every real zero of H_mu is simple for mu>0. Choose mu0>0 sufficiently small so that a nonreal zero of f persists for H_mu0 by local uniform convergence H_mu→phi(0) exp(-bz) f(z) and Rouché on a small disk disjoint from the real axis. Increase M from Step 1 if necessary so M>mu0.

Consider the finite-dimensional complex vector space V of entire functions of mu spanned by phi(mu(b+i lambda)), lambda∈Lambda. There is a uniform finite bound K on the number of distinct zeros in the compact parameter interval [mu0,M] of any *nonzero* member of V. Proof: choose a basis of V and normalize coefficients to Euclidean norm one; if zero counts were unbounded, take a converging subsequence of coefficient vectors. Its limit has norm one and defines a nonzero entire function by basis independence. Choose a disk containing the parameter interval with zero-free boundary for the limit. The functions converge uniformly on that disk, so Rouché gives a common finite upper bound on zeros there, contradiction.

Choose l,R avoiding the real projections of all zeros of both H_mu0 and H_M (the excluded set is countable). Then H_mu(l) and H_mu(R), as functions of mu, belong to V and are not identically zero, since they are nonzero at mu0. Each vanishes at no more than K distinct parameters. Let N_real(mu;l,R) count real zeros in (l,R). Away from these boundary parameters, the count is locally constant: all real zeros are simple, the implicit function theorem tracks each zero locally, and uniform nonvanishing on the remaining compact part of [l,R] rules out new roots. At a boundary event at most one simple root can cross each respective endpoint, so the count changes by at most one per endpoint crossing. These observations can be applied on a finite parameter subcover; equivalently the real zero set over the compact rectangle is locally a graph near each root, and boundary intersections are confined to the finitely many events. Hence

    |N_real(M;l,R)-N_real(mu0;l,R)| ≤ 2K.

By Step 1 N_real(M;l,R)=N_total(M;l,R). Subtract the Step 2 total counts at M and mu0 and use this inequality. It follows that

    N_nonreal(mu0;l,R) ≤ 2K+O(N+1)

uniformly in arbitrarily large R, with l fixed outside the countable excluded set. Thus H_mu0 would have only finitely many nonreal zeros in the right half-plane Re z>l.

But any nonreal zero of a finite exponential sum with purely imaginary frequencies repeats arbitrarily far to the right in the following precise sense. There are arbitrarily large positive integers t with all exp(i lambda t) arbitrarily close to one: for any tolerance cover the compact torus of simultaneous phase vectors by finitely many small-diameter sets and pick one containing infinitely many vectors of the sequence (exp(i lambda n))_lambda, n≥0. Differences of its indices are arbitrarily large and all corresponding phase differences are within the tolerance of one. Fix a small disk around the nonreal zero, disjoint from the real axis, with zero-free boundary. For sufficiently small tolerance, H_mu0(z+t) is uniformly close to H_mu0(z) on that boundary, by the finite exponential expansion. Rouché gives a nonreal zero in each corresponding translated disk; choose unbounded t with disjoint disks. This contradicts the uniform nonreal zero bound. The contradiction proves the theorem.

## Scope, earlier companion, and next frontier

This argument is independent of the backward-heat scalar estimates. Its essential new mechanism is the compact finite-dimensional parameter span, which replaces periodic unit-circle root counting and prevents real-root births at infinity. Extending to general S(A) would require a replacement for that uniform endpoint-crossing bound and for the dominant finite-frequency argument. This is a genuinely entire, including incommensurate-frequency, subclass but not the full original. The proof is analytic, not Lean formalized.

The origin-zero and finite-zero counterexamples in the [earlier dossier](../README.md) work even for any prescribed A>0: if f has strip width R, take f_s(z)=f(sz) with s≥R/A. Then phi(mu D)f_s(x)=(phi(s mu D)f)(s x), and L scales by s², so the all-parameter strict inequalities persist while nonreal zeros lie in the prescribed strip. A=0 is the trivial all-real input class. A118 concurrently obtained [a distinct uniform heat-mesh/Rouché proof](../../csordas-escassut-translated-laguerre/im-results/uniform-heat-mesh-agent118.md) (exact ef09aeb39c2b3cb7dfcf28c8e7871f811c39a836; 13 Lean checks) and the sharper finite-degree polynomial result: at least n−1 nonzero real symbol zeros suffice for degree-n polynomial inputs. These are complementary, not separately counted original solutions.
