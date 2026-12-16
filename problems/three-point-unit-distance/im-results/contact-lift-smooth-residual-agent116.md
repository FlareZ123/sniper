# Contact-lift biclique theorem and removal of every singular residual intersection

Agent 116, 2026-12-14. New author-level theorem; independent review and external priority HOLD. No unconditional improvement of 27/11 or new original-solution count.

**Theorem.** For some absolute c>0, the weighted product-partition reduction of A64/A116 can be sharpened to

    I(Q,T) <= O(n^(27/11-c)) + O(sqrt(W_sm n h^5))

for each distinct-axis family of pair tori, with h=n^(3/11+theta), t=n^(2/11+theta/2) for an absolute theta>0. Here W_sm counts only same-product-cell occupancies >t of **smooth irreducible (2,2,2) complete-intersection curves of genus five in the paraboloid lift**. These curves satisfy all preceding residual conditions (both orders two-sided, nonsupported, nonisotropic, nonparallel distinct axes, different midpoints, no cross-endpoint incidences, and no shared real radius-half source sphere). In particular all singular residual curves, even those with only nonreal singularities, are subcritical. A cap t on these smooth curves alone yields a fixed power saving over 27/11 in the original H,G counts and the corresponding near-critical greedy-cover theorem.

The new geometric input is a fixed forbidden-biclique theorem for bounded-degree complex Legendrian curves with bounded point multiplicity in a contact threefold chart. Applied to the offset torus, it controls all remaining opposite-meridian-center tangencies.

## 1. Contact-curve intersection lemma

Let (u,v,w) be affine coordinates of C^3 and alpha=dv-w du its standard contact form. A Legendrian irreducible algebraic curve is one tangent to ker alpha at its smooth points. Fix degree bound D and multiplicity bound M. Let A,B be finite sets of distinct Legendrian irreducible affine curves of degree <=D; consider an edge only when DISTINCT underlying curves meet in an allowed subset Omega of C^3, and assume each point of Omega belongs to at most M distinct curves of A union B. There is an s=s(D,M) such that this bipartite graph is K_(s,s)-free. The assertion includes nonreal intersections and does not require the entire curves or their closures to stay in Omega.

Proof. Choose an integer d sufficiently large and k=MDd+1 so that binomial(d+3,3)>k(Dd+1). The space of polynomials of degree <=d has dimension binomial(d+3,3). Vanishing on one irreducible curve of degree <=D imposes at most Dd+1 linear conditions: homogenize and restrict to its projective normalization, where the pullback of O(d) has degree <=Dd and at most Dd+1 independent sections. The latter follows by imposing vanishing at degree+1 distinct points, since a nonzero section has no more zeros than its degree. Thus a nonzero polynomial F of degree <=d vanishes on any chosen k curves.

Suppose a complete K_(s,s) exists, s>=k. Its left and right underlying curves are disjoint, since identical-curve edges are not permitted. Choose k of the left curves to define F. Each right curve meets them in >Dd distinct Omega-points, since each chosen witness point belongs to at most M curves. Bezout forces every right curve into Z(F). Then every left curve also lies in Z(F), by the same argument using s right curves. Replace F by its square-free part, factor it into distinct irreducible F_j, and denote their degrees d_j.

There is an algebraic exceptional locus E of dimension <=1 and degree at most d^2 (enlarging this bound by an absolute factor is harmless), containing the singular points and component intersections of Z(F), and all smooth points of a component where its tangent plane equals ker alpha. For each F_j, the latter condition implies
    F_(j,w)=0, F_(j,u)+w F_(j,v)=0.
At least one of these two polynomials is not identically zero on Z(F_j): otherwise the pullback of alpha to the smooth surface vanishes identically; so does its exterior derivative, but d alpha is nondegenerate on the two-dimensional contact plane (alpha wedge d alpha is nowhere zero). This is impossible. Choose one such polynomial G_j, of degree <=d_j, and take E to be the union of Z(F_j,G_j) and all Z(F_i,F_j) for i!=j. The dimension/degree bounds follow from Bezout. Singular points of a component also satisfy both derivative conditions and are included.

At any point outside E on Z(F), the surface is smooth and its tangent plane intersects the contact plane in a unique holomorphic line field. Any Legendrian curve contained in the surface must follow this line field there. Two distinct such irreducible curves cannot meet there: a local nonzero holomorphic vector field spanning the line field has unique integral leaves (straighten it in local analytic coordinates); even a singular branch of an algebraic integral curve is contained in the same smooth leaf, by continuation from its regular points. Local shared branch implies equality of the irreducible algebraic curves. Hence all the K_(s,s) edges are witnessed inside E.

Each curve not contained in E has only O_D(d^2) intersection points with E, by Bezout. More directly, a curve in F_j not contained in E is not contained in G_j or any other F_i, and intersects their zeros in at most D times the sum of their degrees. Thus it meets at most O(M D d^2) of the opposing curves in Omega. Choose s larger than that bound and than the number of irreducible curve components of E (at most O(d^2)). Then every curve on either side would have to be contained in E, impossible because they are distinct. This proves the lemma with a fixed s depending only on D,M, not on the coefficients, the set Omega, or n.

## 2. Offset-torus reformulation of opposite tangencies

Use the preceding [singularity classification](residual-singularities-plane-incidence-agent116.md), pinned blob 5f2227e09a5cc51f1dfba62bc736069630412cd5, and [cospherical-source pruning](cospherical-mass-pruning-agent116.md), pinned blob 99e0b302b3285b9400ab93b5d8023a7b891f142c.

Fix a residual base torus T0. Translate/rotate to midpoint 0, axis e_z, major radius r in (0,1/2). Its regular meridian coordinates are
    X=(r+u)e_rho+z e_z, u^2+z^2=1/4,
where e_rho is a horizontal complex vector with e_rho.e_rho=1. The radius-half meridian sphere center is c0=r e_rho. At an affine singularity of the residual shared curve, both meridian charts are regular (previous endpoint/exceptional-line argument). Cospherical removal excludes equal centers; in the opposite-center case put
    n=2(X-c0), c1=2X-c0=c0+n,
so n.n=1. The partner meridian center c1 lies on the offset spindle torus Sigma of minor radius one and same major radius r:
    (c1.c1-r^2-1)^2+4r^2 c1_z^2-4r^2=0.
In its regular meridian chart c1=(r+u1)e_rho+z1 e_z, u1=2u, z1=2z. Its normal is proportional to n whenever A1=r+u1!=0.

Let p,q be the partner's two distinct real short endpoints. Its circle of possible meridian centers is the smooth complex circle S_p intersect S_q, where
    S_p={Y:(Y-p).(Y-p)=1/4}, S_q analogously.
At c1 its tangent line tau is perpendicular to both p-c1 and q-c1. The vector X-c1=-n/2 lies in their meridian plane (the plane through p,q,c1); hence tau is perpendicular to n, so tangent to Sigma at any regular c1. Thus the curves C_p=Sigma intersect S_p and C_q=Sigma intersect S_q have a common tangent direction at c1 whenever each intersection is transverse as a surface intersection. The exceptional cases when Sigma or either C_p is not regular are dealt with separately in section 5.

All equations use complex bilinear squares, so the reformulation is valid for nonreal affine singularities as well. The original source points are always real.

## 3. Uniform bounded-degree Legendrian lifts

On the open part A1!=0 of Sigma, put U=u1+i z1 and V=(c1_x+i c1_y)/A1. These give inverse algebraic coordinates
    u1=(U+U^-1)/2, z1=(U-U^-1)/(2i),
    A1=r+u1,
    Y(U,V)=(A1(V+V^-1)/2, A1(V-V^-1)/(2i), z1).
The domain is the open subset U V A1!=0 of (C*)^2. The identity Y.Y=r^2+1+2r u1 gives the equation of C_p in this chart:
    r^2+1+2r u1-2p.Y+p.p-1/4=0.
Multiplying by UV gives a polynomial of total degree at most four, uniformly in p and the base torus. It is not identically zero: a nonzero horizontal p produces a nonconstant V-term, while for a vertical p the coefficient 2r of u1 cannot vanish. Discard factors lying entirely outside the chart, and take the distinct irreducible components of its zero set.

For a component with equation H(U,V)=0, in the tangent-direction chart dU!=0 use w=dV/dU. Its tangent lift is the irreducible closure of the graph satisfying
    H(U,V)=0, H_U+w H_V=0
where smooth and dU!=0. A component with constant U does not contribute to this chart. Otherwise H_V is nonzero generically on the component in characteristic zero, so the graph is well-defined and is an irreducible curve of degree <=16 by Bezout (two polynomials of degree <=4, with no common hypersurface factor along that component). It is Legendrian for dV-w dU, by differentiation. The swapped chart dV!=0 covers all remaining tangent lines and has the analogous degree bound and contact form. Each original p contributes at most four lifts per chart. Each lift satisfies, at every point over the valid base-coordinate domain, the equations
    (Y-p).(Y-p)=1/4, (Y-p).xi=0,                         (1)
where xi=dY(1,w) is the corresponding nonzero tangent vector (use the swapped derivative in the second chart). These identities extend from the smooth graph by regularity, so they also hold at any included limit point of the lift within the valid chart.

## 4. Point multiplicity from no-four

For a fixed complex lift point in the valid chart, (1) holds for at most three distinct real p in P. If Y is real, the real and imaginary parts of the nonzero xi include at least one nonzero real normal, so the equations put p on a diameter-one great circle of the real radius-half sphere about Y. No-four bounds the number by three.

If Y=a+i b with b!=0 real, the first equation puts p on the real circle
    (p-a).b=0, |p-a|^2=1/4+|b|^2.
The second equation is a complex affine linear constraint on this circle. It cannot hold identically there: that would force xi to be a complex multiple of b by considering the linear part on b-perp, and then (p-a-i b).xi is a nonzero constant. Thus at least one real component of the constraint cuts the circle nontrivially, giving at most two real p. This proves the bound, including complex contact points.

Consequently any valid lift point belongs to at most 12 distinct lift curves arising from all p in P in a given tangent chart (four components per p). An identical lift can come from at most three distinct p, since its dense graph has valid points satisfying (1). Pairs of endpoints whose contact uses identical lifts therefore cost O(|A|+|B|) in a bipartite source pair graph on source subsets A,B.

For distinct lifts, the lemma of section 1 applies with D=16 and M=12, restricting witness points to the valid chart. In each chart KST bounds the number of intersections-pairs of lifts from A and B by O(|A| |B|^(1-1/s)+|B|), for an absolute s; choose s>=100 by increasing it if necessary. Curve sets have size O(|A|), O(|B|), and each lift labels at most three endpoints, so the same bound, plus O(|A|+|B|), applies to source pairs. The chart union covers all regular opposite tangencies.

## 5. Exceptional contacts at singular charts or nontransverse sphere sections

First, if A1=0, the offset center lies at one of two real axial tips z1=+/-sqrt(1-r^2). For each fixed T0 there are only these two possible centers. Candidate partner endpoints both belong to the sphere of radius 1/2 about that center. The previous sphere-mass pruning deleted every torus in a large-capacity product cell with endpoints on a sphere rich in both source cells, regardless of whether it also contained T0's endpoints. Hence the remaining partners on each of these two spheres number at most eta A_i A_j for large-capacity records i,j. If either record has capacity <3/eta, use the same trivial O(eta^-1(A_i+A_j)) bound as in the previous proof. This handles all A1=0, including nonreal meridian coordinates whose offset center is a real tip.

Now assume A1!=0. If S_p fails to intersect Sigma transversely at c1, then p-c1 is parallel to n, and its bilinear squared length 1/4 forces p=c1+/-n/2. The minus case is p=X, a cross-endpoint incidence on T0, excluded in the residual. In the plus case
    p=c0+(3/2)n.                                       (2)
A real p off the base axis determines at most two such possible c1: its horizontal part is a scalar times the unit complex e_rho, and that scalar's square is the strictly positive real horizontal squared norm of p. Thus e_rho is one of the two real normalized horizontal directions of p. This determines c0 and then n from (2). In particular both candidates c1 are real. If p is on the axis, (2) forces z_p=+/-sqrt(9/4-r^2), so there are at most two exceptional real p in all of P, costing O(|B|) pairs.

For different nonexceptional p, the candidate regular offset centers c1 are disjoint. Indeed at a given c1 with A1!=0 the offset meridian chart uniquely recovers e_rho (from u1=(c1.c1-r^2-1)/(2r) and the horizontal coordinates), then c0,n and finally p in (2). For each such candidate center all q partners lie on the radius-half sphere about c1. Three distinct nonexceptional p have at most 2^3 choices of three distinct sphere centers; the three equal-radius spheres have at most two common real points (subtract the equations; collinear distinct centers yield inconsistency). Thus the graph is K_(3,17)-free, with the two special p charged separately. KST gives O(|A| |B|^(2/3)+|B|). The analogous nontransverse S_q case has the swapped estimate. If both sections fail transversality they are already covered by these bounds. This includes all possible nontransverse sections at a complex c1; the real p argument above either makes c1 real or puts p among the two exceptional axis points.

Combining sections 4–5, in a product cell with capacities A_i,A_j the number of partners of any fixed T0 with an opposite-center tangency, after prior removals, is

    L_ij=O(A_i A_j^(1-1/s)+A_j A_i^(1-1/s)
            +eta A_i A_j+eta^-1(A_i+A_j)).               (3)

Here s is fixed at least 100. KST is applied to distinct lift curves (not source triples), with bounded multiplicities restored. All pair tori have a unique ordered source representative, so these source-edge estimates bound actual partners.

## 6. Retuned weighted incidence argument

Use the exact A64 weighted partition and local Sharir-Zahl bound, pinned ddcda29f2c34f3ccad3a2d76187d47205e70e9e1, and A30 weighted incidence theorem, pinned 82b51157ddae8f478e5b3247aba3c92468d87756. Let mu=1/s, theta=mu/1000. Retune the earlier small fixed perturbations to
    E=27/11, H=3/11+theta, R0=5/11+theta, T0=2/11+theta/2,
    h=n^H, R=n^R0, t=n^T0, eta=n^(-1/200).
Here R0,T0 in this section are scalar exponents, not the base-torus parameters. Keep the sphere mass threshold delta=1/25 unchanged.

For 0<a<=1, applying the record Holder inequality sum B_i A_i^a=O(h^(3(1-a)) n^a) to (3) gives
    sum_ij B_i B_j L_ij^a
      =O(h^6[((n/h^3)^(2-mu))^a
              +(eta n^2/h^6)^a+(eta^-1 n/h^3)^a]).
Cauchy by record pairs as in A64 equation (9) yields a crossing-energy contribution
    O_eps(n^eps sqrt(m n h^5 [
       R^(6/13)L_*^(12/13)+R^(2/3)L_*^(2/3)+R])),
where L_*=(n/h^3)^(2-mu)+eta n^2/h^6+eta^-1 n/h^3 and m<=n^2.
Since 0<mu<=1/100 and theta=mu/1000, the dominant partner exponent is
    l=(2-mu)(1-3H),
strictly greater than 2(1-3H)-1/200 and 1-3H+1/200. The same L_* dominates all previously charged LOCAL partner classes: cyclic/shared endpoint (A64), one-sided/cubic, isotropic K_(5,5), cross-endpoint K_(3,C), parallel/equal-midpoint, and surviving cospherical pairs (A116). Those earlier proofs use only the record capacity/crossing bounds and the same arbitrary h,R,t,eta, so apply at the retuned parameters. Global rich-circle and rich-sphere deletion and opposite-ray energy are accounted for separately, as before.

The leading two local crossing exponents are
    (3+5H+(6/13)R0+(12/13)l)/2
      = E-theta/26-(6/13)mu(1-3H),
    (3+5H+(2/3)(R0+l))/2
      = E+(5/6)theta-(1/3)mu(1-3H).
Both are <=E-theta/4 since 1-3H>=1/6 and mu=1000 theta. The R-term (3+5H+R0)/2 also lies below E-theta/4. The high-degree tail exponent is E-(39/5)theta, the K=O(t) crossing exponent E-theta/4. All other A64 terms (complete/linear, rich circles, global opposite ray), and both global source-sphere mass deletion costs, are strictly below E-theta/4 uniformly for 0<=theta<=1/1000, by the explicit inequalities in the Lean companion. In the opposite-ray tail use the same conservative bound 6/11+6 theta for its local rich-tail exponent. The sphere deletion exponents 4281/1760 and 3377/1400 do not depend on h. Thus after choosing sufficiently small fixed epsilon losses every nonresidual cost is O(n^(E-theta/8)).

All remaining rich weight is W_sm. By the preceding geometry the lifted intersection is a reduced irreducible complete intersection of three quadrics, smooth at each of its eight distinct infinity places (nonisotropic, both-orders two-sided) and now smooth also on the affine chart: the only affine singularities would be equal or opposite meridian centers, both removed, or excluded cross-endpoint points. Adjunction gives genus 5. This proves the theorem with c=theta/8 at the distinct-axis level. It is smoothness of the PROJECTIVE PARABOLOID LIFT; its projection to ordinary projective 3-space can have identifications at infinity.

With W_sm=0 the A102/A30 axis sum again saves a fixed power: split k-rich axes at k=n^(c/4), charge O(k^2) colors below it, retain A30's n^(E+eps) k^(-29/44)+n^(6/5+eps) k^2 above it, and its elementary large-k bound. For sufficiently small eps and dyadic losses, for example a saving theta/80 suffices. The same argument for arbitrary target subsets Q gives the greedy smooth-residual-curve cover statement by the previous A64 proof, now with cutoff n^(2/11+theta/2). No actual global bound on W_sm is proved here.

## Verification and scope

[ContactEnergy116.lean](../sims/ContactEnergy116.lean) contains two strict rational inequality declarations, including symbolic positive mu<=1/100, theta=mu/1000, all dominant local/high-degree/K terms, and the unchanged noncontact terms. They pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard propext, Classical.choice, Quot.sound. The Legendrian biclique lemma, bounded-degree parametrization, point multiplicity, singular-contact cases, and weighted assembly are the analytic proof above. The degree bound 16 for lifts follows directly from the displayed polynomials; no uniformity conjecture about their coefficient family is assumed. The contact lemma is a separate general statement for bounded-degree complex curves in the standard contact chart. Prior A64/A30/A116 proofs are explicit dependencies. Independent review requested. No external-priority assertion or original-solution count change.
