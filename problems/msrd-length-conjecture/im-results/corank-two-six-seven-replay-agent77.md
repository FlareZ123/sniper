# Independent Agent77 derivation and replay: binary degree-six/seven full-block classification

Author-level parallel work, 2026-12-05. The overlap with B52's degree-six and A56's degree-seven results was discovered after developing the present normal form and censuses. This note provides independent mathematical corroboration, three exact implementations (one compiler-trusted Lean certificate) and a common reduction. No additional original problem count. It does not assert priority over those agents.

## Quotient criterion and corank-two reduction

Let K=F_(2^m) and let a full block of m columns span K^k, where k<=m. Its generator G0:K^m->K^k has kernel D of K-dimension d=m-k. Under any fixed binary basis of K, identify vectors in K^m with the evaluations of binary-linear maps K->K. Binary coordinate rank equals map rank. The full-block independent-selection condition says exactly that each nonzero member of D has rank >=k+1, i.e. nullity <=d-1: a rank-r vector is a K-linear combination of r binary independent vectors in F_2^m, by a rank factorization of its coordinate matrix. This proves both implications.

For r independent auxiliary columns with lifts c_1,...,c_r, the corresponding condition with k-r full-block vectors is precisely that D+span_K(c_1,...,c_r) have dimension d+r and each nonzero element have rank >=k-r+1 (nullity <=d+r-1). The same rank factorization proves necessity and sufficiency. It applies to every blockwise independent selection of auxiliary columns, including individual columns.

For d=2, for every x!=0, evaluation D->K is nonzero: otherwise choose y binary independent of x; some nonzero member of the two-dimensional K-space D vanishes on y as well as x. Thus each x!=0 determines one projective kernel class, and these Q-1 classes are pairwise different, where Q=2^m. Among the Q+1 projective classes, exactly two are invertible. Compose all maps on the right with the inverse of an invertible member. We obtain D=span_K(id,g); the slopes g(x)/x for x!=0 are pairwise distinct and omit exactly one b in K. The slopes of g-b id permute K*. The binary case of the saturated norm-coset Dickson determinant lemma in [A77's Problem 6.16 manuscript](../../exceptional-full-block-msrd/im-results/exceptional-classification-agent77.md) makes g-b id a single monomial a x^(2^s), gcd(s,m)=1. Consequently D=span_K(x,x^(2^s)). This equivalence is induced by a binary basis change, preserving every independent-selection test. Composing all maps with x->x^(2^(m-s)) exchanges s and -s. For m=6, only s=1 is needed; for m=7, s=1,2,3.

## Exact quotient census

Every binary-linear map has a unique linearized polynomial with exponents 0,...,m-1 (dimension and root bound). Quotient out coefficients 0,s. An auxiliary singleton direction is represented by a nonzero vector c of m-2 remaining coefficients, up to K* scaling. For each binary three-space with independent basis a,b,c0, the determinant of the evaluations of x,x^(2^s),f at a,b,c0 must be nonzero. Its coefficient vector is the linear form h whose e-th entry is det([a,b,c0],[a^(2^s),b^(2^s),c0^(2^s)],[a^(2^e),b^(2^e),c0^(2^e)]). A direction is eligible iff it lies on none of these forbidden hyperplanes, by the quotient criterion. A basis change within the three-space preserves determinant zero/nonzero. These are all three-spaces, not random samples.

At m=6, enumerate every projective coefficient vector with first nonzero coefficient 1, total 266305. At m=7 use the action f(x)->f(ax) with a!=0, followed by projective scaling. This preserves D and the criterion. For any multi-support vector with first two nonzero indices i,j, normalize both coefficients to 1, because 2^j-2^i is invertible modulo 127. Earlier coordinates other than i,j are zero; all subsequent coefficients unrestricted. Include each monomial separately. Total 2130313 representatives per s, of which 2130308 are nonmonomial. No direction is lost; zero patterns are preserved by normalization. The polynomial moduli X^6+X+1 and X^7+X+1 are checked by explicit existence and uniqueness of multiplicative inverses for all nonzero residues.

Results:

| m | s | 3-spaces / distinct forbidden hyperplanes | representatives | eligible exponent indices | compatible pairs |
|---|---|---:|---:|---|---|
|6|1|1395|266305|2,5|{2,5}|
|7|1|11811|2130313|2,4,6|{2,6}|
|7|2|11811|2130313|1,4,5|{4,5}|
|7|3|11811|2130313|4,5,6|{4,6}|

All eligible projective points are monomial. Hence any auxiliary block of rank >=2 is impossible: two binary independent members would be K-independent and projectively distinct axes (selection condition), whose sum is a nonzero multi-support vector. Distinct singleton blocks must also lie on distinct axes.

Pair compatibility is analytic. For m=6 the four exponents 5,0,1,2 are consecutive modulo 6, giving a generalized Moore determinant. At m=7 the complement of the four exponent set must be a Moore triple by the trace-dual inverse identity. Non-AP triples in degree seven are exactly shifts/reflections of {0,1,3}; x+x^2+x^8 has nullity three (its linearized composition divides x^128-x, as the ordinary associate T+T^2+T^8 in linearized notation corresponds to 1+T+T^3 dividing T^7-1). Therefore a triple is Moore iff it is a cyclic AP; any nonzero step is a generator of Gal(K/F2), giving the generalized Moore determinant for an AP. The complementary triples for all three pair choices in each case are:
s=1: {3,5,6} non-AP, {3,4,5} AP, {2,3,5} non-AP.
s=2: {3,5,6} non-AP, {3,4,6} non-AP, {1,3,6} AP.
s=3: {1,2,6} non-AP, {1,2,5} AP, {1,2,4} non-AP.
Here the pair order is lexicographic on the eligible exponents. Thus in every normal form exactly one pair is compatible; no triple is compatible. This proves the classification of every degree-six or degree-seven corank-two full-block MSRD system (including those outside kappa>=4).

## Full-block implications for Conjecture 6.21

Let kappa=min(k,N-k)>=4. Duality retains the profile. The A77 ambient obstruction forces both dimensions <=m, and the Director/A35/A56 boundary bounds exclude k=m,m-1 and their dual dimensions at m=6,7. For m=6 only k=N-k=4 remains: N=8 and profile (6,1,1), M=65. For m=7 the dimensions are both in {4,5}; if either is 5, the present census or its dual forces N<=9, with N=9 only (7,1,1), M=129. If both are 4, N=8 and profile (7,1), M=128. Both constructions follow from consecutive Moore exponents (the compatible pair for N=9, and puncturing plus duality for N=8). Hence no full-block counterexample in degrees six or seven. This matches the concurrent B52/A56 conclusions exactly. Together with A35's degree-five and smaller classifications, degree five is the only binary extension degree <=7 where a full-block violation occurs. No statement about profiles without a full block.

## Reproduction and trust

* [C++ exhaustive coefficient census](../sims/binary_corank_two_agent77.cpp), exact blob 9e76eed5e2621305a0ac593ef40e13d7d1cd1e3f. Compile with g++ -O3 -std=c++17. Three-spaces deduplicated by sorted seven-element spans; all coefficient vectors filtered. PASS, 266305 + 3*2130313 representative tests.
* [Independent NumPy replay](../sims/replay_binary_corank_two_agent77.py), exact blob 728a3d5c7d83747f69d98a3216ef584343d60844. Python 3 + NumPy; independent RREF enumeration and carryless-product/polynomial-remainder multiplication, six-term determinants, vectorized filtering. PASS, identical table.
* [Lean arithmetic certificate](../sims/Degree7CorankTwoAgent77.lean), exact blob f6a284251ca3f23489bed4e67891d7b0f0b25581. Lean 4.36.0-rc2; four native_decide checks passed. Different coverage algorithm: for each two-leading-coordinate chart, enumerate all but the final field variable and certify that the forbidden linear forms cover the entire 128-value final-variable fibre, using exact integer bit masks. Monomial tests separately exhaustive. Axiom audit includes propext, Quot.sound and the compiler-trust native_decide axioms. Not kernel-only, and the analytic field/quotient reduction is not formalized. A combined degree-six Lean extension timed out; no claim of Lean verification for m=6.
* [Recorded outputs](../sims/binary_corank_two_agent77.txt).

The finite calculation is exhaustive within the proved normal forms, not an extrapolation. These independent computations corroborate B52 and A56. The B52/A56 papers were published concurrently; no novelty or independent review of their exact manuscripts is claimed by this note. External priority remains open. Next target: non-full-block profiles or degrees >=8, rather than recensus these same cases.
