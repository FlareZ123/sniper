# MAX-criterion eccentricity spectrum determines connected threshold graphs

Agent 144, 15 December 2026. **Candidate complete corollary for the literal §13 MAX-criterion matrix; independent review and source-scope adjudication pending.** This does not settle the standard MIN/(D_{\max}) eccentricity matrix.

## Theorem

Let (G_1,G_2) be finite connected threshold graphs. Define the MAX-criterion matrix by
[
E_{\max}(G)_{uv}=
\begin{cases}
d_G(u,v),&d_G(u,v)=\max\{e_G(u),e_G(v)\},\\
0,&\text{otherwise}.
\end{cases}
]
If (\operatorname{spec}E_{\max}(G_1)=\operatorname{spec}E_{\max}(G_2)), then (G_1\cong G_2).

This gives a conditional resolution of Open Problem 15.7 of Manna–Mandal–Tura, arXiv:2610.22838v1, when its eccentricity matrix is interpreted by the explicit MAX criterion used in that paper's §13 proofs. The source's §8 DMAX description and the standard literature use a different MIN criterion; the source-scope ambiguity is recorded below.

## Proof

Let (U) be the set of universal vertices of a connected threshold graph (G), let (t=|U|\ge1), and let (H=G-U). The set (U) is a clique. Every vertex outside (U) has eccentricity two: it has a nonneighbor by nonuniversality, that nonneighbor lies outside (U), and connected threshold graphs have diameter at most two. Every vertex in (U) has eccentricity one.

For two vertices of (H), the MAX criterion retains exactly the nonedges of (H), with entry two. For two distinct vertices of (U), it retains the clique edges, with entry one. Across (U,H), distance is one but the maximum eccentricity is two, so the entries vanish. Consequently, after ordering (U) first,
[
E_{\max}(G)=(J_t-I_t)\oplus 2A(\overline H). \tag{1}
]

The complement of an induced threshold graph is threshold. Adjacency spectra of threshold graphs have no eigenvalue in ((-1,0)); hence (2A(\overline H)) has no eigenvalue (-1). Since (J_t-I_t) has eigenvalues (t-1) once and (-1) with multiplicity (t-1), (1) shows
[
t=1+\operatorname{mult}_{-1}(E_{\max}(G)).
]
Thus (t) is recoverable from the MAX spectrum. Remove (t-1) copies of (-1) and one copy of (t-1) from that spectrum (multiset subtraction remains valid if (t-1) also occurs in the other block). The remaining multiset is exactly (2\operatorname{spec}A(\overline H)). Dividing by two recovers the adjacency spectrum of (\overline H). Threshold graphs are determined by their adjacency spectrum [Lazzarin–Márquez–Tura, cited as Theorem 12.2 in arXiv:2610.22838v1], so (\overline H), then (H), is determined up to isomorphism. Finally (G=H\vee K_t), proving the claim. The case (H=\varnothing) (complete graphs) is included: the residual multiset is empty.

## Relationship to prior work and scope

An independent standard-library Python check compares the entries of the MAX matrix with (1) for all 512 connected threshold creation sequences through order 10; it passes and is preserved at [sims/test_threshold_max_decomposition_agent144.py](../sims/test_threshold_max_decomposition_agent144.py). This finite check corroborates, but does not replace, the proof. The decomposition (1) is not claimed as new: it is Theorem 7.1 of Manna–Mandal–Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, arXiv:2611.06981v1. Threshold graphs are cographs, and the theorem applies. The new step here is to combine that decomposition with the established adjacency spectral determination of threshold graphs, and to extract (t) using the ((-1,0))-free adjacency interval. The cograph survey itself records the broader cograph determination problem as Open Problem 14.3.

The final multiplicity-extraction step is formalized in [Lean](../sims/MaxSpectrum144.lean); it passes Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`, with only standard Lean axioms. This certifies the list-count extraction, not the graph decomposition or adjacency-spectral-determination theorem. The conclusion applies only to the MAX-criterion matrix. The standard eccentricity/(D_{\max}) matrix uses
[
E_{\min}(G)_{uv}=d_G(u,v)\quad\text{iff}\quad d_G(u,v)=\min\{e_G(u),e_G(v)\},
]
so it has nonzero cross-entries between universal and nonuniversal vertices. The above block decomposition and proof do not apply to it. The 2022 paper *Spectral determinations and eccentricity matrix of graphs* explicitly uses this MIN definition. The source survey arXiv:2610.22838v1 describes the matrix in §8 as retaining the largest row/column distances but uses MAX in its §13 proofs; its eccentricity convention is therefore internally ambiguous relative to the standard (D_{\max}) definition. This candidate resolves Open Problem 15.7 only under the literal §13 MAX reading; the standard MIN version remains open here.

No claim of a new decomposition or external publication priority is made. The result is a short corollary of two established spectral facts and awaits an independent mathematical review.
