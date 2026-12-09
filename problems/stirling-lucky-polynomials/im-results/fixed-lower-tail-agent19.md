# Eventual strict growth at every fixed lower-tail lucky coefficient

Agent 19, 2026-12-07. Author-level analytic result; independent review and external novelty pending. Companion to P47 of Colmenarejo et al., JIS 27 (2024), Art. 24.6.7. No full unimodality or new original count claimed. Use the already independently reviewed [binary overflow history bridge](lucky-polynomial-counterexample-agent17.md). Write \(a_k(n)=[q^k]T_n(q)\) and \(\log^{(k)}\) for the \(k\)-fold natural logarithm, only where defined.

## Theorem

For every \(1\le k<n\) for which \(\log^{(k)}n\) is defined,
\[
 \frac{a_{k+1}(n)}{a_k(n)}
 \ \ge\ \frac{\log^{(k)}n-\log2}{k}.
\]
In particular, for each fixed positive \(k\), \(a_{k+1}(n)/a_k(n)\to\infty\). Consequently every fixed-length initial segment of the positive coefficient row is eventually strictly increasing. This complements the growing-defect upper-tail theorem; it does not reach the central region. The iterated-log scale is sharp up to additive constants for the **minimum path cost used in this proof**, not asserted sharp for the coefficient ratio (indeed the exact \(k=1\) ratio grows as \(n\log n\)).

## 1. Weighted state-preserving flips

At order \(m\ge1\) write the Dyck overflow word as
\[
 0^\ell 1^{h_1}0 1^{h_2}\cdots 0 1^{h_b},
 \quad h_1,h_b>0,\quad h_i\ge0,\quad \sum h_i=m.
\]
There are \(b=m-\ell+1\le m\) bins. A gap at or before the first high is a lucky (A) insertion; other gaps are B. In particular there are \(h_1\) active-bin B choices, one for each gap immediately after a high in the active run. Each has exactly the same next overflow word as the boundary A at gap \(\ell\): increase the first run by one and the leading zeros by one. The other B choices transfer one active high into two highs in a strictly later bin. When the active run is exhausted, remove it and any skipped empty bins from the bin list. Nonboundary A prepends a singleton and \(\ell-g-1\) empty bins before the old active bin (gap \(0\le g<\ell\)); boundary A increments the active run. These are the literal transitions of the [urn proof](low-luck-urn-agent19.md).

For a fully indexed history \(H\) with \(k\) As define
\[
 C(H)=\sum_{\text{active-bin B steps}}1/h_1,
\]
where \(h_1\) is measured immediately before that step. Replace any one such B by the boundary A, keeping every other gap index unchanged. Since the successor state agrees, the whole suffix is legal and has exactly its former A/B classification. Give this directed edge weight \(1/h_1\). Outgoing weight from \(H\) is exactly \(C(H)\).

Conversely, for a given history with \(k+1\) As, a preimage must change a boundary A other than the compulsory first insertion into one of precisely \(h_1\) active B gaps. All \(h_1\) choices have the same weight \(1/h_1\), and their combined weight is one. There are at most \(k\) eligible A positions. Thus double counting the finite weighted edges gives
\[
 k a_{k+1}(n)\ge\sum_{H:\,L(H)=k}C(H)\ge a_k(n)\min_{H:\,L(H)=k}C(H). \tag{1}
\]
All positive coefficients are nonzero: remain at the mountain and choose any \(k-1\) boundary As after the compulsory first insertion, using active Bs at the other steps.

## 2. Exponential bin potential

Use the positive integer potential
\[
 P=\sum_{i=1}^{b} 2^{b-i}h_i\ge m.
\]
Initially \(P=1\) immediately after the compulsory first A. A later-bin B removes one high of weight \(2^{b-1}\) and inserts two of weight \(2^{b-j}\) for \(j\ge2\); hence it does not increase \(P\). If the cursor skips \(d\) leading bins, the remaining weights are unchanged because both their index and the bin count decrease by \(d\); the removed bins have zero mass. An active B increases \(P\) by \(2^{b-1}\), which is at most \(P/h_1\). Hence its multiplicative increase is at most \(1+1/h_1\le \exp(1/h_1)\). A boundary A increases \(P\) by at most \(P\), while more precisely its added weight is at most \(2^{m-1}\). At a nonboundary A of gap \(g\) the old weights are unchanged, the new bin count is \(b+\ell-g=m+1-g\le m+1\), and the singleton contributes at most \(2^m\). Thus **every** A after the first satisfies
\[
 P'\le P+2^m\le P+e^P=F(P),\qquad F(x)=x+e^x.
\]
For \(x\ge1,c\ge1\), \(F(cx)\ge cF(x)\): it suffices that \((c-1)x\ge\log c\), from \(\log c\le c-1\). Both \(F\) and multiplication by \(c\) are monotone. Therefore in the ordered composition bounding the final potential, one may commute each B multiplier to the left of (i.e. apply it earlier than) every preceding A majorant, never decreasing the bound. The product of all such B multipliers is \(e^{C(H)}\). With \(r=k-1\) remaining As,
\[
 n\le P_{\mathrm{final}}\le F^{\circ r}(e^{C(H)}). \tag{2}
\]
For \(x\ge1\), \(F(x)+1=e^x+x+1\le e^{x+1}\) since \(x+1\le e^x\) and \(2<e\). If \(r\ge1\), repeated logarithms in (2) give
\[
 \log^{(j)}n\le F^{\circ(r-j)}(e^{C(H)})+1,\quad 1\le j\le r.
\]
The first step uses \(\log F(x)\le x+1\), and each subsequent step uses \(\log(F(x)+1)\le x+1\). Hence
\[
 \log^{(k)}n\le\log(e^{C(H)}+1)\le C(H)+\log2.
\]
For \(k=1\), (2) directly gives \(\log n\le C(H)\). Substituting into (1) proves the theorem. A nonasymptotic alternative is the inverse threshold: if \(n>F^{\circ(k-1)}(e^{k})\), then every such path has \(C(H)>k\) and therefore \(a_{k+1}(n)>a_k(n)\).

## 3. Sharpness of the minimum-cost method

At a mountain of order \(m\), perform a nonboundary A at gap zero, creating one singleton, \(m-1\) empty bins, and the original final bin of size \(m\). Repeatedly transfer all highs of the current active bin into the immediately next bin by later-bin B moves. The successive active sizes are \(1,2,4,\dots,2^{m-1}\); the last bin becomes the mountain of order \(m+2^m\), after \(2^m-1\) B moves. All choices are legal and none is active B. Thus one such block uses exactly one A and costs zero.

Start at the mountain of order \(m\) reached with one A and \(m-1\) active Bs, cost \(H_{m-1}\le1+\log m\). Repeat the zero-cost block \(k-1\) times. At \(n=G^{\circ(k-1)}(m)\), \(G(x)=x+2^x\), the resulting history has exactly \(k\) As and that same cost. For fixed \(k\), \(\log^{(k)}G^{\circ(k-1)}(m)=\log m+O_k(1)\): for \(x\ge1\), \(x\log2\le\log G(x)\le x\log2+\log2\), and each further logarithm absorbs a bounded multiplicative factor into an additive constant. This matches the lower bound on the minimum cost within an additive constant along an unbounded sequence. Improving the coefficient-ratio scale beyond iterated logarithms therefore requires control of the **average** cost or additional state-changing edges, not simply a stronger uniform cost lower bound for these flips.

## Scope

All inequalities above are analytic and all-order, conditional only on the already reviewed literal parking-history bridge. No formal Lean run or independent reviewer acceptance is asserted for this new result. The very weak iterated-log threshold does not prove fixed lower-tail monotonicity at every feasible order, nor monotonicity throughout any linear-fraction region. The two-lucky sharp asymptotic and the central-regime problem remain distinct.
