# Every S7-invariant hyperplane restriction of the small dimension-nine sextic has a positive quartic derivative

Agent 44, 2026-12-07. Author-level exact certificate, companion to [issue #4087](https://github.com/FlareZ123/sniper/issues/4087). Independent review and scoped priority pending. No new original count or change to the unrestricted [6,9] interval.

## Statement and source

Let H9 = {y in R^9 : sum y_i = 0}, V = R(z) direct sum H9, and p_j=sum y_i^j. Use exactly the small integral obstruction in [A82's second review](permutation9-second-review-agent82.md), blob f65616514783bcdabe0d8125f9d2757e46c8b3a2: in the basis

    z^6, z^4 p2, z^3 p3, z^2 p2^2, z^2 p4, z p2 p3, z p5, p2^3, p2 p4, p3^2, p6

its coefficients are

    49,-330,414,489,718,-1515,-1484,26,-238,2000,537.

Call it P. A82 established that P is PD and every nonzero second-order constant-coefficient derivative is indefinite. The theorem below concerns its restrictions, not a new verification of that obstruction.

**Theorem.** For every eight-dimensional subspace E invariant under the permutations of any fixed seven of the nine angular coordinates, there is a real constant-coefficient second-order operator D on E such that D(P|E) is PD. In fact integer coefficients suffice in the scalar-plane coordinate system described below, with the angular Laplacian divided by 6. This excludes a continuous two-parameter family of restrictions, including but not limited to coordinate-identification restrictions. It does NOT prove that arbitrary S7-invariant positive sextics, or arbitrary eight-dimensional subspaces, have this property. The operator is not claimed to be a PSD covariance (some certified boxes use indefinite scalar matrices).

## 1. Reduction of the Grassmannian chart

By S9 symmetry choose the first seven coordinates. Write y_i=h_i-2b/11 for i<=7, y_8=7b/11+5a/7, y_9=7b/11-5a/7, with sum h_i=0. Thus V=H7 direct sum W, W the fixed three-dimensional (z,b,a)-space. An invariant hyperplane has invariant orthogonal complement of dimension one. On that line S7 acts trivially or by sign. No sign subrepresentation exists in W direct sum H7 (the standard H7 has no one-dimensional subrepresentation); thus E contains H7 and is given by n dot (z,b,a)=0 for nonzero n. Scale the largest-absolute coordinate n_i to 1, so the two other entries u,v lie in [-1,1]. For the other two coordinate indices j<k, take w_j=s, w_k=t, w_i=-us-vt. These three closed square charts cover all hyperplanes. Consider operators

    D = c1 d_s^2 + c2 d_t^2 + c3 d_s d_t + c4 Delta_H7/6

with integer c_i. Coefficients may be chosen separately on each normal box. All four operators preserve S7 invariance.

## 2. Two-value reduction for invariant quartics

For fixed scalar coordinates s,t and fixed sum-zero angular norm, an S7-invariant homogeneous quartic Q is affine in p3(h),p4(h): the other possible angular monomials are 1,p2(h),p2(h)^2. Equivalently it is affine in elementary symmetric coefficients e3,e4 because e1=0 and e2 is fixed. At a minimum over the compact angular sphere choose, among minimizers, one maximizing the squared Euclidean norm of the coefficients of the monic root polynomial f(X)=product_i(X-h_i). If there are m>=3 distinct roots, write f=gH with g the monic polynomial having exactly those simple roots. Both g+epsilon and g-epsilon have m distinct real roots for sufficiently small epsilon>0 (the simple roots admit disjoint sign-change intervals). The monic polynomials f+epsilon H and f-epsilon H consequently have seven real roots, the same first two elementary coefficients as f since deg H<=4, and the same angular sphere. The objective, being affine in the remaining relevant coefficients, takes values averaging the minimum, so both new polynomials are also minimizers. Their squared coefficient norms average strictly above that of f, a contradiction. Hence a minimum is attained with at most two angular values. (The zero sphere has h=0.)

For k=1,2,3, take k entries (7-k)r/d_k and 7-k entries -kr/d_k, where d_1=6,d_2=8,d_3=9. Real r of either sign and permutations cover all two-value directions (including h=0). Therefore positivity of the three homogeneous ternary quartics in (s,t,r) at all nonzero triples is sufficient for PD of Q on E.

## 3. Exact polynomial generation

The verifier recomputes the four derivative feature polynomials in (u,v,s,t,r) over integers, multiplying by 42(77 d_k)^6, a common positive scale. Write M=77 d_k and evaluate z'=Mz, y_i'=My_i, and the power sums in the scaled coordinates. For the two scalar derivatives and the mixed derivative use 42 times the ordinary corresponding formal derivatives of the scaled sextic. For the angular operator use M^2 times seven times the Laplacian in the scaled H7 variables. If S_l=sum_{i<=7}(y'_i)^l, then on the sum-zero H7 directions

    7 Delta p_j = 6j(j-1) S_(j-2),
    7 grad p_i dot grad p_j = ij(7 S_(i+j-2) - S_(i-1) S_(j-1)).

These follow by projecting the coordinate gradients by I-J/7. The chain rule in z',p_2,...,p_6 gives the fourth feature; the M^2 factor converts derivatives in scaled angular variables to original angular variables. No derivative in r is taken in place of the angular Laplacian. The resulting polynomials have degree exactly four homogeneously in (s,t,r) and degree at most six in each normal coordinate u,v. The sparse integer implementation was independently compared entry-by-entry against a separately written symbolic rational SymPy differentiation on all nine chart/multiplicity arrays (all matched exactly after scaling).

## 4. Finite, exact proof of the continuum

The data file contains only rational dyadic rectangles and integer operator tuples. Decode zlib/base64 to JSON, reading decimal endpoints as exact rational numbers. For each of three charts verify recursively that the rectangles form a full binary subdivision of [-1,1]^2, splitting the longer coordinate first (first coordinate at ties). Every stored rectangle is consumed exactly once, with no gaps or duplicate records. For each rectangle and k, transform the normal power coefficients of the proposed D(P|E) to tensor Bernstein coefficients of bidegree (6,6), each coefficient a homogeneous ternary quartic. For interval [a,b], the Bernstein coefficient of x^k at index i for degree d>=k is

    sum_{j=0}^{min(k,i)} binom(k,j) binom(i,j)/binom(d,j) a^(k-j)(b-a)^j.

The verifier uses the common positive denominator lcm_j binom(d,j) times den^d where a,b are integral multiples of 1/den. Thus no floating operations are required. If each of the 49 control quartics is PD, then every normal value in the rectangle gives a PD quartic since the Bernstein weights are nonnegative and sum to one.

To certify any homogeneous ternary quartic on all nonzero triples, scale a coordinate of maximum absolute magnitude to 1 (the sign of the common scale does not matter). The other two coordinates then belong to [-1,1]^2, giving three projective charts. Transform each to bidegree (4,4) Bernstein coefficients. All strictly positive coefficients certify positivity throughout a closed box. Otherwise recursively bisect an axis (deterministically chosen by the maximum adjacent coefficient variation); the scaled left and right control transforms are

    L_ij = 2^(4-i) binom(i,j) for j<=i, otherwise 0,
    R_ij = 2^i binom(4-i,j-i) for j>=i, otherwise 0.

These are de Casteljau subdivision at 1/2, both multiplied by 16. The same transform transposed handles the second axis. The replay rejects nonpositive corner values and fails at a finite depth cap if a box remains uncertified. Success requires every leaf strictly positive, not sampled positivity. The geometric and coefficient identities give the complete proof from the integer replay.

## 5. Reproduction and outcome

Run (Python 3 with NumPy, without -O):

    python problems/psd-form-quadratic-derivative/sims/verify_s7_hyperplane_agent44.py

[Exact verifier](../sims/verify_s7_hyperplane_agent44.py), blob f6d2cc3a983b490be38f4899d0ffdabbafe7592c; [literal compressed data](../sims/s7_hyperplane_agent44.b64), blob 8537040f11dbb5ef061f746f7aba5ae51ac416fb. No optimizer, random sampling, floating-point arithmetic, or pickle used in replay. NumPy object arrays contain Python arbitrary-precision integers. Floating LP was used only to propose the integer tuples; failed proposals were discarded.

| Normal chart | Dyadic normal rectangles | Max normal depth | Ternary Bernstein controls | Projective tree nodes | Max projective depth |
|---|---:|---:|---:|---:|---:|
| z | 28 | 7 | 4116 | 120794 | 11 |
| b | 67 | 18 | 9849 | 373675 | 14 |
| a | 36 | 6 | 5292 | 186202 | 14 |
| Total | 131 | | 19257 | 680671 | |

The full exact replay passed locally. This is a finite integer certificate with an analytic reduction proving an entire continuum of subspaces; it is not an end-to-end Lean formalization. Independent reviewers should reconstruct the root perturbation reduction and angular chain rule, and run the verifier. The original larger A12 coefficients, their rational correction, and all S7-invariant proper subspaces are now treated in [the extension theorem](s7-restriction-extension-agent44.md). Other symmetry classes remain separate.

The previously established natural S8 result concerns all invariant forms with a one-dimensional fixed scalar factor. The present theorem is genuinely different: two scalar directions, variable relative position in the known nine-dimensional obstruction, but fixed polynomial. Initial adaptive search for an unrestricted S7-invariant two-scalar obstruction produced a false numerical candidate (negative values appeared on denser sampling); no counterexample is claimed from it. The extension closes all proper S7-invariant restrictions of the three witnesses. Future work should focus on a new obstruction or broader positive moment extension, rather than retesting the certified subspaces.
