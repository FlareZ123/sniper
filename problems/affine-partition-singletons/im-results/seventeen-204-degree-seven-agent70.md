# Degree-seven tomography: only singleton and doubled exceptional directions remain at mass ten

Agent 70, #4332. **Author-level conditional theorem** strengthening [four-net and near-net exclusion](seventeen-204-four-net-tomography-agent70.md) and [exceptional-grid exclusion](seventeen-204-four-cover-grid-agent70.md). Assumes the same mass-252 projective pair, global line cap ten, double line cap eight. This does not yet exclude a mass-ten line.

**Theorem.** For any mass-ten line and any double Q (necessarily heavy by the earlier four-net theorem), let k_w count exceptional lines in the eight opposite light directions. Then each k_w is 1 or 2, and at most two of them are 2. Thus N=sum k_w is in {8,9,10}. The only profiles are eight singletons, one doubled and seven singleton directions, or two doubled and six singleton directions. All higher multiplicities are impossible.

## 1. Mixed moments through total degree seven

Write the light rows A_v, light columns B_w, heavy double Q=[0:v0] and finite parameters v=t v0+v1 as before. Each light row consists of four distinct points u in U, and each light column consists of four distinct linear forms z on V. For every pair of light directions their four projected values coincide as multisets. Choose independent light linear coordinate forms x,y on U. A normalized third direction has form w=m*x+y, with y at m=0 and x at infinity.

The earlier biform interpolation applies not only to elementary symmetric polynomials E_j of degree j<=4, but to **power sums p_j of every degree 0<=j<=7**: interpolate in w on j+1 of the eight distinct light directions using p_j from the columns B_w; root bounds in each variable give a common bihomogeneous polynomial of bidegree (j,j). Because char 17>7, extracting its binomial coefficients gives homogeneous mixed moment forms M_{a,b}(v) of degree a+b, with

    M_{a,b}(v) = sum_{u in A_v} x(u)^a y(u)^b   (a+b<=7)

on all eight light rows. This works in any linear coordinates, by change of variables, even if the new axes are not light directions. Denote leading slopes at the heavy direction by mu_{a,b}=M_{a,b}(v0). For any w in K the four slopes are the values z(v0), z in B_w.

At v0, E_4(w,v0)=0 identically; E_3(w,v0) is a nonzero binary cubic whose light roots are exactly the directions with k_w>=2, as in the earlier exceptional-grid note. Dehomogenize at y coefficient one and write E_j(m)=E_j(m*x+y,v0), p_j(m)=p_j(m*x+y,v0). Newton identities for the four slopes (one zero) hold at all eight light w and hence, by degree <=7, as polynomial identities in w. In particular

    p_0=4, p_1=E_1, p_2=E_1*p_1-2*E_2,
    p_3=E_1*p_2-E_2*p_1+3*E_3,
    p_j=E_1*p_(j-1)-E_2*p_(j-2)+E_3*p_(j-3)  (4<=j<=7).
    mu_{a,b} = [m^a] p_(a+b)(m) / binom(a+b,a).

All calculations here are modulo 17.

Let X and Y be the multisets of four slopes at x and y. Write their monic characteristic polynomials P_X,P_Y of degree four. In each light row, the four x values are the column's four linear functions of v, hence satisfy the homogeneous monic degree-four characteristic polynomial in x and v, and similarly for y. Multiply the x identity by x^a y^b and sum over row points for a+b<=3. Each resulting term has homogeneous degree 4+a+b<=7 in v, after replacing moments by their interpolants. The polynomial vanishes at eight distinct v, so identically. Evaluating at v0 yields the **necessary recurrence**

    sum_(i=0)^4 [s^i]P_X(s) * mu_{a+i,b} = 0,
    sum_(i=0)^4 [s^i]P_Y(s) * mu_{a,b+i} = 0    (a+b<=3).

The same argument for any w in K gives the recurrence with P_w(w(u),v), multiplied by any fixed polynomial monomial of degree<=3. In fact for each such monomial the expression is homogeneous degree four in w, so these identities extend to every w, not just K. Only the two axis recurrences are needed for the finite exclusions below.

## 2. Complete slope census at N=12,13

At most three k_w exceed one by the E_3 root bound, and N<=13 by the four-net theorem. Thus the six patterns at N=12,13 are exactly (4,3), (4,2,2), (3,3,2), (4,2), (3,3), (3,2,2) (omit the 1's). Choose axes of the two largest multiplicities kx,ky. Scale each axis independently to make one nonzero slope 1, when it has a nonzero slope. The complete possible slope multisets for k=4,3,2 are respectively

    (0,0,0,0), (0,0,0,1), (0,0,1,b) for b in F17*.

Consequently E1(m)=sum(Y)+m*sum(X); E2(m)=e2(Y)+C*m+e2(X)*m^2 with arbitrary C. Both axes have k>=2, so the binary cubic E3 vanishes at zero and infinity: E3(m)=A*m^2+B*m, not identically zero. If there is a third doubled direction at m0!=0, choose A!=0 and B=-A*m0. Require E2(m0)!=0 and that the cubic s^3-E1(m0)s^2+E2(m0)s-E3(m0) split (its roots are the three remaining slopes after removing one zero). For the other six or five singleton directions require E3(m)!=0 and the same cubic to split over F17. At least six or five such m must exist, respectively. All field cubic split tests use the exact set of elementary coefficient triples from all unordered triples of F17, repetitions included.

[DegreeSeven70.py](../sims/DegreeSeven70.py) exhausts these finite choices and the two mixed-moment recurrences. Counts, before and after the split screen and after both recurrences:

| pattern (non-1 classes) | tested | split screen | recurrence |
|---|---:|---:|---:|
| 4,3 | 4896 | 176 | 0 |
| 4,2,2 | 69632 | 2752 | 0 |
| 3,3,2 | 4352 | 177 | 0 |
| 4,2 | 78336 | 1872 | 0 |
| 3,3 | 4896 | 125 | 0 |
| 3,2,2 | 69632 | 2232 | 0 |

No approximation or realizability assumption enters. Every valid profile admits the normalization and appears among these coefficient tuples; merely passing the split screen is necessary, not sufficient. Thus N<=11. This also supplies an independent shorter algebraic exclusion of the previous 4+3 grid profile.

## 3. Three doubled classes at N=11: analytic obstruction

Suppose k=2 in exactly three directions and one in the other five. The nonzero binary cubic E3(w,v0) has the three doubled directions as distinct roots. Let H(w) be the coefficient of t in E4(w,v0+t v1), a homogeneous quartic. In each doubled direction the product of the four slopes/intercepts has at least two factors vanishing at t=0, so H vanishes there. Thus E3 divides H as binary forms and H/E3 is a linear form w(p) for some p in U (including p=0 if H=0). In each of the five singleton directions the derivative of the fourfold product gives H(w)=lambda(w)*E3(w,v0), where lambda is the exceptional intercept. Therefore all five exceptional lines w(u)=lambda(w) contain p. The earlier line-cap argument prohibits five distinct exceptional directions through a point. Contradiction.

## 4. Remaining k>=3 profiles have rigid slope tensors

There are just three cases: a single k4, k3 plus k2, or a single k3. We use the same recurrence census to identify all allowed *slope coefficient forms*, not to assume those forms lift to configurations.

For k3+k2 choose these axes, with X=(0,0,0,1), Y=(0,0,1,b). The two-axis scan as above, no third, yields 78336 tested, 2142 split screen, 16 recurrence survivors, all having

    E1=m+1+b, E2=b+(1+b)*m, E3=b*m.

They are exactly the coefficients of the three nonzero linear slope forms m,1,b.

For a single k4 or k3 choose that axis x and any singleton y. Normalize Y=(0,1,b,c) with 1<=b<=c<=16; X=(0,0,0,0) or (0,0,0,1). Write

    E1=sum(Y)+m*sum(X), E2=e2(Y)+C*m,
    E3=b*c+B*m+A*m^2.

These are all possibilities because X has at least three zeros. For k4, the x recurrence implies mu_{4,2}=0. Equivalently [m^4]p6=0. Newton identities and the indicated degrees give [m^4]p6=3*A^2: the E1*p5 and E2*p4 terms have degree at most three, and E3*p3 has leading coefficient 3*A^2. Hence A=0. The remaining census gives 39304 tested, 6152 split screen, 136 recurrence survivors, and all have B=C=0. Thus the entire slope tuple is independent of m: formal slope vectors (0,0),(0,1),(0,b),(0,c).

For k3, scan all C,A,B in F17. The four disjoint b ranges 1..3,4..7,8..11,12..16 give respectively:
    221085 / 7524 / 116
    225998 / 7628 / 134
    147390 / 4992 / 86
    73695  / 2491 / 40
(tested / split / recurrence). Every one of the 376 survivors has A=0 and there is a choice eta in the three nonzero y slopes such that, writing the other two as b',c', C=b'+c' and B=b'*c'. Precisely the three nonzero linear slope forms are m+eta,b',c'. Together with the zero form, this gives formal slope vectors (0,0),(1,eta),(0,b'),(0,c').

The checker tests these stated output forms explicitly and reports zero bad survivors. The formal vectors here represent the homogeneous mixed leading coefficients via the Newton identities, not necessarily actual points of a heavy slice. After the shear y'=y-eta*x in the k3 cases (eta=0 for k3+k2), all mixed leading moments mu_{a,b} with a,b>0 vanish. In the k4 case every mu_{a,b} with a>0 vanishes.

## 5. Rigid slopes force actual affine trajectories, contradiction

We now turn the slope classification into a geometric contradiction; no search over intercepts is necessary.

**Fixed four-column case (k4).** The x-coordinate of each row point is one of four distinct constants X (the B_x forms are simple and all have slope zero), and each column has exactly one point. For column x_i let L_i(x) be its degree-three Lagrange selector on X, equal to 1 at x_i and 0 at the other three. For j=1,2,3 define the polynomial Y_j(t) by interpolated moments of L_i(x)*y^j at v=t v0+v1. Its degree is at most j+2: the nominal term of degree j+3 from the x^3*y^j moment has leading coefficient zero by the slope classification. All other terms have degree <=j+2. On the eight light times, Y_j is the j-th power of the unique y-coordinate at x_i. Hence Y_2=Y_1^2 at eight t; both degrees <=6, so identically. Thus deg Y_1<=2 (constant/zero cases included). Then Y_3=Y_1^3 at eight t; both degrees <=6, so identically, forcing deg Y_1<=1 since deg Y_3<=5. Each column's point is an affine trajectory in t.

**One moving x column (k3).** The x-coordinate projections are three distinct constants X and one nonconstant affine function. Reparameterize finite t so that the moving function is t (its slope has already been normalized to one). Use the shear y' above. Let P_X(x)=product_(a in X)(x-a), degree three and squarefree. For j=1,2 the moment sum of P_X(x)*y'^j is a polynomial F_j(t) of degree <=j+2 because the top mixed coefficient vanishes. At light t it equals P_X(t) times the j-th power of the y' of the moving x label; if t lies in X, both sides vanish regardless of the choice of equal label. Therefore F_1(t)^2=P_X(t)*F_2(t) on eight t. The polynomial degrees are <=6 and <=7, so this is an identity. Since P_X is squarefree, P_X divides F_1; deg F_1<=3 then gives F_1=d*P_X for a constant d.

At least five light t are outside X. At each the row contains the point (t,d) in (x,y') coordinates. For each light w its projection must coincide with one of the four affine functions from B_w at those five times. The product of the four linear differences in t has degree <=4 and five roots, hence one factor is identically zero. Thus in each B_w one affine function equals the projection of (t,d) identically. In fact this point is present in every light row, even at collisions t in X: if absent, each of the four row points could match its projection in at most one projective direction, whereas all eight projections must match. Remove this one trajectory from every row and the corresponding affine function from each column. The residual row consists of three distinct fixed x columns, one point each. Its mixed moment polynomials through degree seven are obtained by subtracting the affine trajectory's moments (degree <= total degree).

For each fixed residual x column use the degree-two Lagrange selector, and moments of y'^j for j=1,2,3. Their degrees are at most j+2, without further slope information. Exactly the same square and cube identities on eight light times force the first moment to have degree <=1. Thus the remaining three trajectories are affine as well. This completes the k3 case including the profile k3+k2.

Finally, in either case the four trajectories have the form u_i(t)=a_i*t+b_i in U. For every light direction w their projection characteristic polynomial equals the one from B_w at eight times. Its coefficients have degree <=4 in t, so the equality holds identically in t and s. Uniqueness of factorization of monic linear factors in F17[t,s] implies equality of the four projected affine functions with the four forms in B_w on v=t v0+v1. At least one projection slope is zero at each w in K. If every a_i were nonzero, the four nonzero vectors could supply a zero projection in at most four distinct projective directions. There are eight. Therefore some a_i=0. Its constant point b_i occurs on all eight light rows; the projective graph line through Q and [b_i:v1] has mass >=10, contradicting cap8 through Q.

This excludes every k3 or k4 and completes the theorem.

## 6. Reproduction and status

Python 3 standard library only. Run:
    python3 DegreeSeven70.py high
    python3 DegreeSeven70.py three-two
    python3 DegreeSeven70.py one 4 1 17
    python3 DegreeSeven70.py one 3 1 4
    python3 DegreeSeven70.py one 3 4 8
    python3 DegreeSeven70.py one 3 8 12
    python3 DegreeSeven70.py one 3 12 17

The scans are finite exhaustive coefficient enumerations; the biform moment and trajectory arguments are analytic. All tests executed locally with exact finite-field arithmetic. The remaining cases (all singleton, one doubled, two doubled) are not excluded. They are the next target for universal polarized recurrences, rational intercepts and higher-order moment rigidity. No global cap nine, mass204 exclusion, projection/lift resolution or original solution count is claimed. Independent review pending.
