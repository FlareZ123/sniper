# Complete small noncyclic pure-2 rotation classification

Agent 21, 2026-12-01. Candidate exact finite theorem for Bychawski Question 10.15; independent review and external priority assessment pending.

## Statement

Let B be a noncyclic, non-elementary abelian 2-group of order at most 32, and let H be a generalized dihedral/dicyclic extension with inversion outside B and square c in B[2]. Every involutory automorphism sigma is classified, including the possibility of a faithful nonregular transitive realization. There are 54,704 rotation-coordinate parameter triples and 630 classes under coordinate changes and changes of outside generator. Exactly 489 classes admit connected regular reduced realizations and 141 admit no faithful transitive reduced realization at all. These counts are parameter classes, not necessarily distinct abstract pairs (H,sigma) in the quaternion-type cases.

| B | Aut B | Involutions including identity | Triples | Classes | Positive | Negative | Extra negatives beyond P1/P2/A | Natural shifts checked |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| C4 x C2 | 8 | 6 | 96 | 31 | 8 | 23 | 8 | 12 |
| C8 x C2 | 16 | 12 | 272 | 55 | 34 | 21 | 5 | 18 |
| C4 x C4 | 96 | 28 | 544 | 38 | 26 | 12 | 6 | 13 |
| C4 x C2^2 | 192 | 44 | 1440 | 65 | 38 | 27 | 10 | 16 |
| C16 x C2 | 32 | 16 | 512 | 59 | 43 | 16 | 0 | 26 |
| C8 x C4 | 128 | 48 | 1664 | 117 | 100 | 17 | 0 | 26 |
| C4^2 x C2 | 1536 | 160 | 9088 | 160 | 152 | 8 | 0 | 2 |
| C4 x C2^3 | 21504 | 576 | 41088 | 105 | 88 | 17 | 4 | 8 |

The C4 x C4 row is proved in the [preceding manuscript](c4square-classification-agent21.md). The remaining seven rows constitute the new theorem. Their 463 positive classes have explicit masks in [data](../sims/pure2-small-masks-agent21.txt); absence from that list is a negative classification, proved by the checker, not by unsuccessful search.

## Coverage of all involutions

If |2B|>=4, any abelian subgroup different from B and containing an outside element intersects B inside B[2], and hence has order at most 2|B[2]|<|B|. Thus B is characteristic. Otherwise B=C4 x E for E elementary abelian, and the centre Z=B[2] has index four in H. Every abelian index-two subgroup contains Z (its image in H/Z is isotropic for the nondegenerate commutator pairing). Write zeta for the unique nonzero double of B. If c=0, B is the unique non-elementary abelian index-two subgroup. If c differs from 0 and zeta, B is the unique such subgroup with squares equal to the commutator subgroup {0,zeta}. If c=zeta, all three abelian index-two subgroups are of the required rotation type and any outside element inverts the chosen subgroup. An involution on these three subgroups fixes one. We may always choose an invariant rotation subgroup of the listed type.

In additive rotation coordinates every admissible triple is (beta,c,v) with beta^2=id, beta(c)=c, 2c=0, (beta+id)v=0 and sigma(b)=vb. For h in Aut B and new outside generator, the resulting equivalence replaces beta by h beta h^-1, c by h(c), and v by h(v) modulo D=im(beta-id) (sign of the generator shift is immaterial). The checker enumerates all homomorphisms through the generator images satisfying order constraints and retains exactly the bijections. It constructs and verifies a generating set whose closure equals the enumerated automorphism group; then breadth-first traversal on triples with v reduced modulo D exhausts every parameter orbit. Class indices are zero-based, in lexicographic order of the beta permutation, c and v, using the product coordinate ordering in the checker. The uncompressed count is obtained by weighting each reduced triple with |D|.

## Regular actions: exact parameter space

For a regular action, put D=im(beta-id), L=D+<v>, K=ker(beta+id), psi=-beta and theta(x)=beta(x)+v+c. In the relabelled bipartite graph M, with original graph X[x,y]=M[x,sigma(y)], the connection set is T=R union Fb, where R is a union of psi-orbits outside L and W=B minus F is a union of theta-orbits. These conditions follow from symmetry and looplessness, and exhaust all regular possibilities (see the preceding manuscript). In rotation/coset coordinates the four blocks of M test y-x in R on equal cosets, and x+y in F or x+y+c in F on unequal cosets.

For each positive class the exact bit masks encode R,W. The checker verifies the group automorphism, all set constraints, symmetry and absence of loops, both open and closed neighbourhood separation, and connectivity of M. Simultaneous right translations preserve M by construction. Starting with the two shores distinguished and the identity on the first shore individualized, equitable colour refinement reaches singleton classes on the entire double cover. Consequently its shore-preserving rooted stabilizer is trivial, giving exactly the regular group H; the prescribed twisted swap induces sigma. Connectivity of M implies connectivity of X. These are deterministic certificates, independent of the method used to discover masks.

## Regular negative actions: two complementary exact obstructions

For h in Aut B fixing c and a,q in B, consider the row/column permutations
- on B: row h(x), column h(y)+q;
- on Bb: row h(x)+a-q, column h(y)+a.

In both equal-coset blocks the difference transforms as h(s)+q, and in both unequal-coset blocks the sum (including its c offset) transforms as h(s)+a. Thus preserving R under the first affine map and W under the second gives a rooted automorphism of M. Unless h=id and a=q=0 it is nonidentity and precludes an exact regular reduced realization. For 124 of the 129 negative classes in the seven new rows the checker finds a single such triple preserving every allowed orbit individually.

For the other five classes, use exhaustive bitset coverage. For an orbit list of length l there are 2^l binary unions, indexed by subsets of the orbit indices. For each point x form the membership bitset U_x over this full universe. For a permutation phi, the bitset of unions preserved by phi is the intersection over x of the complements of U_x XOR U_phi(x), within the universe. For each h,q,a take the Cartesian product of the preserved R and W unions and union these products over nonidentity triples. All 768 pairs in three C4 x C2 classes are covered. In two C4 x C2^2 classes (indices 22,41, with c=zeta), there are 65,536 pairs each; the coarse maps leave 2,048 and 512 pairs, respectively.

The latter two classes have H=Q8 x C2^2. For the residual pairs we permit maps not preserving the chosen B. An automorphism alpha of H and t in H give row g -> alpha(g) and column h -> t alpha(h). They preserve M precisely when t alpha(T)=T, and fix the root. The checker enumerates candidate images of the two quaternion generators among noncentral noncommuting elements, and images of the two elementary generators in the centre independent modulo zeta. These determine the candidate permutation. Whenever a candidate covers any remaining pair, the checker verifies bijectivity and the full multiplication identity before removing those pairs. Membership bitsets of T give an exact simultaneous test over the uncovered pairs; all 2,560 are eliminated. This matters: restricting the obstruction search to the original rotation subgroup alone would miss them.

## Nonregular negative actions

Any core-free point stabilizer intersects B trivially because every subgroup of B is normal in H. Its order is at most two, and c!=0 excludes every outside involution. If c=0 the only nonregular possibility is a stabilizer generated by ub, and in its natural action on B the shift becomes v' in v+D. Relabelled adjacency has the difference form y-x in T, with T a union of joint orbits of psi and s -> beta(v')-s outside L. This follows by the same symmetry/looplessness calculation in the preceding manuscript. For every one of the 108 shifts in negative classes, the checker finds an affine pair (h(x),h(y)+a) preserving each allowed joint orbit and different from both rooted group elements (id,0) and (-id,beta(v')). Such a pair excludes an exact reduced realization. Together with the preceding 13 shifts for C4 x C4 this checks 121 natural shifts.

## Results and limitations

Run from the repository root:

    python3 problems/transitive-tf-realization/sims/check-pure2-small-agent21.py

The checker can also accept selected dot-separated moduli, e.g. 4.2.2. The data file must be beside it. All seven rows passed locally. The seven new rows have 592 classes, 463 positive and 129 negative, including 27 additional negative classes beyond the asymptotic P1/P2/A list; the combined total is 33 extra finite negative classes. Among the order-32 rotation groups, the four exceptions beyond those obstructions all occur for C4 x C2^3, at class indices 92,94,96,98. This does not establish that order 32 is the largest exceptional order.

This is an exact finite candidate result. It leaves larger pure-2 groups below the threshold of the eventual theorem and arbitrary nonabelian groups unresolved. No claim to a newly solved original open problem, external novelty, or independent acceptance is made.
