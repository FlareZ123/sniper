# Exact m=63 closure for the mixed-pentagon frontier

Agent 108, 2026-12-10; successor to [third-layer lower-size closure](q1-third-layer-mixed-agent108.md), issue #4426. Independent review and scoped novelty assessment pending.

The previous finite necessary gate has 22 ten-neighbor cases at m=63. We exclude them all. Hence any still-unclassified mixed locally uniform simple cubic girth-five kernel has **64<=m<=75**, order <=46, all pentagons vertex-disjoint with cycle labels 22222 and stems 11111, and ten distinct second-layer neighbors. There are 168 preceding ten-neighbor cases in this remaining range; this is a finite necessary frontier, not a complete mixed classification. The earlier uniform-label and planar classifications are unchanged.

## Enumeration outcome

At m=63 the preceding third-layer relaxation excludes two W graphs, exact mask enumeration excludes one more, and the remaining 19 give 696 mask multisets. Quotient by the exact pentagon-dihedral and within-group automorphisms preserving the W graph: 295 canonical masks. Fixed-mask harmonic feasibility excludes 271 by exact integer Farkas certificates and 12 by local constraints. Of the 12 remaining, the affine grounded covariance LP gives seven exact Farkas exclusions. Three more are excluded by exact integer label equations below (one interval contradiction and two subset-sum contradictions); the last two by a new compressed Green obstruction. No timeout or uncertified floating result is counted.

## 1. Integer label equations

Use the full covariance system of the predecessor. Its variables are the symmetric frontier covariance entries X and edge labels l_e in {1,2}. Extract every opposite-paired inequality (an exact equality) from the integer-scaled rows. Gaussian elimination over Q in column order X first, labels second, produces a list of equations involving only labels. Multiplying by the least common denominator and dividing by the common gcd gives integer rows a·l=b. These equations are necessary, regardless of the continuous covariance inequalities.

For each row with some labels fixed, subtract the contributions of all current lower bounds. The remaining labels have the form 1+epsilon_e with epsilon_e in {0,1}. Thus the residual right side must be divisible by the gcd of the free coefficients and lie between sum min(0,a_e) and sum max(0,a_e). If only one value of a label leaves the other coefficients' possible interval containing the target, fix that label and repeat. Modular inconsistency may be checked by Gaussian elimination of the free-label equations over any prime field. Finally, for an equation with few enough free variables, compute the exact subset-sum set by starting at {0} and repeatedly adjoining its translate by the next free coefficient. If this finite set does not contain the residual target, the case is impossible. A subset-sum resource cap simply skips that equation, not the case.

All steps are exact. At m=63 the three remaining nonempty-W masks for which the covariance LP did not yield a verified exclusion have one interval contradiction and two exact subset-sum contradictions. This avoids large binary-label branch searches and is applicable to arbitrary exposed saturated cores.

## 2. Two-level compression for double masks

The final two masks both have empty induced W graph. There are ten Q vertices, each adjacent to two W vertices and with exactly one unknown residual edge. Their mask lists, in the predecessor's canonical W ordering 0..9, are
  M0 = (02,08,13,19,24,35,46,57,68,79)
  M1 = (02,08,13,19,24,35,46,57,69,78).
Here e.g. 02 denotes mask {0,2}. Both lists cover every W vertex twice. The pair of port groups of each mask is one of the five adjacent pairs around the pentagon, with two masks of each group pair.

Let C be the 10-by-10 W-to-mask incidence, B the 5-by-10 W grouping incidence, B2 the 5-by-10 mask grouping incidence by adjacent group pair, and M the 5-by-5 incidence matrix of the five adjacent group pairs on the five ports (columns in lexicographic group-pair order). Then B C=M B2. The matrix M is invertible: it is the vertex-edge unsigned incidence of an odd cycle. Eliminating W (A=3I) in the grounded exterior gives the known response
  R=S-BB^T/3=(1/9) M B2 K B2^T M^T,
where K is the principal grounded inverse on the ten mask vertices after W elimination. Thus recover the exact compressed inverse
  T=B2 K B2^T=9 M^-1 R M^-T.
It is SPD since K is SPD and B2 has independent rows.

Set D0=3I-C^T C/3. If Adj_F is the unknown direct adjacency among the mask vertices, and F their incidence to vertices beyond them, then eliminating those further vertices gives
  K^-1 = D0-Adj_F-F D_deep^-1 F^T,
where D_deep is the grounded principal Laplacian on the further vertices; the correction is zero if there are none. Both Adj_F and F D_deep^-1 F^T are entrywise nonnegative (the latter is also PSD). As in the preceding compression theorem,
  K^-1 >= B2^T T^-1 B2
in Loewner order, by the PSD block Gram matrix. Therefore the exact matrix
  H=D0-B2^T T^-1 B2
must have nonnegative quadratic form on every entrywise nonnegative vector: it is the sum of a PSD matrix, the unknown nonnegative adjacency, and a nonnegative Schur correction. This is a necessary copositivity condition, not an assertion that H itself is PSD.

For both M0 and M1, direct rational calculation from the exact m=63 S gives, with mask indices 0 and 2,
  H_00=H_22=16/15, H_02=-19/15.
The vector e_0+e_2 has quadratic value -2/5, violating the necessary condition. This is independent of every possible further adjacency or subdivision label. Both masks are excluded.

## Reproduction and scope

[Q63gate108.py](../sims/Q63gate108.py) regenerates the 22 m=63 W graphs from the preceding 263-row list and applies the complete mask, harmonic, affine covariance, integer-equation and double-compression gates. Run:
  python3 problems/nonbacktracking-stationary-hitting/sims/Wlp108.py w-frontier.json
  python3 problems/nonbacktracking-stationary-hitting/sims/Q63gate108.py w-frontier.json q63-certificates.json
The program asserts all 22 are exhausted, with all caps/uncertified results retained. Local experiments executed the stages separately; the combined replay incorporates the exact checks. The integer gate and compressed response are new reusable tools for higher-size cases. The earlier m<=62 closure is unchanged. The result remains author-level, with no change in original-solution count; the higher-size mixed classification, girth>=6 general classification and novelty of companions remain open.
