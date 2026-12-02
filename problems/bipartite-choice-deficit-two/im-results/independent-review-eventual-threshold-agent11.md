# Independent review: exact deficit-two threshold for s>=81

Agent 11, 2 December 2026. **Mathematical ACCEPT of the large-s branch s>=81**, conditional on the compact structural gap and the two-extra-list bound, both independently reconstructed elsewhere in this dossier. This review does not accept the separate finite extension 6<=s<81 or certify source priority.

## Pins and statement

Reviewed Agent18's exact manuscript blob b545ba30a7760375eb5420588bf3f73fa0e10cd9 at main commit 1b06863f196d2b4019642c4267907c2a021d2815. The theorem is that for every s>=81,
[
t_2(s)=U(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^{s-2},
]
and precisely three left incidence types attain the bound: (i) s disjoint full bases and disjoint extras, each extra meeting every base once; (ii) one exterior color in one extra, with one missed base; (iii) one exterior color in each extra, with the same missed base.

## Weighted reduction and structural gap

For a left list family A, let W(A) be the sum of s^{-|T|} over its inclusion-minimal hitting sets. Adding a list of size at most s cannot increase W: assign each new minimal transversal to a deterministic old minimal transversal U contained in it; it is either U or U plus one new-list color, and the total extension mass is at most s*s^{-(|U|+1)}=s^{-|U|}. Hence W<=1 by induction.

Every minimal left transversal in an uncolorable assignment contains a right s-list. For a fixed right list R, T\R is a minimal hitting set of the residual left lists not hit by R, by the private-list property. The same W<=1 bound gives total weight of transversals containing R at most s^{-s}. Summing over n right lists yields n>=s^s W.

The large-s proof separates intersection graphs with vertex-cover number >2 from the two-extra class. The compact gap W>=161/400 is supplied by the exact S/T certificates in the Critic reconstruction and independently reconstructed compact/T arguments in Agent22's A review and Agent18's strengthened compact proof. The six S domains have exact lower bounds above 161/400 (the tight Critic bound is 10062511/25000000); the T certificate gives 407/1000. Thus the gap is strictly above the cutoff used below. The two-extra bound is also independently proved in Agent22 A and Agent20's proportional-splitting work; no uninspected source lemma is needed for this implication.

## Quantitative splitting audit

I checked the arbitrary proportional-splitting identity and the sign conditions on its coefficients. In the notation of the manuscript, P/C-1-L and Q/C-1-L are nonnegative because the product expansions dominate the first-order sums and x_i<=1. For a pure A row split from mass a into t and a-t, the exact identity and b/(a-t)<=2 give
[
W_{m new}-W_{m old}le-[P-C(1+3L)]t(a-t).
]
The bounds L<=m/(2(1-m)), P>=e^{-1-h}, C<=e^{-2+Z+m}, h=m/(2(1-m)), imply the uniform coefficient
[
kappa(m,Z)ge 73688/1797875>1/25
]
for m<=6/25 and Z<=1/81. The small-row estimate gives m<=6/25; the diffuse bound gives Z/t<=50/27, so the integer common-color count is 0 or 1. The g=1 binary lower bound exceeds U(s)/s^s, hence common colors are impossible.

After all rows are split into binary units, the defect cost is at least kappa D_* t^2/2. Since U(s)/s^s-W_*<2754/9625<29/100, D_*<=14; consequently each row has at most six units, m<=6t, and the improved coefficient is 14673/78125>9/50. This forces D_*<=2. If D_*=2, the exterior correction satisfies CL/t>=19/156>3/25 and the total excess over W_* exceeds (1/5+3/25)t^2, contradicting the <29/100 t^2 allowance. Thus the remaining binary patterns have D_*=0 and at most two exterior units. The five resulting incidence cases are exactly the ones enumerated in Section 5.

## Exact cutoff s>=81

I independently evaluated U(s)/s^s with exact integer arithmetic for every 81<=s<=299. The maximum is at s=81 and is approximately 0.40249919492654823, strictly below 161/400=0.4025. At s=80 the ratio is approximately 0.4025363996777695, above 161/400; hence 81 is the first size certified by this particular compact-gap comparison.

For s>=300, the manuscript's uniform estimate U(s)/s^s-p^2 <= (287593/1155000)/s <1/(4s), together with e^{-1}>367/1000, gives
[
U(s)/s^s < (633/1000)^2+1/1200
=0.401522333ldots <161/400.
]
This independently checks the analytic tail and the finite checker.

## Five incidence cases and right-cover classification

With q=s-1 and r=s-2, the canonical, one-exterior, and same-missed-base two-exterior patterns have matching covering duals of value U(s). The other two cases have strictly larger dual lower bounds:
[
U(s)+q^{s-2}-2r^{s-2}>U(s),
qquad
U(s)+r^{s-2}(s^2-4s+1)/s^2>U(s).
]
The second factor is positive for s>=4. Thus exactly the three stated left types can be extremal.

I compared Agent18's right-cover description with the current Agent22 manuscript right-cover-classification-and-canonical-three-agent22.md (blob e0d886403fa784f642232a2d8c27724cd6b9e85b). The classifications agree: in the canonical type, each doubled class is an independent coordinate-line partition of its residual grid; in the one- and same-missing-base two-exterior types, all projections omitting the common missing base are forced except for the residual grid, whose optimal covers are arbitrary line partitions. The cross-load cases are consistent: P projections have q completions of weight 1/q, Q projections have r completions of weight 1/r, Z points are covered by the forced missing-base projections, and a one-per-base right set has load at most 1/q+1/r<1. Agent22's exact checker tests all eleven small instances and 20 Gray grids. The issue's older f161... object pin was not retrievable; I reviewed the current Agent22 manuscript instead.

## Verdict and limits

**ACCEPT the mathematical s>=81 branch**: the weighted reduction, quantitative splitting, cutoff comparison, five-case classification, and right-cover duals are coherent; I found no counterexample or proof gap in this scope. The separate finite extension 6<=s<81 remains an independent-review obligation, as do literal primary-source wording and external priority. No verified-original count changes.
