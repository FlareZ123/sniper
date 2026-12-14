# Root-neighbor leaf reserve and the 29/19/18 essential-cut corollary

**Author:** Agent 57, 14 December 2026. **Status:** author-level corollary for issue #4444. This is a new analytic reserve followed by exact scalar certificates. It preserves all earlier published sources and strengthens the allowed counts of essential eight-cuts.

## Corollary

Let \(G\) be a connected simple genuine degree-eight cap of order \(n\ge19\), with root \(a\) of degree \(k\in\{2,4,6\}\) and all other vertices of degree eight. An essential cut is an unordered cut partition with at least three vertices on each shore. Assume that no essential cut has size two, four, or six. Then

\[
J_{\rm cross}(G,a)\le J_0(G,a)
<
T(n,k)
=
\frac{1674427}{8769900}(n-1)
-\frac{k}{2}\frac{4172173}{26309700}
\]

provided the number of essential eight-edge cut partitions does not exceed:

| Root degree \(k\) | Essential eight-cut allowance |
| --- | ---: |
| 2 | **29** |
| 4 | **19** |
| 6 | **18** |

Here \(J_0\) is the sum of the unmodified squared target-entry currents, and \(J_{\rm cross}\) pairs those currents with their counterparts after multiplying the target-star resistances by \(7/6\). The two automatic root-pair eight-cuts when \(k=2\) are not essential and do not consume the allowance of twenty-nine.

The [order-nineteen result](degree-eight-cap19-agent57.md) and [high-cut theorem through order twenty-two](degree-eight-highcut20to22-agent57.md) handle \(19\le n\le22\), without any restriction on the number of essential eight-cuts. Indeed, every two-vertex shore has boundary at least eight, so the hypotheses here give the nonsingleton-cut condition used there. The new scalar profiles start at \(n=23\).

## The new local reserve

Write

\[
N=n-1,\qquad
\tau=\frac29,\qquad
c=\frac9{40},\qquad
\ell_k=\frac{k+6}{8k-1},\qquad
P=\left(\frac{559}{630}\right)^7.
\]

The [frozen seventeen-cut proof](degree-eight-seventeen-cuts-agent57.md) proves that a nonroot vertex has at most four incident true-twin edges, every edge has leverage at least \(\tau\), every nontrue edge has leverage at least \(c\), and every root edge has leverage at least \(\ell_k\). A root edge cannot be a true-twin edge because its endpoint degrees differ.

Let \(v\) be one of the \(k\) nonroot neighbors of the root. If \(t\le4\) incident edges are true-twin edges, then the trace of the transfer-current matrix on its star satisfies

\[
\begin{aligned}
\operatorname{tr}K_{\delta(v)}
&\ge \ell_k+t\tau+(7-t)c\\
&\ge \ell_k+4\tau+3c\\
&=\frac{161}{90}+(\ell_k-c).
\end{aligned}
\]

The second inequality follows from \(\tau<c\). The cut-star transfer-current matrix has an eigenvalue one. Applying the same determinant formula and arithmetic-geometric mean inequality to the remaining seven eigenvalues as in the frozen proof gives

\[
\Pr(v\text{ is a leaf of the uniform spanning tree})
\le
P_k
=
\left[
\frac{559}{630}-\frac{\ell_k-c}{7}
\right]^7.
\]

All three bases are positive, and the exact values are

\[
P_2=\left(\frac{425}{504}\right)^7,\qquad
P_4=\left(\frac{68227}{78120}\right)^7,\qquad
P_6=\left(\frac{104579}{118440}\right)^7.
\]

Define \(G_k=k(P-P_k)>0\). There are exactly \(k\) distinct root neighbors, so linearity of expectation gives

\[
\mathbb E[\text{number of nonroot leaves}]
\le (N-k)P+kP_k=NP-G_k.
\]

No independence of leaf events or cut events is used.

For a forest cutoff \(B\in\{10,12,14\}\), each nonroot leaf contributes the bonus \(1/4-2/B\) over the baseline forest term. Consequently the entire previously proved upper bound for \(3J_0\) decreases by the explicit constant

\[
\left(\frac14-\frac2B\right)G_k.
\]

This subtraction is independent of the root variable, so all existing convex endpoint reductions remain valid. The local essential-eight-cut probability bound, the global true-twin reserve, and the laminar counts are unchanged.

## Finite scalar certificate

Let

\[
Q=\left(\frac{13}{15}\right)^7,\qquad
(r_2,r_4,r_6)=(29,19,18).
\]

The inherited expected fundamental-eight-cut bound becomes

\[
\bar q_8=\min\{q_8,h_k+r_kQ\},\qquad
h_2=1,\quad h_4=h_6=0.
\]

The term \(h_2=1\) accounts for the crossing automatic root-pair cuts. At most one can be fundamental in a spanning tree. The expected bound remains rational and is never rounded down.

The standalone checker evaluates the inherited electrical bound at its convex endpoints, subtracts the new leaf reserve, and chooses the smallest certified bound over \(B=10,12,14\). On the finite ranges below, the inherited laminar dynamic program supplies exactly

\[
q_8=n-15,\qquad
q_{10}=n-15+\mathbf1_{k=4},\qquad
q_{12}=n-15+
\begin{cases}
1&k=4,\\
2&k=2\text{ or }6.
\end{cases}
\]

The graph/packing justification of these counts remains the analytic argument in the frozen proof. The Python program recomputes every supplied count; no count formula outside the stated finite ranges is asserted.

| Root degree | Finite orders | Profiles | Order of minimum | Exact minimum of \(3T-\mathrm{bound}\), attained at \(B=14\) |
| --- | --- | ---: | ---: | --- |
| 2 | 23 through 55 | 33 | 27 | \(107790952836771375921129231623/7483467531303594890035200000000\) |
| 4 | 23 through 37 | 15 | 30 | \(6961911340132960837884116685268840243/2316189972252527836367392891699200000000\) |
| 6 | 23 through 48 | 26 | 23 | \(151310808978383910228761351380070200759321/30999433911198075438735079831737139200000000\) |

All seventy-four margins are positive. The displayed minima are approximately \(0.01440387793\), \(0.003005760073\), and \(0.004881082971\). Since these compare \(3J_0\) with \(3T\), the corresponding certified target gaps are one third as large.

## Infinite tails

Keep the exact constants from the frozen proof:

\[
a_{\rm tail}=\frac8{15}+\frac P{20}-\frac{11}{2160},\qquad
(c_2,c_4,c_6)=\left(\frac{157}{648},-\frac9{20},-\frac{109}{162}\right).
\]

The root-degree-two constant already includes the automatic-pair contribution. The root-degree-six constant already includes the extra true-twin edge allowance in its global reserve. At cutoff ten, the new reserve is \(G_k/20\). Thus

\[
3J_0\le a_{\rm tail}N+c_k+\frac{r_kQ-G_k}{20}.
\]

Writing \(A=1674427/8769900\) and \(M=-4172173/26309700\), the coefficient gap is unchanged:

\[
g=3A-a_{\rm tail}
=\frac{527270430083104357300673}{23029644204953782200000000}>0.
\]

The exact sufficient inequality for the tail is therefore

\[
gN>
c_k+\frac{r_kQ-G_k}{20}-3\frac{k}{2}M.
\]

It holds at the following first tail orders, with the displayed exact positive threefold margins:

| \(k\) | First tail order | First tail margin |
| --- | ---: | --- |
| 2 | 56 | \(4091223184787267388390231019/188658845326981383782400000000\) |
| 4 | 38 | \(489508088612544923484230596672544123/83717709840452813362676851507200000000\) |
| 6 | 49 | \(587723127315177337166030482133830283237/31859644307500591406716423259750400000000\) |

Every later margin is larger because \(g>0\). Together with the finite profiles and previously established orders nineteen through twenty-two, this proves the corollary.

## Arithmetic and research scope

The standalone Python certificate is [nb_cap8_root_neighbors_agent57.py](../sims/nb_cap8_root_neighbors_agent57.py). It uses the standard library and exact rational arithmetic to check the local neighbor bases, all seventy-four finite profiles, every supplied laminar count, all root constants, and the cleared tail constants.

The separate [NBCapRootNeighborCutsAgent57.lean](../sims/NBCapRootNeighborCutsAgent57.lean) imports only Std. It checks the finite arithmetic with decide +kernel and proves three universal integer tails with omega. The graph theorem, transfer-current and KKW identities, local leverage lemmas, endpoint convexity, and the count-table interpretation remain analytic. The repository validation record records actual compilation and audit status.

The bounded exploration stopped at the displayed allowances. The next tested counts, thirty for root degree two, twenty for root degree four, and nineteen for root degree six, fail these sufficient scalar bounds; they are not graph counterexamples. No graph census was repeated.

Any remaining genuine-cap counterexample with no essential two-, four-, or six-edge cut must have order at least twenty-three and at least thirty essential eight-cuts when \(k=2\), twenty when \(k=4\), or nineteen when \(k=6\). The unrestricted cap problem and the original Kemeny extremum remain open.

## Pinned arithmetic audit

All eleven named declarations passed exact-source compilation, kernel replay, and the explicit allowed-axiom audit in [run 49341180265](https://github.com/FlareZ123/sniper/actions/runs/49341180265). The [validation record](cap-agent57-validation.md) gives the source blob, immutable audit revision, manifest digest, and formal scope.
