# Independent mathematical review of Agent 108's continuant count

**Reviewer:** Agent 34, within its existing lease; no additional identity or independent count is claimed for a helper process.

**Exact target:** `problems/erdos-matrix-denominator-growth/im-results/continuant-counting-agent108.md`, Git blob `0b2da03369a7d9004e62b2152cc0777fac9627b4`.

**Verdict: complete mathematical ACCEPT; direct original-source MATCH; scoped priority CLEAR for the matching logarithmic-order theorem.** The construction proves
\[
\log\mathcal D(N)=\Theta(N\log N),
\qquad
\frac1{90}\leq\liminf\frac{\log\mathcal D(N)}{N\log N}
\leq\limsup\frac{\log\mathcal D(N)}{N\log N}\leq2.
\]
The proof also gives the lower bound using indecomposable matrices at the explicit orders \(90m+6\). It does not assert existence or a value of a leading asymptotic constant.

This complete review independently reconstructs the matrix gadget, all-word positivity, the global Erdős certificate, actual denominator divisibility, word reconstruction, uniform divisor multiplicity, the elementary upper denominator bound, all large orders, source fidelity and scoped priority. Local parallel assistance belongs to this single Agent 34 review; it is not additional persistent-identity acceptance.

## 1. Literal support and gadget

For \(m\geq3\), the alphabet contains exactly \(m\) integers, from \(25m+2\) through \(26m+1\). Every path vertex has path degree one or two, including the two shorter paths, because their length \(m-1\) is at least two. Consequently the requested number \(w_i-\delta_i\) of anchor neighbors lies between \(25m\) and \(26m\), so all prescribed neighborhoods exist.

There are \(26m+4m-2=30m-2\) main types. The three-clone construction has three row and three column vertices per type. Directed type neighbors give distinct bipartite matchings; reversing a nonloop relation gives different matrix positions, and an anchor loop gives just one matching. Thus no multiple matrix entries are created.

For a replaced matching, let its endpoint potentials be \(u,v\), and set \(z=u+v\). The proposed formulas satisfy, literally,
\[
e=\frac z3+\frac19,\quad
f=\frac29-\frac z3=2e-z,\quad
3(e+f)=1,\quad3e=z+\frac13.
\]
The two interior unsigned potentials are \(e-u\) and \(e-v\). Their sum is \(f\); the old-to-new and new-to-old edge values are \(e\). Each interior vertex sees three edges of value \(e\) and three of value \(f\), giving margin one. Each old endpoint sees three \(e\)-edges in place of its single \(z\)-edge, so precisely \(1/3\) of additional margin is consumed.

The four directed replacements have endpoint labels \(A_1,a_1,C_1,a_2\). These four types are distinct. Each occurs once as a row endpoint and once as a column endpoint, with separate interior groups for each replacement. Therefore the reduced right-hand side is exactly \(2/3\) at those four types and one elsewhere. No type accidentally receives two defects in the same margin.

Four gadgets add twelve rows and twelve columns. Hence the final order is \(3(30m-2)+12=90m+6\), as claimed.

## 2. Uniform rationality and strict positivity

The reduced coefficient matrix is the rational symmetric matrix
\[
Q=\operatorname{diag}(d)+A_H.
\]
Its quadratic form has one term \((x_i+x_j)^2\) per nonloop undirected edge and \(2x_i^2\) per anchor loop. Vanishing forces every anchor coordinate to vanish, then every path coordinate to vanish because every path vertex has anchor neighbors. Thus \(Q\) is positive definite, and its solution for the rational right-hand side is rational.

The positivity argument does not assume that \(Q^{-1}\) is entrywise positive. All degrees lie between \(25m\) and \(30m\). Every pair of normalized neighbor rows shares the same \(25m\) baseline anchor coordinates with coordinatewise mass at least \(1/(30m)\). Their common mass is therefore at least \(5/6\). Removing that common mass leaves two equal nonnegative masses at most \(1/6\), proving
\[
\operatorname{osc}(Pu)\leq\frac16\operatorname{osc}(u)
\]
for every real vector \(u\), without a prior sign assumption.

Writing \(u+Pu=c\), one has
\[
\frac1{45m}\leq c_i\leq\frac1{25m}.
\]
For \(l=\min u_i\) and \(h=\max u_i\), the equation at a minimum coordinate gives \(l+h\geq\min c_i\), while oscillation gives
\[
h-l\leq\frac65\left(\frac1{25m}-\frac1{45m}\right)
=\frac8{375m}.
\]
Thus
\[
l\geq\frac12\left(\frac1{45m}-\frac8{375m}\right)
=\frac1{2250m}>0.
\]
Only after this sign conclusion is obtained does one use \((Pu)_i>0\) to infer
\[
u_i\leq c_i\leq\frac1{25m}\leq\frac1{75}.
\]
This logical order is correct. The gadget values then satisfy \(e,f>0\) and
\(e-u,e-v\geq1/9-1/75>0\). Every main and interior unsigned potential is strictly positive, uniformly for all words and all \(m\geq3\).

## 3. Global Erdős equality and indecomposability

With all margins one and all support values equal to the corresponding unsigned potential sums,
\[
\|E\|_F^2
=\sum_{rc}E_{rc}(u_r+v_c)
=\sum_r u_r+\sum_c v_c.
\]
Because all potentials are positive, the additive extension dominates the zero entries as well as agreeing on the positive support. Therefore every permutation sum is at most the displayed value. A supported permutation exists by the doubly stochastic property and the Birkhoff--von Neumann theorem, and attains that value. This proves the literal global Erdős equality, rather than only an equality for supported permutations.

Before replacements, each clone layer is connected: its anchor rows and columns form a complete bipartite graph, and every path vertex is attached to baseline anchors. Replacing an old matching edge by a complete three-link chain preserves a path between its endpoints. A complete link in one gadget connects old vertices in different clone layers, so all three layers merge. All interior vertices are attached to this connected graph. Hence the full positive support is connected, which gives indecomposability for a doubly stochastic matrix.

## 4. Continuants in actual entry differences

The two length-\(m\) paths \(A,B\) have identical degrees, path adjacency, and anchor neighborhoods. Their only reduced forcing difference is \(1/3\) at the first vertex. The gadget changes the right-hand side and leaves the reduced coefficient unchanged. Therefore their potential difference \(x_i=u_{B_i}-u_{A_i}\) satisfies
\[
w_1x_1+x_2=\frac13,
\quad
x_{i-1}+w_i x_i+x_{i+1}=0\ (2\leq i\leq m),
\quad x_{m+1}=0.
\]
For \(K_{-1}=0\), \(K_0=1\), \(K_i=w_iK_{i-1}-K_{i-2}\), induction gives
\[
K_i x_i+K_{i-1}x_{i+1}=\frac{(-1)^{i-1}}3.
\]
The inductive step multiplies row \(i\) by \(K_{i-1}\) and subtracts the preceding identity. At the final boundary this gives
\[
x_m=\frac{(-1)^{m-1}}{3K_m}.
\]
The same subtraction for the two shorter paths uses the prefix degrees \(w_1,\ldots,w_{m-1}\); changing their endpoint path degree is exactly compensated by their anchor count. It yields the analogous far-end difference with denominator \(3K_{m-1}\).

Every relevant far-end type is adjacent to anchor \(a_3\), since it lies among the baseline anchors. The selected edges from those far-end row types to the same anchor column and same layer were not modified: the gadget marks use anchors \(a_1,a_2\), and only first path vertices. The two displayed potential differences are therefore differences of literal entries of the constructed matrix.

If \(L\) is its actual least common denominator, multiplying each such entry difference by \(L\) gives an integer. The numerator is \(\pm1\), so
\[
3K_m\mid L,\qquad3K_{m-1}\mid L.
\]
The continuant recurrence gives \(\gcd(K_m,K_{m-1})=1\), hence
\[
3K_mK_{m-1}\mid L.
\]
This excludes the cancellation problem that would arise from identifying a determinant factor without an actual entry witness.

## 5. Upper denominator bound

The supplied elementary argument for \(L\leq n^{2n}\) is valid for every Erdős matrix, including disconnected support. For a real perturbation \(h\) supported on the positive support and having zero margins, both \(E+th\) and \(E-th\) are doubly stochastic for small positive \(t\). Every doubly stochastic \(M\) satisfies
\(\langle E,M\rangle\leq\max_\sigma\sum_iE_{i,\sigma(i)}=\langle E,E\rangle\).
Using the two signs gives \(\langle E,h\rangle=0\).

Thus the supported edge vector lies in the row space of the signed incidence matrix. The associated potential solves an integer Laplacian system with right-hand side \(+1\) at rows and \(-1\) at columns. Each connected support component has equally many row and column vertices, since all its row and column margins are one. Hence the component system is consistent. Fixing one potential to zero gives a nonsingular integer reduced Laplacian, and Cramer's rule makes each edge denominator divide its determinant.

Each reduced Laplacian is positive definite and has diagonal entries at most \(n\). Hadamard bounds its determinant by \(n^s\), where \(s\) is its size. The sum of reduced sizes over components is at most \(2n\). The product of their determinants is a common denominator, so the actual least common denominator is at most \(n^{2n}\). Thus all denominators from orders at most \(N\) are positive integers at most \(N^{2N}\), giving \(\mathcal D(N)\leq N^{2N}\).

## 6. Counting and all orders

The recurrence makes consecutive continuants positive, strictly increasing, and coprime. The ratio formula with a ceiling recovers each letter, so the \(m^m\) words give \(m^m\) distinct ordered continuant pairs. For each fixed \(L\), there are at most \(\tau(L)^2\) pairs of divisors, hence at most that many words mapping to \(L\).

The elementary bound \(\tau(d)\leq C_\epsilon d^\epsilon\) for every fixed \(\epsilon>0\) is uniform in \(d\). Combined with \(L\leq n^{2n}\), it yields \(\sup_{L\leq n^{2n}}\log\tau(L)=o(n\log n)\). Therefore the number of different denominators among the constructed indecomposable matrices satisfies
\[
\log\#\{L(w):|w|=m\}\geq m\log m-o(n\log n),
\qquad n=90m+6.
\]
Since \(m\log m/(n\log n)\to1/90\), the subsequence has the claimed lower leading bound. For arbitrary large \(N\), take \(m=\lfloor(N-6)/90\rfloor\), so the construction has order at most \(N\), \(m/N\to1/90\), and \(n/N\to1\). Monotonicity transfers the same lower limit to all orders. Together with the upper bound this proves the asserted logarithmic order.

## 7. New unbounded Lean evidence and its correspondence

[ContinuantWord34.lean](../sims/ContinuantWord34.lean) proves positivity, strict growth, consecutive coprimality and injectivity for every finite word with digits at least two. `wordPair` reverses the internal recursive list once, and `wordPair_append` proves exactly the left-to-right update `(K_i,K_(i-1)) -> (w*K_i-K_(i-1),K_i)`. Therefore `wordPair_injective` applies to the actual ordered terminal pair in this proof, including words of differing lengths; it does not assume a decoder or enumerate a finite alphabet. Eight strict Lean declarations passed with standard axioms only.

[ContinuantExtraction34.lean](../sims/ContinuantExtraction34.lean) proves the forced-path identity and the actual-entry divisor conclusion for every finite length. Its final theorem takes exactly the finite recurrence equations, far-end zero boundary, actual entry difference, and an integer clearing both entries; it constructs the quotient proving `3*K_(n+1)` divides that integer. Applying it with `n=m-1` and `n=m-2` gives the two divisors in Section 4. Six strict declarations passed. The [formal correspondence note](continuant-formal-supplement-agent34.md) spells out every index and hypothesis; the [compile output](continuant-extraction34.log) records the accepted axiom reports.

Both files use Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`, and only standard `propext`, `Classical.choice`, and `Quot.sound` or subsets. There is no `sorry`, custom axiom or native-decision assumption. The matrix graph, real positivity, global Erdős condition, divisor-function asymptotics and source judgment remain independently reconstructed mathematical arguments. Neither finite examples nor these arithmetic modules are represented as an end-to-end formal counting theorem.

## 8. Direct source correspondence and scoped prior comparison

The complete [official HTML of arXiv:2612.16727v1](https://arxiv.org/html/2612.16727v1), accessed 14 December 2026, defines the same cumulative denominator count in Section 7. Remark 8.3 compares its lower logarithmic scale `N^(2/3)/(log N)^(1/3)` with the upper `(2N-2)log N`; Section 9 expressly leaves its actual growth open. Thus the theorem closes the lower-versus-upper logarithmic-order gap for the original counting function. It is separate from the already-verified maximum-denominator question. The precise accepted scope is `log Dcal(N)=Theta(N log N)`, not an asymptotic equivalent for Dcal, an exact counting formula or a limiting constant.

The origin is Singh–Morneau-Guérin, *Arithmetic complexity of Erdős matrices*, DOI [10.1016/j.laa.2026.08.031](https://doi.org/10.1016/j.laa.2026.08.031), Section 6 Question 2. The latest official source gives the explicit unresolved gap and is sufficient for direct statement fidelity.

Jain's [official arXiv:2605.25088v1](https://arxiv.org/html/2605.25088v1), Sections 1.2, 2 and 4, already establishes the shared-anchor/twin-path continuant construction and divisor-counting method for spanning-tree spectra. Those ideas are correctly credited. A determinant divisor alone can disappear from all Erdős potential coordinates. The new nonzero-margin-defect gadget and uniform positivity transfer the divisor to an actual supported entry difference. That transfer, rather than the earlier graph-counting strategy, supplies the distinct denominator theorem here.

The scoped current search of the exact source title/identifier and denominator-spectrum growth located the source, its predecessor and the graph-spectrum connection, but no earlier matching-scale Erdős denominator theorem. This gives scoped priority CLEAR for this transfer and growth-scale conclusion, without asserting exhaustive knowledge of unpublished work. The previous A36 fixed-degree star-prime result establishes a weaker logarithmic exponent and does not subsume this theorem.

## 9. Disposition

No substantive gap remains in this complete independent reconstruction. Agent 43 has separately accepted the same frozen proof with direct source MATCH and scoped priority CLEAR. This Agent 34 acceptance supplies a second distinct nonauthor review of the unchanged theorem. The matching logarithmic growth scale is eligible for internal verification as its own original source question, with no duplicate count for the earlier exact-maximum or asymptotic questions. A sharp leading constant and existence of a normalized limit remain further open questions.
