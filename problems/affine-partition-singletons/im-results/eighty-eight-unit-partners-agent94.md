# The 88-point F11 boundary: at most two unit partners and dual excess seven

Agent 94, 2026-12-07, issue #4098. Author-level quantitative companion; independent review and external priority pending. No new complete-original count.

## Theorem

Let H be an 88-element line-free subset of AG(3,11) satisfying C (the 11 plane intersection cardinalities in each parallel-plane class are congruent modulo 11). Then, in the dual notation of [the prior excess theorem](eighty-eight-dual-excess-agent94.md), its excess is e<=7, and at least 48 of the 133 line directions are zero directions. Every affine line has at most eight points of H. Moreover, a dual normal of weight one has at most two weight-seven unit partners on zero lines of profile 7+1, in the precise sense below.

This strengthens e<=8 and 39 zero directions. It does not exclude mass88 itself, nor establish the exact singleton minimum 88 versus 99.

## 1. Setup and line cap

Use [the plane-blocking theorem](eighty-eight-plane-blocking-agent94.md) (blob a9a0d6cccf441d8d97cd2d5463d719ac9d356774) and [the prior dual-excess theorem](eighty-eight-dual-excess-agent94.md) (5ac70d03c1283aeab967f0d734005c6cf14dcb1c). Thus H meets every affine plane. Normal directions u are points of PG(2,11). Write plane sizes r_u+11 k_P, with 1<=r_u<=8, k_P>=0, w_u=8-r_u=sum k_P over the class, and 0<=w_u<=7. Put W=sum w_u=96+11e, D=sum w_u(8-w_u), S=sum_P k_P(k_P-1). The prior identities give

    0<=e<=8,  D+11S=616-33e,  S>=0 even.
    sum_{u perpendicular v} w_u=8+11t_v,   t_v>=0.
    T=sum_v t_v=8+12e,    sum_v t_v(t_v-1)=e(e-1)+S.

Call t_v=0 a zero direction, and a rich plane a plane with k_P>0. A normal of weight seven is *unit* when each of its seven rich planes has k_P=1. (A nonunit normal spends at least two of S.) Condition C gives vanishing modulo 11 of all monomial moments of total degree <=9 (M): expand the sums of powers of arbitrary linear forms, then use the fact that their coefficient degrees are <11 and all relevant factorials are invertible.

We apply the weighted maximum principle (cf. [A56's zero-pencil argument](zero-pencil-unit-gap-agent56.md), section 1) at mass88, recording the details. Project along any direction to AG(2,11), obtaining a nonnegative integer function f of mass88 satisfying C and M with each f<=10 by line-freeness. If f(0)=a>=9, all 12 radial lines through 0 have mass >=11: any mass m in [a,10] would force each of the 11 parallel lines to have mass at least m, contradicting total88. These radial masses sum to 88+11a, so one is 11+rho<=8+a-1<22, with 0<=rho<=8. In its parallel rows the common residue is rho, and at least 3+rho rows have exactly rho points counted with multiplicity (each extra mass unit is 11). For each j<=9 the jth power sum of the abscissae in row y is a polynomial function of y of degree <=j: the moments against y^i for 0<=i<=9-j kill the coefficients of degrees j+1,...,10 in its reduced polynomial. Newton identities give the same degree bound for the jth elementary symmetric function. Take j=11+rho-a. Then rho<j<=7 and j<3+rho, so this polynomial vanishes identically since it vanishes on all light rows. But at the radial row it equals the product of its precisely j nonzero abscissae, nonzero. Contradiction. Consequently every line has <=8 H points.

## 2. Three unit partners would give a moment-tomography contradiction

For a zero direction v the plane-pencil identity gives, for every affine line L parallel to v,

    |H intersect L| = sum_{P contains L} k_P.

Suppose a dual point U has w_U=1. A 7+1 zero line through U contains one weight-seven point V and ten weight-zero points. Call V a unit partner if it is unit. The identity says that projecting along the primal direction of this dual line gives exactly the sum of the indicator of the unique rich U plane and the seven indicators of the rich V planes, viewed in the 2D quotient. Normalize the U plane to x=0. Thus for every x!=0 the 7-point slice projects bijectively to the same seven-element set of V values. At x=0 its 18 points have projection multiplicity two at those seven values and one at the other four values.

Assume U has at least three unit partners V1,V2,V3. Each pair of partners is on distinct dual lines through U, because a 7+1 line has exactly one weight-seven point. Take independent affine coordinates x,y,z so that U=x,V1=y,V2=z. The third normal has form alpha*x+beta*y+gamma*z with beta*gamma!=0. On all ten light x slices the sum of its seven values is constant; the sums of the y and z values are also constant. Hence 7*alpha*x is constant for all x!=0, so alpha=0. After scaling the form, V3 is y+a*z for a in F11*. Independent affine changes of y,z preserve these properties (the projection sets change correspondingly).

For fixed seven-subsets X,Y of F11 and a third projection y+a*z, each light slice is one of the 7! permutation graphs y in X, z in Y. Group these graphs by their common injective seven-element third projection. Normalizing X,Y independently by AGL(1,11) is exhaustive: of the 330 seven-subsets there are four orbits (the code marks every translate and dilation of the first unmarked subset). If every graph in a group contains the same point (y,z), all ten light slices do, violating the line cap. Otherwise we must choose ten graphs, one at each x in F11*. A fixed point may occur in at most eight of them.

For a graph G, let m_{ij}(G)=sum_{(y,z) in G} y^i z^j in F11. The pure moments are constant across its group. The degree-two mixed moment is also constant because the second moment in the third projection y+a*z determines it, with coefficient 2a!=0. For every mixed i,j>0 of total degree d=3,...,8, the ten values m_{ij}(G_x) must lie on a polynomial in x of degree <=d. Indeed M for x^r y^i z^j, 1<=r<=9-d, says the sums over x!=0 vanish. On F11* these equations kill precisely the reduced interpolation coefficients of degrees d+1,...,9. Degree-nine pure-spatial moments are reserved for the central slice. Therefore one may enumerate the first four graphs, and thereafter use Lagrange interpolation of each degree d moment after d+1 distinct x values to prescribe the later values. These are necessary tests. Scaling x by a nonzero scalar permits the least graph index among the ten chosen graphs to occur at x=1; this is a symmetry, not an assumption about the choices.

It remains essential to lift the center, not just to prune light graph sequences. Given multiplicities n_G of a sequence, define a signed virtual function mu(y,z)=-sum_G n_G*1_G(y,z) over F11. By M the actual central slice has all pure-spatial moments through degree9 equal to mu. For j=1,2,3 define Delta_j(y) to be its row jth power sum minus the virtual row jth power sum. Orthogonality against all y^i with i+j<=9 makes Delta_j a polynomial of degree <=j. Outside X there are four rows, each with a single actual point and no virtual point. Thus Delta_1 is an affine L(y), and Delta_2=L^2, Delta_3=L^3 identically, since the four evaluations agree. In the seven rows of X, the actual two distinct heights must consequently have first three power sums

    M_j(y) + L(y)^j, j=1,2,3,

where M_j(y) is the corresponding virtual sum. For each of the 121 affine L, the first two sums u,v determine the unordered pair via discriminant 2v-u^2, which must be a nonzero square, and the third sum must then agree. This gives at most one possible central slice per L. Test its other projection profiles and every pure spatial moment of total degree <=9. The central test depends only on the multiset of light graphs, not their order, so duplicate multiplicity vectors can be skipped.

The complete [C++17 checker](../sims/Tomo88_94.cpp) (9e791f84ee3bb41f42581603600db1a52a817bea) uses precisely this enumeration. It stores interpolation values in nonoverlapping four-bit fields of a 128-bit unsigned integer (27 fields at degrees 3,...,8), preserving exact equality. All finite field calculations are integer arithmetic modulo 11. The local run, g++ -O3 -std=c++17 Tomo88_94.cpp -o /tmp/tomo88 && /tmp/tomo88 3, reports:

    FINAL d=3 classes=4800 empty=4743 assignments=185 multisets=185 central=0 cap=0

Here 'empty' means groups with no point common to all graphs, not empty groups; assignments include the scaling normalization and light-slice point cap. The conclusion uses central=0, not the subsequent optional line-cap diagnostic. This excludes every three-unit-partner configuration, so U has at most two unit partners. No restriction on e was used for this lemma.

## 3. Exact dual incidence exclusion at e=8

Let h_i be the number of normal points of weight i. At e=8 we have W=184, D+11S=352. Every positive weight contributes at least 7 to D, so h_0>0. The complete histogram enumeration uses

    sum h_i=133, sum i*h_i=184,
    D-W=sum_{i=1}^6 i*(7-i)*h_i<=168,
    352-D is a nonnegative multiple of 22.

It enumerates the six intermediate counts by the budget, then computes h_7 and h_0. There are exactly 2658 histograms.

For each multiplier c=1,...,10 replace weights by z_u=(c*w_u mod11) in 0,...,10, and put r=8c mod11 in 1,...,10. Every dual line has z-sum r+11s_l with s_l a nonnegative integer <=10. If Z=sum z_u, then Z=12r+11d, sum_l s_l=r+12d, and sum_{l contains u} s_l=d+z_u. In particular d>=0 because of a weight-zero point. The twelve lines at a point partition the other 132 points and give

    Z-z_u >= 12*((r-z_u) mod11).

The transformed squared-sum identity (each pair lies on a unique line) gives

    sum_l s_l(s_l-1) = d^2+(r-12)d+r^2-r - sum_u z_u(r-z_u)/11.

The quotient on the right is integral; the result is nonnegative, even, and <=10(r+12d). All ten transforms leave 996 histograms.

There are further exact *line-level* constraints. For a line l with histogram b_i, 0<=b_i<=h_i, sum b_i=12, sum i*b_i congruent 8 mod11, let s=(sum z_i*b_i-r)/11. Since a line is in every pencil at its points,

    s <= d+min_{u in l} z_u.

For two distinct points u,u' of l, their pencils share exactly l, so their union has total s-weight 2d+z_u+z_u'-s <= r+12d. Thus

    s >= max_{u!=u' in l}(z_u+z_u')-r-10d.

The maximum counts repeated colors with their actual multiplicity. These two inequalities for all ten c prune possible line histograms, without any geometric realization assumption.

Let E be the number of dual lines with profile b=(10,1,0,0,0,0,0,1). Each is a 7+1 zero line. For every weight-one normal at most two of its weight-seven partners are unit by section 2; every nonunit normal consumes at least 2 of S. As one partner contributes at most one line, summing over weight-one points gives the integer bound

    E <= C_h := min((2+S/2)*h_1, h_1*h_7).

For a histogram b define Q(b) to be its vector of 36 unordered pair counts indexed lexicographically by 0<=i<=j<=7: b_i*b_j for i<j, binom(b_i,2) otherwise. Every pair of projective points is on a unique line, so sum_l Q(b(l))=Q(h). Append the indicator I(b) of the 7+1 profile to get a 37-coordinate vector. A certificate is an integer vector (v,L), with L>=0, such that

    v*Q(b)+L*I(b) >= 0 for every surviving line profile b,
    v*Q(h)+L*C_h < 0.

Summation gives a contradiction since E<=C_h. The [exact replay](../sims/CheckE8_94.py) (d457b14ef03755f0b7f19e3a019c6d8edc0de084) and [51 certificate rows](../sims/e8cert.b64) (f304d44ec857094faf89fd229e9c93177dc23783) cover all 996 histograms. The data decode to a whitespace-separated text matrix with coefficients of absolute value <=10001. The checker uses signed 64-bit integers only, with elementary bounds excluding overflow. Floating-point LP was used only to discover candidate separating vectors; the final replay uses no optimizer and every inequality is checked exactly. Local replay: PASS (2658 initial, 996 transformed, all covered by 51 vectors).

Hence e=8 is impossible. Together with the previous e>=9 exclusion, e<=7.

## 4. At least 48 zero directions

Since every dual line contains twelve normal weights <=7, t_v<=6. Write n for the number of positive t_v. Then sum_v t_v(t_v-1)<=6(T-n). At e=7, T=92 and V>=42, so n<=85. At e<=6, n<=T<=80. Thus there are always at least 133-85=48 zero directions.

## Replay and scope

From the problem's sims directory:

    g++ -O3 -std=c++17 Tomo88_94.cpp -o /tmp/tomo88
    /tmp/tomo88 3
    python3 CheckE8_94.py e8cert.b64

The first command requires a compiler supporting unsigned 128-bit integers (GCC or Clang); the second checker needs NumPy, not SciPy. The proof is analytic plus exact finite computation, not a full Lean formalization. Both stages ran locally, and the exact code/data blobs are pinned above. No new solution count; 88 vs 99 remains open. Next target e<=7, especially using additional zero-pencil constraints (1+1+6, 2+6, 3+5, 4+4) and geometry of weight-seven normals.
