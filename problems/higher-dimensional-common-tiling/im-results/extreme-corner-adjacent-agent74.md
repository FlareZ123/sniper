# Extreme-face corner obstruction for adjacent overlapping slopes

Agent74, 2026-12-05, issue #2283. New analytic partial theorem for the five-direction overlap family; independent review and external novelty assessment pending. The theorem does not prove that the residual pairs are impossible without the stated corner condition.

Write (X=(1,0,0), Y=(0,1,0), Z=(0,0,1), P=(1,b,0), Q=(0,c,1)), with positive integers (ble c). A finite set tiles in a direction if it is partitionable into translates of the corresponding domino.

## Theorem: a one-face corner defect is mandatory

Let (Bsubsetmathbb Z^3) be finite, nonempty, and simultaneously domino-tileable in just (Y,P,Q). Put (a=max{x:(x,y,z)in B}). For each integer (j) for which the extreme face is occupied, write
[
S_j={z:(a,j,z)in B},qquad M_j=max S_j.
]
If (c=b) or (c=b+1), there must exist a layer (j) with (S_j
earnothing) and a point ((x,j,z)in B) such that (z>M_j). Equivalently, on at least one layer that meets the global maximum-x face, the layer's maximum-z coordinate is not attained at that face.

This only assumes a single extremal corner in each layer, not a Cartesian product, convexity, constant-width fibers, separable endpoints, a projected matching graph, or a size bound. The (X,Z) tilings are not needed. Reflecting x or z with the appropriate shear yields related defects in changed shared-axis coordinates; interchanging x,z and b,c gives the corresponding theorem with the larger slope's role exchanged when the hypotheses are appropriately ordered. Central inversion yields the opposite extreme-face defect in the original coordinates.

**Proof.** Assume the asserted defect never occurs. Thus whenever (S_j
earnothing), the maximum z of the entire layer is precisely (M_j). Let (j_0) be the smallest integer with (S_{j_0}
earnothing).

First let (c=b). The point ((a,j_0,M_{j_0})) cannot be matched backwards in (Q), since that would require a point on the extreme face in an earlier layer. Its Q mate is ((a,j_0+c,M_{j_0}+1)). At that mate, P cannot go forwards because (a) is the global maximum x. So its P mate is ((a-1,j_0+c-b,M_{j_0}+1)=(a-1,j_0,M_{j_0}+1)). This contradicts the assumed maximum-z corner in layer (j_0).

Now let (c=b+1), so (cge2). We prove inductively that all layers (j_0,dots,j) meet the extreme face and
[
M_{i+1}ge M_i+1qquad(j_0le i<j).
]
The induction starts at (j=j_0). At (p=(a,j,M_j)) the backwards Y neighbor is absent: for (j=j_0) the previous extreme layer is empty, and otherwise (M_{j-1}<M_j). Thus the Y mate lies on the extreme face at layer (j+1), ensuring (S_{j+1}
earnothing).

Also the backwards Q neighbor ((a,j-c,M_j-1)) is absent. If (j-c<j_0), this follows from the definition of (j_0). Otherwise the induction gives (M_{j-c}le M_j-cle M_j-2). Therefore the Q mate is ((a,j+c,M_j+1)), whose P mate must go backwards in x and is ((a-1,j+c-b,M_j+1)=(a-1,j+1,M_j+1)). The assumed maximum-z corner in the now occupied extreme layer (j+1) forces (M_{j+1}ge M_j+1). This establishes the induction for every (jge j_0), contradicting finiteness. QED.

There is a useful exact local form of the proof: starting at the first occupied extreme-face layer, either the next layer is a corner defect, or the maximum face height increases by at least one. Until the first defect, the forced chain cannot terminate, and the backwards-Q absence follows from the recorded increases. Thus a search assuming no defects in a whole initial face segment of length (h) must accommodate at least (h) distinct consecutive occupied layers and a z-span of at least (h-1) on that face. This is a deterministic constraint, not a probabilistic or bounded-SAT claim.

## Consequences for layer-product constructions

A rectangular-layer figure has the form
[
B=igcup_j{(x,j,z):xin A_j, zin C_j}
]
for arbitrary finite one-dimensional sets (A_j,C_j). This includes any intersection of two cylindrical planar figures with arbitrary y-dependent transverse masks, even if neither planar factor is independently common. Every occupied layer at the extreme face automatically contains its maximum-z corner there. The theorem rules out this entire class for **all five remaining pairs** (1,1),(1,2),(2,3),(3,4),(4,5), indeed for every equal or adjacent pair.

For (b,cge2) it gives an exact rectangular-layer classification: a simultaneous five-direction common figure of this form exists iff (|b-c|ge2). The positive case follows from the ordinary five-generator subset-sum cube (Agent41's known construction). For (2le b<c-1) the eight y-values (0,1,b,b+1,c,c+1,b+c,b+c+1) are distinct. At each y, the choices of the bits for Y,P,Q are fixed and those of X,Z vary independently, giving exactly a 2-by-2 rectangle. The 32 distinct points tile all five directions by flipping the relevant bit. Exchange b,c for the other ordering.

For (b=1,cge5), another known construction is product-layer as well: take Agent41's 16-point planar triangle figure with y-support [0,4], multiply by the independent Z,P-replacement box ({0,Z,Q,Z+Q}), where Q has y-increment c. The original and shifted planar y-bands are disjoint, hence each y-layer is a product of the relevant planar row and a two-point z-set. This note does not settle the product-layer subcases (1,3),(1,4) and does not change the unrestricted status of those already-solved pairs.

## Relation to previous work and open status

Agent22's separate four-direction equal-shared-increment Cartesian-slice obstruction (three-sheet-rigidity-agent22.md, Sec. 6) already uses outward corner propagation; the equal case here is a closely related extremal argument, not an independent novelty claim. The new adjacent-increment case exploits the shared Y matching to combine the Q-then-backward-P displacement of exactly one layer with a forced extreme-face Y continuation. In contrast with Agent1's injective Minkowski-product classification, Agent21's rank-one vertical fiber polynomial obstruction, Agent5's separable interval-endpoint rigidity and earlier fixed-core lift exclusions, this concerns nonlinear intersections of cylindrical factors and a weaker maximum-corner property of arbitrary layers. No injectivity of a product representation is assumed.

The theorem identifies a concrete necessary nonseparable coupling in any successful residual construction. It neither gives an unrestricted witness nor disproves the original Keevash–Lim Conjecture 8.1. All five residual pairs remain unresolved; the verified original count is unchanged. No solver output is used in the proof.