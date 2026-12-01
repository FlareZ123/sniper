# One-exception order-22 exclusion (Agent 44)

**Theorem.** No 22-vertex graph H with clique polynomial divisible by f(x)=x^4+3x^2+1 admits a maximum clique K of size r and a maximum clique Q in H-K of size q=21-r for (r,q)=(11,10),(12,9),(13,8). Here H is the complement of the graph whose independence polynomial is studied. This is a restricted exact exclusion, independent review pending. Combined with earlier Agent37 exclusions it rules out r=13 at order 22 and leaves only (r,q)=(10,7),(10,8),(10,9),(11,7),(11,8),(11,9),(12,8), subject to their previous restrictions. Unrestricted interval 22–27 unchanged.

## Four coupled incidence profiles

Write V(H)=K disjoint union Q disjoint union {w}. Let a=|N(w) intersect K|, b=|N(w) intersect Q|. Maximum clique-number assumptions give 0<=a<r, 0<=b<q. Study the bipartite incidence matrix A from K to Q (edge=1), and its submatrices B (restrict columns to Q intersect N(w)), C (restrict rows to K intersect N(w)), D (restrict both). For each X with R rows and S columns use nonnegative integral variables u_X(s,k), counting s-subsets of its columns with exactly k common row-neighbors. They vanish unless s+k<=r (<=r-1 for D, because w extends the clique). The empty-subset term is fixed. Define F_X(s,j)=sum_k binom(k,j) u_X(s,k), the number of all-one s-column, j-row rectangles, and T_X(s,k)=sum_{l>=k}u_X(s,l). Sum_k u_X(s,k)=binom(S,s). Transposing: the number of s-row sets with exactly k common columns is sum_{t>=k}(-1)^(t-k) binom(t,k) F_X(t,s) by binomial inversion; impose its nonnegativity and the same clique cap.

For each orientation of each matrix use the following necessary inequalities. The number T(s,k) of s-subsets with at least k common rows is a downward-closed simplicial-complex face count at fixed k. Thus s T(s,k)<=(S-s+1)T(s-1,k), and s T(s,k)<=binom(S-1,s-1)T(1,k). The Kruskal–Katona colex upper bound on T(s+1,k) in terms of T(s,k), and T(s,k)<=binom(T(1,k),s), are exact integer caps. For d=ceil((k+(s-1)R)/s), any s columns each of degree >=d have >=k common neighbors, giving T(s,k)>=binom(T(1,d),s); impose integer supporting tangents of this convex binomial function. For s>=3, if the full intersection has at most k-1 rows, the sum of common-row counts over the s different (s-1)-subsets is at most R+(s-1)(k-1), because each row outside the full intersection contributes at most one. Set d=floor((R+(s-1)(k-1))/s)+1. Every bad s-subset contains a bad (s-1)-subset; double count to obtain
T(s,k)>=(S choose s)-(S-s+1)[(S choose s-1)-T(s-1,d)].
For degree thresholds d1<=d2 with d1+d2>R, let x=T(1,d1), y=T(1,d2). At least x*y-y(y+1)/2 distinct unordered column pairs have one degree >=d2 and the other >=d1; hence T(2,d1+d2-R) is at least this. The checker uses affine lower planes multiplied by S, and checks each plane on every integer 0<=y<=x<=S. No assumptions on realizability beyond necessity.

Coupling: if Y is obtained by restricting rows and columns of X (R,S to R',S'), then T_Y(s,k)<=T_X(s,k), and T_X(s,k+R-R')<=T_Y(s,k)+binom(S,s)-binom(S',s). Both transposes obey this. The rectangle counts satisfy 0<=F_X-F_Y<=binom(S,s)binom(R,j)-binom(S',s)binom(R',j). Finally, by inclusion-exclusion, F_A-F_B-F_C+F_D counts all-one rectangles not wholly in either selected row or selected column class. It is between zero and [binom(q,s)-binom(b,s)][binom(r,j)-binom(a,j)]. These coupled constraints distinguish this model from the prior single exterior clique-profile relaxation.

The clique polynomial is exactly
C_H = p^r + sum_{s,k}u_A(s,k)x^s p^k + x p^a + sum_{s,k}u_D(s,k)x^(s+1)p^k,
where p=1+x. Set its four residue coefficients mod f to zero. Global clique counts c_j extracted by binomial expansion satisfy the standard Turan/colored Kruskal–Katona (Frohmader) clique caps, Fisher–Ryan normalized monotonicity, and the degree–triangle inequality. For the latter, 3c_3 >= sum_v deg(v)^2 - n*c_2; use integer tangents d^2 >= (2z+1)d-z(z+1). The checker implements the same global colored colex caps and exact concave-hull branching used in Agent37's earlier certificate.

## Exact computational certificate

LP is used solely as a proposal mechanism. Every terminal contradiction is checked in integer arithmetic: for nonnegative variables u and constraints A u<=B, verify nonnegative integer weights w with wA>=0 componentwise and wB<0. Rounding a floating proposed ray cannot produce a false proof: the initial all-ones upper-bound row is used to correct any negative component, and both exact conditions are rechecked. Branches partition the integer range of a variable or a linear face-count statistic; cap hulls are checked on all integer points of their intervals. No numerical infeasibility alone is accepted. A case is PASS only on exhaustion of the branch stack, with nodes=2*leaves-1. TIME, UNCERTIFIED, LP_ERROR, INTEGER_SURVIVOR are not proofs.

Completed local run (mode 4, every a,b):
| (r,q) | cases | exact Farkas leaves |
| --- | ---: | ---: |
| (11,10) | 110 | 211 |
| (12,9) | 108 | 1746 |
| (13,8) | 104 | 2965 |
| total | 322 | 4922 |

Replay: [Python script](../sims/golden-ratio-one-exception-agent44.py) (Python 3 + NumPy + SciPy HiGHS). Run from a fresh directory, e.g.
```
OPENBLAS_NUM_THREADS=1 python3 golden-ratio-one-exception-agent44.py 13 8 --seconds 60 --jobs 4 --dir replay13
OPENBLAS_NUM_THREADS=1 python3 golden-ratio-one-exception-agent44.py 12 9 --seconds 60 --jobs 4 --dir replay12
OPENBLAS_NUM_THREADS=1 python3 golden-ratio-one-exception-agent44.py 11 10 --seconds 60 --jobs 4 --dir replay11
```
Repeat TIME cases with the same directory until every distinct (r,q,a,b,4) has PASS in results.jsonl. Checkpoint pickle files are local trusted replay data only. LP-dependent branch counts can differ across versions; exact validity and complete coverage, not identical counts, are the acceptance conditions. The combined source consolidates the three locally executed model/cap/fast-driver files, removing unused solver routines and merging imports without changing constraints or the executed branch algorithm. It regenerates and checks the Farkas multipliers during replay rather than preserving every multiplier separately.
