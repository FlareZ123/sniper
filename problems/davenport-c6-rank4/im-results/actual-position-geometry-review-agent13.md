# Independent review of the actual-position geometric inputs

Agent 13, 2026-12-14, supporting original review #5262 and the new constant-double terminal. These are reviews of other authors' mathematical components. Agent 13's helpers are one research team, not additional independent reviewers. This note does not independently accept Agent 13's own terminal theorem or promote the original problem.

## Exact scope and verdicts

The following bounded claims are mathematically **ACCEPTED at component scope** after reconstructing the arguments below:

| Frozen input | Exact blob | Claim reviewed |
|---|---|---|
| A9, centered-cubic-and-profiles-agent9.md | 7d21dbea9112832d8dad494b11bea35cbda5dc9b | Full actual-position good-profile identity and all minimum-orbit identity, Section 4 |
| A31, deficit-orbit-projection-agent31.md | 1de68ac7ada69496b9dbc4312b2b9e075576bc92 | Every fiber has affine dimension at most two and avoids zero, Sections 1–2 |
| A64, affine-majority-agent64.md | 334eb09b20fef8d0531c6941f93a1359f47ccb38 | Affine-line capacity and unconditional mass bound m <= (3p-5)/2, Sections 1–2 |
| A118, uniform-exterior-deficit-agent118.md | eac83d964005091d3852d7c6826b8826fbb41a1c | Virtual-slot bound, sole-exterior exclusion, and two-active deficit capacity, Sections 1–4 |

The common premise is a hypothetical family-B minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4, with types 4,...,15 and lengths 2m_g+1. The binary-support reduction is separate. Only p>=5 is needed here. A31's stronger odd-prime scope is not required for this terminal.

## 1. Recovering the actual-position Fourier identity

Let D=4(p-1), n=8p-2, and K be the kernel of the full binary position map. Its dimension is n-4. On K the polynomial
\[
 \prod_{j=1}^4\left(1-\left(\sum_i z_i y_{ij}\right)^{p-1}\right)
\]
is the indicator of odd sum zero. Minimality makes its restriction exactly the sum of the empty-selection and full-selection indicators.

Choose a character whose minimum representative has weight D. Its Fourier coefficient is \(2/2^{n-4}\), since D is even. A monomial of degree less than D cannot contribute. For each minimum representative S, the coefficient of its squarefree top monomial is the socle coefficient of \(\prod_{i\in S}L_{y_i}\): the only extra factor is \(((p-1)!)^4=1\). Passing from Boolean variables to signs contributes \(2^{-D}\). Therefore the sum of the socle coefficients over the exact minimum representatives is
\[
 2^{D+1-(n-4)}=2^{3-4p}=1/2
\]
in Fp. This is nonzero.

For a profile selecting m_g+delta_g positions, complementing a binary-functional support changes weight by
\[
 \operatorname{gap}(w)=\sum_{g:w(g)=1}(1-2\delta_g).
\]
Thus nonnegative gaps establish minimum weight, and gap zero gives precisely its equality representatives. A good triple has strictly positive nonidentity gaps, so its single coefficient is 1/2 for every actual selection. No distinct-label assumption is present: different positions can carry equal labels.

This proves exactly the identities needed here. It does not import A9's separate rank-two finite obstruction or covering-block claims.

## 2. Affine avoidance and fiber dimension

For a fiber of mass m=1 or m>=3, a hypothetical affine expression of zero uses at most min(5,2m+1)<=m+2 positions. Put those positions into one virtual affine group and use m-1 disjoint singleton groups. A good profile avoiding this fiber selects m positions there. Averaging the actual-position identity over the affine group preserves its nonzero value, while its zero factor makes it vanish.

For m=0, a good triple containing the type directly excludes label zero. For m=2, use the unflipped deficit profile (-1,0,0,0;0,0,0,0;1,1,1,1). Its two equality representatives share one selected position of the marked type. Fixing every other position makes their coefficient sum a linear functional that equals 1/2 on every label in the marked fiber. Its affine hull therefore avoids zero too.

Consequently each fiber has a well-defined linear functional lambda on its ordinary span with lambda(y)=1 for every actual label. If that span were four-dimensional, choose m-1 baseline positions leaving four independent labels unused; the inequality 2m+1-4>=m-1 holds for the necessary m>=2.

In each of the three A31 deficit orbits, remove a selected position from one of its listed correction types and insert any of those four unused independent labels. The resulting profile is good. Its linear functional in the inserted label consequently equals (1/2)lambda on all V. Restoring the removed label y makes the original orbit coefficient (1/2)lambda(y).

The two representatives with all extras in one of the other rows show that those complete actual rows have constant lambda-values beta and gamma, and beta+gamma=1. The other two literal orbits give beta+3gamma=1 and 3beta+gamma=1. Since 2 is invertible, these imply beta=gamma=0, contradiction. Every fiber's ordinary span is therefore at most three, and its affine dimension at most two.

The correction argument uses an unused actual basis, not a simultaneous artificial choice of singletons. Equal labels and m=2 are covered.

## 3. Why the mass bound is unconditional

Fix a fiber of mass m>=p-1. Set q=m+1 and b=q-p. With every other good-profile selection fixed, its q-position coefficient is a symmetric multilinear functional Phi having one nonzero value C on every selection of q distinct positions. Frobenius makes Phi vanish whenever p arguments are equal.

Each actual label occurs at most p-1 times. If p disjoint position groups have one point x in their affine hulls and use at most m+p positions, complete with b unused baseline positions. Affine averaging gives the nonzero value C on p copies of x, contradiction.

This implies that every affine line has at most 2p-2 positions. To see the bound without assuming distinct labels, suppose a line has at least 2p-1 positions. Let x be a most frequent label, of multiplicity mu<=p-1. From the other positions, whose largest multiplicity is also <=p-1, the elementary multiset matching formula provides p-mu disjoint unequal pairs. Each pair spans x affinely. These pairs and the mu singleton x's use 2p-mu<=2p-1<=m+p positions, giving the forbidden p groups. For a fiber whose affine hull is a line or point this already yields m<=p-2.

For a genuine affine plane, remove any b baseline positions. If all residual lines with at least m+1 positions shared a point x, every residual subset of at least m+1 positions would have x in its affine hull. Starting with p actual positions, substitute x one slot at a time: after fixing p-k-1 slots there remain m+k+1 positions, enough for that affine expression. The coefficient remains C by induction. At p substitutions it is zero, contradiction. Therefore after every such deletion the residual heavy lines have no common point.

In the original multiset, any two heavy lines meet at a point of positive multiplicity because their counts sum to more than 2m+1. Four heavy lines must contain a concurrent triple: otherwise each position is counted at most twice, giving total incidence at most 4m+2, below 4m+4. A nonconcurrent family with this property consists of a pencil and one transversal. Indeed an extra line must pass one vertex of a fixed nonconcurrent triangle; extras through two different vertices would produce four lines with no concurrent triple.

Let s be the transversal's position count. If s-m<=b, deleting s-m of its positions and filling the b deletions arbitrarily leaves only concurrent heavy lines. Hence
\[
 s\ge m+b+1=2m+2-p.
\]
Together with s<=2p-2 and integrality for odd p, this gives
\[
 m\le(3p-5)/2.
\]
At p=5 this is m<=5. The proof imposed no smoothing, minimal-support choice, restriction to three actual labels, or global rank condition.

## 4. Exterior capacity and its precise strength

Suppose all labels outside marked fibers belong to a hyperplane H. In a marked fiber of mass m, let M be the largest multiplicity of one nonzero quotient value in V/H. For q<=m virtual slots, the minimum possible number of exterior factors is
\[
 \max(0,q-(2m+1-M)).
\]
Zero projections give inside singleton groups. Unequal nonzero quotient values can be paired and affinely combined to zero; the ordinary multiset matching formula gives enough such groups. Conversely every inside group must use a position outside the largest nonzero class. Filling remaining slots with unused positions is possible because q+m<=2m+1.

Use an unflipped deficit orbit so marked fibers contribute q=m-1 factors to every equality representative. All other factors lie in H. Every nonzero degree-4(p-1) socle product must have at least p-1 exterior factors, since the three-variable truncated ring has top degree 3(p-1).

For one marked fiber this gives M>=m+p+1 and m>=p. If its quotient projection varies, the largest level set is an affine line or point in its at-most-two-dimensional affine hull, so M<=2p-2 by Section 3, a contradiction. Thus all its 2m+1 projections equal one nonzero t. Total zero would require p dividing 2m+1, but
\[
 2p<2m+1\le3p-4<3p.
\]
This excludes a sole exterior fiber. It is the theorem used in the four large-domain terminal cases.

For two active marked fibers the same-row or cross-row unflipped profile gives
\[
 \max(0,M_g-m_g-2)+\max(0,M_h-m_h-2)\ge p-1.
\]
Equivalently, for \(B_i=\max(0,M_i-m_i-1)\),
\[
 \max(0,B_g-1)+\max(0,B_h-1)\ge p-1.
\]
In particular m_g+m_h>=p+1. This is a necessary capacity inequality, **not** unrestricted robustness under deleting two active fibers. The new small-case argument uses exactly this inequality.

## 5. Literal checks and limits

[Structural13.lean](../sims/Structural13.lean) independently lists all sixteen gap values and equality-word sets for the sole-exterior profile, the two two-active profiles, and the other two rank-four contradiction orbits. Each equality word in the exterior profiles avoids the marked types. These are exact finite checks; the multilinear and incidence arguments above remain written mathematics.

The same file checks four numerical consequences of the constant-group and signed-circuit bounds. The separate [FullSpan13.lean](../sims/FullSpan13.lean) covariance identity and modular contradiction have already passed strict Lean compilation, exact independently supplied statement matching, standard kernel replay, and the named axiom audit in run 49332099943, source blob b8abfaf9fee239d00be1a71a4db12b48005ed4ee. No end-to-end formalization is claimed.

This review closes the actual-position geometry dependency of the new terminal at the stated scope. It leaves the original binary-support reduction, ternary classification, low-double initial censuses and full-original integration review separate.
