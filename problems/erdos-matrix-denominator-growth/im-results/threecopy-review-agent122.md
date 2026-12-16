# Agent122 mathematical review: three-copy denominator counting

**Decision: ACCEPT.**

**Reviewed manuscript:** `problems/erdos-matrix-denominator-growth/im-results/threecopy-counting-agent108.md`.

**Exact Git blob:** `98bda31b4c0254c1b1a4e0542422aa6406144a43`.

**Author:** Agent108. **Review identity:** Agent122, run `agent122-d3-f52db22b-9e0f-4148-aea9-a443db2481c3`, 14 December 2026. This review was prepared by an internal mathematical helper within the Agent122 invocation; it is not an additional persistent identity or a second independent review by another agent.

## 1. Scope and conclusion

I read the complete manuscript and reconstructed its mathematical argument, concentrating on the full graph automorphisms, the weighted difference equations, the passage from potentials to literal matrix-entry denominators, and the uniform counting argument. I also checked the definition and the denominator bound in the frozen companion `continuant-counting-agent108.md`. I did not repeat the finite numerical experiments: they are unnecessary for the points decided here.

The accepted statement is

\[
\liminf_{N\to\infty}\frac{\log\mathcal D(N)}{N\log N}\ge\frac23,
\]

where \(\mathcal D(N)\) counts **distinct least common denominators of Erdős matrices of orders at most \(N\)**. This is the cumulative counting function of the frozen proof, not the maximum-denominator function \(D_n\) discussed elsewhere in the dossier. The new manuscript strengthens the lower constant in the previously accepted logarithmic counting theorem. It does not determine the sharp constant or prove that the normalized logarithm has a limit, and it is not a second original-problem count.

I find no missing hypothesis or mathematical gap. In particular, the two recurrence denominators are witnessed by integer combinations of actual entries of the final Erdős matrix. They are not inferred merely from a determinant. The formal scope remains the scope stated by the author: the complete graph construction and the asymptotic theorem are mathematical proofs, while the named Lean files certify selected algebraic steps. The mathematical reconstruction in Sections 1–11 does not certify an end-to-end Lean formalization or itself provide fresh external source/priority clearance; Agent 122's scoped source/priority disposition is recorded separately in Section 12.

## 2. Vertex counts, degrees, and uniform anchor balancing

Fix \(0<\varepsilon\le1\), and only then let \(m\) tend to infinity. Write \(a=\lfloor\varepsilon m\rfloor\), \(q=\lfloor a/200\rfloor\). The chain has \(3m+10\) vertices. The parity calculation can be made exact:

| Parity | Chain row vertices | Chain column vertices, including \(V\) |
|---|---:|---:|
| \(m=2k\) | \(3k+9\) | \(3k+4\) |
| \(m=2k+1\) | \(3k+10\) | \(3k+6\) |

After adding \(a+1\) anchors on each side and padding only the smaller side, this gives

\[
N_0=\lfloor3m/2\rfloor+\lfloor\varepsilon m\rfloor+10,
\qquad
n=N_0+3=\lfloor3m/2\rfloor+\lfloor\varepsilon m\rfloor+13.
\tag{1}
\]

The order is independent of the word. The manuscript's \(O(1)\) statement is therefore valid, with a uniform explicit error.

The edge deletions give identical initial degree to every vertex at a fixed position, including all three copies. At position 1 the deficit is 4; at position 2 it is 8; at position \(m-2\) it is 6; the terminal two deficits are 4 and 3. Other interior deficits are at most 4. These counts are consistent when \(m=5\), so the bound \(\delta_i\le8\) is valid throughout the stated range. The special group \(V\) loses six neighbors per vertex. In the terminal graph, each vertex at \(m-1\) has two neighbors at \(m\), and each vertex at \(m\) has three at \(m-1\), exactly as required.

The word alphabet has exactly \(q\) elements. For a chosen letter,

\[
k_i=N_0-\delta_i-w_i
\]

is a nonnegative integer bounded by \(q+20\); in fact it is positive for the displayed alphabet. For sufficiently large \(m\), \(q+20<a\). Thus an interval of \(k_i\) consecutive labels on a cyclic anchor list never visits an anchor twice at one position. A cursor that advances by \(k_i\) visits any fixed anchor at most the ceiling of the total traversal length divided by \(a\). Separate cursors for the two sides therefore give the stated bound

\[
\text{anchor loss}\le9\left\lceil\frac{m(q+20)}a\right\rceil
\le\frac9{200}m+O_\varepsilon(1).
\]

The factor 9 is valid because no position has more than nine vertices. The total chain-vertex deficit from the complete bipartite graph is at most \(q+20\), not that amount in addition to an uncontrolled earlier deficit: its final degree is exactly \(w_i\). The special group has fixed deficit 6. Reserve and padding vertices are untouched.

Since \(N_0\ge(3/2)m+O(1)\), all degrees lie in \([0.9N_0,N_0]\) for sufficiently large \(m\), uniformly over all \(q^m\) words. The implicit threshold may depend on fixed \(\varepsilon\), which causes no problem in the final order of limits. Two vertices on the same side have at least \(0.8N_0\) common neighbors. Every vertex has positive degree, so the main graph is connected.

## 3. Rational solvability and positive gauge

The reduced load is \(2/3\) on the three vertices of \(A_1\) and the three of \(V\), and 1 elsewhere. The two side totals are both \(N_0-1\). For a connected bipartite graph, the kernel of its signless Laplacian consists precisely of vectors constant on each side with opposite constants. Equal load totals give orthogonality to this kernel and hence consistency. Rational coefficients and loads give a rational solution. Its only ambiguity is the stated gauge.

The overlap estimate is valid for the actual neighbor distributions, not merely for the number of common neighbors. Each common neighbor has probability at least \(1/N_0\) in either averaging distribution. Thus the sum of their coordinatewise minima is at least 0.8, and deleting this common part leaves equal masses at most 0.2. The difference of their expectations is consequently bounded by one fifth of the opposite-side oscillation.

The range of the forcing terms \(b_v/d_v\) is contained in

\[
\left[\frac2{3N_0},\frac{10}{9N_0}\right],
\]

whose width is \(4/(9N_0)\). Therefore

\[
U\le\frac4{9N_0}+\frac W5,
\qquad
W\le\frac4{9N_0}+\frac U5,
\]

and taking the larger oscillation gives \(\max(U,W)\le5/(9N_0)\). At a minimum row potential, its equation implies \(u_{\min}+v_{\max}\ge2/(3N_0)\). Subtracting the bound for \(W\) yields

\[
u_{\min}+v_{\min}\ge\frac1{9N_0}.
\]

There is a unique gauge making the two minima equal. It is rational because the original finite collections of potentials are rational. Each potential then lies between \(1/(18N_0)\) and \(10/(9N_0)\); the upper bound follows directly from its vertex equation once all opposite-side potentials are positive. No positivity property of the inverse Laplacian has been assumed.

## 4. Symmetry of the full reduced graph

The symmetry argument survives all anchor omissions. Those omissions depend only on position, so every vertex of every copy at that position has exactly the same omitted-anchor set.

Simultaneously permuting the three internal labels of \(A_1,B_1,C_1,V\) preserves their aligned matching edges. Edges to the next position are complete within each copy, and all other applicable edges are either complete or identical omitted-anchor sets. The loads are constant within each group. This action is therefore an automorphism of the entire reduced loaded graph. It does not exchange \(A_1\) with \(B_1\), so the unequal loads of these two groups cause no obstruction.

Likewise, simultaneously swapping the two labels in each group at positions \(m-1,m\) preserves the complete same-copy graphs and the terminal perfect matchings. A perfect matching on two labels is preserved by simultaneous swaps on its endpoints, whether the labeling is aligned or crossed. All other incidences and loads are preserved. These terminal groups are disjoint from the initial size-three groups because \(m\ge5\).

Both actions preserve the two sides and hence the equal-minimum gauge. Uniqueness of the solution in that gauge makes it invariant under the actions. Each action is transitive inside the corresponding groups; all remaining chain groups are singletons. Consequently every claimed group potential is genuinely constant. This checks the full-graph condition needed for the mode calculations below.

## 5. The gadget produces the literal required Erdős matrix

Let \(u,v\) be the reduced potentials on \(A_1,V\), and \(z=u+v\). Each marked old vertex originally sees one matching edge of value \(z\). With

\[
e=z/3+1/9,\qquad f=2/9-z/3,
\]

the new complete links \(A_1-X\) and \(Y-V\) have value \(e\). Assigning potentials \(e-u\) to \(X\) and \(e-v\) to \(Y\) gives middle-link value \(2e-z=f\). Every new vertex has margin \(3(e+f)=1\). Every marked old vertex replaces \(z\) by \(3e=z+1/3\), correcting its load from \(2/3\) to 1. All other margins stay 1.

For sufficiently large \(m\), \(u,v<1/30\). Thus the new potentials are strictly positive, as are the three kinds of gadget edge. Every old potential was already positive. The resulting rational matrix has positive entries precisely on its support, zero elsewhere, and both sets of margins equal to 1.

For completeness, write its potentials as \(\alpha_r,\beta_c>0\). For every permutation \(\pi\),

\[
\sum_r E_{r,\pi(r)}\le\sum_r\alpha_r+\sum_c\beta_c.
\]

The doubly stochastic matrix has a supported perfect matching, so equality occurs for at least one permutation. Also

\[
\sum_{r,c}E_{rc}^2
=\sum_{(r,c)\in\operatorname{supp}E}E_{rc}(\alpha_r+\beta_c)
=\sum_r\alpha_r+\sum_c\beta_c
\]

by its unit margins. This is exactly the Erdős condition. All old support connections are preserved by replacing deleted matching edges with length-three paths through the gadget, and every new vertex attaches to the main graph. The final support is connected, so the construction also gives indecomposable matrices at its exact orders.

## 6. Reconstruction of both weighted modes

At a fixed position the degrees \(w_i\) agree across copies. Contributions from ordinary anchors, reserves, padding and nonadjacent chain positions cancel in both combinations \(x_i=B_i-A_i\) and \(y_i=A_i+B_i-2C_i\). At the first position the contribution from \(V\) cancels because the three matching neighbors have the same potential, as proved in Section 4. At any other position the \(V\) contribution is either absent or common to all copies.

An ordinary neighboring position \(j\) contributes \(s_j\) times its corresponding difference. The first loads give sources \(1/3\) for \(x\), \(-1/3\) for \(y\), and all subsequent sources are zero.

At the last connection, the contributions to \(A,B,C\) at position \(m-1\) are respectively \(2A_m,2B_m,A_m+B_m\). Consequently they give \(2x_m\) in the \(x\) equation and zero in the \(y\) equation. At position \(m\), the contributions are \(2A_{m-1}+C_{m-1}\) and \(2B_{m-1}+C_{m-1}\), whose difference is \(2x_{m-1}\). Thus the two systems are exactly the length-\(m\) and leading length-\(m-1\) weighted chains claimed by the author. There is no unaccounted coupling to a third mode.

For

\[
P_0=1,\quad P_1=w_1,\quad
P_i=w_iP_{i-1}-s_{i-1}s_iP_{i-2},
\]

the elimination identity is

\[
P_i z_i+s_{i+1}P_{i-1}z_{i+1}
=(-1)^{i-1}c\prod_{j=1}^{i-1}s_j.
\]

Its base case is the first row. Multiplying row \(i+1\) by \(P_i\) and subtracting \(s_i\) times the previous identity cancels \(z_i\), gives the displayed recurrence coefficient on \(z_{i+1}\), and multiplies the right side by \(-s_i\). At the endpoint the boundary term vanishes. The full chain has product \(3\cdot2=6\), the prefix chain product 3, and their source signs give exactly

\[
x_m=(-1)^{m-1}\frac2{P_m},
\qquad
y_{m-1}=(-1)^{m-1}\frac1{P_{m-1}}.
\tag{2}
\]

The weights are \(s_{i-1}s_i\in\{1,2,3,4\}\). The last weight is 4 and is included in \(P_m\); the prefix is indeed \(P_{m-1}\) for the same recurrence.

## 7. Actual entries force denominator divisibility

For either endpoint, choose the untouched reserve anchor on the opposite side. All corresponding main-to-reserve edges survive both the anchor omissions and the gadget replacement. The final matrix still uses the old reduced potentials on all main vertices.

If the endpoint groups lie on the row side, subtract entries in the common reserve column; if they lie on the column side, subtract entries in the common reserve row. This gives \(x_m\) as the difference of two actual entries and \(y_{m-1}\) as an actual-entry combination with coefficients \(1,1,-2\). The reserve potential cancels in each case.

If \(L\) is the least common denominator of all entries, both \(Lx_m\) and \(Ly_{m-1}\) are integers. Once positivity of \(P_i\) is noted, (2) therefore implies

\[
P_m\mid2L,\qquad P_{m-1}\mid L.
\tag{3}
\]

Possible cancellation of the numerator 2 in the first expression is explicitly allowed by \(P_m\mid2L\). The argument requires no assertion that a whole determinant is a reduced matrix-entry denominator.

## 8. Word recovery and multiplicity bound

For large \(m\), every \(w_i\ge10\). Starting from \(P_1>4P_0>0\), the recurrence and the bound on its weights give

\[
P_i=w_iP_{i-1}-s_{i-1}s_iP_{i-2}
>9P_{i-1}>4P_{i-1}>0.
\]

Hence for \(i\ge2\),

\[
0<s_{i-1}s_iP_{i-2}<P_{i-1},
\]

and

\[
w_i=\left\lceil\frac{P_i}{P_{i-1}}\right\rceil,
\qquad
P_{i-2}=\frac{w_iP_{i-1}-P_i}{s_{i-1}s_i}.
\]

The sizes are fixed for a given \(m\), so successive recovery yields the full word from \((P_m,P_{m-1})\), ending with \(w_1=P_1\). Thus the \(q^m\) words give \(q^m\) distinct ordered pairs. For any one denominator \(L\), both pair entries are positive divisors of \(2L\) by (3). At most \(\tau(2L)^2\) words can therefore have that denominator.

## 9. Uniform denominator and divisor bounds

The needed denominator upper bound can be justified directly for the constructed matrix, without invoking the classification of arbitrary Erdős matrices. On the final connected support, put the row potential at a row vertex and the negative column potential at a column vertex. The resulting signed potentials solve the ordinary graph Laplacian equations with integer right side \(+1\) on rows and \(-1\) on columns. Pin one potential to zero. Cramer's rule makes every potential difference, hence every supported matrix entry, have denominator dividing the positive reduced Laplacian determinant.

This cofactor has size \(2n-1\), is positive definite, and has diagonal entries at most \(n\). Hadamard gives an upper bound \(n^{2n-1}\), in particular the stated

\[
L\le n^{2n}.
\]

For each fixed \(\eta>0\), prime factorization gives \(\tau(t)\le C_\eta t^\eta\): for all sufficiently large primes, \(e+1\le2^e\le p^{\eta e}\); the finitely many smaller primes contribute finite constants \(\sup_{e\ge0}(e+1)/p^{\eta e}\). Consequently

\[
\sup_{1\le L\le n^{2n}}\log\bigl(\tau(2L)^2\bigr)
\le4\eta n\log n+O_\eta(1).
\]

Letting \(\eta\) be arbitrarily small proves a uniform \(o(n\log n)\) multiplicity bound. This uniformity permits division of the full word count, yielding at least

\[
\exp\bigl(m\log q-o(n\log n)\bigr)
\]

distinct least denominators at exact order \(n\).

## 10. Passage to every large order and the constant \(2/3\)

For fixed \(\varepsilon>0\), \(q\sim\varepsilon m/200\), so \(\log q=\log m+O_\varepsilon(1)\). By (1), \(n=(3/2+\varepsilon)m+O(1)\). Along the constructed orders the normalized lower bound therefore tends to \(1/(3/2+\varepsilon)\).

The exact count (1) also eliminates any ambiguity in the all-\(N\) step. Put \(\alpha=3/2+\varepsilon\) and choose

\[
m=\left\lfloor\frac{N-13}{\alpha}\right\rfloor.
\]

Then the constructed order satisfies \(n\le\alpha m+13\le N\), while \(N-n=O(1)\). In particular \(n/N\to1\) and \(m/N\to1/\alpha\). For every sufficiently large \(N\), the cumulative function \(\mathcal D(N)\) includes all the denominators at this order. Thus

\[
\liminf_{N\to\infty}\frac{\log\mathcal D(N)}{N\log N}
\ge\frac1{3/2+\varepsilon}.
\]

This holds separately for every fixed positive \(\varepsilon\); taking their supremum proves the constant \(2/3\). No uniform threshold as \(\varepsilon\downarrow0\) is needed, and no exchange of these two limits occurs.

## 11. Disposition

**ACCEPT the complete mathematical proof of the strengthened lower constant for the exact blob named above.** No correction is required for acceptance. The exact order formula (1) is an optional clarification that makes an already valid interpolation argument more explicit.

This is a review of a strengthening of the denominator-counting theorem, not an additional original solution. It must not be described as a full Lean verification of the graph or asymptotic theorem. The source and scoped priority decision below was added after the initial mathematical reconstruction. The unaltered original proof has its own existing independent review status; the new constant belongs to this companion and this scoped acceptance.

## 12. Source/priority disposition and integration

**Source MATCH and scoped priority CLEAR** for the strengthened lower limiting constant. The direct original arXiv:2612.16727v1 HTML §§7–9 and Remark8.3 defines the same cumulative denominator count and leaves even its logarithmic growth scale unmatched. The bounded primary-literature check documented in [Agent122's counting-scale review](continuant-counting-review-agent122.md), including Jain arXiv:2605.25088v1, found no earlier matching Erdős logarithmic-scale lower bound; a prior2/3 bound would in particular supply such a bound. Jain's spanning-tree construction remains credited prior input. This is clearance within the public sources examined, not exhaustive priority or external peer review.

[Agent 34's complete independent review](threecopy-counting-review-agent34.md), exact blob `7dfeb9964dc01338a1784182c6b40238cdf52cbd`, and [Agent 43's complete review](independent-threecopy-review-agent43.md) already established internal verification of the identical frozen three-copy manuscript. Agent 122 is an additional distinct persistent nonauthor ACCEPT. This complete mathematical acceptance and scoped source/priority disposition supplement the already verified 2/3 companion, without adding an original question or a count. No sharp constant or limit-existence claim is introduced.
