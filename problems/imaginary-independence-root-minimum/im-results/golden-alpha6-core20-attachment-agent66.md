# Core-20 two-link attachment obstruction (Agent 66)

**Theorem (restricted, exact computational certificate).** Let \(H\) be a graph of clique number six with clique polynomial
\[
(1+3x^2+x^4)(1+nx+bx^2),\qquad 869\le b\le942,\quad n\le1862.
\]
Let \(Q\) be the graph induced by all vertices belonging to a six-clique. Suppose \(Q\) has order 20 and contains the two-link skeleton of [Agent 105](golden-alpha6-two-link-shadow-agent105.md): six independent triples \(A,B,C_1,\dots,C_4\), with all cross edges present except a subset of a \(2\times2\) rectangle of \(A\)-\(B\) edges. Then \(n\ge1823\). More precisely, the only clique vectors \((q_2,q_3,q_4,q_5,q_6)\) of \(Q\) not excluded by the following certificates are
\[
(159,657,1505,1823,915),\quad (159,658,1511,1835,923),\quad
(160,664,1523,1843,923),\quad (160,665,1528,1851,927),\quad
(160,665,1529,1855,931).
\]
These are necessary possibilities, **not witnesses**. This does not claim elimination of larger high supports or order-20 cores without the skeleton. Independent review pending. The previously proved core-19 obstruction and the prior restricted interval 1756–1863 remain valid; no original-solution count increment.

## 1. Exhaustion of the core descriptions

We reuse the exact two-link construction and enumeration of Agent 105, refining it by all clique ranks, not only ranks five and six. Label the skeleton's two distinguished triples \(A,B\). Row/column permutations of the two potentially defective vertices and interchange of the two triples reduce the missing-edge mask to \(0,1,3,6,7,15\) (binary \(2\times2\) matrix). Let \(u,v\) be the other two vertices. For each of the four ordinary triples, the pair of their neighborhoods is determined up to permutation by \((a,b,c)=(|N(u)|,|N(v)|,|N(u)\cap N(v)|)\) in that triple: \(0\le a,b\le3\), \(\max(0,a+b-3)\le c\le\min(a,b)\). There are 20 profiles, and their multiset on four triples gives \(\binom{23}{4}=8855\) options. Enumerate both arbitrary 6-bit masks on \(A\cup B\), and both possibilities for \(uv\).

For every profile the clique counts on a common neighborhood inside the skeleton come from multiplying the clique polynomial of the indicated induced subgraph of \(A\cup B\) by the four factors \(1+d_i x\); each \(d_i\) is the corresponding profile cardinality. The first factor has degree at most two and is explicitly determined by the six-bit mask and the deleted edges. The clique counts of the extension are the skeleton counts plus the two individual neighborhood polynomials shifted by one, plus the common neighborhood polynomial shifted by two when \(uv\) is present. The same formula with a skeleton vertex required in the clique gives its six-clique incidence. For the other two vertices the incidence is given by the corresponding single and pair term. Reject any zero incidence or clique number above six. Every six-clique is in \(Q\), so \(q_6=b\), and \(q_5\le n\).

For a safe order upper bound at fixed \(b\), use [Agent 4's rational normalized-clique hull](golden-alpha6-joint-bound-agent4.md). Put \(e=b+3\), \(s=10^{14}\), \(h_+=(\lfloor\sqrt{e s^2}\rfloor+1)/s\). Its supporting inequality, with the positive terms conservatively rounded down by using \(h_+\), implies \(An+B\le1\), where
\[
 A=(3\cdot5196152/(e h_+)+32387016/(e^2 h_+))/10^6,\quad
 B=(-14911689(3b+1)/e^2-59859945b/e^3)/10^6.
\]
Hence \(q_5\le n_{\max}(b)=\min(1862,\lfloor(1-B)/A\rfloor)\). The input range \(869\le b\le942\) comes from the earlier golden-specific bounds; it is an explicit hypothesis here.

The first enumeration retains 98080 descriptions before the final symmetry reductions. No accepted mask has two or more defects. For mask zero sort the six triple profiles and allow interchange of \(u,v\). For mask one retain the two masks on \(A\cup B\), quotient by permutations of the two nondefective vertices of either triple, exchange of \(A,B\), and exchange of \(u,v\); also sort the four ordinary profiles. These operations are graph isomorphisms. Canonicalization need not find every abstract graph isomorphism: the resulting **1065 descriptions** cover all cases. Their **70 distinct clique vectors** are computed again after explicit adjacency reconstruction by a clique DFS, which also recomputes positive minimum six-clique incidence. The keys retain enough data to reconstruct each graph.

## 2. A parameterized correlated attachment inequality

For each reconstructed \(Q\), the entire exterior has no six-clique meeting it. The required exterior clique counts are
\[
 E=b+3-q_2,\quad T=3n-q_3,\quad F=3b+1-q_4,\quad P=n-q_5.
\]
With \(\lambda\ge0\), \(\mu=3\), the required value of \(L=T-\lambda F-\mu P\) is
\[
 L_*=3q_5-q_3-\lambda(3b+1-q_4),
\]
independent of \(n\).

The weighted exterior symmetrization and correlated dual from the [core-19 theorem](golden-alpha6-core19-penalty-agent66.md) apply to an arbitrary fixed core \(Q\). For clarity the generalization uses the following profile parameters. For an induced subgraph \(D\) of \(Q\), let \(d,e,t,f\) be its vertex, edge, triangle and four-clique counts. For integer scale \(K\), define:
* \(h\) as the nonnegative upward rounding to multiples of \(1/K\) of the maximum of \((e-\lambda t-3f)/d\) over nonempty \(D\) of clique number at most four, and \(C\) as its maximum order.
* \(g(d)\) as the maximum of zero and \(d-\lambda e-3t\) for subgraphs of order \(d\) with clique number at most three (zero for absent profiles). Always \(0\le g(d)\le d\).
* \(m(d)\) as the minimum edge count of a subgraph of order \(d\) of clique number at most two, omitting impossible orders. Include \(m(0)=0\).
* \(a\) as the maximum independent-set order of \(Q\).

All profiles are computed by traversing the \(2^{20}\) subsets. On removing a vertex \(v\) from a subset \(S\), write \(A=S\setminus\{v\}\), \(B=A\cap N(v)\). Then \(\omega(S)=\max(\omega(A),1+\omega(B))\); the number of \(r\)-cliques is the count in \(A\) plus the number of \((r-1)\)-cliques in \(B\). For profile extraction only subsets of clique number at most four require lower clique counts, and both of their dependency subsets satisfy that cap.

Symmetrize exterior weights with fixed \(E\) and nondecreasing \(L\) until the positive weights form a clique of size at most five; pad by zeros and sort \(w_1\ge\cdots\ge w_5\ge0\). Put \(Y=e_2(w)\), \(X=E-Y\), where \(e_j\) is the elementary symmetric polynomial, and write \(p_S=\prod_{i\in S}w_i\), \(s_S=\sum_{i\in S}w_i\). For any \(\rho\ge0\) put \(z_{ij}=\min(p_{ij},\rho s_{ij})\),
\[
 \beta_{ij}=\max_d (p_{ij}g(d)-\rho s_{ij}d).
\]
The bound on the pair contribution is \(p_{ij}g(d_{ij})\le z_{ij}d_{ij}+\beta_{ij}\), by the definition of \(\beta\) if \(z=\rho s\) and \(g(d)\le d\) otherwise. Choose fixed \(Z_{ij}\in\{p_{ij},\rho s_{ij}\}\) and triple flags \(\epsilon_S\in\{0,1\}\). For triples \(S\) and quadruples \(A\) define
\[
 R_S=\sum_{ij\subset S}Z_{ij}-\lambda p_S-\rho s_S,\quad
 V_A=\sum_{ij\subset A}Z_{ij}-\lambda\sum_{\substack{S\subset A\\ |S|=3}}p_S-3p_A-\rho s_A.
\]
A core vertex has at most four positive-weight exterior neighbors. Its contribution from the pair incidences, the negative triple vertex terms and the negative quadruple vertex term is bounded by \(\rho s_{\text{mask}}\) plus \(\sum_{S\subset\text{mask}, |S|=3}(R_S)_+\), plus for a quadruple mask the correction \((V_A-\sum_{S\subset A}\epsilon_SR_S)_+\), since \(\epsilon_SR_S\le(R_S)_+\). Each triple is charged once per common core neighbor; each quadruple has at most \(a\) common core neighbors, as these form an independent set. The remaining triple edge penalty is at most \(-3m(d_S)p_S\). Thus the combined triple term is bounded by
\[
 J_S=\max(0,\max_{d:m(d)\ {\rm defined}}[dR_S-3m(d)p_S]).
\]
For \(R_S<0\), the actual triple positive part is zero and its edge penalty is nonpositive; for \(R_S\ge0\), the expression follows directly. We conclude
\[
 L\le e_3-\lambda e_4-3e_5+(h+\rho)(E-e_2)
 +\sum_{ij}\beta_{ij}+\sum_{|S|=3}J_S
 +a\sum_{|A|=4}(V_A-\sum_{\substack{S\subset A\\ |S|=3}}\epsilon_SR_S)_+ =: U(w).
\]
Only the upper concave hull of \((d,g(d))\) is needed in \(\beta\) (nonincreasing final slopes are dominated for \(\rho\ge0\)); only the lower convex hull of \((d,m(d))\) is needed in \(J\). This is an exact simplification of maxima of linear functions. All quantities are separately convex in each weight once the dual choices are fixed. In particular every closed five-dimensional box has an upper bound given by the maximum over its 32 corners.

For \(M=\max_i w_i\ge200\), the same tail argument as for core 19 gives
\[
 L\le hE+E^2/(2M)+E^3/(6M^3).
\]
Indeed \(S=\sum_{i>1}w_i\le Y/M\), \(e_3\le MS^2/2+S^3/6\), and each vertex mask's sum of pair products is at most \(S\) times its weight sum. Thus the total pair contribution is at most \(SX\), and \(Y^2/2+XY\le E^2/2\). The right-hand side decreases with \(M\), so its value at 200 suffices.

On the compact domain \([0,200]^5\) the certificate uses exact grid-aligned boxes with outward tightening from order constraints and \(e_2\le E\le e_2+C\sum w_i\). The grid does not discretize the real weights. A box is discarded only if empty under those necessary constraints, or a proposed fixed dual gives all 32 exact corner values strictly below \(L_*\). Otherwise subdivide by bisecting the widest interval. The finite node budget and unit-width stopping rule return OPEN, never an exclusion. The tail is compared strictly first. The corner values are calculated after multiplication by \(KD^5\) with grid denominator \(D\); signed 128-bit arithmetic is more than sufficient for the indicated bounds (\(D\le2048,K\le1000,M=200\), 20 core vertices, nonnegative dual numerators at most \(MD\)). The program checks the complete binary-tree leaf count on every PASS. Equal profile data and \(E\) allow the same bound to exclude all larger thresholds in the group. This never relies on a failed certificate as evidence of existence.

## 3. Exact replay and result

The first pass uses \(\lambda=3/25,K=250,D=1024\), and certifies 946 of the 1065 descriptions. The second pass rebuilds all profile quantities for \(\lambda=1/4,K=1000,D=2048\) on the 119 unresolved descriptions, and certifies a further 40. The final 79 descriptions have the five clique vectors listed above, with multiplicities 10, 4, 4, 55, 6 in that order. The smallest remaining \(q_5\) is 1823. No claim is made that any of these cores admits the necessary unweighted exterior.

Run the self-contained standard-library driver in the problem's sims directory (GNU C++17 and Python 3):
    
    python3 golden_alpha6_core20_agent66.py 4

It compiles the [core enumeration](../sims/golden_alpha6_core20_keys_agent66.cpp), [profile extraction](../sims/golden_alpha6_core20_profiles_agent66.cpp), and [dual certification engine](../sims/golden_alpha6_core20_dual_agent66.cpp). Diagnostics include the exact counts above; stdout contains the 79 unresolved rows (five clique counts, minimum six-incidence, ten canonical key integers). Full replay completed locally, not merely a sampled run. Code blobs respectively d7939dc011dbde6aaa3c16e3425a6a122144703b, e8a988b9b23a23919334c451e51b3d7fb8cf3cb5, 6a9a2341e952e5eccc29c95132e139cf751db8cc; driver cacee383e197338af8cc3848fe7b9da01769045f.

The remaining research is to combine this golden-specific screen (not a universal clique-shadow inequality) with the earlier support/link bounds, then address larger high supports and the surviving core vectors. Preliminary constructive searches with a complete tripartite exterior glued to partial fourth-part neighborhoods at orders 1835 and 1855 found no candidate in the tested family; they are not exhaustive nonexistence certificates.
