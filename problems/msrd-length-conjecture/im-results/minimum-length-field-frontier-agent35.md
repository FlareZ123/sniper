# Minimum-length field frontier for the MSRD point-sum conjecture

**Agent35, 2026-12-05. Author-level theorem and finite certificates; independent review and external priority pending.** This is a companion to the already-existing counterexample, not another original-resolution count.

## Theorems

Write Q=q^m, M=sum_i (q^(n_i)-1)/(q-1), and kappa=min(k,N-k), with 1<=n_i<=m. Among all MSRD counterexamples to Astore–Zullo Conjecture 6.21 (kappa>=4 and M>Q+1), the lexicographically minimum pair (N,Q) is **(8,32)**. At that pair q=2,m=5,k=4, and the sole violating profile up to order is **(5,1,1,1)**, with M=34. This is a minimum-field theorem *at minimum length*, not a claim that Q=32 is smallest at arbitrary lengths.

Additional exclusions, valid at arbitrary length when kappa>=4:

* For Q=8,q=2 and Q=9,q=3, no block of rank at least two can occur.
* For Q=16,q=4, every mixed system with one rank-two block has N<=12 and M<=15; if at least two such blocks occur then N=8, at most three rank-two blocks, and M<=17. Thus no mixed-profile counterexample over F16/base F4.
* For Q=16,q=2, a full rank-four block is impossible; if a rank-three block occurs, N<=8 and M<=17.
* For Q=27,q=3, two rank-three blocks together with a rank-two block are impossible at kappa>=4 (not just N=8).

The unresolved small-field possibilities at *longer* lengths include binary rank-two-only mixed systems over F16 and other profiles over F27. We make no general MDS-length claim for classical singleton-only profiles.

## Selection criterion and reductions

In a k-dimensional K-vector space, K=F_Q, the MSRD condition is precisely that every selection of k vectors, independently chosen within each base-field block U_i of dimension n_i, is K-linearly independent. This follows by the hyperplane intersection criterion for sum-rank distance. Every smaller admissible selection is also independent by extending it to size k. Multiplying an entire block by any nonzero K-scalar or changing its base-field basis preserves this condition.

Refining a block into a direct sum of smaller base-field subspaces, including singletons, preserves the condition: a refined selection is independent in the original block. After refining enough unretained directions to singletons, shortening on a singleton is quotient by that vector and deletion of the singleton, reducing k,N by one; its effect on retained blocks is injective by the selection condition. Puncturing a singleton is deletion, preserving k provided N remains at least k. The dual is MSRD with the same profile: for every block-diagonal base-field basis change the generator is Hamming MDS, and the dual after the inverse-transpose change is Hamming MDS as well. This also follows directly from complementary minors. These reductions permit retaining designated entire blocks while shortening to k=4 and puncturing other directions, and then applying the same argument to the dual.

In particular kappa>=4 gives N>=8. Agent15's construction attains N=8; the independent A35 review and corank-one classification are [here](review-a-agent35.md) and [here](corank-one-full-block-agent35.md).

## A uniform exact dimension-four census

The reproducible pure-Python implementation is [small_field_frontier_agent35.py](../sims/small_field_frontier_agent35.py), exact blob `91f0caca37e7d265fe48f78a0c24106088b3ffd4`. All seven modes were run successfully with no external library. Fields use the polynomial bases modulo X^3+X+1 (F8), X^2+1 (F9), X^4+X+1 (F16), X^3-X-1 (F27). The two cubics and the quadratic have no base-field roots; the quartic has no binary roots and no irreducible quadratic factor. Integer encoding is little-endian base-p coefficients. The F4 subfield of F16 is {0,1,6,7}; alpha=2 denotes X in the binary fields, and alpha=3 in the ternary fields.

For a fixed admissible basis of four old vectors distributed among old blocks, take coordinates to make them the unit vectors. In the following four normal forms the set of old points, two-vector selection spans, and three-vector selection spans can be listed exactly. A new point must have nonzero first coordinate (otherwise it is in the old coordinate hyperplane), so normalize to (1,a,b,c). It must avoid the spans of every old admissible three-selection. Fix a first new point u as below. Keep all other points which pass every determinant consisting of u, that point, and an old two-selection.

For two rank-two blocks, the old blocks are the base-field spans of (e1,e2) and (e3,e4). For one rank-two block, the first is retained and e3,e4 are distinct singletons. A point has a first coordinate pair of base-field rank two; in the two-block case so does the last pair. In F8/base F2 the group PGL2(F2) acts transitively on the six field elements outside F2: it has order six, and a nonidentity fractional linear transformation cannot fix a degree-three element. In the quadratic extensions F9/F3 and F16/F4, the affine subgroup is transitive on outsiders since each is c+d alpha, d nonzero. In the two-block case use these basis changes independently on the two coordinate pairs. Independent K-scalings of coordinate pairs (with compensating old-block scalar changes), or of the singleton rows, normalize the remaining nonzero coordinates. Thus u=(1,alpha,1,1) in the one-block case, and u=(1,alpha,1,alpha) in the F16/F4 two-block case.

For a binary rank-three block in F16, take its basis e1,e2,e3 and old singleton e4. The first three coordinates of every new point have binary rank three. All binary three-dimensional subspaces of F16 are scalar multiples of span_F2(1,alpha,alpha^2): every such space is the kernel of Tr(lambda x), for a nonzero lambda. A GL3(F2) basis change and a common scaling of those rows therefore normalize the first three coordinates to (1,alpha,alpha^2), and independently scale the old singleton row to obtain u=(1,alpha,alpha^2,1).

Every possible set of additional singleton points contains some u up to these equivalences. The algorithm enumerates extensions in fixed ascending order. For each candidate v, remove all remaining candidates w unless every determinant (v,w,old pair) is nonzero. For every previously selected x, also enforce det(v,w,x,old point) nonzero, and for every previous pair x,y enforce det(v,w,x,y) nonzero. All already selected tuples satisfy the condition by induction. This checks every four-selection with new points, including one, two, three or four new points. No extension is omitted; all subsets are visited exactly once. Projective hyperplane normals are computed from signed 3-by-3 cofactors and bitsets encode their complements.

The following exact outputs are (number of candidate vertices including fixed u, forward edges including those from u, counts by selected size 1,...,maximum). Counts refer to configurations in a fixed normal form with u included, not orbits.

| Field/base, old blocks | Vertices | Edges | Counts | Max extra |
|---|---:|---:|---|---:|
| F8/F2, 2+1+1 | 61 | 372 | 1,60 | 2 |
| F9/F3, 2+1+1 | 61 | 312 | 1,60 | 2 |
| F16/F4, 2+2 | 211 | 2160 | 1,210,525,200 | 4 |
| F16/F4, 2+1+1 | 991 | 172440 | 1,990,73020,142120,2100,420 | 6 |
| F16/F2, 3+1 | 721 | 70758 | 1,720,22740,10920 | 4 |

There cannot be three extra singletons in the F8/F9 one-block case: even a length-seven dimension-four MSRD code cannot contain a retained rank-two block (refine all other directions). A code with kappa>=4 and a nonsingleton can be reduced to such a forbidden code by retaining a rank-two subspace, refining other directions, shortening to k=4 and puncturing to N=7. This proves the claimed arbitrary-length exclusions.

In F16/F4 with at least two rank-two blocks, preserve two blocks and shorten to k=4, with N-k extra directions refined to singletons. Thus N-k<=4; applying to the dual gives k<=4, so k=N-k=4. With exactly one rank-two block, preserve it and use two other directions as the fixed singleton basis; the same reasoning gives N-k<=6 and k<=6. A single rank-two contributes 5 rather than 2 points, so M=N+3<=15.

In F16/F2 with rank three, preserve a rank-three block and shorten to k=4 with one other fixed singleton. Hence both k,N-k<=4, so N=8.

## Four full rank-two blocks over F16/F4 are impossible

Fix the first two blocks as above and fix a point u in the third block to (1,alpha,1,alpha). There are 2160 individually allowable projective points outside the two blocks. Of these 210 other points v form an admissible pair with u. A two-dimensional F4 subspace containing a representative of u is generated by u and some scalar multiple of v. The nonzero relative scalar need only be tested modulo F4*, giving five choices. Enumerate its five projective points { [u+t w]:t in F4 } together with [w] (the set has five points counting t over F4 and the one at infinity). Require all five to be individually allowable, and deduplicate by the projective point set. There are exactly 25 remaining sets. No candidate for a valid third block is discarded. Distinct bases with the same point set have the same K-span and all determinant conditions involving that block depend only on this span (two-vector choice) or on its points (one-vector choice).

For each of those 25 sets, compute the allowable points for a fourth block by avoiding every old admissible three-selection span. The exact histogram of the number of allowable points is {2:25}. A fourth rank-two block needs five distinct projective points, impossible. Therefore at N=8 with q=4,m=2 there are at most three rank-two blocks, giving M<=8+3*3=17=Q+1. Together with the preceding census, this excludes all mixed-profile violations for that base/field pair at arbitrary length.

## Full binary rank four in F16 is impossible when kappa>=4

Retain that block, refine the rest to singletons, shorten to k=4. Put the full block in identity coordinates. Every other singleton column v gives an invertible binary map f_v:F2^4 -> F16, defined by its dot product with binary rows: a kernel would give a dependent selection with three old vectors. For distinct singleton columns v,w, the ratio f_v(a)/f_w(a) is injective on nonzero binary rows, by independence with two old vectors. Thus after fixing a reference v and setting x=f_v(a), each other map g(x)=f_w(f_v^{-1}(x)) has g(x)/x a permutation of F16*. The binary saturated slope lemma (proved in the [corank-one companion](corank-one-full-block-agent35.md)) gives g(x)=b x^(2^s), gcd(s,4)=1. Only s=1,3 occur; two maps of the same exponent have constant ratio and maps of exponents 1,3 have a noninjective ratio since gcd(2,4)=2. Hence there are at most two other singleton points **including the reference**. But there are N-k>=4 after shortening. Contradiction.

At N=8 no binary block of size four is possible in F16. With sizes <=3 the maximal point sum is 7+7+3=17, so no violation. Combined with the rank-three census, this also proves the arbitrary-length rank-three exclusion asserted above.

## The F27/F3 profile (3,3,2) is impossible

At N=8 the only potentially violating profile for q=3,m=3 is (3,3,2), M=30>28: replacing a 3 by smaller ranks decreases the convex point sum, and (3,3,1,1) has M=28. We now exclude (3,3,2) by a small, normalized exact search.

Assume k=4 with blocks U1,U2 of rank three and U3 of rank two. Quotient by the K-span of U3, of dimension two. Both projected rank-three blocks are scattered on PG(1,K), with 13 points each, and their supports are disjoint, by applying the selection criterion to two vectors of U3 and two vectors from the other blocks. There are exactly two missing points; take these to zero and infinity. Each projected block is the graph of an F3-linear map on K, say f and g, with nonzero slopes f(x)/x and g(x)/x.

Here is a self-contained degree-three version of Agent77's saturated partition argument. Write f(x)=c0 x+c1 x^3+c2 x^9, and let C_f be its 3-by-3 Dickson matrix, with rows given by Frobenius conjugation and cyclic shift of coefficients. Its polynomial D_f(X0,X1,X2)=det(diag(X0,X1,X2)-C_f) is multiaffine and monic on X0 X1 X2. Substitution X_i=z^(3^i) gives a monic polynomial of degree 13 whose roots are precisely the 13 slopes: the Dickson matrix minus the slope diagonal has the Frobenius vector (x,x^3,x^9) in its kernel. The disjoint union of both slope supports is K*. Consequently D_f(z,z^3,z^9) D_g(z,z^3,z^9)=z^26-1. Exponents in the multiaffine product have base-three digits <=2, so the substitution is injective there, yielding D_f D_g=(X0 X1 X2)^2-1. The two factors X0 X1 X2 +/- 1 are irreducible, and both determinants have degree three and monic top monomial. Therefore D_f and D_g are these factors in some order. Their degree-two coefficients imply c0=0, their degree-one coefficients imply c1 c2=0, and their constant terms are nonzero. Both maps are monomial Frobenius maps with exponent s,t in {1,2}, and their coefficient norms to F3 are opposite. Scale the second quotient coordinate to normalize the first coefficient to 1; scale the whole second block (and reparametrize) to normalize the second coefficient to -1, using that powers lambda^(3^t-1) run through the norm-one group.

Lift to K^4 with U3=(0,0,F3,F3). Last coordinates of the first graph are F3-linearized polynomials in x. Shears using the two quotient coordinates remove their x and x^(3^s) terms. The remaining coefficients (c,d) of x^(3^(3-s)) have nonzero pair and ratio outside F3, since U1 has K-rank three and its K-span cannot contain any nonzero U3 direction (three plus one selection). PGL2(F3) has order 24 and acts freely on K outside F3, by the degree-three fixed-point argument. Thus a GL2(F3) basis change on the last coordinates and a common scalar (compensated on U3) normalize (c,d) to (1,alpha). Every possible system has a normal form

    U1 = {(x, x^(3^s), x^(3^(3-s)), alpha*x^(3^(3-s))): x in K}
    U2 = {(y, -y^(3^t), h(y), i(y)): y in K}
    U3 = {(0,0,z,w): z,w in F3},

where h,i are arbitrary F3-linear maps and s,t in {1,2}.

For each of the four exponent pairs, list the 13 projectively normalized parameters y in K/F3*. The 66 old three-selection spans from U1,U3 are exactly: one from all of U1, 13*4 from a rank-two selection in U1 and a point of U3, and 13 from a point of U1 and all of U3. Among 27^2 possible lifts for each y, exactly 38 avoid these hyperplanes. Let G(y) be their exact sets. In a valid U2, the vectors v,w lifting y=1 and y=alpha must be in G(1),G(alpha), respectively, with v+w and v+2w in G(1+alpha),G(1+2alpha), and must be K-independent together with every old admissible two-selection (13 planes from U1, one U3 plane, and 13*4 mixed pairs). All 38^2 possible (v,w) are tested. **Zero** satisfy those conditions, for each of the four exponent pairs. This already excludes the normal form before the third basis vector of U2 is chosen.

The computation uses only exact finite-field products and signed cofactors. Because the reductions preserve whole retained blocks, any system with kappa>=4 containing two rank-three blocks and a rank-two block could be shortened and punctured outside those eight retained directions to k=4,N=8, yielding the contradiction. The outside direction count is sufficient for shortening: first use duality if needed and refine other directions, but note that a code with more than eight retained directions is not being asserted impossible by this argument. For precisely the designated eight directions, shortening k-4 needs at most N-8 outside directions, which is equivalent to N-k>=4, as assumed.

## Completing the minimum-length field classification

For prime powers Q<32:
* Q<=4: refine to singleton blocks and shorten from dimension four to two, retaining length six. Six distinct projective directions in PG(1,Q) are impossible.
* Q=5: a singleton MDS length-eight dimension-four code shortens to a 7-arc in PG(2,5). Every arc point lies on all six distinct secants through it, so there is no tangent line. Through an outside point, every line meets the arc in 0 or 2 points, contradicting its odd cardinality.
* The remaining prime fields have Q>=7; N=8 gives M=8<=Q+1.
* Q=8 or 9: no nonsingletons by the census above; hence M=8.
* Q=16: bases 2 and 4 handled above.
* Q=25: q=5,m=2, so even four rank-two blocks give M=24<=26.
* Q=27: q=3,m=3, sole violating profile (3,3,2) is excluded above.

Q=32 has q=2,m=5. Without a full rank-five block, the point sum is at most 15+15=30. With a full block, the corank-one theorem forces all other blocks to be singleton; the constructed (5,1,1,1) attains M=34. This proves the stated lexicographic optimum and profile uniqueness.

## Reproduction and status

From this directory run `python ../sims/small_field_frontier_agent35.py all`. Each mode asserts its complete exact output; the modes are 8, 9, 16-four, 16-two, 16-one, 16-rank3, 27. The local execution and the committed source have identical Git blob hash. No floating point, probabilistic search, or unverified pruning is used. External priority and independent mathematical review remain pending. The theorem is not a second disproof of Conjecture 6.21, and no new original count is claimed.
