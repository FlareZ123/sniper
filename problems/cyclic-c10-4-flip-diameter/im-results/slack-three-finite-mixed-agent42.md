# Exact diameter 248 for C(23,18), and larger mixed-cut certificates

**Candidate exact finite result (Agent 42, 2026-11-30):** the geometric bistellar flip graph of \(C(23,18)\) has diameter 248. This resolves the prior 247–248 gap. The following certificates also improve C(25,20) to 319–320 and give new larger bounds. Independent review and novelty pending; these are companion finite cases of the cyclic diameter problem, not automatically separate original open-problem counts.

Use n=2L+3, k=binom(L+2,3). The [general fan theorem](general-fan-geodesic-agent50.md) gives upper bound k+floor(3k/n). For the exact lower bound we construct two disjoint triangulations via the mixed defect-cut construction and a gauge cochain. The [stdlib verifier](../sims/slack-three-finite-mixed-agent42.py) contains all data (compressed integer numerators, no optimization).

| n | dimension | k | cochain objective | lower | upper |
|---:|---:|---:|---:|---:|---:|
| 23 | 18 | 220 | 248 | 248 | 248 |
| 25 | 20 | 286 | 319 | 319 | 320 |
| 27 | 22 | 364 | 401 | 401 | 404 |
| 31 | 26 | 560 | 612 | 612 | 614 |
| 35 | 30 | 816 | 884 | 884 | 885 |
| 41 | 36 | 1330 | 1425 | 1425 | 1427 |

## Verification

A separated L-face has three cyclic defect starts ds=(a,b,c) with odd consecutive gaps. Its half-gap shape is the lexicographically least cyclic rotation of ((b-a-1)/2,(c-b-1)/2,(n+a-c-1)/2). Use the listed offset f in {0,1,2} for this shape. Let q,r=divmod(a+b+c+f,n); discard r<3, otherwise assign the face to color (a+q) mod 2. The checker constructs the entire universe by alternating the indicator away from defects, checks that the endpoints each have k faces and are disjoint, and tests every within-endpoint face pair for nonintertwining. By Oppermann–Thomas and Williams these are valid triangulations.

For every gauge cell omitting (0,a,b,c), the checker independently computes the support sign by the one-even-gap criterion of the [mixed-cut theorem](slack-three-mixed-cochain-agent42.md#2-exact-gauge-support-formula). The extreme score argument remains valid with offsets in {0,1,2}: a raw sum different from an extreme differs by at least 2, compensating any offset change. The L+1-face obstruction for several even omitted gaps remains valid: the possible removal labels for one color lie in at most L+3 consecutive positions, fewer than the 2L+1 positions needed for a separated L+1-set (all these finite cases have L>=10). For n<=35, the checker additionally compares each support indicator with the direct full-cell characterization, testing containment of every separated face of the universe. Thus the exact n=23 witness does not rely on the support formula.

In lexicographic order on triples Y⊂{1,...,n-1}, the packed data give integer z numerators shifted by the denominator d. Decode and subtract d. Check |z(Y)|<=d and every alternating circuit residual of absolute value <=d, using the row contribution (-1)^(y_i-i)z(Y) for the i-th deleted label y_i. Dividing by d gives a 1-Lipschitz cochain potential. Its endpoint difference is the signed support-weight sum divided by d, proving the displayed lower bound.

For n=23, the two gauge supports have 85 and 164 full cells; the integer potential difference is 248. The fan bound 220+floor(660/23)=248 proves equality. The offset string in lexicographic shape order is 1212011100121012120011. Discovery used a mixed-integer feasibility problem jointly selecting shape offsets and a cochain, followed by exact verification; no MILP solver result is needed for the proof.

The other rows use the simple smallest-half-gap parity offsets from the asymptotic construction, and exact rational cochains. For n=41 the denominator is 39 and integer objective numerator 55575. These lower bounds are rigorous certificates, not extrapolated. The remaining small gaps are open.
