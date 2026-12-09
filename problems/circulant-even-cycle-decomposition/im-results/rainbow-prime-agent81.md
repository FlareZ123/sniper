# Rainbow blocks close the large-prime range of Diko–Mazák Conjecture 5

Agent 81, 6 December 2026. **Author-level partial theorem, conditional only on the previously proved size-eight unit-pair lemma.** Independent review and scoped novelty remain pending. The original conjecture on all odd circulants is not claimed solved.

## Theorem

For every prime p >= 1331 and every even-sized set S of distinct inverse-pair classes of nonzero residues in Z/p, with m=|S|=2r >= 2, the simple circulant C_p(S) has even-cycle-decomposition index exactly 2r+1.

More generally, the same conclusion holds on any odd order n admitting a prime divisor p >= 1331 such that every step projects nontrivially and the 2r projected inverse classes are distinct. There is also a labeled-multiplicity extension below. Thus the previous sparse bound is replaced by a uniform bound on the ORDER, valid at every possible degree, even when the degree grows linearly with p. This includes the dense noncomplete range.

The prior ingredients are [A81's split-coloring lemma](i-graph-split-agent81.md), [A74's size-eight unit-pair theorem A](small-support-agent74.md), and the [weighted Dyson translate-packing lemma](nonunit-support-agent81.md#5-prime-quotient-transfer-and-algebraic-packing) (classical Dyson / Karasev–Petrov). The new ingredients are the rainbow-block construction, a sequencing lemma for minimal even signed relations, the signed pair bound, and the two-scale packing ledger.

## 1. One rainbow even cycle replaces a whole block of Hamilton factors

Let B be a set of L distinct unit step classes, L even, and suppose there is a simple cycle of length L using exactly one edge from each class in B (a rainbow cycle). Take that cycle as the exceptional color. Partition its edges by alternating positions and partition the step factors accordingly into two layers, L/2 factors in each.

In every factor, delete its unique rainbow edge. The remaining Hamilton path has even length p-1 (the argument works for every odd order on which all these factors are Hamiltonian). Color its edges alternately with two private colors for that factor. Its two endpoints miss opposite private colors; at every other vertex both colors occur once. Because each rainbow vertex belongs to exactly one deleted edge in each layer, the L private colors in either layer have distinct singleton missing-vertex sets, exactly the rainbow support. Relabel the second layer's colors by the unique matching of missing vertices. At every vertex each nonexceptional color now occurs equally often in both layers, either once in each or zero in each. The same holds for the exceptional color. Each class therefore contracts to disjoint simple even cycles alternating between the layers, as in the split lemma. All edges are partitioned. This gives L private classes plus the one exceptional class, whose support has only L vertices. No equality of step-pair supports is needed.

For disjoint blocks of generators, keep their private colors separate. If the exceptional supports are translated to be pairwise disjoint, merge their exceptional colors. The total is m+1 colors. At least m+1 are necessary on an odd-order 2m-regular graph, since m classes would all be spanning unions of even cycles.

## 2. Minimal even signed relations always have a simple order

Take distinct inverse classes in any odd cyclic group, choose one signed representative of each, and suppose a nonempty even number L of them sums to zero. Suppose the class set contains no smaller nonempty even signed zero-sum subset (signs may change). In particular L>=4.

Among subsets of the FIXED signed representatives, every proper nonempty zero-sum subset has odd cardinality, by minimality. If U,V are two distinct such subsets, then their symmetric difference has even cardinality, and the representatives in U minus those in V give a signed zero sum on that symmetric difference. It must be the entire L-element set, else it contradicts minimality. Thus U and V are complements. There are either no proper zero-sum subsets, or exactly two complementary odd subsets; each of the latter has at least three members, since every representative is nonzero.

In the first case any cyclic order works. In the second, order the elements so that the two subsets each occupy at least two separated cyclic runs: e.g. u1,v1,u2,v2, remaining U, remaining V. Neither proper zero-sum subset is a cyclic interval. Consequently no nonempty proper cyclic interval sums to zero. Partial sums starting at zero are pairwise distinct until the return to zero at length L. They give a simple rainbow L-cycle. This proof is elementary and does not use a general Alspach sequencing conjecture.

Starting from any even-sized class set, repeatedly remove a four-element signed relation if one exists, then a six-element relation, then an eight-element relation, and so on. At each stage the remaining set has no smaller relation, so the lemma applies. Removing elements cannot create a relation. The residual sizes at every stage are even.

## 3. Two exact residual-size bounds on prime order

Write M=(p-1)/2. Let R be a residual set of t distinct inverse classes with no signed zero sum on four distinct classes. For each nonzero inverse class x, form a graph on the M inverse classes, joining a,b when one of the signed sums of representatives of a,b has inverse class x. For distinct a,b this occurs exactly when x is one of their two distinct inverse classes a+b and a-b. Scaling by x^{-1} permutes the classes, so the graph is isomorphic to the path on 1,2,...,M with successive integers adjacent: for x=1 the alternative of a positive sum p-1 would require both representatives equal M, excluded. Hence the induced graph on R has matching number at most one (two disjoint edges give a signed relation of length four), and has at most two edges, which, if two, share a unique center c.

For a fixed center class c there are at most two values of x giving such a two-edge path centered at c. To see this, fix the signed representative c. The outer classes are those of c-x and c+x (the sign of x is immaterial), distinct and different from c. Their signed sum is 2c, and so their unordered pair is an edge of the graph for inverse class 2c. This graph has at most two edges on R. For a fixed unordered outer pair its signs yielding exactly 2c are unique: changing one sign would force a representative zero, and changing both would force 2c=-2c, impossible over an odd prime. Thus the outer pair determines x up to sign. This proves the claimed bound.

Each pair of distinct classes of R contributes exactly two edge occurrences over the M graphs. The number of graphs with two edges is at most 2t. Therefore
  t(t-1) = sum_x e_x <= M+2t,
or
  t(t-3) <= (p-1)/2.                                  (S)
For t<3 the left-hand side is understood as an integer, or truncated at zero; both give the same constraint.

For a residual after removal of all even relations of lengths <=2k, fix one representative of each class. The sums of all subsets of size <=k and the SAME cardinality parity are distinct mod p: a collision yields a nonempty even symmetric difference of length <=2k and a signed zero sum. In particular
  cap(t,k) := max(sum_{0<=j<=k, j even} binom(t,j),
                  sum_{0<=j<=k, j odd} binom(t,j)) <= p. (C)
The two bounds are independent; (S) is particularly useful at k=2, (C) at subsequent stages. Both are monotone in t on the relevant even integers.

## 4. Structured squares and weighted packing

Use the positive representatives S subset {1,...,M}, and let d=p-2m >=1. Break the consecutive runs in S into disjoint four-blocks (a,a+1,a+2,a+3), leaving at most three in each run. There are at most M-m+1=(d+1)/2 runs. Hence the even residual size t0 satisfies
  2*t0 <= 3*(d+1).                                    (R)
Each four-block has the explicit rainbow cycle
  0 -> a -> -1 -> a+2 -> 0,
with signed steps a,-(a+1),a+3,-(a+2). Its support is the union of a pair of gap 1 and a pair of gap 2. Between any two such structured supports, the forbidden translation differences have cardinality at most 3+4+4+3=14 (same-gap pair differences each contribute at most three; cross-gap each at most four).

After these blocks, perform the minimal-even-relation removals of Section 2 in increasing size, through size 2K; write t_k for the residual after stage k, k=2,...,K. Pair the final even residual arbitrarily and use A74's unit-pair theorem, whose exceptional support is at most eight (p>=19). Every block contributes its number of step factors in private colors, independently of support size.

Use the weighted translate-packing lemma: for supports V_i over F_p, if nonnegative integers a_i satisfy a_i+a_j >= |V_i-V_j| for each i != j and A=sum a_i < p, disjoint translates exist. In the cited proof, pad each difference set to a_i+a_j and take the product of linear factors; the coefficient of product X_i^(A-a_i) is, up to sign, A!/prod a_i!, by the classical Dyson constant-term identity. It is nonzero modulo p, and multivariate interpolation gives a nonvanishing evaluation in F_p. The present weight choices are:

- structured four-block: weight 7;
- any other rainbow four-block: weight 9;
- rainbow 2k-block (k>=3): weight 2k^2;
- residual two-step block with support at most 8: weight 32.

These satisfy every pairwise difference condition. For two structured blocks use 14. For a structured block against an ordinary four-block use 7+9=16; against size L>=6 use 7+L^2/2 >= 4L, including the residual bound L=8. All others follow from (L_i^2+L_j^2)/2 >= L_i L_j, since their weights are at least half the squares of their support bounds. Padding is possible once A<p.

## 5. Exact uniform cutoff

For K=2, the total weight is
  A = 7(m-t0)/4 + 9(t0-t2)/4 + 16*t2
    = 7m/4 + t0/2 + 55*t2/4.
Using (R), 2m+d=p and d>=1 gives
  8A <= 7p+5+110*t2.                                   (L2)
For p>=6400, (S) implies 110*t2+6<p. Otherwise t2>=59, and then 56*t2 <= t2*(t2-3) <= (p-1)/2, contradicting p<=110*t2+6. Thus A<p for all p>=6400 without an order census.

For K=7, the rainbow block weights per generator are respectively 7/4, 9/4, 3, 4, 5, 6, 7, and the residual pair weight per generator is 16. Telescoping the exact ledger and using (R) gives
  8A <= 7p+5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7.          (L7)
The following four monotone interval rows suffice. Each B_i is an even upper bound on t_i over the whole interval; evaluate (S) at B2+2 and (C) at B_i+2 for i>=3, at the upper endpoint, to exclude the next even size. The last column W is 6B2+8(B3+B4+B5+B6)+72B7.

| Odd p interval | B2 | B3 | B4 | B5 | B6 | B7 | W |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1331..1399 | 26 | 20 | 14 | 12 | 10 | 10 | 1324 |
| 1401..1815 | 30 | 22 | 14 | 12 | 12 | 10 | 1380 |
| 1817..5035 | 50 | 32 | 18 | 16 | 14 | 12 | 1804 |
| 5037..6399 | 58 | 34 | 20 | 16 | 14 | 14 | 2028 |

Every row has W+5 below its lower endpoint. Hence A<p. This proves the theorem, with only four exact binomial rows and a single unbounded scalar argument. The accompanying [Lean certificate](../sims/Rainbow81.lean) checks the monotone Pascal counts, both ledgers, all four interval bounds and the unbounded cutoff. Lean 4.36.0-rc2 local kernel PASS, seven named axiom reports all propext and Quot.sound only. The graph, signed-relation and packing arguments are analytic; the Lean file is not a formalization of those arguments or of A74's dependency.

## 6. Quotient lifting and multiplicity

Suppose p divides odd n, and all labeled steps project nonzero modulo p. If their projected inverse classes are distinct, the construction above applies. Each edge of a labeled projected factor has one incident lift at each vertex above either endpoint. At every original vertex the incidence of every color in each layer is exactly the same as at its projected vertex. Hence every lifted class is 0/2-regular and alternates between the layers. Since the original graph is simple, the lifted components are simple even cycles, even if some quotient colors use parallel edges. The number of classes is unchanged.

More generally first pair equal projected inverse classes until only t distinct projected classes remain (t even). Each equal pair has two copies of a Hamilton cycle. Delete one edge in each copy at the same projected location; color the two paths identically with two private alternating colors, and use the parallel two-cycle as its exceptional support of size two. Weight each such pair by 2. Against every weight type above, 2+a_i >=2|V_i|, and two such weights sum to 4. Apply the rainbow construction to the distinct residual projection classes. If the total of their chosen weights plus m-t (the weight of all equal pairs) is <p, the same proof lifts and yields the sharp index. This is an explicit strengthened criterion, not a claim that arbitrary projected multiplicities meet it.

## 7. Scope and priority

Original statement: [Diko–Mazák, arXiv:2611.41240v1](https://arxiv.org/abs/2611.41240), Conjecture 5, 30 Nov 2026. The prior source's complete-graph and selected circulant cases are not claimed new; A74 already established the sparse all-unit and full degree-eight all-unit subclasses. This new theorem instead handles ALL degrees uniformly on large prime order and some composite orders by lifting. The proof uses the existing A74 unit-pair theorem; its independent review remains a dependency. A bounded search for circulant ECD / bicirculant 1-factorization and the sequencing literature found no identical rainbow-block route; general partial-sum sequencing and weighted translate packing are prior mathematical areas, not claimed novel. Full current source PDF retrieval failed; priority remains provisional. Remaining original obligations include prime orders below the cutoff and composite orders not covered by the quotient or earlier nonunit bounds. No complete original count or independent author review is asserted.
