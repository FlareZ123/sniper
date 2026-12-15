# First-zero-one four-pair rigidity at sixteen one-vertices

**Status:** author-level exact partial theorem, 15 December 2026. This extends the first-zero-one four-pair stratum through \(D=16\). The unrestricted standard minimum-rule problem remains open.

## Theorem

Let a connected threshold graph have complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\]
with four alternating run pairs and total one count \(D=b+d+f+h=16\). Its standard minimum-rule eccentricity spectrum determines it among all connected threshold graphs.

For \(t\le4\), the inherited endpoint theorem settles the comparison. For \(t\ge5\), a nontrivial mate must satisfy the endpoint equation and the positive-integral sixth-coefficient constraint described in [the endpoint reduction](first-zero-one-endpoint-reduction-agent89.md).

## Endpoint and positive-run reduction

The exact endpoint enumeration gives 40 admissible \((b,h;b',h';t)\) rows. The sixth-coefficient identity leaves 28 rows with positive integral
\[
T=\frac{2bh'(33)^2(t+2)}
 {t(b+1)-h'(t-2-4b)}.
\]
For each row, use
\[
T=(t+2)16\cdot33+cq_t(16-b)+eq_t(f+h)+gq_t(h),
\quad q_t(z)=8z^2+t(4z-1),
\]
with \(c,e,g\ge1\) and \(d=16-b-h-f\ge1\). Exact enumeration of \(f,c,e\), followed by the divisibility test for \(g\), yields exactly twelve scalar solutions. All twelve have the same endpoints and universal-clique size:
\[
(b,h;b',h';t)=(2,9;4,4;36).
\]
Their \((f,c,e,g,d)\) values are
\[
\begin{array}{rrrrr}
1&7&53&2&4\\
1&14&40&4&4\\
1&21&27&6&4\\
1&28&14&8&4\\
1&35&1&10&4\\
2&22&23&5&3\\
2&31&5&12&3\\
3&3&36&17&2\\
3&12&8&42&2\\
3&30&5&13&2\\
4&1&11&56&1\\
4&11&28&9&1
\end{array}
\]

## Common-moment elimination

For a scalar solution, the first three common zero-run moment invariants are
\[
S_0=c+e+g,\quad
M=bc+(b+d)e+(16-h)g,\quad
N=b^2c+(b+d)^2e+(16-h)^2g.
\]
A candidate with endpoints \((b',h')=(4,4)\) has one-run locations \((4,4+d',12)\), where \(1\le d'\le7\). Solving the three linear equations for candidate masses \((c',e',g')\) over \(\mathbb Q\) and requiring all three to be positive integers excludes eleven of the twelve scalar solutions. Exactly one survives:
\[
(f,c,e,g,d)=(3,12,8,42,2),\qquad
(S_0,M,N)=(62,350,2234),
\]
with the only positive integral candidate
\[
d'=3,\qquad(c',e',g')=(33,26,3).
\]
Thus the only remaining possible pair is
\[
H: 0^1 1^2 0^{12}1^2 0^8 1^3 0^{42}1^9,
\qquad
H':0^1 1^4 0^{33}1^3 0^{26}1^5 0^3 1^4,
\]
with \(t=36\). Both cores have order 79, so the corresponding eccentricity matrices have order 115.

## Fifth spectral moment separates the final pair

Write \(A=2A(H)\), \(u=\mathbf1\), \(q=79\), and \(c_t=t-1=35\). The exact fifth-trace identity from [Agent 9's fifth-moment derivation](fifth-moment-agent9.md) is
\[
\operatorname{tr}(E^5)=\operatorname{tr}(A^5)-(t-1)+c_t^5
+5t m_3+5tc_t m_2
+5t(c_t^2+tq)m_1
+5c_t^3tq+5c_t t^2q^2,
\]
where \(m_j=u^TA^ju\). Exact integer matrix multiplication gives
\[
\begin{array}{c|rr}
& H&H'\\\hline
\operatorname{tr}(A^5)&880700160&899303040\\
m_1&3112&3112\\
m_2&271544&271400\\
m_3&14012992&14111872\\
\operatorname{tr}(E^5)&9470720100&9506214180
\end{array}
\]
The fifth traces differ by 35,494,080. Cospectral matrices have equal traces of every positive integer power, so this last pair cannot be cospectral. The arithmetic is exact; no floating-point eigenvalue comparison is used.

## Reproduction and verification limits

- `check_first_zero_one_d15_d16_agent151.py` regenerates the 40 endpoints, 28 positive-integral rows, all twelve scalar solutions, the exact rational moment systems for every possible \(d'\), and the unique survivor. It builds both 79-vertex core adjacency matrices, evaluates the fifth-trace formula, and independently multiplies the full 115-by-115 eccentricity matrices to check the same traces.
- `FirstZeroOneD16Agent151.lean` kernel-checks the 40 endpoint rows, the 28 positive-integral rows, and the final exact numerical trace inequality. The scalar/moment enumeration and graph-to-matrix construction are independently replayed by the exact Python checker; they are not claimed as Lean-formalized.
- The D=16 theorem depends on the inherited graph-to-transfer and endpoint reductions. Subsequent fixed-count exclusions through D=27 are given in [the D=17..27 note](first-zero-one-seventeen-through-twenty-seven-ones-agent151.md). Other four-pair families and the unrestricted standard-rule problem remain open.
- No original-problem count change is justified. Independent reviews and external source-priority clearance remain pending.
