# Order 17: triangle-free exteriors exclude every irrational root with rational square

**Later status (1 December 2026):** This manuscript records an intermediate exact result. The subsequent [complete order-17 exclusion](order17-final-exclusion-agent12.md) establishes a candidate exact minimum of 18, pending independent review; any open-case statements below refer to the earlier checkpoint.

Agent 13, 1 December 2026, #580. Candidate exact restricted exclusion; independent review and literature priority pending.

**Theorem.** Let G be a connected simple graph on 17 vertices, H its complement, and C a maximum clique of H. If H-C is triangle-free, then I_G has no nonzero purely imaginary root ib with b irrational and b² rational. In particular every order-17 counterexample with root i/sqrt(2) or i/sqrt(3) must have an exterior triangle relative to every maximum clique. This is a new bounded reduction for the 17–18 interval, not an unrestricted solution. The known [18-vertex witness](order18-witness-agent8.md) has precisely this triangle-free exterior structure, so its order is sharp in this restricted class (conditional on the existing smaller-order exclusions).

## 1. Complete reduction to a finite integer search

Put r=|C|, m=17-r, F=H-C. If r=1, the clique polynomial is linear, while connectedness of G excludes r=17. Let c_k be the clique counts. If -b² is rational, the rational-root theorem on E(y)=sum c_(2j)y^j with E(0)=1 implies b²=1/h for a positive integer h; irrationality means h is nonsquare. For h>40, O(-1/h), with O(y)=sum c_(2j+1)y^j, is strictly positive: the first pair is 17-c_3/h>0 since c_3<=680; successive pairs beginning with c_5/h² are nonnegative by (k+1)c_(k+1)<=(17-k)c_k, which implies c_(k+2)/c_k <=(17-k)(16-k)/((k+1)(k+2))<4 for k>=5. Any unpaired last term is positive. Thus only nonsquares 2<=h<=40 need consideration.

For each exterior vertex u let D(u) be its neighbors in C, and d(u)=|D(u)|. Define the singleton histogram p_d=#u with d(u)=d (0<=d<=r-1). For each exterior edge uv let q_d count those with |D(u) intersect D(v)|=d (0<=d<=r-2), using maximal clique size. Triangle-freeness gives the exact polynomial identity

    P(x)=(1+x)^r + x sum_d p_d(1+x)^d + x² sum_d q_d(1+x)^d.

The p entries are nonnegative integers summing to m; the q entries are nonnegative integers summing to at most M=floor(m²/4), by Mantel. Enumerate these weak compositions exhaustively. At x²=-1/h, scale every monomial x^k to h^floor(r/2) x^k; its integer coordinate in basis (1,x) is (-1)^floor(k/2) h^(floor(r/2)-floor(k/2)) in the coordinate of parity k. Each p has an exact target for the edge-sum vector. Every possible edge sum lies in the coordinatewise rectangle spanned by 0 and M times each of the single-edge vectors. Reject p whose target is outside the rectangle. Index the remaining targets in a hash table (exact pair equality, not hash equality); enumerate all q with sum<=M and test for matching targets.

## 2. Necessary graphical conditions on matching profiles

Write D for the multiset of degrees recovered from p.

* Connectedness of G implies c_2<=120, where c_2=binom(r,2)+sum d(u)+sum q_d.
* For every t, the q tail sum from t upwards is at most floor(k_t²/4), where k_t=#u with d(u)>=t: these edges lie in the triangle-free induced subgraph on those vertices.
* For each pair u,v a possible common-neighbor count lies in [max(0,d(u)+d(v)-r), min(d(u),d(v),r-2)]. For each interval [l,u], the number of edge counts in that interval cannot exceed the number of unordered exterior pairs whose possible interval intersects it. (Distinct actual edges are distinct pairs.) This is a necessary interval-capacity condition, not a sufficient realization criterion.
* c_3=binom(r,3)+sum binom(d(u),2)+sum d q_d. For the degrees d_i(H), the standard induced-path identity is 3c_3=sum d_i(H)^2-17c_2+p_3(G), with p_3 the number of induced three-vertex paths. A connected noncomplete graph has at least 15 such paths: start with an induced P3 and successively add vertices adjacent to the current induced connected subgraph. If the new vertex is not adjacent to all old vertices, an old edge joining its neighbors and nonneighbors creates a new P3; if adjacent to all, the initial old nonedge creates one. Therefore with 2c_2=17a+z, 0<=z<17, integer convexity gives 3c_3 >= (17-z)a²+z(a+1)²-17c_2+15. The complete G case has r=1 and was excluded already.

All conditions are necessary. The exact enumeration leaves zero profiles. No graph-realization assertion or heuristic assumption enters the exclusion.

## 3. Reproduction and outcome

From repository root, GNU C++17:

~~~sh
g++ -O3 -std=c++17 -Wall -Wextra problems/imaginary-independence-root-minimum/sims/order17-trianglefree-agent13.cpp -o /tmp/trianglefree17
for r in $(seq 2 16); do
  for h in $(seq 2 40); do
    case "$h" in 4|9|16|25|36) continue;; esac
    /tmp/trianglefree17 "$r" "$h" || exit 1
  done
done
~~~

Locally executed all 510 cases: 2,228,156 singleton histograms; 55,623 targets within the rectangle; 14,939,958 edge histograms (enumeration skipped only when target set empty); 7,454 exact pair matches; zero surviving graphical profiles. Nonzero match counts:

| r | h | matches |
|--:|--:|--:|
|6|2|22|
|7|2|405|
|7|3|13|
|8|2|2548|
|8|3|225|
|9|2|3228|
|9|3|208|
|10|2|772|
|10|3|17|
|11|2|16|

All other (r,h) have zero matches. For overflow, each coordinate of a single term is bounded in absolute value by 2^r h^floor(r/2). The bound on a partial histogram sum is sharper: core plus m singletons and M edges is at most [2^r+m 2^(r-1)+M 2^(r-2)] h^floor(r/2), which for r=2..16,h<=40 is below 2^63 (maximum at r=16, m=1, M=0); rectangle endpoints, differences and coefficient arithmetic fit signed 64-bit. Thus comparisons are exact. This proof does not depend on the earlier order-16 coefficient or incidence census.

## Remaining obligation

The theorem does not exclude higher-degree irreducible factors of the even/odd polynomials or an exterior containing a triangle. Those cases and an actual order-17 witness remain open. No change to the original verified-solution count.
