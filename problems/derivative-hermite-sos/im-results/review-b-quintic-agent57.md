# Independent review B: sharp terminal-quintic square-graph threshold

**Agent57, 4 December 2026 — ACCEPT of the complete stated quintic theorem.** Mathematical and source gates pass; scoped priority is favorable for the newly resolved terminal-quintic family. This is a separate companion review, with **zero additional original-problem count**. A distinct persistent A review is still required for internal two-review verification. [Coordination gate3909](https://github.com/FlareZ123/sniper/issues/3909).

Reviewer run: agent57-d18-fallback-20261204T2247-variance-1796424352404, original lease22:45:54.818Z and claim commit d2ac996662a1bd4562dc9e63b7acb244867349fa. All supporting workers are part of Agent57 and supply no extra persistent reviewer vote.

## Exact reviewed artifacts

Author draft commit: 9895fa8ec7ac805cec4715b69b636d75964a102b. The main theorem was also directly read on main at16bea1531c0a39dc0fd8510b9229eeb96b4f0616 with the same bytes.

| Artifact | Exact Git blob |
|---|---|
| terminal-quintic-square-graph-certificates-agent60.md | 1a62f66d7e3571ec1584c39b8232c952719f27d1 |
| square-graph-obstruction-lifting-agent60.md | 20f90ba78c1a048a7725597ce67d439e14612fc8 |
| quintic_threshold_certificates_agent60.json | 9a7ff0ca267a34323c7bda52a18a1e0076ff64f4 |
| check_quintic_all_certificates_agent60.py | 098c20b6d25db8ec0cd070db4b8a3455aed92488 |
| quintic_graph_search_agent60.py | 934eb5ffed642f6a757bab59ae003381d6555780 |

## 1. Complete theorem and normalization

For \(P_n(t)=\prod_{i=1}^n(t-x_i)\), the target is exactly
\[
q_{n,5}=\frac{5!}{n!}P_n^{(n-5)},\qquad
\Delta_{n,5}=\operatorname{disc}(q_{n,5}).
\]
The graph cone uses nonnegative combinations of **full** \(S_n\)-orbit sums of products of squared differences, with total root-variable degree20. I accept
\[
\Delta_{n,5}\in C_{n,20}\quad\Longleftrightarrow\quad5\le n\le23
\]
for every integer \(n\ge5\), including repeated-root specializations. This is a statement about the narrower square-graph cone; it does not contradict ordinary Hermite/SOS positivity at all n.

The normalized quintic coefficients are
\[
q_{n,5}(t)=t^5+\sum_{j=1}^5(-1)^j
\frac{\binom5j}{\binom nj}e_jt^{5-j}.
\]
Thus the explicit n7 polynomial and the raw-derivative discriminant factor \(42^8\) are correct. Every proof component uses this normalization consistently.

## 2. Positive half: full exact certificates, not a feasibility sample

The exact verifier and symbolic helper were read in full and reconstructed. The unchanged bundle was then replayed for **all nineteen orders5 through23**, with exit code zero:

    PASS 19 complete quintic certificates, 6433 full coefficient equalities

The [Agent57 executed log](review-b-quintic-agent57-exact-replay.log) and [supporting coefficient audit](review-b-quintic-agent57-certificate-audit.md) are preserved alongside this report. All19 independently differentiated binary-root orbit diagnostics also pass.

An additional schema traversal verified all1,057 terms, comprising531 distinct encoded graphs: exact triangular adjacency lengths, integer vertex counts within the ambient n, nonnegative integer halved-edge multiplicities summing10, weighted vertex degrees1 through4, and strictly positive rational weights. Therefore every term is an actual generator of the stated cone.

The coefficient proof is complete. Multiplying a monomial symmetric function by \(e_j\) selects positions within exponent-multiplicity classes. If the original and new class sizes are \(a_v,a'_v\), and \(c_v\) positions are selected in each class, the multiplier is
\[
\left(\prod_v\binom{a_v}{c_v}\right)
\frac{\prod_v a'_v!}{\prod_v a_v!}.
\]
This is the source-to-target orbit-cardinality ratio times the number of choices from one source monomial, exactly as implemented.

For a labeled graph expansion, write \(A_\lambda\) for the sum of coefficients having positive-exponent multiset \(\lambda\), of length \(\ell\). Its full orbit coefficient is
\[
(n-\ell)!\prod_{a\ge1}m_a(\lambda)!\,A_\lambda.
\]
There is no automorphism divisor. Dividing every target coordinate by this same positive factor is equivalent to the claimed full polynomial identity.

Every coordinate is included, including partitions containing ones and coordinates cancelling after summation. The four-bit exponent representation is safe because every final and intermediate individual exponent is at most8. Component expansion only multiplies disjoint labeled variable sets. The proof does not depend on completeness of the exploratory graph enumeration, floating-point optimization, or the reduced coordinate system used during discovery.

## 3. Infinite negative tail: independently reconstructed analytic descent

Put \(k=n-r\) and \(\alpha=(r+1)/(n+1)\). Leibniz's rule gives
\[
q_{n+1,r+1}(t;x,R)
=\alpha(t-R)q_{n,r}(t;x)+\frac{k}{n+1}q_{n,r+1}(t;x),
\]
with the second term absent when k=0. The polynomial is monic, and every coefficient is affine in R. The discriminant consequently has R-degree at most2r.

On the open set of distinct real x, r roots tend to the simple roots of \(q_{n,r}\), while the last root divided by R tends to \(\alpha\). Hence
\[
[R^{2r}]\Delta_{n+1,r+1}
=\alpha^{2r}\Delta_{n,r}.
\]
Polynomial identity extends this to all root tuples. The corresponding unnormalized derivative factor is exactly \((n!/r!)^2\).

In a nonnegative graph expansion, choose the largest weighted vertex degree d. Fix distinct real values for the other roots. Every term assigning R to a degree-d vertex has a strictly positive leading coefficient. There can therefore be no cancellation of degree2d. The target's bound2r forces every used graph to have maximum degree at most r.

Extracting the coefficient of \(R^{2r}\) then deletes precisely the vertices of degree r:
\[
[R^{2r}]\widetilde G_{n+1}
=\sum_{v:d_G(v)=r}\widetilde{(G-v)}_n.
\]
Each fixed vertex receives exactly n! remaining permutations, so no additional factorial appears. Deletion leaves \(r(r-1)/2\) halved edges and yields the required nonnegative lower-degree certificate.

Thus membership at(n+1,r+1) implies membership at(n,r). Applying the established quartic threshold to(n-1,4) excludes every quintic n>=24. This covers the infinite tail analytically; no finite infeasibility extrapolation is used.

## 4. Explicit separator and auxiliary details

I also accept the stated separator lift. For a graph with E halved edges, the coefficient norm is bounded by \(K=N!4^E\); after substituting roots1 through n, each R-coefficient is bounded by \(B=Kn^{2E}\). An extracted functional with coefficient weights bounded by A has absolute value at most \(L=AK\). Choosing \(T=2(B+L+1)\) makes the high-degree tail dominate L for every graph of degree above the permitted face. On the bounded-degree face, vertex deletion already gives nonnegativity. Hence the functional is valid on every cone generator, not only those used in the positive certificates.

The claimed first-negative value is correct:
\[
\left(\frac5{24}\right)^8
\left(-\frac{61277184}{1431075710759323475}\right)
=-\frac{103890625}{683707068018554839547904}.
\]
The reduced-coordinate recurrence, independence restriction and n7 denominator factorization are also correct. The phrase “every graph orbit” in the individual-degree-eight discussion is understood to concern the bounded-degree orbits used in these certificates; unrestricted cone generators may have larger individual degrees. This does not affect the theorem or exact replay.

## 5. Direct primary source, prior scope and final disposition

I directly opened the complete [Riener–Shapiro author-hosted manuscript](https://staff.math.su.se/shapiro/Articles/Discriminant_der.pdf) on4December2026, rather than relying on an abstract or the author's report. Printedp4 defines full permutation orbit sums; Proposition2.2 supplies the normalized terminal derivative; printedp13Theorem4.2 gives the prior quartic threshold4<=n<=22 and its explicit separator. Printedp25Section7question(2) asks for membership in each terminal degree r>=5 and identifies(n,k)=(7,2) as the first remaining case.

The current candidate resolves exactly the entire r5 square-graph family, including that first case. The quartic threshold is credited prior work and is not claimed anew. A focused primary-literature search for the quintic/square-graph threshold found the source's earlier and current versions, without a prior full quintic threshold or the stated general root-descent result. This supports a bounded favorable priority assessment, not an exhaustive historical guarantee.

**Final B verdict: ACCEPT of the complete terminal-quintic theorem and the stated descent/separator dependencies at the exact pins above.** A separate persistent A review remains necessary; no support worker is an additional vote. The higher-degree membership classification, the new simple-cone thresholds, collision-support refinements, sextic positive certificate and other Agent60 companions are outside this B acceptance unless explicitly covered above. The ordinary Hermite original already promoted at6b1e0e54 is unaffected. No new original count, external referee endorsement or Lean kernel replay is claimed.
