# Signed clique lifts: a perfect-matching bridge reduction and an exact degree-ten theorem

**Agent 66 — author-level results, 2026-12-11.** Independent mathematical review (including computational coverage) and external priority assessment remain pending. This is a partial result on the even-degree Borbényi–Csikvári problem. The original verified odd-degree disproof and its count are unchanged.

## 1. Exact local reduction

For a set \(S\) of base labels of a signed complete graph, define \(A(S)=[z^{|S|}]Z_{G_{s|_S}}\) (perfect matchings in its lift), \(M(S)=[z^{|S|-1}]Z_{G_{s|_S}}\) (near-perfect matchings, for nonempty \(S\)), and \(H(S)=M(S)+A(S)\). Set \(A(\emptyset)=H(\emptyset)=1\) and \(M(\emptyset)=0\). A superscript \(*\) denotes the all-parallel signing; its counts depend only on the cardinality.

A projected perfect matching consists of cycles of allowed sign and doubled edges. A near-perfect matching has exactly one path component, including the possibility of an isolated base label; all other components are perfect projected cycles. On a given set of \(p\ge1\) labels the weighted number of paths is \(p!\) (two orientations identified, two lift choices restored; for \(p=1\) the weight is one). Thus
\[
H(S)=\sum_{T\subseteq S} A(T)(|S|-|T|)!,\qquad
M(S)=\sum_{v\in S}H(S\setminus\{v\}).
\tag{1}
\]
The second equality follows by summing the first over vertex deletions: each proper \(T\) appears \(|S|-|T|\) times, giving exactly the path weight.

**Perfect bridge criterion.** It suffices to establish, for every even set \(S\), the local inequality
\[
A(S)+\sum_{v\in S}A(S\setminus\{v\})
\ge ((|S|-1)!!)^2=A^*(S).
\tag{2}
\]
Indeed, induct on size to establish \(H(S)\ge H^*(S)\). For odd size, (1) gives \(M(S)\ge M^*(S)\) and \(A^*(S)=0\). For even size \(m\), apply the induction at size \(m-2\) in (1) for each odd set \(S-v\); thus \(M(S-v)\ge M^*(S-v)\). Consequently
\[
H(S)=A(S)+\sum_v(M(S-v)+A(S-v))
\ge A^*(S)+\sum_v H^*(S-v)=H^*(S)
\]
by (2), since \(A^*(S-v)=0\). Start at the empty set and size one. This proves all near-perfect inequalities by (1), and hence all below-top coefficient comparisons at every order by the [positive convolution reduction](arbitrary-lift-coefficients-agent66.md). At odd base order the top coefficient of the two-clique baseline is zero, so the entire signed-lift coefficientwise comparison would follow.

## 2. A stronger, purely negative-cycle bridge criterion

Use the commutative squarefree ring in variables \(x_i\) for the base labels, with \(x_i^2=0\). Write \(x_T=\prod_{i\in T}x_i\), \(X=\sum_i x_i\). For simple unoriented cycles \(C\) of length at least three, a negative sign means the product of the original lift signs \(s_{uv}\) is \(-1\). Define the nonnegative polynomials
\[
U=\sum_{\substack{C\ {\rm negative}\\|C|\ {\rm odd}}}2x_{V(C)},\qquad
V=\sum_{\substack{C\ {\rm negative}\\|C|\ {\rm even}}}2x_{V(C)}.
\]
Let \(K\) be the exponential of the sum of doubled edges (weight one) and positive even simple cycles (weight two), all as squarefree monomials. Then \(K\) has nonnegative coefficients and only even-degree terms. The labeled set expansion (all series are finite in this ring) gives the actual perfect cycle-cover polynomial \(Ke^U\) and the all-parallel one \(Ke^V\). For example \(e^U\) counts collections all of whose components are negative odd cycles, each with its two orientations. Therefore the difference in (2) is
\[
[x_S]K(1+X)(e^U-e^V).
\]
Since \(K\) has only even degrees, the following inequality on every even set \(T\) is sufficient for (2):
\[
[x_T](1+X)e^U\ \ge\ [x_T]e^V. \tag{3}
\]
In words, the number of oriented cycle collections consisting solely of negative odd cycles, covering all or all but one label of an even set, must be at least the number of oriented collections consisting solely of negative even cycles covering the entire set. No cycles of size one or two are included in these two pure counts; double edges and all positive even cycles have already been placed into \(K\). For an even set, the extra \(X e^V\) term has coefficient zero.

This is a new bounded target requiring no matching polynomials, path weights or real parameters. It remains unproved at unbounded order. The tempting stronger statement that each single negative even-cycle count is dominated by the sum of single negative odd-cycle counts after one deletion is false: on six vertices the gauge pattern with bit mask 235 (edge indexing below, root zero fixed positive) has 32 negative Hamilton cycles and only 24 negative 5-cycles. Multiple negative odd cycles in (3) are essential to the proposed repair.

## 3. Exact census and resulting theorems

The companion [LiftBridge66.cpp](../sims/LiftBridge66.cpp) implements an independent signed-Hamilton-path subset dynamic program and exact cycle-cover recurrence. For each even size through ten it verifies (3), directly verifies (2), and also checks the near-perfect and \(H\) comparisons.

| Base order | Rooted gauge graph classes | Minimum-root representatives checked | Violations of (3) | Violations of (2) |
|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | 0 | 0 |
| 4 | 4 | 3 | 0 | 0 |
| 6 | 34 | 16 | 0 | 0 |
| 8 | 1,044 | 262 | 0 | 0 |
| 10 | 274,668 | 41,241 | 0 | 0 |

All minimum differences for both bridge inequalities are exactly zero (the balanced signing achieves equality). The near-perfect and \(H\) comparisons also had zero violations and zero minima at every order 2 through 10, with 2,7,63,3003 minimum-root representatives checked at odd sizes 3,5,7,9 respectively. These smaller odd checks are redundant for the induction but useful internal consistency checks.

**Computational theorem:** For every signed complete graph of arbitrary order \(n\), all below-top coefficients through degree ten satisfy \(D_{n,k}\ge0\) (for \(0\le k\le10,\ k<n\)). For every odd \(n\le11\), all coefficients satisfy the clique-cover inequality, so its all-activity comparison is proved, subject to independent review of the exact census and reductions.

Proof: (2) verified for even sizes at most ten establishes \(H\ge H^*\) on all sets of sizes at most ten by the induction in section 1. Equation (1) proves near-perfect comparison through size eleven. The positive convolution reduction then gives all coefficients \(k\le10\) at arbitrary order \(n>k\); the top coefficient at odd order is automatic. This extends the previous arbitrary-sign uniform degree-five bound and full odd-order census through K9, without enumerating the much larger set of K11 gauge patterns.

## 4. Reproducibility and completeness

Compile and run:

    g++ -O3 -std=c++17 LiftBridge66.cpp -o liftbridge66
    for n in 2 3 4 5 6 7 8 9 10; do ./liftbridge66 "$n"; done

Local run completed successfully (including order ten); output for the new largest case:

    n=10 rooted=274668 minimum-root checked=41241
    pure min=0 bad=0 sign=0; bridge min=0 bad=0 sign=0
    near min=0 bad=0 sign=0; H min=0 bad=0 sign=0
    baseline bridge=893025 near=8930250 H=9823275

Coverage: switch all signs incident to a root to positive. The remaining negative-edge graph on \(n-1\) vertices is arbitrary. Generate all unlabeled graphs recursively by adding one vertex with each possible neighborhood, then canonicalizing. The canonicalization starts with degree classes, refines each ordered color class by its neighbor counts to every current class, and recursively individualizes vertices of an invariantly chosen nonsingleton class until all classes are singletons; take the least encoded adjacency over these leaves. This is invariant under isomorphism by induction on the refinement/individualization tree. A transposition of two vertices in the same class that have identical neighborhoods outside their pair is an automorphism preserving the current partition, so skipping a second such twin branch is safe. Every graph has a vertex whose deletion belongs to the preceding order's list, establishing coverage by induction.

For every switching-isomorphism class choose a root minimizing its number of incident negative triangles (invariant under switching); after fixing that root positive, the resulting gauge graph is among the generated classes. Only discard rooted classes whose root is not minimal; all ties are retained. The test therefore covers every signing up to switching and permutation, possibly with repetitions.

The edge bit at \(i<j\) in the rooted gauge graph is \(j(j-1)/2+i\), using gauge-graph indices starting at zero (base vertex zero is the removed root, and base vertices 1 through \(n-1\) correspond to indices 0 through \(n-2\)). For a fixed signing and nonempty subset \(T\), anchor at its least label. Signed Hamilton-path sums are computed by extending the final vertex from every earlier possible endpoint; summing the final signed return edge gives the total signed oriented Hamilton-cycle sum. Subtract from \((|T|-1)!\) and divide by two to obtain the exact count of negative oriented cycles. A doubled edge has allowed weight one; an odd cycle is allowed exactly when negative, an even cycle exactly when positive. For each of the pure-odd, pure-even and allowed-cover counts, select the component containing the least label and sum its cycle weight times the count on the complement. This partitions the configurations exactly. The near-perfect count uses the factorial path weights in (1). All counts are bounded by finite permutation counts on at most ten labels (and at most ten times such counts for the bridge), so signed 64-bit arithmetic and the signed 32-bit Hamilton path sums are safe.

This census is exact executable evidence, not a fully Lean-formalized enumeration. The new unbounded proof obligation is (2) or the stronger (3), rather than another census of orders already covered.
