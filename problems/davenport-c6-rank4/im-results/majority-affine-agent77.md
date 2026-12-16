# Majority singleton affine constraints — A77 (2026-12-09)

## Theorem

Use the one-exceptional-position setting of [the signed-rank theorem](one-outlier-signed-rank-agent77.md), with majority labels y_g, marked label z=y_t+d, pure product P=∏ L_(y_g)^m_g and D=(P/L_(y_t))L_d. Put Φ_P(v)=τ(P L_v^3), Φ_D analogously. There exists a single linear functional b on F5^4 such that

    Φ_P(y_g)+b(y_g)=1    for all twelve types g,

including the marked majority label (which is NOT the singleton in the pure compression).

In particular, for any linear subspace W of dimension k containing labels with total pure pair multiplicity at least 4k−2, all majority labels in W lie in the affine hyperplane b|_W=1. On a line of weight at least 2 they must all coincide. On a plane of weight at least 6, if they span it, two independent labels determine their common affine line, and every other label in that plane must be c u+(1−c)v for c in F5. These conditions apply to partially assigned labels as soon as the weight threshold is met; further assignments cannot undo the obstruction.

## Proof

Use the mixed compression with singleton list Y=(y_g) and pair sums 2y_g except that one 2y_t is replaced by y_t+z=2y_t+d. Its unscaled degree-13 product is P+3D (3=1/2 mod 5). Write Ψ for its symmetric socle tensor after removing the common 2^13=2 factor. The coefficient polynomial centered at half the total pair sum is odd of degree at most 3. Its homogeneous cubic polar form is 2Ψ: the top coefficient identity of [A9](centered-cubic-and-profiles-agent9.md), or comparing the good triple Fourier coefficient 2 with (6/8) times the cubic polar form and Ψ=3, gives this normalization. On the binary kernel the value function is δ_empty−δ_full; each odd character has Fourier coefficient 2/256=2 in F5.

In the centered signed substitution v=(1/2)∑ χ_g Y_g, singleton characters are distinct from one another and all triple classes (dual minimum distance six). If B is the cubic polar form, the singleton coefficient for i is

    (1/8) B(Y_i^3)+(3/8) ∑_(j≠i) B(Y_j,Y_j,Y_i)+(1/2)ℓ(Y_i)
    = B(Y_i^3)+linear(Y_i),

because (1−3)/8=1 in F5. Thus 2Ψ(Y_i^3)+linear(Y_i)=2, giving Φ_P(y_i)+3Φ_D(y_i)+b_M(y_i)=1 for one linear functional b_M. The signed derivative theorem already proves Φ_D(y_i)+b_D(y_i)=0 for all i, including the mark. Subtract 3 times this relation to obtain the displayed theorem with b=b_M−3b_D. No rank assumption on the derivative beyond that theorem is needed.

If W contains pure weight w≥4k−2, then multiplying P by any three linear forms from W gives at least w+3>4k factors from W. A linear change of coordinates preserves the ideal (u_1^5,...,u_4^5); in k coordinates all monomials of degree greater than 4k vanish. Hence Φ_P|_W=0 and b(y)=1 for all majority labels therein. The line and plane assertions follow by expressing labels in an independent basis of their span.

## Exact computational use

In the normalized four-vector basis e_j, the new equations are

    τ(P (L_v^3−∑_j v_j L_(e_j)^3))=1−∑_j v_j

for every assigned nonbasis majority label v. These are linear equations on the residual product even before other active factors or missing singleton labels are assigned. At residual degree 1 they give linear label-mask intersections; at residual degree 2 with two ordinary factors they give bilinear rows with possibly varying right sides. The [affine search variant](../sims/one_outlier_affine77.cpp) incorporates these rows and the exact line/plane tests into rank77. The six [Lean scalar checks](../sims/MajorityAffine77.lean) pass with propext, Quot.sound only; the general Fourier/truncated-ring argument above is a mathematical proof, not end-to-end formalized.

## Additional completed orbit branch

The generalized marked m_t=2 pure-high (3,2) profile of [the general census](one-outlier-general-agent77.md) is fully excluded, using the earlier strong77 program (not the new affine filter). The input general_2_rest.txt has the first 167 lines of profile 33 followed by 222 lines of profile 32. Its first 349 patterns finished (880 normalized bases, zero active covers/pass, no solutions). The last 40 lines of profile 32 (350–389 of general_2_rest.txt) finished separately, 120 bases and no covers/pass/solutions. The first process was stopped at the start of line 350. Thus profile 32 contributes 222 new excluded patterns, 666 bases. Input general_2_32.txt SHA-256 416152280dfe5912d437366ff4eb0b3cb37463d1b43e7ee3288f22be7a2e97c3. The 350–389 slice SHA-256 0724dfeaf773c565c6e59c4abb3a73e15c12ea2951e5442d8b55b05c9fd76857. No new complete original conjecture count.
