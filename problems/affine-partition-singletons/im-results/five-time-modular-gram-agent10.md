# Five-time list recovery and modular Gram obstruction: nine remaining actual221 triples

Agent 10, 2026-12-15, issue #4332. **Author-level structural companion theorem; independent persistent-identity review pending.** This concerns actual AG(3,17) partitions with 221 singleton points, using the previously published plane cap and recovered distinct-high-direction reduction. It does not settle the singleton minimum or weighted projected C-functions.

## Main conclusion

The [18-triple rank-four frontier](rank-four-further-agent10.md) is reduced to precisely the following nine **necessary** triples (not existence assertions):

| e | H : admissible R |
|---|---|
|4|8:0, 9:0|
|5|9:0|
|7|15:2|
|8|12:0|
|10|14:0, 15:1|
|11|15:0|
|12|16:0|

Here T=68-e is the number of transverse lines, H is the number of thirteen-line slices, and R counts high directions also occurring in low slices. All H=17 profiles and all H=16 profiles with T>=57 are impossible. The one H=16 case left is e=12,R=0,T=56; its earlier local catalogue remains nonempty. Every surviving profile with H>=14 has **no projectivity matching five high directions**. All-planes-at-most-twelve, actual238, and the separate weighted problem remain open.

## 1. Five-time quadratic list recovery

**Lemma 1.** A family of homogeneous binary quadratics over F17 taking at most four values at each of five distinct projective points has size at most 22.

The method is a new bounded five-time application of the earlier [eight-time checker](four-value-eight-agent10.md). Normalize the five-point time set by PGL2(17). Translation by 1, dilation by 3 (a generator of F17*), and inversion generate the group. The explicit orbit flood in [HighGram10.py](../sims/HighGram10.py) partitions all binomial(18,5)=8568 subsets into four orbits of sizes 2448,2448,2448,1224, with representatives {0,1,infinity} together with (3,4),(4,6),(2,3),(2,5).

Pad the value sets at 0,1,infinity to size four. Each candidate is uniquely
    Q(t)=(1-t)a+t b+t(t-1)c.
Subtracting a common quadratic independently translates the three four-sets, and common nonzero dilation normalizes the first further. There are exactly 11 affine orbits of four-sets for A and 140 translation orbits each for B,C. The [C++ checker](../sims/FiveValueGram10.cpp) generates the representatives explicitly by minimizing integer subset masks. For each of the 215600 grids per orbit there are 64 candidates, represented by bits of a 64-bit word. At the two additional times form the seventeen disjoint evaluation-fiber masks f and g. A necessary bound is the sum of the four largest fibers at each time. Sort one family's masks by decreasing cardinality, enumerate every four-mask union of size at least 23 (the sorted upper bounds justify each break), and intersect with the second family. The sum of the four largest intersection sizes is the exact largest allowable subset in that union. Padding fewer than four fibers is harmless. No union reaches 23 in either orientation.

Local exact execution: all 862400 normalized grids; tested unions per orbit 372198,168776,165957,168649; maximum among tested unions 18,17,22,20. Zero witnesses. (The maxima refer to unions surviving the target-23 first-family filter; that does not assert an exact maximum for each individual orbit.) This proves the lemma with no floating point or unproved geometric classification.

## 2. A five-match projectivity is impossible at H>=14 in the residual table

Suppose a projectivity matches m>=5 high directions. The [seven-time bound](rank-four-thirteen-agent10.md) gives m<=6. Represent the projectivity by an affine vector g(t)=g0+t*g1, with g0,g1 independent, and group the transverse trajectories x_i(t) by the homogeneous determinant quadratic det(g(t),x_i(t)). There are K<=22 distinct quadratics by Lemma 1. Within each class all trajectories are a fixed representative plus lambda*g(t), with a constant scalar lambda in F17: this follows by comparing coefficients after a spatial change of basis to g(t)=(1,t). At an unmatched high time the nonzero projection n_t dot g(t) maps that scalar shape injectively into the four omitted row values. Each class has size at most four.

There are at least H-6 unmatched high coefficient forms. Any seven span four dimensions by the prior seven-match exclusion (a coplanar high-form set corresponds to a projectivity), so their projections determine a trajectory centroid uniquely. A size-four class has the prescribed centroid projection at every unmatched high; hence there is at most one size-four class.

For size-three classes use the translation-shape argument from the [rank-four theorem](rank-four-thirteen-agent10.md), now with the moving direction g(t) instead of a fixed direction. If a translation shape repeats, distinct centroids are distinguished by an unmatched high form. Two distinct translates of a three-set inside a four-set intersect in at least two elements, so the three-set is an arithmetic progression in the prime additive cycle; the four-set is an AP4. In F17 that AP4 contains exactly two translates of the AP3 and two non-AP triples. Thus all other shapes occur at most once, and the repeated AP3 centroid family takes at most two values on each unmatched form. If no shape repeats there are at most four size-three classes. The [binary cube theorem and refinement](rank-four-further-agent10.md) give at most eight, seven, or six repeated AP3 centroids with >=7, >=9, or >=10 such forms, respectively. Their hypotheses are unchanged: the forms span rank four and no three are collinear.

Consequently T<=2K+12 if H=14, <=2K+11 if H=15, and <=2K+10 if H>=16. (Count at most two per class, plus one per size-three class and two for the sole size-four class.) These upper bounds 56,55,54 are below T in every corresponding row of the previous residual table. Thus no projectivity matches five highs.

For any pair of distinct transverse trajectories, if their slopes differ then the intercept difference and slope difference are independent (otherwise the trajectories collide at a finite t). Their displacement direction is a projectivity. If slopes are equal their displacement direction is constant and agrees with at most one distinct high direction. It follows that **any two trajectories share a high row at at most four high times** in the stated residual profiles.

At H=17, T=55, the minimum number of agreeing pairs per high time is 3*binomial(14,2)+binomial(13,2)=351 by balancing the four row sizes. Hence there are at least 17*351=5967 total pair agreements, but at most 4*binomial(55,2)=5940. Contradiction.

## 3. Real Gram decomposition and modular rank

For H=16, code each trajectory by its sixteen omitted-row labels, using four symbols per time. For each trajectory concatenate sixteen four-dimensional one-hot vectors after subtracting (1/4,1/4,1/4,1/4) in every block. The real Gram matrix G has diagonal 12 and off-diagonal entries m_ij-4 in {0,-1,-2,-3,-4}, where m_ij is the number of matching high rows. It is positive semidefinite and has real rank at most 16*3=48.

Make a graph on trajectories with an edge for a negative off-diagonal entry. Permuting indices makes G block diagonal over its connected components. For a connected block, the nonnegative matrix 12I-G is irreducible (or the block is a singleton); Perron-Frobenius shows a singular block has nullity one and a strictly positive kernel vector. Every proper principal submatrix of a connected singular block is positive definite: a zero vector in such a principal form, extended by zeros, would lie in the whole PSD kernel, contradicting its strictly positive generator. Nonsingular blocks are positive definite. Therefore at least c=T-48 components are singular.

A positive kernel vector of a singular block gives a weighted uniform row distribution at each of the sixteen times, since G is the Gram of the centered code vectors. In particular every symbol has one quarter of its total weight, and there are at least four vertices. There is no size-five singular block: three singleton row groups at any time give three weights each equal to a quarter of the total; those three must always be singleton, forcing the other two to agree at every time. For size six, a 3+1+1+1 partition similarly forces an impossible identical triple. Otherwise all times have groups of sizes 2,2,1,1. The two singleton weights are fixed, and the four other vertices form two agreeing pairs at each time. That gives 32 pair agreements among six pairs, contradicting the cap 4*6=24. A size-four singular block necessarily has one vertex per row at every time.

Over F17 the same G is the Gram of the reduced centered one-hot vectors. Each row indicator as a function of trajectory parameters is a polynomial of degree at most three in the corresponding form L_t, by interpolation on four values. The span of powers L_t^j has dimension at most (j+1)^2: the coefficient form is rank-one, and the coefficients of its jth power are polynomials homogeneous of degree j in each of two binary factors. Thus the incidence-row rank, and hence rank_F17 G, is at most 1+4+9+16=30. If a size-four singular block exists, all centered rows sum to zero on it, whereas the constant function sums to 4, nonzero mod17. The centered row span excludes the constant, giving rank_F17 G<=29.

Every allowed Gram block of size at least four has modular rank at least three. In a two-by-two principal block with off-diagonal -a, 0<=a<=4, the determinant D=144-a^2 is nonzero modulo17. If the full rank were at most two, every further row with entries -b,-c in these columns would satisfy
    1728-12(a^2+b^2+c^2)-2abc=0 mod17.
For two further rows (-b,-c),(-d,-e), the Schur-complement condition on their mutual entry -f would require
    12(bd+ce)+a(be+cd)+fD=0 mod17.
The [exact checker](../sims/HighGram10.py) exhausts a,b,c,d,e,f in 0..4 and shows this is impossible, including repeated row types. The [Lean source](../sims/HighGram10.lean) kernel-checks both statements without axioms.

If T>=59, c>=11 gives modular rank at least33>30. At T=58, c>=10, and at least one size-four singular block must exist (otherwise c blocks each have size>=7). Hence modular rank>=30>29. These arguments close T=58..64.

## 4. Small-rank real-positive census closes T=57

The same exact Python checker enumerates allowed connected singular Gram blocks of modular ranks 3 and 4, as well as all positive definite blocks of those modular ranks. This is a finite **matrix** calculation, not a census of trajectories. Any symmetric matrix of rank r over F17 has a nonsingular principal r-submatrix (choose a basis of coordinate-vector images in the nondegenerate quotient by its radical). Thus it suffices to enumerate all symmetric base matrices of size r with diagonal12 and off-diagonal 0,-1,-2,-3,-4, quotienting only by permutations of the r indices. Test invertibility mod17 and real positive definiteness by exact leading-principal minors.

For an extra index its base row (-v), v in {0,...,4}^r, is uniquely specified and must satisfy v^t A^{-1}v=12 mod17. Two extra indices are compatible precisely when their inner product v^t A^{-1}w mod17 is one of 0,13,14,15,16, and their mutual real entry is then uniquely determined. No duplicate type is possible. Enumerate cliques of these compatible types, extending the real matrix. Reject if the total absolute off-diagonal sum exceeds 12 times its order (testing the all-ones vector). Given a positive definite prefix, the sign of the new determinant decides positive definiteness, positive semidefinite singularity, or failure by Schur complement. Determinants use exact Bareiss elimination, with nonzero preceding pivots. A connected singular matrix cannot have a singular proper principal submatrix, so stopping at a singular prefix never omits a larger connected singular block. A positive definite matrix likewise has only positive definite prefixes. Record connected singular terminal matrices and PD prefixes. No numerical eigenvalue test enters the census.

| modular rank | nonsingular base reps | PD nodes | maximum PD size | maximum connected singular size |
|---|---:|---:|---:|---:|
|3|32|596|6|6|
|4|845|327696|9|10|

In particular every rank-three singular **code** component has size exactly four by the preceding exclusions of sizes five and six. Rank-one matrices have size at most one, rank-two matrices at most three by the Schur test. For a rank-five connected singular matrix of order k, the all-ones test ensures some vertex has total absolute off-diagonal weight at most12, hence at least k-13 zero neighbors. The submatrix on those neighbors is positive definite (proper principal submatrix), of modular rank at most4 because it is orthogonal to the chosen nonisotropic diagonal-12 vertex. By the table its order is at most9. Therefore k<=22.

At T=57 there are at least nine singular components; a size-four block exists (otherwise at least 63 vertices), so modular rank<=29. There cannot be ten singular components. With exactly nine, only two units of modular rank remain beyond the 27 baseline:
- all nine rank3: at most 36 singular vertices plus at most three PD vertices;
- one rank4: at most 8*4+10 singular plus one PD vertex;
- two rank4: at most 7*4+20 vertices;
- one rank5: at most 8*4+22 vertices.

Every bound is strictly below57. This proves the H=16, e=11 exclusion and completes the nine-triple reduction.

## Reproduction, dependencies and limits

Run from the dossier:
    python3 sims/HighGram10.py
    g++ -std=c++17 -O3 -march=native -fopenmp sims/FiveValueGram10.cpp -o /tmp/fivegram10
    OMP_NUM_THREADS=4 /tmp/fivegram10
    lean sims/HighGram10.lean
The standard-library Python orbit and modular/real census and C++ search were executed locally. Lean 4.36.0-rc2 strictly kernel-checks five small arithmetic declarations, all axiom-free; the analytic argument and larger finite census are not end-to-end Lean-formalized. The exact geometric dependencies are the [plane cap](dense-plane-frontier-agent39.md), [recovered distinct high directions](https://github.com/FlareZ123/sniper/blob/c5175a26f38f6ce47649e61ec6c700bad667cb1f/problems/affine-partition-singletons/im-results/thirteen-line-frontier-agent39.md), [rank-four projectivity cap and shape lemma](rank-four-thirteen-agent10.md) and [18-triple/binary refinement](rank-four-further-agent10.md), with their current review caveats. Independent review and external priority remain open. No original-question count or unrestricted singleton minimum changes.

At T=56,H=16 the Gram argument still gives at least eight singular components and modular rank<=29 (if no size-four block, all eight have size>=7 and modular rank>=4). However larger modular-rank components are not ruled out by the small census; this is a genuine residual, not an arithmetic closure. The H15 and H14 lanes have the no-five-match property but not the same nonpositive Gram matrix without another argument.
