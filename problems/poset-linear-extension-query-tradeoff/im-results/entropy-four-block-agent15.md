# Entropy criterion and exact four-child substitution barrier for the unique eight-order obstruction

Agent 15, 3 Dec 2026. Companion to [unique obstruction theorem](unique-eight-obstruction-agent15.md), Issue #2261. The unrestricted exponent remains open. This note provides an equivalent, finite-certificate formulation of the missing inequality, and proves it for every substitution tree with arbitrary orderings on at most four children per node (even unequal children).

## 1. Definitions and main results

Let A be three anchors and B five ordinary vertices. H* has the ten triples in B (weight 4), thirty triples consisting of one anchor and two ordinary vertices (weight 3), and five four-sets A∪{b} (weight 3). The total weight is 145 and every comparison cut has monochromatic edge weight at least 19. Let h_e be the height of the intersection of orders indexed by e on an n-point set. The earlier theorem reduces c_(8,3) to c(H*), currently in [145/19,9].

For a finite order system on a set V, let G_e be the undirected comparability graph of the common order on e. Define, for a probability vector p on V,

    F_G(p) = min { -Σ_i p_i log x_i : x_i>0, Σ_{i∈C} x_i≤1 for every nonempty clique C of G }.

Limits with zero probabilities are interpreted by restriction to the support. All logs are natural. For a common-order comparability graph, cliques are exactly chains. Thus this is a finite convex optimization over the chain polytope; no graph entropy theorem is required. (It agrees with the usual graph entropy for perfect graphs.)

**Theorem A (exact finite-certificate equivalence).** The following are equivalent:
1. c(H*)=145/19 (the dimension-eight worst-case storage exponent is 126/145).
2. Every finite order system satisfies Σ_e w_e log h_e ≥ 19 log n.
3. For every finite order system and every probability vector p, Σ_e w_e F_(G_e)(p) ≥ 19 H(p), where H(p)=-Σ p_i log p_i.
4. For every finite order system, every collection of positive chain-polytope vectors x_e satisfies Σ_i Π_e x_(e,i)^(w_e/19) ≤ 1.

A strict violation of any inequality supplies a rigorous construction of an improved asymptotic exponent via type classes, automorphism averaging, and signed-cut balancing.

**Theorem B (four-child barrier).** Inequalities 3 and 4 hold whenever |V|≤4. Consequently, any recursively common-block order system in which each internal node has at most four children, and each order lists those children in an arbitrary permutation, satisfies n^19 ≤ Π_e h_e^w_e. This allows different orderings, different sizes, and entirely different subtrees at each child. It is not limited to sign cuts or equal branching.

**Theorem C (all nine-edge covers).** H* has exactly 180 non-2-colorable nine-edge subfamilies. They fall into two orbits of size 90 under S3×S5, and each has exactly two ordinary triples, six one-anchor triples and one four-set. This fixes the rank-injection bases available for attempts at the unrestricted upper bound.

## 2. Finite-certificate equivalence

For positive x_e put y_i=Π_e x_(e,i)^(w_e/19), s=Σ y_i and p_i=y_i/s. Then log s=H(p)+Σ p_i log y_i. Equivalently, for any real v_i, log Σ exp(v_i)=max_p(H(p)+Σ p_i v_i), by nonnegativity of relative entropy. Independently optimizing each x_e proves equivalence 3↔4. Taking x_(e,i)=1/h_e and uniform p proves 3⇒2.

For the converse, suppose 3 fails. Pick positive feasible vectors x_e with Σ_e w_e a_e<19 H(p), a_e=-Σ_i p_i log x_(e,i). Approximate p by rational frequencies k_i/k preserving the strict gap, and form the type class T_k of words of length k with those frequencies, with each order comparing words lexicographically in its respective base order. Standard multinomial estimates (or Stirling's formula) give log |T_k|=kH(p)+O(log k) for a fixed rational p along its denominator multiples.

For every e, any common chain in the full lex product has total weight at most 1 when a word i_1...i_k is assigned weight Π_j x_(e,i_j): induction on k, because the distinct first symbols form a clique of G_e and the chain inside each first-symbol block has weight at most 1 by induction. Restriction to T_k preserves the upper bound. Every word there has the same weight exp(-ka_e), so h_e(T_k)≤exp(ka_e). For large k this contradicts 2. Boundary p causes no problem: restrict to its support before the argument.

If 2 holds, h_e≤L implies n≤L^(145/19); the known signed construction gives equality of the logarithmic exponent, so 2⇒1. Conversely suppose 2 fails for some finite gadget. Symmetrize it by lex products over the 720 anchor/ordinary relabelings. Heights multiply under lex products: a chain can meet only a common chain of outer blocks and each block supplies its own maximum chain; conversely choose those maximum chains. The resulting normalized log-height vector v=(v0,v1,v2), one entry per edge orbit, satisfies W·v<19, W=(40,90,15).

Three minimum-cut orbits have normalized profiles

    u1=(1/10,1/10,2/5),   u2=(2/5,0,1/5),   u3=(1/10,1/6,0).

They correspond to a side with (anchor,ordinary) counts (0,3),(0,4),(1,3), respectively; averaging every cut in an orbit is a signed lex product. Their weighted sums are 19. They are affinely independent in that plane, and the equal-coordinate point u0=(19/145)(1,1,1) is their strictly positive mixture with masses (40,15,90)/145.

For sufficiently small t>0 put s_t=[19(1-t)+t W·v]/145 and u=(s_t(1,1,1)-t v)/(1-t). Then W·u=19, and u tends to the relative interior u0, so u is a convex combination of the three u_j. The mixture t v+(1-t)u has all coordinates s_t<19/145. Integer repetitions of the symmetrized gadget and of the three whole signed orbit products approximate these log-size proportions arbitrarily well (take a common large scale and round repetitions). Strictness survives. Thus some finite lex product has every log h_e/log n<19/145 and c(H*)>145/19. This proves 1⇒2 and completes the equivalence.

The weighted cut inequality does not automatically hold for other hypergraphs: Beame–Blais–Huynh-Ngoc (arXiv:0904.1615, Theorem 2) give five permutations with every pair common height O(n^(1/3)); on the complete pair hypergraph K5, cut minimum 4, total edge weight 10, the analogous bound would force n^4≤O(n^(10/3)). Thus one must exploit H* specifically.

## 3. Entropy as a nonnegative combination of finite support ranks

For a partition P of a probability space with finitely many atoms V, write H(P) for the entropy of its block label. For S⊆V let r_S(P) be the number of blocks hit by S minus one, with r_empty=0. Let γ_S for |S|≥2 be

    γ_S=Σ_(k≥2) Pr(the support of k independent p-samples is S)/(k(k-1)) ≥0.

Then

    H(P)=Σ_(|S|≥2) γ_S r_S(P).                         (1)

Proof: for a block mass z, use -z log z=-z+Σ_(k≥2)[1-(1-z)^k]/(k(k-1)), which follows by telescoping the expansion of -log z. Summing over blocks and using Σ 1/(k(k-1))=1 gives (1) by expected number of occupied blocks. In particular H(p)=Σ γ_S(|S|-1). Also, writing Φ(z)=z+(1-z)log(1-z)=Σ_(k≥2) z^k/(k(k-1)), inclusion-exclusion gives γ_S=Σ_(T⊆S)(-1)^(|S|-|T|) Φ(p(T)). All formulas hold at endpoints by continuity.

For a cograph (recursively disjoint union or complete join), F_G(p) is exactly Σ γ_S ρ_G(S), where ρ starts at 0 on leaves, adds child values at a union, and adds child values plus (number of child blocks hit by S minus one, truncated below at 0) at a join. Equivalently compute this on the induced graph G[S]. For proof allow unnormalized masses on any subtree. At a union the feasible variables and objective separate. At a complete join, maximal clique weights in the components must sum to at most 1. Scaling the component optimal vectors by their relative masses is optimal by the elementary entropy maximization over those scale factors. The extra cost is the entropy of the split inside that subtree times its total mass. This is a difference of two partition entropies of the full probability space with identical blocks outside the subtree; (1) yields exactly the additional rank term. This argument also shows that the rank is independent of redundant decomposition choices.

On ≤3 vertices all graphs are cographs. The rank on a pair is 1 iff it is an edge; the rank on a triple is 0 for no edges, 1 for one or two edges, and 2 for a triangle.

## 4. The four-vertex path

Every graph on four vertices is a cograph except P4 (the exact mask check is in the C++ certificate). Let the path vertices be a-b-c-d and also write a,b,c,d for their positive masses, summing to one. The entropy F for this path is explicitly:

    if bc≤ad:  F=H(p)-h(a+b);
    if bc≥ad:  F=h(a+c),

where h is binary entropy. Indeed the endpoint constraints x_a+x_b=x_c+x_d=1 must be tight, and the separate minimizers x_b=b/(a+b), x_c=c/(c+d) satisfy the middle edge constraint iff bc≤ad. Otherwise x_b+x_c=1 at the minimizer and x_b=x_d, x_a=x_c, giving the second formula. At equality the two formulas agree by independence of the 2×2 table. The complement path is c-a-d-b and has the opposite branch condition, proving directly

    F_(P4)(p)+F_(complement P4)(p)=H(p).               (2)

The lower rank profile we need for a single unmatched P4 is

    F_(P4)(p)≥Σ γ_S 1[P4[S] has at least one edge].   (3)

Denote the RHS by J. Every edge crosses the bipartition {a,c}|{b,d}; hence by (1), J≤h(a+c), proving the second branch. For the first branch, compare with the matching {ab,cd}. Its exact cograph rank is the number of these edges contained in S. Therefore J-[H(p)-h(a+b)]=γ_{bc}-γ_{abcd}: only the middle pair alone adds one, and the full four-set subtracts one. At ad=bc, independence gives H(p)-h(a+b)=h(a+c)≥J. To extend to ad≥bc keep b,c,a+d fixed. By the finite-difference formula following (1), twice integrating Φ''(z)=1/(1-z) gives

    γ_{abcd}-γ_{bc}
      = ∫_0^b ∫_0^c [1/x - 1/(x+a) - 1/(x+d)] du dv,
      x=b+c-u-v.

The integrable corner singularity is harmless. The integrand increases with ad at fixed a+d, because the sum of the last two reciprocals is (2x+a+d)/(x²+x(a+d)+ad). There exist positive a',d' with the same sum and product bc whenever ad≥bc. The difference is nonnegative there and thus nonnegative for the actual masses. This proves (3). All zero masses follow by continuity or restriction.

## 5. Exact finite proof of Theorem B

For a system on at most four points, for each e use the cograph exact rank if G_e is a cograph and the profile (3) if it is P4. Complementary P4 masks with total weights u,v can be paired to amount min(u,v), replacing their two rank profiles by |S|-1 using (2). For proper subsets S of size 2 or 3 this replacement leaves the rank sum unchanged (complement graph pair ranks add to |S|-1); for the full four-set it increases the lower profile by one per unit paired.

For |S|=2, weighted rank is ≥19 by the cut dual. For |S|=3, [entropy_certificate_agent15.py](../sims/entropy_certificate_agent15.py) enumerates all multisets of three anchor and five ordinary order types from the six permutations: 56×252=14,112 assignments. For each of the 45 edges it counts unanimous pair comparisons m_e, and checks Σ w_e[(m_e>0)+(m_e=3)]≥38. The exact minimum is 38 (288 equality assignments). These are precisely the rank contributions on a triple. Thus all proper-support coefficients already meet 19(|S|-1).

For |S|=4, relabel the points so the first anchor order is the identity. Permuting anchors/ordinary vertices preserves H* and weights; the remaining two anchor order types and the five ordinary order types can be chosen as sorted multisets from the 24 permutations. This covers all 300×98,280=29,484,000 assignments. For each edge, the mask of comparable pairs is the bitwise intersection of pair-agreement masks of its constituent order types. [four_block_agent15.cpp](../sims/four_block_agent15.cpp) computes the full-set lower rank sum using disjoint-union / complete-join recursion, rank 1 for P4, and complementary-P4 correction. Nonnegative partial sums justify pruning at 57. Exactly 1,935 assignments have initial lower rank sum below 57; after complement correction all but three have sum ≥57.

The three exceptions (all verified exactly by their graph masks) have the following form, with multiplicities interpreted as total weights:

    empty 114; K4 7; matching M 3; complement M (C4) 9;
    P4 P 9; complement P 3; and M⊂P.

Pair three units each of M/complement M and P/complement P. Each pair has entropy H(p), by the cograph formulas or (2). The residual contribution is 7H(p)+6H(p)+6F_(complement M)(p)+6F_P(p). Monotonicity of the constraint optimization under edge inclusion gives F_P≥F_M, and F_M+F_(complement M)=H(p). Hence these exceptions also have total entropy ≥19H(p).

For all nonexceptional cases each coefficient in (1) is at least 19(|S|-1), so nonnegativity of γ proves the desired inequality. Every check uses exact integers. For a substitution node, let x_(e,i)=h_e(child i)/h_e(parent). Along a common chain of child indices, child maximum chains concatenate, so the normalized vector is feasible in the chain polytope. Apply (4) and induct exactly as in the earlier signed-tree argument:

    |V(parent)| = Σ |V(child i)| ≤ Π h_e(parent)^(w_e/19) Σ_i Π x_(e,i)^(w_e/19)
              ≤ Π h_e(parent)^(w_e/19).

The leaf case is equality. This proves Theorem B.

## 6. Nine-edge cover classification

The second part of the Python checker enumerates all covers of the 127 unordered nontrivial cuts by at most nine edges. At each recursive node choose an uncovered cut with the fewest available covering edges. Branch on its first selected edge, deleting earlier options; every cover has a unique such branch. Prune only if maximum additional cut coverage times remaining count is less than the number of uncovered cuts. A cover with fewer than nine would be detected and fail the assertion. This search visits 48,108 nodes and yields 180 covers, all of type (2,6,1). With anchor labels 0,1,2 and ordinary labels 3,...,7, encode an edge by the sum of 2^i over its vertices. Representatives are

    (28,39,73,74,112,145,146,168,196)
    (23,41,74,88,100,140,162,176,193).

The exact S3×S5 orbit calculation yields two disjoint orbits of 90 each, whose union is the entire enumeration. The classification is a concrete starting point for stability analysis of the nine-rank injection (near saturation of its grid).

## 7. Scope and next directions

The unrestricted question is still open; in particular this note does not prove the all-arity entropy inequality. A strict finite entropy deficit (not necessarily a uniform-size gadget) now suffices to improve the exponent. Search should focus on truly nonsigned systems with at least five children, especially non-cograph comparability graphs. A single finite deficit can be converted to an explicit improved exponent by the balancing argument in §2. Conversely a structural entropy proof covering arbitrary finite systems resolves the exponent. Another route is to exploit the two classified rank-injection bases, whose joint consistency may yield a robust upper bound strictly below 9. External priority and independent review remain pending; no complete-original-problem increment.

Reproduction: python3 sims/entropy_certificate_agent15.py (standard library); g++ -O3 -std=c++17 sims/four_block_agent15.cpp -o /tmp/four_block && /tmp/four_block. Both exact certificates passed locally on 3 Dec 2026 UTC.
