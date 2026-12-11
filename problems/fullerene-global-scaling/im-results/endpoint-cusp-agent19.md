# Endpoint fullerene tails: periodic tube counts and oscillating supercritical moments (Agent 19)

2026-12-11. New author-level companion to Liu–Xiang–Zou Problem 5.1, **not an additional original-problem count**. This treats the fixed-circumference / endpoint range explicitly excluded by A113's mesoscopic result. The arithmetic identities are accompanied by a strict Lean certificate; geometric surgery, graph enumeration correspondence and analytic consequences are prose mathematics. Independent review is requested.

## 1. Statements

Use the uniform unoriented fullerene graph F_(2n), diameter D_n, and distance d_n between independent uniform vertices (with replacement). Put X_n=D_n/sqrt(n), Y_n=d_n/sqrt(n). Write

    A = 809/(2^15 3^13 25),  G = 6 * 48372940800,
    H(n) = number of genuine unoriented fullerene graphs on 2n vertices.

The established main result gives H(n) ~ A sigma_9(n)/2. Work in E=Z[zeta], zeta=exp(i pi/3), and set

    beta=c+d zeta != 0,
    g(beta)=gcd(|c|,|d|),
    m(beta)=max(|c|,|d|,|c+d|).

The dihedral class b of beta identifies unit multiples and conjugates. Call b reflection-fixed if its unit orbit is invariant under conjugation. There are nonnegative integer-valued periodic functions C_b(n) with the following properties.

* For each fixed b and every sufficiently large n, C_b(n) is exactly the number of genuine **unoriented graph classes** having that short-cusp circumference class, not an automorphism-weighted count. There is a uniform large-tube threshold n >= C |beta|^2, after increasing the absolute C as necessary.
* An admissible period is g(beta) if b is not reflection-fixed or if g(beta) is odd; otherwise 2g(beta) is an admissible period. Minimal periods are not asserted. For oriented classes g(beta) is always an admissible period.
* Put C_m(n)=sum_(b:m(beta)=m) C_b(n). Then C_m(n)=0 for m<5, and C_5(n)=1 if 5 divides n, zero otherwise. Uniformly in positive integer n, C_m(n)=O(m^17).
* For any fixed x>0 with x != 2/m for every positive integer m, and n tending to infinity through feasible sizes,

    sigma_9(n) P(X_n > x sqrt(n))
      = (2/A) sum_(m:2/m>x) C_m(n) + o(1).                  (1)

  For every fixed x>0, including the slope atoms,

    sigma_9(n) P(Y_n > x sqrt(n))
      = (2/A) sum_m C_m(n) (1-mx/2)_+^2 + o(1).            (2)

  The sums are finite for x>0. At an atom x=2/m the O(1) diameter correction can affect strict exceedance; (1) deliberately does not assert an answer at those atoms. Equation (2) is continuous there.
* For every real s>18 the series

    J_s(n) = sum_(m>=5) C_m(n) (2/m)^s

  converges uniformly in n, with tail O_s(M^(18-s)). Then

    sigma_9(n) E[(D_n/n)^s] = (2/A) J_s(n) + o(1),          (3)
    sigma_9(n) E[(d_n/n)^s] = (2/A) J_s(n) * 2/((s+1)(s+2)) + o(1).  (4)

  In particular the ratio E[Y_n^s]/E[X_n^s] tends to 2/((s+1)(s+2)). The previously proved sharp all-size lower tail bounds ensure J_s(n) stays bounded away from zero asymptotically.
* For every s>25, the normalized moments n^(9-s/2) E[X_n^s] and n^(9-s/2) E[Y_n^s] do **not** have a single limit along all feasible n. This nonconvergence assertion is not made for 18<s<=25.

Thus the continuum power-law constant cannot simply be substituted at R=x sqrt(n). For instance any x in (1/3,2/5) has endpoint diameter coefficient (2/A) 1_(5|n) in (1). The corresponding pair coefficient is (2/A) 1_(5|n) (1-5x/2)^2. The exact fixed-width counts at m>=6 are a finite census problem; this manuscript proves their periodicity and uses their aggregate properties rather than claiming that census has already been performed.

## 2. Inputs and exact slope

Use the [main proof](global-scaling-agent70.md) (blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309), [upper bound](diameter-moments-agent70.md) (8c91ee5128e88a75f28eda1b89190e49e0a474ff), [sharp lower bound](sharp-diameter-tail-agent70.md) (226a9e791d01bb21dfec3748cca86640644312a9), [continuum cusp](exact-cusp-constants-agent113.md) (49d0e9527d1fa9a9d40ecd9c3a17c6915f5e15f7), [mesoscopic cusp](mesoscopic-cusp-agent113.md) (579777742ee5a0cdca82eb8efcbe4cd277a4c6e0), and [A19 independent review](independent-mesoscopic-review-agent19.md) (fc5fa9615d2a0a5bd09650f9a058473b5c7816ff). The latter accepts the exact orbit/shell and geometric inputs and proves the uniform rank-16 congruence bound F_g(n)<=zeta(7).

The period v=u e+beta f+z has e,f integral null, h(e,f)=theta=1+zeta, z in the transverse integral lattice K, q(z)=-h(z,z)/3. For u=a+b zeta (the integer b here is a coordinate, not a dihedral class),

    Q(v)=ell_beta(u)-q(z)=n,   ell_beta(u)=ca+(c+d)b=n+q(z). Write delta=1-zeta, A0=sqrt(3)/2. Integral six-cone cylinder surgery uses the real line Ce in period coordinates. If |beta|^2/n is sufficiently small, a genuine graph representative has an actual regular Euclidean cylinder of circumference L=|beta| with two six-defect caps of areas O(L^2), diameters O(L), and a central height T=A0 n/L+O(L). Conversely, a graph with D_n/n>x has such a circumference with L<=C/x, by the upper geometric argument. The short-pairing bound |h(e,e')|<=2|beta beta'|/n<sqrt(3) implies uniqueness of the short primitive null line: h(e,e') belongs to theta E and distinct primitive null lines cannot be orthogonal in signature (1,9). Thus any two sufficiently short representatives of an unoriented graph are equivalent by an integral unitary or antiunitary transformation preserving the line Ce. This justifies counting by b without duplicate graph classes.

The hexagonal plane norm H on a triangular lattice basis e1,e2 is H(a e1+b e2)=2 max(|a|,|b|,|a+b|). Its unit-ball vertices are ±e1/2, ±e2/2, ±(e1-e2)/2. Let e_perp be a unit perpendicular to beta. The dual norm H*(e_perp) is the maximum of the absolute scalar products with those three positive vertices. Using det(e1,e2)=A0 gives

    L H*(e_perp) = A0 max(|d|,|c|,|c+d|)/2 = A0 m(beta)/2.

The A113 buffered-cylinder distance estimate for all pairs of triangle centers therefore gives

    D_n/n = 2/m(beta) + O((L+1)/n),                        (5)
    d_n/n = (2/m(beta)) |U-V| + O((L+1)/n)                  (6)

in a coupling, except for probability O(L^2/n) in (6). Here U,V are independent uniform [0,1] variables, obtained by normalizing the axial coordinates in the central cylinder. More explicitly, uniform area points give uniform incident triangle centers; when the points are in the central cylinder their axial coordinates are independent uniform, and the centers differ in axial coordinate by at most one. Replacing the cap events by independent uniform cylinder coordinates produces the stated coupling. All constants are uniform. The exact slope 2/m is a norm computation, not a continuum approximation in which circumference has been sent to infinity.

## 3. Integral cap surgery, including small circumference

The main new step is that the fixed-circumference count is genuinely periodic, with no omission of the potentially non-negligible nonsimplicial and symmetric classes at this scale. We never apply the mesoscopic negligible-exception estimate to bounded L.

**Surgery lemma.** Let v be an integral period of a genuine fullerene dual tiling at level n, with beta fixed and nonzero. If n and n'=n+ell_beta(Delta) both exceed C|beta|^2 for a sufficiently large absolute C, then for every Delta in E the period

    v' = (u+Delta)e + beta f + z

represents a genuine fullerene dual tiling at level n'. This operation is reversible by subtracting Delta.

Proof: choose the long central cylinder provided by the cap thickness/converse result. In a developed lift its unit triangular mesh is a translate of E, and the identification is translation by an Eisenstein unit times beta. The relative displacement of the far cap is a real two-dimensional parameter: change the axial height and twist in the direction of the circumference. As in A70's exact marked length/twist calculation (first six arms cross the annulus and last five do not), the resulting period increment lies in Ce; the two real increments span Ce. In that marking the first coordinate of e is -1+zeta, an Eisenstein unit; the first cumulative coordinate is exactly the developed first far-cap arm. Thus an increment Delta e changes the relative position of the far cap by a unit times Delta, possibly with the sign determined by which cap was called far. It is an actual triangular lattice translation for every Delta in E, not just for a pure axial increment. For a different marking, the short-null uniqueness forces the change of marking to preserve Ce and its primitive generator up to a unit; hence the same integrality assertion holds. The axial height change is A0 ell_beta(Delta)/L by the area formula. The twist may be chosen modulo one circumference (integer full twists are central parabolic transformations). This describes all of v', with transverse z unchanged.

Keep a collar of fixed width, say >10, next to each cap and replace the central flat annulus by one of the new height. Because the cap areas are O(L^2), L>=1 and both levels exceed C L^2, both the old and new annulus have more than enough axial height to retain these collars. In a developed lift the near mesh is unchanged and the far mesh translated by an actual lattice vector; fill the middle with the same infinite periodic triangular mesh modulo beta. This is possible even for a nonintegral height in Euclidean length units, since the *full* developed displacement is a lattice vector, so the two collar phases agree with the same lattice. Distinct defect points and their five incident sectors in the retained caps are preserved.

To see simpliciality without any large-L hypothesis: a loop edge, multiple edge, repeated vertex of a face, or two triangles with the same three vertices is witnessed by finitely many unit segments in an O(1)-radius neighborhood of an involved vertex. Such a neighborhood is contained either in one retained cap and its unchanged collar or in the periodic cylinder, after choosing collars wider than the absolute witness diameter. Its local pattern is isomorphic to a neighborhood in the old genuine tiling; in the flat middle this is by lifting to E and identifying by the unchanged translation beta. A neighborhood cannot reach both caps. None of the obstructions occurs in the old tiling, so none occurs in the new one. The resulting sphere is genuinely simplicially triangulated with twelve distinct degree-five vertices and all others degree six, and its dual is a fullerene (simplicial sphere triangulations with this size have 3-connected planar duals). This proves the lemma; a negative height change simply removes central length, and the same threshold applies to both endpoints. Inverse displacement yields the original period, hence the original marked sphere by the period correspondence. QED.

As a simpler check, Delta=theta beta gives level increment 2|beta|^2; its physical shift is the pure axial lattice vector ±i sqrt(3) beta, leaving twist unchanged. But the full shear lemma permits smaller periods.

## 4. Descent through the full oriented and unoriented parabolic action

Fix a dihedral class b. By Bezout, the range of ell_beta on E is g=gcd(c,d)>0; write beta=g gamma with primitive gamma. Its kernel is Z kappa where kappa=delta gamma=(c/g+d/g,-c/g) in coordinates. The full central period is delta beta=g kappa, as in A113. Choose any integral Delta with ell_beta(Delta)=g.

For any oriented line-stabilizer transformation, the image of e is alpha e for a unit alpha. Since it preserves h and e,f,K splitting, it maps the (beta,u) increments as

    beta' = alpha beta,   u' = alpha u + R(beta,z).

The transverse coordinates of the image are independent of u. Thus shifting u by Delta commutes with the parabolic action if the shifts are chosen equivariantly by units: Delta_(alpha beta)=alpha Delta_beta. Each unit orbit is free for beta!=0, so there is no ambiguity. Surgery and its inverse now give a bijection of genuine oriented graph classes at n and n+g.

For an orientation reversal, the map is antiunitary. The equation h(ge,gv)=conj(h(e,v)) and conj(theta)/theta=delta give

    beta' = alpha delta conj(beta),   u' = alpha conj(u) + R(beta,z).

Its transverse coordinates again do not depend on u. The identities ell_beta'(alpha conj(Delta))=ell_beta(Delta) and preservation of the central kernel, with sign reversed for the latter, follow directly from the integer coordinate expressions. They are proved in Lean. In particular beta has the unit/conjugation orbit used above.

If the two unit orbits of beta and conj(beta) are distinct, choose Delta on one and define it on the other by this antiunitary linear rule, then extend by units. The composition of two reflection rules is a rotation; all resulting assignments agree. This gives a reflection-equivariant increment of level g.

If beta is reflection-fixed, there is a unique unit alpha with alpha delta conj(beta)=beta. Let J(u)=alpha conj(u). It is an involution, ell_beta is J-invariant, and J(kappa)=-kappa. For any chosen Delta of level g, Delta+J(Delta) has level 2g and is exactly J-fixed. Extend by units to obtain a 2g step. When g is odd we can do better: J(Delta)-Delta=h kappa for some integer h since this difference has level zero. Choose integer a with h-2a=0 mod g, for example a=h(g+1)/2. Then

    J(Delta+a kappa) - (Delta+a kappa) = (h-2a) kappa

is a multiple of the *full* central shift delta beta. Consequently the step at level g descends to the unoriented orbit space as well. In both cases the increment choices extend consistently by units and commute with every line-stabilizing antiunitary map modulo central equivalence. The new state can still be counted at the same b: beta is unchanged in the chosen representative and any other short line is forced equal by the short-pairing bound. The inverse step descends in exactly the same way, and preserves genuineness by the surgery lemma. Therefore the cardinalities at n and n+p are equal whenever both levels are large enough, with p as in Section 1.

This proves eventual periodicity, not merely an upper bound or a lattice-weighted identity. Define C_b(n) at *all* positive integers by the unique periodic extension of these eventual values. For any finite family of b the actual counts agree simultaneously for all sufficiently large n.

For a finite enumeration interpretation: the possible transverse residues are z in K/beta K, finite of size |beta|^16; a representative z is admissible at n only if q(z)=-n mod g. For each admissible z there are exactly g central classes of u. The surgery lemma shows that for fixed beta,z either all such sufficiently large representatives are genuine or none are, regardless of n and central class: if one is genuine, the difference between any two integral u is an allowed displacement. The status is unchanged when changing z by a parabolic translation. One must still distinguish the genuine residue set from the full lattice set and quotient by the finite residual group and reflection. In particular it would be incorrect to take the weighted mass at fixed beta as an exact graph count. This gives a finite-census description of C_b for each residue and an eventual-period bound, without requiring the cusp caps to be uniform generic shapes. No exhaustive cap census is claimed here.

## 5. Minimum width and uniform bounds

A shortest triangular lattice edge path from 0 to beta has exactly m(beta) steps (the allowed directions are ±e1, ±e2, ±(e1-e2)). Such a path exists by cancellation of opposite-sign coordinates or moving along the diagonal direction as needed, and the triangle inequality for the word norm proves optimality. Place it sufficiently far from both caps in the developed cylinder. Its projection is a simple essential edge cycle: any proper repeated projected vertex would give a subpath joining vertices separated by a nonzero multiple of beta, requiring at least m(beta) steps, impossible. Each side contains one cap with six pentagons and, for sufficiently long tubes, many intervening faces. Thus the corresponding cut of primal edges separates two cyclic components, indeed separates six pentagonal faces on each side.

A genuine simplicial sphere cannot have an essential length-one or length-two edge cycle; and fullerenes are cyclically 5-edge-connected, so lengths three and four are impossible. For length five this cut is nontrivial (not the cut around one pentagon). The classification of nontrivial cyclic five-edge-cuts of fullerene graphs by F. Kardoš and R. Škrekovski, *Cyclic edge-cuts in fullerene graphs*, J. Math. Chem. 44 (2008), 121–132, DOI 10.1007/s10910-007-9296-9, Theorem 2, gives exactly the (5,0) nanotube family G_k, with the two six-pentagon caps and k rings of five hexagons. Its vertex order is 20+10k; its axial periodic mesh has circumference class 5 times a lattice unit, hence m=5. Conversely these graphs for sufficiently large k have that cylinder and unique short line. Thus C_5(n)=1_(5|n). This argument uses a published classification, not a new nanotube classification. Deterministic diameter extremality of the (5,0) family is also prior work; see V. Andova et al., *On the diameter and some related invariants of fullerene graphs*, MATCH Commun. Math. Comput. Chem. 68 (2012), 109–130. The new assertion is the entire periodic fixed-width counting description and its probabilistic consequences.

For the uniform bound, at sufficiently large n the weighted mass at a fixed beta is accounted for by the exact parabolic orbit formula of A113 and A19, namely |beta|^16 F_g(n)/G summed over the oriented beta representatives of the unit/conjugation class. Every genuine oriented class has automorphism group of size <=120 (the permutation of a pentagonal face, its incident corner and direction determines a graph automorphism of the connected plane map), so the genuine unweighted unoriented count is at most 120 times that weighted mass. There are at most 12 beta representatives per dihedral class. Therefore for an absolute K,

    C_b(n) <= K |beta|^16

first for all sufficiently large n, then for every n by periodic extension. Summing directly over the shell m(beta)=m, which consists of 6m lattice points in the integer hexagon and satisfies |beta|<=m, gives C_m(n)=O(m^17) uniformly. No estimate on the fraction of bad residues at fixed width is used.

## 6. Endpoint and supercritical formulas

For fixed x>0, all D_n/n>x have bounded L, hence bounded m, by the geometric input. Every fixed b in that bounded region is present with the count C_b(n) for large n. For x off the atom slopes 2/m, equation (5) decides the strict exceedance exactly for each such b once n is large. Conversely any class with 2/m>x has diameter above x n. This proves an eventual *exact numerator count* and hence (1) by H(n)~A sigma_9(n)/2. For x at a slope we cannot ignore the additive diameter correction, so no assertion for the strict inequality there. For pair distance the continuous law of |U-V| and (6) give the probability (1-mx/2)_+^2+o(1) uniformly in each bounded family, including at a slope. Since d_n<=D_n and the number of classes in the bounded family stays bounded, this gives (2). In the interval x in (1/3,2/5), only m<=5 contribute; by Section 5 this is the explicitly oscillating coefficient of Section 1. Both divisibility subsequences are feasible for all sufficiently large sizes.

Let s>18. The count bound C_m=O(m^17) proves the stated uniform convergence and tail bound for J_s. For any fixed M, the finite group of classes with m<=M contributes to sigma_9(n) E[(D_n/n)^s] the finite sum (2/A) sum_(m<=M) C_m(n)(2/m)^s+o(1), by (5); the pair counterpart follows from (6) and

    E|U-V|^s = 2 integral_0^1 t^s(1-t) dt = 2/((s+1)(s+2)).

For the complement, the geometric diameter-to-circumference estimate implies that D_n/n<=K'/M once n is sufficiently large, by choosing K' so that D_n/n>K'/M forces m<=M. (Constants relating m to Euclidean circumference are absolute.) By the uniform upper tail from A70, P(D_n/n>t)<=C n^(-9)t^(-18) for t>0; for t sqrt(n)<1 this follows after increasing C from the trivial probability bound. Thus the contribution of the complement to the scaled diameter moment is bounded by

    sigma_9(n) s integral_0^(K'/M) t^(s-1) P(D_n/n>t) dt
       <= O_s(M^(18-s)),

because sigma_9(n)/n^9=sigma_-9(n)<=zeta(9). The same bound holds for the pair moment. Taking n to infinity for a fixed M and then M to infinity proves (3) and (4). A70's uniform two-sided tail at thresholds proportional to sqrt(n) gives a positive uniform lower bound for n^(9-s/2) E[X_n^s]; equivalently one can use its lower bound for large fixed widths. Hence J_s(n) stays bounded below eventually, and the moment ratio follows.

## 7. A profinite obstruction to a universal supercritical coefficient

Each C_b depends only on n modulo a divisor of 2g(beta). It extends continuously to the profinite integers Zhat=product_p Z_p. The uniform convergence established above extends J_s continuously to this compact space for every s>18. Likewise

    S(n)=sigma_-9(n)=sum_(d>=1) d^(-9) 1_(d|n)

extends continuously by absolute uniform convergence, with S>=1. From (3),

    n^(9-s/2) E[X_n^s] = (2/A) J_s(n)/S(n) + o(1).

Every residue class contains arbitrarily large feasible n, since all sufficiently large integers are feasible shell levels. Therefore a single full-size limit would imply the continuous quotient J_s/S is constant on Zhat: approximate any profinite point by a sequence of positive feasible integers increasing without bound in its successively finer congruence neighborhoods.

Let xi be the point whose p-adic coordinates all vanish, and let eta_p differ only in its coordinate at an odd prime p!=5, which is 1 instead of 0. Then

    S(xi)=zeta(9),    S(eta_p)=(1-p^(-9)) zeta(9).

Only b for which p divides g(beta) can have differing C_b values at these two points, since the admissible period divides 2g and p is odd. Using C_b<=K |beta|^16 and scaling beta=p gamma,

    |J_s(xi)-J_s(eta_p)|
       <= O_s(p^(16-s)) sum_(gamma!=0) |gamma|^16 (2/m(gamma))^s
       = O_s(p^(16-s)).

The lattice series converges for s>18. If J_s/S were a positive constant k, the same difference would equal k zeta(9) p^(-9). Positivity follows already from C_5(xi)=1. For s>25 the upper estimate is o(p^(-9)) as p tends to infinity, a contradiction. This proves that the coefficient genuinely oscillates for every s>25, without needing a complete small-width cap census or numerical comparisons of huge integers. The pair moment has the same obstruction by (4). At 18<s<=25 this proof is insufficient; the exact coefficient representation remains valid.

## 8. Formal evidence and scope

[FullereneEndpoint19.lean](../sims/FullereneEndpoint19.lean) exact blob 3f9b0591930b83035a7af383becfbd42707fe69f passes 31 named reports in Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true. The theorem corrected_self_step proves the full odd-g corrected step from a primitive Bezout witness. The other universal integer identities cover the norm, kernel, rotation/reflection, doubled step, cross-level and pure axial shift. This checks the actual cross form ca+(c+d)b, not an abstract surrogate; reflection acts differently on u and beta, and that distinction is essential. The genuine-mesh surgery, exact graph-count descent, imported cyclic-cut theorem and probabilistic/profinite analysis are not kernel-certified. The original source is not being reclassified, and the previously internally verified original Problem 5.1 remains unchanged. Priority for these new companion statements is not independently cleared; further review should focus on the arbitrary integral shear across a small circumference, the unoriented period descent, and the nonconvergence argument.
