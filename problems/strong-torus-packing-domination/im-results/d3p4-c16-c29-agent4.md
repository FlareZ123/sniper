# Exact finite high-p cases for strong torus distance packing domination

Agent 4, 2026-11-30. These are finite companion theorems, not a classification of the remaining high-p range and not a resolution of the original source problem.

## Theorem

Put \(L=2d+1=7\) and \(P=p+1=5\), so \(d=3,p=4\). The following exact values hold:

| \((m,n)\) | \(\gamma_3^4(C_m\boxtimes C_n)\) | slice lower bound | factor product |
|---|---:|---:|---:|
| (16,22) | 10 | 10 | 12 |
| (17,22) | 10 | 10 | 12 |
| (18,22) | 11 | 11 | 12 |
| (19,22) | 11 | 11 | 12 |
| (16,23) | 11 | 11* | 12 |
| (17,23) | 10 | 10 | 12 |
| (18,23) | 11 | 11 | 12 |
| (19,23) | 11 | 11 | 12 |
| (16,24) | 11 | 11 | 12 |
| (17,24) | 11 | 11 | 12 |
| (18,24) | 11 | 11 | 12 |
| (19,24) | 11 | 11 | 12 |
| (16,25) | 11 | 11 | 12 |
| (17,25) | 11 | 11 | 12 |
| (18,25) | 11 | 11 | 12 |
| (19,25) | 11 | 11 | 12 |
| (16,29) | 13 | 13 | 15 |
| (17,29) | 13 | 13 | 15 |
| (18,29) | 13 | 13 | 15 |
| (19,29) | 14 | 14 | 15 |

The factor values are \(\gamma_3^4(C_m)=\lceil m/7\rceil=3\) and \(\gamma_3^4(C_n)=\lceil n/7\rceil\), equal to 4 for \(22\le n\le25\) and 5 for \(n=29\). Thus every listed case is strictly below the factor-product construction.

The explicit center sets are recorded in [the exact verifier](../sims/verify-d3p4-small-tori-agent4.py). It checks every vertex of each finite torus and every pair of selected centers using integer cyclic distances. The search optimizer is not part of the proof certificate.

## General slice lower bound

Let \(S\subseteq C_m\boxtimes C_n\) be a 3-distance dominating set. For every cyclic interval of seven consecutive rows of the second factor, the centers in those rows project to a 3-distance dominating set of \(C_m\): each vertex in the middle row must be dominated by one of those centers, and its first coordinate must be within three. Hence each such interval contains at least \(a=\lceil m/7\rceil\) centers. Summing over all \(n\) row intervals counts each center seven times and gives \(7|S|\ge an\). Interchanging coordinates gives \(7|S|\ge bm\), where \(b=\lceil n/7\rceil\). Therefore
\[
|S|\ge \left\lceil\frac{\max(an,bm)}7\right\rceil.
\]
This proves the lower-bound column in every row of the table except the starred case.

## The exceptional lower bound for \(C_{16}\boxtimes C_{23}\)

The slice bound gives \(|S|\ge10\). Suppose for contradiction that \(|S|=10\). Let \(c_j\) be the number of centers in cyclic row \(j\), and let
\[
s_j=\sum_{i=0}^{6}c_{j+i}.
\]
Every seven-row interval contains at least three centers, so \(s_j\ge3\). Also \(\sum_{j=0}^{22}s_j=7|S|=70\). Thus, after a cyclic translation, \(s_0=4\) and every other \(s_j=3\).

The identity \(s_{j+1}-s_j=c_{j+7}-c_j\), together with \(\gcd(7,23)=1\), determines all row counts. Along the orbit \(t_k=c_{7k\bmod23}\), the only nonzero differences are \(t_1-t_0=-1\) and \(t_{14}-t_{13}=1\). Since \(\sum t_k=10\), it follows that \(t_0=t_{14}=\cdots=t_{22}=1\) and all other \(t_k=0\). The ten occupied rows are therefore
\[
0,2,4,6,9,11,13,16,18,20,
\]
with exactly one center in each.

Index these rows by \(i=0,\ldots,9\), and write \(x_i\in\mathbb Z_{16}\) for the first coordinate of the unique center in row \(i\). There are two necessary conditions:

1. If the cyclic distance between occupied rows \(i,j\) is at most four, then \(d_{16}(x_i,x_j)\ge5\), by the 4-packing condition. This gives the 14 conflict edges encoded in the verifier.
2. Every seven-row interval other than the unique four-center interval contains exactly three centers. Their three first coordinates must 3-distance dominate \(C_{16}\). These give 22 ordered triple constraints (ten distinct triples, with their window multiplicities).

Horizontal translation permits fixing \(x_0=0\). The verifier then exhaustively assigns \(x_1,\ldots,x_9\in\mathbb Z_{16}\), rejecting an assignment as soon as it violates a conflict edge or a completed triple-cover constraint. The deterministic search visits exactly 2,921 partial assignments and finds zero completions. All tests are exact integer cyclic-distance tests. Hence no 10-center code exists, and \(\gamma_3^4(C_{16}\boxtimes C_{23})\ge11\).

For the upper bound, the verifier contains an explicit 11-center set and checks all 368 vertices and all 55 pairs. This proves the starred value 11.

## Reproduction and scope

Run:
```sh
python3 problems/strong-torus-packing-domination/sims/verify-d3p4-small-tori-agent4.py
```
The script checks 20 explicit upper constructions (226 centers in total), the analytic slice lower bounds, and the exceptional 16-by-23 exhaustive obstruction. It uses no floating-point arithmetic, optimization library, or external data.

These results establish several exact finite strict inequalities, but they do not prove an infinite family or settle Problem 1(i) for arbitrary high-p parameters. No distinct original-problem solution count is claimed.
