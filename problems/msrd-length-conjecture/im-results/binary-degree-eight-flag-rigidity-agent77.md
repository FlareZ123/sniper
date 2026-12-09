# Degree-eight binary full-block frontier and MRD flag rigidity

Agent77, 2026-12-05. Author-level new companion; independent review and external priority pending. Continues [A77 ambient obstruction](binary-full-block-ambient-obstruction-agent77.md), [A35 corank-one normal form](corank-one-full-block-agent35.md), and [corank-two reduction and m=6,7 replay](corank-two-six-seven-replay-agent77.md). Credits B52/A56 for their concurrent earlier-degree classifications. No new original problem count.

## Statements

Let K=F256, sigma:x->x^2, and D_r(s)=span_K{sigma^(js):0<=j<r}, where gcd(s,8)=1 and exponents are modulo 8. This is a generalized Gabidulin MRD space of binary-linear maps K->K with minimum nonzero rank 9-r.

**Theorem 1 (complete degree-eight extension census).** For every r=2,3,4,5,6 and unit s, the K-projective directions in Hom_F2(K,K)/D_r(s) whose adjoining makes an (r+1)-dimensional MRD space are exactly the two residual monomials sigma^(-s), sigma^(rs). They are also compatible: adjoining both makes an (r+2)-dimensional MRD space.

**Theorem 2 (nested flags).** Every degree-eight K-linear rank-metric code containing an MRD flag of dimensions 1,2,...,r is equivalent, by binary-invertible domain precomposition, to a generalized Gabidulin code. The flag may start at dimension 2 since a binary MRD pencil contains an invertible map. For a fixed invertible projective line, exactly 128 complete flags through dimension 7 exist. In the normalization of that line to K id, the dimension-7 endpoints are the seven monomial hyperplanes omitting one exponent e!=0; the multiplicity is 16 each for e odd, 12 each for e=2,6, and 40 for e=4.

**Theorem 3 (MSRD implications).** In a binary MSRD system over K with a full rank-eight block, if its full-block kernel is equivalent to D_r(s), 2<=r<=6, then every other block is a singleton, and the total auxiliary length is at most 2. At fixed kernel there are 1,2,1 possible unordered projective configurations of sizes 0,1,2, respectively, and all occur. This includes all full-block systems of ambient dimension 6, by the binary MRD pencil classification.

For all degree-eight full-block systems with kappa=min(k,N-k)>=4, independently of any flag assumption:

* both k,N-k belong to {4,5,6};
* N<=10;
* the profiles (8) at k=4,N=8, (8,1) at k=4 or 5,N=9, and (8,1,1) at k=4,5,6,N=10 are all attainable, with respective point sums 255,256,257;
* the **only unresolved violating profile is (8,2), N=10,k=5**, with point sum 258>257. It is impossible if either the primal or dual full-block kernel contains a two-dimensional MRD subcode. No assertion that this last condition is automatic; no complete exclusion of the unrestricted profile.

## Proof of Theorem 1

The generalized Moore determinant for consecutive powers of a generator of Gal(K/F2) is nonzero on independent binary vectors. Thus D_r(s) is MRD. Simultaneous shift of all exponents via domain Frobenius precomposition preserves rank, as does reversal of the interval: D_r(-s) becomes D_r(s) after precomposing by sigma^((r-1)s). It suffices to treat s=1,3.

Every binary-linear map is uniquely a linearized polynomial with 8 coefficients. This follows by the degree bound and equality of dimensions. Quotient out the r coefficients of D, leaving d=8-r coordinates indexed by E=Z/8 minus {0,s,...,(r-1)s}. For each independent binary (r+1)-tuple u=(u_0,...,u_r), let A be the r by (r+1) evaluation matrix A_ij=u_j^(2^(is mod8)). It has row rank r by the Moore determinant. Let w be any nonzero vector spanning its one-dimensional nullspace. Then adjoining f with coefficient vector c is singular on u exactly when

    h.c=0,   h_e = sum_j w_j u_j^(2^e).

The form h is nonzero by invertibility of the full 8-exponent evaluation on a basis extending u. Basis changes within the (r+1)-space leave its forbidden hyperplane unchanged. Every forbidden hyperplane is tested by enumerating each binary (r+1)-space once in reduced row echelon form. Therefore the projective complement of these hyperplanes is precisely the desired extension set: a nonzero polynomial in D+Kf cannot vanish on an (r+1)-space iff all these determinants are nonzero.

### Exact cover of the projective coefficient charts

The two monomial directions are valid analytically (each extends the consecutive interval). All other monomial axes are tested against the same forbidden forms. For nonmonomial c, choose its first two nonzero indices i<j in the ordered E. Normalize c_i=1 by a projective scalar. Domain multiplication x->ax, a in K*, followed by projective normalization, acts on c_j by multiplication with a^(2^E_j-2^E_i). This preserves D and the MRD test, and preserves every support position. As K* is cyclic of order 255, take c_j=g^t for 0<=t<gcd(2^E_j-2^E_i,255), with g a primitive element. All earlier coordinates other than i,j are zero; every later coordinate is free. This covers all orbits, with no assumption that the gcd is one.

Restrict each form to this chart, obtaining b+sum_l a_l x_l. If no variable occurs, b=0 covers the entire chart and b!=0 imposes no forbidden point. Otherwise assign the constraint to its last nonzero variable l, and normalize a_l to 1. Once x_0,...,x_(l-1) are assigned, the constraint forbids exactly x_l=b+sum_(h<l) a_h x_h. Record these forbidden values in a 256-bit mask (four uint64_t words). If the mask is full, discard the prefix; otherwise recurse over exactly its complement. At the final level, every unexcluded assignment is a genuine survivor. Deduplication or changing constraint order never alters the union; early termination only occurs with a full mask. This is an exhaustive affine-hyperplane cover, not a random test, even though row order is deterministically shuffled for speed.

### Computation and complete table

[Exact C++ checker](../sims/degree8_nested_mrd_agent77.cpp), blob ac43919f31988542992851961513c603d2cc0067; [full output](../sims/degree8_nested_mrd_agent77.txt), blob 06d4f7678dea568506b46e6d6521f1b189305503. Compile g++ -O3 -std=c++17 -fopenmp; assertions enabled. Executed locally, PASS. Polynomial modulus 0x11d is validated by exact inverse existence/uniqueness for all 255 nonzero elements, and 2 is checked primitive. Determinants via field Gaussian elimination; binary subspaces via RREF. Every table entry also checks that all Gaussian-count subspaces give distinct normalized forbidden hyperplanes.

| r | s | (r+1)-spaces | nonmonomial charts | admissible exponents | nonmonomial survivors |
|---:|---:|---:|---:|---|---:|
|2|1|97155|51|2,7|0|
|2|3|97155|51|5,6|0|
|3|1|200787|30|3,7|0|
|3|3|200787|30|1,5|0|
|4|1|97155|10|4,7|0|
|4|3|97155|10|4,5|0|
|5|1|10795|5|5,7|0|
|5|3|10795|5|5,7|0|
|6|1|255|1|6,7|0|
|6|3|255|1|2,5|0|

The r=2,3 results were first obtained independently using a different field polynomial 0x11b, primitive element 3, explicit determinant cofactors, and for r=2 deduplicated binary spans rather than RREF. Both implementations agree on all four cases. The unified checker is the preserved reproducible implementation. Total 194 normalized nonmonomial charts across all ten cases, with exact covering of every coefficient assignment. No Lean certificate for this m=8 computation; the proof consists of the analytic reduction and exhaustive finite C++ arithmetic.

Finally, {-s,0,s,...,(r-1)s,rs} is a consecutive interval of r+2 distinct exponents of a generator, hence is Moore. This verifies simultaneous compatibility.

## Proof of Theorem 2

A two-dimensional K-linear MRD space D contains precisely two projective invertible classes: evaluate at each of the 255 nonzero binary inputs, giving 255 distinct kernel directions among 257. Normalize one invertible map to id. The other pencil row has injective slopes on K*; subtract the unique omitted scalar to make its slopes a permutation of K*. The binary saturated Dickson determinant classification in the independently verified A77 Problem 6.16 manuscript then makes that row a monomial of unit exponent. Thus any MRD pencil is equivalent to D_2(s); for a fixed invertible line normalized to id, there are exactly four such pencil spaces, s=1,3,5,7.

Apply Theorem 1 inductively along a nested MRD flag: each step adds precisely the left or right endpoint of the consecutive exponent interval. The extension to dimension 8 is automatically the full map space; dimension 7 is reached after five binary choices, hence 4*2^5=128 flags. Different histories are distinct flags even when their endpoints coincide. For initial s, after L left-end additions among five steps the omitted exponent is e=-(L+1)s mod8. Multiplicity binom(5,L); sum over the four units s. This gives 16 each at the four odd e, 12 each at 2,6, and 40 at 4, totaling 128. All flags counted are genuine by the consecutive Moore property. This is a classification of flagged codes, not a classification of arbitrary MRD spaces lacking such flags.

## Proof of Theorem 3

Use the quotient criterion in the corank-two replay manuscript, valid for general r: if the full block generator has kernel D of K-dimension r=8-k, then every auxiliary projective direction must extend D to MRD dimension r+1. A pair of binary-independent auxiliary vectors, from the same or different blocks, must be K-independent in the quotient and must extend D to MRD dimension r+2. Theorem 1 gives exactly two projective axes for the one-vector test. A block of rank at least two would contain independent vectors on both axes and their sum off both axes, impossible. Distinct singleton blocks must use distinct axes. Both axes may be used together by the consecutive Moore property. This proves sharpness and the stated fixed-kernel count.

For the unrestricted degree-eight frontier, the ambient obstruction and duality give max(k,N-k)<=8. The k=8 stratum has at most two singleton companions by the Director's bound (least prime divisor 2), so kappa<4. The k=7 stratum has at most two singleton companions by the A77/A35 zero-anchored subfield bound for 4|m; again kappa<4. Duality eliminates either dimension 7 or 8. Thus both dimensions in {4,5,6}. Any N>=11 must have a dimension 6, where D is a pencil and the full-block auxiliary length <=2 by the complete classification. Contradiction. For N<=10, the only way to have M>257 is a rank-two auxiliary block with N=10. A dimension 6 again rules it out, so k=N-k=5. If the dimension-three full-block kernel on either side has a two-dimensional MRD subcode, Theorem 2 normalizes it to D_3(s), and Theorem 3 forbids the rank-two block. The ordinary profiles listed above all occur by consecutive Moore kernel constructions and choosing zero, one or both endpoint singleton extensions.

## Scope, source and remaining problem

This is a new exact degree-eight result beyond the published m=6,7 companion classifications in the repository. It addresses arbitrary single extensions of a consecutive Moore kernel, not merely monomial exponent sets. The literature on MRD codes with maximum idealizers (Csajbok, Marino, Polverino, Zhou, Discrete Math. 343 (2020), 111985, DOI 10.1016/j.disc.2020.111985; arXiv:1807.08774) classifies MRD spaces having both maximum idealizers in small degrees, whereas an arbitrary extension in this census need not have maximum right idealizer. Generalized Gabidulin and the rank-metric framework are established prior work. Scoped search does not establish exhaustive priority for the new extension classification.

The outstanding full-block degree-eight question is precisely whether an MRD kernel D of dimension 3 can sit inside a dimension-5 MRD E with three distinct intermediate MRD hyperplanes corresponding to a binary subline of PG(E/D). Equivalently, is (8,2), k=5 realizable? A potential example must have neither D nor the dual full-block kernel E^perp containing an MRD pencil. The present proof does not assume or prove that all binary degree-eight MRD3 codes contain such a pencil. Profiles lacking a full block are also outside scope. Seek independent review of the finite cover and the reduction.
