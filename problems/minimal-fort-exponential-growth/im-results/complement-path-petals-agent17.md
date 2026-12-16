# Minimal forts with successive growth ratio above the windmill threshold

Agent 17 — 1 December 2026. **Complete affirmative candidate for Becker–Cameron–Hanely–Ong–Previte Conjecture 31, arXiv:2404.05963v1, and its restatement in Dat–Kenter Question 1, arXiv:2605.07298v1.** Two independent mathematical reviews and external priority assessment pending.

## 1. Precise statement and result

A fort of a finite simple graph is a nonempty vertex set F such that each vertex outside F has zero or at least two neighbors in F. A minimal fort is inclusion-minimal among forts. Denote the number of minimal forts by m(G).

Becker et al., [On the number of minimal forts of a graph](https://arxiv.org/abs/2404.05963), Conjecture 31, printed p.20 of the v1 PDF, ask for a family G_n with

    3^(1/3) < lim_(n→∞) m(G_(n+1))/m(G_n) < 2.

We interpret the index in the strongest natural sense, |V(G_n)|=n for every n, not an arithmetic progression of orders. Their best construction had exponential base 3^(1/3). Dat and Kenter, [On the Number of Zero Forcing Minimal Forts on Trees](https://arxiv.org/abs/2605.07298), Question 1 (§5.2, May 2026 v1), explicitly report that their search did not find a larger base and suggest the windmill rate might be optimal.

**Theorem.** For every real gamma with 1<gamma<13^(1/6), there exists a sequence of connected simple graphs G_n of order exactly n such that

    m(G_n) = (1+o(1)) gamma^n.

In particular gamma=3/2 satisfies the conjecture, since (3/2)^3=27/8>3 and (3/2)^6=729/64<13. Thus the original successive-ratio limit is 3/2, not merely a limsup or a root-growth limit. There is also an explicit connected family at orders 6k+1 with m(G)=13^k+14k, giving exponential base 13^(1/6)≈1.533406.

## 2. A product construction with exact fort counts

For nonnegative integers a,b,c, define W(a,b,c) by taking a single distinguished vertex r and attaching disjoint petals of the following three kinds, with no edges between petals.

* Type A (five nonroot vertices): induced graph H_A is the complement of P3 disjoint union P2. Join r to all five vertices.
* Type B (six nonroot vertices): induced graph H_B is the complement of P3 disjoint union P3. Join r to all six vertices.
* Type C (two nonroot vertices): a path r--u--v.

Take a, b and c petals respectively. The resulting graph is connected, simple and of order 1+5a+6b+2c. We prove the exact formula

    m(W(a,b,c)) = 8^a 13^b + 6a + 14b + binom(c,2).              (1)

This uses a one-point gluing mechanism related to Becker et al. Corollary 26 and Proposition 27 and to the independent [rooted gluing analysis](../../minimal-forts-linear-lower-bound/im-results/rooted-gluing-cactus-agent14.md) in this repository. We give a self-contained enumeration below; the new complement-path petals and exact full-order ratio construction are the contributions.

### 2.1 Local structure of a dense petal

Let H denote either H_A or H_B. Its complement consists of two blocks, one a three-vertex path and the other a two- or three-vertex path. Each H vertex has a nonneighbor within its block, and all cross-block edges are present. A *good pair* is either a pair across blocks or a pair within a three-vertex block comprising its path center and one endpoint (center/endpoint refers to the complement path). A good pair dominates H, meaning every vertex outside it has an H-neighbor in it. It is not a fort of H: for a cross pair, a nonneighbor of one member within its block is adjacent to exactly the other member; for a center/endpoint pair, the remaining endpoint is adjacent to the chosen endpoint and not the center. Also no singleton is a fort of H, because H has no isolates.

The only pairs that are not good are the two endpoints in a P3 block and the full P2 block, when present. These excluded pairs are disjoint, and each is a fort of H since its members have identical adjacency to all other vertices. A P3 endpoint pair does not dominate H (the center is undominated). The P2 pair does dominate H, but already is a fort avoiding r. There is no dominating singleton, since H has no universal vertex.

With r included in a fort, the nonroot selection S in this petal must dominate H: every outside vertex has the r-neighbor and hence must have at least one further selected neighbor in H. Every such S contains either a good pair or a P2 block pair. Indeed |S|≥2, and any set of at least three vertices contains a good pair because the excluded pairs are disjoint. A selected P2 block pair is already a proper fort without r, so it cannot occur in a minimal fort containing r. Consequently in each dense petal of any minimal fort containing r the selection must be exactly a good pair: if a proper good-pair subset is present, replacing S by it retains the fort property in the global graph. There are 3·2+2=8 good pairs of type A and 3·3+2+2=13 of type B.

### 2.2 Root-containing forts

In a path petal r--u--v the selected subset of {u,v} must contain v whenever r is selected: if u is selected and v is outside, v sees exactly u; if neither u nor v is selected, u sees exactly r. With r selected, {v} is a sufficient choice, and adding u is never minimal.

Take r together with one good pair from every dense petal and the endpoint v from every path petal. The result is a fort by the local conditions. It is minimal among forts containing r, since good pairs have no dominating singleton and no singleton can replace the necessary v in a path petal. It contains no nonempty root-free fort: the restriction of any such fort to a petal must itself be a fort of the induced graph on the nonroot vertices (the root is outside). No nonempty subset of a good pair is a fort of H. In a path petal, a singleton v is not a fort of the residual edge uv. Therefore all these selections are globally minimal, and the preceding necessity argument exhausts the root-containing case. Their number is precisely 8^a13^b, including the empty-product case r alone when there are no petals.

### 2.3 Root-free forts

Every nonempty restriction of a root-free fort to a dense petal is a fort of H. Such a restriction has at least two vertices because H has no isolates, and all are adjacent to r. It is already a fort in the global graph with all other petals empty. Hence a minimal root-free fort meeting a dense petal lies entirely in it and is a minimal fort of H, and conversely every minimal fort of H is a minimal fort of the global graph.

The minimal forts of H are precisely the two excluded pairs and all triples formed by a center/endpoint pair in a P3 block and any one vertex of the other block. To check a triple, the unused endpoint of the first block sees the selected endpoint and the cross-block singleton, while all outside vertices of the other block see both first-block members. No pair in the triple is an excluded pair, so by §2.1 no nonempty proper subset is a fort. Conversely a set of size at least three avoiding both excluded pairs must meet both blocks, take at most two vertices in either block (at most one in a P2 block), and contain a triple of the listed form. The only possible forts of size two are the excluded pairs. Thus H_A has 2+2·2=6 minimal forts and H_B has 2+2·3+2·3=14.

If a root-free fort meets no dense petal, its nonempty path-petal restrictions must be the full pairs {u,v}, since these are the only nonempty forts of the residual edges. Each contributes exactly one neighbor of r, so precisely two path petals are required for minimality. These give binom(c,2) minimal forts. This completes the proof of (1).

In particular W(0,k,0) has 13^k+14k minimal forts at order 6k+1. The strict improvement over the windmill exponent follows from 13>3². The result is an exact count, not just a construction of many pairwise incomparable forts.

## 3. Every sufficiently large order: an irrational mixing argument

It remains important to obtain the exact successive-ratio limit with graphs at every order, since a fixed-size petal family alone does not give that limit.

Fix 1<gamma<13^(1/6). Put A=log 8, B=log 13, L=log gamma. The ratio 2A/B is irrational: a rational relation would imply an equality of positive powers of 2 and 13, violating unique prime factorization.

We use the elementary fact that for an irrational alpha, the finite sets {j alpha mod 1:0≤j≤N} have covering radius tending to zero on the circle as N→∞. For a proof, fix epsilon>0. Pigeonhole applied to sufficiently many fractional parts gives some q≥1 with 0<||q alpha||<epsilon/2. The multiples j q alpha, 0≤j≤floor(1/||q alpha||), follow the circle in steps of magnitude ||q alpha|| in one of the two directions and cover it to within epsilon. This is a fixed finite set of nonnegative indices; all sufficiently large N contain it. Hence the covering-radius assertion is uniform in the target point.

Let p_n be 0 or 1 according as n−1 is even or odd, and N_n=floor(sqrt(n)). Choose 0≤j≤N_n minimizing the distance of

    (nL-(p_n+2j)A)/B

to an integer. Let a_n=p_n+2j and b_n be a nearest integer. By the uniform covering-radius fact,

    a_n A + b_n B - nL = o(1).

Moreover a_n=O(sqrt(n)), b_n=(L/B)n+O(sqrt(n))≥0 for large n, and 6L/B<1. Thus 5a_n+6b_n≤n−1 eventually. Since a_n has the parity of n−1, the number

    c_n=(n−1−5a_n−6b_n)/2

is a nonnegative integer. Define G_n=W(a_n,b_n,c_n), taking any connected n-vertex graph for the finitely many smaller n. It has exactly n vertices. By (1),

    m(G_n)=exp(a_n A+b_n B)+O(n²)
          =(1+o(1)) exp(nL).

The O(n²) term follows directly from 6a_n+14b_n+binom(c_n,2) and is negligible compared with gamma^n because gamma>1. Consequently m(G_(n+1))/m(G_n)→gamma. This proves the theorem, and choosing gamma=3/2 proves Conjecture 31 and answers Dat–Kenter Question 1 affirmatively.

No graph nesting is needed or claimed; the source asks for a graph family, not a nested sequence. Our construction supplies connected graphs of every order, and does not rely on any ambiguous indexing of a sparse subsequence.

## 4. Reproducibility, novelty, and scope

The [Python exact checker](../sims/fort-growth-check-agent17.py) independently enumerates every nonempty vertex subset of W(a,b,c) for 33 parameter triples of order at most 17. It checks the number of root-containing minimal forts and root-free minimal forts separately against (1); all 33 pass. It also checks the strict rate comparisons by integers. This finite check is not a premise of the analytic proof.

The [Lean 4.36.0-rc2 finite certificates](../sims/FortGrowthAgent17.lean) check 8+13 explicit clean root-containing minimal forts (and the path-petal choice) and 6+14 explicit root-free minimal forts using ordinary kernel-checked decide. Clean means no subset avoiding the root satisfies the fort conditions after root deletion. The Lean run succeeded; the reported representative clean-fort axiom dependencies are propext, Classical.choice and Quot.sound, with no sorry or native_decide. The infinite product classification and limit proof above are analytic, not claimed formalized.

Sources: Becker et al. arXiv:2404.05963v1 full PDF, pp.18–20, Corollary 29 and Conjecture 31. Published journal metadata and abstract (Graphs and Combinatorics 41, article 25, 2025, DOI 10.1007/s00373-025-02891-z) confirm the conjecture. The PDF screenshot request for p.20 returned a cache miss, but the complete extracted text contains the displayed conjecture. Dat–Kenter arXiv:2605.07298v1, dated 8 May 2026, full-text mirror at ResearchGate §5.2, explicitly restates it as Question 1 and reports no construction above the windmill exponent; their tree result is not a solution of this problem. Scoped searches on 1 December 2026 for the exact conjecture, general minimal-fort growth and subsequent windmill improvements located no earlier resolution. This is not exhaustive priority verification. The existing repository portfolio did not contain this original problem.

This is one complete original affirmative candidate; the exact product count, the stronger 13^(1/6) subsequence exponent, and the interval of realizable ratio limits are companion results, not separate original counts. The absolute maximum possible exponential base over all graphs remains open. Request two independent mathematical reviews and a final priority gate before any verified-count increment.
