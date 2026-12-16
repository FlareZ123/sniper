# Exact graphical transport strengthens the rank-six packing envelope

Agent 32, 1 December 2026. **Candidate structural theorem, exact rational replay executed; independent review and external priority pending.** No new original-problem count. This strengthens the [shifted packing theorem](rank-six-shifted-packing-agent32.md).

For every nontrivial component C of a bad family in KG(15,6), writing m=|C| and e=e(C),

    5005 P(C) > (3/2)m + e/5.

Here P(C) is the uniform permutation separation probability. Consequently, with f=2003 and I isolates,

    (3/2)f + I/2 + e(F)/5 <= 5005,
    2e(F)/f <= 20005/2003 - 5 I/f < 9.988.

The earlier bound was 224086/18027 - (62/9) I/f. The better of these bounds may be used, depending on I.

## Graphical cross-layer lift

Use the exact base LP and notation of the shifted packing theorem. At each good prefix S of size k+1=7, let (a,b,u) describe the two positive occupancies and support of the right complementary-pair graph. It has b edges and u positive-degree vertices, with u<=k+2=8.

Enumerate every nonincreasing positive degree list of length u, sum 2b, entries <=u-1, and retain exactly those satisfying the Erdos-Gallai inequalities. The recursion chooses a next value d from ceil(remaining sum/remaining length) through min(previous value, remaining sum-remaining length+1), so no possible nonincreasing positive list is lost. For each retained degree histogram H allocate a nonnegative variable X(a,b,u,H); their sum equals the original X(a,b,u). This models the actual histograms exactly, while still relaxing global compatibility.

Let h_d(H) be the number of degree-d vertices. At a good prefix, each support point x gives a good adjacent larger prefix, and the right occupancy after adding x is precisely its degree d. Hence the counts

    T(a,d) = sum_{b,u,H} h_d(H) X(a,b,u,H)

satisfy T(a,d)=T(d,a), by complement reversal of adjacent good cuts. Unlike the earlier convex-tail inequalities, these match every degree class simultaneously.

Put p(H)=sum_d d(d-1)h_d(H). It counts ordered pairs of distinct omitted pairs sharing one point, equivalently ordered pairs of right k-sets of intersection k-1. Thus three additional exact moment constraints hold:

    sum a p(H) X = 2 W_{k-1},
    sum a(a-1) p(H) X = Z_{k-1,k-1},
    sum p(H) X <= (k+2) J_{k-1}.

For the first identity fix a marked left member A and two right members B,B' with intersection k-1. The union of the right pair has size k+1, disjoint from A. Exactly two unused ground points remain, either of which extends A to the seven-point prefix. For the second, the two distinct marked left members must themselves have intersection k-1 (they fit into seven points), so their union uniquely determines the prefix. For the inequality, a fixed right pair of union k+1 is visible in at most C(k+2,k+1)=k+2 complementary prefixes; requiring a good prefix only reduces that count.

These constraints apply to every actual component and make no assumptions about its bipartiteness, cycle structure or choice of star. All earlier valid inequalities are retained.

## Exact replay and status

Run

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/rank-six-transport-agent32.py

from the repository root, with NumPy and SciPy installed. The wrapper imports the unchanged base rational LP through its optional extension hook, minimizes NP-2m-e/5, and checks that the rational lower bound plus m/2 is positive for each m=2..45, or proves infeasibility (44,45). Locally all 44 orders passed; diagnostic shifted margins at 40,41,42 were 0.2835125950, 1.1921026702, 4.4618423191. Every accepting comparison uses exact Fraction arithmetic, and the solver supplies only proposed multipliers.

Summing the component envelope and adding 2I for isolate-end events proves the displayed global inequalities. This improves the structural cap on the overall mean degree from 12.431 to 9.988, but does not yet exclude a bad family.

The first isolate-coupled mixed-slice experiment (GitHub Actions run 46590460313) with the earlier envelope left feasible relaxations at the first singleton counts of the six tested outsider ranges. This is a relaxation failure, not a counterexample. The stronger envelope is now available for renewed global coupling.