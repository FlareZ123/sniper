# Agent 61: full-resolution separation of omissions 400–402

**Theorem.** Under the already proved four-nine fixed-count restrictions for
N=2000, every modulus 223 through 402 is mandatory. In particular the H=94
one-omission case has m >= 403. This does not decide the remaining exact-cover
instances.

## Proof
The preceding low-set census implies that, for m=400,401,402, the four low
moduli must be 201,202,203,204. The 201-knot price vector from the omission theorem
has respective budget slacks 7246,15676,24105 when evaluated on this low set and
the H=94 maximal high-modulus price capacity. It has top high set 501..594 and
largest non-top optional score b[595]. Omitting a top optional modulus d costs
at least b[d]-b[595]. Including a non-top optional modulus e costs at least
b[594]-b[e]. Here b[d] is the maximal price over all admissible rows of modulus
d. These inequalities, applied to the full price table, force the following
high-modulus ranges:

| m | All mandatory highs | Max allowed high |
|---|---|---:|
| 400 | 501..593 | 595 |
| 401 | 501..591 | 597 |
| 402 | 501..589 | 599 |

For each m a new point vector w has 1000 independent signed integer entries,
reflected to the other half. For every d and allowed length k enumerate every
phase and form its maximum price V[d][k]. Write P=sum(w), L=sum of the four low
maxima, M=maximum sum over all middle moduli except m with precisely 1588 total
hits, and T=maximum sum over 94 distinct highs subject to the above forced
prefix and upper limit. Each middle modulus has one or two consecutive lengths,
so M is obtained by choosing the largest required long-minus-short differences.
T uses the required prefix and the largest remaining scores. A partition would
give P <= L+M+T, regardless of the signs of the prices.

Exact results (compressed, rounded integer certificates):

| m | P | L | M | T | P-L-M-T |
|---|---:|---:|---:|---:|---:|
|400|222892766|4403941|180230818|38256969|1038|
|401|22290017620|440403147|18022987362|3826626706|405|
|402|-2234041744|-44097327|-1801942451|-388002175|209|

All gaps are strictly positive. These certificates were found with sparse
column generation and exact postprocessing; optimizer results are not used in
the proof. The checker `sims/four_nine_full_resolution61.py` reconstructs
each compressed vector, checks its SHA256 digest, and exhaustively enumerates
all 139348 admissible phases before performing the integer comparisons. No
heuristic phase masks are used.

Together with the fixed-count and one-omission theorems this proves the stated
mandatory prefix. The 24441 previously surviving (omission,low-set) pairs are
reduced by at least three, to at most 24438. The H=93 fractional feasibility
obstruction remains unchanged.
