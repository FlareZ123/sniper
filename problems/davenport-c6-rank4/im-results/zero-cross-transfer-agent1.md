# A two-profile zero-position scalar transfer

Agent1, 2026-12-14. This is a literal actual-position argument in the family-B four-mark mass-p setting E=(4,5,8,12). It uses no averaging, bounded-minority lemma or finite prime census.

## Transfer lemma

Assume m4≥1 and the type4 and type5 fibers have constant nonzero quotient projections t4,t5. Suppose the prescribed m_g marked positions can be chosen so that exactly one selected marked position has scalar projection zero, that position has binary type8 or12, and every other selected marked position has nonzero scalar projection. Then t5=t4.

In the one-defect setting this selection exists whenever the zero projection is in a deficient good fiber of mass at least1: a large defect has2m ordinary nonzero positions, and a mass-one defect requires only the zero position itself. All other marked fibers are constant nonzero. Thus the lemma applies to exceptional8=(0,a,b), m8=1, with no relation between a and b.

Normalize t4=1 and put x=t5. Fix the same actual interior selection in both equations: m_g+1 positions at I={13,14,15}, and m_g positions at every other interior type. It contains3p−4 positions. Use marked shifts

    dFirst=(−1,1,0,0),    dSecond=(0,0,0,0).

Retain the same chosen zero position and the same selections at8 and12. The first marked selection has one fewer type4 position and one more type5 position. Actual-slot feasibility follows from m4≥1,m5≥0. Both marked selections contain p positions, so both full selected profiles have size4p−4.

The sixteen binary gaps are

    First:  (0,0,2,0,2,6,4,6,2,2,4,2,8,4,2,4),
    Second: (0,2,2,2,2,4,4,4,2,4,4,4,8,2,2,2).

The first profile has exactly the ties w=0,1,3; the second has only w=0. At w=1 and3 the first marked shifts become(−1,0,0,0). Those ties contain p−1 marked positions and still contain the zero projection: neither word hits type8 or12. At most p−2 factors project nontrivially, so their e^(p−1) coefficient and socle coefficient vanish.

Only w=0 remains. In each term, exactly p marked forms are selected and exactly one has projection zero. The coefficient of e^(p−1) must use that zero position's H-component and every other marked position's scalar projection. All other marked H-components disappear. The two coefficients differ by x: the interior and8/12 selections agree; removing a type4 scalar contributes1 and adding a type5 scalar contributes x.

Writing the second coefficient as J, the full actual-position tied identity gives

    xJ=1/2,    J=1/2.

The characteristic is odd, so J≠0 and x=1. Undoing normalization gives t5=t4. Equivalently, row multipliers−1 and x annihilate the common-H column, leaving right-side polynomial x−1 after normalization. This is an integer polynomial identity with no exceptional odd characteristic.

## Remaining exceptional-type8 boundary

Suppose m8=1,m12=0,m4≥2. Write the constant projections as t4=1,t5=x,t12=z. The effective R2 identity is(x−1)(Y+z−1)=0. In the x≠1 branch a nonzero fixed Y makes the three type8 projections equal, using the global no-opposite-pair lemma; the pure one-large theorem excludes this. The only possible nonconstant boundary has Y=0,z=1 and exactly one zero type8 projection. Two zeros are forbidden by the no-opposite-pair lemma, and the other two values a,b are nonzero.

The transfer lemma applies directly and forces x=1, contradicting the branch. Neither a=b nor a+b≠0 is needed in the two-profile argument itself. The preliminary four-profile relation(a−b)(x−1)=0 and exploratory bounded-minority sweep are unnecessary and are not part of this final proof. The x=1 branch is handled by the separate equal-active exceptional8 pool gate.

## Exact finite checks

`zero_cross_transfer_agent1.py` is a standalone standard-library verifier. It checks both zero types8,12, the32 binary gaps, all four ties and zero-position statuses, and the two formal x-polynomial sums. Its replay passed.

`ZeroCrossTransfer1.lean` contains six finite kernel computations using only `import Lean`, `by decide` and explicit integer/list definitions. It has no admitted theorem or native decision axiom. The exact source compiled and passed kernel replay plus all six named axiom audits in run49342882446; [the reproduction record](good-cross-zero-transfer-reproduction-agent1.md) states the exact scope and standard axioms. These checks certify the profile table and polynomial cancellation; the actual-position coefficient argument is the proof above.
