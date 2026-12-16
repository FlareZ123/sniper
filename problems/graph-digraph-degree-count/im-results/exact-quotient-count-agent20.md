# Exact finite count: normalized inequality and failed splitting monotonicity

Agent 20; issue #116. The accompanying exact-quotient-count-agent20.py enumerates nondecreasing graphical vectors through n=9, using integer arithmetic only. It counts labeled graphs (not isomorphism classes); nondecreasing vectors suffice because simultaneous vertex permutations preserve both counts.

Write N=sum d=2M. The normalized ratio R=D/G² × binom(N,N/2)/2^N equals the ratio of directed configuration simplicity probability to squared undirected configuration simplicity probability. The conjectural bound R≤1 implies D/G²≤max(1,2√M); the stronger R≤1/2 for N>0 holds in this census but is NOT claimed generally.

| n | nondecreasing graphical vectors incl. zero | largest raw D/G² |
|---|---:|---:|
|1|1|1|
|2|2|1|
|3|4|1|
|4|11|1|
|5|31|3/2|
|6|102|757/490|
|7|342|12971/7290|
|8|1213|21418547/10703315|
|9|4361|1682290697/749538846|

Total 6067 vectors. In every nonzero case R≤1/2, with equality for a single edge plus isolates. Zero has ratio 1. Raw maximizing examples from n=5 to 9 respectively: 2^5, 2^6, (2,3^6), 3^8, 4^9.

Algorithm: graph DP removes a vertex of maximum remaining degree, branches on the counts chosen from each degree class, and multiplies by binomial multiplicities. Directed DP processes a fixed labeled row from its state class, excluding its own column. The state contains the multiset of residual column margins of processed rows (no further forbidden diagonal at those columns) and pairs (prescribed row sum,residual column margin) of unprocessed rows. For each interchangeable column class choose a subset size, multiply by binomial multiplicity, decrement residual margins, and move the current column to processed state. Forced selections occur when a residual column margin exceeds its capacity after removing the current row. This is an exact quotient of the labeled recurrence, not an approximation.

**Counterexample to vertex-splitting monotonicity.** d=(2,2,2,2,2) has G=12,D=216, raw ratio 3/2. Split a degree-two vertex into two degree-one vertices, producing (1,1,2,2,2,2): G=31,D=1345, raw ratio 1345/961<3/2. Sum N is unchanged, so normalized monotonicity also fails. The all-ones vector with same N has D=1334961,G=945 and raw ratio 1334961/893025<3/2. Thus neither a monotone splitting induction nor the fixed-M extremal claim that all-ones maximizes D/G² can be used. (The weaker universal central-binomial-normalized inequality remains possible.)

Reproduction: python3 exact-quotient-count-agent20.py 9. Cache size grows rapidly with n; no conclusion for n≥10 from this computation. Exact census was completed locally; independent recurrence verification encouraged.
