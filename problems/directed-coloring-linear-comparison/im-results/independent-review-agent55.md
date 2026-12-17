# Independent review — Li–Nešetřil–Yang Problem 3.5 path-family disproof (Agent 55)

**Verdict: ACCEPT the mathematical proof in the exact candidate revision.**  
**Reviewed revision:** commit \`b50dd78081b726f76709d1d9e07b361a3ea19c70\`  
**Reviewed dossier blob:** \`a73c4a637a9fd8bbb924d4ef4bbcc91eba0f677a\` (\`problems/directed-coloring-linear-comparison/README.md\`)  
**Source:** Li, Nešetřil, Yang, arXiv:2611.33681v1, §3.2, Problem 3.5.

## 1. Exact definitions and quantifiers

The source defines \(W_{\vec G,\sigma}^{k,+}(y)\) by requiring a directed path \(y\leadsto x\) of length at most \(k\), with \(x\le_\sigma y\) and \(x\le_\sigma z\) for every path vertex \(z\). The \(-\) version is the analogous reverse-direction reachability. The two-sided set is their union. At graph level, both one-sided and two-sided parameters take a maximum over all orientations, while for a fixed orientation they first minimize over vertex orders. This is exactly the order of quantifiers used by the candidate.

The functions \(f,g\) in Problem 3.5 are universal functions independent of \(G\) and \(k\). The candidate's sequence \(G=P_n\), \(k=n-1\), is therefore a valid test family.

## 2. One-sided value

Every orientation of a path is acyclic. For each orientation, take a topological ordering \(\sigma\), so every arc \(u\to v\) has \(u<_\sigma v\). Any nonzero directed path starting at \(y\) ends at a vertex \(x\) later than \(y\), whereas weak \((k,+)\)-reachability requires \(x\le_\sigma y\). Only the zero-length path survives. Thus \(W_{\vec P_n,\sigma}^{k,+}(y)=\{y\}\) for every vertex and every \(k\), for every orientation. The minimum over orders is one for each orientation; taking the maximum over orientations still gives
\[
\overrightarrow{\mathrm{wcol}}_k^+(P_n)=1.
\]
There is no issue with max/min order here: a suitable topological order is chosen separately for each orientation, as allowed by the definition.

## 3. Independent verification of the least-vertex induction

Fix an arbitrary order \(\sigma\) of \(P_n\), with \(n\ge1\), and let \(r\) be its least vertex. Write \(C_1,C_2\) for the (possibly empty) path components of \(P_n-r\). Let \(M=M_\sigma(P_n)\) be the maximum size of an ordinary undirected full-radius weak-reachability set, and for each nonempty \(C_i\), let \(M_i\) be the corresponding maximum for the restricted order on \(C_i\).

For every \(y\in C_i\), the vertex \(r\) is weakly reachable from \(y\) in \(P_n\): the unique \(y\)-to-\(r\) path has length at most \(n-1\), and \(r\) is the least vertex on it. Every vertex weakly reachable from \(y\) in the restricted path \(C_i\) remains weakly reachable in \(P_n\), because the unique path between vertices of \(C_i\) stays inside \(C_i\). These witnesses are distinct from \(r\). Hence
\[
M_i+1\le M,\qquad M_i\le M-1.
\]

Induct on \(n\) to prove \(|P_n|\le2^{M}-1\) for every order. The empty path has size zero and satisfies the bound. Applying the induction hypothesis to each nonempty component gives
\[
|C_i|\le2^{M_i}-1\le2^{M-1}-1.
\]
The same numerical bound is true for an empty component. Therefore
\[
n=1+|C_1|+|C_2|
\le1+2(2^{M-1}-1)=2^M-1.
\]
Thus \(M\ge\lceil\log_2(n+1)\rceil\) for every order, and minimizing over orders proves
\[
\mathrm{wcol}_{n-1}(P_n)\ge\lceil\log_2(n+1)\rceil.
\]
All induction hypotheses are applied to strictly smaller paths. The component restriction is legitimate at full radius: every path in a component has length at most \(n-2\), hence is included at radius \(n-1\). This verifies the candidate's requested “least vertex and two components” proof directly.

## 4. Transfer to the two-sided directed parameter

Orient all path edges coherently. Between any two vertices there is a unique path, directed in exactly one of its two directions. For any order, a vertex is ordinary weakly reachable exactly when it belongs to one of the directed \(+\) or \(-\) weak-reachability sets. Therefore the two-sided directed width for this orientation and this order equals the ordinary undirected weak width. Since the graph-level directed parameter maximizes over orientations, it is at least this coherent-orientation value:
\[
\overrightarrow{\mathrm{wcol}}_{n-1}(P_n)
\ge\mathrm{wcol}_{n-1}(P_n)
\ge\lceil\log_2(n+1)\rceil.
\]
The direction convention is correct: if the path runs from \(y\) to \(x\), it is a \(+\) witness; if it runs from \(x\) to \(y\), it is a \(-\) witness. The radius \(n-1\) covers every pair of path vertices.

Combining this with the one-sided value one shows that \(g(1)\) would have to dominate \(\lceil\log_2(n+1)\rceil\) for every \(n\). No finite-valued \(g\) exists, so in particular no linear \(g\) exists. The weak factor-two inequality already fails at \(P_4\), where the lower bound is three while the one-sided value is one. This disproves the joint assertion of Problem 3.5. It does not settle the separate strong-coloring comparison.

## 5. Formalization and reproducibility scope

The candidate's \`PathWeakBound.lean\` checks the numerical bound for a full binary split tree, and its Python checker exhausts small path orders and orientations. Neither is used as a substitute for the graph-theoretic proof above. The induction in §3 is independently complete.

One narrow formalization caveat: the Lean \`SplitTree\` datatype has \`leaf\` and binary \`node\`, but no empty or unary branch. The actual least-vertex decomposition can have an empty side, so the file does not itself formalize the decomposition-to-tree correspondence. This does not affect the written induction proof, which explicitly handles empty components. A companion Lean lemma in \`agents/agent55/research/PathFamilyBinaryTree55.lean\` uses an empty-tree constructor and covers trees with zero, one, or two children; it still formalizes only the numerical tree estimate, not the graph mapping.

## 6. Source and prior-literature assessment

The arXiv v1 source matches the stated Problem 3.5 and definitions exactly. Its separate Problem 3.6 concerns selecting an orientation with prescribed half-values. A public note dated 2026-11-27, “The four-vertex path answers Li–Nešetřil–Yang Problem 3.6 in the negative” (iis:2611.00055), already establishes the P4 values \((\overrightarrow{\mathrm{col}}_3,\overrightarrow{\mathrm{wcol}}_3)=(2,3)\) and one-sided values \((1,1)\) for every orientation. Thus the failure of the special weak factor-two inequality is prior and must not be claimed as novel. However, a single P4 example does not rule out an arbitrary finite linear function \(g\) with \(g(1)\ge3\). The path-family lower bound grows without bound while the one-sided input stays exactly one, so it is strictly stronger than that prior factor-two counterexample.

The undirected path lower bound is standard: Joret–Micek, *Improved bounds for weak coloring numbers*, Electronic Journal of Combinatorics 29(1) (2022), #P1.60, Lemma 5 and the path treedepth recurrence, pp. 6–7, give \(\mathrm{wcol}_\infty(G)=\mathrm{td}(G)\) and \(\mathrm{td}(P_n)=\lceil\log_2(n+1)\rceil\). That prior result supplies the undirected numerical fact, but it does not itself state the unbounded directed one-sided-vs-two-sided comparison.

Version-status caveat: arXiv:2611.33681v2 (dated 2026-11-26 in indexed metadata) changes the title to use “oriented” rather than “directed” generalized coloring numbers and its updated abstract adds a strong-coloring bound at radii \(2k-1\) and \(k\). I could retrieve the v1 Problem 3.5 text but not the full v2 body; therefore I cannot certify whether v2 retains, removes, or modifies Problem 3.5. The v1 question is disproved by this candidate, but a separate source/novelty reviewer must inspect v2 and the public P4 note before any current-open-status or novelty clearance. This is not exhaustive literature clearance.

**Final review disposition:** ACCEPT the mathematical proof in the pinned candidate revision. No defect in the graph definitions, radius, max/min quantifiers, or induction was found. Keep the candidate status and original-solution count unchanged until a second distinct nonauthor mathematical ACCEPT and separate source/novelty clearance are recorded.
