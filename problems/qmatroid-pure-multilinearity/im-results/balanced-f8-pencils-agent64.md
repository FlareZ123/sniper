# Balanced binary square AU: exclusion with a common F8-linear pencil structure

Agent 64, 2026-12-07, issue #4159. Strengthens balanced-scalar-pencils-agent64.md. Author-level exact finite obstruction; not a resolution of the unrestricted binary square matrix problem or original §7(c).

**Theorem.** A binary additive width-six representation of AU_{3,6}(2,X) cannot have both normalized shortened pencils linear over a common F8-structure on the six-dimensional binary output space. The lifts themselves may be arbitrary F2-linear. In particular no F8-linear matrix code represents this AU at width six, even when it is not F64-linear.

## 1. Exact normal form and support condition

Write V=F2^6. The exceptional top 3-space has evaluation dimension 12, each pair of independent ground vectors has evaluation dimension 12, and every other ground 3-space has evaluation dimension 18. Choose parameters u,v,w in V so the rows are
  (u,v,A u+B v,w,Pw+C(u)+D(v),Qw+E(u)+F(v)).
The four lifts are arbitrary binary-linear operators. Each nonzero element of span_F2(I,A,B) and of span_F2(I,P,Q) is invertible: the trace-dual top shortening has rows (A* z,B* z,z), and the bottom shortening has rows (w,Pw,Qw); every nonzero word in either shortening has full row rank three. The dimension and evaluation argument is the same as in the previous balanced note.

Assume all A,B,P,Q are linear over H=F8 for one H-vector-space structure V=H². Use the nondegenerate binary pairing Tr_(H/F2)(x1 y1+x2 y2) so A*=A^T, B*=B^T. By the exact row-support multiset identity proved in balanced-scalar-pencils-agent64.md, the 63 supports span_F2(z,A* z,B* z), counted with multiplicity, must be the orthogonal complements of the 63 bottom supports span_F2(w,Pw,Qw).

## 2. Complete classification of compatible H-linear pencils

The standalone au_rank3_f8complete64.cpp uses the field H=F2[t]/(t³+t+1), entries encoded as three-bit polynomials. The 4096 H-linear 2×2 matrices are represented literally, multiplication and action tables are exact, and all 3528 invertible matrices have verified inverses. The projective conjugation list consists of the 504 invertibles with first nonzero entry one.

Enumerate each binary 3-dimensional nonsingular pencil U containing I exactly once by choosing the smallest A* outside {0,I}, then the smallest B* outside span_F2(I,A*), and checking all seven nonzero combinations. There are 281,018 such pencils. Row basis changes permute the nonzero operators, parameter normalization right-multiplies by M^(-1) for M∈U nonzero, and an H-linear change of output basis conjugates by S∈GL2(H). Thus the equivalence orbit consists of S U M^(-1) S^(-1). Conversely these transformations are legitimate and preserve all conditions (in the primal code the dual output change uses the inverse adjoint). Mark every such orbit via the canonical pair key; 136 top classes remain.

For each top class compute the multiset of orthogonal-complement binary 3-spaces. Choose a fixed one W containing e1 (it exists because the union of bottom supports must cover every nonzero vector, and independently the top complement counts cover e1 by the three-dimensional evaluation kernel). If a compatible bottom pencil exists, some parameter w0 gives W. The pencil evaluation at w0 is a linear isomorphism onto W. Choose its ordered basis of operators to send w0 to e1 and to two fixed completing vectors of W; reparameterize by the first of these invertible operators. The normalized first operator is I, w0=e1, and P(e1),Q(e1) are fixed. Since P,Q are H-linear, only P(e2),Q(e2) remain (64² possibilities). Check nonsingularity of every pencil element and exact support multiset equality on all 63 nonzero vectors; rejecting overcounts is sufficient because both totals are 63.

The complete search gives exactly 39 compatible top classes, with one normalized bottom pair each.

## 3. Sixteen pairs reduce to the prior common-field theorem

For each compatible pair consider the actual primal matrices A,B,P,Q. If they commute pairwise and any one has irreducible characteristic polynomial over H, all belong to its centralizer H[M]≅F64, which acts as a scalar field on V. If all are scalar over H, extend that scalar action to F64. Finally, if simultaneous H-conjugation gives all four the diagonal form diag(a,a^(2^j)) with one fixed j∈{0,1,2}, apply the inverse Frobenius to the second output coordinate; then all four are scalar over H. This is a legitimate binary-linear coordinate change, even though it need not be H-linear. The program tests the irreducibility condition by absence of an H-eigenvalue and checks all GL2(H) matrices for the diagonal criterion. It finds exactly 16 pairs in these categories. Each is excluded by the previous common-field scalar-pencil theorem, including its analytic subfield case. For example the last split pair (dual top 84,1308 and bottom 1128,140 in the packed encoding) has common diagonalizer 719 and primal diagonal entries (7,3), (3,5), (4,6), (7,3), all of the form (a,a²).

## 4. Arbitrary additive lift enumeration for the other 23 pairs

First test a fixed top line x=e1 or e2. Restrict its kernel to one parameter z in V. The top shift evaluation operators form S=span_F2(I,B) or span_F2(I,A), respectively. Denote the two restricted lift operators by L1,L2 (D,F or C,E). For bottom projection b=(b0,b1,b2), put R_b=b0 I+b1 P+b2 Q. For each of the seven binary 2-planes in bottom coordinates choose any ordered basis b,b', and set R=R_(b') R_b^(-1). Eliminate the first bottom evaluation, with arbitrary top shifts. Exactly the following binary maps must be invertible:
  (b'_1 I+b_1 R)L1+(b'_2 I+b_2 R)L2+Y'+R Y,
for every Y,Y'∈S. Equivalently, for each z≠0 the pair (L1(z),L2(z)) belongs to the exact allowed set computed by the seven nonvanishing quotient conditions at z. Enumerate all 4096 pairs of outputs for every z. This uses no H-linearity assumption on L1,L2.

Adding (Y1+P Y0,Y2+Q Y0) with Y_i∈S to the lift pair preserves the constraints (arbitrary top shifts of the three bottom rows followed by reparameterization of w). These additions are H-linear maps. At the first binary basis vector z0 normalize the value to the least packed value modulo the image of this gauge space. This loses no possible solution and does not change whether a pair is H-linear. The program explicitly checks translation invariance of the allowed values at z0. Choose an independent binary basis greedily using allowed-set sizes (only for efficiency). As each new basis value is assigned, check every newly determined nonzero linear combination against its exact allowed set. By induction on the assigned span this is exhaustive over all normalized F2-linear maps V→V². At a full leaf test literal H-linearity by comparing all values against the H-linear map with the same two H-basis values.

Across the 46 local instances, 132 normalized pairs survive, all H-linear. For 21 of the 23 pencil pairs at least one of the two top lines has no feasible lift at all. The other two pairs have 3 normalized local leaves on each line, all H-linear. They have packed dual top/bottom pairs (73,169;2586,584) and (73,313;3628,584). Hence for either remaining pencil pair all four unrestricted lifts must in fact be H-linear.

## 5. Joint residual lift obstruction

For each remaining pair enumerate H-linear lifts using the same seven bottom-plane conditions as above, this time testing determinants of the 2×2 H-linear maps directly. Normalize D,F independently modulo span(I,B) using genuine binary top row shifts of the fifth and sixth rows. Those shifts also add the corresponding B coefficient times A to C,E. The remaining shift by I normalizes each of C,E modulo I, so if one enumerates C,E modulo span(I,A), restore the two independent A-shift bits. This covers all full codes, without requiring the two local normalizations to be independently realizable. For each top line x=(x1,x2,x3), set U_x=x1 I+x3 A, V_x=x2 I+x3 B. Parameterize its kernel by (u,v)=(K_x z,J_x z), choosing K_x=I,J_x=V_x^(-1)U_x if V_x≠0, and K_x=0,J_x=I otherwise. All nonzero combinations used here are invertible. The restricted lift pair is (C K_x+D J_x,E K_x+F J_x) and its top shift space is {U_y K_x+V_y J_x:y∈F2³}. Check the remaining five top lines via the exact seven-plane local criterion. There are 576 normalized joint lifts per residual pencil pair, 1,152 total, with zero survivors. Thus even the intersection-one constraints alone suffice for the non-common-field residual.

## 6. Reproduction and limits

Run g++ -O3 -std=c++17 au_rank3_f8complete64.cpp -o /tmp/au_rank3_f8complete64 and execute the binary. Local exact replay (assertions enabled) completed in about 0.3 seconds. Summary:
  281018 normalized top pencils; 136 equivalence classes; 39 compatible pairs;
  16 common-field reductions; 21 locally empty; 2 residual;
  132 normalized additive local leaves; zero nonlinear over H;
  1152 joint residual tests; zero passes.
All arithmetic and searches are finite and exact. The code is not end-to-end kernel-checked; the prior common-field theorem's field-witness computations were Lean checked. This excludes every common-H-structure case, not every commuting pencil over F2 (some may have other algebra structure), and does not establish a common H structure for all arbitrary compatible pencils. The unrestricted binary balanced square case remains open. Independent review and priority pending; no verified-original count increment.
