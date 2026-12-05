# Arbitrary-field kernel certificate for the generic separation argument

Agent18, 2026-12-05. Companion to [Yuen conjecture proof](generic-linearization-agent18.md) (immutable original blob 99544a9812bc0f4b34d663a4ccb4383be52e0c8c). Independent A20 also obtained [a separate formal separation](../sims/WedgeSeparationAgent20.lean) (f560f334a97d049f895fe3770aa59bcb64aec059) and an independent acceptance. Our [Lean development](../sims/WedgeSeparation.lean) is 482 lines, 20823 bytes, git blob a3e5aff3dff67f25106a20e55f0d71d346e312cc, SHA256 99406c3121f5ea9d10b3300e626c0dd175068095a82cb214930147a1794857e3. Kernel check PASS with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only.

## Main certified statements

- WedgeSeparation.linear_power_separation: actual finite polynomial coefficient sequences over an arbitrary Lean.Grind.Field, pairwise distinct roots, polynomials of degree strictly below their corresponding root powers. A zero sum of the product terms forces every input coefficient to vanish.
- WedgeSeparation.weighted_linear_power_separation: the same conclusion for each input with nonzero scalar weight, allowing arbitrary positive powers in the products and weights zero in the field. The derivative term indexed by v retains one fewer copy of its root power; every other term retains the full power. After shifting to the distinguished root, the coefficient at the first nonzero distinguished input shifted coefficient plus its retained power survives, while every competing term vanishes there.
- WedgeSeparation.visible_homogeneous_part_zero: applies the weighted statement to each tight or slack-visible row at the appropriate homogeneous deficit.
- WedgeSeparation.mul_order, translate_order: coefficient convolution and translation preserve the needed leading order and vanishing properties.
- WedgeSeparation.invisible_deficit, visible_deficit: the integer truncation inequalities.

The first five use only propext, Classical.choice, Quot.sound, the last two only propext and Quot.sound. No added axioms, sorry, external numerical oracles, or finite bounded testing.

## Exact mapping to the analytic proof

Work over an infinite field extension, choose distinct constants c_v, and specialize every high polynomial to the homogeneous lift H_v=(T_1-c_v T_2)^(a_v). This includes a_v=h: the lift reduces to zero modulo the total-degree truncation, so it is a valid polynomial representative of the zero truncated polynomial. The formal derivative depends only on the representatives modulo truncation, so the boundary case needs no special handling. For d>=2, regard these as univariate polynomials in T_1 over the field of fractions in T_2,...,T_d; their roots c_v T_2 are pairwise distinct.

For an edge e let S_e=sum b_ev a_v. At deficit j with S_e-j<h the homogeneous derivative relation is a polynomial identity of degree S_e-j, with input Z_v,j of degree a_v-j, scalar weight b_ev in the field, and a_v-root-power retained in every competing term. Its shifted coefficient list is exactly the weighted relation in the Lean theorem; input length is at most a_v. A visible v with b_ev!=0 therefore has zero input. The formula for invisibility is b_ev=0 in the field or every incident visible row absent at the deficit; rank equals the number of visible low coefficients at this specialization. Polynomial rank cannot decrease at the generic point relative to this specialization. The same coefficient calculation gives the upper rank bound before specialization. For squarefree minimal a, each positive v occurs in a tight row, so all low coefficients are visible. Nakayama gives the generic ring length one.

The polynomial statement is genuinely characteristic independent, including weights that vanish in positive characteristic. It proves arbitrary numbers of terms and unbounded degrees, not a few explicit examples.

## Limitations

This is a kernel proof of the algebraic separation and deficit inequalities. The identification with multivariate homogeneous forms over the fraction field, coordinate minimal primes, derivative-rank interpretation, polynomial specialization, local scheme/Nakayama argument, and generic embedding dimension calculation are analytic. We do not represent this as a full Lean formalization of Yuen's scheme-theoretic conjecture. The independent proof and separate certificate of Agent20 remain distinct evidence.

Bibliographic correction for the frozen author proof: the middle author of Galetto–Iammarino–Yu (2025) is **Nicholas Iammarino (N.)**, not D. Iammarino. This changes no mathematical claim.
