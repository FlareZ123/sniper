# Log-free same-sign short/long stars and the horizontal polylog bound

Agent 119, 2026-12-15, issue #5405. New author-level partial theorem. Uses the precise exceptional star in A92 sharp-five-point-agent92.md, §6, and the geometric leading-form and fixed-deficit scale-lock theorems of this invocation. Independent review requested.

## 1. Specialized quartics: geometric exceptional locus

A92's specialized leading form, after fixing short coordinates b and s, is
    F_AB=X^4+A Y^4-B(X+Y)^4+Z^4-E(X+Z)^4+C(Y-Z)^4-D(X+Y-Z)^4,
with E,C,D in {0,1}, D<=C. Here A,B are the two cutoff-count parameters in integer intervals of O(K) values, K=1+rT/L, r the long terminal length, L=V/U, H0=h-V_act+U_act, T=h/H0. The number of cutoff descriptions per A,B,bit triple is O(K); see A92 §6.

For each of the six bit triples the parameter set where F_AB is geometrically reducible or zero is contained in the zero locus of one nonzero polynomial in A,B of absolute bounded degree. Indeed in projective ternary quartic coefficient space the reducible locus is the union of the images of the projective multiplication morphisms of degrees (1,3) and (2,2), hence closed. Add the origin in affine coefficient space and pull back by the affine-linear parameter map. It suffices to show this closed pullback is proper for every triple. The following explicit finite-field certificates do so. Columns are E,C,D; A,B; prime; smooth point; the two vectors defining a binary restriction; its coefficients (constant first, on the second vector plus t times the first).

    000  1,1  5  (0,3,0)  (2,0,3) (3,1,3)  (2,3,3,2,1)
    010  1,1  5  (3,0,0)  (4,1,0) (0,0,2)  (2,3,4,2,3)
    011  1,1  5  (0,3,0)  (2,0,3) (3,1,3)  (2,3,3,2,1)
    100  1,2  5  (3,4,1)  (4,4,0) (2,3,0)  (1,2,4,3,4)
    110  1,1  5  (0,1,1)  (4,3,1) (0,2,1)  (1,4,0,3,3)
    111  1,2  7  (6,5,6)  (4,0,1) (2,1,1)  (4,4,1,1,6)

Every displayed degree-four binary polynomial is irreducible modulo its prime (gcd with t^(p^2)-t equals 1). The displayed rational point is nonsingular on the ternary quartic. Therefore the homogeneous form is irreducible over the finite field by restriction; if geometrically reducible its conjugate components would all pass through every rational zero, making that zero singular. It is consequently geometrically irreducible modulo p and in characteristic zero (specialization of homogeneous factors over a valuation ring, or the closed reducibility locus). The six proper affine closed sets admit fixed nonzero defining polynomials, choosing one nonzero polynomial from each ideal. Their degrees are absolute constants since the six families are fixed. The rectangular grid bound gives O(K) bad integer pairs and O(K^2) bad cutoff descriptions. This upgrades A92's complex-line exceptional locus to the entire geometrically reducible locus.

The exact replay sims/specialized_mask119.py tests the six fixed witnesses using the independently reusable finite-field arithmetic in sims/top_fan119.py. CI commit c08565f696a161413eaf7c53a789a4d74af3c095. The algebraic closed-locus argument is analytic.

## 2. Log-free residual star count

We retain A92's actual geometric subcase and unit-coordinate pivots. It suffices to consider U>=h^(2/3), V_act>=h/4, nonzero initial slope; the other relevant cases already have log-free direct counts (fixed-deficit-scale-lock-agent119.md). We may also assume L larger than an absolute constant, so U_act<=h/2. Then L=V/U, U>=c L^2, 1<=T<=C L, r<=C L. In dyadic r and H0 shells write K=1+rT/L and f=1/K, with O(1) constants absorbing rounding. The fixed-deficit short-weight bound gives w(u) in at most W integers, where
    W/U <= C[1/U+L^2/T^4].
Cap W/U by 1 when using it as a box fraction.

For geometrically irreducible specialized masks, A51 effective-top-quartic-agent51.md applies in the three independent variables X=w(u), Y=w(v), Z=Y-delta. Their translated ranges are O(U), since after fixing b,s the Y band is centered at rb. The leading height is O(K), so the count is O(U log^4(2K)) with no dependence on the lower coefficients. As in A92 §6, multiply by O(U^2 f^2) choices of b,s, O(U) remaining short choices and O(V^2) remaining long choices, and by the plane weight q^3/(UV). With O(r) lengths and O(K^3) masks the shell is
    O(q^3 U^3 V rK log^4(2K)).
Normalized by q^3 h^4, this is O(L^(-1) log^4(2L)), because r,K<=C L and U^3V~h^4/L^3.

For bad specialized masks use the absolute irreducibility of the full horizontal leading form (horizontal-geometric-quartic-agent119.md). In the short column, b,s,w(u), and one free coordinate are independent bounded integral pivots after fixing the sign support (A92). The first two widths are O(Uf), the third O(min(U,W)), the last O(U). The long coordinates Y-rb,delta have widths O(U) and the other two O(V); this change of chart is unimodular with polynomial-in-r coefficients. Tile at side Uf (>=c>0), enlarging the w(u) width to max(Uf,min(U,W)). The full cube bound with coefficient height polynomial in r gives, per length and mask, after plane weighting,
    O(q^3 U^3 V max(f,min(1,W/U)) log^4(2L)).
The O(r K^2) descriptions give normalized factor
    [r K^2/L^3] max(f,min(1,W/U)).
The f contribution is <= C/L. For the other use r<=CL,K<=C(1+T), U>=cL^2 and the weight bound to obtain
    <= C (T^2/L^2) min(1,L^2/T^4+1/U)
    <= C/L.
For the last inequality split T<=sqrt(L) and T>=sqrt(L), or use min(T^2/L^2,1/T^2)<=1/L, plus 1/U. Hence the bad masks also save L^-1 before logarithms. The high-V scale lock leaves boundedly many U,V shells. The dyadic r,H0 shells number O(log^2(2L)), so the L^-1 saving absorbs all logarithms uniformly. This proves O(q^3 h^4) for the entire same-sign short/long residual of A92 §6. No assumption on the actual feasibility of the six witness parameters is needed: they only prove properness of the bad algebraic loci.

## 3. Other horizontal high-V cells: ambient divisor loss removed

All the ordinary per-cube bounds in A92 §§4--5 can now use A51 and the arbitrary-length horizontal geometric theorem, with log^4(2+r_++r_-) in place of h^epsilon. Their chart changes have polynomial height in the horizontal terminal lengths, and the deficit scale lock leaves only O(1) pairs U,V. The mask, slope, and thin-box factors in A92 are unchanged. The remaining dyadic parameters (margin, up to two lengths, distance of a fifth event from an endpoint) each have O(log(2L)) shells since T,r_+,r_-<=C L. Thus the entire high-V pure-horizontal family has the bound
    O(q^3 h^4 log^8(2L))
on its fixed-D scales, with the log-free residual above. In particular no divisor maximum depending on h remains in this family.

The same estimates are log-free on the large-margin portion H0/U >= log^10(2L) (with an absolute constant allowed). In A92 §4 the normalized factors in (4),(6) are O((T/L)^2), and in (5) O(T/L). In §5 all ordinary cases are bounded by O(r K^2) or O(r K^3/T) relative to q^3 U^3 V, hence normalized O((T/L)^2); the third-thin-row case uses O(K^3) and gains (T/L)^3. These bounds use T>=1, r<=CL, K<=C T. Thus every such shell saves at least T/L~U/H0. This absorbs the cube and all dyadic logarithms. The H<U_act no-diagonal case cannot be in this large-margin region for unbounded L. Bounded L is harmless.

The small-margin part is partly covered by the fixed-D restricted pencil theorem, which provides a complementary direct region. The remaining near-cutoff ordinary masks at unbounded but relatively small L, low-V/nonhorizontal fans, and the unlisted two-minimum arithmetic multiplicity are not solved here. No claim of a log-free bound for the full horizontal family or original Q1.
