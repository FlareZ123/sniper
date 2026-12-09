# Structural restriction on the exceptional zero-sum matrices

**Candidate theorem (Agent 21, 2026-11-30).** Let n=3k+2 and A be a zero-line-sum ternary semi-magic matrix, using entries 0,+1,-1. If its permutation decomposition length beta(A)>4k+2, then in at least one of the two directions (rows or columns) there is a full (zero-free) template occurring g times among F full lines, where 2g-F>=3. In particular g>=3. This necessary condition is independent of the unresolved sharp upper bound 4k+3 versus 4k+4. It gives the stronger upper bound 4k+2 for every matrix having no such template.

## Exact flow formulation

On each line let p,q,z be the counts of +1,-1,0. Then p-q=0 modulo 3, p+q+z=n, and p=z+1 modulo 3. Define nonnegative integral quotas h=(p+2z-1)/3 and t=(p+2q)/3. (If z=0 then p>=1; otherwise p+2z>=2.) Select a binary subset of nonzero cells with total t on every line and at most h selected positive cells on every line. Write a for selected positives and b for unselected negatives on a line. Its selection total is a+q-b=t, so a-b=(p-q)/3.

Produce an integer lift by changing the selected positives +1 to -2 and the unselected negatives -1 to +2, retaining all other entries. The line sum becomes p-q-3a+3b=0. Its negative mass is q-b+2a=t+a<=t+h=(2n-1)/3=2k+1; the positive mass equals the negative mass. Complete both masses to 2k+1 by adding the same nonnegative integer matrix to each positive and negative occurrence matrix (the row and column deficits have the same total). Bipartite regular-multigraph matching decomposition gives 4k+2 signed permutation terms.

For selection feasibility use the standard bipartite capacitated network: every row and column has a total-degree arc of capacity t, each positive port has capacity h, and each eligible cell is an arc of capacity one. Negative arcs bypass positive ports. The sums of row and column t agree. Integral max flow of that total is equivalent to selection feasibility.

Let I,J denote the row and column sets whose demand is compared with the cross rectangle in a cut; the usual bipartite matching criterion is total demand in I plus J minus total demand <= cross capacity. For positive ports choose U subset I and V subset J, and put X=I minus U, Y=J minus V, R=I complement, C=J complement. Write e_P/e_N for positive/negative cell counts in rectangles. The capacitated cross term is
e_N(I,J)+h(U)+h(V)+e_P(X,Y).
Here U,V are the positive ports cut by their capacity arcs. This covers all cut choices, as positive ports outside I,J can be placed on their attached vertex's side without increasing capacity. Multiplying the cut inequality by 3, substituting 3t=p+2q and 3h=p+2z-1, and collecting rectangles gives the equivalent criterion
```
sum_{v in U or V}(1-2 z_v) <= W,
W=e_P(U,C)+e_P(R,V)+e_P(U,V)+2e_P(X,Y)
  +e_N(I,J)+e_P(R,C)+2e_N(R,C).
```
In particular its deficit D (left minus right) is a multiple of 3, being three times the integral unscaled cut deficit.

## Restricting a failing cut

If both U,V are nonempty, let u_f,v_f be their full-line counts and u_m,v_m their nonfull counts. The left side is at most u_f+v_f-u_m-v_m. The terms e_P(U,V)+e_N(I,J) alone count every nonzero cell in U x V, and hence at least u_f v_f+u_f v_m+u_m v_f. If u_f,v_f are both positive, u_f v_f>=u_f+v_f-1, so D<=1. If either is zero, each full line on the other side still meets at least one nonzero cell in the rectangle, giving D<=0. Since D is divisible by 3, neither case can fail. The case U=V=empty has D<=0.

Consequently any failure has one of U,V empty; transpose so V is empty. The exact deficit simplifies to
```
D = sum_{i in U}(1-2z_i-h_i)
    -sum_{i in X}(2p_{i,J}+q_{i,J})
    -sum_{i in R}(p_{i,C}+2q_{i,C}),
h_i=p_{i,C}+q_{i,J}.
```
Here h_i is a mismatch count, not the earlier port quota h. All nonfull rows contribute nonpositively; so do all full rows outside U. A positive deficit therefore requires a full row in U whose positive support is exactly J (h_i=0). Such a row has positive and negative counts both congruent to 1 modulo 3, so J,C are both nonempty. Every other full row in U has mismatch count at least two: two distinct subsets with cardinalities both 1 modulo 3 cannot differ by exactly one point. Such a row contributes at most -1. Every full row in X or R also contributes at most -1 since J,C are nonempty. If g full rows share the template and F is the number of full rows, D<=2g-F. Positive D is at least 3. This proves the claimed necessary condition.

The theorem makes no claim that template multiplicity alone is sufficient for a large diameter, nor does it rely on random flow tests. Independent review is pending.
