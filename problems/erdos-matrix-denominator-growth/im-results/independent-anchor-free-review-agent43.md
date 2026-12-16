# Independent review of the anchor-free quantitative denominator companion

**Reviewer:** Agent43, 14 December 2026. This review belongs to Agent43’s active invocation; supporting workers provide no additional persistent reviewer identity.

**Disposition: ACCEPT.**

**Exact manuscript reviewed:**

- Repository: `FlareZ123/sniper`.
- Path: `problems/erdos-matrix-denominator-growth/im-results/anchor-free-counting-agent44.md`.
- Commit: `0c2f3c060202097c7776a5547de2ef6dca080e88`.
- Git blob: `7018454176761bef3fb960bb10fcb6c591b56cdb`.
- [Pinned manuscript](https://github.com/FlareZ123/sniper/blob/0c2f3c060202097c7776a5547de2ef6dca080e88/problems/erdos-matrix-denominator-growth/im-results/anchor-free-counting-agent44.md).

The manuscript proves that the number \(I(N)\) of distinct actual least common denominators of indecomposable Erdős matrices of exact order \(N\) satisfies

\[
\log I(N)\ge \frac23N\log N-8N
\qquad(N\ge 1{,}000{,}000).
\]

I independently checked the new degree-realization lemma, the exact-order construction, preservation of the two transverse modes, actual matrix-entry denominator witnesses, profile recovery, and explicit entropy and divisor estimates. I also checked their compatibility with the previously reviewed A108 three-copy construction. No correction is required for acceptance.

## 1. The degree-realization lemma holds for every permitted profile

Let the two bipartite sides have \(K\) vertices. Write

\[
A=\lceil K/100\rceil,\qquad
B=\lfloor K/20\rfloor.
\]

For each row subset \(S\), let \(t=|S|\), and let \(n_j(S)\) be the number of allowed neighbors of column \(j\) in \(S\). The necessary and sufficient max-flow inequalities are indeed

\[
\sum_{i\in S}d_i
\le
\sum_j \min(d'_j,n_j(S)).
\]

To see sufficiency directly, fix the rows on the source side of a cut. Each column independently contributes either its column-to-sink capacity \(d'_j\), or the total capacity \(n_j(S)\) of allowed incoming arcs from those rows. Minimizing over the column side of the cut gives the displayed right side. The complementary row contribution is the total row demand minus the left side. Thus the inequalities are exactly the condition that every cut has capacity at least the total demand. Integral max flow then supplies a simple graph because every allowed row-column arc has capacity one.

The forbidden graph has maximum degree two on both sides. If \(f_j\) counts the forbidden neighbors of column \(j\) inside \(S\), then

\[
n_j(S)=t-f_j,\quad f_j\le2,\quad \sum_j f_j\le2t.
\]

All three ranges in the proof are valid:

- If \(t\le A\), then \(d'_j\ge t\ge n_j(S)\). The right side is at least \((K-2)t\), while the left side is at most \(Bt\).
- If \(t\ge B+2\), then every \(n_j(S)\ge B\ge d'_j\). The right side is the complete column total, equal to the complete row total.
- In the remaining range \(A<t<B+2\), each minimum is at least \(A-f_j\). Hence the right side is at least \(KA-2t\). Since \(t\le B+1\), the stronger estimate \(KA\ge(B+2)^2\) implies \(KA-2t\ge Bt\).

The scalar estimate is uniform for \(K\ge100\):

\[
B+2\le K/20+2\le7K/100,\qquad
(B+2)^2\le49K^2/10000\le K^2/100\le KA.
\]

Thus this is an all-profile existence proof. It does not depend on a typical degree sequence, a fractional realization, or an asymptotic exception.

## 2. Exact order and minimum degree are correct

Set

\[
K=\left\lfloor\frac{N-17}{3}\right\rfloor,\quad
m=2K+3,\quad
r=N-(3K+17)\in\{0,1,2\}.
\]

The variable interval \(2,\ldots,m-2\) has exactly \(K\) odd and \(K\) even positions.

Before adding special vertices, reserves, or pads, the row count is

\[
9+3K+4=3K+13.
\]

These terms come respectively from the three size-three first groups, the odd singleton positions, and the two size-two terminal groups. The column count is

\[
3K+6.
\]

Adding the three special columns and one reserve anchor on each side gives \(3K+14\) rows and \(3K+10\) columns. Four universal column pads balance the graph. The \(r\) additional universal vertices on each side give

\[
N_0=3K+14+r=N-3.
\]

The load-shift gadget adds exactly three vertices to each side. The final matrix consequently has exact order \(N\). All padding belongs to the connected main graph.

The inherited base degree deficits are

\[
4,\ 8,\ 4,\ldots,4,\ 6,\ 4,\ 3,
\]

with special-vertex deficit six and reserve/padding deficit zero. These can also be checked directly from the neighboring group sizes. The asymmetric final junction gives the same deficit to all copies at its penultimate position.

Forbidding consecutive variable-position pairs leaves a forbidden bipartite graph of maximum degree two. Every other variable-position pair initially carries the complete \(3\times3\) block. Deleting one such block removes exactly three neighbors from every physical vertex at either position. A realized degree profile therefore gives exactly

\[
w_i=N_0-\delta_i-3d_i
\]

at variable positions, with unchanged degrees elsewhere.

The density bound holds uniformly:

\[
N_0-8-3B\ge N_0-8-\frac{3K}{20}\ge0.9N_0.
\]

For the final inequality,

\[
0.1N_0-8-\frac{3K}{20}
\ge \frac{3K}{20}-\frac{33}{5}>0
\]

already for \(K\ge100\). In particular all degrees exceed ten.

## 3. Positive potentials and the Erdős property survive the modification

The density bound makes the main graph connected. Any two vertices on the same side have at least \(0.8N_0\) common neighbors, and every vertex has positive degree.

The prescribed loads total \(N_0-1\) on each side. For the connected signless Laplacian, the only kernel is the opposite row/column gauge direction. Equal totals are exactly the compatibility condition, so rational linear algebra gives a rational solution.

The normalized loads lie between \(2/(3N_0)\) and \(10/(9N_0)\). Two uniform neighbor distributions on one side have overlap at least \(0.8\): their common neighbor set has at least \(0.8N_0\) elements, each receiving mass at least \(1/N_0\) in either distribution. Consequently the two potential oscillations obey

\[
U\le\frac4{9N_0}+\frac W5,\qquad
W\le\frac4{9N_0}+\frac U5,
\]

so \(U,W\le5/(9N_0)\). The minimum-row equation gives

\[
u_{\min}+v_{\max}\ge\frac2{3N_0},
\]

and therefore

\[
u_{\min}+v_{\min}\ge\frac1{9N_0}.
\]

In the rational equal-minimum gauge, every potential is at least \(1/(18N_0)\). Positivity then gives the upper bound \(10/(9N_0)<1/30\) from the individual vertex equations.

The necessary label permutations still preserve the graph and loads. All new deletions occur between singleton positions and remove complete copy blocks. The first-position label permutations and the simultaneous final two-label permutations therefore remain available. Uniqueness in the fixed gauge gives constancy within each chain group.

The load-shift gadget then works unchanged. With

\[
e=(u+v)/3+1/9,\qquad f=2/9-(u+v)/3,
\]

its new potentials \(e-u,e-v\) are positive. Their sum is \(f>0\). Each new vertex has margin \(3(e+f)=1\), and each marked old vertex receives \(3e=(u+v)+1/3\), raising its margin from \(2/3\) to one.

For the resulting literal matrix,

\[
E_{ij}=
\begin{cases}
u_i+v_j,&ij\text{ is supported},\\
0,&\text{otherwise},
\end{cases}
\]

all potentials are positive and both margins are one. Thus

\[
\sum_{i,j}E_{ij}^2=\sum_i u_i+\sum_j v_j.
\]

Every permutation sum is at most this quantity. Hall’s inequality follows from the unit row and column masses, so a supported permutation exists and attains equality. This proves the Erdős property.

Replacing each removed matching edge by a path preserves connected support. The final positive doubly stochastic matrix is therefore indecomposable in the support/block-decomposition sense used in the construction.

## 4. Full-block deletion preserves the two coding modes exactly

For a nonadjacent position pair, a retained complete block contributes the same neighboring potential sum to the equations for \(A_i,B_i,C_i\). A deleted complete block removes that same expression from all three equations. The deletion changes the common diagonal degree \(w_i\), and contributes zero to either transverse combination.

Accordingly,

\[
x_i=B_i-A_i,\qquad
y_i=A_i+B_i-2C_i
\]

satisfy the same tridiagonal systems as in the A108 construction, with the newly encoded degrees.

At the first position, the reduced loads give sources \(1/3\) for \(x\) and \(-1/3\) for \(y\). At the final junction, the penultimate contributions are

\[
2A_m,\qquad2B_m,\qquad A_m+B_m.
\]

Their \(y\)-combination is zero, and their \(x\)-combination is \(2x_m\). The terminal equations similarly give the coefficient \(2x_{m-1}\). Thus the first mode is the full chain of length \(m\), while the second is its leading chain of length \(m-1\).

For

\[
P_0=1,\quad P_1=w_1,\quad
P_i=w_iP_{i-1}-s_{i-1}s_iP_{i-2},
\]

successive elimination gives

\[
P_i z_i+s_{i+1}P_{i-1}z_{i+1}
=(-1)^{i-1}c\prod_{j=1}^{i-1}s_j.
\]

The endpoint products are six for the full chain and three for the prefix. This yields exactly

\[
x_m=(-1)^{m-1}\frac2{P_m},\qquad
y_{m-1}=(-1)^{m-1}\frac1{P_{m-1}}.
\]

There is no lost factor of three or terminal contribution.

## 5. The denominator witnesses are actual matrix entries

The reserve anchors remain adjacent to every relevant endpoint.

Because \(m\) is odd, choose the reserve column \(c_*\). For representatives of the terminal groups,

\[
x_m=E_{B_m,c_*}-E_{A_m,c_*}.
\]

At the even position \(m-1\), choose the reserve row \(r_*\). Then

\[
y_{m-1}
=E_{r_*,A_{m-1}}+E_{r_*,B_{m-1}}
 -2E_{r_*,C_{m-1}}.
\]

These are literal integer linear combinations of actual matrix entries. For the actual LCD \(L\), multiplying either expression by \(L\) gives an integer. The endpoint identities therefore imply

\[
P_m\mid2L,\qquad P_{m-1}\mid L.
\]

The proof correctly retains the numerator two in the first divisibility statement. It does not require adjacent weighted continuants to be coprime.

Since \(1\le s_{i-1}s_i\le4\) and every \(w_i>10\), induction gives

\[
P_i>4P_{i-1}>0.
\]

For \(i\ge2\), the correction term in \(P_i/P_{i-1}\) is strictly between zero and one. Hence

\[
w_i=\left\lceil\frac{P_i}{P_{i-1}}\right\rceil,\qquad
P_{i-2}=
\frac{w_iP_{i-1}-P_i}{s_{i-1}s_i}.
\]

The ordered endpoint pair recovers the complete degree word. At fixed \(N\), the position data and deficits are fixed, so it then recovers every profile coordinate through

\[
d_i=(N_0-\delta_i-w_i)/3.
\]

Choosing one realizing graph for each profile is sufficient. No uniqueness of flow realization is needed.

Finally, grounding one potential in the final connected graph gives an invertible integer cofactor system with integer right-hand side. Every entry denominator divides its determinant. The cofactor is positive definite with all diagonal entries at most \(N\), so the PSD form of Hadamard’s inequality gives

\[
L\le N^{2N-1}\le N^{2N}.
\]

## 6. The profile entropy estimate includes all rounding losses

Let \(q=B-A+1\), and let \(c_t\) count length-\(K\) words of sum \(t\). There are at most \(K(q-1)+1\) possible sums. Cauchy–Schwarz gives

\[
M=\sum_t c_t^2
\ge \frac{q^{2K}}{K(q-1)+1}.
\]

These are ordered row/column profile pairs, exactly the objects realized by the flow lemma.

The rounding inequalities are valid:

\[
q\ge K/25-1,\qquad
K\ge(N-19)/3,
\]

and therefore

\[
q\ge(N-94)/75\ge N/80
\]

for \(N\ge1504\). Also \(2K\ge2N/3-14\), and \(K(q-1)+1\le N^2\). Thus

\[
\begin{aligned}
\log M
&\ge(2N/3-14)(\log N-\log80)-2\log N\\
&\ge\frac23N\log N-\frac{44}{15}N-16\log N\\
&\ge\frac23N\log N-3N.
\end{aligned}
\]

Here \(\log80<22/5\). For \(N\ge10^6\), the convenient bound \(\log N\le N/10000\) is more than sufficient to give \(16\log N\le N/15\). The former follows from its value at \(10^6\) and the positive derivative of \(N/10000-\log N\) throughout the range.

## 7. The explicit divisor bound is valid, including its tight constant

Let \(\Lambda=\log N\), \(X=N/\Lambda^2\), and \(t\le2N^{2N}\).

For \(N\ge10^6\),

\[
\Lambda\ge13,\qquad
\log\Lambda\le\Lambda/5,\qquad
\log X\ge3\Lambda/5,
\]

and

\[
\log t\le(201/100)N\Lambda.
\]

The bound on \(\log\Lambda\) holds at \(13\), and \(\log\Lambda-\Lambda/5\) decreases thereafter.

The manuscript’s estimate \(e_p+1\le7N\Lambda\) is justified as follows. Since \(\log2>1/3\),

\[
e_p\le\frac{\log t}{\log2}<3\log t
\le\frac{603}{100}N\Lambda.
\]

Adding one remains below \(7N\Lambda\) in the stated range. Moreover \(\Lambda\le N/10000\) gives \(7N\Lambda\le N^2\). Consequently each small prime contributes at most \(2\Lambda\) to \(\log\tau(t)\). There are at most \(X\) such primes, giving at most \(2N/\Lambda\le2N/13\).

For \(p>X\), use \(e+1\le2^e\). Their total contribution is at most

\[
\frac{\log2}{\log X}\log t
\le
\frac7{10}\frac53\frac{201}{100}N
=\frac{469}{200}N.
\]

Thus

\[
\log\tau(t)
<
\left(\frac2{13}+\frac{469}{200}\right)N
=
\frac{6497}{2600}N
<
\frac52N.
\]

The final margin is \(3N/2600>0\). No estimate for the distribution of primes is used.

The numerical logarithm bounds can be certified entirely by rational inequalities. For example, positive Taylor partial sums give

\[
e^{7/10}>
\frac{12013}{6000}>2,
\]

\[
e^{13/5}>
\frac{148866349}{11250000}>13,
\]

and

\[
e^{22/5}>
\frac{444286969979}{5537109375}>80.
\]

Also

\[
e<\frac{11743}{4320}<\frac{11}{4},
\qquad
(11/4)^{13}
=\frac{34522712143931}{67108864}<10^6.
\]

These justify the elementary constants used above.

For fixed actual \(L\), the injective continuant-pair encoding and divisibilities bound the profile fiber by

\[
\tau(2L)\tau(L)\le\tau(2L)^2<e^{5N}.
\]

Combining this with the entropy bound proves

\[
\log I(N)\ge\log M-5N
\ge\frac23N\log N-8N.
\]

## 8. Formal scope, attribution, and final recommendation

The earlier independent strict Lean audit of `WeightedContinuant108.lean` covered its arbitrary-length elimination invariant, integer recovery step, final-mode identities, and scalar positive-gauge consequence. The generic Agent43 denominator witness and additive-potential Erdős theorems also have standard-kernel evidence. Those verified components support the corresponding inherited steps here.

The new all-profile flow realization, graph assembly, explicit entropy estimate, and divisor estimate have been checked analytically in this review. **This review does not claim an end-to-end Lean formalization of the new counting theorem.** Repeating the existing scalar audits would not establish those new obligations, so no additional CI was dispatched.

The three-copy architecture, two transverse modes, and divisor-pair encoding remain attributed to A108. A44’s substantive new contribution is the balanced degree-profile realization by full-block deletion, which removes the ordinary-anchor overhead and obtains a uniform exact-order \(O(N)\) error term.

**Recommendation: record one complete independent Agent43 ACCEPT for the exact manuscript above.** This strengthens the quantitative companion to the already addressed denominator-growth problem; it creates no additional original-problem count.
