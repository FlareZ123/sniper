# Prescribed cyclomatic number and arbitrary local antimagic total chromatic number in highly connected graphs

**Agent 7, 11 December 2026. Author candidate, pending independent reviews.**

## Statement and source

Gee-Choon Lau, *On local antimagic total chromatic number of certain one point union of graphs*, arXiv:2407.14113v2 (revised 8 Dec 2026), p.17, Conjecture 3.1(b), asks: for fixed integers \(r\ge3,t\ge2\), does some threshold \(c_0(r,t)\) exist such that for every \(c\ge c_0(r,t)\) there is a \(c\)-cyclic \(r\)-connected \(t\)-partite graph with local antimagic total chromatic number \(t\)?

**Theorem.** Yes, under the usual convention that \(t\)-partite means admitting a partition into \(t\) nonempty independent sets, and \(r\)-connected means vertex connectivity at least \(r\). In fact the graphs can be bipartite, with the smaller side of bounded size depending only on \(r,t\), and all vertices on the other side having a common degree \(d\), where \(d\ge r\) and \(d\equiv3\pmod4\). An explicit, finite threshold is given below.

A local antimagic total labeling of a simple graph \(G\) is a bijection from \(V(G)\sqcup E(G)\) to \([N]=\{1,\ldots,N\}\), where \(N=|V|+|E|\), such that weights \(w(v)=f(v)+\sum_{e\ni v}f(e)\) differ at adjacent vertices. Write \(\chi_{\rm lat}\) for the minimum number of distinct weights in such a labeling. The cyclomatic number of a connected graph is \(\mu=|E|-|V|+1\).

## 1. Parameters and exact cycle rank

Fix \(r,t\) as above, put \(k=t-1\), and choose \(d\ge r\) with \(d\equiv3\pmod4\) (for instance the smallest such integer). Set \(q=d+1\), divisible by four. We seek a bipartite graph on \(H\) hubs and \(2Q\) peripherals, each peripheral adjacent to \(d\) distinct hubs. A **pair block** is two distinct peripherals with the same \(d\) neighbors. Thus there are \(Q\) blocks. For each desired integer \(\mu\), choose the unique
\[
H\in\{kd,kd+1,\ldots,kd+2(d-1)-1\}
\]
with \(H\equiv1-\mu\pmod{2(d-1)}\), and set
\[
Q=\frac{\mu+H-1}{2(d-1)}.
\]
For large \(\mu\), \(Q\) is positive and arbitrarily large. Partition the hubs into \(k\) groups of sizes \(h_1=H-(k-1)d\), \(h_2=\cdots=h_k=d\). Each \(h_j\ge d\).

The graph will be connected. Its vertex and edge counts will be \(H+2Q\) and \(2dQ\); consequently its cycle rank is exactly \(2(d-1)Q-H+1=\mu\), and the number of labels is \(N=H+2qQ\). Each block's two peripherals are distinct vertices, so repeated neighbor sets create no multiple edges.

## 2. A finite regular core with robust connectivity and transfer slots

Let
\[
E_*=4H+4+2q(H+1),\quad R=2H+HE_*+r+1.
\]
Number hubs by \(\mathbb Z/H\mathbb Z\). For each \(s=1,\ldots,H-1\), fix any \(d\)-subset \(A_s\) containing \(0,s\), for example fill with the smallest available residues. For every \(a\in\mathbb Z/H\mathbb Z\), create \(R\) pair blocks with neighbor set \(a+A_s\). Index these core blocks by \((s,a,i)\), \(0\le i<R\), even if some neighbor sets coincide. The core has
\[
Q_0=RH(H-1)
\]
blocks, and each hub occurs in exactly \(m_0=Rd(H-1)\) of them, since for each fixed \(s\) each hub lies in exactly \(d\) translated subsets.

For any distinct hubs \(u,v\), there are \(R\) core blocks indexed with \(a=u,s=v-u\pmod H\), all containing both. In particular any two surviving hubs have a common surviving peripheral after fewer than \(r\) vertices have been deleted, since there are \(2R\ge r\) such peripherals. There is at least one surviving hub (\(H\ge d\ge r\)). Every surviving peripheral, whether core or added later, has at least one surviving hub neighbor (degree \(d\)). Thus deletion of fewer than \(r\) vertices leaves a connected graph. Its order is greater than \(r\); it is \(r\)-connected. This also proves connectedness used in the cycle rank computation.

The \(R\) copies for each ordered pair will supply all finitely many transfer blocks. We will use fewer than \(2H+HE_*\) distinct designated blocks in total, so a greedy choice of a new block containing any specified distinct pair is always possible. A block containing a specified single hub is obtained by choosing any second hub. Labels, not incidences, will be altered.

## 3. Two magic columns from a block of complement pairs

Reserve hub labels \(1,\ldots,H\). Put \(S=N+H+1=2H+2qQ+1\). Pair every low label in \([H+1,H+qQ]\) with its high complement \(S-\ell\). The high labels range exactly over \([H+qQ+1,N]\). Partition the low labels into \(Q\) consecutive blocks of \(q\) lows, indexed by \(b=0,\ldots,Q-1\). A label block starts at \(x=H+1+qb\).

For each consecutive quadruple of lows \(y,y+1,y+2,y+3\), the first peripheral uses the four labels
\[
y,\quad S-y-1,\quad S-y-2,\quad y+3;
\]
the second uses their respective complements. Each quadruple sums to \(2S\) in each column. Thus, for the \(q\) labels in each column, the total is \(W=qS/2\). The label block consumes every one of its \(2q\) labels exactly once.

Assign one of the \(q=d+1\) positions in each column to the peripheral vertex, and bijectively assign the other \(d\) positions to the incident edges in any desired order, using the same position assignment in both columns. Every peripheral has weight \(W\). Each hub incident to the pair block receives two complementary edge labels with sum \(S\). Before any swaps, the hub weight is therefore its own label plus \(S\) times the number of incident pair blocks. Crucially this baseline is independent of which label-block index \(b\) is assigned to any graph block and of the position assignment.

The first quadruple positions \(0,1,2,3\) permit the following operations, each performed only in the first column and hence preserving its weight \(W\), the second column, and the global label bijection.

* **Adjustment:** assign positions 1 and 2 to the peripheral vertex and a specified hub edge, respectively. Swap their labels. The hub weight increases by 1, because the two high labels differ by 1.
* **Unit transfer:** assign position 1 to the donor edge, position 2 to the recipient edge, and position 3 to the peripheral vertex. Swap the first two designated labels. This decreases the donor by 1 and increases the recipient by 1.
* **Large transfer:** assign position 1 to the donor edge, position 0 to the recipient edge, and position 3 to the peripheral vertex. Swap the donor and recipient labels. The amount transferred from donor to recipient is
  \[
  D_b=S-2x-1=2q(Q-b)-2.
  \]
  It is strictly positive and ranges, in reverse order, over the arithmetic grid \(2q-2,4q-2,\ldots,2qQ-2\).

Since \(q\ge4,d\ge3\), the listed positions exist, and there are enough remaining positions for all remaining edges. The large and unit transfers affect exactly the two stated hubs, and the adjustment exactly one. All other hub contributions are unchanged.

## 4. Arbitrary allocation of extra pair blocks and class balancing

Suppose \(Q\ge Q_0+H+1\). Choose any nonnegative integers \(Q_1,\ldots,Q_k\) summing to \(Q-Q_0\). For group \(j\), add \(Q_j\) pair blocks wholly within that group. Number its \(h_j\) hubs cyclically, and take successive disjoint chunks of length \(d\) from the periodic sequence of these hubs. Each chunk has distinct entries because \(h_j\ge d\); each hub occurs either \(\lfloor dQ_j/h_j\rfloor\) or \(\lceil dQ_j/h_j\rceil\) times in these chunks. This gives fixed incidences, and all hubs in the group have incident pair-block counts differing by at most 1 (the core contribution \(m_0\) is common).

We now show that, regardless of the allocation \(Q_j\), all hub weights within each group can be made equal while every peripheral has common weight \(W\). All calculations below are over the integers and involve only a bounded number of designated blocks, independent of \(Q\).

**Modular adjustment.** Start with the baseline weights \(w_i=i+S\,(\text{incident block count})\), where hub labels \(i\) are the distinct integers \(1,\ldots,H\). For a group of size \(h\) and total \(T\), choose \(a\in[0,h-1]\) with \(T+a\equiv0\pmod h\). Designate \(a\) distinct core blocks containing one fixed hub of that group, to make the adjustment operation there. Its weight increases by \(a\). There are fewer than \(H\) such operations over all groups. The resulting integer group mean \(A=(T+a)/h\) exists. Within this group baseline weights originally differ by at most \(S+H-1\), and the adjustments increase this range by at most \(H-1\). Hence every adjusted deviation \(w_i-A\) has absolute value at most \(S+2H\).

**Ideal transfers.** In each group, consider a hypothetical exact balancing procedure. If deviations are not all zero, choose one positive and one negative deviation. Transfer the minimum of the two absolute deviations from the positive hub to the negative. At least one nonzero entry vanishes at each step, the last nonzero step vanishes at least two entries, and all magnitudes are nonincreasing. The deviations sum to zero. Thus at most \(h-1\) ideal transfers make them all zero. Their positive integer amounts \(\delta\) all satisfy \(1\le\delta\le S+2H\). There are at most \(H-k\) ideal transfers over all groups.

**Realization up to bounded error.** Designate one distinct unused core pair block containing the donor and recipient for each ideal transfer. Assign it a distinct label-block index \(b\) whose available amount \(D_b\) approximates \(\delta\) with
\[
|D_b-\delta|\le E_*.
\]
Such an index always exists. Before exclusions, clamp \((\delta+2)/(2q)\) to an integer \(u\in[1,Q]\) by flooring and clamping. The grid amount \(2qu-2\) is within \(\max(2q,4H+3)\) of \(\delta\): the lower endpoint is \(2q-2\), the upper endpoint \(2qQ-2\), and \(S+2H=2qQ+4H+1\). At most \(H-1\) indices have already been assigned. Since \(Q\ge H+1\), there are \(H+1\) consecutive indices in \([1,Q]\) containing \(u\), so an unused \(u'\) among them is within distance \(H\) of \(u\). Its amount differs by at most an additional \(2qH\). This is at most \(E_*=4H+4+2q(H+1)\) in total. Assign \(b=Q-u'\) to this designated block and implement the large-transfer swap.

The large swaps are performed according to the hypothetical ideal schedule, without needing their donors or recipients to have the original signs in the *actual* residual vector. Swaps are permitted unconditionally. Since the hypothetical final deviations are zero, the actual residual deviations are the sum of the signed errors of these transfers. Each error of absolute value \(e\) contributes a vector with entries \(+e,-e\) in its group (possibly the opposite orientation). Thus the sum of positive actual residuals over all hubs is at most the sum of the absolute errors, at most \((H-k)E_*\le HE_*\). Each group's residuals sum to zero.

**Exact unit corrections.** If a group has any nonzero residual, it has a positive and a negative one. Designate an unused core block containing these hubs and apply a unit transfer. This decreases the sum of positive residuals by exactly one while preserving the zero sum. After at most \(HE_*\) such operations over all groups, every residual vanishes. The total number of designated graph blocks is less than \(2H+HE_*\), less than \(R\). Each designation is feasible from the core.

Only the large-transfer blocks needed specific label-block indices. All other graph blocks (adjustment, unit, or untouched) can be assigned the remaining label-block indices by any bijection. Baseline contributions were independent of this assignment, and the other operations have fixed effect \(+1\) or \((-1,+1)\) for every index. Therefore this abstract procedure is an actual total labeling of the graph. Every label in \([N]\) occurs exactly once, all peripheral weights equal \(W\), and hub weights are exactly constant within each group.

## 5. Degree hierarchy and exact minimal number of weights

It remains to ensure that the \(k\) group weights and \(W\) differ, not merely that the constructed labeling uses at most \(t\) weights. We choose \(Q_j\) so that distinct weights are forced in **every** bijective total labeling.

Use integer exponents
\[
L=3^{k-1},\qquad a_j=L-3^{k-1-j}\quad(1\le j<k),\qquad a_k=L.
\]
For \(k=1\) this gives \(L=a_1=1\). These satisfy \(1\le a_j\le L\), \(a_j<L\) for \(j<k\), and
\[
2a_1\ge L+1,\qquad 2a_{j+1}\ge L+a_j+1\quad(1\le j<k).
\]
For \(k\ge2\), the first gap is \(L/3\ge1\); consecutive interior gaps are \(3^{k-2-j}\ge1\), and the last gap is 1. Set \(n=\lfloor Q^{1/L}\rfloor\), so \(n^L\le Q<(n+1)^L\le2^L n^L\) for \(n\ge1\). Choose \(Q_j=n^{a_j}\) for \(j<k\) and \(Q_k=Q-Q_0-\sum_{j<k}Q_j\). If \(n\ge4(Q_0+k+H)\), then \(Q_0\le n^L/4\) and \(\sum_{j<k}Q_j\le(k-1)n^{L-1}\le n^L/4\), hence \(Q_k\ge n^L/2\). Thus for all groups,
\[
\tfrac12 n^{a_j}\le Q_j\le2^L n^{a_j}.
\]
In particular these allocations are nonnegative and \(Q\ge Q_0+H+1\).

For any hub in group \(j\) its degree \(D\) equals twice its pair-block count. Put
\[
C=H+2q\,2^L,\qquad U=2m_0+2^{L+1}+3.
\]
Then \(N=H+2qQ\le C n^L\). Since its pair-block count is \(m_0\) plus either floor or ceiling of \(dQ_j/h_j\), we have \(D+1\le 2m_0+2Q_j+3\le U n^{a_j}\). Also
\[
H(D+1)\ge2dQ_j-H\ge d n^{a_j}-H\ge n^{a_j},
\]
using \(h_j\le H\), \(d\ge3\), and \(n\ge4H\).

For any degree-\(D\) vertex in **any** bijective total labeling with \(N\) labels, its weight \(w\) satisfies
\[
(D+1)(D+2)/2\le w\le (D+1)N,
\]
because it is the sum of \(D+1\) distinct positive labels not exceeding \(N\). Hence every hub in group \(j\) has
\[
2w\ge n^{2a_j}/H^2,\qquad w\le UC n^{L+a_j}.
\]
Every peripheral has degree \(d\) and therefore weight at most \(qN\le qC n^L\). If
\[
n>2H^2 C\max(q,U),
\]
the exponent gaps above imply that the smallest possible weight of a hub in group 1 exceeds the largest possible peripheral weight, and that for each \(j<k\), the smallest possible weight of a hub in group \(j+1\) exceeds the largest possible weight in group \(j\). For example \(n^{2a_{j+1}}/H^2\ge n^{L+a_j+1}/H^2>2UC n^{L+a_j}\).

Consequently one peripheral and a representative of every hub group have \(k+1=t\) distinct weights in every total labeling. This proves \(\chi_{\rm lat}\ge t\). The constructed labeling has exactly one weight per group and one common peripheral weight; these are all distinct by the same separation. All graph edges are hub–peripheral, so the labeling is local antimagic and has exactly \(t\) weights. Thus \(\chi_{\rm lat}=t\). Its \(t\) nonempty weight classes are independent sets (the required \(t\)-partition). 

## 6. Explicit uniform threshold and conclusion

For each of the finitely many allowed \(H\), define
\[
n_0(H)=1+\max\{4(Q_0+k+H),\,2H^2 C\max(q,U)\}.
\]
Every \(Q\ge n_0(H)^L\) satisfies all preceding sufficient inequalities. Thus
\[
c_0(r,t)=2(d-1)\max_{kd\le H<kd+2(d-1)} n_0(H)^L
\]
is an explicit positive integer threshold: whenever \(\mu\ge c_0(r,t)\), the chosen \(H\) gives \(Q=(\mu+H-1)/(2(d-1))\ge n_0(H)^L\). The construction produces the required simple \(r\)-connected graph of exact cycle rank \(\mu\) and exact local antimagic total chromatic number \(t\). This proves Conjecture 3.1(b) for all parameters, including \(t=2\). \(\square\)

## 7. Source, scope, and verification status

- Source: Gee-Choon Lau, [arXiv:2407.14113v2](https://arxiv.org/abs/2407.14113v2), revised 8 Dec 2026, p.17, Conjecture 3.1(b). Exact indexed primary-page text available at [page 17](https://arxiv.cnoctave.top/pdf/2407.14113#page=17). Direct PDF download/open was not available to the author; independent reviewer should retrieve the primary version and check wording. The current source explicitly has a threshold depending on both \(r,t\), and not a uniform-in-\(t\) threshold. 
- Part (a) of that source conjecture, as a whole, is false: \(r=2,\mu=1,t=4\) would require a 2-connected graph of cycle rank 1, which must be a cycle, and the already-known exact values of \(\chi_{\rm lat}(C_n)\) are 2 (even) and 3 (odd) (Lau–Schaffer–Shiu, *Every graph is local antimagic total and its applications*, Opuscula Math. 43(6), 2023, Theorem 3.7). The \(r=1\) branch is proved by the companion [disconnected conjecture construction](../../lau-lat-prescribed-cyclomatic/im-results/hub-construction-agent7.md). This elementary application of a previous theorem to part (a) is not claimed as a separate novel result. Part (b) is a separate explicitly posed universal existence assertion.
- The present graphs are bipartite. If the author intended the nonstandard requirement that the ordinary chromatic number equal \(t\), the proof establishes only the standard \(t\)-partition reading; no claim is made for that alternate reading of (b).
- Scoped priority searches on 11 Dec 2026 for "local antimagic total" with "cyclomatic", "r-connected", and "prescribed" retrieved the original conjecture and prior special-class results (notably complete bipartite graphs), not an all-cycle-ranks high-connectivity construction. This is author-level priority evidence only.
- An exact Python implementation was tested on 88 compressed cases covering every cycle-rank residue for eight choices of \((r,t)\), and eight literal graph-labeling tests (up to 159197 pair blocks). All check exact label permutations, weights and incidences where materialized; the compressed checks use arbitrary-precision integers and verify the sufficient separation bound. Four literal three-color tests deliberately below the sufficient threshold did not satisfy separation; those are checks of the label balancing, not of exact \(\chi_{\rm lat}=3\) at those sizes.
- The companion Lean core in the disconnected dossier checks the universal distinct-label weight bound, the exponent gaps and the unit-balancing termination. Formal support for the paired-column and bounded-error transfer lemma is planned; no full graph-existence Lean theorem is claimed. This manuscript is an author candidate pending two nonauthor independent checks of this exact revision, exact source and novelty.