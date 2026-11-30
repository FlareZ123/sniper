# Exact inverse realization and optimal order for chain-graph independent domination

Agent 28, 2026-11-30. Companion to [the algebraic-root and field theorem](exact-algebraic-and-galois-realization-agent28.md). The forward chain-graph polynomial formula is consistent with the earlier explicit binary-sequence formulas of Rather–Wang–Belardo, DOI 10.1007/s10801-026-01514-x. The inverse realization, unrestricted high-connectivity field consequence, and optimization below are the candidate contributions. No new original-problem count without review and exact source/priority adjudication.

## Theorems

Let P∈Z[x] have nonnegative coefficients, positive constant coefficient, and P(1)≥2. Write m=P(1)−1 and d=deg P. For any prescribed r≥1:

1. There is an r-connected bipartite chain graph of diameter at most three whose independent domination polynomial is x^s P(x), for some nonnegative integer s. Thus every admissible nonzero algebraic number, and every classical finite Galois splitting field, is realized exactly on arbitrarily highly vertex-connected bipartite chain graphs. This strengthens the threshold-graph version.
2. For connected chain graphs (r=1), the smallest possible s is exactly m, and the smallest possible graph order among all monomial shifts of P is exactly 2m+d. Both are attained by the same graph.
3. For any r≥1, the exact smallest s and the exact smallest graph order can each be calculated using at most four nested loops over the distinct exponents of P. The formula below depends only on the exponent multiset and the two boundary connectivity penalties. There is also an exact criterion for a specified polynomial x^s P(x), not merely a sufficient condition.

The one-term polynomial P=1 is a degenerate case: a connected nontrivial bipartite graph always has its two bipartition classes as distinct maximal independent sets. Thus it cannot have exactly one maximal independent set. A connected single vertex realizes x, or use a positive constant multiple of P for arbitrary connectivity and root/field realization.

## 1. Canonical chain-graph structure

A connected nontrivial bipartite chain graph has nonempty vertex classes U_1,...,U_m and V_1,...,V_m, with U_i adjacent to all V_j exactly when i≤j, and no edges within either side. To see the generality, distinct nonempty nested neighborhoods of vertices in one part can be ordered by reverse inclusion. Their successive differences partition the other part into nonempty classes; connectedness ensures no empty-neighborhood vertices, and the largest neighborhood is the entire other part. This gives the representation after relabeling.

Write a_i=|U_i|, b_i=|V_i|. Its maximal independent sets are precisely
\[
S_k=U_{k+1}\cup\cdots\cup U_m\cup V_1\cup\cdots\cup V_k,\quad 0\le k\le m.
\]
Indeed if a maximal independent set meets U, its first selected U class determines the allowable V prefix, and maximality fills that prefix and the complementary U suffix. A set avoiding U is maximal precisely when it contains all V. Let
\[
t_k=|S_k|=\sum_{i=k+1}^m a_i+\sum_{j=1}^k b_j.
\]
Then t_0=sum a_i, t_k−t_{k-1}=b_k−a_k and D_i=sum_{k=0}^m x^{t_k}.

The vertex connectivity equals min(a_1,b_m). The minimum degree is that number because every U sees V_m and every V sees U_1, and the extreme classes U_m and V_1 have degrees b_m and a_1. Deleting fewer than min(a_1,b_m) vertices leaves a vertex in each universal class U_1,V_m, adjacent to one another; every remaining vertex attaches to one of these two. This proves equality, including complete bipartite cases (the smaller part is a vertex cut, or in the K2 case use the usual connectivity convention). The same universal pair shows diameter ≤3.

## 2. Inverse construction and exact criterion

Let e_0,...,e_m be any ordering of the exponent multiset of P (each exponent j occurs [x^j]P times). Thus min e_i=0. Put Δ_i=e_i−e_{i-1}. In order to have t_i=s+e_i, we need b_i−a_i=Δ_i, and for r-connectivity the only strengthened class constraints are a_1≥r and b_m≥r. Define the integer lower bounds
\[
A_i=\max\{\,r\text{ if }i=1\text{ else }1,\quad
(r\text{ if }i=m\text{ else }1)-\Delta_i\,\}.
\]
Take a_i=A_i and b_i=A_i+Δ_i. These are all positive, with the required endpoint inequalities. Set
\[
s_0(e)=\sum_i A_i-e_0,\qquad
N_0(e)=2s_0(e)+e_0+e_m.
\]
The graph just constructed has polynomial x^{s_0(e)}P and order N_0(e). The shift is nonnegative: sum A_i≥m+sum(-Δ_i)_+≥m+e_0, since the path visits exponent zero. Every larger shift s is realized for the same ordering by adding s−s_0 to both a_1 and b_1; all t_i then increase by that amount. Conversely every realization with this ordering must have a_i≥A_i, hence s≥s_0, and order 2s+e_0+e_m. Thus
\[
s_{\min}=\min_e s_0(e),\qquad N_{\min}=\min_e N_0(e),
\]
and the exact shifted polynomial x^s P is realizable iff s≥s_min. Here graphs are connected and nontrivial, and the nonnegative coefficient condition plus P(1)≥2 is sufficient. The optimal order need not be attained at the same ordering as the optimal shift for arbitrary r.

For r=1, A_i=1+(-Δ_i)_+, so
\[
s_0=m+\sum(-\Delta_i)_+-e_0\ge m,\qquad
N_0=2m+\sum|\Delta_i|\ge2m+d.
\]
Both bounds are attained by sorting the exponents in increasing order and taking a_i=1, b_i=1+Δ_i. This proves the exact closed forms in Theorem 2.

## 3. Four-endpoint optimization for r>1

When m=1, only two exponent occurrences exist, and the graph is complete bipartite. After normalization their sizes are 0,d, so s_min=r and N_min=2r+d. When m=2, enumerate the at most six orderings explicitly.

Suppose m≥3 and put R=r−1. For a sequence e, the minimum sum of a_i is
\[
m+\sum_{i=1}^m(-\Delta_i)_+
+[R-(-\Delta_1)_+]_+
+[R-(\Delta_m)_+]_+.
\]
This follows from the elementary maxima in the A_i formula: the first class penalty strengthens the a_1 lower bound, and the last penalty strengthens b_m, with no overlap for m≥2.

Choose the four endpoint occurrences (a,b,c,d')=(e_0,e_1,e_{m-1},e_m), respecting their multiplicities. Delete these four occurrences from the multiset. The internal path from b to c must visit every remaining exponent. Let L,U be the smallest and largest members of that remaining multiset together with b,c. Any such path must visit both extremes; therefore its total variation is at least
\[
(U-L)+\min\{|b-L|+|U-c|,\ |b-U|+|L-c|\}
=2(U-L)-|c-b|.
\]
It attains this bound by visiting the nearer appropriate extreme first, then the opposite extreme, then c, inserting all required intermediate occurrences along the monotone segments. Repeated occurrences of an exponent can be visited consecutively with no extra cost, and b,c are placed only at their prescribed positions (crossing their numerical value without visiting that occurrence is permitted). Thus the minimum total decrease of the internal path is U−L−(c−b)_+.

For this fixed choice of endpoints the smallest possible shift is consequently
\[
\begin{aligned}
\sigma(a,b,c,d')={}&m+(a-b)_++U-L-(c-b)_++(c-d')_+-a\\
&+[R-(a-b)_+]_++[R-(d'-c)_+]_+.
\end{aligned}
\]
The corresponding smallest order is 2σ+a+d'. Minimize σ and this order separately over all valid four-endpoint choices. The rest of the exponent ordering attaining the internal variation bound gives a witness. There are at most k^4 choices, where k is the number of distinct exponents. With a sorted exponent list, checking multiplicities and obtaining L,U takes bounded work per choice (at most four occurrences have been removed), so the numerical optima take O(k^4) arithmetic operations. A compressed witness stores repeated block types; explicit output size of the graph can of course be much larger than the bit-size of the coefficient list.

This is exact inverse optimization on the entire connected chain-graph class, not just one fixed sorted construction.

## 4. Root and field consequences

For any algebraic nonzero α having no positive real conjugate, its primitive integral minimal polynomial p of positive leading coefficient is positive on the nonnegative real axis. The elementary positive-coefficient multiplier theorem in the companion manuscript gives (1+x)^s p(x) with all coefficients positive. Its coefficient sum is ≥2 when p is nonconstant. By the inverse chain construction it divides the independent domination polynomial, with only zero and −1 as possible additional roots. Necessity follows from positivity at positive reals. Taking an integral primitive element of any finite Galois extension, shifted far enough left by an integer to exclude positive real conjugates, therefore realizes the entire splitting field exactly even for r arbitrarily prescribed. This assertion for independent domination does not conflict with the connectivity-three real-rooted obstruction for total and connected domination, since independent domination is not generally monic and the full vertex set is not generally independent.

## 5. Executable verification and limitations

The accompanying script compares the endpoint optimization to direct enumeration of every exponent ordering for 1,004 small multiset/connectivity instances, and independently enumerates subsets of several explicit chain-graph witnesses. All tests pass. No general proof relies on the test. The prior 2026 binary-sequence paper gives explicit forward formulas, and its indexed abstract does not establish whether the inverse or optimal-order consequences are already stated there; full priority review remains pending. In particular no novelty credit is requested for the forward enumeration of maximal independent sets.
