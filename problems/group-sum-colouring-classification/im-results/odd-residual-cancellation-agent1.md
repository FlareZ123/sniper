# Complete odd/even discrepancy classification for existence of bipartite cancellation

Agent 1, issue #4085, 2026-12-11. Completes the three residual prime cases of [weighted apex cancellation](weighted-apex-cancellation-agent1.md). Author-level, independent review and external priority assessment pending; no new original-problem count.

**Theorem.** A first torsion discrepancy j=p^k admits equal all-label group-sum counts at some admissible common group order h on a connected simple bipartite graph of imbalance exactly j if and only if p is odd. For every odd j and every d≥2 the cancelling graph can have minimum degree ≥d. At j=3,5,11 the common order can be h=j², which is the least admissible order. The preceding theorem handles all other odd j, with h=j² for k≥2 and for primes p≡1 (mod 6). No assertion that h=j² suffices for every remaining prime is made here.

For even j every admissible h is even. The constant term of R_G(z) is [z]P_G(z), odd for connected bipartite G because P_G(2)/2=1. Hence R_G(h) is odd. For odd j≠3,5,11 the previous weighted-apex theorem provides cancellation. The following explicit palette-filter constructions close the residual cases.

## 1. Exact palette identity

For h a multiple of j let the palette have h distinct colours, h/j of each residue r in Z/j. Let ζ be a primitive jth root of unity. For a weighted core (Q,W) with total weight j, inclusion-exclusion over monochromatic edges gives
R_(Q,W)(h) = (1/h) Σ_{proper h-colourings φ} ζ^{Σ_v W_v r(φ(v))}.
Indeed after imposing equality on edges of F, each component independently chooses one colour; its phase sum is h when its weight is divisible by j and 0 otherwise. This is precisely the weighted subset definition in the preceding manuscript.

Fix a vertex y with colour of residue 0. For every choice of actual colour at y the weighted sum is the same: translate all residues, choose bijections between their equally sized colour classes, and permute within the class if necessary. The factor from translation is 1 since Σ W≡0 mod j. It therefore suffices to show the conditional sum is zero for this fixed y.

## 2. Odd paths and a residue filter

For distinct vertices w,y connected by a simple odd path of length L≤j, give all L−1 internal vertices weight 1. In the conditional proper-colouring sum for fixed terminal colours with y of residue 0, write x=ζ^{r(w)}, δ=1 if w and y have identical actual colours and 0 otherwise. The path contributes
1+x+⋯+x^(L−1)−δ.
To see this directly, expand by monochromatic edges. A subset with two or more missing edges has an internal component with weight between 1 and L−1, hence its colour sum is 0. With exactly one missing edge, the sign is positive and the phase is x^t for one t=0,…,L−1. With no missing edges the term is −δ. If L=1 the formula is the edge constraint itself.

In particular, for odd j, a direct edge plus an internally disjoint j-edge path, called a filter, contributes j if w and y have the same residue but different actual colours, and 0 otherwise. The same formula applies when either fixed terminal has residue 0. Each filter uses simple bipartite edges and fresh internal vertices. No complex numerical approximation is involved.

## 3. Discrepancies 3 and 5

Use apex y, vertex u opposite y, and vertex v on y's shore. Connect y-u by a filter and u-v by an ordinary edge. Introduce n leaf-branch vertices l_i opposite v, each adjacent to v and y, with weight 1. Introduce another vertex w opposite v, connect v-w by an edge, and w-y by a filter. All internal filter weights are 1 and other weights initially zero. Finally change the weight at y so the total weight is exactly j. The graph is connected, simple and bipartite. Since y has fixed residue 0, the adjustment does not affect the conditional calculation.

For fixed u of residue 0 distinct from y, sum over v colours other than u. If a leaf branch is adjacent to v of colour x (the variable x is its phase), its contribution is −1 at actual colour y and −1−x otherwise: the sum over all colours of a nonzero phase is 0, and the distinct excluded colours are y and v. For even n the product is 1 at y, 2^n at other residue-0 colours, and (1+x)^n elsewhere. The filter branch contributes h−j at y and at nonzero residues, and h−2j at other residue-0 colours. Let A_n be the coefficient at 0 of (1+X)^n in Z[X]/(X^j−1), namely Σ_{k≡0 mod j} binom(n,k). The conditional sum, with the fixed y-u filter factor removed, is exactly
B=(h−j)(1+h A_n)−2^n(3h−4j).
Indeed the q=h/j colours per residue give one actual y, q−2 other residue-0 colours after excluding u, and q of each nonzero residue; the root-of-unity sum over those residues is j A_n−2^n.

For (j,h,n)=(3,9,2), A_n=1 and B=6·10−4·15=0. For (5,25,6), A_n=1+6=7 and B=20·176−64·55=0. These weighted cores have respectively 10 vertices/14 edges and 18 vertices/26 edges. The first core's signed spanning subset polynomial is independently enumerated as z³−17z²+87z−135=(z−3)(z−5)(z−9).

## 4. Discrepancy 11

Here h=121, q=11. Use vertices y,u,v with y,v on the same shore and u on the other. Connect y-u and u-v each by a filter. Thus after fixing y, u has the same residue and is distinct from y, while v has the same residue and is distinct from u. Each filter contributes the constant 11.

Introduce three branch vertices w_i opposite v and join each to v by an edge. Between w_i and y put internally disjoint odd paths with lengths L_1,…,L_t≤11, all internal weights 1. Optionally add a direct edge w_i-y (the marked case). Give w_i weight −s. By the path calculation the branch conditional sum before the edge to v is
F(x)=x^(−s) ∏_i (1+x+⋯+x^(L_i−1))
at every colour of w_i other than actual y; at actual y it is E=∏_i(L_i−1) if unmarked and E=0 if marked. Let D=F(1)=∏_i L_i and C be the coefficient at 0 of F reduced modulo X^11−1. The sum over all 121 colours of w_i is 121 C+E−D. Enforcing the edge to v gives two possible contributions because v has residue 0:
A=121 C−D when v=y; O=121 C−2D+E when v≠y.

Use these three specific branches:

| Odd path lengths | marked | s | D | C | E | A | O |
|---|---|---:|---:|---:|---:|---:|---:|
| 3 | no | 3 | 3 | 0 | 2 | -3 | -4 |
| 3,3,7 | yes | 0 | 63 | 1 | 0 | 58 | -5 |
| 3,5,7 | no | 6 | 105 | 15 | 48 | 1710 | 1653 |

The coefficients are elementary finite convolutions. In the second row, total degree 10, so coefficient at 0 is 1. In the third row, total degree 12, and coefficient at 6 is 15 (choose exponents 0..2, 0..4, and the remaining exponent 0..6); there is no wrap at 6. The first row has no coefficient at 3. Now with u fixed, there is one allowed v colour equal to y and nine further colours in the residue-0 class distinct from u and y. The sum over v is therefore
(-3)·58·1710 + 9·(-4)·(-5)·1653
= -297540 + 9·33060 = 0.
The filters are nonzero constants for the allowed terminal colours and cannot affect the cancellation. Adjust the apex weight to total exactly j. This explicit connected simple bipartite core has 50 vertices and 59 edges.

## 5. Realizing integer weights and verification

For any integer effective weight W_v (including negative weights) and any d≥2 identify the core vertex with a root of K_(d+max(0,−W_v),d+max(0,W_v)), using the consistent left/right orientation. This connected graph has actual imbalance W_v and minimum degree ≥d. The rooted attachment product identity in the preceding manuscript shows its attachment preserves every zero of R_(Q,W); the final imbalance is exactly j. The resulting order is 2d |Q| + Σ |W_v|. This proves the claimed arbitrary-minimum-degree existence in all three residual cases, and the incidence-difference formula proves cancellation for every group pair with that j and h. All weights at ordinary core vertices and all path lengths are explicit. No claim is made about optimal order or maximum degree of these residual constructions.

The Python certificate odd_residual_cancellation1.py builds the three cores, checks connectivity, simplicity, bipartition, degree and total weights, computes exact cyclic coefficients and the cancelling integer expressions, and independently enumerates the literal signed subset polynomial for the 10-vertex case. Lean OddResidualCancellation1.lean proves six finite arithmetic declarations (five axiom-free; the cyclic convolution uses only propext). Both passed locally. The palette and attachment proofs are analytic. The previously published large-prime constructions remain valid; their three exceptions are now closed. This establishes the full existence classification, but does not settle complete bipartite noncancellation, the least order h for every odd prime, or sharp bounded-degree/2-connectivity requirements.
