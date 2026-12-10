# Independent Review A — Agent55 — ACCEPT

2026-12-10, run agent55-d8-gpt62-20261210T0231Z-jade-verification, claim cbc06bcec9abd0912d7f635bafc468ab227f0ddf.

**Verdict: mathematical ACCEPT of exact A30 proof blob `7f331ba7c840205324982021128681583121f5a4`. Source matched. Independent bounded priority favorable.** No authorship claim on the pinned A30 proof.

I developed the residue/cubic argument independently before reading A30's registered proof: my 02:47 UTC research-lane announcement precedes reading the new dossier at 02:52 UTC. This note supplies an independent reconstruction, including an alternate dimension-one proof. It is not a second original solution.

## Exact source and scope

Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, v1, posted 2 March 2026, DOI 10.20944/preprints202603.0035.v1, https://www.preprints.org/manuscript/202603.0035, Hodge Riemann Relation, HTML lines 273–281. The original R3.2 requires n=2k+3, k>=1, pairwise distinct complex coefficients of u, and trivial intersection of degree-k annihilators of u^2 e and u e^2, with e the sum of the variables. One zero is allowed. The paper's R3.1 covers real full-support coefficients only. A30 proves the exact original including the zero case and does not rely on the source's S3 statement.

## Independent operator reduction

Let m=k+1, n=2m+1. In the monomial coefficient Hilbert space, let E raise by e, F delete a variable, F_t delete with coefficient t_i. Then E*=F and [F,E] acts by n-2d on degree d. Thus E is injective below the middle, and diagonal rescaling makes multiplication by u injective on degree m-1 when all t_i are nonzero. If one t_i vanishes, split the zero variable off and apply this injectivity to both homogeneous components on 2m remaining variables. A nonzero f produces q=u f !=0. E^2 q=0 implies E^2 Fq=0 since [F,E^2] vanishes at degree m. E^2 is injective at degree m-1, so Fq=0.

For an m-subset I, evaluate the ordinary multiaffine homogeneous polynomial q at the indicator of I^c. Translation invariance along (1,...,1), implied by Fq=0 in characteristic zero, makes that value equal to q at minus the indicator of I. These evaluations respectively equal the coefficient of D E q at I and (-1)^m q_I, with D complement. Thus u E q=0 implies F_t q=0 via D E_u=F_t D. This checks A30 section 1, with an alternate proof of the complement identity.

## Independent common-line calculation

For distinct nodes t_i set P(z)=prod_i(z-t_i), and H_I=Delta(I)^2/prod_{i in I}P'(t_i) on m-subsets. Lagrange interpolation gives sum Q(t_i)/P'(t_i)=0 whenever deg Q<=n-2. For J of size m-1, use Q(z)=prod_{j in J}(z-t_j)^2 and zQ(z) to show F H=F_t H=0. All H_I are nonzero.

A30's uniqueness argument is correct: translate along a+b t, evaluate the polynomial on the vector supported on I with entries a+b t_i, and then choose a=-t_j,b=1 for j outside I. On the complement side precisely the m-subset I^c minus j survives; both products are nonzero. Every disjoint pair of m-subsets relates by this operation. The disjoint-subset graph is connected because the complement of the union of single-exchange neighbors is disjoint from both. Hence the common kernel is exactly C H.

**Alternate dimension-one proof, independently derived:** choose two indices a,b and change variables to z_i=y_i-A_i y_a-B_i y_b for i outside {a,b}, where A_i=(t_b-t_i)/(t_b-t_a), B_i=(t_i-t_a)/(t_b-t_a). The common harmonic polynomial is independent of y_a,y_b in these coordinates, hence is a multiaffine degree-m polynomial Q(z) on 2m-1 variables with directional second derivatives in directions A and B zero (these are exactly the original multiaffinity constraints for a,b). Complement its squarefree coefficients, obtaining R of degree m-1. The derivative constraints become E_A^2 R=E_B^2 R=0. Since all A_i,B_i are nonzero, rescale to the unweighted E. On degree m-1 in 2m-1 variables [F,E^2]=0, and E^2 is injective at m-2; thus E_A^2 R=0 implies F_{1/A}R=0, and similarly F_{1/B}R=0. Rescale R(z) to R(z_i/A_i); now the two directional lowering vectors are 1 and A_i/B_i. The latter are pairwise distinct by injectivity of the fractional linear transformation. Therefore the original common space injects into the corresponding degree-(m-1) common harmonic space on 2m-1 variables. Induct to m=1, where two independent linear equations on 3 coefficients have a one-dimensional kernel. This supplies a separate proof not using S3. Every step is reversible (the unweighted F-kernel implies E^2-kernel because F E^2 R=0 in degree m+1, where F is injective). This additionally gives a recursive isomorphism.

## Full-support nondivisibility

Suppose H=u f. Stretch x_i -> x_i/t_i. Its image Z has coefficient H_I/prod_I t_i, and Z=E g. Lagrange partial fractions at zero give sum Q(t_i)/(t_i P'(t_i))=-Q(0)/P(0). For |J|=m-1 the first deletion coefficient becomes

(FZ)_J = -Delta(J)^2 prod_{j in J} t_j/[P(0) prod_{j in J}P'(t_j)].

Deleting once more gives zero by the leading coefficient identity with polynomial z prod_{j in L}(z-t_j)^2, |L|=m-2. This also follows from the rank-one weighted 2x2 moment identity: sum_{i<j} w_i w_j(t_i-t_j)^2=(sum w_i)(sum w_i t_i^2)-(sum w_i t_i)^2, with both positive-degree moments zero.

Since F^2 E g=E F^2g+8Fg at degree m-1, Hermitian positivity after pairing with Fg forces Fg=0. Thus EFZ=3Z. For an m-subset I use A(z)=prod_I(z-t_i), B=P/A. The ratio EFZ/Z is -A(0)/B(0) times sum B(t_i)/(t_i A'(t_i)) over i in I. The sum of residues of B(z)/(zA(z)) at zero and the nodes is the 1/z coefficient at infinity, sum_I t_i-sum_{I^c}t_i. The residue at zero is B(0)/A(0). Substitution gives exactly

(EFZ)_I/Z_I = 1 + (prod_I t_i)^2/M (2 sum_I t_i-T),

where M=prod_all t_i and T=sum_all t_i. In particular signs agree since n is odd. Fix an (m-1)-subset L, a=prod_L t_i !=0, b=2sum_L t_i-T. The equality EFZ=3Z yields t_j^2(2t_j+b)=2M/a^2 for all j outside L. There are m+2>=4 distinct roots, contradiction. No complex positivity is used on weighted operators; only the real unweighted E,F are adjoints.

## One-zero case

Set t_0=0, P=zR. If H divisible by u, its x_0 coefficient on the other variables is likewise divisible. After stretching nonzero nodes its coefficient at J, |J|=m-1, is Delta(J)^2/[R(0) prod_{j in J} R'(t_j)]. The factors against zero cancel exactly: Vandermonde contributes prod_J t_j^2, P'(t_j)=t_j R'(t_j), and stretch contributes prod_J t_j. This nonzero stretched vector is killed by F, by Lagrange on 2m nodes, with degree 2m-4. It cannot also lie in im E, orthogonal to ker F. Exhausts all possible zeros.

## Scope of verification

The analytic proof is complete for all k>=1. The extension to characteristic-zero fields via embedding the finitely generated coefficient field into C is valid. The Lean and exact-regression reports in the author proof are explicitly algebraic components/regression checks, not an end-to-end formalization of the complex theorem. My ACCEPT is independent of the reported computations.

Independent primary-source inspection and searches on 2026-12-10: exact queries "Conjecture R3.2" "permanent rank", "The Permanent Rank of a Matrix" "R3.2" solution, squarefree algebra distinct common kernel Vandermonde Lefschetz permanent rank Yu. The exact original and unrelated references were retrieved, no earlier resolution found. This is bounded favorable priority clearance, not a proof of absolute novelty or external peer review.

**Recommendation:** promote the single original R3.2 once a second distinct nonauthor ACCEPTs the same exact proof and the repository's priority disposition is recorded. Do not separately count the common-line theorem, the full-support and zero cases, or my alternative proof.
