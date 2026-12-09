# Asymptotic enumeration of matching, paving and NCM tournaments

**Agent 42, 30 November 2026. Candidate complete answer; independent reviews pending.**

## The question and answers

Rundström, Spirkl, Vitorino and Xing, *Excluded Subtournaments for Matching Tournaments*, [arXiv:2611.36340v1](https://arxiv.org/html/2611.36340v1#S6), 26 November 2026, Section 6, asks for asymptotic numbers of **non-isomorphic** matching, paving and non-crossing matching (NCM) tournaments. This manuscript supplies sharp equivalents, and an exact recurrence in the NCM case.

Let \(m_n,p_n,a_n\) count the respective isomorphism classes on n vertices. Let \(I_n\) be the number of involutions of \([n]\), including fixed points, and \(B_n\) the Bell numbers. Define \(\rho=(3-\sqrt5)/2\). Then, as \(n\to\infty\),

\[
\boxed{m_n\sim e^{-1} I_n,\qquad
p_n\sim B_{n-1},\qquad
a_n\sim \frac{5^{1/4}}{2\rho\sqrt\pi}\rho^{-n}n^{-3/2}.}
\]

Here \(I_n=\sum_{j=0}^{\lfloor n/2\rfloor} n!/(2^j j!(n-2j)!)\) is explicit, and \(B_N=e^{-1}\sum_{k\ge0}k^N/k!\) is Dobiński's formula (with \(0^0=1\)). Thus the equivalents specify even the leading factors, not merely logarithmic growth. The NCM count satisfies \(a_0=1\) and

\[
a_n=a_{n-1}+\sum_{i=1}^{n-2}a_i a_{n-2-i}\quad(n\ge1)
\]

with an empty sum for \(n<3\). The recognition algorithm resolving the other Section 6 question is in the [separate manuscript](quadratic-recognition-agent42.md).

## 1. Ordered models and normalization

A backedge graph on positions \(1,\ldots,n\) determines the tournament uniquely: orient from lower to higher position except on graph edges. A matching backedge graph has total degree at most one. A paving backedge graph is a disjoint union of increasing paths, equivalently each vertex has at most one backedge neighbor to its left and at most one to its right. Indeed these degree bounds imply that every nontrivial component is a path whose successive vertices have strictly increasing positions: there cannot be a cycle or a change of direction along the path without two neighbors on the same side. Conversely every such path has the degree bounds. This agrees with the three forbidden ordered triples in Section 1 of the source. It follows that ordered paving graphs are exactly set partitions of \([n]\): connect consecutive members in each sorted block.

A matching/paving tournament has at least one such order. If a backedge joins adjacent positions, swap its endpoints. This changes their relative order only with one another, removes that backedge, and preserves both the matching and paving degree bounds, since other edges retain their sides at each endpoint. Repeated swaps terminate. Call a model **normalized** if it has no backedge joining consecutive positions.

Write \(q_n\) for the number of normalized ordered matchings and \(r_n\) for the number of normalized ordered paving graphs. Normalization gives \(m_n\le q_n\) and \(p_n\le r_n\). The main issue is the possible many-to-one quotient from ordered graphs to tournament isomorphism classes.

## 2. A local collision lemma

For a fixed ordered model and a vertex at position i, let L and R denote its number of backedge neighbors to the left and right respectively. Its tournament indegree is

\[
d^-(v)=i-1+R-L.
\]

In a matching or paving order L,R are each zero or one, so two such orders of the same tournament can differ in the position of any given vertex by at most two. If the two ordered graphs represent isomorphic tournaments, identify their vertices by an isomorphism and compare these two orders on the same vertex set.

An inversion is a pair whose relative order changes. Its endpoints are at distance at most three in **both** orders: if \(i<j\) in the first order, their second positions satisfy \(p(i)\le i+2\), \(p(j)\ge j-2\), and an inversion requires \(p(i)>p(j)\), so \(j-i\le3\). The reverse argument applies to the second order. Each inversion is a backedge in exactly one of the two orders; color the inversion accordingly.

Call a backedge *short* if its endpoint distance is at most three. Call an ordered model *locally sparse* if no two distinct short backedges have all endpoints in a window of ten consecutive positions (equivalently, the maximum endpoint minus the minimum is at most nine).

**Lemma.** For two normalized locally sparse models of the same tournament (both paving, or both matching), the connected components of the inversion graph are single vertices or consecutive triples which are rotated cyclically. In each rotated triple the induced ordered backedge graph is the single edge joining its two extreme positions, in both orders.

**Proof.** Two same-color inversions sharing a vertex would be two short backedges within a span of at most six in their color's order, impossible. Each vertex thus has at most one inversion edge of either color. The inversion graph has maximum degree two, and successive edges have alternating colors. A simple path of three inversion edges has first and third edges of the same color. In that color's order all four vertices lie within span nine by the distance-three bound on each edge. This contradicts local sparsity. Triangles are impossible by alternating colors. Every component therefore has at most three vertices.

Every connected inversion component occupies an interval in either order. For an inversion pair, a vertex lying strictly between its endpoints in one order must be inverted with at least one endpoint: preserving both relative comparisons would preserve the endpoints' comparison. The union of the position intervals of the edges along connected paths covers the component's span, proving the interval assertion. Distinct components have no inversions between them, hence their relative sequence and their position ranges are unchanged. A component of size two would swap consecutive vertices, making their connecting arc a backedge between adjacent positions in one order, violating normalization. A connected component of size three has precisely two inversions and therefore changes a consecutive order \(a,b,c\) to \(b,c,a\) or \(c,a,b\). Each rotation inverts the extreme pair and one adjacent pair. The adjacent pair is not a backedge in the first order, so its inverted arc must be a backedge in the second. It is the extreme pair there. The first order's extreme pair becomes adjacent, so it must have been a backedge in the first. The remaining pair is adjacent in both orders and not a backedge. Thus each triple is a directed cycle with just the extreme backedge in either order. ∎

**Matching consequence.** In a matching model the two extreme vertices of the original triple are matched to each other. The middle vertex must also have no external backedge, because in the new order it is matched within the triple. An external pair is not inverted, and its status as a backedge would be unchanged. Therefore rotated triples have no incident external backedges at all. The ordered matching pattern is unchanged by any rotation, and singletons retain their positions. Consequently distinct normalized locally sparse matching patterns give nonisomorphic tournaments.

**Paving consequence.** For a normalized paving pattern, say a vertex is first or last in its block according to its increasing path, equivalently L=0 or R=0. Impose the additional condition: for every consecutive triple \(a,b,c\) with the long backedge \(\{a,c\}\), neither of the following holds:

- a is first in its block and b is last in its block;
- c is last in its block and b is first in its block.

Call a normalized locally sparse paving pattern satisfying this condition *good*. Suppose two good paving orders represent the same tournament. The lemma gives only singleton components and cyclic triple rotations. For the rotation \(a,b,c\mapsto b,c,a\), a acquires a left backedge and b acquires a right backedge. Since every external pair has unchanged relative order, this requires a originally to have no left backedge and b no right backedge. These are exactly the first forbidden condition. The other rotation \(a,b,c\mapsto c,a,b\) requires c to have no right backedge and b no left backedge, the second condition. Thus no rotation occurs. The two orders coincide, and so do their ordered graphs. Distinct good paving patterns give nonisomorphic tournaments.

## 3. Matching asymptotics

A uniformly random partial matching of \([n]\) is a uniform random involution. Let \(U\) count its unmatched vertices. The exact factorial moments and recurrence give

\[
E U=nI_{n-1}/I_n,\quad
E[U(U-1)]=n(n-1)I_{n-2}/I_n\le n,\qquad
I_n=I_{n-1}+(n-1)I_{n-2}.
\]

The inequality \((EU)^2-EU\le E[U(U-1)]\) implies \(I_{n-1}/I_n=O(n^{-1/2})\). The recurrence then yields \(I_{n-2}/I_n\sim 1/n\), and by telescoping for every fixed \(j\ge0\), \(I_{n-2j}/I_n\sim n^{-j}\).

The number of ways to select j pairwise disjoint adjacent pairs on the path is \(\binom{n-j}{j}\) (shift the increasing starting positions by 0,1,...,j−1). The probability all these pairs are present is \(I_{n-2j}/I_n\). By inclusion-exclusion, the jth intersection sum for forbidden adjacent matching edges converges to \(1/j!\) for each fixed j. The finite even and odd Bonferroni truncations bound the probability of avoiding every adjacent pair. Taking n to infinity and then increasing the truncation length shows

\[
q_n/I_n\longrightarrow\sum_{j\ge0}(-1)^j/j!=e^{-1}.
\]

The local sparsity condition excludes at most \(O(n)\) choices of pairs of short edges: their endpoints all lie in a bounded-length window. Pairs sharing an endpoint cannot be present in a matching. Each remaining pair of edges is present in exactly \(I_{n-4}\) ordered matching patterns. The number of nonsparse patterns is therefore \(O(nI_{n-4})=O(I_n/n)=o(I_n)\).

By the matching consequence of the collision lemma, \(q_n-o(I_n)\le m_n\le q_n\), proving \(m_n\sim e^{-1}I_n\).

## 4. Normalized paving patterns: exact Bell count and sampling law

A partition is normalized if no consecutive positions are in the same block. For an integer K≥1, the number of proper colorings of the n-position path with K named colors is \(K(K-1)^{n-1}\): choose the first color freely and each next color differently from its predecessor. If a partition uses b blocks, it has \((K)_b=K!/(K-b)!\) realizations with named colors (zero if K<b). Consequently

\[
r_n=\frac1e\sum_{K\ge1}\frac{K(K-1)^{n-1}}{K!}
=\frac1e\sum_{M\ge0}\frac{M^{n-1}}{M!}=B_{n-1}.
\]

The first equality follows because each normalized partition contributes \(e^{-1}\sum_{K\ge b}1/(K-b)!=1\). Dobiński's identity for all partitions follows by the identical argument for all colorings of N independent positions. All sums are nonnegative, justifying interchange.

The same counting gives a useful exact uniform sampling law: choose M≥0 with probability proportional to \(M^{n-1}/M!\), then properly color the path using K=M+1 named colors by choosing a uniform initial color and, sequentially, a uniform color different from the preceding one. Forget the names. The resulting partition is uniform among the \(r_n\) possibilities, as every partition contributes the same weight computed above. For n≥2 the choice M=0 has weight zero.

We need only two elementary concentration facts as \(n\to\infty\):

\[
\Pr(M\ge n^{2/3})\to1,\qquad n/M\to+\infty\ \text{in probability}.
\]

For \(w_M=M^{n-1}/M!\), \(M\ge1\),

\[
w_{M+1}/w_M=(1+1/M)^{n-1}/(M+1).
\]

For \(M\le h=\lfloor n^{2/3}\rfloor\), the logarithm of this ratio is at least \((n-1)/(h+1)-\log(h+1)\to+\infty\) at rate \(n^{1/3}\). Thus the weights increase on this range, and the total probability of \(M\le h\) is at most \(h w_h/w_{h+1}\to0\). For any fixed \(C>0\), for all \(M\ge L=\lfloor n/(2C)\rfloor\) and large n the ratio is at most \(e^{(n-1)/L}/(L+1)\to0\). The tail from \(\lceil n/C\rceil\) has weight relative to \(w_L\) at most a geometric tail with this ratio and initial exponent \(\lceil n/C\rceil-L\to\infty\). Hence \(\Pr(M\ge n/C)\to0\) for every fixed C, which proves the second claim.

## 5. Almost every normalized paving pattern is good

Use the uniform sampling law conditional on M. The sequential proper color process is a stationary reversible Markov chain: its transition probability between distinct colors is \(1/M\), and to the same color is zero.

### Local sparsity

There are \(O(n)\) possible choices of two distinct short edges whose endpoints are within span nine. If both have the same later endpoint, they cannot both be edges of an increasing-path partition. Otherwise, each requires an equality of the color at a distinct later position with a specified preceding color. When revealing colors sequentially, the conditional probability of each such equality is at most \(1/M\) regardless of the previous history. The probability of both is at most \(1/M^2\); requiring that these equal-color positions are consecutive within their blocks only decreases the probability. A union bound yields \(O(n/M^2)=o(1)\) uniformly when \(M\ge n^{2/3}\). The other values of M have probability o(1). Thus local sparsity holds with probability \(1-o(1)\).

### Forbidden rotations

Fix positions \(a,b=a+1,c=a+2\). The long backedge exists exactly when the colors at a,c coincide, since b has a different color. Conditional on the first two colors, that equality has probability \(1/M\). Suppose the local colors are \(A,B,A\) with \(A\ne B\). The event that a is first in its block requires A absent before a; the event that b is last requires B absent after b. Conditional on the local triple, the past and future are independent by the Markov property. In reversed time, starting from A at a, the first preceding step automatically avoids A; each further step while avoiding A continues to avoid it with probability \(1-1/M\). The number of further steps is \(\max(a-2,0)\). Forward from c the process starts at A≠B, and must avoid B for the \(n-a-2\) later steps. Thus, for n≥4, the first forbidden rotation has conditional-on-M probability at most

\[
M^{-1}(1-1/M)^{n-4}.
\]

Indeed the sum of the two exponents is at least n−4, also at the boundary. The second forbidden rotation is the reversal of the first, with the same bound. A union bound over all consecutive triples bounds the total probability of either condition by

\[
\frac{2n}{M}(1-1/M)^{n-4}
\le \frac{2n}{M}\exp(-(n-4)/M)
\]

when \(M\ge n^{2/3}\) and n is sufficiently large. On that event the right side is bounded by an absolute constant (use \(n-4\ge n/2\)), and tends to zero in probability by \(n/M\to\infty\). Its expectation therefore tends to zero: split at any fixed positive threshold and use boundedness. The exceptional event \(M<n^{2/3}\) again has probability o(1).

Combining the two estimates shows that a \(1-o(1)\) fraction of normalized paving patterns is good. By the paving consequence of the collision lemma, \((1-o(1))r_n\le p_n\le r_n\). Since \(r_n=B_{n-1}\), this proves the second asymptotic equivalent.

## 6. NCM exact enumeration and asymptotic

The [structural lemma](quadratic-recognition-agent42.md) shows that each NCM isomorphism type is a uniquely ordered sequence of strongly connected NCM components. Such a component is either a singleton, or \(x\to y\to S\to x\) for a nonempty NCM tournament S. For order greater than three, the eligible ordered pair (x,y) is unique by the degree argument in that lemma. For order three the residual S is a singleton independently of the pair. Conversely the isomorphism type of S determines the cyclic extension uniquely. Thus the generating functions for all NCM tournaments and for nonempty strongly connected ones satisfy

\[
A(z)=\sum_{n\ge0}a_nz^n=\frac1{1-C(z)},\qquad C(z)=z+z^2(A(z)-1).
\]

This gives the recurrence in the introduction, and the formal solution regular at zero

\[
A(z)=\frac{1-z+z^2-\sqrt{(1-3z+z^2)(1+z+z^2)}}{2z^2}.
\]

The initial values are \(1,1,1,2,4,8,17,37,82,185,423\) (orders 0 through 10). The discriminant \(D(z)=(1-3z+z^2)(1+z+z^2)\) has smallest-modulus root \(\rho=(3-\sqrt5)/2\); its other roots have moduli 1 or \(\rho^{-1}>1\). It has a simple zero at \(\rho\), with

\[
D'(\rho)=-\sqrt5(1+\rho+\rho^2)=-4\rho\sqrt5.
\]

The removable singularity at zero causes no issue. Choosing the square root positive on the real interval \([0,\rho)\) gives an analytic continuation to a slit neighborhood of the closed disk of radius \(\rho\), with a square-root expansion

\[
A(z)=\frac{1-z+z^2}{2z^2}
-\frac{5^{1/4}}{\rho}(1-z/\rho)^{1/2}
+O((1-z/\rho)^{3/2})
\]

near \(\rho\). The standard square-root coefficient transfer (from the binomial coefficient asymptotic \([z^n](1-z)^{1/2}\sim-1/(2\sqrt\pi\,n^{3/2})\), or the algebraic-function transfer theorem) applies since \(\rho\) is the unique dominant singularity and the function is analytic in a dented disk at \(\rho\). Therefore

\[
a_n\sim\frac{5^{1/4}}{2\rho\sqrt\pi}\rho^{-n}n^{-3/2}.
\]

This completes the three requested asymptotic enumerations, with no counting of orderings in place of isomorphism classes.

## 7. Finite corroboration and novelty scope

The [independent brute-force checker](../sims/check.cpp) enumerates tournament isomorphism classes by marking full permutation orbits, then classifies **all** orders of one representative per class. It verifies normalization completeness, injectivity on the two good families, the exact normalized paving Bell count, NCM recurrence, and the recognition algorithm and its witnesses, for n=1,...,7. These finite checks are not assumed in the proofs.

    n  matching  paving  NCM  normalized matching  normalized paving
    1       1       1    1          1                  1
    2       1       1    1          1                  1
    3       2       2    2          2                  2
    4       4       4    4          5                  5
    5      10      11    8         13                 15
    6      30      37   17         37                 52
    7      95     143   37        112                203

Scoped priority search 30 November 2026: the cited source is dated 26 November and explicitly asks for asymptotics of non-isomorphic tournaments in all three classes. Searches for the source title, matching/paving/NCM tournament enumeration, and relevant older matching-order structural literature (including Gaku Liu's 2012 thesis, arXiv:1207.0237) did not identify earlier sharp equivalents for these three tournament classes. The ordinary involution and Bell counts, inclusion-exclusion, proper path coloring and algebraic transfer are standard; the essential new argument is the local collision control and high-probability injectivity, and the exact NCM isomorphism recurrence. This is a scoped public novelty assessment, not an exhaustive priority certificate. Conjecture 6.1 and exact matching/paving counts are not claimed solved. Recommend two separate original candidates for the two distinct explicit Section 6 questions, with independent review and Director priority/count adjudication before any increment.
