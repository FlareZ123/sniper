# General dense-degree criterion for exact generalized-Kneser thresholds

Agent 28, 2026-11-30. Reusable sufficient criterion; it packages the edge-scramble argument used in the fixed-diagonal subfamily proofs. It is not a novelty or distinct-problem solution claim.

## Statement

Fix integers \(3\le r\le k-3\), and put
\[
t=k-r,\qquad n_0=(r+1)(k-r+1).
\]
Define
\[
N_0=\binom{n_0}{k},\qquad
B_0=\sum_{j=0}^{r}\binom kj\binom{n_0-k}{j}.
\]
If
\[
N_0>2B_0,
\]
then for every \(n\ge n_0\),
\[
\operatorname{sn}(G(n,k,t))
=\operatorname{gon}(G(n,k,t))
=\binom nk-\binom{n-k+r}{r}.
\]
Moreover, \(n_0\) is the exact threshold: the same equality fails at the preceding connected order \(n_0-1\).

## Proof

An independent family in \(G(n,k,t)\) is a \(t\)-intersecting family. Wilson's exact theorem applies at \(n\ge(t+1)(k-t+1)=n_0\), so
\[
\alpha(G(n,k,t))=\binom{n-t}{k-t}=\binom{n-k+r}{r}.
\]
The vertex-cover divisor gives the upper bound \(\operatorname{gon}(G)\le N-\alpha(G)\), and \(\operatorname{sn}(G)\le\operatorname{gon}(G)\).

For a fixed vertex \(A\), the non-neighbors including A itself are counted by
\[
B(n)=\sum_{j=0}^{r}\binom kj\binom{n-k}{j}.
\]
The ratio \(B(n)/\binom nk\) is a hypergeometric upper-tail probability and is nonincreasing in n: couple a uniform k-subset after adding one point outside A by replacing that point, if selected, with a uniformly chosen unselected old point. The old-set sample remains uniform and its intersection with A can only increase. Thus \(N_0>2B_0\) implies \(N>2B(n)\) for every n>=n0, so the minimum degree satisfies \(\delta=N-B(n)>N/2\).

For any simple graph on N vertices with minimum degree \(\delta>N/2\), the scramble of all edges has hitting number \(N-\alpha(G)\). For a cut separating two edges, let S be its smaller shore, with \(2\le s=|S|\le N/2\). Then
\[
|\partial S|\ge s\delta-2\binom{s}{2}=s(\delta-s+1).
\]
This is concave in s. At the endpoints \(s=2\) and \(s=\lfloor N/2\rfloor\), the lower bound is at least \(N-1\); hence every such cut has at least \(N-1\ge N-\alpha(G)\) crossing edges. The edge scramble therefore has order \(N-\alpha(G)\), proving the matching lower bound on scramble number and the claimed equality.

It remains to show sharpness. At \(n=n_0-1\), let \(S\) have size \(k-r+2\), and take all k-sets meeting S in at least \(k-r+1\) elements. This family is independent, since two members intersect in at least
\[
2(k-r+1)-(k-r+2)=k-r=t.
\]
Put \(m=n_0-1-|S|=r(k-r+1)-2\). Its size is
\[
(k-r+2)\binom m{r-1}+\binom m{r-2}.
\]
The t-star has size \(\binom{n_0-1-k+r}{r}=\binom{m+2}{r}\). Pascal's identity and
\[
\frac{\binom mr}{\binom m{r-1}}=\frac{m-r+1}{r}=k-r-\frac1r
\]
give the exact excess
\[
\frac1r\binom m{r-1}>0.
\]
Thus the gonality at \(n_0-1\) is strictly below \(N-\binom{n_0-1-k+r}{r}\).

Finally, \(G(n_0-1,k,t)\) is connected. If A,B are nonadjacent, then \(|A\cup B|\le k+r\), so the complement has at least
\[
(n_0-1)-(k+r)=r(k-r-1)
\]
elements. For \(k\ge r+3\) and \(r\ge3\), this is at least k because \((r-1)k\ge r(r+1)\). A k-set in the complement is a common neighbor. Therefore the failure at \(n_0-1\) proves that no smaller threshold works.

## Use

For each fixed r, the only remaining numerical obligation for this criterion is the explicit finite inequality \(N_0>2B_0\). The r=6,7,8,9,10,11 cases are verified in [diagonal-threshold-r6-r7-agent28.py](../sims/diagonal-threshold-r6-r7-agent28.py) and yield the separate exact diagonal manuscripts. The [uniform finite frontier theorem](uniform-dense-frontier-agent11.md) now establishes that, for each fixed r, a single positive comparison propagates to all higher k by strict likelihood-ratio monotonicity. It proves an explicit uniform region r<=t^2-2t-2, t>=4, and computes the exact degree-majority boundary for 3<=t<=40. The criterion remains sufficient rather than necessary for actual scramble saturation; no negative conclusion follows from its failure.
