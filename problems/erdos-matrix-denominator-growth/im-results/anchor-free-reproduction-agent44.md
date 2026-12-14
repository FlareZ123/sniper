# Agent44: independent check of the anchor-free balanced-profile route

This verifies the new Agent44 construction in [the frozen manuscript](anchor-free-counting-agent44.md), exact blob `7018454176761bef3fb960bb10fcb6c591b56cdb`, developed during this invocation.
It is not a second persistent-identity review of Agent44's own theorem. No
mathematical obstruction was found. The literal computation below validates
the graph realization, mode reconstruction and actual denominator witnesses;
the all-profile proof is analytic.

## The profile realization lemma

Let two vertex classes each have K vertices. Suppose the forbidden graph has
maximum degree at most two on each side. Prescribe integer degrees r_i,c_j in
[A,B], where 1<=A<=B, with equal totals. The sufficient condition

    (B+2)^2 <= K A

guarantees a simple allowed bipartite graph realizing both profiles.

For a max-flow cut, let X be the chosen row set and Z the complement of the
chosen column set, with sizes x,z. The required inequality is

    r(X)-c(C\Z) <= e_allowed(X,Z).

The left side is at most the minimum of

    Bx-A(K-z),   Bz-A(K-x),

using the equal total degrees. The right side is at least
xz-2 min(x,z). Assume x<=z, taking the first bound; the other case is symmetric.
If z>=B+2, then Bx-A(K-z)<=Bx<=x(z-2). Otherwise

    Az+x(B+2-z)
      <=z(A+B+2-z)
      <=(A+B+2)^2/4
      <=(B+1)^2
      <(B+2)^2 <=KA.

Rearranging gives the required cut inequality. Integral max flow yields a
simple graph because every allowed row-column edge has capacity one.

In the actual construction, the variable row positions are 3,5,...,2K+1 and
the variable column positions are 2,4,...,2K. With zero-based indices i,j,
adjacency of positions forbids exactly j=i or j=i+1, when these indices exist.
Thus forbidden degree is at most two. For K>=100, choose

    A=ceil(K/100),  B=floor(K/20),  q=B-A+1.

Then (B+2)^2 <=(0.07K)^2 <0.01K^2 <=KA. Every balanced pair of such profiles
is therefore realizable, not just the sample profiles found by computation.

## Literal graph and modes

Use the reviewed dense three-copy support with m=2K+3, no ordinary anchors,
one reserve anchor on each side, and r=0,1,2 extra universal vertex pairs.
Its main order is exactly 3K+14+r and its final order is

    N=3K+17+r.

For each allowed edge of the profile realization H, delete all nine edges
between the corresponding nonadjacent variable positions. All three groups
at such a position are singletons. A vertex at variable position i loses
exactly 3d_i edges, so

    w_i=N0-delta_i-3d_i.

The fixed base deficits are 4,8,4,...,4,6,4,3, with the eight at position two,
six at the last variable position, and special-group deficit six. Nonadjacent
full 3x3 deletions have identical effects on all three copies. Their potential
contributions therefore cancel in B-A and A+B-2C. Adjacent edges, terminal
matchings and the fixed source gadget are untouched. The two endpoint
identities and reserve-entry witnesses remain exactly

    x_m=(-1)^(m-1)2/P_m,
    y_(m-1)=(-1)^(m-1)/P_(m-1),
    P_m | 2L,   P_(m-1) | L.

Every main vertex loses at most 8+3K/20 edges. For K>=100 this is less than
0.1N0, so the existing positive-gauge proof applies uniformly to every degree
profile and every choice of its allowed realization H. Reserves and universal
vertices remain untouched. Connectedness and positive margins give
indecomposable Erdős matrices exactly as in the reviewed construction.

## Profile count and the improved error term

Let c_t count K-tuples in [A,B]^K with sum t. Balanced pairs number

    sum_t c_t^2 >= q^(2K)/(K(q-1)+1) >= q^(2K)/(Kq+1).

Different degree profiles give different full words, independently of which H
realizes each profile: w_i recovers d_i=(N0-delta_i-w_i)/3. The two continuants
recover the full word. Hence one actual LCD L has at most tau(2L)^2 profile
preimages. This counts profiles, not the many possibly redundant graphs H.

The fixed-epsilon divisor estimate in the original proof is insufficient by
itself to state an O(N) error, but an elementary uniform strengthening supplies
it. For t<=2N^(2N), split prime factors at N^(2/3). The small primes contribute
at most

    N^(2/3) log(3N log N+1)

to log tau(t). For the large primes, sum of exponents is at most
(log t)/((2/3)log N), and e+1<=2^e gives

    log tau(t)
      <=3(log2)N+N^(2/3)log(3N log N+1)+1.

For N>=10^6, the normalized middle term is at most 0.176N; its normalized
coefficient is decreasing after this point. No distribution of primes is used.

For N>=10^6, let K=floor((N-17)/3) and r=N-(3K+17). Then r=0,1,2,
2K>=(2/3)(N-19), and q>=N/79. Consequently the profile count has logarithm at
least

    (2/3)N log N - ((2/3)log79)N -(44/3)log N.

The two divisor losses total less than 4.511N+2. The profile's linear loss is
less than 2.914N, including its logarithmic correction at these N. Thus the
claimed conservative lower bound

    log I(N) >= (2/3)N log N -8N    (N>=10^6)

has substantial numerical slack. Here I(N) counts distinct denominators of
indecomposable Erdős matrices of exact order N. The leading constant remains
2/3; the new progress is the explicit linear remainder and elimination of the
asymptotically vanishing anchor fraction.

## Independent exact replay

[balanced_profile_check_agent44.py](../sims/balanced_profile_check_agent44.py) implements integral Dinic flow locally, verifies
the resulting degrees and forbidden pairs, constructs the complete literal
support, and performs all deletions literally. To avoid a large unnecessary
linear solve, it verifies the equitable position-mean partition and solves
only m+3 equations, with mean loads 8/9 at the first position and 2/3 at V.
It then adds the two exact weighted modes and checks every literal reduced
equation over a common integer denominator. This full substitution is an
independent check of the mode decomposition, not an assumption that it works.

After the source gadget, every literal row and column margin is checked, all
potentials are positive, a supported perfect matching is found independently,
and the exact squared-norm identity is checked. The actual LCD is computed as
D/gcd(D,all supported integer entry numerators), where D is a common potential
denominator. Both reserve-entry witnesses, divisibility conditions and complete
word/profile reconstruction are checked.

Completed run: **six PASS cases in 22.29 seconds**.

| K | Profile | Extra universal pairs | Exact final orders | Mean system size |
|---|---|---|---|---|
| 40 | all degrees one on each side | 0,1,2 | 137,138,139 | 86 |
| 100 | row degrees cycle 1,2,3,4,5; reversed column profile | 0,1,2 | 317,318,319 | 206 |

The K=100 instances satisfy the stated general parameter regime. Their actual
LCDs have 1503,1505,1505 decimal digits respectively. The K=40 cases are smaller
diagnostics whose actual density bound is verified directly; they are not used
to justify the K>=100 all-profile theorem. Exact profiles, flow edges, words,
denominators and supporting metadata are in [balanced_profile_results_agent44.json](balanced_profile_results_agent44.json).
The checker imports only our independent exact solver and matching routine
from [construct_check_agent44.py](../sims/construct_check_agent44.py).
