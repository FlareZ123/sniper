# A top-degree robust-plane obstruction at primes 5, 7 and 11 (A18)

## Claim and scope

Assume the simultaneous full unsigned span, rank-four, actual-singleton and pairing-independence hypotheses in [A41's uniform robust-plane argument](robust-plane-uniform-agent41.md). Then no robust planar fibre is possible for p=5, 7 or 11. The rank-two branch was excluded uniformly in A41's theorem; the new certificate below excludes the rank-one branch using **only the top cubic equations and the marked outlier**. In particular it applies without assuming that the transverse coefficient of the common-deletion quartic is zero. It gives a short alternative to the earlier p=5 rank-one lift computations and extends the complete conditional branch exclusion to two new primes. It does not settle rank-deficient or unsigned-span-deficient compressions, or prove the full Davenport-constant assertion.

This is an exact computer-assisted deduction with a small deterministic C++ replay. It is not claimed to be a formal Lean proof. The field-uniform transverse-quartic result in [the previous A18 note](robust-slice-uniform-agent18.md) remains useful for arbitrary p; neither that result nor the population constraint is needed for this particular finite-field argument.

## 1. Normal form

Use A41's marked line direction k, outlier direction s, and W=span(k,s). If the stable swap is rank one, the normalized nonzero linear functional x annihilates W. Its singleton values h_i are 0 off a weight-six dual word S and are +1 or -1 on S, with product +1. The marked type g is in S. The top cubic of the actual compression with outlier singleton satisfies T(k,u,v)=lambda x(u)x(v) with lambda nonzero. Rescale T so that every good triple has value 1 (the original value is 1/16).

Choose coordinates (K,x,w) with w in F_p^2, so the projected vector w(s) is nonzero and x(s)=0. Taking K(k)=lambda removes the K terms except 3K x^2 in the diagonal cubic. Any remaining x^3 and x^2 w terms can be absorbed by a linear shear of K. Thus the cubic is
```
T(v,v,v)=3 K(v) x(v)^2 + 3 x(v) B(w(v),w(v)) + C(w(v),w(v),w(v))
```
with symmetric bilinear B and symmetric trilinear C on F_p^2. The normalization is invertible, since p>=5. In particular
```
T(i,j,k)=C(w_i,w_j,w_k)
   +h_i B(w_j,w_k)+h_j B(w_i,w_k)+h_k B(w_i,w_j)
   +K_i h_j h_k+K_j h_i h_k+K_k h_i h_j.
```
No centered-polynomial linear term or factorization assumption enters this identity.

The binary type rows are R=A,B,C, with low indices 0,1,2,3. A weight-six word has two entries per row. An invertible common low-index change and compatible row translations put all support pairs at indices 2,3: the three selected low-coset values have sum 1, just as 1+1+1 does. This relabels the binary code. Write the signs in row R as e_R,f_R and t_R=e_R f_R. Their product t_A t_B t_C=1. Permute rows so t_A=1, then if necessary negate x to take e_A=f_A=1. Hence t_B=t_C are either both +1 or both -1, with four choices of e_B,e_C for each case. All six possible marked support positions are retained. The labels at indices 0,1 are called off-support labels and their w coordinates q_R0,q_R1 are nonzero: each belongs to an all-off good cross triple, whose T value is the nonzero C value.

## 2. Necessary linear systems

The 116 top-character class equations say that the sum of T over the distinct triple representatives of each class is 1. We generate the classes directly: for a 12-bit triple mask m its class key is min(m XOR d), over the sixteen dual words d. Good triples are the 12 same-row triples and 16 cross triples with low XOR zero. In particular the four all-off cross triples give
```
C(q_Ai,q_Bj,q_C(i XOR j))=1  (i,j in {0,1}).
```
For each row R put
```
l_R = C(q_R0,q_R1,-)
b_R = B(q_R0,q_R1)
L_R = t_R [ C(w_R2,w_R3,-) + e_R B(w_R3,-) + f_R B(w_R2,-) ].
```
G1 (the same-row triple with both supported positions) says
```
K_Ri=t_R-L_R(q_Ri)   (i=0,1).
```
Let X,R,Z be distinct rows. The triple using the support pair in R and one off-support position i in X has exactly two minimum representatives. Its companion uses the off pair in Z and the other off position i XOR 1 in X. Indeed their disjoint union is the unique weight-six word with the prescribed pair and singleton; it has the same low pair direction in all rows. Substituting G1 into their sum gives
```
(L_R-L_X)(q_Xi)=t_R-t_X-t_R l_Z(q_X(i XOR 1)).         (2)
```
These twelve equations are linear in the four components of L_B-L_A and L_C-L_A.

The same-row triples with the off pair and a supported position, and the two analogous two-representative classes with off pairs in the other two rows, give four linear equations in (w_X2,w_X3):
```
l_X(w_X2)=1-e_X b_X,   l_X(w_X3)=1-f_X b_X,
l_R(w_X2)+l_Z(w_X3)=1-e_X b_R-f_X b_Z,
l_Z(w_X2)+l_R(w_X3)=1-e_X b_Z-f_X b_R.                 (3)
```
These are necessary regardless of degeneracy. Solve them without imposing any rank or distinctness condition, and bucket each solution by its actual L_X value. The three buckets must differ by the differences in (2). For any compatible three-bucket choice, recover the six off-support K coordinates from G1. G2 (all good cross triples) can now be checked because the only possibly nonzero K coefficient is on an off-support position. Finally check consistency of the 116 class equations, linear in the six remaining K coordinates.

## 3. The outlier test

The stronger outlier identity in A41 gives T(s,u_i,u_j)=0 for each of the seven good-pair completions of the marked type g. For every such pair, h_i h_j=0, since g belongs to the dual support and a good triple cannot lie entirely within it. Hence the K(s) term vanishes. The seven covectors on the w plane
```
C(w_i,w_j,-)+h_i B(w_j,-)+h_j B(w_i,-)               (4)
```
must have a common nonzero kernel vector w(s). Also, the marked row has no zero singleton projection modulo W=span(k,s). In particular the two off-support q's in its row cannot belong to span(w(s)). Thus if the span of (4) has rank two, this mark is impossible. If it has rank one, its kernel line must contain neither of the off-support q's. Rank zero is conservatively accepted. This necessary test does not use or constrain the free supported K values. All six possible marks are tested.

## 4. Replay and exhaustive coverage

Source: [robust_top18.cpp](../sims/robust_top18.cpp), derived from A77's rank-one kernel-displacement enumeration, with all sign products, the seven-pair outlier test, and variable prime arithmetic added. It enumerates all p^4 binary cubics C by their GL2(F_p) orbits, discarding zero because the all-off cross triples have value 1. B is enumerated modulo the image C(v,-,-): shearing w by v x changes B by this contraction (up to a choice of sign of v) and adds only absorbable x^2 terms to the cubic. No other B values need be checked. The marked outlier property is invariant under these invertible shears; w(s) is unchanged because x(s)=0.

For each C representative, all ordered off pairs in the first two rows are considered, up to swapping within those pairs. The swaps are allowed by paired low-bit translations (the third row compensates); the supported signs are enumerated afterwards. Each of the two third-row off vectors is enumerated by two linear scalar constraints from the four all-off triples. At p=5,7 no further stabilizer pruning is used; for p=11 (and larger primes supported by the code) the first off pair is taken minimal as an unordered pair under the stabilizer of C, then the second minimal under the remaining stabilizer of the first unordered pair. This is safe because all other positions/signs are subsequently enumerated; any induced swap of one row may be compensated by the third. The program performs no rank-based restriction on (2) or (3): it enumerates all solutions in every affine solution space. Each compatible bucket tuple is tested literally on G2, the 116 class equations and (4). The optional centered test occurs only after the outlier test; there are no inputs to it for these three primes.

Compile with `g++ -O3 -std=c++17 robust_top18.cpp -o robust_top18`. Run with argument 5, 7, or 11. Optional second and third arguments restrict the printed cubic orbit and sign-product case, useful for splitting a run. Every nonzero orbit and each of its eight sign cases is required. The orbit sizes sum to p^4 including the zero orbit. Exact locally replayed totals (counts are of enumeration records, not distinct isomorphism classes):

| p | Nonzero C orbits | Sign/orbit cases | B/off-pair records | Bucket tuples | G2 passes | 116-class passes | Outlier passes |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 5 | 40 | 514100 | 38529 | 894 | 54 | 0 |
| 7 | 13 | 104 | 5114844 | 9316878 | 1542 | 126 | 0 |
| 11 | 5 | 40 | 4990524 | 110718 | 216 | 16 | 0 |

For p=11 the full run completed all cases through orbit 1344 sign-product case 0 before the tool's 45-second timeout; the final case was separately run with arguments 11 1344 1. Aggregation covers all forty cases exactly once. The p=5,7 runs completed in full. Code has a prime guard, fixed storage for p<=17, and exact modular arithmetic. The counts at p=11 exploit the stabilizer pruning, so should not be compared as ratios with those at the smaller primes.

This proves the claimed finite-prime robust-plane exclusion under the stated assumptions. It does not cover every prime p>=5, and neither the all-actual-transversal assumptions nor the binary-support reduction is independently established here.
