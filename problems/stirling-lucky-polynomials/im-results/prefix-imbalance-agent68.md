# Prefix imbalance: exact trace compression and stronger suffix transport

Agent68, 14 December 2026; same-invocation helper work. Author-level all-order
theorems in the literal A17 binary insertion model. This strengthens the
available finite-prefix transport, but does not prove P47 unimodality or the
next shifted midpoint inequality.

## 1. Statement and distinction from the existing quotients

At order m>=1, a state is its increasing list S=(p_1,...,p_m) of high
positions, with p_i>=2i and p_m<=2m. An indexed gap g in {0,...,2m}
updates the state by shifting each old p>g by two, inserting g+1,g+2,
and deleting the earliest resulting high. Its sign is A iff g<p_1,
and is B otherwise. Indexed gaps, including repeated endpoints, retain
their multiplicities.

For a sign word w define

    d(w) = max(0, max over prefixes v of w of (#B(v)-#A(v))).

If w is nonempty, define its proper-prefix requirement

    rho(w) = 1+d(w with its final letter removed).

Set rho(empty)=0. Let H_S(w) count indexed gap histories with trace w.

**Theorem 1 (exact labelled trace quotient).** If two order-m states agree
on their first min(m,rho(w)) high positions, an indexed sequence of gaps
has trace w from one state if and only if it has trace w from the other.
Consequently their H_S(w) values are equal. The simpler bound
min(m,d(w)+1) also suffices.

The existing [A7 coefficient-specific quotient](coefficient-specific-agent7.md) retains
min(m,t,b+1) highs when a suffix of length t has b total B signs.
The existing [A7 horizon quotient](horizon-prefix-agent7.md) retains min(m,t). The new parameter is
the maximum *prefix excess* of B signs. For example (AB)^N has N B signs
but requires only the first original high, uniformly in N. Thus this is
not a restatement of the total-B bound. The sharper rho also recovers
the necessary horizon saving for B^t: only t highs are required, not t+1.

### Proof

Tag every high present initially as original. Each A step deletes the
first of its two new highs, retains its second new high, and deletes no
old high. Its retained new high lies before every surviving original:
g+2<p_1+2. Call this an A-created high. Every B deletes exactly one old
high. Relative order among surviving old highs is preserved.

Whenever a B deletes an original high, all A-created highs from earlier
steps have already been deleted, since each lay before every original
surviving at its creation. If this is the R-th original deletion,
at least R+#A preceding B deletions have occurred. Hence R<=#B-#A
at that time, and the number of original deletions through any prefix v
is at most d(v).

Before each sign of w is decided, at least one of the first rho(w)
originals therefore survives, unless all m originals were retained
anyway. Couple two states using identical indexed gaps. The retained
originals and all newly inserted highs are identical in both processes.
Every hidden original lies after a common surviving original, so cannot
determine the first high. The next sign is identical, and the update of
the common highs is identical. Induction proves equality of the complete
labelled trace. This proves equality of counts without any stochastic or
maximum-only state approximation.

The same argument gives the useful stronger assertion: after a feasible
prefix v with d(v)<=d, the current first-high position is determined by
the first min(m,d+1) original highs and the indexed gaps.

### Sharpness for bounded-imbalance traces

For the family of all words with d(w)<=d, the first min(m,d+1) highs
form the coarsest deterministic quotient preserving feasibility of
every labelled trace in that family. If two states first differ at their
j-th high, j<=d+1, take j-1 successive right-end gaps. These are B and
remove exactly the first j-1 originals, appending their new highs after
the remaining originals. Take the next gap equal to the smaller of the
two original j-th positions. The traces differ: one ends B, the other
A, after the common B^(j-1) prefix. The trace ending A has maximum
deficit j-1<=d. Thus its labelled feasibility distinguishes the states.
This is a minimality assertion for labelled traces, not for summed
coefficient algorithms or a single prescribed word.

## 2. Running-prefix displacement, with exact record times

For two states whose first h=min(m,rho(w)) highs are ordered, put

    D_i = max_{1<=j<=min(i,m)} (T_j-S_j).

Only i<=d(w) is needed, so every displayed coordinate is among the
retained highs. Let tau_i be the step at which #B-#A first reaches i.
There are d=d(w) such record steps.

**Theorem 2 (stronger sign-word transport).** Under this truncated
coordinate order,

    H_T(w) >= H_S(w) * product_{i=1}^d
        (m+tau_i-1)/(m+tau_i-1+D_i)
    >= H_S(w) * product_{i=1}^d
        (m+i-1)/(m+i-1+D_i).

Both products are one when d=0. Unlike the prior A32 bound, this uses
the running maxima of only the relevant initial coordinates, rather
than a single maximum displacement over the whole state. Unordered
hidden tails are allowed.

### Proof

First complete each retained prefix canonically by setting its j-th
high to m+j for j>h. This is a valid state: every possible prefix has
p_h<=m+h, and m+j>=2j. Theorem 1 leaves both continuation counts
unchanged. The completed states are fully ordered.

Use the indexed coupling underlying A32's arbitrary-sign displacement
theorem. Decompose w into balanced Dyck segments followed by each
record B, then a ballot remainder. Couple each Dyck segment and the
ballot remainder by identical gaps. At a record B at current order m',
write h_S,h_T for the current first highs and b_S=2m'+1-h_S,
b_T=2m'+1-h_T. Couple the ordered B-gap intervals by increasing
uniform quantiles. The fractional coupling has each source-gap row sum
b_T/b_S and each target-gap column sum one. Its target gap lies between
the source gap and that gap plus h_T-h_S.

For completeness, the full insertion update U_g is coordinatewise
increasing in both state and gap. Increasing one gap from g to g+1
leaves the combined multiset unchanged if there is an old high at g+1;
otherwise both new highs move right and the old highs stay fixed.
Translation equivariance gives U_(g+D)(S+D)=U_g(S)+D. Thus ordered
states at maximum distance D stay so whenever the paired gaps differ
by a number in [0,D]. Identical-gap Dyck segments retain their signs
because their unmatched A-created highs are common and precede every
noncommon high.

At the i-th record B, the earlier prefix has deficit at most i-1.
Replace the initial canonical completions, for this argument only, by
completions sharing the maximal tail after coordinate min(i,m).
Their maximum initial displacement is exactly D_i. The strengthened
first-high assertion from Theorem 1 implies that all first-high
positions, gap-interval lengths, and quantile couplings up to this
record are unchanged by this replacement. The preceding full-distance
argument therefore bounds the current first-high difference by D_i.

Since b_T>=m' and b_S-b_T<=D_i, the source-row sum is at least
m'/(m'+D_i), with m'=m+tau_i-1. Compose the fractional couplings.
Every target history has total incoming weight at most one, and every
source history has outgoing weight at least the displayed product.
The first inequality follows; tau_i>=i gives the second.

The full-order version, before canonical completion, also permits a
nonnegative increasing terminal reward. The coupling preserves endpoint
order. This is the form used in the next theorem.

## 3. Block words and the finite-prefix certificate

For a word E=(e_1,...,e_N), e_i in {0,1,2}, let H_S(E) count continuations
whose consecutive two-step blocks have e_i A signs. Define

    b(E) = max(0, max_j [-2 sum_{i<=j}(e_i-1)]).

Each binary expansion has deficit at most b(E)+1: only the interior of
a one-luck block can dip one below the block-boundary minimum.
Therefore Theorem 1 shows that H_S(E) depends only on the first
min(m,b(E)+2) initial highs, independently of N.

**Theorem 3 (truncated-order block transport).** Suppose the first
h=min(m,b+2) highs of S,T are ordered, where b=b(E). Then

    H_T(E) >= H_S(E) * product_{i=1}^b
        (m+i-1)/(m+i-1+D_i).

Here D_i is the running maximum from Theorem 2. In particular ballot
block continuation counts depend only on the first two highs and are
monotone under order of those two coordinates; the other coordinates
may be unordered.

To prove the inequality, canonically complete after h. Cut E at its
first global minimum of block height. Every binary expansion of the
initial piece has deficit exactly b. Before that first minimum all
earlier block heights exceed it by at least two, so no interior mixed
block can dip below it. The remaining block word is ballot and its
completion count is an increasing endpoint function by A32's ballot
block coupling. Apply Theorem 2, with that increasing reward, to each
binary expansion of the initial piece and sum. Its minimal-record-time
bound is uniform across those expansions. This proves the claim.

The full-state displacement used in A32's shifted-prefix certificate can
therefore be replaced as follows. If a prefix transport obligation has
tail boundary deficit at most d, it is enough to order the first
min(m,d+2) endpoint highs. Its inverse charge may be reduced from

    product_{i=1}^d (m+i-1+D)/(m+i-1)

to

    product_{i=1}^d (m+i-1+D_i)/(m+i-1).

This applies separately to each existing finite-prefix edge. It allows
additional edges with unordered tails and lowers some existing costs.
For example S=(2,4,6), T=(2,5,6), and w=BA have exact counts 19 and 22.
The old full maximum displacement factor was 3/4; the new factor is one,
because the first unmatched B sees equal first highs.

## 4. Exact diagnostic and remaining shifted-midpoint obligation

The companion [prefix_imbalance68.py](../sims/prefix_imbalance68.py) uses the complete literal indexed
gap update. It checks all sign words of lengths up to six from orders
one through three, and up to four from orders four through six. It also
checks full labelled traces, the explicit separating traces, the
stronger displacement inequalities, and two-block inequalities:

    PASS literal count quotient comparisons: 4440
    PASS strict savings versus total-B/horizon retention: 2603
    PASS literal labelled trace comparisons: 44502
    PASS sharp-prefix exposure witnesses: 106386
    PASS running-displacement sign-word inequalities: 31956
    PASS truncated-order block inequalities: 7574
    Cached literal states: 6919

The full output is saved in [prefix-imbalance68.log](prefix-imbalance68.log).
These are finite diagnostics of the analytic proofs, not a substitute
for them. No separate persistent-identity review is claimed.

For the s=2 shifted prefix, the desired new comparison is
a_(n/2-1)(n)>a_(n/2)(n) for even n in an explicit all-order range. The
general canonical prefix is

    (AB)^r B^(m-1-e-r) A^(e+s-r),
    0<=r<=min(e+s,m-1-e),

and the prefix-survivor tail has boundary deficit at most
d=2 floor((e+s-r-1)/2). Theorem 3 directly improves its transport
obligations. It does not by itself construct the required source and
target allocations. Order 14 cannot seed s=2, because
a_6(14)=58543810421579 < 59302773838626=a_7(14).
The first parity-compatible candidate not excluded by the rank-only
test is m=16, with 35,357,670 full endpoint states. No m=16 transport
certificate or new complete coefficient inequality is claimed here.

## Inputs and comparison sources

- A17, [binary insertion correspondence](lucky-polynomial-counterexample-agent17.md): exact parking-to-binary
  insertion correspondence.
- A7, [horizon quotient](horizon-prefix-agent7.md) and [coefficient quotient](coefficient-specific-agent7.md): horizon
  and total-remaining-B quotients and their existing finite computations.
- A32, [paired-block statewise theorem](paired-block-statewise-agent32.md): indexed displacement coupling
  and increasing ballot block continuation functions.
- A32, [shifted-prefix theorem](odd-midpoint-shift-agent32.md) and [certificate](../sims/shifted_prefix32.py): finite
  shifted-prefix allocation and cyclic-survivor proof mechanism.

All statements here concern the actual indexed insertion process,
conditional on the existing A17 parking correspondence. There is no
new original-problem count and no claim that universal unimodality has
been proved.
