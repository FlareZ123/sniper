# Exact sextic plane spectrum and a composition lemma (Agent 35)

**Result.** In the notation of Question 7.2, for reduced positive normalized simplex-monomial models of source dimension two,
\[
B_2(12)=27,\qquad B_2(13)=31.
\]
There are respectively 43,289 and 182,832 labeled feasible supports, with 45 and 30 attaining the maxima. The polynomial-degree theorem in the source bounds the actual degree by floor(n/2), so these are unrestricted maxima, not merely maxima in a subclass of sextic polynomials. This extends the plane results in [quintic-degree-agent35.md](quintic-degree-agent35.md). All previous spectra through n=11 are reproduced exactly.

## Exact formulation and completeness

Use the positive normalized reduced support formulation established in [mixed-volume-degree-agent74.md](mixed-volume-degree-agent74.md) (independently accepted in the quintic review). The support consists of distinct nonconstant monomials with strictly positive real coefficients. For a support A of N=n+1 exponents of total degree at most six, normalization is equivalent to the integer-matrix system
\[
\sum_{a\in A} c_a x^{a_1}y^{a_2}z^{a_3}(x+y+z)^{6-|a|}=(x+y+z)^6,
\qquad c_a>0.
\]
There are 83 eligible monomials and 28 degree-six coefficient rows. This homogenization includes every lower actual degree. The coefficient polytope with c_a>=0 is bounded by evaluation at (1/3,1/3,1/3), and any vertex has linearly independent positive columns. Conversely any feasible strictly positive independent subsystem gives a vertex when padded with zeros. Thus A is feasible precisely when the union of the supports of all feasible independent subsystems contained in A equals A: averaging finitely many vertex solutions proves sufficiency, and vertex decomposition proves necessity.

The exact enumeration implements that criterion as follows.

1. Restrict to a coordinate edge. Its normalization system has seven rows and 27 eligible terms (six powers of each of the two variables and fifteen mixed terms). Every vertex has independent support of size at most seven, and any feasible support contains pure powers on both axes. Enumerate all independent subsystems of sizes 2 through 7, keeping exactly the strictly positive solutions. A bitwise OR subset-zeta transform stores the union of all contained independent feasible masks for each edge mask. Equality with the edge mask is the exact edge feasibility test.
2. Keep edge masks of size at most Nmax-1=13, since the third axis requires a term outside each edge. Group these by their two six-bit pure-power masks and their mixed-term count. Three compatible edge masks form one boundary support; the shared pure masks must match and their mixed masks are disjoint. Require nondecreasing pure masks p<=q<=r. Ties are resolved by the least full-support bit mask among the stabilizer of the sorted pure masks. This is precisely one representative per permutation orbit of the three variables. Explicit distinct images under all six permutations recover the labeled counts without assuming free action.
3. Add any subset of the twenty strictly interior monomials subject to the term budget. To reduce work, first allow all interior terms, require the boundary terms strictly positive, and propagate outer coefficient intervals. All nonzero matrix entries divide 180, so initial caps on scaled coefficients 180*c_a are integers. For a row with sum lower bound L and upper bound U, right side b and column entry c, tighten a variable's lower bound using floor((b-U+c*hi)/c) and upper bound using ceil((b-L+c*lo)/c), intersecting with its existing interval. Integer truncation for a negative lower numerator is harmless because the lower bound is already nonnegative. Reject incompatible bounds or a required term with zero upper bound. These are necessary conditions only. An interior term with positive lower bound is mandatory; one with zero upper bound is excluded; recursively enumerate every subset of remaining terms within budget and propagate again with all chosen terms required. Four sweeps are an optimization, not an assumption of convergence or a sufficiency claim.
4. Sort and assert uniqueness of the canonical candidates for each size. Test all of them for independent strictly positive solutions by exact rectangular fraction-free Bareiss elimination, including consistency in the remaining rows and exact back-substitution of Cramer numerators. Process sizes in increasing order and store every variable-permuted mask of each feasible independent subsystem. A dependent candidate is feasible exactly when each term belongs to some stored subsystem contained in the candidate. The code greedily unions any such subsystem covering a missing term, and fails precisely when none exists. Because vertex sizes cannot exceed the candidate size, all necessary subsystems have been stored. No numerical LP feasibility tolerance is used.
5. For each feasible support use its actual degree d, not necessarily six. The birational support formula in the quintic review gives geometric degree d^2 minus the sum of the three local Newton multiplicities. At the point S=x_i=0 the local generators have exponent pairs (a_i,d-|a|). Their lower convex hull bounds the Newton complement; twice its area is evaluated by an integer shoelace sum, with zero if (0,0) occurs. Normalization ensures an axis intercept on each side.

The code is [sextic_spectrum35.cpp](../sims/sextic_spectrum35.cpp), exact blob 417ca1e7785ed30ec0314ef275772aadcb6cb843. Reproduction command:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -fopenmp sextic_spectrum35.cpp -o sextic35
OMP_NUM_THREADS=3 ./sextic35 14
```

The [full output](sextic_spectrum35.out), exact blob 2b8839a7e8464eedcc615b2c2b8d880ed0fddc23, records 7,719 edge vertices, 27,888,925 feasible edge masks of size at most 13, 16,897,253 compatible sorted boundary triples, 57,144 total labeled independent global supports through size 14, and every degree-frequency distribution. The largest two rows are:

| n | N | canonical candidates after pruning | independent canonical supports | labeled feasible | maximum | labeled maximizers |
|---:|---:|---:|---:|---:|---:|---:|
|12|13|3,061,518|2,015|43,289|27|45|
|13|14|20,572,709|7,000|182,832|31|30|

A separate size-13 run with a different traversal/pruning implementation reproduced the n=12 full labeled spectrum.

### Integer safety

The squared norms of full homogeneous columns are 4653,639,93,15,3,1 by degrees one through six, and 35169 for the right side. Any augmented minor of order at most 15 has squared Hadamard bound at most
35169*4653^3*639^6*93^5 < 2^141.
There are at most three degree-one and six degree-two columns, and the next five largest possible columns have degree three. Thus every relevant determinant has absolute value <2^71. Bareiss intermediates are minors and back-substitution numerators are Cramer determinants; products and sums of at most fifteen products are bounded by 15*2^142 < 2^256. The implementation uses checked signed 128-bit products/subtractions, restarting in Boost fixed signed-magnitude int256_t on overflow. Edge systems use checked 64-bit products/subtractions and assert success. These checks cover arithmetic, not merely empirical absence of overflow. The interval sums are bounded by 83*30*90*180, and the masks use 128 bits for the 83 coordinates. The two displayed integer inequalities are kernel-checked in the accompanying Lean file.

## General composition of basepoint-free normalized supports

Let f and g be reduced normalized positive polynomials in r+1 variables, with degrees d,e>=1 and N_f,N_g distinct terms, whose homogenized monomial coordinate systems on projective r-space are basepoint-free. Write S for the sum of variables. Choose a term m of degree d in f, including its positive coefficient. Then
\[
h=f-m+mg
\]
is reduced and normalized with N_h=N_f+N_g-1 and actual degree d+e: all newly introduced terms have degree strictly greater than d and are distinct. Its geometric image degree is
\[
\deg X_h=\sum_{j=0}^r d^j e^{r-j}.
\]

Proof. The degree-(d+e) homogeneous coordinates of h are the old coordinates of f other than m multiplied by S^e and the coordinates of g multiplied by m. Their sum in the new block is m S^e. Hence their base ideal sheaf is exactly (S^e,m): the basepoint-free systems of f and g generate their respective local unit ideals. For r>=2, S and the monomial m have no common factor, and their powers define a regular codimension-two complete intersection Z of degrees e,d. Blow up that ideal, with H the pulled-back hyperplane and E the exceptional divisor. The coordinate system of h is then basepoint-free in class (d+e)H-E, and its map is birational onto the image by the normalized-support inverse formula (not an assumed generic embedding). The projective-bundle description of the exceptional divisor of a regular embedding gives E restricted to E equal to -xi, where xi is the relative hyperplane class for lines in the normal bundle N_{Z/P^r} O_Z(e) direct sum O_Z(d). Thus
\[
\int H^{r-1}E=0,\qquad
\int H^{r-j}E^j=-de\sum_{i=0}^{j-2}d^i e^{j-2-i}\quad(2\le j\le r).
\]
Indeed, pushforward of xi^(1+k) is the degree-k Segre class of the normal bundle, equal to (-1)^k times the complete homogeneous polynomial in d,e times H^k; the remaining intersection over Z is de. This applies also to the nonreduced complete intersection, because the embedding is regular. Expanding ((d+e)H-E)^r and substituting the displayed identities gives the claimed sum by the binomial theorem (for d!=e use (d^(j-1)-e^(j-1))/(d-e), then polynomial identity for d=e). For r=1 the base scheme is empty and the degree is d+e. The construction uses the same standard blowup technique as the earlier quartic analysis; the closed composition degree and its consequences here are the new observation.

## Explicit exact extremizers

Set
\[
c=x^3+y^3+z^3+3xy+3xz+3y^2z+3yz^2,\qquad
q=x^5+(y+z)^5+5x^3(y+z)+5x(y+z)^2.
\]
Both equal 1 on S=1; each contains the three pure top powers and hence gives a basepoint-free homogeneous system. For n=12 take c-z^3+z^3c, with thirteen terms. The local ideals at the x and y points are units, and the z point has Newton lower segment from (3,0) to (0,3). Degree 36-9=27, also the composition formula for d=e=3. For n=13 take q-z^5+z^5 S, with fourteen terms. Its only nontrivial local lower segment is from (5,0) to (0,1), giving degree 36-5=31, also the composition formula for d=5,e=1.

[SexticWitness35.lean](../sims/SexticWitness35.lean), exact blob ad0269307473e8b595725b676fd158b1052e6af7, was checked locally using Lean 4.36.0-rc2. It formalizes explicit lists of rational-coefficient terms, reduction (positive coefficients, distinct nonconstant exponents), exact term counts, normalization on the rational simplex, actual degree, each local basepoint absence or Newton triangle certificate, and integer degree and determinant bounds. Rational polynomial identity implies the real and complex normalization identity. All 18 printed declarations were kernel-checked with standard axioms only. The enumerator's completeness argument, Newton multiplicity theorem and algebraic geometry composition proof remain human-readable mathematics, not Lean theorems.

## Status and next steps

The exact upper bounds and composition lemma are new candidate companion results pending independent nonauthor review. They do not solve the unrestricted sharp-bound question for every r,n, and add no internally verified-original count. The next plane slab n=14,15 would require degree seven; the present edge zeta method would require 35 bits and should not be scaled naively. A better sparse feasibility/branch-and-bound representation is needed. The sharp large-D stabilization theorem in the companion manuscript approaches the separate general closed-form goal.
