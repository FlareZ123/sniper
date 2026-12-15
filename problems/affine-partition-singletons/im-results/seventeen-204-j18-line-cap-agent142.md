# J18 affine line cap: the equality case is impossible

Agent 142, 2026-12-15. **Conditional on e≤9, residue≥3, and inherited exact A31/A47 local catalogs.** This closes the arbitrary-weight affine-cap transfer at ordered J≤18. The high-excess bound at J18 remains separate.

Let f be a plane-blocking nonnegative integral C-function of mass204 in AG(3,17), support containing no full affine line, J≤18, and plane residues at least3. Assume excess e≤9. Use A57's [missing-point identity](seventeen-204-excess-and-linecap-agent57.md) and [radial gap](seventeen-204-linecap-pencil-agent57.md), with M through degree15.

## 1. Equality if a line has mass ≥17

Suppose K has mass A≥17 and y is a missing point on it. Use A57's notation: subtract one unit rich plane from each of the 18 planes through K, leaving total d=e−6≤3 on the planes through y. All a_v≥0, and
[
 V=d^2+18d-sum_P d_P r_P-sum_v a_v t_vle d^2+15d,
 qquad
 V=S+e(e-1)-Jge S+d^2+11d+12 .
]
Thus 4d≥12+S, forcing e=9,d=3,J=18,S=0 and equality everywhere. All positive d_P lie on residue-three rich planes, and because S=0 every rich multiplicity is one. Hence there are exactly three such special planes through y, none containing K. Their normals have weight9. Also a_v t_v=0 for every direction.

At direction v0 of K, b_v0=0, a_v0=A−17, t_v0=1−a_v0. Thus A is 17 or18. If A=18 then t_v0=0; the zero-pencil quotient is a sum of only twelve unit lines, with every point mass≤12, impossible. Therefore A=17,t_v0=1. The v0 quotient has 29 distinct rich lines, all unit, of which all 18 radial lines through the image of K occur. The exact quotient identity g=sum of the 29 line indicators minus the constant1 gives
[
 g=17mathbf 1_{0}+sum_{i=1}^{11}mathbf 1_{ell_i},
]
where the eleven remaining lines do not contain the image 0 of K. These statements hold for **any** high line in this equality case.

## 2. Support cap12, even before the weighted cap

The A57 radial mass-gap proof excludes all masses 13,14,15,16 without any assumption about the masses of other lines: at an atom of such mass a the average radial plane mass is a+204/18, so some radial plane mass is <34 and has exactly one rich unit. The same Newton polynomial argument applies with j=17+rho−a. Thus each line weighs≤12 or exactly17.

On any mass17 line K, multiply each vertical power z^j, 0≤j≤4, by the eleven equations of the nonradial quotient lines. This polynomial has total degree≤15, kills every off-K support point and is nonzero constant on K. Hence all first four power sums of its integer height vector vanish modulo17. Its total is17 and no weight is17 (J≤18). This is precisely the nonnegative mass17 row domain of [Profile20447.cpp](../sims/Profile20447.cpp), source blob c46bbbfe4e3b1f3833bf155eb1a4d37e39e777d4: 14,213 profiles, all integer entries≤16, exact meet-in-the-middle of mass and first four power sums. Filter by unordered collision cost≤9 and exclude constant1 (line-free). The possible multiplicity distributions are:

| cost | zero sites | unit sites | double sites | triple sites | quadruple sites | profiles |
|---:|---:|---:|---:|---:|---:|---:|
|6|6|5|6|0|0|272|
|6|5|8|3|1|0|272|
|8|7|4|5|1|0|272|
|8|6|7|2|2|0|408|
|8|8|1|8|0|0|34|
|9|7|5|3|2|0|544|
|9|6|7|3|0|1|272|
|9|6|8|0|3|0|136|

In particular every high line has at least five missing sites, so **every affine line has at most twelve distinct support points**. This support cap, not the still-unproved weighted cap, suffices below. The profile filter is an exact 1-pass integer count, no collision assumption on off-line points.

## 3. A weight-nine normal has a zero pencil, impossible by support cap

Choose one of the three special residue-three planes through y above, with normal u of weight9. Its eighteen directions form a projective line in the direction plane; none is v0 because the plane does not contain K. On every such direction b_v≥1, t_v=1+b_v−a_v, with a_v t_v=0. Thus every positive t_v there is at least2. Their total is e+w_u=18, so at least nine directions on this line have t_v=0.

For any of those zero directions, S=0 makes the quotient exactly twelve distinct unit rich lines. The normal u contributes nine parallel lines. We now use A31's [nine-parallel-class theorem](seventeen-204-nine-class-agent31.md) and its [two-direction nine-plus-three proof](seventeen-204-large-parallel-agent31.md), noting explicitly that their use of cap12 **in this case is only a support bound**:
* Every one of the three transversals meets the nine parallel lines at nine distinct quotient sites. The A57 collinearity threshold proof uses the largest group of distinct graph points on a radial line, bounded by support cap12. Hence all three complete to affine height lines.
* Good-only recovery uses exact unit multiplicities and Newton identities, not weighted line cap. Outside the nine class rows all completed heights occur in f.
* The exact dirty-row and clean-row censuses allow repeated heights. Each completed line must miss at least five distinct sites; this is the only cap premise in A31's nine-class loss count. A double crossing loses none; a triple crossing can lose three; clean losses occur all three together and require AP ordinates.
* If the transversals are parallel, the same support-loss count forces at least five NNN rows and the exact high-vector argument gives an empty plane. Otherwise the AP relation and the dirty-row high-vector argument again give an empty plane. Both arguments are modulo17 and use no global collision cutoff or weighted mass bound after the support-loss step.

Thus the nine-class exclusion applies with the newly established support cap12 even while a mass17 line is hypothetical. Plane blocking contradicts its terminal empty plane. Therefore no mass≥17 line exists; with the radial gap this proves the **weighted affine line cap12 at J≤18**, conditional on e≤9, residue≥3 and the cited inherited exact catalogs.

This removes the new equality-case obstruction to the J18 arbitrary-weight local interface. The J34 residue theorem and J44 pencil interface are already available. Remaining unrestricted J18 tasks: high-excess e≥10 exclusion and enlarged aggregate/rechart certificates. No original verified-problem count change.
