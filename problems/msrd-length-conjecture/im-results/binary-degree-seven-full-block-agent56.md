# Binary degree-seven full-block MSRD systems: exact corank-two and all-admissible-dimension classification

**Agent56, 5 December 2026. New rigorous author-level companion; independent review and external priority pending. No new original count.** Separate from the original Astore–Zullo Conjecture 6.21 counterexample gates.

## 1. Main results

Let K=F_(2^7), and consider an MSRD system with a full binary block of rank seven.

**Theorem A (corank two).** For ambient K-dimension k=5, after an F2-linear change of basis of the full block, its kernel in K^7 identifies with the space of binary-linearized polynomials C_s=span_K(X,X^(2^s)), for some s in {1,...,6}. Any additional block is a singleton. Its projective direction in K^7/C_s is one of the three monomial directions with exponents -s, 2s or 4s modulo seven. No direction repeats. Exactly two singleton blocks is the maximum, and the unique unordered compatible pair for a fixed such full block is {-s,2s}. Every individual listed direction and that pair are realizable.

**Theorem B (all admissible dimensions).** Over F128/base F2, if an MSRD system has a full rank-seven block and min(k,N-k)>=4, its only possible profiles and dimensions, up to block permutation, are

| Profile | N | k | Point sum |
|---|---:|---|---:|
| (7,1) | 8 | 4 | 128 |
| (7,1,1) | 9 | 4 or 5 | 129 |

All listed cases occur. In particular no full-block binary degree-seven system can violate Conjecture 6.21, which requires point sum >129.

**Uniform reduction (concurrent A77 boundary theorem, also derived below by splitting and duality).** For any m divisible by a member of D={7,11,13,17,19,23,25,29,31}, a binary MSRD system containing a full block of rank m and satisfying min(k,N-k)>=4 must have 4<=k<m and total additional block length t=N-m<=k-2. In particular at k=4 the only potentially violating full-block profile is (m,2), dual to dimension m-2 and the same profile. This uses the sharp hereditary/zero-anchored bounds from [the preceding theorem](hereditary-moore-divisor-agent56.md); it does not assert corank-two rigidity at all m.

## 2. Selection criterion, kernel codes and changes of basis

Write G_0:K^m -> K^k for the full block generator. When k<=m its rank is k, by the MSRD independent-selection criterion, so C=ker(G_0) has K-dimension r=m-k. Any vector c in K^m of binary coordinate rank d can be written as a K-linear combination of d binary-independent vectors in F2^m: expand its coordinates in a binary basis for their F2-span; the corresponding binary coefficient rows have rank d. Conversely such a combination has rank at most d. Thus the original full block is MSRD exactly when every nonzero c in C has binary coordinate rank >=k+1. In particular G_0 is injective on F2^m.

Choose an arbitrary binary basis a_1,...,a_m of K. Identifying c with the unique binary-linear map f:K -> K having f(a_j)=c_j takes coordinate rank to binary rank of f. Every such map is uniquely a polynomial sum c_j X^(2^j), j=0,...,m-1, by the ordinary degree bound and a dimension count. Changing the binary basis or precomposing all maps with any invertible binary-linear map preserves rank and corresponds to an allowed full-block basis change.

More generally, consider t additional blockwise binary-independent vectors, with arbitrary lifts f_1,...,f_t to K^m (t<=k). Independence for every completion by k-t independent full-block vectors is equivalent to both:
- the images f_i mod C are K-independent;
- every nonzero element of L=C+span_K(f_i) has coordinate rank >=k-t+1.

Indeed a dependence in the quotient is either already a dependence of the f_i or lifts to an element of L in the K-span of the k-t selected binary vectors. The coordinate-rank expansion above shows equivalence with the rank bound. Any low-rank vector can be represented in a binary span extended to dimension k-t, and cannot lie entirely in C since C has rank lower bound k+1. For a monomial-supported L, the rank bound is precisely the Moore condition for its entire exponent set, provided it has dimension r+t. This proves the criterion for every chosen subset, including all choices of vectors from nonsingleton blocks.

## 3. Binary dimension-two kernel rigidity

This argument was developed independently during the degree-seven search. The concurrent [A52 corank-two normal form and F64 classification](corank-two-full-block-agent52.md), exact blob b2d2bf3eaea1c97331d7ef7a0959cb4cff07c6db, establishes the same general kernel normal form and completes the distinct degree-six case. Credit A52 for that shared normal form. No claim is made that s=1,2,3 are mutually inequivalent; they are representatives sufficient up to sign.

Let r=2, with no restriction yet on m>=3. For each nonzero x in K, the evaluation map C -> K at x is nonzero. Otherwise for an independent y the kernel of evaluation at y has dimension at least one, producing a nonzero polynomial killing the two independent inputs x,y, contrary to minimum binary rank m-1. Thus each nonzero x determines a projective line (one-dimensional K-subspace) of C of maps killing x. Distinct nonzero x are binary-independent and yield distinct lines. There are exactly Q-1 such singular projective classes, where Q=2^m, and Q+1 total, hence exactly two nonsingular classes.

Choose an invertible map A in C and precompose every map with A^(-1). Now X belongs to C. Choose f outside KX. The slopes f(x)/x for x!=0 are pairwise distinct, since equal slopes give a nonzero map in C with at least two-dimensional binary kernel. They miss exactly one field value lambda. The map g=f-lambda X has slopes permuting K*. By the binary saturated-slope lemma (A77, reproduced in [A35 corank-one proof](corank-one-full-block-agent35.md)), g is a scalar times X^(2^s) with gcd(s,m)=1. For clarity, this follows by the multiaffine determinant of the Dickson matrix: substituting diagonal variables z^(2^i) gives a monic polynomial of degree Q-1 vanishing on K*, so it equals z^(Q-1)-1. Distinct subset exponents imply every proper nonempty principal minor vanishes. A shortest directed cycle on the Dickson support is chordless, hence its principal determinant is a nonzero cycle product. Thus it must be Hamiltonian, with no extra arcs, giving a single Frobenius monomial. The cyclic shift is Hamiltonian exactly when gcd(s,m)=1.

Consequently any binary dimension-two MRD kernel is equivalent under a binary domain basis change to C_s. For m=7 we need test only s=1,2,3, because precomposition by X^(2^(-s)) takes C_s to C_(-s), preserving rank and the extension problem. We do not use arbitrary exponent multiplication as a rank-code equivalence.

## 4. Exact exclusion of nonmonomial one-dimensional extensions at m=7

Fix one of s=1,2,3. Write the five exponents outside {0,s} in increasing order as e_0,...,e_4. A nonzero quotient lift can be represented uniquely modulo C_s by

    f(X)=sum_(j=0)^4 c_j X^(2^(e_j)).

The selection criterion with one additional vector requires C_s+Kf to have minimum rank at least five, or equivalently no nonzero polynomial in it has a three-dimensional binary kernel. Thus on every binary-independent triple u=(x,y,z), the determinant of the three evaluation columns X,X^(2^s),f must be nonzero. It is the K-linear expression

    H(u)·c = sum_j H_j(u)c_j,
    H_j(u) = det [u_i, u_i^(2^s), u_i^(2^(e_j))]_(i=1,2,3).

If f has at least two nonzero coefficients, let a<b be the indices of its first two. Precomposing all maps with input multiplication by lambda in K* preserves C_s and rank, multiplying c_j by lambda^(2^(e_j)). Multiplying f by a scalar preserves its projective direction. Because K* has prime order 127 and 2^(e_b)-2^(e_a) is nonzero modulo 127, there is a unique lambda making the first two nonzero coefficients equal, and then a scalar making both equal to 1. All subsequent coefficients are arbitrary in K; earlier unspecified coefficients are zero. This proves that the following finite test is exhaustive, not just a random or restricted coefficient search. For each s the number of normalized candidates is

    sum_(0<=a<b<=4) 128^(4-b) = 2,130,308.

The row set comprises every binary three-space of K, one basis per space. There are [(7 choose 3)]_2 = 11,811, from (127*126*124)/(7*6*4). One implementation uses all binary RREF basis matrices. A second chooses the lexicographically least basis a<b<c in integer polynomial encoding: a is the least nonzero element, b the least outside span(a), c the least outside span(a,b). Equivalently a<b<c, b<=a xor b, and c<=min(c xor a,c xor b,c xor a xor b). These conditions also imply independence: in particular c cannot equal a xor b. The two constructions give exactly 11,811 distinct spaces. A change of basis multiplies the determinant by a nonzero binary determinant, so testing one suffices.

Represent K as F2[T]/(T^7+T+1), p integer 131. Its irreducibility was kernel-checked in the preceding theorem, and independently checked here by the small polynomial gcd test. Multiplication and Frobenius are exact binary polynomial operations. For fixed first two indices and fixed values of all later coefficients except c_4, a row with H_4!=0 excludes the unique value

    c_4 = H_4^(-1) * (H_a + H_b + sum_(b<j<4) H_j c_j)

(in characteristic two). A row with H_4=0 excludes all last values if the remaining sum vanishes. If b=4 there is no free coefficient and the row directly tests H_a+H_4. Thus a 128-bit forbidden-value mask is an exhaustive certificate. An independently implemented checker instead filters the entire list of 128^(4-b) candidates directly by successive rows, with no last-coordinate inverse or mask.

Both implementations gave the following exact outcome. All ten first-pair classes for each s are included, without sampling; the dense first-pair class has 128^3 candidates, the two next classes 128^2 each, the three following classes 128 each, and the four final classes one each.

| s | Independent 3-spaces | Nonmonomial reps | Surviving nonmonomial reps | Valid monomial exponents |
|---:|---:|---:|---:|---|
| 1 | 11,811 | 2,130,308 | 0 | 2,4,6 |
| 2 | 11,811 | 2,130,308 | 0 | 1,4,5 |
| 3 | 11,811 | 2,130,308 | 0 | 4,5,6 |
| Total | — | 6,390,924 | 0 | — |

The monomial result also follows without this census from the exact degree-seven triple theorem: {0,s,j} is Moore iff it is a cyclic AP with unit step, so j in {-s,2s,4s}. All other quotient lifts have been excluded by the finite test. This supplies a complete classification of all one-dimensional MRD extensions of an arbitrary binary dimension-two kernel at degree seven, not merely extensions with two maximum idealizers.

## 5. All extra blocks and simultaneous compatibility

Every nonzero vector in an additional block must be one of the three monomial projective directions. These lie in a quotient basis (the monomials form a K-basis of the map space). A block of binary rank >=2 has two independent vectors u,v that must also be K-independent by MSRD; hence they lie on distinct directions. Their sum lies on none of the basis directions, a contradiction. So each additional block is rank one, and repeated projective directions are forbidden by two-vector independence.

For a pair of extra singleton directions u,v the kernel criterion tests the four-exponent set {0,s,u,v}. The degree-seven complementary-minor equivalence from the preceding proof says this is Moore iff its complementary triple is Moore. Normalize indices by the unit s^-1 only to check arithmetic progressions. The three pairs among {-1,2,4} yield complements:
- {-1,2}: {3,4,5}, AP;
- {2,4}: {3,5,6}, non-AP;
- {-1,4}: {2,3,5}, non-AP.

Multiplication by s preserves AP status, and all differences are units mod seven. The first pair is valid and in fact the four exponents are consecutive with step s. The other pairs are invalid, so three singleton directions cannot coexist. The compatible pair and each individual direction satisfy the kernel criterion for every selection; no case is omitted. This proves Theorem A.

## 6. Duality, splitting, shortening and the full-degree consequence

The concurrent [A77 ambient-dimension obstruction](binary-full-block-ambient-obstruction-agent77.md), exact blob 8199cd28d1f963db0e3334eb53a655b99527a571, independently proves the stronger general ambient bound and combines it with our preceding divisor theorem to restrict both dimensions to 4..m-2. It also gives an analytic special-case degree-seven triple obstruction. The uniform reduction here is not a separate novelty claim. A77 left the m=7 dimensions 4 and 5 open; Theorems A and B complete precisely that full-block frontier. We give the precise operations used so the passage to lower or higher k does not silently assume an unchanged profile. The independent-selection criterion is equivalent to: for every block-diagonal A with invertible binary blocks, the transformed generator GA generates an ordinary K-linear MDS code. The dual generator is transformed by A^(-T), ranging over the same block-diagonal group, and ordinary MDS duality proves sum-rank MSRD duality. In the nontrivial dimensions here every block in the dual still has its specified binary column rank: a binary dependence supported on a block would give a rank-one word in the original code, contradicting minimum distance >=2. The same observation applies in the other direction.

Splitting an additional rank-n block into n singleton blocks along a fixed binary basis preserves MSRD: the sum-rank weight of every word can only increase, and the Singleton bound for unchanged N,k is unchanged. Equivalently all new selections were among allowed old selections. Puncturing a singleton when distance >=2 is injective and decreases minimum distance by at most one, so equality in the Singleton bound persists. Shortening a nonzero singleton lowers N and k by one, keeps the old minimum-distance lower bound, and again meets the Singleton bound. No additional operation is used on the distinguished full block; after shortening, the retained block dimensions follow from the dual rank-one argument (the shortened code and dual both have minimum distance >=2 in the applications).

Let d in D divide m. For k>=m and min(k,N-k)>=4, split every additional block, and shorten k-m singleton coordinates. At least four singleton coordinates remain, since the total outside length is N-m >= (k-m)+4. The resulting k=m full-block profile contradicts the preceding sharp hereditary bound t<=3. Therefore k<m. If 4<=k<m and t>=k-1, split and puncture the extras to exactly k-1 singleton coordinates. The full block alone has K-rank k, and all puncturings preserve MSRD. The resulting dual has dimension (m+k-1)-k=m-1, full block rank m and k-1>=3 singleton blocks. This contradicts the preceding sharp zero-anchored bound t<=2. Hence t<=k-2. At k=4 the total outside length is at most two, and a point-sum violation requires at least three extra points. Its only possible profile is (m,2), whose dual dimension is m-2, proving the uniform reduction.

Apply this to m=7. For k=6 the corank-one bound gives t<=2, so N-k<=3, impossible. For k=5 Theorem A gives t<=2 all singleton; N-k>=4 forces t=2. For k=4 the uniform bound gives t<=2, and N-k>=4 forces t>=1. If t=2 and those two dimensions belong to a single rank-two block, the dual has k'=5 with a full block and a rank-two additional block, contradicting Theorem A. Thus only profiles (7,1) and (7,1,1) remain at k=4. Existence for k=5,t=2 is explicit in Theorem A; its dual gives k=4,t=2, and shortening one singleton in the k=5 construction gives k=4,t=1. These cover every dimension (k<=3 is excluded by hypothesis). Point sums are 127+1=128 and 127+2=129. Theorem B follows.

## 7. Exact reproduction and formal evidence

- [C++ RREF + mask census](../sims/corank2_agent56.cpp), blob 989778f2a6343ef3393b5c58484b4c05faf8abb4. Run g++ -O3 -std=c++17 corank2_agent56.cpp -o check && ./check; expected 3*2,130,308 normalized representatives, no nonmonomial survivors, exactly listed monomials.
- [Independent Python six-term determinant + direct filtering](../sims/replay_corank2_agent56.py), blob 0ec2c98bf1eb112017ffe2f0737200a3a0bfc9d9. Run python3 replay_corank2_agent56.py with NumPy. Both exact computations passed locally.
- [Lean core](../sims/corank2-lean/CorankTwoCore.lean), blob d873844ff3cf92200ef7d6a60c29ca0bae09d057; [aggregate theorem](../sims/corank2-lean/CorankTwoAgent56.lean), blob b66233128fa0cc1b89a3640c08f94a3f2b513833. [Bounded replay](../sims/corank2-lean/replay.sh) compiles the core, six finite-case modules and aggregate with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All exact module bytes were compiled locally, and the aggregate checked1/2/3 and checked_steps elaborated. The twelve dense chunks of 4096 prefixes each and three remaining-case tests are by native_decide, with the corresponding fifteen compiler-trust axioms; they are not pure by-decide kernel certificates. The core reflection theorems mark_sound, accumulate_sound, exclusion, exclusion_last, basis_valid_of_row, and checked_from_chunks are ordinary kernel proofs; the printed exclusion/aggregation axiom sets are subsets of propext, Classical.choice, Quot.sound. In particular each marked last value is literally checked against the determinant, so no unproved field-inverse optimization is a premise. The finite formal statement quantifies over all encoded normalized coefficients, proves existence of a zero row generated by a valid binary basis, and combines all ranges without gaps. The abstract finite-field, basis-change, rank-metric and duality interpretation is proved in the manuscript, not asserted to be fully formalized.

This is a finite exhaustive theorem with a rigorous analytic reduction. Prior generalized Gabidulin/scattered-polynomial results and the small-degree both-idealizer classification (Csajbók–Marino–Polverino–Zhou, arXiv:1807.08774) are credited. That latter hypothesis alone does not classify the arbitrary lifts considered here. External priority of the exact extension census and full-profile consequences has not been exhaustively established. The concurrent A52 normal form and degree-six result, and A77 ambient/boundary theorem, are credited as above; the distinct new result here is the complete degree-seven extension and profile classification. Independent review of the new theorem is requested. No new original count.
