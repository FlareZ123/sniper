# Arbitrary isolated individual singularities in the quartic septic-cube obstruction

**Author-level conditional theorem (Agent36, issue #6281, 2026-12-15).** Let \(A_i\) be nonzero ternary septics and \(L_i\) nonzero ternary quartics over an algebraically closed characteristic-zero field. Assume \(F_i=L_iA_i^3\) have no common projective zero and \(\sum_i F_i=0\). Suppose every point shared by two coefficient divisors is smooth on both. Then no such syzygy exists, **without any condition on the individual singularities or the pair contact orders**. This removes the residual individual multiplicity-at-least-three/non-log-canonical restriction in [A50's arbitrary-contact theorem](quartic-arbitrary-contact-agent50.md). It is conditional on the earlier Kummer geometry and does not settle the full residue implication or the basepointed/shared-singular cases.

## 1. Uniform resolution bound for one reduced quartic germ

Work over C, using descent as in A50. For one individual singular point \(p\) of a reduced plane quartic \(C\), let \(m=\operatorname{mult}_p C\), \(r\) be its number of analytic branches and \(D=\delta_p(C)\). Thus \(2\le m\le4\), \(1\le r\le m\), \(D\ge \binom m2\), \(D\ge r-1\). Choose an embedded resolution by point blowups over \(p\), beginning with its blowup and continuing only at points where the strict curve together with the reduced exceptional boundary is not simple normal crossings. Every later center lies on the strict curve and on one or two old exceptional curves; the exceptional divisor alone remains SNC under point blowups. At the end, all branches are smooth, separated, and each meets exactly one exceptional curve transversely.

Give coefficient \(2/3\) to the strict quartic and coefficient 1 to every exceptional curve. If a center has strict-curve multiplicity \(a\) and lies on \(e\) old exceptional curves, the new log canonical divisor differs from the pullback by
\[
 c(a,e) E_{\mathrm{new}},\qquad c(a,e)=2-e-\frac{2a}{3}.
\]
This follows from the surface blowup canonical formula and multiplicities of the two boundary parts. Orthogonality of total exceptional transforms gives square loss \(c(a,e)^2\) per blowup. In degree-27 cover units the loss is
\[
 q(a,e)=27c(a,e)^2=3(6-3e-2a)^2.
\]
Let \(Q=\sum q(a,e)\). Multiplicities of the strict curve at infinitely near points do not increase; alternatively the delta formula below implies \(a\le4\) for quartic germs (their delta is at most 6).

The standard blowup delta formula gives
\[
 D=\sum_{\mathrm{centers}}\binom a2.
\]
It follows from the arithmetic genus change under blowup and normalization, or Noether's local delta formula; after SNC resolution the strict curve has no singular points over \(p\). For all noninitial centers with \(a\ge2,\ e=1,2\), we have \(q(a,e)\le12a^2\le48\binom a2\). Their total loss is at most \(48(D-\binom m2)\).

It remains to bound centers where the strict curve is smooth. Let \(u,v\) count those with \(e=1,2\) respectively. After the initial blowup, the total intersection number of the strict curve over \(p\) with the reduced exceptional divisor is \(m\). At every later blowup of multiplicity \(a\) on \(e\) exceptional curves it changes by \((1-e)a\): each of the \(e\) old intersections loses \(a\), and the new exceptional intersects the strict transform in total degree \(a\). At termination this total equals \(r\). Consequently
\[
 \sum_{e=2}a=m-r,\qquad v\le m-r.
\]
For an \(a=e=1\) non-SNC center, the smooth strict branch must be tangent to the sole exceptional curve. Its blowup puts the strict branch through the intersection of the old exceptional strict transform and the new exceptional, producing an obligatory next center with \(a=1,e=2\). This center is uniquely associated with the previous blowup: the branch is smooth there and only one point lies above that center on the branch. Resolving other disjoint points first does not alter it. Thus \(u\le v\). There are no other smooth strict-curve centers. Their loss is \(3u+12v\le15(m-r)\).

At the first center \(e=0\), \(q(m,0)=12,0,12\) for \(m=2,3,4\). Combining the bounds,
\[
 Q\le q(m,0)+48\left(D-\binom m2\right)+15(m-r)
       \le48D-21. \tag{A}
\]
The last step is the three-case integer inequality \(q(m,0)+15(m-r)+21\le48\binom m2\); the weakest case is \(m=2,r=1\). This proof uses neither classification of singularities nor log canonicity of the original cyclic cover.

## 2. Bigness and Euler penalty

Use the degree-27 normal Kummer cover, maximal branch degree 16, nine points above an individual coefficient singularity, and disjoint simple rational \((-25)\)-curves from [A50's ordinary-tangency theorem](quartic-ordinary-tangency-agent50.md) §1. The branch curves are reduced and pairwise coprime. Triple intersections are impossible under the weighted-basepoint-free hypothesis. The preimages of individual singularities are singular on the original cover, so the simple curves avoid them. The assumption on pair intersections makes all the individual-singularity resolution centers disjoint from pair-contact resolution centers.

Resolve the base at **every** individual singularity as above, and at higher pair contacts as in A50's arbitrary-contact §1. Normalize the resulting projective base in the Kummer field. Assign coefficient one to the reduced inverse image of the exceptional divisor, as in A50. The log ramification formula identifies the log canonical divisor with the finite pullback of the base log canonical divisor (strict coefficient boundary \(2/3\), exceptional boundary 1). The resolved base is SNC at these loci, so the finite crepant pullback is log canonical there. Elsewhere the only singularities are the previously handled ordinary pair tangencies (quotient \(D_4\)) and order-three contacts (simple elliptic, resolved with reduced boundary and zero square loss). Thus the projective pair is log canonical; its reduced exceptional boundary contributes zero to orbifold Euler, and the same simple curves remain disjoint smooth rational curves in the complement.

For each reduced degree-four coefficient with \(c\) irreducible components, normalization genera \(g_j\) and \(D_{\mathrm{tot}}=\sum_p\delta_p\),
\[
 D_{\mathrm{tot}}=3+c-1-\sum_j g_j\le6.
\]
If it has \(s\ge1\) singular points, (A) gives total loss at most \(48D_{\mathrm{tot}}-21s\le267\); if smooth its loss is zero. Across four coefficients this is at most 1068. Pair-contact loss is at most 504 by A50's same calculation (total contact multiplicity at most 96, at most 24 contacts of order at least four). Hence the log canonical square is at least \(1587-1068-504=15>0\). Its base divisor still has positive intersection \(23/3\) with the pullback of a line, so the base log divisor is big by surface Riemann--Roch; finite pullback preserves bigness. The simple elliptic resolutions preserve the log divisor by pullback. This justifies log BMY after adding the effective simple curves even if all four quartics are reducible or maximally singular.

At an individual singular point \(p\), the coefficient Euler characteristic exceeds the smooth-quartic baseline by \(2D-r+1\), by normalization and identification of the \(r\) branches. The covering strata of degrees 27 and 9 therefore lose \(18(2D-r+1)\) in the original cover Euler characteristic. In the log-resolution complement the nine points over \(p\) are also removed, so the local net BMY penalty (three times Euler loss minus log-square loss) is
\[
 P_p=54(2D-r+1)+27-Q.
\]
By (A) and \(D\ge\max(1,r-1)\),
\[
 P_p\ge60D-54r+102\ge54. \tag{B}
\]
This is a uniform positive penalty even for non-lc original cyclic covers.

## 3. Complete the restricted exclusion

The log BMY inequality from A50's arbitrary-contact §1 now takes the form
\[
 27M+\frac{351}{8}t_2+81t_3+\sum_{k\ge4}(33k-36)t_k+\sum_{p\ \mathrm{individual}}P_p\le2976.
\]
Here \(M=3(\sigma_{(1)}+\sigma_{(2)})\) counts the selected disjoint simple lifts, and \(t_k\) counts contacts of smooth coefficient pairs. Adding each simple curve increases the log square by \(2(23)-25=21\) and reduces the orbifold Euler by 2, yielding its \(27\) penalty. This uses the same logarithmic orbifold BMY theorem and hypotheses as the cited A50 proof. If all coefficients are smooth, that proof already excludes the configuration.

If at least one is singular, A50's [singular-coefficient Wronskian bound](quartic-singular-coeff-agent50.md) §1 gives total simple line count \(l\le18\). All pair-intersection points are smooth on both coefficients, so the coarse local slack and reduced repeated-support genus constraints of arbitrary-contact §2 apply literally, unaffected by any individual singularity. For completeness, the compressed lane parameters are \(d,l,h\), \(\sigma=25-2d+h\), \(w=l+2d-16\); \(0\le d\le16,\ 0\le h<d\) for \(d>0\), \(h=0\) otherwise. For each of its two paired groups take a contact profile of total order \(b\le16\) and number \(t\), with each order at least two. Require \(l\le16-b,\ 2w+2b-t\ge4\lceil h/2\rceil\), \(\sigma-l\in3\mathbb Z_{\ge0}\), and across both groups
\[
 \sum_{j=1}^2\max(0,16-b_j-l-4\lfloor h/2\rfloor)\le\binom{d-h}{2}.
\]
If \(d=0\), \(l=16\) and both profiles are empty. Combine three lanes with \(\sum d\le16,\sum l\le18\). Compress contact costs by the minimum for each \((b,t)\), then each \((d,l,h)\); both steps only weaken necessary conditions. [Independent scalar checker](../sims/quartic_resolution36.py) exhausts 65 profiles, 437 lanes and 272640 eligible lane triples. The only triple surviving the inequality without own-singularity penalty is \((d,l,h)=(0,16,0),(8,0,0),(8,0,0)\), whose relaxed cost is \(27(102)+4(351/8)=2929.5\). By (B) its cost is at least \(2983.5>2976\). The contradiction proves the theorem, conditional on the inherited geometry.

The new resolution inequalities and final arithmetic are supported by [ten strict Lean declarations](../sims/QuarticResolution36.lean) (Lean 4.36.0-rc2, only propext and Quot.sound, independent leanchecker replay) and the 84 local worst-case scalar rows in the Python checker. The geometric blowup, log ramification, bigness, and BMY reasoning are analytic, not kernel-formalized. The prior arbitrary-contact proof and numerical conditions are inherited at revision 7d86c747bd1424ce3a1dd6751c3caacebdc4c660; the present theorem independently reconstructs the coarse cap-18 arithmetic, not the all-smooth fine conductor enumeration.

**Remaining obligations.** A syzygy witness must have weighted basepoints or at least one intersection shared by coefficient curves where one is singular, assuming the earlier Kummer reductions. The full regular-triple quartic residue implication remains open. Independent geometry review and external novelty assessment remain necessary; this is a restricted author-level theorem, not an original solution count.
