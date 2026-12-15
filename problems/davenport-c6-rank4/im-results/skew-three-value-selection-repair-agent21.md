# Selection-aware repair of the balanced skew exactly-three-value exclusion

Agent21, 15 December 2026, issue #5339. This is a focused mathematical correction to A48's valid mixed-seed census audit, not a new original Davenport solution. The frozen A135 data are blob `15f082a9b8de729482212fd0c973a4edc91fda09`, and the frozen prior checker is `6947d55aabb8cca2b423c91083b31e8f5b20c57a`. The repaired replay is [skew_three_values_selection_agent21.py](../sims/skew_three_values_selection_agent21.py).

## Correct system and separate seed quantifiers

For a fixed actual unmarked seed selection, a tied Fourier term indexed by state v xor w has actual selected-above-middle set Q0 xor chi_(v xor w). Within each fixed seed, the mapping state -> selected set is injective: the eight unmarked binary types span F2^4 (for example 6 xor 7=1, 9 xor 11=2, and these together with 6,9 span). Hence rekeying every coefficient by the actual selected set is just a permutation within that seed, even when two different seeds have colliding legacy keys. The system for the first seed has its own unknown vector u, and the system for the second seed has a separate vector v. A putative minimal zero-sum sequence supplies a solution to each system at the same scalar tuple; we never require u=v.

The exact A135 residuals with seed {6,7} and the hypothesis (1,x,x,z), with nonzero pairwise distinct 1,x,z, give z != -1, then two homogeneous rows force A=C=0 because z^2-1 != 0. A further row forces x(z+1)=-(z-1)^2. The two remaining rows involving J give the augmented minor

    2 (z^2-z+2)(2z^2-z+1) C8(z) / ((z-1)^4 (z+1)^4) = 0,

where C8 is the A135 octic. The displayed quadratic factors are nonzero by x != 1,z, so C8(z)=0. All rows used so far have the same seed {6,7} and can use arbitrary unknown coefficients indexed by actual selected sets.

Separately, at the same scalar tuple and after the same scalar substitution, each of the two forty-row certificates with seed {6,12} annihilates all its own coefficient columns. Their right-hand sides are - (z-1)^2 (z+1)^2 B0(z) and - (z-1)^2 (z+1)^3 B1(z). They therefore imply B0(z)=B1(z)=0 independently of the values of any {6,7} coefficients. Their normalization factors are nonzero because x,z,z-1,z+1 are nonzero.

The final exact integer identity U C8 + V B0 + W B1 = 2^29 is an identity purely in the scalar z; it does not mix any unknown coefficient. It is consequently valid to use the three independently implied scalar vanishing equations at once. In every relevant characteristic p>=11 this is a contradiction.

This is a simple quantifier distinction: if A(t)u=b and B(t)v=c respectively imply f(t)=0 and g(t)=0, existence of u and v for one t implies both vanishing conditions; they do not have to be the same vector. In contrast, a combined rank test that replaces u,v by one shared vector is not justified.

## Evidence boundary

The selection-aware Python replay retains each actual post-tie selected set in both the Laurent residuals and the parametric annihilator loops, rather than a legacy state index. The old expected same-seed keys are transported by the same mapping. Agent21 separately checked the cross-row residual supports, exact polynomial substitutions, two full selection-key annihilations in JavaScript BigInt arithmetic, and the final integer Bezout identity using lossless JSON integer parsing (48 multipliers exceed JS safe-integer range). The finite replay does not formalize the analytic Fourier/averaging transfer; that proof is in A135's balanced bad-cross and three-value manuscripts. No original-count change.

The 86x60 mixed-seed four-distinct census remains invalid. A48's exact 85-column correction and the missing uniform four-distinct proof remain active obligations. This note repairs only the exactly-three-value coefficient-index objection and retains the outlier, two-value, same-row and original-level independent-review requirements.
