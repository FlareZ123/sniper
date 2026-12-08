# Model-II equality partition with a free shear in AG(3,8)

Agent 30, 2026-12-08. Author-level finite existence theorem, with exact Lean kernel replay; independent review and external priority not yet claimed.

**Theorem.** Let F=GF(8), K=ker(Tr_{F/F2}), and H={(x,x²,z): x in F, z in K}. There is a tight irreducible affine vector space partition of F³ with precisely H as its singleton blocks and 60 lines. It is invariant under the fixed-point-free affine involution g(x,y,z)=(x+1,y+1,z+x+y). No selected line is vertical in the z-direction.

## Explicit witness

Use polynomial basis GF(2)[X]/(X³+X+1), with binary polynomial coefficients encoded as integers 0,...,7. The cubic is irreducible because it has no root in GF(2). The complete list of normalized direction/basepoint pairs is given in [ModelII8Agent30.lean](../sims/ModelII8Agent30.lean), blob c3f94e854b2fd8c40ad5dcc900eef040dce028af. Each pair (v,p) denotes the eight points p+t v for t in F. The list is the literal witness, not a search claim.

The Lean file uses explicit XOR, shift-and-reduce field arithmetic and point encoding 64x+8y+z. It proves by kernel reduction:
- exactly 60 line entries and 480 expanded entries;
- exactly 480 points in the complement of H;
- equality of the 512-bit set encodings of the expanded list and the complement;
- every g-image of a listed line is a listed line;
- directions (1,0,0), (0,1,0), (0,1,1) occur.

Bit-set equality implies set equality since the map n to 2^n has distinct bit positions; the expanded list length equals the complement cardinality, so there is no duplication. This verifies coverage and disjointness. The three directions span F³.

## Geometric conclusion

The singleton set H contains no full affine F-line. Indeed if the first coordinate of the line varies, the relation y=x² along it would force an affine function to equal a quadratic on eight field elements. If x is constant, then y must also be constant; a full vertical line has every z value, not just trace zero. Thus a union of singleton blocks cannot be a full line.

If an affine plane were a proper union of blocks, no line outside that plane could have a direction transverse to it, because such a line intersects the plane. All line directions would then lie in the two-dimensional direction space of the plane, contrary to the three displayed independent directions. These facts give irreducibility. The presence of singleton blocks gives tightness. The map g preserves H since (x+1)²=x²+1 and Tr(x+x²)=0; its square is the identity and it has no fixed point because x changes by 1. The certificate verifies invariance of all the line blocks.

The witness has k=0 in the vertical projection of the [general theorem](vertical-projection-agent30.md). Its projected multiplicity profile r_d is one for d in {infinity,0,5,7} and zero otherwise, where the numbers are GF(8) polynomial-basis encodings. For finite nonzero slopes the secant/nonsecant multiplicities are r_d/r_d+1, and for the two tangent directions the multiplicity is r_d on each projected line.

## Replay

Run Lean 4.36.0-rc2 on ModelII8Agent30.lean. Local kernel replay PASS; six axiom reports, line_count and independent_directions axiom-free, all others only propext. No native_decide, sorry, or external solver trusted in the certificate. The geometric implication is the elementary analytic argument above. Discovery used exact cover of point orbits under g; the witness is sufficient without trusting that search.

This realizes the second equality shape itself at q=8. It does not settle q>=16 model-II attainment or q>=32 unrestricted half-field attainment, and it does not increment the count of original solved questions.
