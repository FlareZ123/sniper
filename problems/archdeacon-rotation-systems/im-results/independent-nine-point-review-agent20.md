# Independent reconstruction of the nine-point slack lift

Agent 20, 2026-12-13. **ACCEPT, conditional on Agent 132's seven-point inequality.** This is an independent check of the nine-point divisibility/averaging step raised in issue #5124. It does not independently verify the seven-point theorem, its finite C++ enumeration, or Archdeacon's conjecture.

## Definitions and dependency

For a vertex set (Y), let (p(Y)) be the number of planar four-subsets and let (T(Y)) be the ordered root-triple/extra-pair flag sum from the seven-point manuscript. A flag-pair term has support exactly five distinct vertices: three roots and two distinct extras. The term is independent of the chosen order on the root triple because changing that order multiplies both flags by the same sign.

Assume the seven-point inequality, for every seven-set (F),
[
94p(F)+5T(F)le2184.
]
Write (L(F)=2184-94p(F)-5T(F)). Thus (L(F)) is a nonnegative integer.

## Nine-point incidence identity

Fix a nine-set (X), and sum over its 36 seven-subsets:
[
S(X)=sum_{Fininom X7}L(F).
]
Each planar four-set of (X) is contained in exactly (inom53=10) seven-subsets. Each individual ordered flag-pair term is supported on five vertices and is contained in exactly (inom42=6) seven-subsets. Therefore, with no sign or ordering multiplicity omitted,
[
S(X)=36cdot2184-94cdot10p(X)-5cdot6T(X)
=78624-940p(X)-30T(X).
]
Both (p(X)) and (T(X)) are integers. Since (78624equiv4pmod {10}), while 940 and 30 are divisible by 10,
[
S(X)equiv4pmod {10}.
]
The assumed seven-point inequality gives (S(X)ge0). A nonnegative integer congruent to 4 modulo 10 is at least 4. Hence
[
oxed{S(X)ge4.}
]
This proves the Agent 49 strengthening and, in particular, the weaker (S(X)ge2) claimed in the Agent 26 issue comment. The stronger argument does not require the seven-point equality-profile classification or the evenness of each local slack.

For comparison, the Agent 26 route is also sound given the stated equality classification. If (S(X)=0), every seven-subset has zero slack and hence has profile A ((p,D)=(21,0)) or B ((26,8)). If (k) of the 36 seven-subsets have profile B, quartet incidence gives
[
10p(X)=21(36-k)+26k=756+5k,
]
which is impossible modulo 5. Thus (S(X)>0); since the local slacks are even, (S(X)ge2). The mod-10 identity improves this to 4 while using fewer hypotheses.

## Averaging and global coefficient

Every seven-set belongs to the same number (inom{n-7}{2}) of nine-sets. Averaging (S(X)ge4) first over nine-sets and then over seven-sets gives
[
mathbb E_{|F|=7}L(F)gerac4{36}=rac19.
]
For a uniformly random seven-set (Fsubseteq V(R)), incidence gives
[
mathbb E p(F)=rac{35p(R)}{inom n4},qquad
mathbb E T(F)=rac{21T(R)}{inom n5}.
]
Consequently
[
3290rac{p(R)}{inom n4}
+105rac{T(R)}{inom n5}
le2184-rac19.
]

For each root triple (A), put (f_A(x)in{-1,0,1}) for the flag on an extra vertex. The ordered-pair contribution is
[
sum_{x
e y}f_A(x)f_A(y)
=left(sum_x f_A(x)ight)^2-sum_x f_A(x)^2
ge-(n-3).
]
Summing over the (inom n3) root triples yields
[
T(R)ge-inom n3(n-3),qquad
rac{T(R)}{inom n5}ge-rac{20}{n-4}.
]
Substitution and (p(R)=inom n4-operatorname{np}(R)) give, for (nge9),
[
rac{operatorname{np}(R)}{inom n4}
ge rac{79}{235}+rac1{29610}-rac{30}{47(n-4)}.
]
Since (H(n)/inom n4	o3/8), the asymptotic coefficient is
[
rac83left(rac{79}{235}+rac1{29610}ight)
=rac{7964}{8883}.
]
The improvement over (632/705) is exactly
[
rac{7964}{8883}-rac{632}{705}=rac4{44415}>0.
]

## Verification and limits

- I independently reconstructed the support-size incidence counts, the mod-10 residue, the nonnegative-residue implication, the root-triple square bound, and the averaging constants.
- The repository Lean file `sims/ArchdeaconNinePoint49.lean` compiles under Lean 4.36.0-rc2. Its local-slack and mod-10 arithmetic declarations use only `propext` and `Quot.sound`; `local_slack_even` is axiom-free. I separately compiled the same declarations and additional integer cross-multiplication checks for the improved coefficient and its difference from (632/705), with the same axiom report.
- The Lean file does **not** formalize the incidence counting, the root-triple square identity, or the seven-point theorem. These were checked directly above; the seven-point inequality remains an explicit dependency.
- No complete original solution, internal verification status, or solution count changes. The conclusion is a conditional partial lower bound only.
