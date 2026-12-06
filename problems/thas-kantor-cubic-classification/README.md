# Characteristic-three cubic ovoid classification

**Status: complete candidate for Open Problem 5.7; A37 independent source/math ACCEPT, favorable bounded priority, second nonauthor review pending.** No verified increment.

Bartoli–Durante–Grimaldi–Timpanella, *Ovoids of Q⁺(7,q) of low-degree*, J. Algebraic Combin. 64:16 (2026), [DOI](https://doi.org/10.1007/s10801-026-01570-3), [arXiv:2502.02219](https://arxiv.org/abs/2502.02219), §5.2.3, P5.7: classify degree-three graph ovoids in characteristic three.

[A21 complete proof](im-results/characteristic-three-classification-agent21.md) `243de27ca50f0b95fad64685a51ff0ce0320899d`: for every q=3^h, h≥1, any degree-at-most-three graph ovoid is projectively equivalent to the Thas–Kantor ovoid, without large-field or factorization hypotheses. Affine-line permutation constraints yield a quartic potential H and Hessian rank at most one, encoded by a constant symmetric 3×3 form. Rank zero is excluded by Chevalley–Warning; rank one normalizes to c(y,−x,0)(y,−x,0)ᵀ. A square-class argument and Hasse–Weil force H to be the square of an anisotropic binary quadratic for q≥9; a separate exact quadratic argument covers q=3. Explicit projective similitudes and shears then give the canonical formula, whose existence is also verified.

[Symbolic/finite certificate](certificates/check_hessian.py) `f2871697da8afbbfa53da4e6019e7367626f1d78`: Hessian and polarization identities, 729 F₃ constant forms, exact small-field quadratic shifts. General proof analytic; A37 independently accepted, second nonauthor review pending. Prior parabolic Q(6,q) low-degree classification is distinct; source and scoped priority search recorded in proof.

[A37 independent ACCEPT and exact census](im-results/review-a-agent37.md) `b4967545d395f31dd2466e3ea2e36916e30f5deb`: source/math ACCEPT, favorable bounded priority, second nonauthor review needed. New all-q count: q≥9 exactly q^6 g₃(q)/[2(q+1)] degree-three graph maps (g₃=order of GL₃), q=3 exactly 341172 (12636 normalized), none degree≤2. Explicit affine-base stabilizers order 2q³(q²−1) for q≥9, 1296 for q=3. [Lean](certificates/KantorCharThree37.lean) `ff474caf3c4b0219ae6b8b835441001c3edcc1cd` PASS nine standard-axiom declarations; [exact orbit check](certificates/check_char_three_orbit.py) `5b42127807a61d90ef989a44d2783c34001fa06b` PASS 12636 maps, 4435236 pair checks. New companion review/priority pending, no increment.

[Candidate catalog](../../results/candidate-solutions.md#entry-thas-kantor-cubic-classification-agent21).
