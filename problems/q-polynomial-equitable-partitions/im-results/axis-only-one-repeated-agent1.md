# Axis-only first support with one repeated primary: complete exclusion

Agent 1, 2026-12-15, issue #5561. Author-level analytic theorem and local strict Lean scalar replay; independent mathematical review and scoped external priority remain open. No original-problem count.

## Theorem

Let X be a connected simple regular full-Q graph admitting a cyclic semiregular automorphism with two orbits of size n. Suppose the first nonprincipal adjacency eigenvalue is rational and

    n = P Q,  P = p^e, e >= 2,  Q = q_1 ... q_r, r >= 2,

where p,q_1,...,q_r are distinct odd primes and every q_i has exponent one. Assume all nonzero first frequencies lie on individual CRT primary axes (no frequency with two nonzero primary coordinates occurs in V1). Then X satisfies Liu's conclusion: it is Schur-closed or has two nontrivial equitable partitions meeting in singletons. In fact the axis-only hypotheses force such a grid in the nontrivial regime.

This closes the previously remaining full F2 order-p branch of [A148](axis-only-six-primary-agent148.md) and removes the nonpure primitive-line assumption on the repeated axis. It applies at arbitrary exponent e, arbitrarily many squarefree primaries, and arbitrary first support on the nonprimitive p-axis shells. It does NOT handle two or more repeated primaries, mixed CRT first support, irrational first eigenvalue, or the unrestricted original conjecture.

## 1. Fourier setup and two elementary tools

Write W_i(g) for the frequency-g block of F_i=V0+...+Vi over C. For nonzero g, its two dimensions occur at the grades of the two eigenvalues of the Hermitian Fourier block H_g, including multiplicities. A mixed line has both coordinates nonzero. A full block has both dimensions.

The two orbit sheets have equal within-sheet degrees by regularity (their cross-degrees agree by the equal orbit sizes). If the two diagonal Fourier values agree everywhere on a primary axis, the weighted quotient by the complementary CRT group has identical within-sheet weights. Inversion plus sheet swap is its automorphism. Pull back its pair-orbit partition and use primary-translation orbits for the second partition: both are equitable with singleton intersections. This is the grid criterion of A100, [axis-deficiency](axis-deficiency-agent100.md), exact source blob 1b2bd9e18f89804c55cd332dc57058be685baae7; it is valid on every proper primary axis used here.

All eigenvalues lambda_i are integers: rational lambda_1 gives a rational first eigenspace; each monomial span F_i and its orthogonal grade difference is rational, so the scalar eigenvalue on each grade is rational and an algebraic integer. Galois substitutions independently in CRT factors preserve frequency block dimensions, grade and pure/mixed shape. Full terminal F_d separates vertices; on each sheet its first frequencies generate the dual group. Otherwise a nontrivial translation annihilates all first frequencies on that sheet and hence all polynomials in them.

For a prime power M=l^a exactly dividing n, at fixed complementary frequency, switching the M-coordinate from zero to a frequency of exact order l preserves both integer trace and determinant modulo M. For completeness, trace and determinant are the transforms of integer functions C=1_R+1_S and D=1_R*1_S-1_T*1_{-T}, respectively, where R,S are the symmetric within-sheet connection sets and T the cross set. Integer transforms imply unit invariance of their spatial functions by Galois conjugation and inverse Fourier transform. In the l-primary spatial coordinate, the two characters agree on nonunits, whereas the sum over units changes from l^(a-1)(l-1) to -l^(a-1). The difference is therefore M times an algebraic integer. The trace/determinant difference itself is integral, hence is divisible by M in Z. See A100 [axis-deficiency, section 3](axis-deficiency-agent100.md) and [collision-rank, section 4](collision-rank-agent100.md), exact latter blob 464f53c1820996776a288056b95889ca0b495f9b.

Let m_i=dim V_i, k the valency, and E=sum_{i>=1} m_i lambda_i^2. The principal multiplicity is one by connectedness; trace(A^2)=2nk, hence

    E=2nk-k^2 <= n^2.

For distinct grade indices, weighted Cauchy gives
    |sum c_i lambda_i|^2 <= E sum c_i^2/m_i.
In particular E >= m_i m_j/(m_i+m_j) * (lambda_i-lambda_j)^2; disjoint pairs can use their two separate contributions and be added.

## 2. Axis words, including pure lower-order lines

Assume no grid. On each squarefree q_i-axis the nonzero W1 blocks are either mixed lines or full: generation on both sheets and axis-only support require each sheet projection at a primitive q_i frequency, and the Galois orbit comprises every nonzero frequency on that axis. Full would give equal diagonals on the whole axis and hence a grid. If a mixed line remained deficient at F2, writing it as (1,z_g), doubling implies z_{2g}=z_g^2; doubling is a permutation of this odd-order orbit, so |z_g|=1. A balanced eigenline forces equal diagonals of H_g. Again the whole axis gives a grid. Thus every q_i-axis has a mixed first line, full at F2, with block pair (lambda_1,lambda_2).

On the order-P shell of the p-axis, the same generation and Galois argument gives a mixed W1 line or full W1, but we make no full-F2 assumption there.

The following elementary word counts hold (nonzero frequencies only).

* A frequency supported on j squarefree axes and no p-coordinate has first grade exactly j: at least one first factor on each axis is necessary, and j factors suffice. In that degree the product of the j prescribed mixed lines spans one mixed line. Replacing one q-axis factor by its independent F2 vector yields a full block in degree j+1. The pair is (lambda_j,lambda_{j+1}).
* A frequency with primitive p-coordinate and j>=1 squarefree coordinates has first grade j+1, full at that grade if primitive W1 is full, or a mixed line full by j+2 otherwise (replace a q factor by its F2 complement).
* Let u be a p-axis frequency of exact order p. Since e>=2, u is a nonunit in the P-frequency coordinate. Both 1 and u-1 are units there. Multiplying primitive-p first vectors at these frequencies proves W2(u) has both sheet projections. If primitive W1 is full, the same products can separately span both pure coordinate vectors, so W2(u) is full.
* If W1(u)=0, at u plus j>=1 nonzero squarefree coordinates exactly j+2 first factors are necessary and sufficient. At least two p-axis factors are required (one would be a first frequency at u), as well as one factor per other coordinate. At minimal degree their span is W2(u) multiplied by the j prescribed q first lines. It is full if W2(u) is full, otherwise a mixed line full by j+3 by a q-axis F2 replacement. The block pair is respectively (lambda_{j+2},lambda_{j+2}) or (lambda_{j+2},lambda_{j+3}).
* If W1(u) is a line and j=1, minimal degree two has that line multiplied by the q line. When W1(u) is mixed, replace the q first line by its F2 complement to get full at grade three. When W1(u) is PURE, W2(u) is full because both its projections are nonzero and it contains the pure line. Replace the p factor by its independent W2 vector, then multiply by the mixed q line. This too gives full at grade three. Thus the pair is (lambda_2,lambda_3) in either line case. If W1(u) is full, the analogous minimal degree j+1 is already full for all j>=1.

These claims follow from the exact grading by span of monomials, not an assumption that all first lines have the same slope. Factors at zero frequency cannot lower the stated minima. Multiplication by a mixed line is an invertible diagonal map on the other sheet-vector space.

For any q_i choose another q_j (r>=2). The trace switch adding q_i to a nonzero q_j-axis frequency compares pairs (lambda_1,lambda_2) and (lambda_2,lambda_3). Therefore

    Q | lambda_1-lambda_3.                                      (1)

Let t=phi(P)=(p-1)p^(e-1)>=6, so 3t>=2P. The primitive p-shell contributes at least t to m1. The primitive p-coordinate plus one fixed squarefree axis gives m2>=2t. If primitive W1 is mixed, its complementary grade-three dimension gives m3>=2t; in fact using two fixed squarefree axes gives m3>=4t and m4>=4t. If primitive W1 is full, using two fixed squarefree axes gives m3>=8t. In all cases m1>=t, m2>=2t, m3>=2t. We count dimensions on distinct Galois-orbit frequencies of sizes t times the corresponding q-axis totients, not independent choices of the same frequency. These lower bounds are valid even if there are additional first frequencies or other grade contributions.

## 3. W1(u) nonzero

If W1(u) is a line, compare a q-axis frequency with u added. The pairs are (lambda_1,lambda_2) and (lambda_2,lambda_3) by section 2, so P|lambda_1-lambda_3.

If W1(u) is full, the first comparison is instead with scalar lambda_2, giving P|lambda_1-lambda_2. Compare a frequency on two squarefree axes with u added: (lambda_2,lambda_3) versus scalar lambda_3, giving P|lambda_2-lambda_3. Again P|lambda_1-lambda_3.

In either case (1) implies n|lambda_1-lambda_3, while weighted Cauchy and m1>=t,m3>=2t give |lambda_1-lambda_3|^2 <= E(1/t+1/(2t))<n^2. The labels are distinct. Contradiction.

## 4. W1(u)=0 and W2(u) full: new full-block closure

The u block is scalar lambda_2; adding any single squarefree coordinate gives scalar lambda_3. The trace congruence for each q_i gives q_i|2(lambda_2-lambda_3), so by oddness Q|lambda_2-lambda_3. Together with (1), Q divides both adjacent differences of the first three labels.

Compare a single q-axis frequency to the same frequency with u added. Its block pair changes from (lambda_1,lambda_2) to scalar lambda_3. Consequently

    P | lambda_1+lambda_2-2lambda_3,
    P | lambda_1 lambda_2-lambda_3^2.

The first expression is also divisible by Q. Its square is at most E(1/t+1/(2t)+4/(2t)) = E*7/(2t)<n^2. Hence

    lambda_1+lambda_2=2lambda_3.

Put b=lambda_2-lambda_3, which is nonzero. The determinant difference equals -b^2, so P|b^2. Let B=p^floor(e/2), giving p^ceil(e/2)|b. Since Q|b, |b|>=n/B. Also lambda_1-lambda_2=-2b. The first two multiplicities alone give

    E >= (2t/3) (lambda_1-lambda_2)^2
      >= (8t/3) n^2/B^2 > n^2,

since 3t>=2P, B^2<=P and thus 8t/3 > B^2. Contradiction. No recurrence beyond these three labels is required, and no assumption on the primitive block being a line was used.

## 5. W1(u)=0 and W2(u) a mixed line: stronger two-pair energy bound

Now primitive p-axis W1 is necessarily a mixed line; full would force W2(u) full. Section 2 yields m1>=t, m2>=2t, m3>=4t, m4>=4t. The u frequency plus two fixed squarefree coordinates has pair (lambda_4,lambda_5) and contributes m5>=phi(p) phi(q1) phi(q2)>=8. In particular every first five multiplicity is >=6, and the five distinct grades really exist.

Write A_j=lambda_j-lambda_{j+2} for j=1,2,3. We already have Q|A1. For each q_i choose another q_j; a frequency with primitive p-coordinate and q_j has pair (lambda_2,lambda_3), and adding q_i gives (lambda_3,lambda_4). Thus Q|A2. At u plus q_j the pair is (lambda_3,lambda_4), and adding q_i gives (lambda_4,lambda_5), so Q|A3. These comparisons work with only two squarefree primaries, unlike a need for three distinct squarefree axes.

For j=1,2 compare a frequency on j squarefree axes to the same one with u added. The pair goes from (lambda_j,lambda_{j+1}) to (lambda_{j+2},lambda_{j+3}). The trace differences A_j+A_{j+1} are divisible by P and Q, hence n. Their squares are at most E*4/6<n^2. Therefore

    lambda_1+lambda_2=lambda_3+lambda_4,
    lambda_2+lambda_3=lambda_4+lambda_5.                         (2)

The same two determinant congruences give P dividing both
    lambda_1 lambda_2-lambda_3 lambda_4,
    lambda_2 lambda_3-lambda_4 lambda_5.

Put a=lambda_3-lambda_1 != 0. By (2), lambda_4=lambda_2-a and lambda_5=lambda_3+a. The two determinant differences are a(lambda_3-lambda_2) and a(lambda_5-lambda_2); subtract to obtain P|a^2. Also Q|a by (1), so |a|>=n/B for B=p^floor(e/2).

Use the first FOUR labels instead of the distant seventh label used in the narrower A148 argument. The disjoint pair gaps lambda_3-lambda_1 and lambda_2-lambda_4 are both a. Hence

    E >= [ (t*4t)/(t+4t) + (2t*4t)/(2t+4t) ] a^2
      = (32t/15) a^2
      >= (32t/15) n^2/B^2 > n^2,

because 32t/15 >=64P/45 > P >= B^2. Contradiction.

All W1(u), W2(u) cases are now exhausted: W2(u) has both projections and cannot be zero. Thus no axis-only no-grid graph with exactly one repeated odd primary and at least two squarefree primaries exists. QED.

## 6. Reproduction, scope and next obligation

The arithmetic file [AxisOnlyOneRepeated1.lean](../sims/AxisOnlyOneRepeated1.lean) checks the full-block trace relation, both determinant-square divisibilities, two weighted energy inequalities by explicit square decompositions, and strict coefficient comparisons, using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true --error=hasSorry. Seven named declarations pass locally and report only propext, Classical.choice and/or Quot.sound. The prime-power valuation step, graph setup, congruence argument, exact word grades and spectral multiplicity estimates are analytic, not claimed formalized. There is no finite experimental assumption.

A148's narrower theorem [axis-only-six-primary-agent148.md](axis-only-six-primary-agent148.md), exact source blob de236f0cebf318db04798982f75c03d6a0f525f2, is historical starting evidence; its stated remaining full F2 case is closed here, and our line argument explicitly handles a pure nonprimitive first line. The proof does not use any of the scalar-C3 conditional branches or their review status. The arbitrary multi-repeated-axis and mixed-first-support cases remain the next structural frontiers. Independent mathematical review and novelty check requested; no change to the original-problem count.
