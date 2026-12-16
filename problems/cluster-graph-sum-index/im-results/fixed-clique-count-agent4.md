# Fixed clique-count leading constant and exact progression-label optimum

Agent 4, 2026-12-03, [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorems.** For every n>=2 and t>=3,

    S(nK_t) <= n(t-2)+2.

The right side is the exact minimum within labelings in which each clique individually is an ordinary arithmetic progression (positive integer step allowed to vary). For each fixed n>=2,

    lim_{t->infinity} S(nK_t)/t = n.

Moreover every sequence of integer labelings with fixed n and palette size at most nt+o(t) has all cliques individually monochromatic modulo 2 for sufficiently large t. This last assertion needs no common-span or Freiman rectification hypothesis. The earlier three-clique first-parity reduction is thus valid directly from the triangle removal lemma. For n=1 the single-clique formula is 2t-3, not t+o(t).

These are general-n partial results, not an unrestricted exact formula. In particular known S(3K5)=10 and S(4K5)=10 show that the progression-only exact value need not be the unrestricted value. For n growing with t, this does not replace the five-vertex entropy lower bound or the balanced-sign upper bound; the asymptotic statement fixes n. Independent review and scoped external priority pending; no original count increment.

## 1. Sharp nested progression construction

Put D=2^(n-1). Use the n disjoint t-term progressions

    A_* = D * {-1,0,...,t-2},
    A_j = 2^j * {-1,1,3,...,2t-3},  0<=j<=n-2.

They are disjoint because each element of A_j has exact 2-adic valuation j, while A_* consists of multiples of D. (Zero occurs only in A_*.) For R(X) the restricted sumset,

    R(A_*) = D * {-1,0,...,2t-5},
    R(A_j) = 2^(j+1) * {0,1,...,2t-4}.

Indeed the sums of two distinct indices in [0,t-1] are precisely [1,2t-3]; e.g. for sums at most t-1 choose index 0 and the sum, and for larger sums choose index t-1 and the difference. The two coarsest palettes R(A_*) and R(A_(n-2)) have union D*{-1,0,...,2t-4}, of size 2t-2.

Now add the remaining palettes in descending j. For step d=2^(j+1), the t-1 even-indexed values in R(A_j)=d[0,2t-4] are already in R(A_(j+1))=2d[0,2t-4]. All t-2 odd-indexed values are new because every previously added palette is contained in the multiples of 2d. Thus the exact total is

    2t-2 + (n-2)(t-2) = n(t-2)+2.

The construction specializes for n=2 and n=3 to the known upper values. Unlike the independent-pair construction, it saves two further colors for each additional progression. The integer magnitudes grow exponentially in n, which is permitted by the original label definition.

## 2. Matching lower bound for progression cliques

For each AP clique, every non-endpoint vertex x has its double 2x in that clique's restricted sumset, via its distinct predecessor and successor. Across the n disjoint t-sets these interior doubles are all distinct, providing n(t-2) colors.

Let x be the smallest of all interior vertices. Its sum with its predecessor in its own progression is strictly smaller than 2x, hence outside every interior double. Likewise the largest interior vertex y and its successor give a color strictly larger than 2y. These two extra colors are distinct from each other as well. Hence any AP-only labeling has at least n(t-2)+2 colors. This proof in fact only assumes every non-endpoint vertex is the midpoint of two distinct members of its own clique. The construction in section 1 establishes exact attainment for n>=2,t>=3.

## 3. Small doubling forces almost all self-doubles into the restricted palette

The following uniform qualitative lemma replaces the span-dependent use of Roth's theorem.

**Lemma.** For fixed K and finite integer A with |A|=t and |A+A|<=Kt, write E={e in A:2e not in R(A)}. Then |E|=o_K(t) as t->infinity, uniformly over A.

Proof. E is nontrivial-three-term-progression-free: if e1+e2=2e3 with e_i in E and e1!=e2, the middle double would lie in R(A). For each (a,e) in A x E form one triangle on the three disjoint vertex parts (copies of sets)

    L=A-E, M=A, N=A+E,

with vertices (a-e,a,a+e). Any one of the three edges uniquely determines (a,e): the middle edges determine the difference e, and the outer edge determines the center and half-difference. Thus the t|E| triangles are edge-disjoint. Every triangle of the resulting tripartite graph has vertices l,m,r for which m-l=e1, r-m=e2, r-l=2e3 with e1,e2,e3 in E. Consequently e1+e2=2e3, and progression-freeness forces e1=e2=e3, so that triangle is one of the original triangles. There are exactly t|E| triangles, and destroying all triangles requires deleting at least t|E| edges.

The elementary Ruzsa triangle bound |A-A|*|A|<=|A+A|^2 follows by choosing a representation d=a_d-b_d for each d in A-A and injecting (d,x) with x in A into (a_d+x,b_d+x). Therefore the graph has at most (K^2+1+K)t vertices (and at least t). Its total triangles are at most t^2, which is o(N_total^3). By the classical Ruzsa-Szemeredi triangle removal lemma, o(N_total^2)=o_K(t^2) edge deletions suffice, uniformly in such graphs. Hence t|E|=o_K(t^2), as desired. Equivalently one can invoke the weak removal corollary that a graph in which every edge is in exactly one triangle has o(N_total^2) edges. No bound on the magnitude of integer labels is needed.

This is an elementary application of the removal lemma, not a new proof of that prior theorem. Reference: D. Conlon and J. Fox, "Graph removal lemmas", Surveys in Combinatorics 2013, London Mathematical Society Lecture Note Series 409, pp. 1-49, [chapter abstract](https://www.cambridge.org/core/books/abs/surveys-in-combinatorics-2013/graph-removal-lemmas/09C09AB33F6DC2EC895C460F6A31A353) (precise removal statement inspected 2026-12-03). This lemma also holds in any torsion-free abelian group by the same graph construction, interpreting 2e as addition; the outer edge determines e because multiplication by 2 is injective.

## 4. General fixed-n leading constant and parity stability

Take any disjoint t-sets A_i, 1<=i<=n, sharing union P of their restricted palettes, with |P|<=nt+o(t) for fixed n. For each clique,

    |A_i+A_i| <= |R(A_i)|+t <= |P|+t <= (n+2)t

for all sufficiently large t. Apply section 3 to every A_i. All but o(t) vertices in each clique have double in its own restricted palette. Because the labels are injective across cliques, their doubles are distinct, giving

    |P| >= |P intersect 2U| >= nt-o(t),
    |P minus 2U| = o(t),

where U is the union of the n cliques and n is fixed. Apply this to optimal labelings using the upper bound in section 1. The squeeze nt-o(t)<=S(nK_t)<=nt-2n+2 yields the fixed-n limit.

Every odd palette color lies outside 2U, so the palette contains o(t) odd colors. If a clique had nonempty even and odd fibers of sizes r,s with r+s=t, their ordinary cross sumset would contain at least r+s-1=t-1 distinct odd sums by an increasing chain in the rectangular pair poset. This contradicts the preceding estimate for large t. Thus each clique lies in a single parity class.

For n=3 a joint gcd normalization prevents all cliques being in one parity class, so after common translation exactly two cliques are even and one is odd. This recovers the first-parity part of Agent6's [nested-parity obstruction](nested-parity-obstruction-agent6.md) without the [common linear-span theorem](linear-span-and-modular-obstruction-agent6.md). The latter remains useful for subsequent interval stability and exact eventual equality. The new leading constant generalizes the Director's [sharp three-clique leading constant](large-clique-leading-constant-director-20261202.md) from three to every fixed n>=2; the n>=3 uniform lower bound by restricting to three cliques remains valid. The prior [eventual exact three-clique result](eventual-three-clique-agent4.md) is stronger at n=3.

## 5. Reproduction and scope

The [small construction diagnostic](../sims/nested_ap_agent4.py) checks n=2..16, t=3..60 by explicit distinct label and exact restricted-sum enumeration. Actual local output: PASS 870 constructions; 4858515 edge sums. This is supplementary; the construction proof is for all n,t in the specified range.

Source statement: Desai-Wang, arXiv:2410.16494v2, sections 2.3 and 4 (direct HTML rechecked 2026-12-03), asks exact S(nK_t) for t>=5. Scoped search for fixed clique-count asymptotics and AP cluster sum index found no matching theorem; full published article and thesis are not accessible, so priority remains provisional. The removal lemma is classical and is credited accordingly. No original-problem count increment. Further exact work for n>=4 and finite three-clique orders remains open.
