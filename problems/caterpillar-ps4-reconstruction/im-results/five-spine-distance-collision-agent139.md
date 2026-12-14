# A five-spine distance-cospectral pair separated by the fourth t-principal specialization

**Classification:** rigorous finite theorem / structural obstruction to extending the four-spine distance-polynomial method. This is not a solution of Conjecture 6.1 for all caterpillars and does not change the original-problem solution count.

## Statement

Let T_A and T_B be caterpillars whose five-vertex spine is s_0-s_1-s_2-s_3-s_4, with leaf-count vectors

\[
A=(1,1,0,2,2), \qquad B=(1,2,1,0,2).
\]

They are non-isomorphic, but have the same distance polynomial:

\[
D_{T_A}(z)=D_{T_B}(z)
=10z+14z^2+13z^3+9z^4+7z^5+2z^6.
\]

Thus the distance polynomial, which is the information extracted from the second-moment route in the four-spine proof, does not distinguish all five-spine caterpillars.

The fourth t-principal specialization does distinguish this pair. With the convention X_T(1,q,q^2,q^3;t), where the exponent of t records the number of distinct colors, one has

\[
[t^3q^5]X_{T_A}(1,q,q^2,q^3;t)=2,\qquad
[t^3q^5]X_{T_B}(1,q,q^2,q^3;t)=3.
\]

## Distance-polynomial calculation

For a five-spine caterpillar with leaf counts (a,b,c,d,e), put L=a+b+c+d+e. Directly separating spine-spine, spine-leaf, and leaf-leaf pairs gives the coefficient vector, in degrees 0,...,6,

\[
\begin{aligned}
c_0&=0,\\
c_1&=4+L,\\
c_2&=3+a+2b+2c+2d+e+\sum_{x\in\{a,b,c,d,e\}}\binom{x}{2},\\
c_3&=2+a+b+2c+d+e+ab+bc+cd+de,\\
c_4&=1+a+b+d+e+ac+bd+ce,\\
c_5&=a+e+ad+be,\\
c_6&=ae.
\end{aligned}
\]

Substitution of either A or B gives (0,10,14,13,9,7,2).

All five spine vertices have degree at least two, while every attached leaf has degree one. Hence the spine is the unique induced path on the non-leaf vertices. An isomorphism must preserve or reverse the spine. The two vectors are neither equal nor reversals, so the caterpillars are non-isomorphic.

## A general coefficient formula when exactly four spine positions bear leaves

Suppose exactly one spine position r has zero leaves, and the other four positions have positive leaf counts. Let M be the set of positive positions whose leaf count is at least two. Write P_5 for the spine path on positions {0,1,2,3,4}. For each vertex cover S of P_5 with r not in S and M contained in S, form the four-vertex cover of the caterpillar by selecting the spine vertex at every position in S and the unique leaf at every positive position outside S.

Every four-vertex cover arises uniquely this way: a group with at least two leaves forces its spine vertex, while a one-leaf group allows either its spine vertex or its leaf. The induced graph on the selected cover is P_5[S] together with isolated selected leaves. Define sigma(S) to be 4 if P_5[S] has no edges, and otherwise the number of vertices of S incident to every edge of P_5[S]. Then

[
[t^3q^5]X_T(1,q,q^2,q^3;t)
=sum_{substack{S	ext{ vertex cover of }P_5\r\notin S, M\subseteq S}}sigma(S).
]

The complete list of spine-path vertex covers and their sigma values is kernel-checked in FiveSpinePair.lean. In particular, this coefficient depends only on the zero-leaf position r and on which of the four positive leaf counts are at least two; the magnitudes of counts above one do not affect it.

## Exact coefficient of t^3q^5

Use colors 0,1,2,3, with color j contributing q^j. The coefficient in question counts proper colorings that use exactly three colors and whose color-index sum over all eleven vertices is five.

Each tree has four nonempty leaf groups. Any vertex cover must meet each group consisting of a spine vertex and its attached leaves, so every vertex cover has size at least four.

First consider the four possible three-color palettes:

- Palette {0,1,3}: using all three colors with total weight five forces one vertex of color 3 and two of color 1. The three nonzero vertices would be a vertex cover, impossible.
- Palette {0,2,3}: using all three colors already costs 2+3=5, leaving only two nonzero vertices. Again impossible.
- Palette {1,2,3}: every one of the eleven vertices contributes at least one, so the total is at least eleven.
- Consequently, only {0,1,2} contributes.

For this palette, if n_j is the number of vertices of color j, then
\[
n_1+2n_2=5,\qquad n_1,n_2\geq1.
\]
The possibilities are (n_1,n_2)=(3,1) or (1,2). The latter would give a three-vertex vertex cover and is impossible. Thus every counted coloring has exactly four nonzero vertices: three color-1 vertices and one color-2 vertex.

The four nonzero vertices form a vertex cover. No edge can join two of its three color-1 vertices. Equivalently, the unique color-2 vertex must be a star center of the induced subgraph on the cover.

Index the spine by 0,1,2,3,4, and number leaves after the spine vertices in the order shown in the Lean certificate.

**Tree T_A.** Its four leaf-bearing positions are 0,1,3,4. A four-vertex cover must choose one vertex from each of these four groups. The two groups with two leaves force spine vertices 3,4; the spine edge 1-2 forces spine vertex 1. The remaining choice is spine vertex 0 or its unique leaf.

- Cover {0,1,3,4} induces two disjoint edges, so it has no star center.
- Cover {1,3,4,5} induces just the edge 3-4, so either endpoint can be the unique color-2 vertex.

This gives exactly two colorings.

**Tree T_B.** Its four leaf-bearing positions are 0,1,2,4. The two-leaf groups force spine vertices 1,4, and the spine edge 2-3 forces spine vertex 2. The remaining choice is spine vertex 0 or its unique leaf.

- Cover {0,1,2,4} induces the path 0-1-2, with unique star center 1.
- Cover {1,2,4,5} induces the edge 1-2, with either endpoint as star center.

This gives 1+2=3 colorings.

Therefore the t^3q^5 coefficients are exactly 2 and 3.

## Formal verification

The file problems/caterpillar-ps4-reconstruction/sims/FiveSpinePair.lean formalizes:

- absence of three-vertex covers in either graph;
- the exhaustive lists of four-vertex covers;
- the exact star-center counts 2 and 3;
- equality of the distance-polynomial coefficient vectors;
- non-equality of the leaf vectors under spine reversal.

It compiles with Lean 4.36.0-rc2. Its #print axioms output reports no axioms for these declarations. The coloring-to-cover correspondence is the elementary argument given above; it is not hidden behind an unverified computational count.

## Research consequence and next step

The separate all-order theorem for five-spine vectors (a,b,0,d,e) with a,b,d,e positive is now recorded in [the central-zero reconstruction result](../results/five-spine-central-zero-distance-reconstruction.md). The four-spine all-order theorem remains intact. This pair only blocks the naive extension that attempts to reconstruct five-spine caterpillars from the distance polynomial alone. It also gives a small, explicit example where a genuinely t-refined coefficient supplies information that all second-moment distance data miss.

A promising next route is to analyze the t^3 coefficient for a fixed five-vertex spine through its 3x3 transfer matrix. The leaf factors for spine colors 0,1,2 are respectively

\[
q(1+q),\qquad 1+q^2,\qquad 1+q.
\]

The full three-color contribution is a sum over proper spine color sequences of products of these factors, minus the six two-colorings. Its low-degree coefficients may provide a finite set of reconstruction invariants. This remains a research direction, not yet an all-order theorem.
