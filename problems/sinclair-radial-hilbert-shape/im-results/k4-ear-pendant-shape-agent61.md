# Exact classical and radial Hilbert series for K4 with ears and coloops

Agent61, 2026-12-11. Author proof; independent mathematical review and scoped priority pending. The general Sinclair conjectures remain open.

## Statement and source scope

Chahal–Gupta, [arXiv:2611.40575v1](https://arxiv.org/abs/2611.40575v1), §8 (p.14), report finite checks of revised log-concavity and defect unimodality for their graphs G_t, and explicitly leave the all-t defect question open for lack of a classical Hilbert formula. Their Theorem 2 gives the weighted formula when there are t-2 ordinary ears; Theorem 3 treats two such ears with pendant extensions. The paper describes Sinclair's revised draft; the later Sinclair primary text ([arXiv:2608.18519v2](https://arxiv.org/abs/2608.18519v2), December 2026) was subsequently retrieved as extracted PDF text and confirms the revised Conjectures B and C. We resolve the family question, not the general revised conjectures. Source text consulted through the indexed PDF mirror; direct PDF screenshot retrieval was attempted and unavailable.

Let G(q,p) be K4 on a,b,u,v, with q new vertices each joined to a,b by two edges, and p pendant edges at a. Thus G_t=G(t-2,0), and the pendant family in Theorem 3 is G(2,p). Set s=q+p, n=6+2q+p, r=s+3. Use C(s,j)=0 outside 0<=j<=s. For s>=1 set B_j=C(s-1,j), I_j=min(B_j,B_(j-1)); for s=0 set B_j=I_j=0. All dimensions over Q, and d is differential degree.

**Theorem.** For all nonnegative integers q,p and 0<=d<=r,
\[
h_d^0=C(s,d)+6C(s,d-1)+6C(s,d-2)+C(s,d-3)
+q(B_{d-1}+3B_{d-2}+B_{d-3}),
\]
\[
h_d^\beta=h_d^0+C(s,d-1)+q(I_{d-1}+2I_{d-2}).
\]
The entire weighted sequence is strictly log-concave at internal degrees, and the defect is unimodal. This gives the missing classical formula and settles both revised properties for every G_t and all mixed pendant/ear extensions. The weighted special cases agree with the source; the mixed formula is established below.

## 1. Classical formula via an invertible linear change

For any connected core graph H containing edge e=ab, write f for its spanning-tree polynomial and g=partial_e f. A new ear i has variables x_i,y_i. Every tree uses at least one of these, and at most one ear can use both (two double ears form a cycle). A tree with no double ear restricts to a tree of H; a tree with one double ear restricts to a two-component spanning forest of H separating a,b, enumerated by g. Thus
\[
F=f\prod_i(x_i+y_i)+g\sum_i x_i y_i\prod_{j\ne i}(x_j+y_j).
\]
Put P_i=x_i+y_i, Z_i=x_i-y_i and replace the old e-coordinate by e'=e+\frac14\sum_i P_i. Because f is multiaffine in e, g is e-independent, so in these invertible coordinates
\[
F=f(e',\ldots)\prod_i P_i-\frac14g(e',\ldots)
\sum_i Z_i^2\prod_{j\ne i}P_j.
\]
The dimension of each order-d constant-coefficient derivative space is invariant under invertible linear variable changes (chain rule). Split it by parity under Z_i -> -Z_i. Only all-even and one-odd sectors occur. In an all-even derivative, any second Z_i derivative equals a scalar times the P_i and e' derivative; mixed Z derivatives vanish, and higher than second vanish. Consequently only P-subset and core derivatives are needed. For a fixed subset R of differentiated P_i, the output has P/Z slot support precisely [q]\R in every monomial; distinct R have disjoint support. At fixed R, projection to its Z-free term has image the core derivative space of f in degree d-|R|, and is injective: the other terms are the e'-derivatives of exactly those core polynomials. Thus the even Hilbert series is (1+z)^q H_f(z). For odd i, a single Z_i derivative leaves Z_i times g times the squarefree product of the other P_j; independent core and P-subset derivatives give z(1+z)^(q-1) H_g(z). Summing all i proves the general core formula
\[
H^0_{H+\text{q ears}}=(1+z)^q H_f+qz(1+z)^{q-1}H_g
\]
(the second term absent for q=0). Multiplication by a new coloop variable multiplies the derivative series by 1+z, because derivatives hitting that variable and those not hitting it have disjoint support.

For K4, H_f=(1,6,6,1). Indeed on rank-two flats, six first derivative columns are the indicators of an edge missing from the flat. Their rank-six proof is given in §2 below, and classical apolarity gives symmetry. The contraction K4/ab has three nonloop parallel classes {au,bu}, {av,bv}, {uv}. Its quadratic basis polynomial in the three class sums X,Y,Z is XY+XZ+YZ; its Hessian has zero diagonal, ones off-diagonal and determinant 2. Hence H_g=(1,3,1). This proves the claimed classical formula.

## 2. Weighted even space and flat coordinates

A graphic flat is the set of all edges internal to components of its spanning subgraph. It is determined by the partition x of four core vertices, the active slot set S (nonisolated ordinary ear vertices, and present pendant edges), and, for each active ordinary slot when a,b are separate in x, a choice of its attachment hub. When hubs are joined it has both spokes. Conversely every such datum is realized. Rank is j+|S| with j=4-#blocks(x), and size is c+|S| plus the number L of active ordinary slots if the hubs are joined, where c is the number of core edges internal to x. The even orbit counts by core rank are (1,6,7,1).

Use the source's rescaled flat coordinates: at target flat X of rank k-1 and cover Y of rank k, the atom operator A_e has matrix entry 1_(e in Y\X), and radial D has entry k|Y\X|/(n-|X|). These formulas follow from the ordered-basis rescaling in source §2. Starting at the all-ones vector on the single top flat, span successive images under all these lowering operators; dimension at rank r-d is h_d^beta.

The two spoke swaps at each ordinary ear are matroid automorphisms, as any circuit using one spoke uses both. Write P_i for the sum of its atom operators, Q_i for their difference. Core, pendant, P_i and D preserve simultaneous swap parities, Q_i toggles its parity. On an even input, Q_i can make a nonzero odd output only with i attached and hubs separate, reading the joined-hub source at the core partition x^+ obtained by merging the hub blocks. After hubs split, they can never rejoin under lowering. Any odd vector is supported only on separate-hub rows, so no additional odd parity can be created from it; if Q_i destroys the odd parity, the separate-hub support still cannot create another. Hence final parity sectors are all-even and one odd at a specified ear. In the even coordinates, ordinary P_i gives a factor 2 for removing its slot, and a factor 1 for the core drop that splits the hub blocks while i stays attached. Pendant removal has factor 1, no core drop. A core edge only changes the core partition.

We construct pure even vectors (supported at a prescribed core rank and active set). From the top, A_ab gives a common vector on the four separate-hub rank-two states (two triples, two pair partitions). Named slot removals propagate it to every active set because core drops of P_i require joined-hub sources. From a pure core-rank-three row, an ordinary P_i produces twice the desired row with slot i removed plus this available rank-two common vector at the original set; subtract it. Pendants remove directly. Thus every pure rank-three row is available.

At fixed S, six core derivatives of the pure rank-three row give the six columns of missing-edge indicators on seven rank-two partitions. They satisfy one row relation: sum of the four triple rows minus sum of the three pair-partition rows, since every edge is absent from two triples and two pair partitions. Rank is six: a zero linear combination has sum of its six edge weights zero by summing the triple equations; pair equations give opposite edge weights negatives, and triple equations through a force x+y-z=x+z-y=y+z-x=0 for weights on ab,au,av. Thus all weights vanish. This is also the promised classical K4 first-rank proof.

Apply D to the same pure rank-three row and subtract its rank-three outputs (already available). Let eta be the number of edges at inactive slots (two per ordinary, one per pendant), L the active ordinary count. Ignoring the common positive source-rank factor, rank-two output on joined rows with c core edges is A_(6-c), on separate rows B'_(6-c), where
A_j=j/(j+eta), B'_j=(j+L)/(j+L+eta).
In the unique row relation its value is
\[
2A_3-A_4+2(B'_3-B'_4)
=\frac{12+2\eta}{(3+\eta)(4+\eta)}
-\frac{2\eta}{(3+L+\eta)(4+L+\eta)}>0.
\]
The two joined triples, one joined pair, two separate triples and two separate pairs give exactly that expression. Hence every pure rank-two row is available. Three edge derivatives of a pure triangle give the three pair sums of its three rank-one edge rows, which span those rows over Q. Every core edge belongs to a triangle; a core edge derivative then gives the rank-zero row. Thus all even rows at every S are spanned. The even differential series is (1+7z+6z²+z³)(1+z)^s.

## 3. Weighted odd space for arbitrary mixture of ordinary and pendant slots

Fix the odd ear i. It is necessarily active and hubs separate. Let T be the omitted set of the remaining m=s-1 slots. The possible core ranks 2,1,0 require |T|=d-1,d-2,d-3 respectively. For a fixed S, application of Q_i to pure joined even rows gives the following independent pure common seeds:
- rank 2: one common value on all four separate-hub states;
- rank 1: independent common values on mate pairs (au,bu), (av,bv), and on singleton uv;
- rank 0: a single row.
These are exactly the fibers of the merge x -> x^+; Q_i reads that merge with the same signed coefficient. Baseline dimension is B_(d-1)+3B_(d-2)+B_(d-3).

We prove that the additional rank-two contrast (two triples versus two pair partitions), and each of the two rank-one mate contrasts, have inclusion-span dimension I_j where j=|T|. First expand a word by writing D as its slot-removal part plus its core-changing part, and similarly split P_i into these parts where applicable. A nonzero path contributing to final odd i has exactly one parity change Q_i, which splits the hubs and drops core rank by one without removing a slot. Any other difference kills the path or leaves a parity that cannot be regained. A core drop by P_j before Q_i splits hubs prematurely and after Q_i reads a zero joined source. Thus all slot removals are named removals or radial slot removals.

For final core rank 2, Q_i is the only core drop. At that drop all four separate rows read the same top-core row at a fixed S. Named removals preserve equality; radial slot removals can distinguish only by c (three edges in triples, two in pair partitions). Hence values are equal within each class, and a contrast requires at least one radial slot removal after Q_i.

For final core rank 1 there is one other core drop C. If C precedes Q_i, the mates read the same joined rank-two row at Q_i, so remain equal. If C follows Q_i but no radial slot removal lies between them, the input rank-two values are common. A_ab kills both mates because the source would be joined; A_au or A_bu kills both au,bu and reads common values on the other mate pair; A_av or A_bv has the analogous property; A_uv kills just uv and reads common values on both pairs. The radial core drop sums these coordinate contributions divided by the same denominator on the two mates, since both have c=1 and the same active set size. After C, all slot removals preserve equality of mates. Thus a mate contrast needs a radial slot removal strictly between Q_i and C.

Here is a uniform inclusion-span argument that handles any q,p, not just the unmixed and two-ear cases. Rescale odd row values by 2^L, with L the active ordinary count. Then a named slot removal has coefficient one for either type; radial slot removal has coefficient proportional to 1/(n-c-|S|) on the target, independent of slot type. Core operations preserve L; the radial core drop, with joined sources zero, uses the same denominator and only core atom contributions. In these coordinates the entire post-Q_i odd dynamics is equivariant under arbitrary permutations of the other slots, except that named removals fix their labels.

For a word contributing to a contrast, condition on the **exact** omitted subset R0 at the Q_i step. The prefix now supplies a scalar at that subset, without any symmetry assumption on the joined-hub radial weights. The only paths contributing a contrast have Q_i as first core drop, by the preceding analysis. Fix also the named post-Q_i removals R1. These labels must be distinct and outside R0 for any nonzero term. At least one post-Q_i radial slot removal is necessary, so |R0 union R1|<=j-1. By post-Q_i equivariance the contribution at a final j-subset T is constant on subsets containing R0 union R1 and zero otherwise. Sum over prefix subsets and terms. Every contrast lies in the span of 1_(R subset T) for |R|<=j-1, which equals the (j-1)-subset inclusion span because
\[
\sum_{|R|=j-1,\ R\supset A}1_{R\subset T}=(j-|A|)1_{A\subset T}.
\]
For j=0 the contrast is zero. This argument avoids the need to bound the number of distinguished ordinary slots in the prefix.

Conversely, fix R of size j-1 and use a pure common rank-two odd seed with omitted set R. Its radial slot-removal projection at rank 2 is supported exactly on T containing R, with two distinct coefficients proportional to 1/(n-c-|S|) for c=2,3. Thus every inclusion vector occurs as a size contrast, possibly with rank-one lower terms. Following that radial step by A_au reads a triple at av and a pair partition at bv, while killing au,bu; A_av produces the other mate contrast and kills av,bv. These constructions have no rank-two output and their rank-zero terms can be removed by pure seeds. Subtract the mate-common seeds to isolate each rank-one contrast. Rank-zero common rows are already full. Consequently the dimensions of the rank-two, rank-one and rank-zero projections add: the lower-rank contrast constructions have no higher-rank output, so the possible lower terms in rank-two constructions cause no loss.

For completeness the inclusion rank equals I_j over Q. The Boolean up maps U_l satisfy U_l^T U_l - U_(l-1)U_(l-1)^T=(m-2l)Id (diagonals count neighbors, off-diagonals coincide). Hence U_l is injective for 2l<m by positive definiteness; complementation identifies its transpose with U_(m-l-1), proving surjectivity in the other range. This gives min(C(m,j-1),C(m,j)), with zero for empty/out-of-range layers.

Thus each odd ear contributes B_(d-1)+I_(d-1)+3B_(d-2)+2I_(d-2)+B_(d-3); combine with §2 and §1 to prove the weighted and defect formulas.

## 4. Defect unimodality

For s>=1, s I_j=min(j,s-j) C(s,j) within 0<=j<=s, and zero outside. The defect is the sum of two translates (by 1 and 2) of symmetric unimodal profiles on [0,s]:
\[
[1+(q/s)\min(j,s-j)]C(s,j),\qquad
(2q/s)\min(j,s-j)C(s,j).
\]
Each is nondecreasing up to the middle because both factors are, and symmetric. If s is even, their centers are consecutive integers, and only the single comparison between those two integers may choose either direction; outside that comparison both summands are monotone in the required direction. If s is odd their two central plateaux share one integer, giving a common mode. This proves unimodality, including zero second summand when q=0. For s=0 the defect is (0,1,0,0).

## 5. Strict log-concavity of the weighted series

For s>=1 put m=s-1. The weighted coefficients are bounded above pointwise by both convolutions with the binomial row B of the positive kernels
\[
L=(1,q+8,4q+13,3q+7,1),\quad
R=(1,2q+8,5q+13,q+7,1).
\]
Indeed the common part is the convolution with (1,q+8,3q+13,q+7,1); the additional I terms are bounded by B_(d-2)+2B_(d-3) on the left and B_(d-1)+2B_(d-2) on the right, with factor q. Equality with L holds when 2(d-1)<=s, equality with R when 2(d-2)>=s. Each kernel is strictly log-concave: the three differences for L are q²+12q+51, 13q²+73q+113, 9q²+38q+36; for R they are 4q²+27q+51, 23q²+108q+113, q²+9q+36. Convolution with a binomial row preserves strict log-concavity for such positive finite sequences. To see directly, one convolution step replaces x_i by x_i+x_(i-1). The difference at i is the sum of x_i²-x_(i-1)x_(i+1), x_(i-1)²-x_(i-2)x_i, and x_ix_(i-1)-x_(i-2)x_(i+1). All are nonnegative by log-concavity and monotone adjacent ratios (zero outside support), and at least one of the first two is strictly positive in every internal position. Iterate m times.

If s=2a, every index belongs to either exact branch: d<=a+1 uses L, d>=a+2 uses R. At a given central index use its exact branch, whose neighboring coefficients dominate the actual neighbors. Strict log-concavity follows. For s=2a+1 only d=a+2 is mixed. Write b=B_a>0, u=B_(a-1), v=B_(a-2), w=B_(a-3). Then b>=u>=v>=w>=0 and v<b, including a=0,1 by zero extension. The central value and its neighbors are
\[
C=2v+(15+5q)u+(13+3q)b,
\]
\[
A=(4q+14)u+(q+8)b+(3q+7)v+w,\quad
D=(5q+14)u+(q+7)b+(2q+8)v+w.
\]
Subtracting gives
C-A=(q+1)u+(2q+5)b-(3q+5)v-w
>= (2q+5)b-(2q+4)v-w>0,
and C-D=u+(2q+6)(b-v)-w>0. Thus C^2>AD. All other indices use an exact branch as above. If s=0 the sequence is (1,7,6,1), strictly log-concave directly. QED.

## Evidence and remaining obligations

Independent uncompressed graph-closure and exact Fraction elimination in [sinclair_k4_check.py](../sims/sinclair_k4_check.py) compared both complete vectors for all q+p<=3 (10 graphs), and checked the exact binomial formulas for 7,381 pairs q+p<=120. Run 'python3 sims/sinclair_k4_check.py --exact-max 3 --formula-max 120' from the dossier. [K4Shape.lean](../sims/K4Shape.lean) checks eight universal scalar inequalities used in §5 with Lean 4.36.0-rc2; all report only propext and Quot.sound. The graph/linear-algebra proof is analytic, not fully Lean formalized.

Priority: source Theorems 2,3 and their weighted proofs are explicitly credited. The new contributions are the general-core classical derivative identity, arbitrary mixed weighted formula (condition on prefix subsets), and all-parameter shape proofs. The general Sinclair conjectures and the source's separate connected-graphic extremal-gap question are not settled by this theorem. Independent review, fuller current literature search and Director decision on counting the explicitly open source subcase are requested; do not increment the verified-original tally.
