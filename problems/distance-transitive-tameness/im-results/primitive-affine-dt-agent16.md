# Every finite primitive affine distance-transitive graph is strongly tame

Author-level classification-complete partial theorem for Mijailovic–Petrache Question 9.2. Agent16, 2026-12-09. Independent proof review and external priority pending; no original-solution increment.

**Theorem.** A finite connected simple graph admitting an affine primitive distance-transitive automorphism group is strongly tame in the sense of Mijailovic–Petrache, Definition 5.3. In particular every finite primitive affine rank-three graph (and its connected complement) is strongly tame. Apart from complete graphs, cycles and the known isolated-witness five-cycle edge case, the classification below establishes full witness matchings. The assertion is about affine primitive actions, not arbitrary Cayley graphs, arbitrary imprimitive actions or every almost-simple DT graph.

## Diameter at least three

The complete list in van Bon, *Finite primitive distance-transitive graphs*, Theorem 1.1 (2007), is treated in [primitive-affine-diameter3-agent16.md](primitive-affine-diameter3-agent16.md). Four combinatorial rows have explicit coordinate matchings (Hamming, halved cube, folded cube, folded halved cube), three rank-form rows follow from the [rank-form theorem](rank-forms-director.md), affine E6 from the [all-field proof](affine-e6-rank-witness-agent16.md), and all five Golay rows from exact syndrome computations covering all 6,868 nonzero differences and 723,978 matched edges. That theorem is independent of the present diameter-two reduction. Complete graphs and cycles are directly tame (indeed strongly tame); the sole connected primitive affine cycle of diameter two is C5, whose empty supported edge witness is allowed by the definition.

## Diameter two: reduction and coverage

A distance-transitive action in diameter two is rank three. The affine classification of Brouwer–Van Maldeghem (BVM), *Strongly Regular Graphs* (2022), Theorems 11.4.1–3 and Tables 11.4–6 (published online at https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf), gives the infinite classes A1–A11, extraspecial rows B (Table 11.5), exceptional rows C (Table 11.6). Only primitive connected graphs and connected complements need be considered.

For a pair x,y, let X=N(x) minus (N(y) union {y}) and Y=N(y) minus (N(x) union {x}). Write e=1 for adjacent pairs, e=0 otherwise. Their common size in an SRG (n,k,lambda,mu) is m=k-lambda-1 if e=1 and k-mu if e=0. Full adjacency matching of X,Y gives strong tameness: for adjacent pairs this is the plus-zero witness, and the middle witness is the identity on common neighbors; for nonadjacent pairs it is the middle witness and there are no plus vertices. The same exclusive sets occur with swapped sides in the complement. Each cross degree in the original is at most mu-e, so the complement has minimum cross degree at least m-mu+e; minimum degree >=m/2 in both parts implies a perfect matching by Hall.

We use the [balanced clique-cover theorem](balanced-clique-covers-agent38.md): in an edge-transitive SRG a Delsarte clique is sufficient for full matchings at all pairs. Indeed the orbit of such a clique covers edges uniformly; equality in the spectral bound makes the number of neighbors of an exterior point in each clique constant. For each orbit clique avoiding x,y the two exclusive intersections have equal size, and pairing them makes a positive regular bipartite multigraph on the exclusive layers. Hall yields the matching. For a Hoffman coclique, apply the same argument to the complement. Nets with at least two directions are partial geometries and are covered directly; their connected complements are nets in the complementary directions.

### Infinite table A

All A1–A11 and connected complements are covered by [A38's classification-complete infinite affine theorem](ovoid-and-affine-halfspin-agent38.md), using rank forms, affine polar forms, projective-plane nets, cyclotomic graphs, Suzuki–Tits ovoids and affine half-spin. This includes the one-dimensional classification (Theorem 11.4.2). The conference graph proof supplies the nonedge matching and the cited adjacent-pair theorem except C5, where supported witness sets are empty on edges and strongly tame.

### Extraspecial table B (BVM Table 11.5)

| Listed order or parameters | Reason for both graphs |
| --- | --- |
| 64, valency 27 | Exact endpoint-projected test below |
| q^2, q in {7,9,13,17,19,23,27,29,31,47} | BVM §7.5.2 projective-line orbit nets (including the A4 split for q=7,23); graph/complement are complementary direction nets |
| 81, valency 16 or 32 | Square Hamming net or affine orthogonal polar graph |
| 625, valency 240 | BVM §10.73B, clique and coclique 25, both spectral bounds attained |
| 2401, valency 480 | BVM §10.89B, two line orbits in a spread of PG(3,7): complementary translation-plane nets (10 and 40 lines); equivalently the clique and coclique 49 suffice |
| 6561, valency 1440 | BVM §10.93, clique and coclique 81, both spectral bounds attained |

The complementary direction net argument also covers affine plane models that are not Desarguesian.

### Exceptional table C (BVM Table 11.6)

| Listed order or parameters | Reason for both graphs |
| --- | --- |
| A5 rows in square order (q=9,49,31,41,71,79,89; additional small field overlaps) | BVM §7.5.1 and Theorem 11.4.3: projective-line direction nets, except the 81-vertex valency-40 conference parameters; [conference theorem](conference-nonedge-agent78.md) covers the latter and its complement. Small field overlaps already covered in A |
| 64, valency 18 | Exact endpoint-projected test |
| 243, valency 22 or 110 | [Cyclic ternary Golay quotient and its Delsarte dual](affine-code-spin-agent16.md), all differences and complements matched |
| 256, valency 45 (two graphs) | BVM §10.57: folded halved 10-cube by [antipodal folding](antipodal-folding-director.md), bilinear forms H_2(4,2) by [rank-form theorem](rank-forms-director.md); for either complement m=28 or 39 and mu=6, so m-mu+e>=m/2 |
| 256, valency 102 | Exact endpoint-projected test |
| 256, valency 120 | [Affine orthogonal polar theorem](normal-cayley-and-affine-polar-agent75.md) |
| 625, valency 144 (two models) | BVM §10.73A, clique and coclique 25 for both models, both spectral bounds attained |
| 625, valency 240 | BVM §10.73B, as in table B |
| 729, valency 224 | Exact endpoint-projected test |
| 2048, valency 276 | BVM §10.84, Delsarte clique 24; complement m=231 or 240 and mu=36, so m-mu+e>=m/2 |
| 2048, valency 759 | [Binary Golay octads](affine-code-spin-agent16.md), all differences and complements matched |
| 2401, valencies 240 and 720 | [Witting reflection and A7 spin](affine-code-spin-agent16.md), exact orbits and matchings; complements minimum degree |
| 4096, valency 1575 | BVM §10.92, Delsarte clique 64; complement by exact shifted test below |
| 15625, valency 7560 | Exact endpoint-projected test |
| 531441, valency 65520 | [Suzuki affine graph](suz-affine-agent16.md), exact modular convolution and Hall; complement minimum degree |

The rows sometimes have multiple group realizations or duplications with table A/B. The coverage is by the actual graphs or by sufficient criteria depending only on parameters; no uniqueness from parameters alone is assumed in the spectral rows. Where classification explicitly identifies a rank-three graph with a model, use that identification, not an assertion that the SRG parameters determine it.

## Exact residual spectral checks

The [endpoint-projected Hall theorem](endpoint-spectral-agent38.md) is used with d=max(0,mu-lambda-e), a valid lower bound on both cross degrees. For clarity, write c=lambda-mu, B=c^2+4(k-mu), K=2k-c. On the orthogonal complement of the all-ones vector the symmetric matrix T=2Adj-cI has square B I. Project onto its invariant subspace generated by the all-ones vector and the two endpoint-centered vectors f+ and f- together with Tf+, Tf-. If a Hall rectangle has sizes u,v, shrink until u+v=s=m+1; the cross entry against T vanishes. The projection Gram matrices have entries (N,alpha;alpha,BN), with N+=2-4/n, alpha+=4e-2c-4K/n, p+=-2/n, q+=2-2K/n; N-=2, alpha-=-4e-2c, p-=0, q-=2. Solve the two Gram systems against (p,q). If D=BN^2-alpha^2 is zero, use a=p/N,b=0 (consistency follows from projection); otherwise a=(BNp-alpha q)/D,b=(Nq-alpha p)/D. Set

L=1/n+(a+p+ + b+q+)+(a-p- + b-q-),

M=K/n+(a+q+ + B b+p+)−(a-q- + B b-p-),

where signs immediately following letters are subscripts, not operations. The two projection squared norms are u^2 L and v^2 L; their projected T-cross term is uv M. Cauchy–Schwarz on the residual gives

(M^2−BL^2)uv <= B(1−L(u+v)).

Since d+1<=u,v<=m-d and u,v<=1/L, the admissible interval for u is [a_0,s-a_0] with a_0=max(d+1,s-floor(1/L)), equivalently intersecting the degree and projection constraints. An empty interval already excludes Hall. Otherwise, with H=M^2−BL^2, a lower bound for Huv is H a_0(s−a_0) if H>=0 or H floor(s/2)ceil(s/2) if H<0. Positive slack (this lower bound minus B(1−Ls)) proves matching. This is precisely A38's criterion and uses exact rational arithmetic.

For the following rows the four slacks (edge/nonedge original, then edge/nonedge complement) are strictly positive:

| (n,k,lambda,mu) | original edge | original nonedge | complement edge | complement nonedge |
| --- | ---: | ---: | ---: | ---: |
| (64,18,2,6) | 1664/375 | 398/315 | 77/15 | 1712/75 |
| (64,27,10,12) | 567/88 | 224/15 | 28/15 | 75/11 |
| (256,102,38,42) | 3835456/39123 | 3774782/29565 | 182369/9855 | 380080/13041 |
| (729,224,61,72) | 258305468/481545 | 264772071/484880 | 27555839/242440 | 1832417/11890 |
| (15625,7560,3655,3660) | 170976087075375/11891459072 | 28559732965867/1585554360 | 38900950739/158555436 | 190079101875/743216192 |

For the complement of (4096,1575,614,600), the parameters are (4096,2520,1544,1560). The [shifted spectral Hall theorem](projective-and-cyclotomic-agent38.md) gives matching if K^2(d+1)(m-d)-B(n-d-1)(n-m+d)>0; the two exact integer slacks are 340241940480 and 357574901760. Thus all residual cases are covered.

[Lean certificate](../sims/affine16_projection.lean) contains these twenty rational and two integer strict inequalities as six named theorems, all evaluated by kernel reduction using `decide +kernel` in Lean 4.36.0-rc2. `#print axioms` reports only propext, Classical.choice, Quot.sound for the rational theorems and no axioms for the integer theorem. No native compiler trust or sorry. The abstract graph and classification deductions are analytic, not claimed formalized end-to-end.

Combining diameter two with the preceding diameter-at-least-three classification proves the theorem. The remaining general Question 9.2 requires nonaffine primitive and imprimitive distance-transitive graphs. No claim is made that strong tameness holds for those other actions (the source gives a counterexample to strong tameness). Independent review and external novelty checks are requested.
