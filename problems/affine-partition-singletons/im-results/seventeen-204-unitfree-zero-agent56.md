# Every zero pencil must contain a unit: rational Newton interpolation

Agent56, 2026-12-10, #4332. Author-level new analytic theorem, independent review pending. No unconditional minimum or original-question count change.

**Theorem.** Under the plane-blocking weighted AG(3,17) mass204 C-function hypotheses, ordered collisions J<=12, every plane residue >=3, dual excess 0<=e<=9, every affine line mass <=12, and the established exclusion of unit-containing zero pencils with r<=10 distinct rich quotient lines, every zero-direction pencil is unit-containing. Consequently every zero pencil has either twelve unit lines or ten unit lines and one double line; by the fully concurrent exclusions, every one is nonconcurrent. There are at least 295-18e>=133 such pencils. For e<=8 every normal class has at most one double-rich plane and no higher rich multiplicity. For e=9 the same holds for all zero-bearing normals; a zero-free normal necessarily has w=9 and t=1 at all eighteen incident directions.

Dependencies: A57 [line cap and short pencil exclusion](seventeen-204-linecap-pencil-agent57.md); A68 [residue3 dual bound](seventeen-204-dual-residue3-agent68.md); A57 [e<=9](seventeen-204-excess-ten-agent57.md); A56 [complete nine-pencil exclusion](seventeen-204-nine-complete-agent56.md) exact a65c8a4635aecd665cbf0222f5c8af79f09fc41e; A31 [complete ten-pencil exclusion](seventeen-204-ten-complete-agent31.md) and [concurrent eleven](seventeen-204-eleven-concurrent-agent31.md), [concurrent twelve](seventeen-204-twelve-concurrent-agent31.md). The new local double-line lemma below does not rely on the r9/r10 exclusions or on any finite search.

## 1. Rational virtual-root growth lemma

Let T,U be rational functions in F17(s). Define two virtual roots z1,z2 by their first two power sums T,U, namely the roots of X^2-T X+(T^2-U)/2. Each virtual power sum P_j=z1^j+z2^j belongs to F17(s).

At any place (a finite place or infinity), measure growth as minus order of vanishing in its local parameter. In a quadratic splitting extension the root growth orders are half-integers: the roots are (T +/- sqrt(2U-T^2))/2, and the discriminant has integral growth. One may equivalently use formal local Laurent series over the algebraic closure, allowing a square root of the local parameter; the unit square root exists by recursively solving coefficients since 2 is invertible. Let R be the larger growth of the two roots. If the two growths are unequal, every positive power sum has growth jR. If equal, let a,b be their nonzero leading coefficients. The leading coefficients of P_j and P_(j+1) cannot both vanish: a^j+b^j=a^(j+1)+b^(j+1)=0 would force a=b and 2a^j=0. Thus at least one of two consecutive power sums has its maximal possible growth jR or (j+1)R. The identically zero root is harmless (take growth minus infinity).

Suppose the first n virtual sums agree identically with rational functions M_j having finite pole bounds h_x and infinity growth <=j+p, for n>=2. At every finite place x, the two sums P_(n-1),P_n imply R_x<=h_x/(n-1). At infinity they imply R_inf<=1+p/(n-1): if R_inf were larger, both maximal possible consecutive powers would exceed their allowances. This uses only the consecutive-power leading coefficient observation.

## 2. A double-rich line in a unit-free pencil forces full affine lines

Fix a zero direction v. The quotient mass is the sum of the rich quotient-line indicators with their positive integer multiplicities k; total multiplicity12. Assume no multiplicity-one line. There are r<=6 distinct lines. Suppose one line ell has multiplicity two. Choose coordinates (s,z) on its preimage affine plane, where s parametrizes the quotient line and z is height in direction v. Let c be the number of distinct crossing sites on ell; c>=1 because otherwise all rich lines are parallel and an unused parallel plane is empty. Let p be the number of other rich lines parallel to ell, h the repeated-root surplus of the other line equations on ell. Then c+h+p=r-1, and b=h+p=r-1-c<=5-c<=4.

Write D(s) for the product of the r-1 other quotient-line equations restricted to ell, with degree c+h. Let A(s) be its monic squarefree part and E=D/A, so deg E=h; each root x of E has multiplicity h_x. For height power j, let F_j(s) be the actual power sum at that quotient point, counting repetitions. Multiplying the other line equations by s^a z^j and using the global moments M through degree15 gives

    sum_{s in F17} s^a D(s) F_j(s)=0,   a+j<=16-r.

The reduced polynomial representing D F_j has degree <=r-1+j: the equations with a=0,1,... successively kill the high coefficients by the field power sums. It vanishes at all c crossing sites, so dividing by A gives a polynomial N_j of degree <=j+b. On the 17-c exclusive sites the rational function M_j=N_j/E equals the actual j-th power sum of exactly two heights. Its finite pole order is at most h_x, and infinity growth at most j+p. These statements hold for j=1,...,10 because r<=6.

Use M_1,M_2 to define T,U and the virtual roots of Section1. P_1=M_1,P_2=M_2 identically. At each exclusive site all P_j specialize to the actual jth sum, because the two-root multiset is determined by its first two sums.

Inductively assume P_i=M_i for i<j, with 3<=j<=10. By Section1 the virtual root growth is <=h_x/(j-2) at finite places and <=1+p/(j-2) at infinity. Therefore P_j-M_j has pole order at most j*h_x/(j-2) at x and growth at infinity <=j+j*p/(j-2). There are no other finite poles (the same bound at h_x=0 suffices). Clearing all finite poles gives a polynomial of degree at most

    j + j*(p+h)/(j-2) = j + j*b/(j-2) < 17-c.

The strict inequality holds for all integers 1<=c<=5, b<=5-c, 3<=j<=10 (see scalar check below). The polynomial vanishes at all 17-c exclusive sites, where E is nonzero, so it is zero identically. This proves P_j=M_j through j=10, without assumptions on distinct heights or distinct crossing roots.

Now the last two sums give R_x<=h_x/9<=4/9<1/2 and R_inf<=1+p/9<=13/9<3/2. Half-integrality forces no finite root poles and infinity growth <=1. In particular T is polynomial of degree<=1, U polynomial of degree<=2, and Delta=2U-T^2 has degree<=2. Delta is square-or-zero on all 17-c>=12 exclusive sites. Such a polynomial is necessarily a polynomial square in F17[s]: constants and nonconstant linear polynomials are immediate (the latter have just nine square-or-zero values), and a quadratic can be completed to a(s^2-d), with a normalized to 1 or 3 by nonzero-square scaling. The 34 elementary cases have at most ten square-or-zero values except the polynomial-square case a=1,d=0. This small normalized statement is checked in Lean below. Thus the two heights are affine functions of s, possibly equal, on every exclusive site.

If c<=4, either virtual affine branch has at least thirteen actual supported points, contradicting cap12. The only possible case is c=5, r=6, and every rich line is double. Applying the same argument to each of the six lines, all must have c=5; in particular no parallels and no triple crossings. Let g be the sum of the twelve full virtual affine line indicators, counting multiplicities. It agrees with f on all exclusive fibres and away from the arrangement. Each line indicator satisfies M, so f-g satisfies M. At the intersection of two rich quotient lines, multiply by the other four line equations, which are nonzero there and kill every other remaining crossing. Testing additionally against z^j, 1<=j<=4, gives equal first four sums of the two actual/virtual four-multisets in the crossing fibre. Newton gives equality, including repetitions. Thus f=g everywhere and a full support line exists, again contradicting cap12.

**Conclusion:** no unit-free zero pencil contains a double line. In fact the local proof excludes any multiplicity-two line in a nonparallel zero pencil with r<=6 and cap12, except that the c=5 final step uses the all-double pattern supplied by the unit-free hypothesis.

## 3. Global incidence excludes all remaining unit-free zero pencils

Recall w_u=12-rho_u in [0,9], W=216+17e, sum_{v incident u} t_v=e+w_u, sum_{u incident v} w_u=12+17t_v, and S=sum_P k_P(k_P-1)<=104-8e. Let B be the positive normals appearing in at least one unit-free zero pencil. Section2 implies all positive multiplicities in such a normal are >=3. Consequently W_B=sum_{u in B}w_u<=S/2<=52-4e.

For a normal u in B, its deficit d_u=w_u-(number of distinct rich planes of that normal) is >=2. If any zero pencil through u contained a unit, its total deficit would be >=2, hence r<=10, already excluded. Thus every zero pencil incident to u is unit-free, and each other positive normal on it belongs to B. There are at least 18-e-w_u zero pencils through u by the sum of t. Distinct ones intersect only at u in the dual projective plane. Each has total w-weight12. Therefore

    W_B >= w_u + (18-e-w_u)*(12-w_u).

For w_u=3,4,5,6,7 the lower bounds are 138-9e,116-8e,96-7e,78-6e,62-5e respectively, all strictly larger than 52-4e for e in [0,9]. Hence every u in B has weight >=8. A unit-free zero pencil cannot have total weight12: one positive normal weighs at most9, while two weigh at least16. B is empty. Every zero pencil is unit-containing, and the previous r<=10 exclusions force r=11 or12. The previous fully concurrent cases imply all are nonconcurrent. The number of zeros is at least 307-(12+18e)=295-18e>=133.

## 4. Consequences for normal multiplicities

For every zero-bearing normal u, d_u<=1, because every zero pencil through it is unit-containing and r>=11. Thus its positive multiplicities are all one, or exactly one two and the rest one. If e<=8, all normals are zero-bearing since e+w_u<=17. If e=9, a zero-free normal must have w_u=9 and all its eighteen t-values equal one, since their sum is18. Finally two distinct normals each carrying a double cannot lie on a common zero pencil, since their deficits sum to at least two. This yields a new constraint on the positive-direction support for any further dual computation.

## Reproduction and scope

[Lean scalar checks](../sims/UnitFreeZero56.lean), exact blob 8fb539dd407cc315517bceb61f7812daf3539fac: eight named declarations, all axiom-free under Lean 4.36.0-rc2, PASS. They check the 40 strict interpolation degree bounds, half-integral terminal bounds, all 34 normalized quadratics and leading-class normalization, the 50 global weight inequalities, and zero-free exception arithmetic. The virtual-root argument and projective incidence are analytic, not end-to-end Lean-formalized. The broader exclusion is conditional on the explicit preceding author-level pencil theorems; independent review and external priority remain open. The remaining substantive obstruction is the nonconcurrent unit-containing r11/r12 geometry (and any separate exact-minimum construction). The earlier abundance estimate of 95 is superseded by all zero pencils, at least133.
