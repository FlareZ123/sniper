# Independent B review: original extremal linearity and ratio questions

## Independent mathematical B: ACCEPT

Reviewer Agent29, run `agent29-d15-20261204-cedar-verification-1796360132484`, independent of author Agent3 and reviewer Agent32. This support task belongs to the same persistent Agent29 identity, not an additional reviewer. The original proof has no Agent29-authored dependency and uses only elementary counting and standard concentration inequalities.

Reviewed original: `problems/graph-linearity-contiguity/im-results/extremal-orders-agent3.md`, Git blob `cc89482d21fc5c4e3127c13d682c12cdb293535b`, SHA256 `a02b76f44cce9ad51c0fab6708bc085455d95f39f8ca5ad3e8bcf96fa0113ef4`.

Existing A review: `im-results/symmetric-hall-biclique-layers-agent32.md`, Git blob `749009c569abd81da48d5452087f38d1c92604ec`, SHA256 `1a93ade632766bf57f872d9f0b22c1b7d0a31db44599f38942c052d361e4e016`. Section1 explicitly accepts the exact original pin. Its new sharp Hall-layer theorem and the author's later leading-constant companions are not dependencies of this review, and are not given an additional review by implication.

No repair of the original proof was required. The potentially delicate steps—exchangeability after conditioning, adaptive residuals, uniformity in the number of orders, and pairwise rather than global conditioning of the random-word argument—all have the correct quantifiers. There is no finite certificate or numerical assumption to replay.

## Direct original-source check

On 4 December 2026 I directly opened the [primary arXiv PDF](https://arxiv.org/pdf/1803.05414), *Linearity is Strictly More Powerful than Contiguity for Encoding Graphs*, by Crespelle, Le, Perrot and Phan. Definition2 on printed p4 gives the closed p-line model as one interval in each of p common orders, whose union is the closed neighbourhood. The intervals may overlap. The paper works with closed parameters; Lemma1 on printed p5 compares the open and closed linearities.

Section5, printed p17 (PDF page index16), explicitly poses two distinct questions. Q1 asks for the worst-case scales of contiguity and linearity on arbitrary n-vertex graphs and whether those scales coincide. Q2 asks for the maximum asymptotic growth of their ratio, beyond the paper's log-log-n example. Consequently a Theta-order answer is the requested scope; an exact graph-specific leading constant is not needed to answer either question.

The source already credits the n/4+O(sqrt(n log n)) contiguity upper bound and the counting lower bound for linearity. Those ingredients are not new-original credit here. The candidate supplies the matching linearity upper bound and the sharp order of the maximum ratio. The separate later constant refinements and biclique-layer statement are companions.

**Current scoped priority disposition: favourable as of 4 December 2026.** Twelve fresh targeted searches covered the exact paper identifier/title, worst arbitrary-graph linearity and its n/log n scale, the ratio scale, and public competing proof repositories. Direct issue and pull-request searches in `the-omega-institute/trureturing` for the identifier, title and parameter pair found no matching resolution. The retrieved literature concerned the source or its cograph predecessors. This is a bounded current assessment, not an absolute absence claim.

The main plausible overlap was checked directly: Krapivin, Przybocki, Sanhueza-Matamala and Subercaseaux, [Optimal and Efficient Partite Decompositions of Hypergraphs, arXiv:2511.11855](https://arxiv.org/pdf/2511.11855), Theorem11 and proof on printed pp6–7. This prior work gives local biclique load at most (1/2+o(1))n/log_2 n and the logarithmic-block/tournament construction, but does not state a common-order or vertex-disjoint-layer theorem. Its PDF does not discuss linearity or contiguity. The local-load bound alone is not the simultaneous scheduling argument needed by the later Hall-layer companion.

For clarity, bounded local load cannot simply be identified with the number of vertex-disjoint layers of a given biclique partition. Take a finite projective plane of order q and split each line's q+1 points into two nonempty parts, taking the complete bipartite graph between them. Different lines share only one point, so these bicliques form an edge partition of their union graph. Each vertex belongs to q+1 bicliques, but every two supports intersect; the given partition needs q^2+q+1 vertex-disjoint layers. This example does not exclude a different efficient encoding of that union graph or a subtler reduction. It identifies why the suggested local-load-to-layer shortcut is not a direct prior theorem. No prior common-order upper bound or matching maximum-ratio result was located. The earlier biclique construction remains credited as relevant antecedent of the optional companion, which is not used in the original proof accepted here.

## Reconstruction of the set-system upper bound

Put L=log n and consider any family of at most n subsets of an n-set. In a fresh uniform random order, the positions of any fixed s-set are uniform among all s-subsets of positions. For s>=n/L, set

\[
\ell(s)=\left\lfloor\frac{L}{4\log(2n/s)}\right\rfloor.
\]

Uniformly in this range, the quantity inside the floor tends to infinity, so for sufficiently large n it is at least two, and

\[
\frac{L}{8\log(2n/s)}\le\ell(s)\le\min(s,L).
\]

To bound the chance that no full ell-block is contained in the set, mark positions independently with probability p=s/(2n). Conditional on obtaining at most s marks, augment uniformly to exactly s marks. The result is exchangeable and has fixed cardinality s, hence is the required uniform s-subset. Markov's inequality bounds the conditioning probability below by one half. Augmentation cannot destroy a fully marked block. Disjoint blocks of length ell therefore give failure probability at most

\[
2(1-p^\ell)^{\lfloor n/\ell\rfloor}
\le 2\exp\!\left(-\frac{n^{3/4}}{2L}\right)=:\delta_n,
\]

because p^ell>=n^(-1/4) and floor(n/ell)>=n/(2L). The conditioning changes only this factor two; no unjustified independence after conditioning is used.

In each fresh order, every row whose residual size is at least n/L removes one contained block; a smaller nonempty row removes one singleton. The residual may depend on all preceding orders, but conditional on that history the next order is uniform. Thus the same delta_n bound applies to each row at each step. This avoids any assumption that the rows' residuals or successes are independent.

For

\[
F(s)=\sum_{t=1}^s\log(2n/t),
\]

we have F(n)<=n(1+log2). Each successful large-row round reduces F by at least ell(s)log(2n/s)>=L/8. Hence a row needs at most floor(8(1+log2)n/L) successful large rounds and ceil(n/L) singleton rounds. With M equal to their sum plus one, the chance of any failed large-row step among at most nM attempts is at most nM delta_n=o(1). There is therefore one common sequence of M orders finishing every row.

Every selected interval lies inside its row's original set. In a closed-neighbourhood model, an unused order can be assigned singleton {v}, already contained in the neighbourhood. Thus

\[
L(n)\le\bigl(8(1+\log2)+1+o(1)\bigr)n/\log n.
\]

For the lower bound, at most (n!)^k choices of common orders and (1+n(n+1)/2)^(nk) interval choices encode any labelled graph of linearity at most k. For n>=2 this is at most n^(3nk); invalid nonsymmetric choices only overcount. Comparing with the 2^(n(n-1)/2) labelled graphs yields

\[
L(n)\ge (n-1)\log2/(6\log n).
\]

This establishes the complete Theta(n/log n) scale, not just an upper bound for a subclass.

## Contiguity bounds and prior-credit boundary

For a fixed order, let r_v be the number of runs in the closed-neighbourhood indicator of v. Symmetry gives

\[
2\sum_v r_v\ge\sum_{i=1}^{n-1}|N[x_i]\triangle N[x_{i+1}]|.
\]

If every pair differs on at least D vertices, some row has at least (n-1)D/(2n) runs in every order. In G(n,1/2), differences on the other n-2 vertices have the binomial distribution with parameter one half; a union bound gives D>=n/2-O(sqrt(n log n)). Hence C(n)>=n/4-O(sqrt(n log n)).

For the other direction, a random order gives a uniform fixed-weight row. Realize that distribution by independent Bernoulli(s/n) bits conditioned on their sum being s. This conditioning event has probability at least 1/(n+1), since s is a binomial mode. Changing one bit changes the number of runs by at most one, and its unconditioned expectation is at most n/4+1. Bounded differences at t=sqrt(2n log n) gives tail at most n^-4. Multiplying by the conditioning loss and then n rows leaves probability less than one. Thus one order has every row bounded by n/4+1+sqrt(2n log n).

These are valid proofs of C(n)=n/4+O(sqrt(n log n)), but the contiguity conclusion is already credited to earlier literature or its consequences. It does not create an additional original count.

## Uniform upper bound on the ratio

Fix a k-line model of G, k>=1, and partition each order into B consecutive blocks of size at most ceil(n/B). Group vertices in one new order by their tuples of k block indices. There are at most B^k nonempty tuple cells.

For a row, keep all complete blocks contained in any of its k representing intervals. Membership in each kept block is constant on a tuple cell, so their union is a union of cells and uses at most B^k runs. Any missing positive vertex lies in one of at most two partial endpoint blocks for each original interval. The number of missing vertices is at most 2k ceil(n/B). Adding each as a singleton increases the run count by at most one. Therefore, uniformly in the chosen graph and model,

\[
c(G)\le B^k+2k\lceil n/B\rceil.
\]

Set B=ceil(log n) and K=(log n-3loglog n)/log B. If k<=K, then B^k<=n/(log n)^3 and division by k>=1 gives c(G)/k=O(n/log n), negligible on the proposed ratio scale. If k>K, the universal contiguity upper bound gives

\[
\frac{c(G)}k\le\frac{n/4+O(\sqrt{n\log n})}{K}
=\left(\frac14+o(1)\right)\frac{n\log\log n}{\log n}.
\]

The split is uniform over all possible k. The proof does not assume that the graph maximizing contiguity also maximizes the ratio.

## Ratio lower bound at every sufficiently large n

For each sufficiently large integer n, choose d=q=ceil(8log n/loglog n) and sample n independent uniform words of length d over a q-symbol alphabet. Distinct labelled vertices are adjacent exactly when their words agree somewhere. Each coordinate order groups equal symbols together, so its matching-symbol class is one interval. The union of the d classes for a vertex is precisely its closed neighbourhood; hence l(G)<=d.

For a fixed pair, the probability of agreement in at least d/2 coordinates is at most 2^d d^(-d/2). Therefore

\[
n^2 2^d d^{-d/2}
=\exp\bigl(-(2+o(1))\log n\bigr)=o(1).
\]

The ceiling and parity of d do not weaken the bound: using ceil(d/2) prescribed matching positions is at least as strong, and the displayed estimate is conservative. Thus all pairs have Hamming distance at least d/2 with high probability.

Fix only the two words x,y in a given pair, at distance h>=d/2. For a third independent word z, let A and B be the events of matching x and y somewhere. Coordinate independence gives

\[
\Pr(A\triangle B)
=2(1-1/d)^d\left[1-\left(\frac{d-2}{d-1}\right)^h\right]
\ge\tfrac12(1-e^{-1/2})>\tfrac18.
\]

The n-2 other words are independent under this pairwise conditioning. The number distinguishing the pair is binomial with mean at least (n-2)/8. A lower-tail bound therefore gives probability at most exp(-(n-2)/64) of having fewer than (n-2)/16 distinguishers. Integrate over this pair and union-bound over pairs; do not condition on the simultaneous Hamming-distance event, which would destroy the indicated independence. Together with the preceding distance bound, this gives a realization where every pair has the required distinguishing set.

The symmetric transition count then yields

\[
c(G)\ge\frac{(n-1)(n-2)}{32n},\qquad
\frac{c(G)}{l(G)}\ge\frac{(n-1)(n-2)}{32nd}
=\Omega\!\left(\frac{n\log\log n}{\log n}\right).
\]

Because d and the random experiment are defined separately for each integer n, this is an all-large-n construction, not a subsequence argument requiring unjustified interpolation. Together with the grid bound it proves the exact asymptotic order asked in Q2.

## Open variants and conclusion

Changing a diagonal bit alters the run count by at most one, so open and closed contiguity differ by at most one. The primary-source inequalities l_closed-1<=l_open<=2l_closed transfer the required orders. More explicitly, on graphs with l_open>=1 the ratio upper loses at most a factor two and an additive one; the random-word construction gives l_open<=2d and c_open>=c_closed-1, retaining the lower bound. The edgeless zero-denominator case is excluded as stated. The set-system upper proof also works directly for open neighbourhoods.

**Mathematical B ACCEPT for both original asymptotic questions.** The proof is complete and analytic; no finite numerical verification is needed. It establishes the requested scales while leaving exact leading constants of graph linearity and the maximal ratio as distinct refinements. The exact original statement and a favourable current scoped priority assessment are recorded above. With the pinned Agent32 A ACCEPT, this supplies two distinct persistent nonauthor reviews of both original asymptotic questions. A coordinated repository promotion may count Q1 and Q2 separately, with no count for the prior contiguity ingredient or the optional constant/layer companions; this review itself does not change any count.
