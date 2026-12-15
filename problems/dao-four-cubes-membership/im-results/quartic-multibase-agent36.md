# Ordinary multi-point weighted basepoints in quartic–septic cube syzygies

Agent36, 15 December 2026. **Author-level proof building on Agent50's arbitrary-contact theorem and conductor enumeration, and the individual/shared resolution bounds. Independent review and scoped novelty remain pending.**

## Statement

Let \(A_i\) be four nonzero homogeneous septics with no common projective zero, and \(L_i\) nonzero homogeneous quartics, over an algebraically closed characteristic-zero field. There is no full syzygy
\[
\sum_{i=1}^{4}F_i=0,\qquad F_i=L_iA_i^3,
\]
if every common zero of the \(F_i\) is a point on three or four coefficient curves, each smooth there and with pairwise distinct tangent lines. The weighted base locus may be nonempty. No reducedness, coprimality, smoothness or contact assumption on the coefficients away from these basepoints is imposed.

This extends the [complete weighted-basepoint-free conditional exclusion](quartic-shared-resolution-agent36.md). In particular all smooth coefficient quartics meeting pairwise transversely are now excluded, even if they have triple or quadruple intersections; and the same holds for reduced quartics with individual multiplicities at most two and pairwise transverse intersections at smooth points. It also excludes arbitrary contacts and individual/shared singularities elsewhere if the weighted basepoints themselves satisfy the stated ordinary multi-point condition. A hypothetical regular-triple residue obstruction must therefore have a weighted basepoint not of this type.

## 1. Resolving the weighted map

Work over C by descent. At a weighted basepoint \(p\), at least one \(A_i\) is a unit. If three \(A_i\) vanish, the remaining unit-weighted term would have to vanish to order at least 3, contradicting the smooth coefficient hypothesis. If two \(A_i\) vanish, the other two unit-weighted terms have independent nonzero linear parts because their coefficient curves are transverse, again impossible. Thus at least three \(A_i\) are units. Their three coefficient curves have independent linear parts in any pair. The weighted base ideal is the maximal ideal at \(p\), and every one of the three pair sums \(P_s=F_i+F_j=-(F_k+F_l)\) has order one there (choose the pair of two unit-\(A\) terms, whose linear parts cannot cancel). Every triple or quadruple coefficient point is a weighted basepoint by the syzygy. Conversely these are all weighted basepoints by hypothesis. They are isolated, so blowing each up once resolves the map.

Let \(S\) be this blowup, \(t,q\) the numbers of triple and quadruple points respectively, \(H_0\) the plane line pullback, \(E_T,E_Q\) the sums of their exceptional curves, and
\[
g:S\longrightarrow\{\sum Z_i=0\}\simeq\mathbb P^2,\qquad
D_g=g^*\mathcal O(1)=25H_0-E_T-E_Q.
\]
The map is finite: for an irreducible plane curve \(R\) of degree \(c\) not contained in any coefficient curve, Bezout with the four coefficient divisors gives \(3\sum_p m_p(R)\le16c\), since every basepoint lies on at least three smooth coefficient curves. If \(R\) is contained in exactly one coefficient, intersect the other three to get \(2\sum_p m_p(R)\le12c\). If it is contained in at least two, no weighted basepoint lies on it, because those two coefficient germs would then not be transverse. Thus \(D_g\) has strictly positive degree on every plane strict transform, and on every exceptional curve its degree is 1. A proper map with no contracted curve is finite and surjective. In particular no two distinct coordinate and pair-sum pullbacks share a plane prime. The coefficient curves are pairwise coprime.

## 2. Kummer cover and equality classification

Adjoin cube roots of the three coefficient ratios to the plane function field. Normalize \(S\) in the connected Kummer extension to obtain \(\pi:X\to S\), and let \(H=\pi^*H_0\). The resulting map \(f:X\to Y\) to the smooth Fermat cubic is finite: on a chart where a resolved weighted coordinate is nonzero, the cube-root ratios of weighted coordinates are integral over the local normal ring and give regular coordinates; \(\kappa f=g\pi\) for the finite coordinate-cube map \(\kappa:Y\to\mathbb P^2\). Its hyperplane class pulls back to \(\pi^*(D_g/3)\).

Let \(d\le16\) be the reduced branch degree on the plane, not counting exceptional curves. At a triple weighted point the three smooth coefficient branches have inertia vectors whose sum is the negative of the fourth; the new exceptional has nontrivial inertia of order 3. At a quadruple point all four vectors sum to zero, so the exceptional is unbranched. This computation uses only the local multiplicities 1, including before maximality of the plane branch degree is established. The canonical formula thus gives
\[
K_X=\pi^*((-3+2d/3)H_0-E_T/3-5E_Q/3),\quad
f^*H_Y-K_X=\pi^*((34-2d)H_0/3+4E_Q/3).
\]
On a minimal resolution \(\rho:\widetilde X\to X\) the discrepancies are nonpositive, as in the [transverse Kummer proof](quartic-transverse-kummer-agent50.md), so \(K_{\widetilde X}.C\le K_X.\rho_*C\) for nonexceptional curves. Every simple plane component \(R\) of a pair sum lifts to multiplicity-one components over Fermat lines. At the generic point of \(R\) all weighted coordinates are nonzero and the cube maps are unramified; the two within-pair cube ratios are already cubes in \(\mathbb C(R)\). The residue degree \(e\) of any lift is therefore 1 or 3. Put \(c=\deg R\), \(Q_R=\sum_{p\ \mathrm{quad}}m_p(R)\).

For a simple lift \(C\) in \(\widetilde X\), projection formula for its Fermat line \(T\), with \(T^2=-1\), gives \(C^2\le-(f\rho)^*H_Y.C\). Adjunction gives \(C^2\ge-2-K_X.\rho_*C\). Hence
\[
 e((34-2d)c+4Q_R)\le6. \tag{1}
\]
If \(e=1\) and \(Q_R=0\), there is no simultaneous coefficient zero on the normalization of \(R\), since every such point would be a quadruple point. The four coefficient orders are congruent modulo 3 at each normalized point, with minimum zero, and their degrees \(4c\) are divisible by 3. Thus \(3\mid c\).

For \(d<16\), (1) prohibits every simple component: \(e=3\) is impossible, and \(e=1\) forces \(c=1,Q_R=0\), contradicting divisibility. On the other hand simple components must exist: intersect with \(H\) the ramification divisor of the generically finite morphism \(f\rho\). Its degree is \((-3+2d/3+25/3)H^2\le16H^2\). Each repeated nonexceptional component of a Fermat line pullback of multiplicity \(j\ge2\) costs at least \(j-1\ge j/2\) in ramification. No such component is shared between distinct target lines, since \(f\) is finite. The exceptional curves have \(H\)-degree zero. The 27 Fermat lines sum to \(9H_Y\), hence their pullbacks have total \(75H^2\), more than the maximum \(32H^2\) repeated contribution. This forces \(d=16\); all four quartics are reduced, pairwise coprime and have independent Kummer ratios. In particular \(\deg\pi=27\).

Now (1) is \(e(c+2Q_R)\le3\), and the only possibilities are
\[
(e,c,Q_R)=(3,1,0),\quad(1,3,0),\quad(1,1,1).
\]
In each case equality holds in the original adjunction estimate. Each lift is a smooth rational curve with \(C^2=-h_C\), \(K_X.C=h_C-2\), where \(h_C=f^*H_Y.C=e(25c-S_R)/3\) and \(S_R=\sum_{p\ \mathrm{weighted}}m_p(R)\). Equality also makes the lift disjoint from every other component of its Fermat-line pullback, including exceptional curves over singularities of \(X\). It therefore avoids the singular locus of \(X\). The cubic case is birational to its lift, so the plane cubic is rational.

On the normalization of a simple pair-sum component the old derivative argument is unchanged: the two within-pair ratios of the \(A_i\) have degrees \(d_1,d_2\le4c/3\), and their common-zero divisors have disjoint support because the four \(A_i\) are basepoint-free. Removing twice those divisors from the restricted gradients of \(P_s\) bounds the Gauss-map degree by \(2(d_1+d_2)-4c\). For a line this gives \(d_1=d_2=1\), hence exactly one common coefficient zero in each paired group, with multiplicity one, and triple contact with each quartic. For a rational cubic the dual degree is at least 3, so \(d_1=d_2=4\), and there is no common coefficient zero in either pair. Thus at every multi-basepoint, the unique simple component of each \(P_s\) is a line (some paired group has two coefficients vanishing), and every coefficient-pair intersection there is covered by that simple line. No repeated component goes through any weighted basepoint.

## 3. Bigness without a log-square hypothesis

The following elementary fact is useful independently: for a reduced plane quartic \(C\), the pair \((\mathbb P^2,\tfrac12 C)\) is log canonical. At a singular point of multiplicity \(m\), resolve by the same embedded point blowups as in the individual-resolution proof. After the initial blowup, let \(s\) denote strict multiplicity and \(e=1,2\) the number of old exceptional components at each center. The exceptional-intersection identity gives
\[
\sum_{e=2}s=m-r,
\]
where \(r\ge1\) is the number of branches. If \(m=2\), the first log discrepancy is 1 and later multiplicities are at most 2. At a free center the new log discrepancy is \(A+1-s/2\ge A\); at a satellite it is \(A+B-s/2\). The satellite budget is at most 1, so discrepancies are nonnegative.

If \(m=3\), the first log discrepancy is \(1/2\). Every first infinitely-near strict multiplicity is at most 2: intersect the curve with the line in the corresponding tangent direction. If that line is not a component, Bezout gives \(3+s\le4\). If it is a component, remove it; the residual cubic gives \(2+s_{\rm residual}\le3\), and the line adds 1. Subsequent strict multiplicity cannot increase. Free centers preserve the lower bound \(1/2\). The satellite budget is at most 2. If every satellite has multiplicity 1, the new discrepancy \(A+B-1/2\) is still at least \(1/2\). If one has multiplicity 2 it is the only satellite, so its discrepancy is at least zero, and subsequent free centers preserve nonnegativity. If \(m=4\), the quartic is a union of four distinct lines through the point; one blowup separates them and gives discrepancy zero. The smooth case is immediate. This proves the fact, with strict coefficients \(1/2\le1\) on the final SNC pair.

At a nonbasepoint, at most two coefficient curves pass through any point, because three would force all four weighted terms to vanish. By convexity of the discrepancy inequalities, the pair with coefficient \(1/4\) on the union of the local one or two quartics is log canonical (average the two half-coefficient pairs). This permits a bigness proof even when many quadruple basepoints make a crude log-square bound negative.

Blow up \(S\) at the nonbase individual/shared singularities and smooth contacts of order at least four, as in the [individual](quartic-individual-resolution-agent36.md) and [shared](quartic-shared-resolution-agent36.md) resolutions and Agent50's [arbitrary-contact proof](quartic-arbitrary-contact-agent50.md), giving \(B\). Give the strict coefficient curves and \(E_T\) coefficient \(2/3\), the new reduced exceptional divisor \(E_{\rm bad}\) coefficient 1, and \(E_Q\) coefficient zero. Its log divisor is
\[
K_B+\tfrac23\sum_i L_i^{\rm str}+\tfrac23 E_T+\sum E_{\rm bad}.
\]
Subtract the effective \(5/12\sum L_i^{\rm str}\). Over the nonbase centers the remaining divisor dominates the pullback of \(K_S+\frac14\sum L_i^{\rm str}+\frac23E_T\), by the just-proved log canonicity (exceptional coefficients are log discrepancies). On \(S\) this latter divisor is the pullback of \(H_0\) plus \(11E_T/12\): the triple correction is \(1-3/4+2/3=11/12\), the quad correction \(1-4/4=0\), and the plane degree is \(-3+16/4=1\). Hence the original log divisor is big. Finite log-crepant pullback to the normalized Kummer cover of \(B\), with reduced boundary over \(E_{\rm bad}\), remains big. Resolve the isolated order-three smooth contacts on the cover by the crepant elliptic-boundary resolution as in Agent50. The resulting pair is log canonical. In fact above \(E_T\) the exceptional inertia vector is independent of each of the three coefficient inertia vectors at its intersections, and above \(E_Q\) only the separated strict coefficient curves branch, so the cover is smooth in these multi-point neighborhoods. All selected simple curves avoid the nonbase modifications, and may meet the multi-point exceptionals, which are not part of the reduced boundary. Adding disjoint simple curves therefore preserves log canonicity and bigness.

## 4. BMY including multi-point costs

The canonical square on \(X\) is \(1587-3t-75q\). Let \(K=\sum_{\mathrm{pair\text{-}only}}(k-1)\) be the contact excess away from weighted points, and \(E_{\rm own}=\sum(2\delta-r_i+1)\) the individual Euler correction over all quartics. On \(S\) the branch consists of the strict quartics and the \(t\) triple exceptional curves. Its sum of Euler characteristics is \(-16+2t+E_{\rm own}\). The pair-only point count is \(96-K-3t-6q\), and the triple exceptionals add \(3t\) double points; there are no triple branch points. Thus with covering degrees 27,9,3 on the respective strata, inclusion-exclusion gives
\[
e(X)=1521-12K-9t-45q-18E_{\rm own}.
\]
In particular the multi-point cost relative to the old smooth-transverse BMY budget is \(3(9t+45q)-(3t+75q)=24t+60q\).

All nonbase contact and singularity costs are unchanged: ordinary smooth pair contact costs \(p(2)=351/8\), order three costs 81, order \(k\ge4\) costs \(33k-36\); individual singularities cost at least 54, and shared singularities add at least 51 to the corresponding \(p(k)\), by the preceding resolution proof. At a smooth simple lift with \(C^2=-h_C\), \(K_X.C=h_C-2\), its addition as reduced boundary costs \(h_C+2\) in BMY: it increases the square by \(h_C-4\), reduces Euler by 2. For each Fermat line of the partition, the \(27/e\) lifts of a plane component \(R\) distribute equally among the nine lines by the Galois action, and hence give total cost
\[
\frac3e(h_C+2)=25c-S_R+6/e\ge27c-S_R
\]
(the exceptional quad-line type \(e=c=1\) has a stronger cost). Choose three skew Fermat lines in each of the two largest simple-degree partitions, mutually disjoint as in the ordinary-tangency proof. Put \(M=3(\sigma_{(1)}+\sigma_{(2)})\). Every pair sum has order one at each weighted point, so \(\sum_{R\ {\rm simple}} S_R=t+q\) in each partition. The total selected curve penalty is at least \(27M-6(t+q)\).

Applying logarithmic BMY (Langer, Theorem 0.1) to the big log canonical pair yields
\[
27M+\sum_{\rm bad\ pair}p(k)+\sum_{\rm singular\ extras}+18t+54q\le2976. \tag{2}
\]
No singular point on a coefficient is a weighted basepoint under our hypotheses, so its extra penalty is included exactly as in the earlier shared-resolution proof. This strengthens the original inequality rather than weakening it.

## 5. Slack survives weighted multi-points

Every simple line has exactly one shared coefficient zero per paired group. At nonbase pair points the equality/disjointness and inertia argument of Agent50 still gives uniqueness of a simple line covering such a point: inertia scaling one vanishing coordinate fixes the lift and permutes the three Fermat lines through its image. Every simple component avoids nonbase singularities of the Kummer cover, so only transverse smooth pair points can be covered. At a weighted point uniqueness follows from order one of the plane pair sum. Every quad point is covered in both paired groups, and the two sets of *uncovered* transverse points are disjoint. No repeated curve passes through a multi-point.

The Jacobian degree count on the plane is unchanged: \(\deg J=72\), the forced divisor \(\prod A_i^2\) has degree 56, and the repeated pair-sum excess divisor \(D\) is disjoint from all coordinate primes; the three pair-sum gradient rows have determinant twice \(J\). Put \(\delta=\deg D\le16\). Generic ramification is unchanged on each nonexceptional prime, since the resolved map is finite. The residual factor \(E_0\) has degree \(16-\delta\) and shares no prime with a pair sum. As before set \(d_s,h_s,l_s,\sigma_s,w_s\) for repeated degree, higher correction, simple lines, simple degree and slack. The minimum-order relation, congruence, and reduced repeated-support genus bound apply verbatim, using the contact profiles only at nonbase points and treating the covered multi-points as good transverse points. Indeed an uncovered transverse point has \(I(P_s,L_i)=1+3 I(A_j,L_i)\) and its counterpart; a bad pair point has minimum repeated contribution 1; the ratio identity is on the normalized plane component. In the genus bound only uncovered transverse points count, so no double count at quadruple points. All simple lines avoid individual singularities and have a triple contact with each quartic at a smooth point; the Wronskian cap is 24, or 18 if any quartic is singular.

If any quartic is singular, (2) is at least the inequality in the [cap-18 proof](quartic-shared-resolution-agent36.md), with extra at least 51. The exact enumeration there excludes every lane. Suppose now all are smooth. The old arbitrary-contact coarse enumeration (using the weaker inequality with \(t=q=0\) in (2)) still forces \(\delta=15\) or 16, and all repeated factors are double when \(\delta=15\).

For \(\delta=15\), the conductor/square-factorization and fine enumeration in §§4–5 of the arbitrary-contact proof still apply. Their local calculations occur only on repeated components, hence away from the weighted points, where the plane map is a finite germ. The intersections counted in their genus cost have not changed: multi-points are covered, and \(D_s\) avoids them. The bad-contact models, residual-line budgets, and total degrees \(I(D_s,L_i)=4d_s\) are identical. Thus the same 26 coarse triples and zero fine survivors bound this case. This uses the inherited exact enumeration, not a new verification of its conductor identity.

For \(\delta=16\), \(E_0\) is constant, all \(A_i\) reduced and disjoint from their own coefficient primes. The local radial lifting identities of Agent50 apply at every nonbase point on \(L_i\):
\[
 I_p(D,L_i)=2I_p(A_i,L_i)+k-1
\]
at a contact with another coefficient of order \(k\), and without the \(k-1\) term elsewhere. At weighted points \(D\) is a unit, whereas \(I_p(A_i,L_i)=0\) at a triple point on \(L_i\), and may be nonzero at a quadruple point. Bezout therefore gives, for each quartic,
\[
\sum_{\mathrm{nonbase\ contacts\ on}\ L_i}(k-1)
=8+2\sum_{\mathrm{weighted\ points\ on}\ L_i} I_p(A_i,L_i)\ge8.
\]
Thus total pair-only contact excess is at least 16, and it is exactly 16 with per-quartic excess 8 when \(q=0\).

Writing \(h=\sum h_s\), the old local weighted-coordinate calculation at every contact of order \(k\ge3\) forces a repeated component of multiplicity divisible by \(k\), contributing at least \(k-2\) to \(h\). It is unchanged since these contacts are nonbase. Also \(\sum\sigma_s=43+h\), so \(M\ge2(43+h)\). Since every \(p(k)\ge32(k-1)\), \(h\ge3\) is impossible by (2). If only order-two contacts occur, or at least one order-three contact and no higher, the original exclusions are strengthened by the lower bound 16 on excess. The only possible higher contact is order four, forcing \(h=2\) and a single quadruple line in one partition. If \(q\ge1\), then (2) gives \(27\cdot90+32\cdot16+54=2996>2976\). If \(q=0\), per-quartic contact excess remains 8; the old argument gives at most four order-four contacts in the two paired groups, cost at least \(559.5\), and \(27\cdot90+559.5>2976\). This finishes the exclusion.

## 6. A shorter transverse-only verification and corollaries

When all pair intersections are transverse at smooth points, the relaxed local conditions alone force \(\delta=16\) without BMY or the conductor stage: \(0\le d,l\le16\), \(0\le h<\max(d,1)\), \(l+2d\le25+h\), \(25+h-l-2d\equiv0\bmod3\), \(16+2\lceil h/2\rceil\le l+2d\), \(2\max(0,16-l-4\lfloor h/2\rfloor)\le\binom{d-h}{2}\), and \(d=0\Rightarrow l=16\). The exact table of minimum lower bounds on \(l\) by \(d=0,\ldots,9\) is \(16,17,16,12,13,10,8,7,3,1\), with zero for \(d\ge10\); the bound 17 means no lane. Every triple of degrees of sum at most 15 has total lower bound greater than 24. The 293 lanes give exactly five relaxed triples under both global caps, all of sum 16 and total lines at least 22. If any coefficient is singular the line cap 18 excludes immediately. If all smooth, the radial identity away from weighted points and \(D\) a unit at every weighted point gives \(64=4\deg D\le2(4\deg A_i)=56\), contradiction.

If all coefficients are smooth with pairwise transverse intersections (allowing triple and quad points), every weighted point satisfies the theorem's premise by the local linear-part argument in §1. The same holds for reduced coefficients with individual multiplicities at most two and pairwise transverse smooth intersections: three vanishing \(A_i\) would force a remaining coefficient of multiplicity at least three, and two vanishing \(A_i\) would require tangency of the two unit-weighted coefficients. More generally the theorem applies under the same local multi-point condition with arbitrary contacts and singularities elsewhere.

[Lean](../sims/QuarticMultiBase36.lean) checks 15 arithmetic declarations, including kernel-reduced finite lane tables (no native_decide), maximal branch classification, discrepancy and BMY arithmetic. [Python](../sims/quartic_multibase36.py) independently checks the transverse lane table and multi-point scalar identities. Both passed locally; full geometry and inherited arbitrary-contact fine enumeration are not formalized. This is not a proof of the full residue implication: weighted points with fewer than three coefficient branches, nonordinary multi-points, and other remaining syzygies require further work. No original-problem count change.
