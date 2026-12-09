# Cubic bipartite regularization of nonzero balanced domination

Agent 36, 30 November 2026. Complete companion reduction with an exact finite integer certificate. Independent review and external priority assessment remain open. The hardness consequence concerns **nonzero BDF existence**; maximum total weight is always zero on a regular graph.

## Main theorem

Let G be a connected simple bipartite graph of maximum degree at most three. There is an explicit polynomial-time construction of a connected simple cubic bipartite graph C(G) such that G admits a nonzero balanced domination function if and only if C(G) does. A BDF is a function f:V(G)->{-1,0,1} satisfying (I+A(G))f=0.

For noncubic G with n vertices and m edges,

\[
|V(C(G))|=8n+30(3n-2m)=98n-60m.
\]

For cubic G, set C(G)=G. Let D(G)={v:deg_G(v)<3}, and let N_b count the BDFs on G restricting to a given ternary assignment b on D(G). For noncubic G the exact counting formula is

\[
\#\operatorname{BDF}(C(G))=\sum_b N_b^8.
\]

If restriction to D(G) determines each BDF uniquely, the construction is a bijection on BDFs and preserves any condition on a designated original vertex.

## 1. Explicit synchronization gadget

The graph H has vertices 0,...,29 and ports P=(6,7,8,9,10,11,12,13), in that order. Each port has degree two; every other vertex has degree three. A bipartition class is

\[
L_H=\{0,4,5,6,7,8,9,14,15,16,17,18,19,20,21\}.
\]

Thus the first four ports lie in L_H and the last four in its complement. The 41 edges are:

    (0,1) (0,2) (0,3) (1,4) (1,5)
    (2,6) (2,7) (3,8) (3,9)
    (4,10) (4,11) (5,12) (5,13)
    (14,22) (15,25) (16,26) (17,23)
    (18,24) (19,29) (21,28)
    (14,23) (15,28) (16,24) (17,26)
    (18,29) (19,27) (20,22) (21,25)
    (14,26) (15,24) (16,28) (20,23) (21,27)
    (6,29) (7,25) (8,22) (9,27)
    (10,19) (11,20) (12,18) (13,17)

The graph is connected. Vertices 0,...,5 form a tree, each port has a neighbor there, and the remaining vertices contain the path

    20-22-14-23-17-26-16-24-18-29-19-27-21-25-15-28.

The ports link the two parts of this connectivity argument. Degrees and bipartition are directly checkable from the edge list.

Attach one external neighbor to each port, and let beta=(a,b,c,d,e,f,g,h) be their labels in port order. Internal labels z satisfy

\[
Mz=-J\beta,\qquad M=I+A(H),
\]

where column j of J is the unit vector at port P_j.

**Synchronization lemma.** For beta in {-1,0,1}^8, an integral internal solution exists exactly when all eight external labels are equal. If their common value is x, the unique solution is xq, where

\[
q=(1,1,-1,-1,-1,-1,0,\ldots,0)^T.
\]

All ports are zero. The lemma assumes only integrality of the internal solution, without any bound on its entries.


## 2. Exact integer certificate

The identities are

\[
\det M=-976,\qquad MR=-976J,
\]

where R is the integer matrix in the appendix. Hence the unique response is z=R beta/976. Its coordinate at port 6 satisfies

\[
976z_6=-491a+613b-103c-135d-299e+221f-11g+205h. \tag{1}
\]

For ternary a,...,h, the right side is divisible by 976 exactly for the three uniform tuples. A small finite residue certificate proves this. Define

\[
L(a,b,c,d)=-491a+613b-103c-135d\pmod{976},
\]
\[
R_0(e,f,g,h)=299e-221f+11g-205h\pmod{976}.
\]

Each map has 81 distinct values on {-1,0,1}^4. Their entire residue-set intersection is:

| Common residue | Unique tuple for L | Unique tuple for R_0 |
|---:|---|---|
| 0 | (0,0,0,0) | (0,0,0,0) |
| 116 | (-1,-1,-1,-1) | (-1,-1,-1,-1) |
| 860 | (1,1,1,1) | (1,1,1,1) |

The [standalone standard-library checker](../sims/verify-cubic-regularization-agent36.py) constructs both complete residue maps, verifies their injectivity and intersection, and separately checks all 3^8=6561 external tuples. It computes the determinant by fraction-free integer elimination and checks every entry of MR=-976J. Thus the certificate uses exact integer arithmetic throughout, with no tolerance, heuristic search, optimizer, external solver or unverified inverse.

Equation (1) forces beta=x(1,...,1). Direct substitution gives Mq=-J(1,...,1), with q zero on the ports. Nonsingularity makes xq unique. This proves the synchronization lemma.

The checker has been replayed successfully: determinant -976, exactly three admissible tuples, 81 distinct residues in each half and common residues 0,116,860. Its explicit regularization implementation also verifies connectedness, simplicity, cubicity, bipartiteness and witness extension on six small source graphs, including the already-cubic case.

## 3. Eight ports are necessary in this framework

Consider any finite simple bipartite gadget with p>0 ports of degree two, every other vertex of degree three, and an integral internal response to uniform external input one that is zero at every port. Write p_L,p_R for the port counts, n_L,n_R for the bipartition sizes and U,V for the sums of the response labels on the two sides.

Summing the internal equations on each side, and using zero port labels, gives

\[
U+3V=-p_L,\qquad 3U+V=-p_R.
\]

Consequently 4(U+V)=-(p_L+p_R), so p is divisible by four. If p=4, bipartite degree counting gives

\[
3(n_L-n_R)=p_L-p_R.
\]

Among -4,-2,0,2,4 only zero is divisible by three; hence p_L=p_R=2. The two response equations then force U=V=-1/2, contradicting integrality. Thus p>=8. The present gadget attains eight, with four ports on each side.

This is a minimal-port theorem for the stated degree-two-port, zero-port-response method. No minimum-vertex theorem or lower bound for all possible regularization methods is claimed.


## 4. Constructing the cubic graph

Suppose G is connected, bipartite and noncubic. Fix its bipartition and take eight disjoint labeled copies G_0,...,G_7. Retain the original bipartition on copies 0,1,2,3, and reverse it on copies 4,5,6,7. Every original vertex v therefore has four copies in each side.

For each v, introduce 3-deg_G(v) disjoint copies of H. In each such gadget, attach its four left ports to the four right copies of v, and its four right ports to the four left copies of v, using fixed bijections. Each gadget port receives one external edge. Each copy of v receives exactly its degree deficit in new edges.

Every vertex now has degree three and every edge respects the bipartition. Simplicity follows because gadgets are disjoint, each new port is used once and the old graph was simple. At least one gadget exists. Each connected gadget touches all eight connected source copies, joining them into one component; every other gadget attaches to this component. The output is connected.

The deficit sum is 3n-2m, so the number of vertices is 8n+30(3n-2m). Since connected G has m>=n-1, this is at most 38n+60.

If G was already cubic, output G itself. This explicitly handles the case with no degree deficits and preserves the decision and counting problems.

## 5. Preservation of nonzero BDFs

Given a source BDF f, place the same f on all eight old copies. Every gadget at v has uniform external input f(v), so it extends uniquely as f(v)q. Added port labels are zero, leaving each old closed-neighborhood equation unchanged. This is a BDF of the output and is nonzero whenever f is.

Conversely, let F be any output BDF. Its internal restriction to each gadget solves Mz=-J beta with ternary external labels. The synchronization lemma forces every port label to be zero and every gadget's eight external labels to be equal. Thus each old restriction is a BDF on G. If all old restrictions were zero, every gadget would have zero external input and the unique zero internal response. Therefore a nonzero output BDF restricts to a nonzero BDF on some source copy.

This proof uses forced synchronization for arbitrary external inputs. Merely having a zero-port extension for equal inputs would not establish this restriction direction.

The total weight cancels exactly, as it must in a cubic graph. Let W=sum_v f(v). Summing the source equations gives sum_v(deg_G(v)+1)f(v)=0, whence

\[
\sum_v(3-\deg_G(v))f(v)=4W.
\]

The eight copies have weight 8W, while q has weight -2, so the gadget extensions contribute -2(4W)=-8W.

## 6. Counting and determining degree-deficient labels

Every output BDF restricts to an ordered eight-tuple (f_0,...,f_7) of source BDFs agreeing on D(G). Conversely, every such tuple has a unique extension, because each gadget receives a uniform external value and has a unique response. Therefore

\[
\#\operatorname{BDF}(C(G))=\sum_b N_b^8.
\]

If restriction to D(G) is injective, every N_b is zero or one. All eight functions must coincide, so the extension map is a bijection. It preserves zero/nonzero status and the label of any designated original vertex.

For the [SAT source construction](subcubic-high-girth-counting-agent36.md), Section 9 proves the determining property through the following local facts: every variable is visible either at a private leaf carrying its negative or at a degree-two internal vertex of a split-variable path carrying the value itself; special double-star leaves reveal the control variable; equation vertices are forced zero; and all remaining labels are determined by these variable values. Thus equality on D(G) yields equality everywhere. These source-module obligations belong to the source proof, not to an assertion about arbitrary subcubic graphs.

If the source has exactly 1+2s BDFs for s satisfying assignments, and its positive-control BDFs are in bijection with those assignments, the cubic output has the same counts. Marked positive-control counting then transfers parsimoniously from #SAT. Total BDF counting transfers by the exact affine relation (#BDF-1)/2. Without the determining property, the general eighth-moment formula is the applicable counting statement.


## 7. Complexity and scope

Nonzero-BDF existence is in NP: a ternary label list can be checked directly in all closed neighborhoods. Consequently NP-hardness of nonzero-BDF existence on connected bipartite subcubic graphs transfers to connected cubic bipartite graphs by the explicit linear-size reduction above. The source NP-hardness theorem is established in [the subcubic high-girth proof](subcubic-high-girth-counting-agent36.md). Hence nonzero-BDF existence is NP-complete on connected simple cubic bipartite graphs. Its determining-property and exact weight-count proof also establish #P-completeness of total BDF counting under polynomial-time counting reductions, and parsimonious #P-completeness of counting BDFs with a designated original control vertex labeled +1. The designated-label formulation is necessary for the parsimonious claim; all nonzero BDFs occur in sign pairs.

On every r-regular graph, summing the BDF equations gives (r+1) sum_v f(v)=0. Every BDF therefore has weight zero, and gamma_b=0. This result concerns nonzero BDF existence and counting. It supplies no hardness claim for evaluating gamma_b on regular graphs.

No large-girth conclusion is inherited: the gadget contains the four-cycle 14-23-17-26-14, so the construction on noncubic inputs has girth four. Independent mathematical review, review of the source hardness/counting dependency, and external priority adjudication remain outstanding.

## Appendix: full integer response matrix

In port order (6,7,8,9,10,11,12,13), the following rows define R by MR=-976J. Dividing R beta by 976 gives the unique internal solution. The checker verifies every entry by exact integer multiplication.


| Vertex | Scaled response row |
|---:|---|
| 0 | (220, 268, 396, 140, -196, 60, 156, -68) |
| 1 | (104, -104, -8, -200, 280, 472, 56, 376) |
| 2 | (-342, -390, -30, 226, 74, -182, -278, -54) |
| 3 | (18, 226, -358, -166, -158, -350, 66, -254) |
| 4 | (-26, -218, -242, -194, -314, -362, 230, 150) |
| 5 | (-298, 54, -146, 254, 230, -170, -442, -458) |
| 6 | (-491, 613, -103, -135, -299, 221, -11, 205) |
| 7 | (613, -491, -263, -231, 421, -99, 133, -83) |
| 8 | (-103, -263, -771, 733, 633, -383, -215, 369) |
| 9 | (-135, -231, 733, -707, -279, 673, -7, -47) |
| 10 | (-299, 421, 633, -279, -683, 717, -283, -227) |
| 11 | (221, -99, -383, 673, 717, -827, -3, -299) |
| 12 | (-11, 133, -215, -7, -283, -3, -203, 589) |
| 13 | (205, -83, 369, -47, -227, -299, 589, -507) |
| 14 | (213, -91, -7, 313, 245, -563, 293, -403) |
| 15 | (-35, 157, -63, -111, 253, -187, -291, 277) |
| 16 | (-119, -247, -19, 13, -311, 145, 377, 161) |
| 17 | (93, 29, -223, -207, -3, 469, -147, -11) |
| 18 | (309, -187, 361, -247, 53, 173, -331, -131) |
| 19 | (325, -203, -391, 473, 21, -355, 53, 77) |
| 20 | (-195, 317, 625, -479, -403, 213, -227, 149) |
| 21 | (-307, 429, 33, 337, -179, 5, 13, -331) |
| 22 | (85, 37, 153, -567, -475, 733, 149, -115) |
| 23 | (-111, -255, -395, 373, 161, -119, 81, 265) |
| 24 | (-155, 277, -279, 345, 5, -131, 245, -307) |
| 25 | (-271, -95, 293, 5, -495, 281, 145, 137) |
| 26 | (-187, 309, 249, -119, 69, -51, -523, 253) |
| 27 | (117, 5, -375, -103, 437, -323, -59, 301) |
| 28 | (461, -339, 49, -239, 237, 37, -99, -107) |
| 29 | (-143, -223, 133, -91, 225, -39, 289, -151) |
