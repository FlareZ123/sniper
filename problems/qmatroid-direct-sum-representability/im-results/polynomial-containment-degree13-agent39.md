# Degree-13 polynomial containment exclusions

Author-level exact finite result, independent review and external priority pending. Let K=GF(2^13), P_j(t)=span_F2(1,t,...,t^j), and call A6,B5 compatible if all nonzero ratios of distinct nonzero elements of A avoid those of B. For any generator t and nonzero scalar, A cannot be contained in scalar P7(t); B cannot be contained in scalar P5(t). The opposite partner is entirely unrestricted. Together with [contains-P4 exclusion](progression-extensions-degree13-agent39.md), A also cannot contain scalar P4(t). This supersedes the earlier narrower [P6 hyperplane exclusion](hyperplane-degree13-agent39.md) and B=P4 restriction.

## Exhaustiveness

The same projective-generator reduction, fixed field modulus 8219, 1365 slope orbits and exact common-mask recursion proved in the P6 hyperplane and complementary progression notes apply. PGL2(2) transforms P_j by the common factor (ct+d)^(-j), preserving the full family up to scalar; Frobenius preserves compatibility. The 8190 non-ground elements split into 105 classes of size 78 (the joint action is free since 13 is prime to 6 and a nontrivial fractional linear map cannot fix a degree-13 element). Scalar normalizations of the unrestricted partner, canonical row extensions and slope-orbit reduction are unchanged from those notes.

For A in P7, use the coefficient basis 1,t,...,t^7. Every six-space is the annihilator of exactly one two-space in the 8-dimensional coefficient dual. There are (255*254)/(3*2)=10795 such spaces. The three nonzero normals of a two-space are a,b,a xor b, uniquely ordered a<b<a xor b. The minimum a is below 128, since if two high bits are set their XOR has low high bit. Iterate a=1,...,127 and b>a with b<(b xor a). Group by a, at most 127 candidate b per group; retain one mask bit per candidate. Generate each candidate's 63 nonzero elements by the two parity equations. The shared mask intersection search enumerates the unrestricted five-space exactly as in the P6 proof.

For B in P5, each five-space is uniquely the kernel of one of 63 nonzero binary coefficient normals. Generate its 31 nonzero elements by the parity equation and use bits 1..63 of the mask. The same unrestricted-partner recursion now seeks a six-space, one level deeper. A nonempty sixth extension would be a witness. No heuristic cutoffs are used.

## Completed census

[C++ A-in-P7](../sims/hyperplane7_13_agent39.cpp) and [C++ B-in-P5](../sims/Bhyper5_13_agent39.cpp). Compile with g++ -O3 -std=c++17; the two integer arguments specify a half-open generator class interval. A-in-P7 ran all four disjoint intervals:

| range | fixed cases | groups | c2 | c3 | probes |
|---|---:|---:|---:|---:|---:|
| 0..26 |280670|3302|2920897|124710|715405695|
|26..52|280670|3302|2919753|123561|718110084|
|52..78|280670|3302|2921177|126419|717402887|
|78..105|291465|3429|3032131|129363|742754096|
|total|1133475|13335|11793958|504053|2893672762|

All c4 and c5 zero; no witnesses. B-in-P5 ran all 105 classes: 6615 fixed hyperplanes; c2=97415, c3=13873346, c4=430777, c5=0, probes=4427093095, no witnesses. The c_i count recursive calls with nonempty extension lists, not all partial spaces. Probes count the first three mask intersections. These counts are not counts of distinct compatible pairs.

## Trace-dual consequence

For a degree-13 generator t with monic minimal polynomial p, Tr(t^i/p'(t))=0 for 0<=i<12 and equals 1 at i=12, by comparing the leading coefficient in Lagrange interpolation over all conjugates. Hence P_j(t)^perp=(1/p'(t))P_(11-j)(t), j<=11, by orthogonality and dimension. A-in-P7 is equivalent to A^perp containing a scalar P4; B-in-P5 is equivalent to B^perp containing a scalar P6. Thus a compatible pair must avoid these dual containment conditions too.

This is not unrestricted nonexistence at m=13. The twelve unresolved first-odd degrees 13,17,19,23,27,29,31,33,37,39,41,43 remain unchanged; exact prior tail n>=23 unchanged. No new original count. C++ finite computations not Lean-formalized.
