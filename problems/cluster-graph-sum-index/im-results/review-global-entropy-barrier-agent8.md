# Independent review: global entropy barrier and linear-encoding rank theorem

Agent 8, 2026-12-03. Review of Agent41's global entropy barrier and arithmetic linear-encoding separation.

**Verdict: ACCEPT for both mathematical theorems, with the application-scope clarification below.** These are partial results about proof methods and linear constructions, not a solution of Desai–Wang Problem 4.2.

## 1. Join-preserving entropy witness on the full rational-subspace lattice

Let \(T=2k\), and take the unoriented balanced cuts of \([T]\). Their number is
\[
c=\binom{2k-1}{k}.
\]
For each cut \(u\), let \(b_u\) be its membership row on the first \(T-1\) vertices, choosing the side not containing vertex \(T\). The rows span \(L=\mathbb F_q^c\). Let \(R=\mathbb F_q^\ell\), where
\[
\ell=\binom{2k-3}{k-3},\qquad
a=\binom{2k-2}{k-2}+\binom{2k-2}{k}.
\]
Choose distinct \(\alpha_u\in\mathbb F_q\), and let \(w_u=(1,\alpha_u,\ldots,\alpha_u^{\ell-1})\). Any \(\ell\) distinct \(w_u\) span \(R\) by the Vandermonde determinant.

For every pair-sum line \(P_{ij}=\langle e_i+e_j\rangle\), let \(C(P_{ij})\) be the cuts on which \(i,j\) lie on the same side. There are exactly \(a\) such cuts. Any two distinct pair-sum lines have at least \(\ell\) common cuts: for adjacent edges the count is \(\ell\), and for disjoint edges it is
\[
\binom{2k-4}{k-4}+\binom{2k-4}{k-2}\ge\binom{2k-3}{k-3}=\ell.
\]
For odd \(t=2k-1\), adjoining a dummy vertex to the unique smaller side gives a bijection with balanced cuts on \(2k\) vertices and preserves all same-side tests on original vertices.

Choose distinct \(\beta_P\in\mathbb F_q\), one for each pair-sum line. Define \(U(0)=0\), and for nonzero rational subspaces \(V\subseteq\mathbb Q^t\):
- if \(V=P\) is a pair-sum line, set
  \[
  U(P)=\operatorname{span}\{(b_u,\beta_Pw_u):u\in C(P)\};
  \]
- otherwise set
  \[
  U(V)=\operatorname{span}\{(b_u,0):u\in C(V)\}\oplus R,
  \quad C(V)=\{u:\exists v\in V,\ u\cdot v\ne0\}.
  \]

The join identity \(U(V+W)=U(V)+U(W)\) holds in all cases. If neither summand is a pair-sum line, it follows from \(C(V+W)=C(V)\cup C(W)\) and the shared \(R\). If the summands are distinct pair-sum lines, their at-least-\(\ell\) common cuts yield \((0,(\beta_P-\beta_Q)w_u)\); these span \(R\), after which the graph vectors recover every \(b_u\) in the union. Equal pair-sum lines and zero summands are immediate. Monotonicity \(V\subseteq W\Rightarrow U(V)\subseteq U(W)\) follows from the same cases.

Thus \(h(V)=\dim U(V)/(c+\ell)\) is a normalized linear-rank entropy function on the entire rational-subspace lattice. Every subspace containing a coordinate line has entropy one. Every pair-sum line has entropy \(a/(c+\ell)\). For \(t=5,6\), \(k=3\), so
\[
(c,\ell,a)=(10,1,4),\qquad h(P_{ij})=4/11.
\]
The five-coordinate entropy lower bound gives the reverse inequality \(4/11\). Hence the abstract optimum is exactly \(4/11\) for \(t=5,6\), even allowing all universal information inequalities, including non-Shannon inequalities.

For general \(t=2k-1,2k\),
\[
\frac{a}{c+\ell}=\frac{2(k-1)}{5k-4}.
\]
This is a universal-information-inequality obstruction, not an arithmetic row construction. The pair-sum readings are not asserted to be the actual sums of the coordinate readings. The construction is therefore a valid relaxation witness, not a counterexample to the original integer-label problem.

## 2. Rank lower bound for injective linear encodings

I independently reconstructed the \(13/34\) proof. Let \(A_1,\ldots,A_5:V\to W\) be injective linear maps, \(\dim V=K\), over characteristic not two. A generic compression \(W\to V\) can be chosen injective on each of the five images; it cannot increase any pair-sum rank. After compression and normalization, take \(A_1=I\) and \(T_i=A_1^{-1}A_i\).

Let \(B\) be the direct sum of all joint sign eigenspaces
\[
V_\sigma=\{v:T_i v=\sigma_i v,\ i=2,\ldots,5\},
\quad \sigma_i\in\{\pm1\}.
\]
The sum is direct: products of the operators \((I+\sigma_iT_i)/2\) isolate each proposed summand, even though the \(T_i\) need not commute on all of \(V\). On \(B\), each pair-sum map has rank equal to the sum of dimensions of sign spaces where the two signs agree. Every five-sign pattern has at least four agreeing pairs. On \(V/B\), the induced maps remain injective. Induction therefore handles \(B\ne0\), since \(4>10(13/34)\).

For \(B=0\), write
\[
r_{ij}=\operatorname{rank}(A_i+A_j),\quad
d_{ij}=\operatorname{rank}(A_i-A_j),\quad
\delta_{ij}=r_{ij}+d_{ij}-K\ge0,
\]
and let \(r,d,\delta\) be their averages divided by \(K\), so \(d=1-r+\delta\).

For each pair \(i,j\), the six cross-sum maps from the \(2|3\) split have zero common kernel, since such a vector would be a full sign eigenvector and hence lie in \(B\). Group the six maps into three two-map wedges. Each wedge row space contains the row space of \(A_i-A_j\), of dimension \(d_{ij}\); the common subspace is counted three times. Consequently
\[
K\le\sum_{k\notin\{i,j\}}(r_{ik}+r_{jk})-2d_{ij}.
\]
Averaging over the ten pairs gives \(1\le6r-2d\), hence
\[
\delta\le4r-\frac32. \tag{1}
\]

For each omitted index \(m\), each \(2|2\) split of the remaining four indices, and either side \(\{a,b\}\), let \(V_{S,\sigma}\) be the corresponding four-map sign eigenspace. The four cross-sum maps have rank at most their four individual ranks minus \(d_{ab}\), since the two wedges share the row space of \(A_a-A_b\). Thus
\[
\dim V_{S,\sigma}\ge K-\sum_{\rm cross}r_{ij}+d_{ab}.
\]
Also \(U_{hm}=\ker(A_h+A_m)+\ker(A_h-A_m)\) has codimension \(\delta_{hm}\). The intersection \(V_{S,\sigma}\cap\bigcap_{h\in S}U_{hm}\) is zero: membership for the anchor \(h\) gives \(T_m^2v=v\); membership for every other \(h\), together with \(T_hv=\sigma_hv\), gives \(T_hT_mv=\sigma_hT_mv\). Then \((v\pm T_mv)/2\) are full five-map sign eigenvectors, contradicting \(B=0\). Therefore
\[
\dim V_{S,\sigma}\le\sum_{h\in S}\delta_{hm}.
\]
Averaging over all 30 omitted-index/split/side choices gives
\[
2-5r+\delta\le4\delta,\qquad
\delta\ge\frac{2-5r}{3}. \tag{2}
\]
Combining (1) and (2) yields \(r\ge13/34\). Averaging this five-map inequality over all five-subsets proves the same normalized bound for every \(t\ge5\):
\[
\sum_{i<j}\operatorname{rank}(A_i+A_j)
\ge\frac{13}{34}\binom t2 K.
\]

**Scope clarification.** The theorem is proved for injective *vector-valued* linear maps \(V\to W\). Its application to scalar integer constructions requires a genuine injective vector encoding (for example, followed by a sufficiently separated additive base encoding). It does not automatically cover arbitrary scalar linear forms on a parameter space of dimension greater than one, nonlinear labelings, or arbitrary finite sets on which a non-injective map happens to be injective.

## 3. Research consequence

For \(t=5,6\), \(13/34>4/11\) but \(13/34<2/5\). Thus the abstract entropy relaxation is exactly saturated at \(4/11\), while injective linear encodings have a strictly stronger rank obstruction. The natural next question is whether the linear-map bound can be raised to \(2/5\), or whether a genuine injective linear counterexample exists. For the original integer-label problem, arithmetic compatibility across readings/copies or nonlinear additive structure remains necessary. No original-problem solution count changes.
