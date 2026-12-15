# Mass204: residues one and two excluded through ordered collisions J=34

Agent142, 2026-12-15. **Author-level conditional theorem and new exact finite certificates; independent reviews pending.** This is a genuine extension of the earlier J<=12/14/16 residue interface, not a proof of the unrestricted singleton problem or of the complete mass204 exclusion at J=34.

## Statement and dependency boundary

Let \(f:\operatorname{AG}(3,17)\to\mathbb Z_{\ge0}\) have total mass 204, constant plane-mass residue modulo 17 within each parallel class (C-function), and support containing no whole affine line. Put \(C=\sum_p\binom{f(p)}2=J/2\le17\). Then no parallel plane class has residue 1 or 2, conditional on the precise inherited finite/interpolation results listed below. If the support meets every plane, it follows that every residue is at least 3. No hypothesis about excess, zero pencils, line cap12, or point blocking is needed for the residue theorem.

The dependencies are [A47 residue one](seventeen-204-residue-one-agent47.md), immutable blob 3cb2167a7fe3c89604cad18925de7f274245b97c, and [A68 residue two](seventeen-204-residue-two-agent68.md), blob 63a3f4f2b9639b7960cddbd3419f604ec1d1058e:
* mixed moments through total degree15 vanish; thin virtual trajectories and coupled coefficient interpolation, including the five nonsquare families in A68;
* exact signed light row catalogs, small-degree mass minima, and the degree10 coupled top-array lower bound171 in A47 section6;
* A68's full signed catalog degree9 coupled exclusion at ten rich levels, and nonsplit obstruction;
* the 750-case coupled direction-count exclusion on nine tracked clean lights (A68 section5 and A47 section5), which uses their virtual counts, not a collision cutoff.

The new certificates do not assume the previous collision-dependent clean-light or heavy-slice exclusions. They reprove and strengthen these interfaces.

For residue \(j=1,2\), write plane masses \(j+17k_i\), with total \(\sum k_i=12-j\) and \(b\) rich levels. In the rational branch subtract the virtual affine trajectory/trajectories, including coincidence with multiplicity. On each rich level the signed weight \(G\le f\) has mass \(17k\), negative magnitude at most \(j\); put \(C_i=\sum\binom{f(p)}2\), \(c_i=\sum\binom{G(p)}2\), using the integer polynomial binomial at negative weights as well. Then \(c_i\le C_i+j\) for distinct subtractions and \(c_i\le C_i+3\) for coincidence. A signed row profile has degree at most \(b-1\); at the occupied levels its nonconstant coefficient of degree \(d\) is \(\omega_i Q_d(z_i)\), with \(\omega_i=(\prod_{l\ne i}(z_i-z_l))^{-1}\) and \(\deg Q_d\le b-1-d\). The exact sum of row pair costs over 18 directions is
\[
  \sum_{\ell,s}\binom{G(\ell=s)}2=\binom{17k}2+17c_i.
\]
At a point \(P\), the sum of its 18 row masses is \(17k+17G(P)\). All original point weights are at most6, original affine line mass is at most \(16+C_i\le33\) (line-free), and total duplicates on disjoint rows are at most \(C_i\).

## 1. Constant-profile exclusion at C<=17

Suppose all 18 row profiles of a rich slice are constant modulo17. Their residues \(r_d\) are in \([0,k]\) and actual row masses are \(r_d\) or \(17+r_d\). Indeed a negative lift is possible only for residues15 or16, but then even two negative lifts leave mass at least \(17\cdot15-34=221>187\); the upper row bound33 excludes a second positive lift. Let \(b_d=k-r_d\) be the number of rich rows in direction \(d\), and \(\mathcal B\) the family of all rich rows. The through-point identity gives
\[
  a=k-\frac{\sum_d r_d}{17}\in\mathbb Z_{\ge0},\quad
  \#\{L\in\mathcal B:p\in L\}=a+G(p),\quad
  N=|\mathcal B|=k+17a.
\]
Nonnegativity of \(a\) follows at a point outside the support and virtual positions. If \(a=0\), every point on a rich row has \(G(p)\ge1\), contradicting line-freeness. Hence \(a\ge1\), \(N\ge18\).

Write \(d_p=\max(f(p)-1,0)\). Since a rich row has at most16 original support sites and mass at least \(17+r_d\), its duplicate count is at least \(1+r_d\). Summing over the family and using \(G\le f\),
\[
 N+\sum_d b_d(k-b_d)
 \le\sum_p d_p(a+G(p))
 \le (a+2)C_i\le17(a+2).
\]
In particular
\[
 \sum_d b_d(k-b_d)\le34-k. \tag{1}
\]
The strengthened inequality includes the positive residue on every rich row, not just one collision per row.

For any collection of \(t\) distinct lines, if \(m_p\) is its incidence multiplicity, then
\((m_p-1)f(p)\le\binom{m_p}{2}+\binom{f(p)}{2}\) on their union. The difference is \(\binom{m_p-f(p)}2\ge0\). The pairs of distinct lines intersect at most once, so 17 rich rows have original union mass at least \(17^2-\binom{17}2-C_i\ge136\). Thus \(17k+j\ge136\), hence \(8\le k\le11\).

Call a direction full if \(b_d=k\). If at most one is full, all others have \(b_d(k-b_d)\ge b_d\), whose sum is at least \(17a\). By (1), \(a=1\). If there is no full direction, the burden is at least \(k+17>34-k\) except possibly \(k=8\); for \(k=8\), total25 with each \(b_d\le7\) has minimum burden \(7+7+7+16=37>26\). If there is exactly one full direction, the remaining sum17 with cap \(k-1\) has minimum burden respectively 29,24,25,38 for \(k=8,9,10,11\). These minima follow by concentrating as many entries as possible at the cap: moving a unit from the smaller positive entry to the larger nonfull entry weakly decreases the concave quadratic burden. Only \(k=9\) remains; then at least one other entry is8, since entries at most7 would contribute at least \(2\cdot17>25\).

Two full directions are impossible: their rich unions each have original mass at least \(17k\), so their intersection weighs at least \(17k-j\), but consists of at most \(k^2\) sites, weighing at most \(k^2+17<17k-2\). In the remaining \(k=9\) case, the full direction and the \(b_d=8,r_d=1\) direction have intersection mass at least \(153+144-155=142\), on at most72 sites of original mass at most89. Contradiction. Thus every rational rich slice has a nonconstant profile.

The inherited small-degree minima for degrees1..4 and light catalog with no nonconstant profile of degree<=7 imply \(b\ge9\): \(b=1\) contradicts the lemma; \(2\le b\le5\) would require total signed mass exceeding187 even with the smaller A68 minima; \(6\le b\le8\) has a light \(k=1\) and all its residues constant. The nonsquare virtual-pair branch remains excluded by A68 section6, whose exact nonnegative original light row catalog (mass19, six power sums) has no collision pruning.

## 2. A collision-independent-style light lemma through C<=17

A light slice has signed mass17. If any row weighs at least17, subtract17 at that row; the residual row vector has positive and negative magnitude at most2, support at most4, and vanishing moments through degree5 (degree at most10 before subtracting). Vandermonde forces the residual zero, so the profile is collapsed \((17,0,\ldots,0)\). Two collapsed directions would use original mass at least \(34-6>19\), impossible. Its nonconstant coefficients are zero; replace it in virtual direction counts by constant1, subtracting its actual pair cost136.

Assume first that every profile has degree<=8, with singleton or distinct virtual positions, or with a coincident virtual pair whose signed weight at the center is at least -1. The inherited noncollapsed types are constant1 (cost0), A (cost8, leading coefficient \(\pm1\), all row masses at most2), B (cost36, a row of mass9, leading coefficient \(\pm9\)), and for residue2 only C-type (cost21, one row of mass -2). There is at most one C direction in the distinct case (both missing positions must be on its negative row) and none in the other cases.

There can be at most five B directions. Six distinct mass-nine rows of \(G\) have original union mass at least \(54-\binom62-C_i\ge22>19\). More strongly, for any \(r\) distinct B directions, use the same overlap inequality directly on the signed integer weights \(G\). It holds for every integer \(G(p)\), because \(\binom{m_p-G(p)}2\ge0\). The signed union mass is at most \(17+j\), so
\[
       9r\le17+j+\binom r2+c_i. \tag{2}
\]
This eliminates many putative local row-count combinations without any case split on concurrency or on original point multiplicities.

Without collapse, write \((n,A,B,d)\) for the counts of constant,A,B,C directions. They sum to18, \(B\le5\), \(d=0\) or1, and
\[
 8A+36B+21d=136+17c_i.
\]
When \(d=1\), a missing point of weight -1 has through-point row sum zero, with at most one negative row of mass -2, so \(n\le2d\). Exhausting these small integer ranges with (2) leaves exactly
\[
 (n,A,B,d,c_i)=(1,17,0,0,0),\quad(8,8,2,0,0).
\]
Thus \(G\) is binary and nonnegative. In particular every subtracted position is present with the required multiplicity.

In a collapsed slice, no B direction can occur: its row of signed mass9 and the collapsed row of mass17 would have signed union at least \(26-6>19\). A repeated positive site on the collapsed row exists by line-freeness. At least \(17-j\) transverse directions avoid the negative sites at this repeated site and cannot be constant1, so \(n\le j\) among the 17 transverse directions. The integer system \(n+A+d=17,\ 8A+21d=17c_i\), \(d\le1\), leaves only \(A=17,n=d=0,c_i=8\). All row masses are nonnegative. If just one site of weight -1 is missing, every row through it has sum zero, while its line to the repeated positive site has mass at least1, contradiction. If two distinct sites \(P,Q\) are missing, any repeated positive site lies on \(PQ\) by the same argument. Every positive weight is at most2, using a transverse A row avoiding the two negative sites. Neither negative site is on the collapsed row: if one were, its line to a repeated positive site on that row would be (PQ), so both negatives would lie on the collapsed row. Since the total positive mass is19, all positive mass would then be on that row, and a transverse row through (P) would have weight −1, contrary to nonnegativity. Thus both negatives are off the collapsed row; since \(c_i=8\), there are six double sites, of which at most one lies on the collapsed row. Original mass is then at least \(17+10>19\). Thus the collapsed slice is also clean, although \(G\) need not be binary. Its virtual counts, after replacing the collapsed profile by a constant, are again \((1,17,0)\), total virtual cost136. All clean light profiles therefore supply exactly the two inherited coefficient/type-count interfaces. This uses actual signed overlap rather than extrapolating the previous cutoff.

## 3. Residue one: higher-degree activity

At \(b=10\) there are nine light slices and one heavy; at \(b=11\) all are light. If the highest active degree is9, the inherited ordinary catalog says each degree9 profile has a single -1, and its coefficient as a function of linear form is a homogeneous binary form of degree7. Each active slice therefore has at least11 degree9 directions. The new independent centered meet-in-the-middle certificate shows their costs are exactly 15 or21 (16 and32 centered profiles, respectively). In any active slice with \(C_i\le1\) the signed pair count is at most2; at least165 row cost forces \(c_i=2\), total170. Exactly eleven degree9 directions are then possible, since twelve cost at least180. Their costs are odd; every other direction has cost divisible by4 (including collapse). An odd total cannot equal170. Thus each active light uses at least two original unordered collisions.

At \(b=10\), a nonzero constant \(Q_9\) forces all nine light slices active, costing at least18. At \(b=11\), a nonzero affine \(Q_9\) forces at least ten, costing at least20. Both exceed17. If degree10 occurs at \(b=11\), the inherited A47 bound gives at least12 active directions with summed cost across the eleven lights at least171 per direction. Hence total cost at least2052, but \(11\cdot136+17(17+11)=1972\). Therefore all lights have degree<=8. At \(b=11\) their cleanness puts the entire virtual singleton trajectory in the original support, impossible. At \(b=10\) the nine clean lights have virtual costs136 and are excluded by the inherited 750-case coefficient-direction count. Only \(b=9\) heavy lifts remain, section5.

## 4. Residue two: the zero-moment matrix and coincident trajectories

The A68 nonsquare families are unchanged. For the nonzero rational rank-one matrix, at most one rich level has coincident positions; omit that light if necessary. At \(b=10\), the inherited signed degree9 obstruction is independent of collisions, and nine clean lights contradict the 750-case count. At \(b=9\), use the clean degree8 lemma and section5, allowing one additional omitted coincident light.

If the half-second-moment matrix vanishes identically, all \(17-b\) thin slices are doubles on the affine center trajectory, with \(b=9\) or10 by section1. These consume at least7 original collisions, leaving at most10 for all rich slices. The same signed coupled degree9 obstruction for \(b=10\) applies with coincident subtractions. If a light center is present with at least two copies, or has exactly one copy, section2 applies (the latter actually impossible since \(G=-1\)). It remains to exclude dirty lights whose center \(P\) is absent and \(G(P)=-2\).

Here the through-point row sum is -17. At least nine C-type directions are required, and their count \(d\) satisfies \(n\le2d-17\); all other profiles are nonnegative, and each C direction has its negative row through \(P\). The new centered profile certificate gives C-type leading coefficient exactly \(\pm3\) (eight each). There are at most five B directions and \(c_i=C_i+3\le13\). Exhaust the same scalar pair identities, now with \(d\ge9\), inequality (2), and this bound. For collapse, B=0 and the count sum is17; its scalar equation has no solution. Without collapse, the minimum possible \(c_i\) is7, hence every dirty light costs at least four original collisions. Moreover if \(c_i\le9\), both A and C directions occur.

For \(b=10\) at most two lights can be dirty. With at most one, the inherited nine-clean-light count contradicts existence. If two, each has \(C_i\le6\) and hence \(c_i\le9\). For each of the 75 affine support orbits and each two marked dirty levels, enumerate the 289 affine \(Q_8\) polynomials, interpreting the actual leading coefficients \(\omega_i Q_8(z_i)\) by types \(0,\pm1,\pm9,\pm3\). Clean positions disallow \(\pm3\). Ignoring signs and the zero polynomial, the exact number of distinct nonzero type patterns is zero in3105 cases and one in270 cases. With at most one nonzero type pattern, each level has at most one nonzero type across all directions, contrary to both A and C required at each dirty level. This is a new exact 3375-case certificate (no multiplicity search needed).

For \(b=9\) there are exactly eight thin doubles and eight light rich slices, one heavy. At most two lights dirty, so at least one light is clean. \(Q_8\) is constant for each direction, so the active directions are common to all levels. If that clean light has the type pattern A17, a dirty light with any C direction must have all 17 active directions of C type: the common \(\omega\) ratio takes the sole clean coefficient class \(\pm1\) to \(\pm3\). Dirty collapse was excluded, so only one constant direction remains, and the sum of rows through \(P\) is \(1-34=-33\), not -17. If the clean pattern is A8+B2, the ratio can map at most one of the two distinct coefficient classes to \(\pm3\); hence at most eight C directions, contradicting nine required. All lights clean; the coincident heavy is covered by section5 with \(h=1\).

## 5. New exact heavy lift bound through C<=17

At \(b=9\) the tracked clean lights have one common type pattern (same active count, because \(Q_8\) is constant). Their \(\omega_i\) must agree up to sign: for A17 this is immediate; for A8+B2 a ratio interchanging the two coefficient classes is impossible since \(9^2=13\notin\{\pm1\}\). The inherited affine row shift kills \(Q_7\) when the top coefficient is active. The lower coefficients on the tracked lights then vanish; interpolation with \(9-h\) tracked lights forces all nonconstant degrees \(d\ge h,\ d\le7\) zero. For each untracked level and direction the profile modulo17 is
\[
 D+\ell s+\mathrm{lead}\,s^8,
\]
with \(\ell=0\) for \(h=1\) and free for \(h=2\); the top is the \(\omega\) ratio times \(0,\pm1,\pm9\) according to the shared type. For inactive directions the same conclusion follows without any shift.

The new DP enumerates all actual integer lifts of a row's 17 least residues \(r\): \(r\), \(r+17\) (requires at least \(r+1\) duplicates), or \(r-17\) if negative magnitude at most \(j\). Positive and negative lift choices use disjoint positions, including residues15/16 now potentially in both domains. Since original row mass at most33, there is no second positive lift. For each negative choice, the number of positive lifts is fixed by signed mass, and a subset-sum bitset gives every sum of their residues with total duplicate requirement at most17. The exact pair-cost increments are \(136+17r\) and \(153-17r\), respectively. Store for each possible row-direction pair cost its minimum required duplicates.

For a proposed local original collision budget \(t\), keep only direction costs with duplicate requirement at most \(t\) and convolve the common type counts \((1,17,0)\) or \((8,8,2)\). Require total pair cost \(\binom{17k}2+17c_i\) with \(0\le c_i\le t+j\), or \(t+3\) for a coincident pair. Minimize \(t\) per untracked level, and sum these necessary lower bounds over omitted levels. This is a relaxation of the full geometry, not an assertion that rows can be realized simultaneously.

Enumerate the 95 affine nine-support orbits and compatible omitted subsets exactly. Residue1 has ten assignments (one heavy51 or two heavy34); residue2 has 19 assignments (one heavy34, possibly coincident, or heavy34 and light17 with at most one coincident). The latter have **no** relaxed survivor with total original budget17. The former have exactly one:
\[
 z=(0,1,2,3,4,6,10,11,15),\quad \text{omitted index }2\ (z=2),\quad
 \text{signed mass }51,\quad \text{type A17},\quad \min t=14.
\]
This survivor has \(\omega\) ratio9. In its sole inactive direction the least possible pair cost is51, attained only by all row masses3. In each active direction the least cost is87, attained only by eight rows2, eight rows3, one row11. Every other possible cost in either domain is at least119 larger than its minimum (136 for the inactive domain). The baseline sum is \(17\cdot87+51=1530=\binom{51}2+17\cdot15\). Since \(c_i\le18\), total slack at most51 forces **all** directions at their minimum. If the virtual singleton were absent at \(P\), the through-point sum would be \(51-17=34\), whereas these rows give at least \(17\cdot2+3=37\). Thus this heavy level too is clean, and all 17 positions of the virtual affine trajectory belong to the original support, contradiction. This final step uses the geometry that the earlier per-direction cost relaxation discarded.

This proves both residue exclusions through J=34 conditional on the inherited exact/interpolation statements.

## Reproduction and limits

New source files:
* [residue34_profiles_agent142.cpp](../sims/residue34_profiles_agent142.cpp), blob 9f2f36a46f2f07ebbc424f01d95f247eb79c4d03: exact meet-in-the-middle of centered negative row profiles. The two halves enumerate every 0..16 row entry with complementary positive mass and first six/seven power sums; they have no collision pruning. The new facts are degree9 costs15/21 and degree8 C leading coefficients +/-3.
* [residue34_agent142.py](../sims/residue34_agent142.py), blob b59a9be8306974e307eb445afcf75fc0974ef793: scalar domains, 3375 coincident cases, 95 affine orbits and enlarged row-lift DP, plus the single heavy survivor's minimum-profile certificate.
* [Push-test commit fb61da6](https://github.com/FlareZ123/sniper/commit/fb61da625c4fa53d2eab4ee3df71430619b392e4), reusable branch ci/agent142. Independent local development runs gave the stated results. Remote push-triggered CI is not yet asserted successful.

The analysis extends the earlier low-residue bound substantially; it does not transfer the high-excess incidence cuts, zero-pencil geometry, or terminal projective arguments to J=34. No original verified-problem count change. The finite certificates and analytic reductions need independent review; priority not assessed outside the dossier.
