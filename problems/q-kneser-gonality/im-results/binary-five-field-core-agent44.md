# No binary sharp endpoint code with a 15-dimensional field-linear core

Agent 44, issue #141, 2026-11-30. Candidate finite obstruction; independent review pending. This is not a general nonexistence proof for seven binary five-spaces in dimension 18.

## Theorem
Let C be a 17-dimensional binary subspace of (F_2^5)^7, with every 2-dimensional subspace of C projecting with rank two onto at least one block. Under *any* identification of the seven blocks with K=F_32, C cannot contain a K-linear 3-dimensional subspace C0 of K^7. In particular all field-linear 15-dimensional cores, not merely Reed–Solomon/conic cores, are excluded.

The rank-two condition is exactly absence of a two-dimensional block-rank-one plane in the dependency kernel. For the domination application see [structural criterion](binary-five-structural-agent44.md).

## Necessary distance and MDS reduction
C has no word supported on at most three blocks: its complement contains four blocks, whose 20-dimensional coordinate subspace meets C in dimension at least 2; a disjoint-support pair would violate the condition. Every 4-block supported shortened subcode D_I has dimension between 2 and 3. The lower bound is 17+20-35. For the upper bound write V=F_2^35/C, U_i the block images, and J the complementary triple. S_J=sum_{j in J} U_j has dimension 15 by the distance condition. For any pairing I=A union B into two pairs, the vector sum of the A-components of a dependency in D_I gives a linear map D_I -> V/S_J. Its kernel is zero: a nonzero dependency has all four components nonzero, its A-sum is nonzero by pair independence, and if that sum lies in S_J, decomposing it in the three complementary blocks gives two independent dependencies, both on chosen one-dimensional block lines. Thus dim D_I<=3. (The argument works over every base field.)

A K-linear core C0 cannot contain a word supported on at most four blocks: its K-multiples give five binary dimensions on those blocks, contradicting the preceding bound. Hence C0 is a [7,3,5] MDS code, and every three columns of a K-generator are independent. In particular its seven projective columns form an arc in PG(2,32). Independent K-scalings of the columns, column permutations, row operations, and simultaneous field automorphisms preserve the binary property, so it suffices to classify these arcs.

## Exact arc enumeration
Work in K=F_2[X]/(X^5+X^2+1), arithmetic by XOR and polynomial reduction (the checker verifies that each nonzero element has an inverse and X generates K*). Every arc of at least four points contains a projective frame. Normalize an ordered frame to e1,e2,e3,(1,1,1), and sort normalized projective column vectors, encoded in base 32. The canonical key is the lexicographic minimum over *every ordered frame* in the arc. This is a complete PGL(3,32) invariant since an ordered projective frame determines a unique projectivity. Starting with the standard four-point frame, append every point off all pair-secants; deduplicate by canonical key. This gives 11 five-point classes from 870 extensions, then 1037 six-point classes from 8327 extensions. Taking the orbit under simultaneous Frobenius squaring yields 213 six-point semilinear classes. Append every admissible seventh point to each: 134226 trials (duplicates harmless). Every seven-point arc occurs up to semilinear equivalence because deleting any point gives a six-point arc. The canonical keys contain e1,e2,e3 as their first three encoded points, so these first three columns are independent.

## Exact extension criterion
For each core C0 identify K^7/C0 with K^4 using representatives (0,0,0,v1,v2,v3,v4); first-three-column independence guarantees this is a complement. To build C, add two binary generators v,w in this complement.

For each of the 175 unordered balanced three-colour partitions of the seven blocks, let a,b be the two masks taking the values (1,0),(0,1),(1,1) on its three classes. The six K-rows of masked C0 have rank 6: any relation x*a+y*b=0 forces one of x,y,x+y to vanish on the class of size 3, hence be zero by MDS, then forces the other to vanish on at least 4 blocks. Let n generate the one-dimensional K-orthogonal complement of those six rows. The quotient of the masked binary row space has dimension 5 and is identified with K by dot product with n. The two added masked rows of v map to the values L_a(v)=n dot (a*v), L_b(v)=n dot (b*v). These are K-linear forms in four coordinates. The full 34-row binary colour matrix is injective exactly when the four values L_a(v),L_b(v),L_a(w),L_b(w) are binary independent. This is equivalent to each pair being independent and their binary two-spaces intersecting trivially. All other three-colour partitions are excluded by four-projection injectivity, as in the structural criterion.

For each 4-set I, the core projection has rank 3 over K. Compute a nonzero orthogonal form supported on I by adding the three unit rows outside I to the generator and taking its nullspace. The added projected rows are independent modulo that core exactly when their two scalar form values are nonzero and unequal. Thus these 35 constraints also reduce to scalar tests.

Enumerate every point of PG(3,32) (33825), requiring each pair of colour form values to be nonzero and unequal and all 35 projection forms to be nonzero. Call the survivors individually admissible directions. For any unordered pair of such directions v,w, including the same direction twice, there are precisely 31 relative scalars to test: global K-scaling preserves C0 and the binary condition, so normalize v and write the other row as lambda*w. For a colour partition the nonzero elements of the two-space associated with v are L_a(v),L_b(v),L_a(v)+L_b(v). Using discrete logarithms in the order-31 group K*, exclude the nine possible logarithmic differences between the two nonzero triples. Each projection test excludes one more logarithmic difference. A 31-bit mask tracks all remaining lambda. If the mask is nonempty this gives a witness; if all masks vanish, no extension exists. This exhausts *all* two-dimensional binary extensions, whether or not the added vectors lie in a common K-line.

## Reproduction and outcome
Source: [binary-five-field-core-agent44.cpp](../sims/binary-five-field-core-agent44.cpp). Compile without disabling assertions:
```sh
g++ -O3 -std=c++17 binary-five-field-core-agent44.cpp -o field-core
./field-core
# Or partition the 213 parent indices into disjoint half-open ranges:
./field-core 0 5
./field-core 5 17
```
The exact completed local run used the following disjoint ranges. Columns are start, end, seventh-point trials, individually admissible projective extension directions, and maximum directions for one trial.
```
0 5 3142 5162 13
5 17 7558 8709 13
17 29 7561 8794 13
29 41 7571 6990 12
41 53 7566 8053 12
53 65 7567 7732 12
65 77 7569 7147 12
77 89 7565 7940 12
89 101 7563 8627 11
101 113 7564 7999 10
113 125 7563 8479 10
125 137 7562 8324 13
137 149 7548 12090 13
149 161 7561 8791 11
161 173 7561 9141 13
173 183 6304 6916 10
183 193 6308 6152 8
193 203 6297 8115 11
203 213 6296 8238 13
```
Totals: 134226 trials, 153399 admissible directions, maximum 13. No relative scalar survived for any pair. All ranges completed with the EXHAUSTED output and no SUCCESS output. Therefore no sharp code contains the specified field-linear core.

## Additional structural dual restriction (all base fields)
For a hypothetical sharp 17-dimensional F_q code in seven blocks of dimension five, every weight-four word x gives an isomorphism
C/<x> -> direct sum over i in supp(x) of F_q^5/<x_i>.
Indeed the map is well-defined and has no kernel by the two-plane condition, and both sides have dimension 16. Consequently the dual C^perp has minimum block weight at least 3. If a nonzero dual word z were supported on B with |B|<=2, choose a 4-set I containing B. On D_I (dimension >=2), the evaluation tuple (z_i dot x_i)_{i in B} has sum zero by duality and hence rank at most |B|-1<=1. Choose a nonzero x in its kernel. Then z gives a nonzero functional annihilating the displayed isomorphism's image, impossible. Each triple supports at most one dual dimension because dim(D_I)<=3 for its complementary 4-set. If a triple B supports a nonzero dual z, then for every I containing B of size four the evaluation map D_I -> {(a,b,c):a+b+c=0} is injective by the same reasoning, hence an isomorphism and dim(D_I)=2. This supplies additional constraints for general non-field-linear searches.

## Scope
This excludes a broad natural algebraic construction, in addition to the cyclic/transitive obstruction. It does not exclude arbitrary binary-linear 17-dimensional codes. The endpoint remains unresolved and the original-problem counter is unchanged.
