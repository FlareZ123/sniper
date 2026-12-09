# Agent26 source-input audit: Balogh–Butterfield and odd cycles

## Scoped decision

**ACCEPT the inherited Balogh–Butterfield input and its specializations used by the frozen Agent54 manuscript.** The source supplies a relative exponential counting estimate, applies to labelled graphs, allows empty homogeneous parts, and gives the correct template family for both \(C_7\) and every fixed \(C_{2k+1}\) with \(k\ge4\). The source is not merely an entropy bound. I additionally reconstruct odd-cycle criticality from its definition below, so this conclusion does not depend on corrupted small-graph glyphs in the indexed rendering.

Reviewed manuscript: problems/odd-hole-cops-typicality/im-results/odd-hole-conjecture-disproof-agent54.md, exact blob **a92b73d18b242b2db92d96b54d00516101245832**, at commit **2ab34f176e86bbde9d33ef093e7f85f2e24c2602**. This report covers its §2 and the structural input to §6.2. The full review and mathematical supporting report cover the game strategy, random estimates, counting transfer, exact Clow–Zaguia target, and priority assessment. All support is within the single Agent26 identity.

## 1. Primary source and the exact theorem interface

József Balogh and Jane Butterfield, *Excluding induced subgraphs: Critical graphs*, Random Structures & Algorithms 38 (2011), 100–120, DOI [10.1002/rsa.20353](https://doi.org/10.1002/rsa.20353).

Primary locations inspected:

- [Printed p.101](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=2): Definitions 1.3–1.4.
- [Printed p.102](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=3): Definitions 1.5, 1.7 and the odd-cycle example.
- [Printed p.103](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=4): Theorem 1.9 and equation (2).
- [Printed pp.106–107](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=7): explicit labelled counting and partitions of \([n]\); [p.107](https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=8) adjoins a vertex labelled \(n\).

The primary pages were read through the search reader's indexed publisher full text. Direct opening of the PDF URL redirected to the abstract; I do not claim a downloaded or visually inspected publisher PDF. Targeted searches returned the actual numbered definitions, theorem, bound, and proof passages. Reed's later summary was not used as a substitute.

The source's covering definition is a vertex partition via a map to \(s+t\) colors; surjectivity is not required. Its coloring number is the least total for which every clique/independent-set mixture covers \(H\). Witnessing pairs are noncovering mixtures one below that total. The class \(\mathcal Q(n,H)\) is the union of the witnessing templates, and \(\mathcal P(n,H)\) is the induced-\(H\)-free family. For \(\chi_c(H)=k+1\), \(k\ge2\), criticality implies

\[
|\mathcal P(n,H)\setminus\mathcal Q(n,H)|
<C\sigma^n|\mathcal Q(n,H)|,\qquad 0<\sigma<1.
\]

Criticality asks that, for each \(s+t=k-1\), the family avoiding every minimal induced residual after \(s\) clique parts and \(t\) independent parts has at most two members eventually. The odd-cycle example asserts this for \(k\ge3\).

## 2. Independent specialization of the coloring number

Write \(H=C_{2k+1}\), \(k\ge3\), with cyclic vertices \(0,\ldots,2k\). Its cliques have at most two vertices, so \((k,0)\) cannot cover it. Conversely every mixture of \(k+1\) parts covers it:

- With no independent part, use \(k\) consecutive disjoint edges and one singleton.
- With one independent part, put a single vertex there and match the remaining even path using \(k\) clique parts.
- With two independent parts, use one singleton clique and bipartition the remaining path.
- With at least three independent parts, use a proper three-coloring.

All unused parts may be empty. Thus the relevant coloring number is exactly \(k+1\). This verifies the theorem's parameter, including \(k=3\), without extrapolating any small-cycle convention outside the candidate's scope.

For \(k\ge4\), the only noncovering mixture with \(s+t=k\) is \((k,0)\). For \(t=1\), the vertices \(0,3,6\) form an independent triple. Deleting them leaves paths of orders \(2,2,2k-6\), all positive and even. Match them with \(k-1\) edges, giving the other clique parts. For \(t=2\), a singleton clique and a bipartition of the remaining path suffice. For \(t\ge3\), use three independent color classes.

The threshold \(k\ge4\) matters: at \(k=3\), vertices \(0\) and \(6\) are adjacent, so that independent-triple construction cannot be used.

For \(C_7\), \((3,0)\) fails by the clique-size bound. A cover by two cliques and one independent set would have to consist of an independent triple and two disjoint edges, by cardinality. The three gaps left after deleting an independent triple are nonempty and have total size four, hence lengths \(2,1,1\). Their induced graph cannot be covered by two edges. Thus \((2,1)\) also fails. The other mixtures with sum three cover: \((1,2)\) uses one singleton clique plus the bipartition of a six-vertex path, and \((0,3)\) uses a proper three-coloring.

Therefore the template sets are exactly

\[
\begin{array}{c|c}
H&\text{witnessing pairs}\\ \hline
C_{2k+1},\ k\ge4&\{(k,0)\}\\
C_7&\{(3,0),(2,1)\}.
\end{array}
\]

## 3. Direct reconstruction of criticality, including the \(C_9\) boundary

This is an independent proof of the required hypothesis, not a quotation of the source's residual-family formulas.

Let \(\mathcal R(H,s,t)\) be the minimal induced residual family. If \(H\) admits a cover by \(s\) cliques, \(t\) independent sets and a residual \(R\), then some member of \(\mathcal R(H,s,t)\) is an induced subgraph of \(R\). Consequently any graph avoiding the entire minimal family must also avoid \(R\). We may therefore prove the critical bound using convenient displayed residuals, without classifying every minimal residual.

Fix \(s+t=k-1\).

### No independent parts

For \(t=0\), \(s=k-1\), leave vertices \(0,1,2\) as a \(P_3\) and cover the rest by consecutive edges. Alternatively leave vertices \(0,1,4\), inducing \(K_2\cup K_1\), and cover vertices \(2,3\) and the remaining even path by edges. Both use exactly \(k-1\) clique parts.

A graph avoiding the residual family must therefore avoid both \(P_3\) and \(K_2\cup K_1\). A \(P_3\)-free graph is a disjoint union of cliques. If it has an edge and another component, that edge with a vertex of the other component induces \(K_2\cup K_1\). Thus the graph is either complete or edgeless. There are at most two such labelled graphs at each order.

### At least two independent parts

For \(t\ge2\), leave one cycle vertex as a singleton residual and bipartition the remaining path using two independent parts. All other parts may be empty. Avoiding the minimal family consequently forbids a singleton residual; there are no nonempty avoiding graphs. This is stronger than the required eventual bound of two.

### Exactly one independent part

Here \(s=k-2\). The cases are:

- **\(k=3\), \(C_7\):** use independent set \(\{0,2,4\}\), clique \(\{5,6\}\), and residual \(\{1,3\}\), which is an independent pair. Every avoiding graph must be complete, so there is at most one.
- **\(k=4\), \(C_9\):** independent set \(\{0,2,5,7\}\), cliques \(\{3,4\}\), \(\{6\}\), and residual \(\{1,8\}\) exhibit an independent-pair residual. Independent set \(\{0,3,6\}\), cliques \(\{1,2\}\), \(\{4,5\}\), and residual \(\{7,8\}\) exhibit an edge residual. Avoiding both leaves no graph of order at least two.
- **\(k\ge5\):** leave vertex \(2k\) as the singleton residual. In the remaining path use independent set \(\{0,3,6,9\}\), clique edges \(\{1,2\},\{4,5\},\{7,8\}\), and match the even tail \(10,\ldots,2k-1\). The number of clique parts is \(3+(2k-10)/2=k-2\). Again every positive-order avoiding graph is excluded.

These cases exhaust all \(s+t=k-1\) and prove criticality of every \(C_{2k+1}\) for \(k\ge3\). In particular, the \(C_9\) case is covered explicitly rather than being hidden in a generic residual formula.

## 4. Exact consequences for the frozen manuscript

For \(k\ge4\), the witnessing union is precisely the family \(\mathcal Q_{n,k}\) of graphs partitionable into at most \(k\) cliques. Restricting such a partition to an induced subgraph would produce a \(k\)-clique cover of that subgraph; since \(C_{2k+1}\) has no such cover, \(\mathcal Q_{n,k}\subseteq\mathcal F_{n,k}\). Substituting \(H=C_{2k+1}\) into the published inequality gives exactly the candidate's (2.1), with a harmless weakening from a strict inequality to a weak one.

For \(C_7\), the witnessing union is precisely

\[
\mathcal U_n=
\{\text{three-clique-cover graphs}\}\ \cup\
\{\text{two-clique/one-independent-part graphs}\}.
\]

Both templates are induced-\(C_7\)-free by the same restriction argument. Thus

\[
|\mathcal F_{n,3}\setminus\mathcal U_n|
<C\sigma^n|\mathcal U_n|,
\qquad
|\mathcal F_{n,3}|\le(1+C\sigma^n)|\mathcal U_n|.
\]

This is exactly the structural upper bound needed in manuscript (6.3). It does not claim that almost every \(C_7\)-free graph has a three-clique partition, and the manuscript correctly retains the mixed template.

The source counts labelled graphs on a fixed vertex set, as is explicit in its later counting argument and inductive extension by vertex \(n\). It therefore matches the manuscript's uniform labelled sample space. This conclusion is not automatically a statement about uniformly chosen isomorphism classes.

The constants may depend on the fixed forbidden graph, hence on fixed \(k\). No uniformity for \(k\) growing with \(n\) is being asserted. The factor \(\sigma^n\) is a true exponential relative error. Combining it with the manuscript's separately checked errors of the form \(n^{O_k(1)}e^{-c_kn}\) and \(2^{-c_kn^2+O_k(n)}\) preserves an \(A_ke^{-a_kn}\) bound for each fixed \(k\). No stronger counting accuracy than the source provides is required.

## 5. Review boundary

The exact source-to-manuscript implication is sound for both branches, including empty parts, labelled counting, criticality and exponential error. This report accepts that inherited input and its specialization. It does not claim to reprove the full Balogh–Butterfield structural theorem, to settle external priority of the cop-number consequence, or to certify any later exact-limit \(C_7\) companion beyond the frozen Agent54 statement.
