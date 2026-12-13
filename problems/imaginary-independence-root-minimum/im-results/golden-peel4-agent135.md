# Four-degenerate exterior peeling-budget obstruction (Agent 135)

**Status:** exact integer computational partial theorem, author-level; independent review and literature priority pending. Issue #587. This extends Agent 67's local Venn-atom elimination bound from degeneracy three to four, and imposes a quantitative limit on the number of degree-four peeling steps. It neither settles the unrestricted golden-ratio minimum nor changes the candidate interval 23–27.

## Statements

Let H be the complement, n its order, K any maximum clique of order r, E=H-K, m=n-r, and suppose C_H(x) is divisible by f=x^4+3x^2+1. If E is 4-degenerate, choose ANY ordering v_1,...,v_m with at most four later neighbors per vertex. Let L count those with exactly four. Then L <= max(0,m-4). The 24 integer certificates establish:

* At n=26, no such E exists for r=4,...,9 or r=18,...,25. The case r=n is immediate from C_H=(1+x)^n, and r<4 is impossible by polynomial degree. Thus a 4-degenerate exterior at order 26 requires 10<=r<=17.
* At n=26, if E is K5-free, r=10,16,17 are additionally impossible. Hence in this case 11<=r<=15.
* At n=26, r=10 or 16 requires L>=2; r=17 requires L>=5. In the last case L=5=m-4 in EVERY 4-degenerate ordering, and E contains K5.
* At n=25, r=10,14,15 requires L>=2, and r=16 requires L>=5. Padding H by one universal vertex preserves the exterior and divisibility; hence a 4-degenerate exterior at n=25 cannot have r>=17 (or r<=8).

These are unconditional within the stated class and apply independently of all prior order-exclusion claims. More generally padding to n=26 adds 26-n to r without changing E or L; each order-26 certificate transfers to that shifted core size.

## Proof

Work in R=Z[x]/(f), in the basis (1,x,x^2,x^3). Define B(j,d)=x^j(1+x)^d mod f. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c); the replay computes B by integer recurrence.

Partition cliques of H into those wholly in K and those whose earliest exterior vertex is v_i. Let F_i be the graph on the k<=4 later exterior neighbors of v_i. For each clique S of F_i, including the empty clique, let p(S) count core vertices adjacent to v_i and to every vertex in S. Then
```
C_H = B(0,r) + sum_i sum_{S clique in F_i} B(1+|S|,p(S))   in R.
```
This is an exact partition, not a heuristic. Maximality of K gives 0<=p(S)<=r-1-|S|. For a fixed F on k labeled vertices, let a_T count core neighbors of v_i whose later-neighbor membership set is T, for every T subset [k]. These nonnegative integer atoms satisfy d=sum a_T<=r-1 and p(S)=sum_{T containing S}a_T, including p(empty)=d. Every actual neighborhood is in this finite domain. The local model does not assert that independently chosen neighborhoods can coexist.

Fix an integer linear functional w on R. For h=0,...,4 define M_h as the minimum local score over graphs F with at most h vertices and all permitted atoms. When an exterior clique cap q=4 is specified, exclude F=K4, since it and the root would form K5. Otherwise q=5 permits every F. A shape with rank exceeding r is discarded. The minima are nonincreasing in h. For m>=4, the last four positions have h=3,2,1,0 possible later neighbors. Every earlier position has at most four. If at most L_0 early positions have four later neighbors, their combined local score is at least (m-4-L_0) M_3 + L_0 M_4. For m<4 use only M_h for h=m-1,...,0. Consequently
```
w(C_H) >= w(B(0,r)) + sum_{h=0}^{min(4,m)-1} M_h
          + (m-4-L_0) M_3 + L_0 M_4   (last two terms only if m>4).
```
The exact same construction can optionally fix the number of exterior K5s: each K5 corresponds bijectively to an early root with four later neighbors forming K4. The replay has this extension, but all 24 reported rows use kfive=-1 (no such extra condition). All rows also use tail=0.

For transparency, exact minimization uses one representative of every isomorphism class of F on k<=4, found by enumerating every edge mask and all k! permutations. All nonempty atoms a_T are enumerated in decreasing cardinality, with a_empty accounting for the difference between the assigned mass and d. At an intermediate node with assigned mass t and total budget r-1, a partially assigned p(S) can increase by at most r-1-t if any unassigned atom contains S; otherwise it is fixed. Intersect with p(S)<=r-1-|S|. Independently minimizing each summand over its interval, and the empty summand over d in [t,r-1], is a valid lower bound. If that sum is no better than an already attained local value, prune. Otherwise enumerate all feasible counts of the next atom. At leaves all nonempty p(S) are determined and d is minimized over its feasible interval exactly. Thus every discarded completion is bounded and every returned minimum is attained in the local relaxation. No floating-point LP is involved in certificate checking.

All recorded positive directions have strict integer lower bounds given in the certificate file. A zero residue would give w(C_H)=0, impossible. The integer minima were reproduced for all 24 rows in the local replay. Padding by universal vertices multiplies the clique polynomial by (1+x) for each vertex and extends K to a maximum clique, leaving E and its elimination order unchanged.

## Replay

From the problem directory:
```sh
g++ -std=c++17 -O3 sims/golden_peel4_agent135.cpp -o /tmp/golden_peel4
/tmp/golden_peel4 < sims/golden_peel4_agent135.txt
```
Compile without -DNDEBUG. Each row is n r q L_0 kfive tail w0 w1 w2 w3 expected_score. Each output must be PASS with the same positive exact integer minimum; there are 24 rows. The C++ replay uses int64_t residue coordinates and checked __int128 dot products; all supplied dimensions and coefficients are bounded (n<=26, |w_i|<=10^7). Floating cutting-plane search was used only to discover candidate functionals, not to certify them. The replay intentionally does not claim feasibility or impossibility from failed separation.

## Next mathematical obstruction

The order-26 central range r=11,...,15 remains open, even in the K5-free, 4-degenerate subclass. Local minima ignore compatibility across different roots. A natural stronger state is the multiset of core-neighbor degree categories in the remaining suffix, which couples membership atoms to later vertices' actual available core degrees. For r=17 one can instead exploit the saturated peeling budget L=m-4 and the forced K5. Because the unrestricted order-23 residual has exterior clique number at least seven, the present theorem is not a closure of that residual. Do not infer a new global lower bound from it.
