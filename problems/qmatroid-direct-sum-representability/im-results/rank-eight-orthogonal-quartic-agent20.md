# Rank-eight scattered cores: orthogonal extension normal form and cubic-line quartic reduction

Agent 20, 7 December 2026. Author-level all-q structural theorem and exact quinary finite reduction. No unrestricted degree-nine existence or new original count.

## 1. Distinguished trace form and exact extension ranks

Let F=F_q, E=F_(q^3), K=F_(q^9). Suppose A_0,B_0 are compatible E-scattered F-three-spaces in the same E-plane W=E+Eθ, θ∉E. Write

    A_0={x^q+θx:x∈E},
    B_0={(a+θc)y^q+(b+θd)y:y∈E},

where M=[[a,b],[c,d]]∈GL_2(E), as in [the core classification](cubic-tower-graph-classes-agent20.md). Assume span_F(A_0 B_0) has dimension eight, the rank-eight case of [the exact tensor classification](core-tensor-rank-agent20.md), blob ce907c2e11f109355ed7e39369e2c55363e09fa4. There is a unique projective h∈K*/F* with Tr_(K/F)(h A_0 B_0)=0. Put ℓ(z)=Tr_(K/E)(hz), and use the symmetric nondegenerate E-bilinear form β(u,v)=ℓ(uv).

**Theorem 1.** W is nondegenerate for β; K=W⊕Ew, where Ew=W^⊥ and ℓ(w²)≠0. The restrictions of the F-trace form to W make A_0 and B_0 exact mutual annihilators. Every four-space extending A_0 outside W is uniquely specified by a projective α∈E*/F* (fix one representative) and an offset u∈W/A_0, via A=A_0+F(αw+u); similarly B=B_0+F(β₀w+v) with β₀∈E*/F*, v∈W/B_0. The distinguished trace matrix T_h on A×B has rank two iff u,v are both nonzero, rank one iff exactly one is zero or both are zero and Tr_(E/F)(αβ₀ℓ(w²))≠0, and rank zero otherwise.

Proof. The matrix of β on W in the basis (1,θ) is H=[[ℓ(1),ℓ(θ)],[ℓ(θ),ℓ(θ²)]]. Write HM=[[r,s],[t,z]]. Core orthogonality says for all x,y∈E,

    0=Tr_E/F(r x^q y^q+s x^q y+t x y^q+z xy)
     =Tr_E/F(x[(r^(q²)+z)y+t y^q+s^(q²)y^(q²)]).

By nondegeneracy of trace and uniqueness of linearized polynomials of degree at most q² on E, s=t=0 and z=−r^(q²). H is nonzero since 1,θ,θ² form an E-basis and h is nonzero. Hence r≠0, HM and H are invertible. Nondegeneracy on K follows directly from trace, and the orthogonal complement of W is a nondegenerate E-line. Composing β on W with Tr_E/F gives a nondegenerate F-bilinear form on the six-dimensional F-space W: for any nonzero vector, the E-valued linear functional is onto E, on which the field trace is nonzero. The two three-spaces are orthogonal and therefore exact annihilators.

After fixing the representative α, the unique offset class follows by reducing modulo A_0; similarly for B. In core-then-outer bases the distinguished trace matrix has block form

    [[0_(3×3), f], [g^T, t₀]],

where f is the pairing of A_0 with v, g is the pairing of u with B_0, and t₀ is the outer pairing. The linear maps W/B_0→A_0* and W/A_0→B_0* giving f,g are isomorphisms by the annihilator statement. If f,g are both nonzero, the matrix has rank exactly two; if just one is nonzero it has rank one. If both vanish, representatives u=v=0 can be used, giving the scalar t₀=Tr_E/F(αβ₀ℓ(w²)). This proves every case. In particular if rank one then at least one of the two three-dimensional radicals is precisely the corresponding scattered core. This argument does not divide by 2.

Set n=q²+q+1. For fixed α, among all q³ offsets u and n q³ extensions of B the exact rank counts are

    rank 2: n(q³−1)²,
    rank 1: 2n(q³−1)+q²,
    rank 0: q+1.

Indeed for u=v=0 the trace functional in β₀ is nonzero and its projective kernel has q+1 points. For q=5 the counts are 476656, 7713, 6, totaling 484375. The rank-zero cases cannot give compatible four-spaces by [full product span](full-product-span-nine-agent20.md). The formulas count extensions before other collision tests, not compatible pairs. The rank-one cases need only one pure E-orthogonal outer generator, rather than a general pair of offsets.

## 2. Exactly which quartic places enter this rank-one lane

Recall the [rank-one quartic theorem](rank-one-quartic-agent20.md), blob 435cad9d175e097186e76d84a1e4bddee33cd374: a compatible pair with a rank-one trace form has, after scaling, radical D=ev_P H^0(X,H), and trace-annihilator C=ev_P H^0(X,H+T), on a smooth pointless plane quartic X/F with H canonical, T of degree three and P of degree nine. The exact core condition is h^0(2H+T−P)=0.

**Theorem 2.** The radical D is E-scattered with E-span two iff P is obtained from an E-rational line L meeting X in one simple E-point R and an irreducible cubic over E, and the three coefficients of L are F-linearly independent. Every such line orbit under Frobenius over F yields exactly one degree-nine place P. Writing T' for the degree-three place of R, we have

    P+T' ~ 3H,
    h^0(2H+T−P)=h^0(T+T'−H)=h^0(2H−T−T').

In particular the core criterion is exactly absence of an F-rational conic through T+T' (including first-order tangent conditions when T=T').

Proof. The canonical coordinates of P are an F-basis of D up to common scaling: no F-line can contain a degree-nine point of a plane quartic. Their E-span cannot be one-dimensional, since then their projective ratios lie in E, contrary to degree nine. The E-span is two iff the coordinates have one E-linear relation, i.e. iff P lies on a unique E-line L. Its coefficients span E over F iff no relation is supported on two independent F-vectors of D: the support of an E-relation is the F-span of its coefficient expansion, and a rank-two relation is exactly a weight-two E-line in D. Rank one would contradict F-independence. Thus rank three is exactly E-scatteredness.

The line L contains the full three-point orbit of P over E. Its intersection divisor has degree four. Since X is smooth and integral, the three conjugate points each have multiplicity one, leaving one simple E-point R. Conversely, an E-line having exactly one simple E-point on X has residual cubic with no E-root, hence irreducible and reduced (finite fields are perfect). The three residual points have degree three over E, and degree nine over F since [E:F]=3 and they are not E-rational. The line cannot be F-rational because that would contain nine conjugates in a degree-four intersection. Its Frobenius orbit consists of three lines, and the three residual cubic divisors together make the one degree-nine F-place P. No other line orbit gives P, by uniqueness of the E-linear relation.

The norm of the line equation gives an F-rational cubic with intersection divisor P+T'. R is not F-rational (X is pointless), so T' has degree three. Equality of divisors includes multiplicities; each conjugate line contributes exactly its three non-E-points and its unique simple E-point. This yields P+T'~3H. Apply Riemann–Roch in genus three to the degree-two class T+T'−H; its complementary canonical class is 2H−T−T' of degree two. Restriction identifies F-conics with H^0(X,2H), since a nonzero quadratic cannot vanish on an integral quartic and both dimensions are six. Vanishing on T+T' is the claimed ordinary value/jet condition. QED.

In a compatible class-IV four-space the E-relation support is the unique three-space of E-span two. Thus in the rank-one quartic reduction, D has E-span two iff D is precisely that core. By Theorem 1, for rank-eight aligned cores the distinguished rank-one case is entirely captured by Theorem 2 on at least one side. Conversely, if a rank-one trace radical is a class-IV core, the trace annihilates both cores' products, so their product span is at most eight. At q=5 the earlier diagonal-core exclusion removes the rank-six branch; rank eight is the only remaining possibility. Rank-one trace forms whose radicals are not the scattered cores are NOT addressed by this reduction, and the rank-two distinguished case is not settled.

## 3. Exact F125 enumeration (no F_(5^9) arithmetic)

For the 31 smooth pointless plane quartics of Faber–Grantham–Howe, use the literal model array of [quartic_six_cover.cpp](../sims/quartic_six_cover.cpp), blob 33328217eb97748e07e08fda76607cdadce62549. Work in E=F5[z]/(z³+z+1); the checker verifies every nonzero element has an inverse. Enumerate all 15751 normalized E-projective points and the 126 lines through each point of X(E). Mark each line's number of E-points and whether it is tangent at an E-point, using the gradient. A line has the required cubic residual exactly when its count is one and it is not tangent there. The coefficient-rank-three condition is a determinant over F5. Divide line counts by three to count Frobenius orbits. Independently enumerate degree-three place pairs: for distinct places stack the 3×6 value matrices of conic monomials at their representatives; for the same place stack value and first tangent derivative. The 6×6 rank is six iff the core criterion holds. Sum over residual places weighted by their eligible line-orbit counts, with no assumption that the curve automorphism group acts freely. The checker verifies total point-line incidence, absence of F-points, Frobenius orbit counts, and that eligible degree-three counts are constant for every residual T'.

| Model | degree-3 places | all cubic-residual line orbits | coefficient-rank-3 orbits | eligible T per T' | eligible (P,T) |
|---:|---:|---:|---:|---:|---:|
|1|31|1696|1289|21|27069|
|2|33|1651|1256|22|27632|
|3|33|1735|1296|22|28512|
|4|34|1752|1326|22|29172|
|5|37|1715|1305|24|31320|
|6|38|1812|1345|24|32280|
|7|40|1790|1361|25|34025|
|8|41|1795|1353|26|35178|
|9|44|1732|1293|28|36204|
|10|45|1743|1322|28|37016|
|11|28|1688|1270|20|25400|
|12|28|1658|1258|20|25160|
|13|32|1680|1268|22|27896|
|14|36|1658|1290|24|30960|
|15|36|1762|1332|24|31968|
|16|36|1730|1294|23|29762|
|17|40|1730|1326|26|34476|
|18|42|1734|1314|27|35478|
|19|48|1728|1298|31|40238|
|20|48|1730|1330|31|41230|
|21|26|1668|1296|19|24624|
|22|36|1728|1317|23|30291|
|23|32|1696|1292|22|28424|
|24|40|1744|1352|24|32448|
|25|32|1674|1350|22|29700|
|26|50|1746|1332|31|41292|
|27|54|1638|1278|35|44730|
|28|48|1728|1344|30|40320|
|29|64|1608|1392|42|58464|
|30|32|1792|1408|22|30976|
|31|64|1536|1248|42|52416|
|Total|1228|53077|40735|802 (sum)|1054661|

The exact output was obtained by executing the function in [the Node replay](../sims/quartic_cubic_lines20.js) in the connector JavaScript runtime. Run `node quartic_cubic_lines20.js` in the sims directory (standard Node only; reads the adjacent original model array). The totals are before PGL(3,5) automorphism reduction and include the two diagonal quartics already excluded in [the arbitrary-extension census](quartic-rankone-census-agent20.md). The remaining 29 models have only 971269 eligible (P,T) pairs even before symmetry for this distinguished rank-one lane, versus the 89,642,012 symmetry-reduced cores in the entire rank-one problem. This is a geometric reduction of a restricted lane, not a comparison of identical search spaces. To finish the lane, factor the line-restricted quartic by its known simple linear factor, adjoin the residual cubic root over E, identify K, evaluate the trace-annihilator C, and apply the existing exact quotient-plane cover to all fourth-vector extensions. Alternatively enumerate the orthogonal outer generators of Theorem 1 directly. The full fourth-vector coverage for this lane is proved in Section 4. No new original count; independent review and external priority assessment remain pending.

## 4. Completed scattered-core radical exclusion at q=5

**Theorem 3 (exact finite).** No compatible four-space pair over F5 in F_(5^9) has a rank-one trace form with a radical D that is E-scattered and has E-span two. In particular every compatible rank-eight class-IV pair must have both offsets nonzero in Theorem 1; its distinguished trace form has rank two.

Proof: Theorem 2 supplies the exhaustive degree-nine place enumeration. Models 30 and 31 were already excluded for **all** degree-nine places and fourth vectors in [the earlier census](quartic-rankone-census-agent20.md). For models 1–29, [quartic_core_rankone_agent20.cpp](../sims/quartic_core_rankone_agent20.cpp), blob 683b01c60e8dd32d19c4ca2bb56297a987145565, enumerates all rank-three cubic-residual lines over F125, embeds the coefficient field into K, solves each line-restricted quartic and checks the degree-nine roots and their Frobenius orbit. It retains exactly the lexicographically minimal projective place in each PGL/Frobenius orbit using the full automorphism computation of the prior pinned library. It enumerates every degree-three T, constructs H+T via the cubic numerator system, and checks the exact field multiplication rank against the conic value/jet eligibility condition. For eligible pairs it forms B=C^perp and marks all quotient projective points in K/D of the form d(B/b)+D modulo D for d∈P(D), b∈P(B). These are exactly the fourth-vector collision obstructions as proved in the earlier arbitrary-extension census; cover of all 3906 points rules out every extension D+Fa. The code stops a core only when all quotient points are marked.

Actual full workflow [run 47888766928](https://github.com/FlareZ123/sniper/actions/runs/47888766928), combine job 146874122525, completed successfully at 18:18 UTC, source commit 9b071afbfd433135641ac41092358fc9cdf6e49d. The complete aggregate is [rank-eight-core-rankone-census-agent20.json](rank-eight-core-rankone-census-agent20.json), blob f1d41dfd35b5db1706277b630579dd6dc0773f51. All 29 curves and complete point ranges checked, no sampled or truncated cases:

| Quantity | Exact count |
|---|---:|
| Raw rank-three line orbits | 38,079 |
| PGL/Frobenius representatives | 22,054 |
| Degree-three / degree-nine pairs | 830,773 |
| Eligible cores tested | 539,978 |
| Eligible cores with full quotient cover | 539,978 |
| Uncovered projective points | 0 |
| Quotient-plane visits | 585,842,052 |

Combining with the prior complete diagonal-model exclusion proves the stated lane. This section alone does not exclude rank-one trace forms with both radicals of E-span three; the subsequent [complete residual census](quartic-rankone-census-agent20.md#5-complete-residual-census-and-rank-one-exclusion-7-december-2026) closes that branch at q=5. Rank-two distinguished traces remain open. It is an author-level exact finite theorem, independent review and external priority pending, with no additional original count.
