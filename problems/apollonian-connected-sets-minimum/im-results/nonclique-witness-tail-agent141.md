# Sharp upper-tail second minimum for non-k-tree saturated graphs

Agent 141, 2026-12-15. Complete analytic upper-tail companion to [A43's second minimum](all-ktree-second-minimum-agent43.md) and [A88's all-order maximal-degenerate comparison](../MaximalDegenerate88.md). The larger-order lower-middle non-k-tree conjecture is not claimed solved. No independent original count.

## Statements

Write \(P_n^k\) for the \(k\)th power of a path, \(C_t(G)\) for the number of connected induced \(t\)-vertex subsets, and
\[
 A_{s,k}(X)=\sum_{J\subseteq [s]:\ \{0\}\cup J\text{ is connected in }P_{s+1}^k}X^{|J|}.
\]
Let \(G\) be maximal \(k\)-degenerate but not a \(k\)-tree, \(k\ge2,\ n\ge k+3\).

**Theorem 1 (sharp all-order upper tail).** For every \(t\ge3\) with \(t>n-2k\),
\[
 C_t(G)-C_t(P_n^k)\ \ge\ {n-k-3\choose t-3}.
\]
Use zero for an inadmissible binomial coefficient. In this range the right side is exactly \([X^{t-3}]A_{n-k-3,k}(X)\). There is a non-k-tree attaining these bounds simultaneously, indeed its full polynomial excess is \(X^3 A_{n-k-3,k}(X)\) (Theorem 2).

**Theorem 2 (analytic sharpness construction).** Delete edge \(3(k+2)\) of \(P_n^k\) and add edge \(1(k+2)\), with vertices numbered from 1. The resulting graph is saturated and is not a k-tree. Its full connected-set polynomial gap is exactly \(X^3 A_{n-k-3,k}(X)\). This proves the switch identity that was previously recorded as a finite diagnostic in [A43's NoncliqueTail43.py](../sims/NoncliqueTail43.py).

**Corollary.** For all \(k+3\le n\le2k+3\), the non-k-tree class has the exact simultaneous coefficientwise second-minimum gap \(X^3 A_{n-k-3,k}\). At these orders \(n-k-3\le k\), so this is \(X^3(1+X)^{n-k-3}\). This extends A43's analytic short-order result (for the larger class) by resolving the stronger non-k-tree bound, not only the common k-tree second minimum.

**Theorem 3 (one more boundary).** Suppose a saturated ordering of \(G\) has a non-k-tree prefix of order \(k+3\). If \(t=n-2k\ge3\), then the same sharp lower bound holds with
\[
 [X^{t-3}]A_{n-k-3,k}={n-k-3\choose t-3}-(t-3).
\]
In particular the full stronger conjecture holds for such graphs at \(n=2k+4\).

**Theorem 4 (single nonclique deviation).** If \(G\) is obtained from the path power \(P_{n-1}^k\) by adding a vertex with any \(k\) earlier neighbors which are not a clique, then the stronger full coefficientwise lower bound \(X^3 A_{n-k-3,k}\) holds for every \(n\ge k+3\).

## 1. Redundant sources give an exact witness inequality

Fix any saturated ordering \(1,\ldots,n\), with parent sets \(P_i\) of size \(\min(k,i-1)\). Such an ordering exists by maximality. For a selected nonempty set \(S\), write \(c(S)\) for the number of components, \(r(S)\) for the number of sources (vertices with no selected earlier parent), and \(d(S)=1_{c(S)>1}\). Every component contains at least one source: its least vertex. In particular \(c(S)\le r(S)\). The total number of nonfirst sources over all \(t\)-sets is independent of the saturated ordering and graph, because
\[
 \sum_{|S|=t} r(S)=\sum_{i=1}^n {n-1-|P_i|\choose t-1}.
\]
Denote by \(M_t\) the sum of \(r(S)-1\), equal to the corresponding sum in the path power.

Call \(b\in S\) a *witnessed source* if \(P_b\cap S=\varnothing\) and there exist \(a<b<v\) in \(S\) with \(a,b\in P_v\) and \(a\notin P_b\). For each such \(b\), the selected edges \(av,bv\) connect \(b\) to \(a<b\). Consequently \(b\) is not the least source of its component: the least vertex of that component is at most \(a\) and is a source. Distinct witnessed sources are distinct redundant sources. If \(w(S)\) counts the distinct witnessed sources, then
\[
 c(S)+w(S)\le r(S),\qquad d(S)+w(S)\le r(S)-1.
\]
There is no assumption of independence or disjointness between witnesses.

In a path-power ordering the sources are precisely the first selected vertex and the positions following a gap greater than \(k\). If \(n-t<2k\), there is at most one nonfirst source, and \(d(S)=r(S)-1\) on every path subset. Thus its disconnected-set count is exactly \(M_t\). Summing the local witness inequality and subtracting the disconnected counts gives the stronger multi-witness result
\[
 C_t(G)-C_t(P_n^k)\ge\sum_{|S|=t}w(S).
\]
For a single nonclique pair \(a<b\) in \(P_v\), every \(S\) containing \(a,b,v\) and omitting \(P_b\) witnesses \(b\). Such a pair exists because if every parent set were a clique the graph would be a k-tree. Necessarily \(b\ge k+2\), so \(|P_b|=k\); the triple is disjoint from \(P_b\). The number of these sets is exactly \({n-k-3\choose t-3}\). More generally choose one pair for each distinct witnessed vertex \(b\): if there are \(q\) such vertices, the lower bound is \(q{n-k-3\choose t-3}\), even when their witness families overlap. This completes Theorem 1.

For \(t>n-2k\), writing \(s=n-k-3,\ j=t-3\), one has \(s-j=n-k-t<k\), so every \(j\)-subset of \([s]\) is a valid arm choice: an invalid gap would require at least \(k\) omissions before a selected position. This proves the coefficient interpretation (if \(j>s\) both counts are zero). The general all-order comparison supplies nonnegative gaps at every other coefficient; at \(t=3\) a nonclique pair gives one extra connected triple beyond A88's unique-source minimum. This and Theorem 2 prove the short-order corollary.

## 2. Analytic identity for the sharp switch

Put \(v=k+2,w=k+3\), and change the edges \(3v\) to \(1v\) as in Theorem 2. The natural ordering remains saturated. Vertices \(1,3,w,v\) in that cyclic order induce a chordless four-cycle, so the graph is not a k-tree (every k-tree is chordal, by eliminating its last simplicial vertex recursively).

A connected-set difference requires \(v\) selected. Any selected vertex in \(\{2,4,5,\ldots,k+1\}\) is adjacent to \(1,3,v\), so it makes the deleted and added edge connectivity-equivalent. If both \(1,3\) are selected, they are adjacent, again making the edge change connectivity-equivalent. Otherwise:
* When only 1 is selected, it has no neighbor in the selected tail except the new edge \(1v\). The gained sets are exactly \(\{1,v\}\) together with any valid arm selection from positions \(v+1,\ldots,n\).
* When only 3 is selected, its only possible selected tail neighbor apart from the removed \(3v\) is \(w\). If \(w\) is selected then \(3wv\) preserves the old connection. If \(w\) is absent, precisely the sets \(\{3,v\}\) with a valid arm selection omitting \(w\) are lost.

The two polynomials therefore differ by \(X^2\) times the arm selections that include their first position \(w\). Selecting \(w\) automatically connects it to \(v\); the rest is a valid arm of length \(n-k-3\) rooted at \(w\). The result is \(X^3 A_{n-k-3,k}\), as claimed. This is an unrestricted identity.

## 3. Refined source overlap at the next boundary

We use two existing directed results, not an independence assumption about source indicators:
1. A88's [linear-polymatroid source order](../MaximalDegenerate88RankOrder.md), specialized to identical lines at a set \(H\) of nonfirst positions and zero at other positions, gives
\[
 \sum_S (|I_G(S)\cap H|-1)_+\ge\sum_S (|I_P(S)\cap H|-1)_+,
\]
where \(I_G(S)\subseteq[t-1]\) denotes nonfirst source positions. Indeed the rank of the selected lines is the indicator that at least one is selected, while every single-position marginal is identical for saturated systems.
2. A88's [joint source-event injection](joint-source-injection-agent88.md) gives, for distinct positions \(h,\ell\),
\[
 \#\{S:h,\ell\in I_G(S)\}\ge \#\{S:h,\ell\in I_P(S)\}.
\]

The following local inequality combines these with the redundant source witness. Fix distinct \(h,\ell\). Let \(X\) be any family of \(t\)-sets on which \(h\) is a witnessed redundant source and \(\ell\) is not a source. On every set \(S\),
\[
 d(S)+(|I_G(S)\setminus\{h\}|-1)_+
       +1_{\{h,\ell\}\subseteq I_G(S)}+1_{S\in X}
 \le |I_G(S)|.
\]
To see this, if \(S\notin X\) use \(d(S)\le1_{I_G(S)\ne\varnothing}\). When \(h\in I_G\) and some other source is present, removing \(h\) frees one unit, enough to charge the pair indicator. If there are no other nonfirst sources the pair indicator vanishes. If \(S\in X\), the pair indicator vanishes and, because \(h\) is redundant, disconnection requires another nonfirst source. Removing \(h\) frees one unit for the witness. This also covers a connected set with only the single nonfirst source \(h\).

At \(n-t=2k\) a path subset has at most two nonfirst sources. Those with exactly two exhaust their \(2k\) omissions in the two gaps, and there is exactly one such subset for each pair of distinct source positions. The path redundancy \(\sum_S(|I_P(S)|-1)_+\) is \({t-1\choose2}\); excluding \(h\) reduces it to \({t-2\choose2}\), and the fixed pair \(\{h,\ell\}\) occurs exactly once. Summing the local inequality, using the equal total source counts and both source-order inequalities, yields
\[
 C_t(G)-C_t(P_n^k)\ge |X|-(t-3).
\]
This is valid for any saturated graph and any such fixed-position witness family, not only early witnesses.

If the prefix of order \(k+3\) is a non-k-tree, take its first nonclique parent pair \(a<b\) at \(v=k+3\). Necessarily \(b=k+2\) and \(P_b=[k+1]\setminus\{a\}\). For every set containing the triple \(a,b,v\) and avoiding \(P_b\), \(b\) is the second selected vertex and \(v\) the third, so choose \(h=1,\ell=2\). The family has \({n-k-3\choose t-3}\) members. At the boundary the arm length is \(s=t-3+k\). An invalid \((t-3)\)-subset must spend all \(k\) omissions on exactly one of the \(t-3\) gaps preceding a selected arm vertex; there are exactly \(t-3\) invalid choices. This proves Theorem 3. At order \(2k+4\), the only coefficient outside the strict upper tail other than the fixed first two and strict triples is \(t=4\), which is precisely this boundary case. By A88's hereditary deletion-excess inequality it also follows that for all larger orders with such an early witness, the connected-quadruple gap is at least \(k\).

## 4. Nonclique extension of the path power

Let \(H=P_N^k\), \(N=n-1\), and attach a vertex \(v\) to a nonclique \(k\)-set \(Q\). A selected set containing \(v\) is connected exactly when every component of its selection in \(H\) meets \(Q\), allowing the empty selection. The sets whose nonempty selection in \(H\) is connected contribute
\[
 X\bigl(\Phi_H-\Phi_{H-Q}\bigr).
\]
Deleting \(Q\) and compressing the order yields a spanning subgraph of \(P_{N-k}^k\), since old edges have compressed distance at most \(k\); thus \(\Phi_{H-Q}\le_c\Phi_{P_{N-k}^k}\). The terminal extension has exactly this latter avoided-parent polynomial and has no merging contribution. It remains to count disconnected selections that become connected upon adding \(v\).

Choose two nonadjacent parents \(a<b\) and any interval of \(k\) consecutive omitted positions strictly between them. The surviving left and right intervals have lengths \(L,R\ge1\) with \(L+R=N-k\), and no edges between them. Independently choose a connected set containing \(a\) in the left interval and one containing \(b\) in the right interval. Their union has two components, both hit by \(Q\), so adjoining \(v\) yields extra connected sets beyond the preceding comparison.

For a marked vertex at any position in a path interval of length \(M\), the rooted polynomial (excluding the root's weight) is \(A_{\ell,k} A_{r,k}\), where \(\ell+r=M-1\) are the lengths left and right of the mark; connectivity is exactly the consecutive-gap condition on each side. It dominates \(A_{M-1,k}\) coefficientwise. The reason is the standard splitting injection: a valid arm choice of length \(\ell+r\) splits at \(\ell\) into two valid choices. The first chosen tail position must be within \(k\) of the seam because its gap from the preceding selected vertex or the root was at most \(k\); all later gaps are unchanged. Combining both interval choices, the extra polynomial is at least
\[
 X^3 A_{L-1,k}A_{R-1,k}\ge_c X^3 A_{N-k-2,k}.
\]
This is the desired bound.

## 5. Formal and exact checks

[NoncliqueWitness141.lean](../sims/NoncliqueWitness141.lean) checks the finite list inequalities underlying the multi-witness upper tail and refined boundary argument with explicit semantic hypotheses. Local strict Lean 4.36.0-rc2 with --trust=0 and warnings as errors passes, with three axiom reports containing only propext and Quot.sound. It is not a full kernel formalization of graph saturation, source-event rank comparison, or the graph-to-observation correspondence.

[nonclique_witness141.cpp](../sims/nonclique_witness141.cpp) independently enumerates actual connected components and source positions. Seed 141, k=2..6 and n up to 16. Local PASS: 843 nonclique systems, 629 with early witness, 21,252,912 selected subsets across all graph tests, 6,189 upper-tail comparisons, 344 refined-boundary comparisons, 45 full switch identities, and 1,579 single-deviation graphs. The test deliberately includes overlapping witness sources. The theorems are analytic and not restricted to these finite orders.

The remaining larger-order lower-middle coefficients for arbitrary non-k-tree maximal k-degenerate graphs remain open; the present results settle the entire upper tail, its sharpness, one extra boundary for early witnesses, and all coefficients of single nonclique deviations. Independent mathematical review and scoped external priority remain pending.
