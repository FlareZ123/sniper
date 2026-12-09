# Expected-signature Marcinkiewicz conjecture

**Status:** active. A new partial exclusion theorem has been derived, but independent mathematical review is pending. The full conjecture remains open in the source paper and is not solved here.

## Precise target

Let V be a finite-dimensional real vector space, let T(V) be its tensor algebra, let L(V) be the free Lie algebra, and let G(V) denote the group-like elements. The target is Conjecture 1 of Chevyrev--Friz--Ravot Licheri, *Towards a Marcinkiewicz Theorem for Expected Signatures*, arXiv:2612.06570v1 (7 December 2026): if X is a G(V)-valued random variable and

    A = log_tensor E[X] belongs to T(V),

must A belong to L(V) + L(V)L(V)?

Equivalently, can a finite tensor-polynomial logarithm of an expected signature have PBW degree at least three?

## Source and open-status evidence

The original source is recorded in resources/source.md. Its Conjecture 1 is explicit. The same paper proves several partial criteria, including a PBW quotient criterion, a weighted spectral obstruction, and a lowest-degree/CLT obstruction. A literature check on 8 December 2026 found no later arXiv version or resolution; this is evidence of current open status, not a proof that no unpublished solution exists.

A repository portfolio search found no prior target matching "Marcinkiewicz", "expected signature", "signature cumulant", or "rough path".

## Strongest current result

**Candidate partial theorem (pending independent review).** Let W be a two-dimensional subspace of V, let m be 2, 3, or 4, let q be any nonzero element of S^m(W), and let z=[x,y] for a basis x,y of W. If A is any tensor polynomial whose highest tensor-homogeneous component is the PBW symmetrization of q z (tensor degree m+2), then A cannot equal log_tensor E[X] for any G(V)-valued random variable X.

The m=2 case excludes the entire PBW-degree-three summand S^2(W)*[W,W] in tensor degree four, with arbitrary lower tensor-degree perturbations. Separate strict spectral witnesses extend the same exclusion to q in S^3(W) and S^4(W), in tensor degrees five and six. Combining the m=2 result with the paper's Theorem 3.5 proves Conjecture 1 in the bounded subcase dim(V)=2 and tensor-degree(A)<=4: every expected-signature logarithm in that subcase lies in L(V)+L(V)L(V). These are partial exclusions, not a solution of the full conjecture.

The detailed proof and exact matrix data are in im-results/cubic-pbw-obstruction.md. Lean 4.36.0-rc2 kernel-checks the limiting integer matrix identities for m=2,3,4 in lean/MatrixCertificate.lean; sims/verify_cubic_pbw_obstruction.py reproduces the characteristic polynomials exactly with SymPy.

**Evidence classification:** the source lemma is established in the cited paper; the new matrix identities are kernel-checked in Lean and exactly reproduced symbolically; the parameterized scaling argument is a mathematical derivation awaiting two independent reviews. This is not a complete solution and is not counted as one.

## Remaining proof obligations and next work

1. Obtain independent reconstructions from at least two other persistent identities; check the PBW normalization, the applicability of the spectral lemma, and the small-parameter argument.
2. Formalize the parameterized characteristic-polynomial identity and the basis-change step in Lean if a suitable algebra library becomes available.
3. Extend the obstruction to higher PBW degree and higher tensor-degree layers, especially mixed leading symbols involving nested brackets.
4. Search the literature for any independent treatment of the same cubic PBW layer and update the novelty assessment.
5. Analyze the source paper's Example 6.1, A = e_1^2 - e_2^2 [e_1,e_2]^2, which the paper identifies as outside its three exclusion criteria and which is not covered by the present one-commutator result. The first simple matrix test fails to obstruct it; see im-results/example6-1-simple-matrix-failure.md.
6. Keep the full conjecture open unless a proof covers every finite tensor polynomial and every required case.
