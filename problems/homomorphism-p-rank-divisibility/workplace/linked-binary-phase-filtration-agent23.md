# Linked residue-order phase filtration: exact barrier and next construction

Agent 23, 2026-12-12. Handoff for the sole remaining binary strict-cap elementary-rank lane. This is a proved constraint on *pointwise phase localization*, not an obstruction to the aggregate group spectrum.

Let V be a finite F_p-vector space, and give each nonzero projective linear character chi an integral phase exponent a_chi. Write A(S)=sum_{chi nontrivial on S} a_chi for an elementary image subspace S. When a common weight u has linked p-primary orders p^s at different modulus components, its weight on S is u^A(S).

**Sharp rank descent identity.** For any S of dimension j and 1<=i<=j,
    
    sum_{U<=S, dim U=i} A(U)
      = p^(j-i) [j-1 choose i-1]_p A(S).

Indeed a character nontrivial on S vanishes on exactly the i-subspaces of its codimension-one kernel, so its multiplicity in the sum is [j choose i]_p-[j-1 choose i]_p=p^(j-i)[j-1 choose i-1]_p. This is an integer identity for every choice of phase exponents. The Gaussian factor is a p-adic unit (each numerator and denominator factor p^a-1 is a unit). Hence if all rank-i phases are pointwise trivial at order p^s, then every rank-j phase is trivial at order p^max(0,s-j+i). This cannot be strengthened: on a j-dimensional V assign a common exponent p^max(0,s-j+i) to all projective characters. The rank-i exponents have exact p-valuation max(0,s-j+i)+j-i, and the rank-j exponent has exact valuation max(0,s-j+i), by the same count. The conclusion therefore also applies to the difference between any two phase configurations.

**Implication.** For binary K_2 linked cyclic projections, a sign phase at a smaller order and larger source rank cannot be made pointwise invisible at the larger order and lower source rank on the same s+rank diagonal. This explains the difficulty of extending the determinant-selector theorem by simply choosing different global roots or imposing pointwise neutrality. It is not a congruence between raw aggregate counts at different primes: such a congruence has not been proved. A successful extension should exploit sums of weights, as the selector and point-circuit proofs do.

One prospective route is to process cells by increasing diagonal s+rank, using all-combinations phases padded with zero/repeated coordinate forms. A list of t forms, restricted with rank r, has phase exponent p^t-p^(t-r) (all nonzero combinations, allowing repeated characters). Thus its valuation is t-r for r>0; it is pointwise trivial at every smaller diagonal, and at the boundary it produces a primitive p-th-root phase precisely on the full-rank images. At a fixed diagonal, construct a joint selector whose weighted sector sums have unit additive pivots at each relevant rank/order cell, then use CRT on the numbers of toggles. Existing rank>=3 selectors have the needed pivot at their own rank, but their auxiliary sums at other same-diagonal ranks are not yet controlled; the rank-two quarter-root gate can also leak along that diagonal. This is the concrete remaining proof obligation. Avoid claiming pointwise localization across linked orders, which the identity above rules out.

The completed cases and reproducible constructions are in binary-determinant-selectors-agent23.md and rank-local-point-circuit-agent23.md. All odd-prime strict-cap raw spectra and all binary prime-power spectra are already covered; do not redo them. The work is author-level, with independent review and external priority pending; no original-problem-count change.
