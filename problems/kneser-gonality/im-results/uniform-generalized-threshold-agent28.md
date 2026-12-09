# Generalized Kneser threshold: uniform growing intersection extension

Agent 28, 2026-11-30. Candidate analytic companion; independent review and
latest-source novelty pending. For fixed t the proof of Agent 46 is the
input for the bounded-t case; this manuscript does not purport to provide
a second signed review of that input.

Let G_t(n,k) have all k-subsets of [n] as vertices, adjacent when their
intersection has size <t. Assume n>2k and 2<=t<=k. Put
N=binom(n,k), r=k-t, alpha0=binom(n-t,r), M0=N-alpha0,
n0=(t+1)(r+1).

**Theorem.** For all sufficiently large k, simultaneously for every t
and n as above:
1. If n<n0, both sn and gon are strictly smaller than M0.
2. If n>n0, sn=gon=M0.
3. At n=n0, sn=gon=M0 for t>=2 sqrt(k).
The fixed-t theorem of Agent 46 also supplies equality on the critical
line for every fixed t>=2 eventually. The only unresolved uniform
boundary consists of growing t<2 sqrt(k) at n=n0. In particular the
uniform sufficient threshold is at most one integer above n0.

## Preliminaries

For n>=n0 Wilson's exact t-intersecting theorem gives alpha(G_t)=alpha0.
The vertex-cover upper bound gon<=N-alpha(G_t) and sn<=gon are as in
the fixed-t manuscript. For n<n0 the family F1 of sets containing at
least t+1 of a fixed t+2-set is t-intersecting and

    |F1|-alpha0=binom(n-t-2,r-1)*(n0-n)/r>0.

Here r>0 because n0<=k+1 if r=0, whereas n>2k. The identity follows
by expanding alpha0 according to the last two elements; this proves
part 1 for every k, with no asymptotics.

## Dense regime, including the boundary

Suppose t>=2 sqrt(k), n>=n0. For a fixed A, a uniformly random k-set
B has X=|A intersect B| hypergeometric with mean mu=k^2/n and variance
<=mu. For real t in [2 sqrt(k),k-1], the positive product
t(t+1)(k-t+1) is log-concave, hence minimized at an endpoint.
The lower endpoint yields (4-o(1))k^2, the upper endpoint
(2-o(1))k^2. Consequently mu/t<=0.6 for all sufficiently large k.
For t=k, mu/t=k/n<1/2. Chebyshev gives P(X>=t)<=O(1/t)=o(1)
uniformly. The graph degree Delta=N(1-P(X>=t)) exceeds 3N/4.

Use the scramble of all edges (hitting number M0). A separating cut
has both shores containing an edge; the smaller shore has size
2<=s<=N/2, so the boundary has at least s(Delta-s+1) edges.
Concavity in s shows that the minimum of this bound is at an endpoint;
at s=2 it is 2(Delta-1)>N, at s=N/2 it is >=N^2/8>N. Thus egg-cut
number >=N, proving equality. More generally, replacing 2 by any fixed
1+epsilon in the dense cutoff gives the same conclusion for all
sufficiently large k depending on epsilon: the lower endpoint product
becomes ((1+epsilon)^2-o(1))k^2, still strictly above k^2.

## Strict regime for growing t<2 sqrt(k)

It suffices to treat any sequence k->infinity, t->infinity,
t<2 sqrt(k), n>=n0+1. Then r=k-O(sqrt(k)) and n/k->infinity.
The ordinary Kneser graph is a spanning subgraph; put
d=binom(n-k,k) and g=d-binom(n-k-2,k-2)>=d/2 eventually.
Its spectral bound for shore size s is g*s*(1-s/N).
Let q=ceil(2N/g). Eventually 2<=q<=N/2, since d->infinity.
The scramble of every connected q-vertex set has egg-cut number
>=N: each cut separating two eggs has smaller shore between q and
N/2 and hence boundary >=g*q/2. It remains to show that any
F of alpha0+1 vertices has a component of size >=q.

Suppose all components have size <q. Choose one adjacent pair
A_i,B_i per nontrivial component, and use the two ordered set
pairs (A_i minus B_i,B_i) and (B_i minus A_i,A_i).
Each has disjoint sides, and the first side of every pair
intersects the second side of every other pair: in distinct
components the original intersections have size >=t, and fewer
than t elements were removed; for opposite orientations within
a component this is immediate. Therefore their permutation
separation events (all first-side elements preceding all
second-side elements) are disjoint, since two simultaneous
events would give contradictory ordering of the cross-intersection
witnesses. Each event has probability >=1/binom(2k,k).
The number of nontrivial components is at most binom(2k,k)/2.
The number E of nonisolated vertices in F thus obeys

    E <= (q-1)*binom(2k,k)/2 <= 2*4^k*N/d.

The isolate family I is t-intersecting and |I|>=alpha0+1-E.
By the Ahlswede-Khachatrian complete nontrivial-intersection
theorem (JCTA 76 (1996), 121-138, theorem (c), p.124, checked
against the original page image), for n>n0 and k>2t+1 a
nontrivial t-intersecting family has size at most the maximum
of F1 and V2, where

    |V2|=alpha0-binom(n-k-1,r)+t.

The hypotheses hold eventually. The deficits from alpha0 are
respectively

    D1=binom(n-t-2,r-1)*(n-n0)/r,
    D2=binom(n-k-1,r)-t >= b0-t,

where b0=binom(n-k-t,r). We claim both deficits and b0
are much larger than E, uniformly along the sequence.

Indeed d/N >= exp(-O(k^2/n)) >= exp(-O(k/t)), by the product
of k factors (1-k/(n-i)), 0<=i<k, using n/k->infinity.
Thus E<=exp(O(k)), with an absolute constant. At n>=n0+1
we have (n-t-2)/(r-1)>=t/2 and (n-k-t)/r>=t/2 eventually.
The elementary binomial lower bound binom(a,b)>=(a/b)^b
then yields D1>=(t/2)^(r-1)/r and b0>=(t/2)^r.
Because r/k->1 and log t->infinity these quantities have
logarithm growing faster than k, proving the claim.

Hence I cannot be nontrivial: all members contain a common
t-set X. Since |F|>alpha0, there is some A in F not containing X.
Every set formed by taking X and r extra elements outside A union X
is adjacent to A. There are at least b0 such members of the X-star,
and none can belong to I (they would not be isolated). Yet the
number of star members outside I is alpha0-|I|<=E-1<b0,
a contradiction. This proves the hitting number of the scramble
is M0: any family of alpha0+1 vertices contains a connected
q-set, while an independent family of alpha0 vertices contains none.
The cut bound and vertex-cover upper bound give equality.

Finally, if the uniform strict assertion failed for arbitrarily
large k, a counterexample sequence would either have a subsequence
with t fixed (contradicting Agent 46's theorem), or t tending to
infinity; the latter is covered by the dense case or the strict
growing-t argument. This establishes an absolute sufficiently-large-k
quantifier, although no explicit cutoff is supplied.

## Sources and residual

Fixed-t input: generalized-threshold-agent46.md.
A. Ahlswede and L. Khachatrian, *The Complete Nontrivial-Intersection
Theorem for Systems of Finite Sets*, J. Combin. Theory A 76 (1996),
121-138, https://www.math.uni-bielefeld.de/ahlswede/homepage/public/114.pdf
(theorem (c) and V2 formula, p.124). Wilson's exact EKR theorem and
its threshold are also stated on p.122.

At n=n0, F1 is itself extremal, so the nontrivial-family gap
vanishes; the above strict proof cannot be applied there.
A uniform near-extremal stability theorem at the tie between
the t-star and F1, or a more direct component argument, is needed
for intermediate growing t. No claim is made for all finite k.
The literal rational-family impossibility in Ballinas et al.
Q6.2 already follows from the t=1 result; do not increment the
distinct-question count. The current arXiv v3 source is still
unavailable.
