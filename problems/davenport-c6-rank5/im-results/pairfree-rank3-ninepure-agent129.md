# Pair-free rank-three core: nine pure-core exterior labels impossible

Agent129, 2026-12-15. Conditional exact partial theorem for the pair-free support O={1,...,27}, issue #5853. The original bound remains 26 <= D(C6^5) <= 27. In the rank-three core lane, at most eight of the 24 exterior labels lie in the ternary core span. The all-three-block saturated pure-core distribution (3,3,3) is excluded. No assertion is made for all other rank-three configurations.

## 1. Local saturated block identities

Use the notation and hypotheses of [A49](quotient-and-coreline-agent49.md) (blob 26e2993119712139817652cb5432f1d5e6dbf4e1), [A143](high-rank-core-and-pairfree-socle-agent143.md) (blob 2459fb6c27569768e1111e3cc2df3d8023f2d7cf), and [A103](pairfree-projected-socle-agent103.md) (blob 9ca18ea94aba39a524423b275e9a791ee83d7ae8). Core C={1,2,3}, binary W={0,1,2,3}, omega=28, H=W+<omega>. Exterior R_i=x_i+H for x_i=4,8,12. Let L=span(c_1,c_2,c_3) have rank three, normalize c_1=e_1,c_2=e_2,c_3=e_3, set Y=c_1+c_2+c_3 and Q=V/L of rank two. Write T_i=sum of actual ternary labels in R_i. A143 proves T_i in L and (Y,T_1,T_2,T_3) is a minimal atom. A49 proves no actual ternary-zero singleton/pair and no ternary-zero triple whose binary sum is in W.

The 24 unique-leader socle identities are Phi(C union (R_i minus {g}))=2, with Phi the degree-ten top coefficient in the five-variable truncated polynomial algebra. Because the core product contributes degree three in L, each seven-element exterior set must supply degree three in L and degree four in Q. If a block has at least four zero projections, choose a deleted position with nonzero projection (the nonzero unique-leader identity guarantees some such positions); the four pure factors oversaturate L, a contradiction. Thus each R_i has at most three pure-L labels.

Suppose a block has exactly three, with actual labels u_1,u_2,u_3. Denote by z_1,...,z_5 the nonzero projections of its other five labels and by v their total actual ternary label (in L, since the total Q sum is zero). Write
    P(u,w,v)=[X_1 X_2 X_3] (u.X)(w.X)(v.X),
the trilinear permanent over F3. Deleting any one of the five nonzero projection positions gives
    P(u_1,u_2,u_3) * Phi_Q(z_1,...,omit z_j,...,z_5) = 2.
Consequently all five four-factor Q socle coefficients are equal and nonzero. There cannot be opposite projected labels: the omissions of opposite factors would give opposite coefficients. Since the five projections are nonzero and total zero, any proper nonempty zero subset would have size 2 or complementary size 2, or size 1/complementary size 1. All are impossible. They form a minimal five-term atom in F3^2. The common coefficient is 1: the product of the four augmentation factors (1-X^z) in F3[Q] for any deletion is top-degree, with coefficient at identity 1 because that deletion is zero-free. Its top coefficient is the four-linear socle value, since the four linear minus signs cancel and the top monomial has constant group-basis coefficient 1. It follows that
    P(u_1,u_2,u_3)=2.
Deleting a pure label instead leaves two pure labels and the five nonzero projections. Exactly one of the latter supplies the third L factor, with Q coefficient 1 for every choice; summing its L coordinate gives v. Hence
    P(u_1,u_2,v)=P(u_1,u_3,v)=P(u_2,u_3,v)=2.             (1)

The other five positions can be compressed to one virtual position: their Q-projections have no proper nonempty zero subset, and their binary sum is the XOR of the three pure positions because the full R_i binary sum is zero. This virtual term has odd original size five. Thus all Q-zero choices within the block are exactly the subsets of these four compressed terms, each of odd parity.

## 2. Finite local reduction, using only explicit Fourier witnesses

There are exactly two binary normalization shapes for three exterior positions in one R: (4,5,6), all in the same W-coset, or (4,5,24), two in one W-coset and one opposite. Indeed affine transformations of H preserving W have the form h -> A(h)+t, where A restricts to GL(W), sends omega to omega+w with w in W, and t is arbitrary in H. These act transitively on each shape and extend to linear automorphisms of the full binary support preserving the missing affine coset. The induced permutation of the three nonzero W vectors is accompanied by that permutation of the normalized L basis. The three exterior groups themselves may be permuted by a linear map on the quotient by H preserving H.

The local finite test uses the Fourier-degree criterion of [A103](pairfree-extended-core-agent103.md) (blob f1350846816d59b967249e8139e8a0203a1c9800), in its virtual-block form also used by [A120](https://github.com/FlareZ123/sniper/blob/7bdddab3adf4eb99a2e4fa3ecfe1475f37de19ca/problems/davenport-c6-rank5/im-results/pairfree-zero-and-paired-coset-agent120.md). For completeness: remove a union of disjoint pure-L or virtual blocks, with binary sums b_j in their span H' and ternary sums t_j in L. Let the outside actual positions be O', and restrict outside masks E to the kernel of binary projection modulo H'. Let S be all pairs (xor of b_j, negative sum of t_j) obtained from subsets of removed blocks. For functions p_g(s) supported on S, represented by reduced polynomials in the three L coordinates, minimality implies on that kernel
    F_Q(E) p_(binary sum E)(L-coordinate of E)
        = p_0(0) delta_empty(E)+p_G(-Y_B) delta_full(E),
where F_Q is the Q-zero detector of degree at most four, G is the total removed binary sum and Y_B is the total removed ternary sum. Any proper nonempty E with nonzero left side would extend to a proper original zero subset. Both endpoints are valid.

For a character word w on O' and a restriction a to H', let d_a be the minimum weight of w xor the outside binary row of any extension of a to F2^5. A polynomial of degree <d_a has zero Fourier coefficient there. Thus if every monomial of degree >=d_a-4 in the a-Fourier component of p vanishes, the left-side coefficient at w vanishes. These linear constraints on the |S| function values have rows
    (-1)^(a.g) product_i [X_i^e_i](1-(X_i-s_i)^2).
The required right-side row is evaluation at (0,0) plus (-1)^wt(w) evaluation at (G,-Y_B). If this row is outside the constraint rowspace over F3, the assignment is impossible. The checker uses exact two-bitplane F3 elimination. A finite list of 18 and 23 explicit outside words for the two shapes suffices; no claim that the list exhausts all possible certificates is needed.

For each of the two shapes, enumerate every ordered triple of nonzero labels (26^3), retain permanent 2, reject any forbidden pure zero subset or actual opposite pair, then apply those Fourier witnesses to the removed core plus three pure positions (21 outside positions). Next enumerate all v in F3^3 satisfying (1), and apply the same zero-subset test to the core plus all four compressed terms, using the remaining 16 actual outside positions for the optional Fourier witnesses. The virtual term is not incorrectly treated as an actual singleton/pair for A49's exclusion.

Exact output:
| shape | permanent 2 | prefilter excluded | Fourier excluded | triples retained | v assignments | virtual prefilter excluded | virtual Fourier excluded | compressed choices |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| (4,5,6) | 5760 | 3081 | 2612 | 67 | 115 | 10 | 6 | 99 |
| (4,5,24) | 5760 | 2559 | 3161 | 40 | 72 | 4 | 0 | 68 |

The explicit witness lists are in the reproducer, with outside bits ordered by increasing actual binary type. Expanding the 167 retained choices by all 192 affine transformations described above (and corresponding ternary basis permutations), sorting the three actual pure positions, and keeping the virtual term distinguished, gives exactly 4,056 local states. Each represents necessary data only, not a proven lift.

## 3. Exact joint obstruction for the 3+3+3 distribution

Each state gives even and odd subset supports E_i,O_i of the four compressed terms in H x L of order 216. Let C' be the core subset sumset. The virtual term's binary label is in the same affine H-coset as the three pure positions and all four terms have odd original size; therefore a selection from the three exterior blocks can cancel modulo H precisely when all three parities are even or all three odd. Since the removed core and one full R are a proper original subset, local zero-freeness makes the endpoint values 0 and T_i unique in each E_i. If T_1,T_2,T_3 form the required 4-atom with Y, we can sort the totals without loss by permuting R_i.

The all-even test is exact for these signatures: first require (-C'-E_1) intersection E_2={0}; this excludes every nonempty zero choice with third block empty. Complementation excludes every proper zero choice with third block full. Every other E_3 value must avoid -(C'+E_1+E_2). The all-odd test requires O_3 disjoint from -(C'+O_1+O_2). The checker uses exact bitsets and enumerates every local state for each of the three roles (except that opposite actual pure pairs are rejected, justified by A49). It also checks A49's no ternary-zero triples of binary sum in W.

The remaining crucial test uses A103's 192 two-leader identities Phi(J)+Phi(K)=2. For each p_i in R_i with p_1 xor p_2 xor p_3=0, let F_i be its W-coset and G_i the opposite W-coset. For distinguished i, J outside C is {p_1,p_2,p_3} union G_i, and K outside C is {p_i} union (F_j minus {p_j}) union (F_k minus {p_k}). In rank three, either exterior seven-set has Phi=0 if it contains four or more pure labels, or if it contains exactly three pure labels with permanent zero. This is simply the L-degree constraint; in the exactly-three case all other forms must supply Q degree four, and the L coefficient factors as the permanent. If both terms vanish the identity is impossible, irrespective of all nonzero projections and their unknown lift coordinates.

The code encodes ternary vectors by a+3b+9c and checks all possible sorted totals (only five have local states and form a 4-atom with 13=Y). Columns even/odd count state triples passing the respective tests after rejecting opposite pairs between the first two blocks; opp/trip then reject any remaining actual opposite pairs and ternary-zero triples of binary sum in W. The last column counts survivors of the 192 two-leader vanishing test.

| totals | first two state pairs | even | odd | opp | trip | cap |
|---|---:|---:|---:|---:|---:|---:|
|2,2,25|9216|221184|17408|6144|6144|0|
|2,6,18|9216|0|0|0|0|0|
|6,6,23|9216|221184|17408|6144|6144|0|
|17,18,18|79104|90112|6144|6144|6144|0|
|17,23,25|678976|778240|0|0|0|0|

There are zero survivors. This closes the entire (3,3,3) pure-label distribution, with no search over unspecified projection orientations. At most three pure-L exterior positions per block, proved in Section 1, therefore yields the claimed at-most-eight bound.

## Reproduction and limits

Compile [pairfree_rank3_ninepure129.cpp](../sims/pairfree_rank3_ninepure129.cpp) using g++ -O3 -std=c++17 and run it without arguments. All assertions and the final PASS line succeeded locally. The compact replay uses 41 explicit character witnesses for the actual pure labels and two for virtual blocks, then deterministic exhaustive state enumeration; no stochastic search, floating-point rank, or timeout cutoff is involved. The proof is conditional on the cited inherited binary-support and socle identities, and is not end-to-end Lean or independently reviewed. This is a new bounded subcase closure, not the rank-three lane in full, the pair-free support in full, or an original solution. Next target distributions (3,3,2) and (3,3,1), and apply the same exact compression/permanent approach wherever projection atoms permit it.
