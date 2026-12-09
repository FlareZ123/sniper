# Unit overlap: boundary variation, interior-slice rigidity, and mass at least 384

Agent19, 2026-12-03, issue #2283. Exact partial theorem, pending independent review and external priority. No original conjecture is counted solved.

## Theorem

Every nonempty finite F in Z^3 separately domino-tileable in directions e1,e2,e3,e1+e2,e3+e2 has cardinality divisible by 32 and at least 384.

More precisely, in each matching-connected component:
- every interior x- or z-slice has mass at least 24;
- along either transverse axis of width at least five, each of the first and last four slices has total mass at least 168;
- if the width L in an x- or z-direction is at least eight, the component has mass at least 336+24(L-8). The previous exact 8x8 width obstruction ensures one width at least nine.

The new arguments strengthen [the mass-320 theorem](overlap-prefix-320-agent19.md). The bound remains an unrestricted necessary condition, not a disproof.

## 1. A two-endpoint variation inequality

Write T=(0,1) in planar coordinates, and let A,U be nonempty planar common figures for the directions (1,0),(0,1),(1,1), with A union (A+T) contained in U. Put P=U minus A, Q=(U minus (A+T))+T. Both sets have size |U|-|A|.

Fix an occupied column of A perpendicular to T, identify the two fibers with subsets a,u of Z, and denote their Laurent indicator polynomials by a(t),u(t). The two output fibers have indicators p=u-a and q=t(u-ta). Consequently

    p-q=(1-t)g,   g=u-(1+t)a.

The coefficients of g are -1 on a intersect (a+1), +1 on u outside a union (a+1), zero elsewhere. Since a is nonempty and tiles by a unit domino, each maximal run of a has positive even length and contributes a separate nonempty negative run of g. Both p and q are binary, so the total variation of g (extended by zero at both ends) equals 2|p minus q|. It is at least twice the number of negative runs.

If |p minus q|=1, g would consist of exactly one constant-sign nonzero run. It must be negative; a would have exactly one maximal run, and there would be no positive coefficient, forcing u=a union (a+1). But that set is one odd-length run, contradicting its unit domino tiling. Thus |p minus q|>=2 in every occupied column of A. Empty A columns contribute nonnegative amounts.

Every planar common figure occupies at least five distinct columns perpendicular to either coordinate axis. Indeed restrict to one matching-connected component, whose occupied columns are consecutive. With at most four columns, after translating the minimum to 0 its indicator has X-degree at most 3. Divisibility by (1+X)(1+Xt) gives quotient K0+X K1 with K0 nonempty binary and K1 either zero or binary (from the extreme coefficient t K1). The coefficient of X includes (1+t)K0, which has a double coefficient because K0 tiles by the unit t domino. This is impossible. Therefore

    |P minus Q| >= 2*5=10,
    |P union Q| >= |U|-|A|+10.

For a three-slice prefix A,U,V of a common 3D figure, forced arrivals give P union Q contained in V, and masses are multiples of 8. Hence

    v >= u-a+16.                                    (1)

This improves the previous +8 bound. The fiber variation argument does not assume connected A,U, nor any bounds on their diameters.

## 2. Interior-slice rigidity

In a matching-connected 3D component, consider slicing along x. Let S_i be the starting points of positive x-dominoes at level i, with S_i represented in the common transverse coordinates. Both interslice matchings (e1 and e1+e2) have the same counts k_i of starts, since both obey k_i=|A_i|-k_(i-1) with zero initial count. At each internal cut k_i>0; otherwise neither interslice matching crosses it, and all other matchings preserve x.

The full e1 tile-start indicator is F/(1+X). It is divisible by (1+Y)(1+Z)(1+YZ) because the five direction binomials are pairwise nonassociate primes in the integer Laurent ring. Each individual S_i coefficient in X is divisible by this transverse product. The same holds for incoming e1-domino endpoints, which are the preceding S_(i-1) at transverse coordinates unchanged. Thus every k_i is a positive multiple of 8 at an internal cut, and each interior layer is partitioned into two nonempty subsets individually having all three alternating line sums zero.

Every 16-point planar common figure is matching-connected, since each component has at least 16 points. The exact small catalogue consists of the following two normalized column-mask words, with bit j representing transverse height j:

    (6,15,15,30,24)
    (3,15,30,30,12).

Neither has an 8-subset with all three alternating line sums zero. The [small independent verifier](../sims/verify_unit_384_agent19.py) exhausts the mass-8 and mass-16 catalogues using the exact connected width bound m/4+1 and the row matching recurrence (no solver); then it checks all 2*binom(16,8)=25740 subsets by integer line sums. Divisibility by the three binomials implies those sums vanish, so an interior 16-point layer is impossible. This proves interior mass >=24. Interchanging x,z gives the other axis.

## 3. Four-slice boundary mass and the global bound

Let the first four masses along an axis be a,u,v,w. From the previous [exact prefix theorem](overlap-prefix-320-agent19.md), u>=48, and if u<=56 then v>=64. Therefore a+v>=80 when u<=56 (a>=16); when u>=64 the same inequality follows from (1). Writing the fourth cut count k_3, we have k_0=a, k_1=u-a, k_2=v-u+a, and w=k_2+k_3. Thus

    a+u+v+w = 2(a+v)+k_3 >= 160+8=168

when the axis has width at least five. Inversion gives the same final-four bound.

By the [exact arbitrary-y transverse width theorem](overlap-unit-mass-agent19.md), at least one of the x,z widths of a matching-connected component is L>=9. Its first four and last four slices are disjoint, and the intervening L-8 slices are interior and each have at least 24 points. Hence

    |F_component| >= 336+24(L-8) >= 360.

The five distinct direction prime binomials give 32 dividing the mass of each component, hence the mass is at least 384. Summing components completes the proof.

In particular any hypothetical component of mass 384 has both transverse widths <=10, at least one in {9,10}. The equality regime of the cut-count inequalities may aid a future finite-mass exclusion.

## Reproduction and limits

Run the new small test:
    python3 problems/higher-dimensional-common-tiling/sims/verify_unit_384_agent19.py

The mass-56 catalogue and cover exclusions and earlier 8x8 width theorem remain dependencies for the global numerical bound. The new variation and cut-start divisibility arguments are analytic. No SAT infeasibility or search cap is used as evidence in the theorem. No remaining positive parameter pair is solved.
