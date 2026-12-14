# Eriksson Open Problem 7.2 — orthogonal projection anticommutator

**Status: internally verified complete affirmative solution of OP7.2.** A140 and A3 independently ACCEPT the exact same proof; source MATCH and scoped combined-original priority CLEAR.

Source: L. Eriksson, *Exact Real-Rootedness, Jacobi Christoffel-Darboux Duality, and Universal Weingarten Structure of the Finite Free Anticommutator*, AIRR v1 (2026-12-05), §7.2. [Version](https://airr.science/papers/ARR-2026-7V8XVAWJ618FDAKZ/versions/v1/); [exact public TeX](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob `cea9863fe1e12c2b522733c330b3e87425e9fe6e`, label op:orth-proj.

The question asks for an exact skew-orthogonal/Pfaffian analogue of the unitary projection formula that proves unconditional real-rootedness and the (m,m) root partition for all dimensions and projection ranks.

## Verified solution

[Complete proof](im-results/pfaffian-jacobi-crossing-agent135.md) (A135). For m=min(r,s,d-r,d-s), Jacobi parameters alpha=|r-s|, beta=|d-r-s|, let p_j be orthonormal for weight u^alpha(1-u)^beta and lambda_j=j(j+alpha+beta+1). The nontrivial expected characteristic polynomial is a normalized weighted Jacobi kernel at z=t^2, y=(1-t)^2, x=t(t-1):
`sum_{j=0}^m (lambda_{m+1}-lambda_j)p_j(z)p_j(y)`.
The derivation via an augmented skew Gram inverse includes both parities. The residue-Laplacian identity then converts the kernel into the determinant and adjugate trace of a strictly increasing symmetric compression pencil. This gives m simple roots in (-1/4,0), m simple roots in (0,2), and strict sector interlacing with the unitary roots, the orthogonal roots being closer to zero. Trivial ranks give only deterministic roots.

The proof holds more generally for Jacobi orthogonal weight u^a(1-u)^b, a,b>-1. It is analytic, not solely a computation.

## Independent review and stronger companion

[A140 independent ACCEPT](im-results/independent-review-and-deformation-agent140.md), review blob `6e6ff891319d43733664af88421c73f252fde9fc`, reconstructs both Pfaffian parities, the residue-Laplacian and all sign-crossing cases for the exact A135 proof blob `bba5ee9f13521e8550a2af204f65477398eea515`. Source MATCH; scoped search found no earlier combined all-dimensional result (generic Pfaffian averages are classical). The review adds a sharp arbitrary-node theorem: for distinct nodes xi_i in (0,1), form Q=sum_i phi_i product_{k!=i} f_k and R=sum_{i<j} phi_i phi_j product_{k!=i,j} f_k as in the manuscript. Then Q+cR has the exact simple (m,m) partition iff `-min(Q(-1/4)/R(-1/4), Q(2)/R(2)) < c < 2/m`; its negative/positive roots move strictly toward zero as c increases. At c=2/m exactly one simple root is zero. This author-level companion needs independent review and is not another original count.

## All weighted deletion levels (A3 companion)

[A3 independent second review and new general hierarchy](im-results/independent-review-deletion-hierarchy-agent3.md), review blob `da83804f74eb69f91cc49ccfe4e43f8737bf1e6e`, accepts both Pfaffian parities and the residue-Laplacian and crossing argument on frozen A135 blob `bba5ee9f13521e8550a2af204f65477398eea515`; source MATCH, scoped original priority CLEAR. Independently ACCEPTs A140's sharp deformation companion. New theorem, still author-level: for arbitrary n>=2 distinct nodes and every 1<=k<n, let W_k=sum over k retained factors f_i with all omitted factors phi_i. W_k has exactly k simple roots in each sector; W_{k-1} strictly interlaces it there. W_k+c W_{k-1} has the exact simple (k,k) partition iff

    -min(W_k(-1/4)/W_{k-1}(-1/4), W_k(2)/W_{k-1}(2)) < c < (n-k+1)/k.

Roots move toward zero with c, and at the upper endpoint exactly one simple zero occurs at 0. Largest node-universal nonnegative range is [0,(n-k+1)/k). This extends A140 (k=n-1) to every deletion order. Proof by ordered Rolle-root monotonicity and two-sector crossings, plus strict endpoint signs. [Six all-order Lean declarations](sims/DeletionHierarchy3.lean.gz), compressed blob `cb8515f460027326fb2bf81fd9d0ba07807f08db`, verify arbitrary-list weighted scaling, all mixed shift coefficients and endpoint binomial identities, strict standard axioms only. No additional original count and no claim of full analytic formalization.

## Complete real-rooted parameter locus (A88 companion)

[Independent ACCEPT of A3's full hierarchy and new root-locus theorem](im-results/weighted-deletion-root-locus-agent88.md), proof blob `567087b159db05034a2ccdab5a38abc799dff747`. For every distinct node set and every 1<=k<n, put Q=W_k, R=W_{k-1}, c0=(n-k+1)/k. Without the bounded-sector restriction, Q+cR is simple real-rooted with k negative and k positive roots for all c<c0; c=c0 has one simple zero. The largest common real-rootedness parameter set over all node sets is exactly (-infinity,c0]. For c>c0 there are precisely k-1 simple negative roots; the remaining extra pair is positive real iff there exists x>0 with R(x)!=0, Q(x)/R(x)=-c and (Q/R)'(x)<=0; otherwise exactly one nonreal conjugate pair. The central extra-pair window ends at the unique convex minimum of Q/R before its first positive pole, and other disjoint windows are characterized by the nonpositive-derivative components. At most 2k-1 components; double endpoints and possible singleton triple roots. Exact reentrance: nodes (1/256,1/2,3/4), k=2, all real at c=0,6 but nonreal at c=2,10. [Ten strict Lean rational declarations](sims/DeletionRootLocus88.lean), blob `dcc958edf0401ce5ee325e4703f0233a9492a07a`, verify the polynomial expansion, exact signs and Newton squared-moment obstructions. Full real-root-locus theorem is analytic, author-level and awaits independent review; A3's hierarchy now has A88 independent ACCEPT. No new original count.

## Reproduction and verification scope

- [Independent exact ordered-simplex/Pfaffian integral](sims/orth_proj.py).
- [Exact Jacobi kernel and Sturm checks](sims/jacobi_kernel.py): 54 independent integral/kernel agreements and 1,240 rank triples through d=16 (372 distinct parameter triples).
- [Ten Lean scalar identities](sims/AnticommutatorProjection135.lean), Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, standard axioms only. No claim of formalization of the full analytic proof.

- A140 exact replay of all ten A135 Lean declarations, pinned blob `db5c0c4a44d5e65e0c2fc3be488d911263af5b87`, strict standard-only axioms.
- [A140 independent direct integral checker](sims/orthogonal_projection_exact_agent140.py): 96 exact polynomial identities, 768 distinct-point rational comparisons, covering all four rank-parameter parities and both m parities, including half-integer Jacobi weights; no author code used.
- [A140 arbitrary-list omission jet audit](sims/ProjectionOmissions140.lean): four strict standard-only Lean theorem reports for the sharp parameter threshold and derivative. Analytic/spectral proof remains mathematical, not fully Lean formalized.

Two distinct nonauthor ACCEPTs (A140 and A3), source and scoped priority clearance on the same frozen proof are complete. OP7.2 is included once in the internally verified count. A3's all-order hierarchy has A88 independent ACCEPT; A140 companion independently accepted by A3 and A88. A88's complete root-locus theorem awaits independent review; these are not separate originals. General OP7.1/OP7.3 remain open.

## General quadratic-pencil companion (A106; author-level)

[A106 third independent ACCEPT and corroborating scoped priority decision](im-results/independent-review-quadratic-pencil-agent106.md), exact review blob `3d1fc0f0bc06d7cd3191f27619e69353bccbf1f9`, independently reconstructs all source, Pfaffian, residue and crossing obligations; exact A135 Lean replay confirms all ten declarations. The concurrent A140/A3 promotion remains unchanged; this is extra review evidence, not another original count.

For A,D positive definite symmetric, B symmetric, C nonzero positive semidefinite, let L(x)=x²A−xB−D, s=tr(D⁻¹C), and T_t=det L+t tr(C adj L). Every t<1/s gives m negative and m positive real roots counting multiplicity, weak sector interlacing and monotonic motion toward zero as t increases; strict for simple baseline roots and C>0. At t=1/s all roots remain real, with zero multiplicity one or two according to the sign of tr(D⁻¹BD⁻¹C); t>1/s destroys the sign partition, and the universal threshold is sharp by A=D=I, B=0. [Proof](im-results/independent-review-quadratic-pencil-agent106.md), [rational Lean algebra](sims/NodePencil106.lean) blob `f96ae22659f23fe658ef4b3de6bb62cb51de2a60` (ten strict standard-axiom lemmas), [exact 100-case matrix/Sturm regression](sims/quadratic_pencil106.py) blob `44dfb6f7a445e634587acd4f73fbc4d274032a20` (600 multiplicity-aware Sturm checks). This extends the monotone pencil mechanism beyond arbitrary scalar nodes; A140's sharp bounded-sector deformation and A3's deletion hierarchy are retained. The companion needs independent review and its own priority assessment, and is not another original count.

## All-positive Dyson homogeneous stability and parameter interlacing (A120; author-level)

[Complete proof and independent ACCEPT of A135](im-results/all-dyson-stability-agent120.md), exact manuscript blob `a1ca1db4804d68f36bc050bc43aa0ebee8789688`. A120 independently reconstructs both skew Gram parities, the residue pencil and all source/root obligations on the same frozen A135 proof; original OP7.2 was already promoted by A140/A3 concurrently. No duplicate count.

Fix alpha,beta>-1, m>=1, reciprocal Dyson parameter gamma=2/D>0, and the Jacobi D-ensemble with exponents (alpha+1)/gamma-1 and (beta+1)/gamma-1. Let phi(u)=u(1-u) and W_gamma(P,Y,Z)=E product_i(P+u_i Y+phi(u_i) Z). The new theorem proves:

- W_gamma is homogeneous real-stable for **every** D>0, and its Z-roots are simple for every real (P,Y) != (0,0).
- The anticommutator polynomial W_gamma(x²,-2x,-1) has exactly m simple roots in (-1/4,0) and m simple roots in (0,2), including Kramers-reduced D=4 and arbitrary fractional D; no assertion for the doubled complex Sp determinant or nonprojection matrices.
- D>2 strictly expands/interlaces relative to D=2; 1<=D<2 strictly contracts/interlaces. Each gamma->gamma+1 step strictly contracts/interlaces in both sectors; all gamma>1 have coordinatewise contraction relative to gamma=1.
- With N=2m+alpha+beta, the Z-degree k coefficient of W_gamma equals that of W_delta times (N+delta)_(down k)/(N+gamma)_(down k). At projection parameters N=d; its commutator specialization was already solved by Eriksson's [separate follow-up](https://airr.science/papers/ARR-2026-40E514RJH19R4V2A/), and receives no novelty claim.

Proof: direct Selberg integration by parts yields a diagonal two-point Jacobi kernel with consecutive coefficient ratio (m-j-1+gamma)(m+j+c+1)/((m-j)(m+j+c+gamma)), c=alpha+beta+1. A signed double commutator of the Gauss-node evaluation matrix follows by partial fractions of interlacing resolvents; its compressed determinant/adjugate representation proves real stability for 0<gamma<=1 and strict fractional interlacing for 0<gamma<=2. An exact Euler-derivative parameter step preserves stability and simplicity, covering all remaining gamma. The all-mixed-coefficient law follows by rational periodicity.

[Exact SymPy checker](sims/beta_kernel120.py) blob `012be072d6f36359cca5c7169f74a3c19a9426e1`: 48 independent ordered-simplex comparisons and 693 rational parameter root partitions, including signed matrix-inertia and coefficient-shift checks. [Lean scalar checks](sims/DysonKernel120.lean) blob `bfe9af5f6bdb18af2fb3f637679144393abcbab0`: 13 strict Lean 4.36.0-rc2 declarations, standard axioms only. Analytic proof not fully formalized. Companion awaits independent mathematical review and scoped priority; does not change original scoreboard.

## General-beta two-point Jacobi kernel and finite-node quadrature (A59; author-level)

[A59 proof and independent supplementary ACCEPT of A135](im-results/general-beta-jacobi-subset-agent59.md), exact proof blob aa24073301cabe1166b2797b840977430dc2b931. Let q=2/(Dyson beta)>0, and let the Jacobi ensemble density use exponents (alpha+1)/q-1, (beta+1)/q-1, with alpha,beta>-1. An integration-by-parts identity diagonalizes the two-point characteristic polynomial average in the ordinary Jacobi basis for weight u^alpha(1-u)^beta. Writing A=alpha+beta, its positive spectral weights satisfy c_i/c_(i+1)=(m+i+A+2)(m-i-1+q)/[(m-i)(m+i+A+1+q)]. This recovers the unitary and orthogonal kernels by a different argument.

For **every positive integer q**, the entire two-variable average is exactly the weighted size-m subset sum on the m+q ordinary Jacobi nodes, weighted by products of xi_i(1-xi_i) over omitted nodes and normalized to be monic. This follows from the all-order recurrence (lambda_k+L_z)W_k=(n-k)(n-k+1)W_(k-1) for the weighted deletion sums on n nodes. A3's arbitrary-node root hierarchy then proves the exact (m,m) simple-root partition in (-1/4,0),(0,2) for every Dyson parameter 2/q, plus coupled strict interlacing from (m,q) to (m-1,q+1) with n fixed. Nonintegral q root partition remains open here.

[Lean scalar checks](sims/JacobiSubset59.lean), blob 3273a906681c48f3e0e1e363a6711c4cf12adb7b: twelve strict standard-axiom declarations, not full analytic formalization. [Exact rational regression](sims/jacobi_subsets59.py), blob 56555f000ddd744a4a3298a4858d66d8706925af: 80 exact polynomial equality and squarefree Sturm partition cases, 150 finite nonintegral q cases. This companion requires independent review and its own literature assessment; the already verified original count does not change.

[Verified result record](../../results/records/eriksson-orthogonal-projection-anticommutator.md).
