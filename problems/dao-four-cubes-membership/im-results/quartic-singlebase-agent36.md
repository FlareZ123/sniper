# Single reduced common basepoint: ruled-surface Kummer exclusion

Agent36, 15 December 2026. **Author-level proof, independent review and scoped novelty pending.** This addresses the single reduced common-basepoint regime left by [A102's multiple-basepoint theorem](common-septic-multiple-basepoints-agent102.md); it uses the local BMY resolution estimates of the [individual](quartic-individual-resolution-agent36.md) and [shared](quartic-shared-resolution-agent36.md) singularity proofs and the equality mechanism of the [ordinary multi-point theorem](quartic-multibase-agent36.md). No original-solution count change.

## Statement

Let four degree-seven forms \(A_i\) have exactly one common projective basepoint \(p\), whose ideal is the maximal ideal in the local ring of the plane. Blow up \(p\), obtaining \(S=\operatorname{Bl}_p\mathbb P^2\), with plane line pullback \(H\), exceptional curve \(E\), and ruling class \(f_0=H-E\). Put \(L=7H-E,\ W=4H-3E\). Regard the \(A_i\) as sections of \(L\), hence jointly basepoint-free on \(S\).

There is no full syzygy
\[
\sum_{i=1}^4 M_i A_i^3=0,\qquad 0\ne M_i\in H^0(S,W),
\]
in which every common zero on \(S\) of the four weighted sections \(F_i=M_i A_i^3\) is an ordinary triple or quadruple point of the coefficient divisors, i.e. lies on three or four smooth coefficient germs with distinct tangents. In particular the weighted system cannot be basepoint-free on \(S\). There is no assumption on singularities or contacts away from these points. All assertions concern the resolved sections: plane \(M_i\) have order at least three at \(p\), and their resolved zero divisors include the residual exceptional multiplicities.

By A102's saturated full-syzygy reduction, a hypothetical nonmembership of the four-cube product in the remaining single reduced common-basepoint regime requires a full syzygy of this class with a *nonordinary* weighted basepoint on \(S\). This is a restricted necessary condition, not a proof of containment in the entire single-basepoint case.

## 1. The resolved weighted map is finite

Write \(D_i=\operatorname{div}(M_i)\) on \(S\). At an ordinary weighted point, three of the \(A_i\) cannot vanish, because the single surviving unit term would have to vanish to order at least three whereas its coefficient is smooth. Exactly two cannot vanish either, as the remaining two weighted terms have nonproportional nonzero linear parts. Thus at least three \(A_i\) are units, and their coefficient linear parts imply that the weighted base ideal is the maximal ideal. In each pair partition at least one pair consists of two unit \(A_i\), and its weighted sum has order one by transversality. Every pair sum has order one at each weighted point.

Let \(S'\to S\) blow up the \(t\) triple and \(q\) quadruple weighted points, with sums of exceptional curves \(E_T,E_Q\). The weighted morphism \(g:S'\to\{\sum Z_i=0\}\simeq\mathbb P^2\) has pullback of a line
\[
G=25H-6E-E_T-E_Q .
\]
Here and below \(H,E\) on \(S'\) mean total pullbacks. For a curve \(R\ne E\) on \(S\) of plane degree \(c>0\) and original multiplicity \(m\le c\), write \(n\) for the sum of its multiplicities at the new weighted points. If \(R\) is contained in no coefficient, intersection with \(\sum D_i\) gives \(3n\le16c-12m\); if contained in exactly one coefficient, intersect the other three to get \(2n\le12c-9m\). If contained in at least two, no ordinary weighted point lies on that common component. Hence \(G.R'>0\) in each case. For the original exceptional curve the analogous bounds are \(3n\le12\) or \(2n\le9\), hence \(6-n>0\). Every new exceptional curve has \(G\)-degree one. Thus \(g\) is finite and surjective (a positive-dimensional fiber would contain a contracted curve). No two distinct coordinate and pair-sum pullbacks have a common curve. In particular the \(D_i\) are pairwise coprime on \(S\).

## 2. Kummer normalization and maximality

Normalize \(S'\) in the connected extension adjoining cube roots of the three ratios \(M_i/M_4\); call the cover \(\pi:X\to S'\). It has a finite map \(h:X\to Y=\{\sum W_i^3=0\}\subset\mathbb P^3\), lifting \(g\) through the coordinate-cube map. On the chart of any nonzero resolved weighted coordinate, the cube-root ratios are integral over the local normal ring and give regular coordinates, so the lift is a morphism; finiteness follows from finiteness of the composite. We have \(h^*H_Y=\pi^*(G/3)\).

The reduced branch divisor on \(S\) has class \(dH-\mu E\) with \(d\le16\). Since it is a sub-divisor of \(\sum D_i\) and the ruling is nef, \(d-\mu\le(\sum D_i).f_0=4\), so \(\mu\ge d-4\). Ordinary triple weighted points yield branched exceptionals, of inertia order three (the sum of three coefficient inertia vectors equals the negative of the fourth); ordinary quadruple points yield unbranched exceptionals. These local statements hold before maximality since at the point the given smooth coefficient germs occur with order one. Tame ramification gives
\[
 K_X=\pi^*\bigl((-3+2d/3)H+(1-2\mu/3)E-E_T/3-5E_Q/3\bigr),
\]
and
\[
 h^*H_Y-K_X=\frac13\pi^*\bigl((34-2d)H+(2\mu-9)E+4E_Q\bigr).
\]

On the minimal resolution of \(X\) discrepancies are nonpositive (the negative definite exceptional intersection matrix and adjunction give this standard surface fact). For a multiplicity-one lift \(C\) of a nonexceptional plane pair-sum component \(R\) over a Fermat line \(T\), its residue degree over \(R\) is \(e=1\) or \(3\): the within-pair cube ratios are cubes in the function field of \(R\). Let \(c=\deg R>0,\ m=\operatorname{mult}_p R,\ Q_R=\sum_{q\text{ points}}\operatorname{mult}R'\). Projection to \(T\), whose square is \(-1\), gives \(C^2\le -h^*H_Y.C\); adjunction gives \(C^2\ge-2-K_X.C\) on the resolution. Thus
\[
 e((34-2d)c+(2\mu-9)m+4Q_R)\le6. \tag{1}
\]
If \(e=1,\ Q_R=0\), all coefficient orders on the normalization of \(R\) are congruent modulo three, and their minimum is zero (a simultaneous coefficient zero on \(S\) would be a quadruple weighted point). Therefore \(3\mid W.R=4c-3m\), i.e. \(3\mid c\).

For \(d\le15\), the expression without \(4Q_R\) in (1) is at least \(4c\). If \(2\mu-9\ge0\), this follows immediately; otherwise \(m\le c\) gives the stronger bound \(17c\) using \(\mu\ge d-4\). Hence \(e=3\) is impossible, and \(e=1\) would require \(c=1,Q_R=0\), contradicting divisibility. Yet simple plane components must exist: intersect the effective ramification divisor of the map from the minimal resolution to \(Y\) with \(\pi^*H\). Its degree is at most \(16(\pi^*H)^2\); a repeated component of a Fermat-line pullback of multiplicity \(j\ge2\) costs at least \(j-1\ge j/2\) in that divisor. Distinct target lines cannot share positive-\(H\)-degree components since \(h\) is finite. The 27 Fermat lines sum to \(9H_Y\), giving total pullback degree \(75(\pi^*H)^2\), more than \(32(\pi^*H)^2\) from repeated components. Consequently \(d=16\).

Maximality forces all plane coefficients reduced with disjoint prime supports. On \(S\) the only additional possible component is \(E\), with multiplicity at most one since each \(M_i\) has plane degree four and vanishes to order at least three at \(p\). This component cannot be shared, by finiteness. Thus all \(D_i\) are reduced, the branch divisor equals \(\sum D_i\), and \(\mu=12\). The Kummer ratios are independent because of their disjoint plane prime supports, so the cover degree is 27. Now (1) reads
\[
 e(2c+15m+4Q_R)\le6 .
\]
The only possibilities are \(m=0\) and \((e,c,Q_R)=(3,1,0),(1,3,0),(1,1,1)\). Equality holds in adjunction and projection for each, so all these simple lifts are smooth rational, with \(C^2=-h_C,\ K_X.C=h_C-2\), where \(h_C=e(25c-S_R)/3\) and \(S_R=\sum_{\rm weighted}\operatorname{mult}R'\). They avoid the singular locus of \(X\), being disjoint from all other components of their Fermat-line pullback including the exceptional curves of the minimal resolution. Distinct simple curves over the same Fermat line are disjoint by equality. Their plane components are lines or rational cubics avoiding the original point \(p\).

Let \(\sigma_s\) be the total plane degree of the simple components in each pair partition. The preceding ramification count gives \(\sum\sigma_s\ge43\), because the sum of \(H\)-degrees of all lifts over a plane curve equals its degree times \((\pi^*H)^2\). Choose three pairwise skew Fermat lines in each of the two largest-degree partitions, the six lines mutually skew as in [A50's ordinary tangency proof](quartic-ordinary-tangency-agent50.md). Write \(M=3(\sigma_{(1)}+\sigma_{(2)})\ge86\).

## 3. Log bigness, including ordinary quadruple points

Each \(D_i\) is a reduced divisor of ruling degree \(W.f_0=1\), so consists of one section and a finite number of distinct fibers. Indeed its unique horizontal irreducible component has normalization mapping to the base with degree one, hence is the image of a section of the ruled surface and is smooth. All other components are fibers, and the section meets them transversely. In particular each \(D_i\) is SNC and has arithmetic genus zero. Away from the weighted points at most two coefficient divisors meet, because any triple coefficient zero forces all four weighted terms to vanish. The local pair with coefficient \(1/2\) on their union is log canonical by convexity of discrepancies (average the two coefficient-one SNC pairs).

Resolve the nonbase bad coefficient intersections as in the individual/shared resolution proofs, with reduced boundary on the exceptional curves, and leave the ordinary order-two quotient and resolve the order-three elliptic contacts as in A50. For bigness on the base, let \(B\to S'\) be the chosen point blowups away from the weighted exceptionals, with sum \(E_{\rm bad}\) of reduced exceptionals, and let \(D_i'\) be strict transforms on \(B\). **Add also the unbranched quadruple exceptionals with coefficient one**. The resulting base log divisor is
\[
 \mathcal L=K_B+\tfrac23\sum D_i'+\tfrac23 E_T+E_Q+E_{\rm bad}.
\]
After subtracting \(\tfrac16\sum D_i'\), local log canonicity of the half-coefficient pair implies that the remaining divisor dominates the pullback of \(K_S+\tfrac12\sum D_i\) plus the effective triple correction \(E_T/6\). The quadruple correction is zero, since \(1-4/2+1=0\); the triple correction is \(1-3/2+2/3=1/6\). But
\[
 K_S+\tfrac12\sum D_i=5(H-E)=5 f_0.
\]
Thus \(\mathcal L\) dominates \(5f_0+\epsilon\sum D_i'\) for any sufficiently small positive rational \(\epsilon\le1/6\). This latter divisor has positive square for small \(\epsilon\), because \(f_0^2=0\) and \(f_0.\sum D_i'=4\), and positive intersection with the nef ruling. Surface Riemann--Roch and the vanishing of the Serre-dual sections against that nef class give bigness. Hence \(\mathcal L\) is big.

Normalize \(B\) in the Kummer extension. The finite log-crepant pullback of \(\mathcal L\) is big, with reduced boundary above \(E_{\rm bad}\) and \(E_Q\); at the resolved bad points it is log canonical by the SNC pair pullback, and at the unmodified quotient/elliptic points use the previous local treatment. At an ordinary triple point the exceptional inertia is independent of each strict branch inertia at their three distinct transverse intersections, giving smooth local covers. At a quadruple exceptional there is no ramification except from the four separated strict coefficient branches, so its inverse image is smooth and reduced. The chosen simple curves are disjoint from the nonbase resolution loci. A simple lift can meet the quadruple boundary only in the type \((1,1,1)\); its intersection number with that boundary is one, hence it meets it transversely at a single point. Adding the disjoint simple curves gives a log canonical pair with big log canonical divisor. Logarithmic BMY (Langer, Theorem 0.1, DOI 10.1112/S0024611502013874) applies.

## 4. The ruled-surface Euler budget

On \(S\), each \(D_i\) has arithmetic genus zero, so its Euler characteristic is \(2\) plus the usual individual singularity correction \(2\delta-r+1\) summed over its singularities. The smooth-transverse reference has six pairs each of intersection degree \(W^2=7\), hence 42 double points. The ruling surface has Euler characteristic four. Stratum counting with covering degrees \(27,9,3\) gives reference
\[
 e_{\rm ref}=27\cdot4-18\cdot8+12\cdot42=468,\quad
 K_{\rm ref}^2=27((23/3)^2-7^2)=264 .
\]
The reference BMY budget is therefore \(3\cdot468-264=1140\).

Let \(K=\sum_{\rm pair\ only}(k-1)\) be the contact excess and \(E_{\rm own}=\sum(2\delta-r+1)\) the individual Euler correction. After blowing up the ordinary weighted points, the branch is the strict coefficients and the \(t\) triple exceptionals, with sum of Euler characteristics \(8+2t+E_{\rm own}\). The number of double points is \(42-K-3t-6q+3t=42-K-6q\). Thus
\[
 e(X)=468-12K-9t-45q-18E_{\rm own},\qquad K_X^2=264-3t-75q.
\]
Above each unbranched quadruple exceptional the Euler characteristic is \(27(2-4)+9\cdot4=-18\). Including its reduced inverse image as boundary therefore increases the complement Euler characteristic by 18; the log square changes from loss 75 to loss \(27(2/3)^2=12\). Consequently the new budget is \(1140-24t-69q\), before the nonbase contact and own singularity adjustments. The nonbase adjustments have exactly the local nonnegative costs of the preceding resolution proofs: these depend on the surface's smooth local plane germs only, and the coefficient multiplicities here are at most two for each divisor. The ordinary pair cost is \(351/8\) at \(k=2\), \(81\) at \(k=3\), and \(33k-36\) for \(k\ge4\), with nonnegative additional own/shared singularity costs. Denote the total by \(\mathcal P\ge0\).

For a simple curve \(C\) with \(Q_R=0\), addition as reduced boundary costs \(h_C+2\) in BMY: its square increment is \(h_C-4\) and its complement Euler loss is 2. For the quadruple type with \(Q_R=1,e=1\) the square increment increases by 2, the complement Euler loss decreases by 1, so the total cost is \(h_C+2-1\). In general the cost is \(h_C+2-eQ_R\). For each chosen target line in a partition, the \(27/e\) lifts of a plane simple component distribute equally among the nine Fermat lines, giving cost
\[
 \tfrac3e(h_C+2-eQ_R)=25c-S_R+6/e-3Q_R\ge27c-S_R
\]
for each of the three simple types. At any weighted point each pair sum has order one, so the sum of the \(S_R\) over the plane simple components of any partition is at most \(t+q\) (the unique component could even be the original exceptional, ignored here). Thus the selected curves cost at least \(27M-6(t+q)\).

Combining the log BMY inequality gives the necessary bound
\[
 27M+\mathcal P+18t+63q\le1140.
\]
But \(M\ge86\), giving \(27M\ge2322>1140\). This is the contradiction.

## Reproducibility and limitations

[Lean arithmetic](../sims/QuarticSingleBase36.lean) checks 14 declarations with strict Lean 4.36.0-rc2 and independent leanchecker, including the branch-maximality inequalities, simple type classification, Euler and square constants, and terminal inequality. [Independent Python](../sims/quartic_singlebase36.py) exhausts 371059 finite branch/residue candidates and checks the remaining numerical formulas. These checks passed locally. No geometric theorem is formalized; the proof uses the earlier local singularity resolution costs, finite Kummer lifting and log BMY. Independent proof-level review and external novelty assessment are required. The argument does not eliminate nonordinary weighted points, common weighted curves, or general basepoint-free septic syzygies with nonordinary weighted points.
