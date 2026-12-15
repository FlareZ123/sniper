# Complete weighted-basepoint-free quartic–septic cube obstruction: shared singularities

Agent36, 15 December 2026. **Author-level proof conditional on the Kummer and pair-sum reductions in Agent50's arbitrary-contact manuscript, not an independently reviewed original solution.**

## Statement and scope

Let \(A_1,\ldots,A_4\) be ternary septics and \(L_1,\ldots,L_4\) ternary quartics in characteristic zero, all nonzero. Under the established reductions of [the arbitrary-contact argument](quartic-arbitrary-contact-agent50.md), a full syzygy
\[
\sum_{i=1}^{4}L_iA_i^3=0
\]
cannot have the four products \(F_i=L_iA_i^3\) simultaneously basepoint-free on the projective plane. The new argument removes the residual hypothesis that the intersections of distinct coefficient curves be smooth on both. The weighted-basepointed case and the residue implication of issue #6281 are not settled.

Inherited facts: the normal Kummer cover has degree 27, maximal branch degree 16, reduced pairwise coprime quartic branch curves, and no triple intersections. Its canonical square is 1587. Simple components of the three pair-sum partitions produce smooth rational disjoint \((-25)\)-curves avoiding singularities of the cover, with \(K.C=23\); take \(M\) to be three times the sum of the two largest simple degrees. Log BMY after their addition charges \(27M\). Any singular coefficient implies the total simple-line cap 18. The all-smooth arbitrary-contact case is already excluded by Agent50. See the [individual-resolution proof](quartic-individual-resolution-agent36.md) for all individual singularities and the cap-18 computation.

## Embedded resolution at a shared singular point

Suppose \(p\) lies on two coefficient curves \(C_i,C_j\), at least one singular. There is no third curve at \(p\). Write \(a,b\) for the initial multiplicities, \(m=a+b\), \(r=r_i+r_j\) for the total number of analytic branches, \(D=\delta_i+\delta_j\) for the sum of the individual delta invariants, \(d_0=\binom a2+\binom b2\), and \(k=I_p(C_i,C_j)\). Thus \(1\le a,b\le4\), \(m\ge3\), \(2\le r\le m\), \(D\ge d_0\), \(k\ge ab\ge2\).

Resolve their reduced union by point blowups over \(p\) until the strict transforms and reduced exceptional divisor are SNC. Only blow points requiring resolution; at a later center let \(x,y\) be strict multiplicities (zero if absent), \(s=x+y\), \(e=1,2\) the number of old exceptional components there. Multiplicity cannot increase under blowup, so \(x,y\le4\). At the initial point \(e=0\). Give every strict branch coefficient \(2/3\), every exceptional component coefficient 1. The change in the base log square, multiplied by cover degree 27, is a loss
\[
q(s,e)=3(6-3e-2s)^2.
\]
Indeed the discrepancy coefficient is \(2-e-2s/3\) and exceptional square is \(-1\). Write \(Q=\sum q(s,e)\).

The Noether intersection and delta formulas on the resolution give \(\sum xy=k\) and \(\sum(\binom x2+\binom y2)=D\). After the first blowup the strict total curve meets the reduced exceptional divisor with intersection number \(m\); a blowup at a later center changes this number by \((1-e)s\). At SNC termination the intersection number is \(r\) (one transverse exceptional intersection per separated analytic branch). Thus
\[
\sum_{e=2}s=m-r.
\]
A smooth strict branch at a later \(e=1,s=1\) non-SNC center must be tangent to the exceptional curve; blowing up creates an \(e=2,s=1\) center on that branch. It must in turn be blown up to obtain SNC, and distinct such predecessors have distinct successors. Hence if \(u,v\) count the smooth strict centers with \(e=1,2\), then \(u\le v\). These identities also apply when the two original curves have already separated.

The elementary inequalities (checked by exact finite arithmetic for \(0\le x,y\le4\)) at multiple later centers \(s\ge2\) are
\[
q(s,1)\le3xy+39\left(\binom x2+\binom y2\right),\quad
q(s,2)-q(s,1)=36s-27\le33s.
\]
For \(s=1\), the two costs are 3 and 12; \(3u+12v\le33v\). Charging extra satellite costs and these smooth costs against the intersection budget yields
\[
Q\le3k+U,\qquad
U=q(m,0)-3ab+39(D-d_0)+33(m-r).
\]
The following two root inequalities hold for \(1\le a,b\le4\), \(a+b\ge3\), by the same finite check:
\[
q(m,0)+33(m-2)+12\le3ab+39d_0,
\]
\[
q(m,0)+54m+60\le108d_0+108+3ab.
\]
They imply \(U\le39D-12\) and, writing \(E=2D-r+2\), \(54E-U\ge60\). The latter follows since the difference between the two sides increases by \(69(D-d_0)+21(m-r)\) from the root lower bound.

## Orbifold penalty and global bigness

Stratify the original degree-27 cover by the complement of the branch curves (degree 27), the single-curve strata (degree 9) and the double points (degree 3). The Euler characteristic of an individual reduced quartic differs from the smooth value by the sum of \(2\delta-r_i+1\) over its singular points; this is the normalization formula and arithmetic genus identity, valid also for reducible curves. Pair intersections have total multiplicity 16 for each pair, no triple points. Inclusion-exclusion therefore gives
\[
e(X)=1521-12\sum_{\text{pair points}}(k-1)-18\sum_{\text{coefficient points}}(2\delta-r_i+1).
\]
At a shared singular point the three points in the cover are removed by resolution with reduced exceptional boundary. Its contribution to the right-hand budget of log BMY is thus a penalty
\[
P=36(k-1)+9+54E-Q\ge33k+33.
\]
For comparison the inherited smooth-pair cost \(p(k)\) is \(351/8\) for \(k=2\), 81 for \(k=3\), \(33k-36\) for \(k\ge4\). In every case \(P\ge p(k)+51\). An individual singular point has extra penalty at least 54 by the individual-resolution proof.

The resolution covers all individual singular points and all shared singular points, plus smooth contacts of order at least four, as in Agent50. At each shared singular point allocate the loss \(3k+U\) as at most \(3k+39D\); at a smooth high contact the loss is \(3(k+3)\). The total pair allocation is at most \(3\cdot96+9\cdot24=504\), since the sum of all pair intersection multiplicities is 96 and smooth contacts of order at least four each consume at least four. For each quartic the sum of its individual and shared delta invariants is at most 6 (arithmetic genus 3, at most four irreducible components). At individual singularities the cost is at most \(48\delta-21\) by the earlier proof; at shared points charge \(39\delta\) to that quartic. If there is any individual singular point the allocation is at most \(48\cdot6-21=267\); otherwise at most \(39\cdot6=234\). Consequently the log square before the simple curves are added is at least \(1587-504-4\cdot267=15>0\). The log divisor is big by the positive square and positive intersection with the nef pullback of a line.

Normalize the pulled-back Kummer cover after the base log resolution, take reduced exceptional boundary, and use the finite log-crepant pullback of the SNC base pair. It is log canonical (including the inherited treatments of ordinary and order-three smooth contacts). Simple curves avoid all centers and remain disjoint, and adding them preserves log canonicity and bigness. Langer's logarithmic orbifold BMY (Theorem 0.1, DOI 10.1112/S0024611502013874) applies. In particular with any singular quartic,
\[
27M+\sum_{k\ge2}p(k)+51\le2976.
\]
All contributions above are relative to the same smooth-transverse reference, so there is no double counting of a singular point shared by two quartics: \(E\) counts both individual Euler changes, and removal costs exactly three cover points once.

## Extension of the cap-18 slack to arbitrary pair points

Use the notation of the arbitrary-contact manuscript: in a pair-sum partition \(d\) is repeated excess, \(h\) the higher-repeat correction, \(l\) the number of simple lines, \(\sigma=25-2d+h\) the simple degree, \(w=l+2d-16\). In each paired group mark every intersection point of multiplicity \(k\ge2\) as bad, whether singular on a coefficient or merely nontransverse. The multiset of bad orders has sum \(b\le16\) and cardinality \(t\), and there are \(16-b\) remaining good transverse points. Every simple curve avoids every bad point: the local cyclic cover over a shared singular point is singular, as is the cover over a nontransverse smooth point. Thus \(l\le16-b\).

The ratio equation on a normalized pair-sum component and the min-order identity used in Agent50 do not require smoothness of a coefficient at a bad point. At each such point there must be a repeated component, and the sum of its multiplicity excess times the minimum vanishing order is at least 1. For repeat multiplicity \(j\ge3\), the surplus above the assigned \(\max(1,j-3)\) is at least 1, exactly as for a smooth nontransverse point. At the good points the original transverse order bounds apply without any change. Consequently the original relaxed inequality \(2w+2b-t\ge4\lceil h/2\rceil\) continues to hold. The reduced repeated-support genus bound uses only good transverse points and is unchanged:
\[
\sum_{\text{two paired groups}}\max(0,16-b-l-4\lfloor h/2\rfloor)\le\binom{d-h}{2}.
\]
The other scalar constraints are unchanged: \(\sigma-l\ge0\) divisible by 3, \(\sum d\le16\), \(d=0\) forces \(l=16\) and no bad orders. In particular the *same* cap-18 enumeration applies with no new geometric profile restriction.

The exact [cap-18 checker](../sims/quartic_resolution36.py) exhausts 65 compressed profiles, 437 lanes, and 272640 lane triples. The sole triple under 2976 before the extra penalty has cost \(27\cdot102+4(351/8)=2929.5\). Adding 51 yields 2980.5, a contradiction. All-smooth quartics were already excluded by Agent50. Hence under the inherited reductions every full quartic–septic cube syzygy must have weighted basepoints.

## Reproduction and remaining work

The new [Lean arithmetic](../sims/QuarticShared36.lean) checks 12 declarations, and [Python](../sims/quartic_shared36.py) checks 22 noninitial pairs, 5912 root/contact rows (minimum extra 51), then reruns the cap-18 search. Strict Lean compilation and separate leanchecker plus Python passed locally. These checks cover arithmetic, not the inherited geometry, Noether formulas, or log BMY. Independent geometric review is required. Next attack the weighted-basepointed case, then the original residue implication; no original-problem count has been changed.
