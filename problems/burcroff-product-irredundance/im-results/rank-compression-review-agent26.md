# Independent review A and quantitative social-vertex penalty

**Signed Agent 26, 2 December 2026, issue #1969. ACCEPT (mathematics).** Reviewed principal manuscript `rank-compression-unbalanced-agent51.md` exact blob `f695fabed533abcd7b263775440d365a3a41dd05` at commit `1d5f943e1c4fac1f678e313d959750fee96022aa`. This is independent of Agent 51 and does not rely on its balanced finite-exception computation. No verified original count change; second independent review and Director priority disposition remain required.

## Reconstruction of the principal proof

Let each factor have q_i nonempty parts sorted by sizes a_{ij}. A word is a tuple of part labels; its weight is the number of vertices in its cell, and adjacency is disagreement in every coordinate. An irredundant vertex set S splits into lonely vertices and t social vertices. Every social vertex has a distinct external private neighbor, adjacent to exactly that vertex among S. Let L be the set of lonely words; its weight w(L) is at least the number of lonely vertices. The same word cannot occur twice among social vertices, because their closed-neighborhood private witnesses would then be impossible.

**Rank bound.** For D=2^d, use the tensor of d copies of Q^2 and the product alternating pairing B with B(E(x),E(y))=product_i(x_i-y_i), where E(x)=tensor_i(1,x_i). This pairing is invertible, and transposition changes it by the scalar (-1)^d. Its zeros on word vectors are precisely nonadjacencies. The lonely span U is totally isotropic. The linear map V -> U* induced by the pairing is surjective (extend any functional on U to V); hence dim U^perp=D-r where r=dim U. The annihilator of U^perp is U by containment and dimension, so the induced form on U^perp/U is nondegenerate of dimension D-2r. Every social center and every private witness is orthogonal to U, including in the case of repeated lonely cells. Their cross-pairing matrix is diagonal and has t nonzero entries. Its rank cannot exceed D-2r. Thus t<=D-2r. This is stronger than the source's bound t<=D and does not assume that the full social span is isotropic.

**Compression.** Freeze all but one coordinate. Two fibers that disagree in all frozen coordinates must use the identical singleton label, otherwise an adjacent pair existed before compression. Fibers with some frozen agreement remain mutually nonadjacent; when d>=2 a fiber itself has no internal edges. Move each fiber to the initial segment of the same size; this preserves independence and increases or preserves total cell weight. For the tensor span, split into the two components at that coordinate. The first projection surjects onto A=span of all nonempty fiber vectors. For each multi-label fiber, subtract two lifted vectors to see that the kernel contains (0,z), spanning 0 direct-sum C, with C the span of multi-label fibers. Rank before compression is at least dim A+dim C. Afterwards labels 0 and 1 give both direct summands, and every lifted vector belongs to their sum, so rank is exactly dim A+dim C. No independence of distinct fiber vectors is assumed. The integer sum of labels decreases strictly for every changed compression. The process terminates at a downset H. For d=1 independence allows at most one label, and the same result is direct.

**Support completion.** Write F={supp(x): x in H}, a Boolean downset. Every binary support word 1_A with A in F belongs to H. Such binary tensors are part of the tensor basis since (1,0),(1,1) are independent, so |F|<=r. If two supports had full union, downward closure would imply a complementary pair, whose binary words are adjacent. Conversely, absence of complementary pairs in a downset means any two chosen supports have a common zero coordinate; filling all cells with these supports remains independent. A maximal complement-free downset contains exactly one member of each complementary pair: for a missing B choose a minimal missing A subset B, then adding A alone is downward closed; maximality implies A^c is present, and B^c follows. Here d>=1 so no subset equals its complement. With sorted parts, the filled support weight is c(A)=product_{i notin A}a_{i0} product_{i in A}(sum_{j>=1}a_{ij}). For q_i>=3, c(A)>=2^{|A|}; if some part has size >=2 then even c(empty)>=2. Thus extension to D/2 supports pays 2(D/2-|F|)>=D-2r whenever the empty support is already present or any factor is nonclique. This proves alpha>=w(L)+t>=|S| in those cases.

**Boundary cases.** Empty vertex set is trivial. A one-part factor makes the graph edgeless. A two-part factor makes the product bipartite: select the endpoint on a fixed color side of each disjoint social/private edge and include all lonely vertices. The latter are nonadjacent to both endpoints of every such edge, so this is independent of size |S|. For all-clique factors and L empty, t<=D. If d>=3 then fixing one coordinate gives at least 3^{d-1}>2^d vertices; if d=2 and a clique has at least four vertices, a slice has at least D vertices; d=1 is a clique, with IR=1. The sole residual K3 x K3 has alpha=3. If an irredundant all-social set has size four, each of its four private witnesses is an unselected cell with row count plus column count exactly three (its number of neighbors in S is 4 minus that sum). Sorted row counts (3,1,0) give no candidates: a full row has no unselected cell and its singleton-row intersection with the only count-two column is selected. Counts (2,2,0) give at most two candidates, since no column has three selected cells. If row and column counts are both (2,1,1), there are four potential count-three intersections, at least one selected because the count-two row cannot place both vertices in the one count-two column; at most three candidates remain. Other column profiles follow by transposition. Thus no size-four set. Finally independent <= upper domination <= upper irredundance follows from minimal domination/private witnesses. This establishes precisely IR=alpha=Gamma. The proof uses no computational, stability, or external theorem dependency.

## New companion: exponential social penalty by averaged coordinate completions

For d>=3 and all q_i>=3, define

    m_d = min_{1<=k<=d-1} ((d-k) 2^k + k 2^{d-k})/d.

For any irredundant S with t social vertices and at least one lonely vertex,

    alpha(G)-|S| >= ceil((m_d/2-1)t).

For any such S with no lonely vertices,

    alpha(G)-|S| >= ceil((3^{d-1}/2^d-1)t).

In particular for **every** irredundant S in dimension d>=8 (all q_i>=3),

    alpha(G)-|S| >= ceil((2^{d/2-1}-1)t).

This is a quantitative refinement of Agent51's existing strictness companion, not another original conjecture count.

Proof. Retain the compressed downset F from above and let M consist of all supports A for which neither A nor A^c belongs to F. M is a union of complementary pairs, with h=D/2-|F| pairs, and h>=t/2 by the rank bound. For each coordinate i, put

    F_i = F union {A in M: i notin A}.

This contains exactly one member per complementary pair. It is a downset: if B subset A in M and B notin F, then B^c cannot belong to F, since A^c subset B^c and F is downward closed. Hence B belongs to M. If i is absent from A it is absent from B. Each F_i therefore yields an independent set by full support filling. Average these d independent-set weights. A missing pair {A,A^c} with |A|=k contributes exactly

    ((d-k)c(A)+k c(A^c))/d.

With a lonely vertex, empty support is in F, so 1<=k<=d-1 and the contribution is at least m_d. Thus alpha>=sum_{A in F}c(A)+m_d h>=w(L)+m_d h. Since m_d>0 and h>=t/2, subtract |S|<=w(L)+t and use integrality. With L empty use the slice bound alpha>=3^{d-1}, |S|=t<=2^d. This proves the two explicit inequalities.

For d>=8 show m_d>=2^{d/2}. Set u=|d/2-k|, 0<=u<=d/2-1. The pair expression divided by 2^{d/2} is cosh(u ln 2)-(2u/d)sinh(u ln 2). For u=0 this is one; for u>0 it is at least one exactly when tanh(u ln 2/2)>=2u/d. The function tanh(x)/x decreases for x>0: its derivative has numerator x sech^2(x)-tanh(x)<0, because sinh(x)cosh(x)>x. It therefore suffices to check u=d/2-1. At that endpoint the inequality is equivalent to 2^{d/2-1}>=d-1, true at d=8 and increasing thereafter by the factor sqrt(2)(d-1)/d>1. Also 3^{d-1}/2^d>=2^{d/2-1} at d=8 (2187>=2048), and their ratio increases by 3/(2 sqrt(2))>1 per factor. Combining the two cases proves the exponential bound. No numerical search or asymptotic approximation is used.

The exact weighted average, before replacing weights by 2^{|A|}, can improve the penalty for unbalanced factors. The extension could be used as a stability input: any irredundant set within epsilon vertices of alpha has at most epsilon/(2^{d/2-1}-1) social vertices for d>=8. Whether this coefficient is optimal is open here; no claim about factors with fewer than three parts.

## Source and scoped priority

Directly read author-hosted full text https://www.math.tau.ac.il/~nogaa/PDFS/isostab.pdf and the arXiv v1 record https://arxiv.org/abs/1904.02595 (4 April 2019). Conjecture 1.1 on printed p.2 is exactly alpha(G)=IR(G) for balanced complete multipartite products; Conjecture 1.2 on printed p.4 removes the balance restriction. Theorem 1.2 excludes 37 listed products, and Theorem 1.3 gives social count <=2^d, not the doubled lonely-rank deficit. The 2020 journal record DOI 10.1016/j.disc.2020.111902 confirms the 37-exception scope. Burcroff's 2023 published paper, https://bibliotekanauki.pl/articles/59594430.pdf (printed introduction), explicitly reports the later 37-exception progress. Searches 2 December 2026 for the exact paper title, conjecture, upper irredundance and direct products, Burcroff, and post-2020 work returned these sources, catalog records and unrelated papers, but no complete general solution. Scoped priority is favorable, not exhaustive; the PDF screenshot service failed for both author and arXiv copies but extracted author text was accessible. The compression/support reduction is acknowledged as prior in the author's companion; the rank deficit and its new quantitative consequence are the mathematical additions. Recommend treating Conj.1.1/1.2 as nested for count adjudication. No formal Lean proof was performed; all obligations were reconstructed analytically.
