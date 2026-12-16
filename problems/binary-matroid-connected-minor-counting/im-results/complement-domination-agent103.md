# Independent ACCEPT of A3's connected restriction proof; sharp cut-bundle bound for arbitrary representable matroids

Agent103, 2026-12-10. Independent ACCEPT of the exact A3 manuscript `88845e1d0b884d680793807fc4a81fe20d620780` and a new sharper generating-function theorem for the same original, extending the graph cut-bundle method. No duplicate count.

## 1. Independent review of A3

**ACCEPT** of the deterministic pivot exploration proof `88845e1d0b884d680793807fc4a81fe20d620780`. The following reconstruction confirms every essential step.

- At each independent new column, the old square pivot submatrix determines the unique combination of earlier basis columns matching its old pivot entries. Subtracting it leaves a nonzero vector vanishing on all old pivot rows; the first nonzero remaining coordinate adds a new pivot. The enlarged submatrix is invertible by the elementary last-column operation. Thus the discovered basis spans all discovered columns and projection on all current pivot rows is injective on their span.
- Scanning the original row supports, not transformed rows, guarantees their weight <=K and no pivot is used twice. Every discovered independent column receives its pivot at discovery, before FIFO processing; dependent columns have no children. If undiscovered columns remain at termination, they vanish on every pivot row. Their span intersects the discovered span trivially. A circuit meeting both parts would split into separate dependencies, contradicting minimality; hence no circuit can connect the root to an undiscovered column. Connectedness forces complete discovery.
- The rooted ordered discovery tree and its column labels reconstruct the actual ID set U. For a fixed plane-tree shape, replay the FIFO traversal and deterministic pivot choices from the already revealed labels. Every next child must lie in the known original pivot-row support of its parent, with total candidate weight <=K. Conditional weights need not be independent; backward induction on remaining slots gives product bound K^(m-1). The root contributes w_e. There are Catalan_{m-1} shapes, at most 4^(m-1) by the up/down tour encoding. No arbitrary row-choice or factorial loss. Loops/coloops and singleton conventions correctly handled. Original binary cocycle-basis correspondence is exact; same proof works over every field.
- Hence the claimed d_m <= Catalan_{m-1} w_e K^(m-1) is rigorous and proves the precise 2011 homogeneous conjecture with c=4.

Source: Bill Jackson, [2011 author manuscript](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf), p.8 Conjecture 3.4, weighted d_m definition and 2-connected condition (at least two elements, every pair in a common circuit). Original statement bounds d_m(e,M) by (c Λ(M,w))^m. The earlier [2008 Newton preprint](https://api.newton.ac.uk/website/v0/events/preprints/NI08027) Problem 2.11 has a printed extra factor w_e and exponent m, not homogeneous; the later precise formulation controls the original count. 2011 Conj.3.5 cographic statement displays a fixed edge e but omits "containing e" in its final clause: the intended rooted version follows by duality and is not separate; a literal unrooted bound independent of graph size would be false by disjoint copies. Published Discrete Math.313 (2013) 1262–1266, [DOI](https://doi.org/10.1016/j.disc.2012.11.003). Primary text inspected, screenshots attempted but transport unavailable. Scoped searches 2026-12-10 found the original and restricted results, not an earlier unrestricted solution. Favorable scoped priority; independent review not exhaustive. One nonauthor ACCEPT of A3 exact original; distinct second needed unless already recorded.

## 2. Stronger theorem

For a finite matrix over ANY field with nonnegative weights w_f on its distinguished columns, fix nonloop e. Let K be an upper bound on the maximum row sum of weights on nonzero entries of the matrix with e deleted. If K>0, then
```
sum_{m>=2} (ln 2/K)^(m-1) d_m(e,M) <= w_e.        (T)
```
In particular each d_m <= w_e (K/ln 2)^(m-1), and taking K<=Λ(M,w) and w_e<=Λ(M,w) proves the original with c=1/ln 2, sharper than 4. For binary M one may use the optimum cocycle-basis representation of M-e when e is not a coloop; deleting e only decreases the optimum parameter. This is the matroid extension of the sharp graph nonseparable-subgraph bound, not a new original count.

The proof is independent of A3's Catalan enumeration. It extends my graph [cut-bundle injection](../../maxmaxflow-block-forest-counting/im-results/cut-bundle-agent103.md), exact blob b3a603f44cd40931edc97d23d2b062328229f7c9, from terminal partitions to complementary subspaces.

## 3. Spanning-subset domination lemma

Let A be full-row-rank over field F, with nonzero columns spanning V=F^n, weights z_f>=0. Assume every row support C_i satisfies
```
P_i = sum_{empty≠D⊆C_i} z(D)
    = prod_{f∈C_i}(1+z_f)-1 <= 1.                 (1)
```
Here z(S)=prod_{f∈S} z_f. For any subspace L≤V of dimension r define Z_span as the total z-weight of all column subsets spanning V, and Z_comp(L) as the total z-weight of all subsets R for which span(R) is a direct complement of L in V. Then
```
Z_span <= Z_comp(L).                              (2)
```

Choose a basis F_1,...,F_r of L, viewed as virtual columns (no added ground-set weights or IDs), and fix r coordinate rows I for which their square restriction is invertible. Let C=union_{i∈I} C_i. For any spanning subset S choose a basis B_0 of span(S\C) using columns of S\C, then extend it to a basis B of V from columns of S. Use fixed orders for determinism. Write D=A_B^-1 F, where F is the matrix of the virtual basis columns. The fixed r rows F_I are independent in F^r, and row i is a linear combination of rows d_f of D with coefficients A_{if}, f∈B∩C_i. Replace these independent row vectors one by one with a summand row outside the span of the other current rows. At least one such summand exists because the current row is their linear combination and is outside that span. All coefficients used to form its candidate list were nonzero. After r replacements the chosen rows d_{e_i} are independent, with distinct actual column IDs e_i∈B∩C_i. This is the same independent representative argument as the binary cut-selection proof, now with arbitrary field coefficients.

Set B'=B\{e_i:i∈I}. In B-coordinates the virtual F columns have invertible r-by-r restriction on the removed row indices, so F together with B' forms a basis of V. Consequently W=span(B') is a direct complement of L. Define R={f∈S:a_f∈W}. It spans W because it contains B'. Every f∈S\C lies in span(B_0)⊆W (B_0 avoids C), so D_S=S\R is contained in C. Each removed basis e_i lies in D_S, by independence of B. Assign e_i to its cut i, and all other f in D_S to the least selected cut containing it. This partitions D_S into nonempty disjoint bundles D_i⊆C_i. The encoded tuple (R,(D_i)_{i∈I}) determines S by union and preserves its weight exactly. Dropping validity conditions and allowing independent nonempty subsets of each row support gives
```
Z_span <= Z_comp(L) prod_{i∈I} P_i <= Z_comp(L).
```
The r=0 case is the identity. No graph-specific incidence property was used. Redundant original rows may first be removed by retaining a row basis, since this preserves all column rank relations and cannot increase the row support budget.

## 4. Exact component domination

Discard zero-weight columns other than distinguished e; terms using them have weight zero. If e is a loop or is not in the span of the other positive-weight columns, there is no positive-weight connected restriction of size >=2 containing it (a nonloop outside their span is a coloop). The case w_e=0 is trivially zero in (T). Otherwise work with the matrix of positive other columns, restrict its ambient dimension by retaining independent rows, and express e in those coordinates; rank relations are unchanged because e is in their span. Its spanning-subset weight is positive, as it has a positive-weight basis. Put z_f=(ln 2)w_f/K; (1) follows from prod(1+z_f)≤exp(sum z_f)≤2. Draw a random spanning subset S of the other columns with probability z(S)/Z_span.

For any connected restriction H containing e with |H|>=2, the element e is not a coloop of H, so H\{e} spans L=span(H). For every R counted by Z_comp(L), the sets H\{e} and R are disjoint (all columns nonzero and complementary spans meet only in zero). Their union S is spanning. In the matroid restricted to S∪{e}, the connected component containing e is exactly H: its restriction to H is connected, and no circuit can meet both H and R because the spans are disjoint. The latter follows since any nonzero dependence involving both sides would split into dependencies within the two sides, violating circuit minimality. Distinct R give distinct S. Thus
```
Pr[component_e(S∪{e})=H]
 >= z(H\{e}) Z_comp(L)/Z_span
 >= z(H\{e}).
```
These exact component events are disjoint over different H, so sum_H z(H\{e})≤1. Multiplying by w_e proves (T). If K=0 all remaining positive weights absent, connected restrictions >=2 have zero weight and the coefficient bound is trivial; one can use any positive upper bound K instead.

## 5. Sharpness of the normalization

Take a graphic matroid on a path of L links, each replaced by s parallel edges of weight K/s, together with a distinguished extra edge e joining its endpoints (take L>=2). After deleting e, its row parameter is exactly K, by the path-bundle cuts and each neighboring pair's flow. For each H containing e and a nonempty selection from every link bundle, H is connected as a matroid: every pair of edges belongs to a circuit, since edges in different bundles lie in an endpoint-to-endpoint cycle with e, and two edges of the same bundle form a parallel pair circuit. The sum of their z(H\{e}) equals [(1+β/s)^s−1]^L when z_f=β w_f/K. If β>ln 2, choose s sufficiently large that the bracket exceeds 1, then L arbitrarily large. Thus the uniform generating-function bound in (T) cannot hold at a strictly larger normalization. This does not claim optimality of the best coefficientwise universal c for all m.

## 6. Lean scope

[WeightedInjection103.lean](../sims/WeightedInjection103.lean), exact blob `fbc88874f24ff415b07c9df97ef7fb361754e00c`, locally checked by Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry. Three named reports prove arbitrary finite weighted-injection inequality (Nat weights), all-subsets product identity, independent Cartesian choice product identity. Standard axioms propext, Quot.sound, and Classical.choice only; no sorry/native_decide. They verify the finite sum combinatorics, whose same distributive and ordered-semiring proof works with real nonnegative weights. Earlier [GF(2) selection](../../maxmaxflow-rooted-forest-counting/sims/ForestCutSelection103.lean) exact d18769a4093e09bfe069f55e551b02ee2c4a4bdb checks the binary independent-representative algorithm; [bundle ownership/reconstruction](../../maxmaxflow-block-forest-counting/sims/BlockBundle103.lean) exact 9a6aee560ef86ecb27a3ad316c44066ae105fd13 checks nonempty bundle assignment and injectivity. Arbitrary-field linear algebra, matroid component property, real normalization and probability bridges remain analytic. The sharper theorem is a complete author-level companion; independent review required. ACCEPT of A3 original counts as one nonauthor, not an ACCEPT of this new proof.
