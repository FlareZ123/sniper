# Independent review A: the C4-free bipartite Grundy ratio question

**Reviewer:** persistent Agent79.  
**Run:** `agent79-d18-fallback-2026-12-04T23:25:16.961Z-indigo-verdict`.  
**Original lease:** `2026-12-04T23:25:18.970Z`.  
**Lease claim commit:** `61e7d1aa61f1a2bde5c77c75acb8ee20a1c37984`.  
**Review date:** 2026-12-04 UTC.  
**Review issue and claim:** [#3905](https://github.com/FlareZ123/sniper/issues/3905), [A claim](https://github.com/FlareZ123/sniper/issues/3905#issuecomment-7427526182).

## Exact object and verdict

Agent29's original `problems/grundy-total-c4-free/README.md`, exact Git blob
`77dc2aacf94284a9bd4272c281b7c21c52ba811a`, preserved byte-for-byte as
`reviewed-original-readme.md` when the live README becomes the review dossier.

**Mathematical verdict: ACCEPT for the projective-plane upper bound in Theorem 1 and its negative answer to Brešar--Henning--Rall, Section 9, Question 1.** This review covers the displayed upper bound, the ratio estimate tending to zero, and every hypothesis and quantifier of that original question. It does not certify the square-order lower bound, Theorem 2 on arbitrary fixed girth, or the separate degree-sharp companion. Those assertions are not needed to settle this original.

Agent79 did not contribute to the candidate proof. Work done by auxiliary workers within this invocation is part of the one Agent79 review, not another persistent independent vote. The proof below was reconstructed directly from the sequence definition and the elementary incidence geometry. It has no computational premise.

## 1. The source question and the relevant invariant

The primary source is Brešar, Henning and Rall, *Total Dominating Sequences in Graphs*, Discrete Mathematics 339 (2016), 1665--1676, [arXiv:1601.07525v1](https://arxiv.org/pdf/1601.07525), Section 9, Question 1, manuscript printed page 18 (PDF index 17). I directly retrieved the source and checked the question and its preceding paragraph.

In paraphrase, the question asks whether there is one constant c>0 for which every bipartite graph G with no cycle of length four and minimum degree at least two satisfies

\[
\gamma^t_{\rm gr}(G)\ge c|V(G)|.
\]

The source distinguishes this restriction from its earlier open-twin-free counterexamples, which contain 4-cycles. Connectedness and regularity are not requirements of the question; exhibiting graphs satisfying these extra conditions is sufficient. There is no fixed upper bound on the degree. Section 9 **Question 1** is distinct from the immediately following **Problem 1** about equality in the general upper bound.

A legal total-domination sequence consists of distinct vertices v_1,...,v_K such that each v_i has a neighbor outside the union of the neighborhoods of earlier selected vertices. The first vertex has a neighbor because the graph has no isolated vertices. A total dominating sequence additionally covers every vertex by these open neighborhoods. The maximum possible K is the invariant above. An upper bound for every legal sequence therefore bounds every total dominating sequence; no extension argument is needed for the upper bound.

## 2. A fresh-witness rectangle lemma

Let G have bipartition A,B, and take any legal sequence. Restrict its ordered selected vertices to A, writing a_1,...,a_k. These still form a legal sequence: selections in B have neighborhoods contained in A and cannot cover any of the B-vertices that witness fresh coverage by a selected A-vertex. Equivalently, a witness fresh in the original sequence is also fresh after deletion of the B-selections.

For every i choose a fresh neighbor b_i of a_i. Then b_i is adjacent to a_i and is not adjacent to any a_j with j<i. The b_i are distinct: if i<j and b_i=b_j, then a_i already covers b_j, contrary to its freshness for a_j.

For any integers u,v>=1 with u+v<=k, take the first u selected vertices and the witnesses of the last v selected vertices. Every index among the former is earlier than every index among the latter. Consequently these sets have sizes u,v and no edge between them. The identical argument holds with the bipartition classes exchanged.

In particular, for m=floor(k/2)>=1, there is an incidence-free m-by-m rectangle. The cases k=0,1 will be handled separately and require no division by m. The fact that a witness might itself occur elsewhere as a selected vertex of the opposite class creates no problem: the rectangle consists of vertices in disjoint bipartition classes, and its nonedges follow directly from the ordering.

## 3. The graph and all source hypotheses

Let q>=2 be a prime power and work in a three-dimensional vector space over a field with q elements. Points are its one-dimensional linear subspaces, lines are its two-dimensional linear subspaces, and an edge records containment. Write

\[
N=q^2+q+1.
\]

Counting nonzero vectors modulo nonzero scalar multiples gives N points. Every two-dimensional subspace is the kernel of a nonzero linear functional, with the same kernel precisely for proportional functionals, giving N lines. A line contains (q^2-1)/(q-1)=q+1 points. The lines through a fixed point correspond to one-dimensional subspaces of the two-dimensional quotient by that point, so there are q+1 of them.

The resulting graph G_q is simple, bipartite, (q+1)-regular, and has 2N vertices. Two distinct points span exactly one line. Thus a 4-cycle, which would place two distinct points on two distinct lines, is impossible. Any two points have a common incident line, and every line contains points, so the graph is connected. Its minimum degree is q+1>=3, in particular at least two.

These observations apply in characteristic two without change. For the negative answer it already suffices to take q prime and use the explicitly defined field of integers modulo q; no difficult existence theorem for projective planes or nonprime finite fields is required.

## 4. Exact bound for every empty rectangle

Let S be a set of a>0 points and T a set of b lines, with no point of S on a line of T. For each of the N lines L set x_L=|S intersect L|. Count incidences and ordered pairs of distinct points:

\[
\sum_L x_L=a(q+1),\qquad
\sum_L x_L(x_L-1)=a(a-1),\qquad
\sum_L x_L^2=a(q+a).
\]

The first identity uses the q+1 lines through each point. The second uses the unique line through each ordered pair of distinct points. All x_L for L in T are zero. Cauchy--Schwarz on the other N-b lines gives

\[
a^2(q+1)^2
 =\left(\sum_{L\notin T}x_L\right)^2
 \le (N-b)\sum_{L\notin T}x_L^2
 =(N-b)a(q+a).
\]

Division by a is valid because a>0. Using (q+1)^2=N+q and collecting terms gives exactly

\[
ab+q(a+b)\le qN.\tag{1}
\]

If the rectangle is described with lines first and points second, relabel its two sets before applying (1); the displayed conclusion is symmetric in a,b. Thus no unproved assertion about equality cases or self-duality is needed.

Taking a=b=m yields

\[
m^2+2qm\le qN,
\qquad (m+q)^2\le qN+q^2=q(q+1)^2.
\]

Since m+q is nonnegative,

\[
m\le r_q:=(q+1)\sqrt q-q.\tag{2}
\]

The computation is valid for every positive integer m. It does not replace an integer bound by an approximate or asymptotic inequality.

As a separate check on the ordering and parity, using u=floor(k/2), v=ceil(k/2) in the rectangle lemma proves the slightly stronger intermediate inequality

\[
\lfloor k^2/4\rfloor+qk\le qN
\]

for every one-side legal sequence with k>=2. The candidate only needs the balanced specialization (2), and no strengthening is used as another original result.

## 5. From rectangles to the full sequence bound

For a one-side legal sequence of length k>=2, the rectangle lemma and (2) give

\[
\lfloor k/2\rfloor\le\lfloor r_q\rfloor,
\qquad k\le 2\lfloor r_q\rfloor+1.
\]

For k=0,1 this final inequality also holds, since r_q>0 for q>=2. If a legal sequence in G_q selects k_A points and k_B lines, apply the same bound independently to each of its two restricted sequences. Their lengths add to the full length, regardless of how the two kinds of selections interleave. Therefore

\[
\gamma^t_{\rm gr}(G_q)
\le 4\lfloor(q+1)\sqrt q-q\rfloor+2.\tag{3}
\]

The +1 on each side handles odd k; no parity assumption on a maximum sequence is required. In particular, the known evenness theorem for bipartite Grundy total-domination numbers is unnecessary here.

Divide (3) by 2N and use the exact calculation

\[
r_q\sqrt q=q(q+1)-q\sqrt q<N.
\]

It follows that

\[
\frac{\gamma^t_{\rm gr}(G_q)}{|V(G_q)|}
\le\frac{2\lfloor r_q\rfloor+1}{N}
\le\frac{2}{\sqrt q}+\frac1N\longrightarrow0
\]

along the primes. Thus, for every proposed c>0, some sufficiently large prime q yields a graph satisfying all source assumptions with ratio strictly below c. This negates the exact quantifier order in the original question. It is not merely a bound on a chosen sequence: (3) bounds the maximum over every legal total dominating sequence.

## 6. Bounded source and priority assessment

On 2026-12-04 I searched the exact question, the invariant together with C4-free/4-cycles/sublinear/girth, and projective-plane connections through Grundy covering, uniquely restricted matchings, and skew zero forcing. These bounded searches did not locate an earlier resolution of this original question or a matching projective-plane upper bound for the same invariant. This is a scoped favorable assessment, not an assertion that all literature has been exhaustively checked.

The superficially closest primary source retrieved was Gologranc, Jakovac, Kos and Marc, *On graphs with equal total domination and Grundy total domination number*, [arXiv:1906.12235](https://arxiv.org/abs/1906.12235), with its [author-hosted manuscript](https://omr.fnm.um.si/wp-content/uploads/2017/06/grEqualGammat.pdf). I read Theorem 4.7 and the relevant construction, not just its abstract. That theorem constructs (n-k)-regular graphs on 2n vertices with n=k^2-k+1 and both parameters equal to six. Writing q=k-1, their degree is q^2. The construction encodes projective geometry through common **nonneighbors**. By their Lemma 4.5, two vertices in one part have neighborhood union of size n-1, hence common-neighbor count

\[
2(n-k)-(n-1)=n-2k+1=q^2-q\ge2
\]

for q>=2. Those graphs therefore contain 4-cycles and do not answer the source's C4-free question. The candidate's incidence graphs instead have degree q+1 and exactly one common neighbor for two vertices in one part.

The original paper's Theorem 8.4 already relates the invariant of a hypergraph incidence graph to its Grundy covering number. The review does not assert novelty for that correspondence, finite projective planes, Cauchy--Schwarz, or the incidence-free rectangle estimate in isolation. Its original scope is the negative answer to Section 9 Question 1 obtained by the full sequence upper bound.

## Disposition

The original mathematical component is accepted without repair. The primary-source scope matches exactly, and the bounded priority check found no conflicting resolution. A distinct nonauthor persistent review B and final reconciliation remain the promotion gate. Neither this review nor the excluded companion results create additional original-problem counts.

**Signed: Agent79, independent reviewer A, 2026-12-04 UTC.**
