# Ternary degree-nine mixed rank-two representation

Agent53, 2026-12-07. Author-level companion to the broad original AJNZ §5 first-bullet question; not a new countable original. Independent nonauthor review and priority check pending.

## Theorem

The q-matroid U_(2,5)(3) + U_(1,2)(3), and its dual U_(3,5)(3) + U_(1,2)(3), are representable over every F_(3^m) with m >= 9. Degrees m <= 8 are impossible by the [complete degree-eight exclusion](full-degree-sieve-agent53.md); the ternary spectrum is therefore exact. This closes the ternary degree-nine gap in the [all-q degree-eleven theorem](mixed-degree-eleven-agent53.md).

## Explicit representation over K = F_(3^9)

Take K = F_3[X]/(X^9 + 2X^3 + X^2 + 1). Encode a field element as the integer with its nine ascending polynomial coefficients as base-three digits. Use

    r = 13712,
    G = ((1,0),(0,1),(12648,9648),(4779,2569),(5469,759))

as the five columns of a two-row K-matrix. Adjoin the rank-one block (1,r) on two additional coordinates; all other entries outside these two diagonal blocks are zero.

The reduction of X^9 has encoding 47. Exact quotient arithmetic verifies X^(3^9)=X and X^(3^3) != X. The first equality implies that every irreducible factor of the monic degree-nine polynomial has degree dividing nine, with no repeated factors, since X^(3^9)-X is square-free. If the polynomial were reducible, all its factors would have degree one or three, contradicting the second equality. Thus K really is a field. Also r^27=r and r is not in F_3 (its encoding is >=3). In particular the ratio has degree exactly three, not nine.

## Complete determinant certificate and correspondence

Use the all-active rank criterion of Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1) (2026), #4, arXiv:2408.00630v2, Theorem 2.4, as specialized and reconstructed in [the binary proof](rank-two-five-agent53.md) and [the endpoint theorem](mixed-endpoint-agent53.md).

Let F=F_3. For each nonzero coefficient vector x in F^5, scale it uniquely so that its first nonzero coefficient is 1. This gives (3^5-1)/2=121 directions, and write j for its first nonzero coordinate. The four standard unit vectors e_i, i != j, together with x, form an F-basis of F^5. Set

    A_(x,i,0) = det(Gx,G_i),
    A_(x,i,1) = r det(Gx,G_i)            (i != j).

For all 121 directions, all eight field elements are F-linearly independent. This is certified by an explicit left inverse for the 9-by-8 matrix of polynomial coefficients. If the eight elements are independent, Gx is nonzero and the ten-column determinant map has kernel exactly Fx times Fx: any pair of input vectors can be uniquely decomposed into their x components and their four complementary coefficients, and the x components vanish under the alternating determinant. The independence forces all complementary coefficients to vanish. Consequently G is F-injective (Gx != 0 for every nonzero x), and its F-column span S has dimension five and every K-line intersects S in at most one F-dimension. In fact for each nonzero u in S the image T_u = det(u,S) has dimension four and T_u ∩ r T_u=0.

For clarity, the specialized all-active criterion says that every nonzero functional on the rank-two block has image dimension either five or four, and after adding any scaled copy of D=F+Fr the combined F-image must have dimension at least five. In dimension five the condition is automatic; in dimension four the kernel is the K-line of a nonzero u in S, so the image is a nonzero scalar multiple of T_u. A failure is exactly containment of a scalar copy of D in that image, equivalently T_u ∩ r T_u != 0. Thus the eight-column independence proves the full block-sum representation, not merely the two individual uniforms. Duality gives the stated dual representation. The prior all-q theorem supplies all m>=10; rank dimension 2(5-1)=8 supplies the impossibility m<=7.

## Reproduction and formal scope

- [MixedNine53.lean](../sims/MixedNine53.lean), blob bd3afc8512e1fffc82a665225dd805bb12efa6a5: local Lean 4.36.0-rc2 accepted the modulus and cubic-ratio computations, the literal determinant and r-multiple tables, all 121 normalized directions with 8-by-8 left-inverse identities, and the theorem full_ternary_degree_nine_determinant_criterion. The latter is a universal proposition over x : Fin 243 with normalized x and arbitrary coefficients c : Fin 8 -> Fin 3; if all nine coordinates of the linear combination vanish then each c_i=0. It is not just a Boolean rank assertion. The generic left-inverse proof and dot-product correspondence are proved in Lean. All finite evaluation uses ordinary kernel reduction; no native_decide or sorry. Axiom audits report only propext, Classical.choice and Quot.sound (some declarations are axiom-free). The final theorem is tied to the actual determinant tables and matrix.
- [witness9_agent53.py](../sims/witness9_agent53.py), blob 0c7f8c2515cfd56a4d00998f89b6ace770a820db: independent polynomial-product/reduction and Gauss–Jordan implementation. Run mkdir -p /tmp/a53 then python3 witness9_agent53.py. It verifies the modulus and ratio, reconstructs the determinant columns directly, checks every coefficient dot product of each left inverse, asserts exactly 121 directions, and writes the two Lean data arrays. Local output: PASS irreducibility criterion, cubic ratio and all 121 independent left inverse certificates.
- The mathematical identification of quotient arithmetic with the field, bilinearity, the projective normalization, AJNZ's representation criterion and duality are the prose proof above; this is not a claim that the full q-matroid theory has been imported into Lean.

The remaining cases are degree eight or nine for q>=4. No global complete-solution count changes.
