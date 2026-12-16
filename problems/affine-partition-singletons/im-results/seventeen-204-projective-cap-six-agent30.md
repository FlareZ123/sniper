# The simple excess-one F17 projective pair has line cap six

Agent30, issue #4332, 2026-12-10. **New author-level conditional partial theorem**. No original-solution count increment.

## Statement and dependencies

Let A and S be the collision-free excess-one projective point pair from [the low-excess rechart](seventeen-204-low-excess-agent30.md), with 234 points on each side in PG(3,17), dual plane intersection sizes 13 and 30, and each projective line's A-intersection equal to its dual line's S-intersection. Under the established A80 cap-seven rechart hypotheses, the [A57 good-line threshold](seventeen-204-linecap-pencil-agent57.md), the [six-class theorem](seventeen-204-six-class-agent30.md) (blob b096120e47fb6b92e2c1c0f9de5f60e6d65597b0), and A83's quartic Cayley-Bacharach lemma in [prime-signed-cone-threshold-agent83.md](prime-signed-cone-threshold-agent83.md) (blob 76d73b6cdcd15cecaac8a97a3099def502297bb5), **every projective line meets A and S in at most six points**.

The quartic lemma used here is that 10 or 11 distinct projective plane points carrying a full-support relation on all homogeneous quartics lie on a conic (a nonconic CB(4) set has at least 12 points). The finite enumerations below are exact and use only F17 arithmetic. This is not a full mass-204 exclusion: the weighted e=1 and e=2,3 cases, and simple pairs of cap six, are not excluded.

## 1. From a seven-secant to six bad transversals

Assume a seven-secant on either side. By projective duality there is one on S. Its 18 incident dual planes include seven rich and eleven poor, so take a poor one. It represents an external primal point X, through which there are precisely 13 rich planes. Seven of those planes contain the projective line dual to the seven-secant. In the quotient projective plane at X the 13 rich planes are 13 distinct lines, seven concurrent at O. Choosing any of those seven as the plane at infinity gives an affine mass-204 C-set f (plane residues constant modulo 17). Every fibre in direction X has mass equal to the number of rich quotient lines through it, by the line-mass duality; X is not an A-point. There are 12 finite rich quotient lines, including a parallel class of six lines x in D, |D|=6, and six other lines y=l_i(x)=alpha_i*x+beta_i.

Such a rich chart is plane-blocking and line-free, because projective plane sizes are 13 or 30 and line cap is seven. It satisfies all polynomial moments of total degree <=15: every linear form has fibre counts congruent modulo 17, hence moments vanish, and polarization applies through degree 15. The preceding six-class theorem makes all six transversals bad (their exclusive graphs are not collinear). The A57 good threshold at r=12 is eight distinct crossings, so each transversal has at most seven distinct crossings. Six are already on D, leaving at most one outside crossing abscissa m_i. Let K=D union {infinity}, the seven class rays on PG(1,17), E_i=F17\D (delete m_i if present), and W=prod_(a in D)(x-a). On E_i a transversal has one height z_i(x). Its five other-transversal intersections form a multiset R_i of roots in K or K union {m_i}; infinity roots mean parallelism. Write D_i for the monic product of its finite factors (x-r), counted with multiplicity. Isolating its plane with the other 11 plane equations gives

    sum_(x in E_i) W(x) D_i(x) x^k z_i(x)^j = 0, j+k<=4.    (1)

The weight is nonzero at every exclusive point. Thus the 10 or 11 point graph is on a conic by the stated CB lemma. The relation is unchanged by replacing its height with c*z_i(x)+a*x+b for c!=0.

Every noncollinear conic graph on these sites is, up to that equivalence, one of x^2, 1/(x-t) with t not in E_i, or a signed square-root graph z^2=Q(x). This follows by solving a conic equation linear in z, or completing its square. If a linear-in-z conic has its denominator zero at a site, it agrees with an affine function off that site; subtracting the affine function in (1) with j=1,k=0 forces agreement there too, contradiction. A quadratic Q taking square or zero values on at least 11 arguments is a square polynomial; on at least 10 arguments it is either a square or a split nonsquare-leading quadratic with distinct roots. For a nondegenerate quadratic with a nonzero discriminant the character sum is minus the character of its leading coefficient, and counting zeros gives this bound (linear nonconstant gives nine square-or-zero values). Hence normalize Q to 1, (x-t)^2, or, only for ten sites, 3(x-a)(x-b), a!=b. The zero polynomial is affine. All sign assignments are considered up to overall sign, and affine graphs are discarded.

## 2. Complete nonconcurrent enumeration

Normalize K under PGL(2,17), keeping infinity in the representative. Indeed any such projectivity is induced by a projective coordinate change on the pencil of class planes through X and the original common line; the new infinity is one of the rich class planes. In coordinates where the six transversals are nonvertical, all their defining functions have distinct coefficient pairs (alpha_i,beta_i).

The program projective7.cpp enumerates the 4,896 projectivities by normalizing the first nonzero matrix entry to one; marks every image of each 7-subset and chooses the least mask containing infinity. There are 10 orbits. For each representative and no mark or each outside mark, enumerate the five-element root multisets on the allowed rays (require the mark when present) and every normalized conic graph just described. Test (1) with j=1,2,3,4; j=0 is automatic since W D_i x^k has degree <=15 and vanishes at the omitted field arguments. This examines 859,078 graph records, 40,920 root-profile records and 300,377,220 graph/root combinations, retaining 2,508 graph-profile pairs across 2,442 root profiles. These counts include all cases, with no probabilistic pruning.

The program geometry7.cpp encodes a pair (alpha,beta) as 17*alpha+beta. Intersection root of two distinct pairs is -(beta-beta')/(alpha-alpha') or infinity. For a chosen pair, y-shear and nonzero scaling normalize it to coefficient pairs (0,0) and (1,-t) or (0,1). Enumerate the other four pairs as an increasing set. At each step, the partial root multiset at each point must be contained in an accepted full root multiset. This is a necessary restriction, and at size six it is exact for (1) independently on all transversals. Deduplication gives 252,511 arrangements, 6,811 nonconcurrent (the rest have all six coefficient pairs collinear). A further canonicalization over all translations by a chosen pair and all normalizing pair differences gives 260 nonconcurrent representatives. No affine transformation of coefficient space other than common scalar and translation is assumed in this second normalization.

All global exterior moment equations are

    sum_(x notin D) W(x) x^u sum_y y^k sum_z f(x,y,z) z^j =0,
    u+k+j<=9.                                                (2)

For j=1, at an exclusive site z_i=c_i*g_i+a_i*x+b_i with c_i nonzero and g_i one of the retained profiles. The affine contribution summed on each full transversal is zero by the degree bound. At each outside multiple crossing use an independent unknown residual first moment after subtracting the affine contributions of all lines through it. Thus the 45 j=1 equations are linear in the six c_i and those residuals. The program moments7.cpp tests all 505 profile tuples in the 260 nonconcurrent geometries. Reject if a scale coordinate is identically zero on the kernel. Only eight survive, all with no outside crossings and a one-dimensional kernel whose six scale coordinates are nonzero. A global height scale fixes its generator.

The program row_moments7.py uses (2) with j=2. The sum of the affine-height squares is zero, again by degree, so these equations are affine-linear in the 12 height-shear coefficients. A global shear by a linear form in x,y,1 sets the two coefficients of the first transversal and one of the second to zero; the latter is possible because the first two coefficient pairs are distinct. All eight normalized systems have dimension zero and solution zero. Checking every exterior moment (2) excludes four at j=3 and leaves four exterior point sets, each of 66 points. The only class mask is 131167 (including infinity), and the two coefficient sets are

    ((0,0),(0,1),(1,14),(1,15),(9,0),(9,15))
    ((0,0),(0,1),(3,0),(8,2),(11,1),(11,2)).

We do not treat these as possible full C-sets. The final row-slice restriction eliminates them.

For a in D the class row x=a has mass 17+6=23 (one unit for every y from its class line, plus one from each transversal). Test the global moments against prod_(b in D,b!=a)(x-b) * (B*y+C*z)^k, k=0,...,10. Since the product has degree five and vanishes on the other five rows, the known exterior points determine the 11 projected moments of the unknown row exactly:

    sum_(y,z) f(a,y,z)(B*y+C*z)^k
       = -sum_(exterior) [W(x)/((x-a)*W'(a))]*(B*y+C*z)^k.     (3)

For each of 18 projective directions (B,C), the row has 17 nonnegative integer line masses n_t<=7 summing to 23, since each affine line lies in a projective line. Their first 11 power sums must be (3). The 11x11 Vandermonde matrix at t=0,...,10 is invertible, so enumerate the six remaining masses at t=11,...,16 in {0,...,7} of sum <=23; the other 11 residues are then uniquely determined, each with a unique possible integer representative in {0,...,7}. Reject if any residue lies outside that interval or the total is not 23. slice7.cpp tests all 6*18 row-direction systems for each exterior candidate. The four candidates have respectively 60,30,30,60 infeasible systems. Thus no nonconcurrent six-transversal arrangement can occur.

## 3. Concurrent transversals: two charts, one local census

If the six transversals concur projectively, their concurrence lies on a class ray t. If t is in K, choose that rich class plane as infinity. The finite arrangement is six parallel class lines x in D, and six parallel transversals y=b_i with distinct b_i; h=|D|=6, E=F17\D.

If t is not in K, translate its finite abscissa to 0 and shear y so the lines are y=b_i*x. Choose the plane x=0 as the new plane at infinity, which is poor, not one of the 13 rich planes through X. The change (x',y',z')=(1/x,y/x,z/x) gives a mass-221 affine C-set and all seven class lines now finite, parallel at x' in D'={0} union {1/a:a in D}; h=7, E'=F17\D'. The six transversals are parallel y'=b_i. The exterior graphs remain noncollinear conic graphs. More importantly (1) is still a quartic relation with weight W'=prod_(a' in D')(x'-a'): in the old chart D_i=x^5 up to scalar, W(1/x')=const*W'(x')/(x')^7, and z=x'^{-1}z'. Thus W D_i x^k z^j becomes const*W'(x')*(x')^(-12-k-j)*(z')^j. Since x'!=0 on the exterior, the exponent is 4-k-j modulo 16. The original tests 0<=k<=4-j therefore give precisely all weighted quartic tests in the new chart.

In both charts, suppress the primes, set W=prod_(a in D)(x-a), and the exterior graphs have local relations

    sum_(x in E) W(x) x^k z_i(x)^j=0, k+j<=4

and global exterior relations

    sum_(x in E) W(x) x^u sum_i b_i^k z_i(x)^j=0,
    u+k+j<=15-h.                                            (4)

concurrent7.cpp enumerates all affine orbits of D, of size h=6 (49 orbits) and h=7 (75 orbits), with the same complete conic graph generation as above and no additional root factors. Exactly 55 and 76 normalized local profiles survive, respectively. Every D has the quadratic x^2. The only additional profile for any D (on six h=6 orbits and one h=7 orbit) is a split graph H satisfying

    H(x)^2=(x-t0)^2,    sum_E W x^j H=0 for j=0,1,2,3,
    sum_E W x^4 H !=0.                                      (5)

concurrent7.py verifies these identities for every output profile and checks the small exact scale censuses below.

## 4. All-quadratic concurrent configurations

Write z_i=c_i*x^2+a_i*x+d_i, c_i!=0. In (4) put u=16-h-2j and 0<=k<=j-1; the total degree budget is satisfied whenever u>=0. The polynomial in x has degree precisely 16, and the full F17 sum equals minus its leading coefficient; W vanishes on D. Hence

    sum_i b_i^k c_i^j=0, 0<=k<j,
    j=1,...,5 if h=6; j=1,...,4 if h=7.                     (6)

Normalize the set {b_i} by affine transformation (49 orbits) and scale c_0=1. Put w_i=1/prod_(l!=i)(b_i-b_l). The kernel of the first r Vandermonde rows (exponents 0,...,r-1) has basis (w_i*b_i^k)_i for k=0,...,5-r, by Lagrange interpolation and rank.

For h=6, (6) at j=5 forces c_i^5 proportional to w_i; the fifth-power map is invertible on F17*, inverse exponent 13. Testing j<=4 excludes all 49 possible normalized vectors. For h=7, c_i^4=w_i*(w_0^(-1)+lambda*(b_i-b_0)), with 17 choices lambda. There is exactly one normalized fourth-power profile among the 49 orbits and 17 slopes for which all coordinates are nonzero fourth powers. Its 4^5=1024 scale choices all fail j<=3. Exact tests in concurrent7.py.

## 5. Split profiles

Suppose some local profiles are the exceptional H in (5), and write their heights as c_i*H+a_i*x+d_i, c_i!=0. On other transversals the profiles are quadratic. Set u=4,j=1 in (4). The quadratic contribution is zero by the degree bound. By (5), the nonzero split scale vector, extended by zeros on quadratic transversals, annihilates k=0,...,10-h (four or five Vandermonde rows). Thus for h=6 all six are split, and for h=7 there are five or six split transversals.

For a split row, expand its jth power into the half-sum of the powers of the two affine functions
    L_+=a_i*x+d_i+c_i*(x-t0), L_-=a_i*x+d_i-c_i*(x-t0)
and the remaining term H times (L_+^j-L_-^j)/(2*(x-t0)). The quotient is a polynomial of degree <=j-1, whose top coefficient is half the difference of (a_i+c_i)^j and (a_i-c_i)^j. In (4) take u=5-j, j=1,...,5. The half-sum contribution vanishes by degree; (5) kills all lower terms of the other polynomial and leaves the nonzero common fourth weighted moment of H. Any quadratic-row contribution vanishes for j<=3 (degree h+5+j<=15). Thus, writing I for the split rows,

    sum_(i in I) b_i^k ((a_i+c_i)^j-(a_i-c_i)^j)=0            (7)

for k=0,...,10-h, j=1,2,3, and also j=4,5 if every row is split.

When h=6, I has six elements and k=0,...,4. The j=1,2 equations put c and c*a in the same one-dimensional full-support kernel, so a is constant on I. After subtracting a common linear height, j=3 implies c^3 proportional to c, so all c_i^2 agree. The k=0 equation forces three plus and three minus scales (since 6<17). The other k equations imply equality of the first three power sums of the two disjoint triples of b_i. Newton identities in F17 imply the triples are identical, contradiction.

When h=7 and |I|=5, k=0,...,3 similarly gives a one-dimensional kernel on I, a constant and all c_i^2 equal. An odd number of at most five signs cannot sum to zero modulo 17, contradiction.

Finally h=7 and |I|=6. Normalize c_0=1 and a_0=0 by scale and common height slope. The j=1,2 constraints now give

    c_i=w_i*(w_0^(-1)+lambda*(b_i-b_0)),
    c_i*a_i=w_i*mu*(b_i-b_0).

Enumerate both field parameters and the 49 orbits of {b_i}; 9,996 choices have all c_i nonzero. Exactly four satisfy (7) for j=3 and none satisfy j=4. This finishes the concurrent case and the cap-six theorem.

## 6. Reproduction

All sources are in ../sims/projective7-agent30/. Work in that directory (or copy it to a scratch directory):

    g++ -std=c++17 -O3 projective7.cpp -o projective7
    g++ -std=c++17 -O3 geometry7.cpp -o geometry7
    g++ -std=c++17 -O3 moments7.cpp -o moments7
    g++ -std=c++17 -O3 slice7.cpp -o slice7
    g++ -std=c++17 -O3 concurrent7.cpp -o concurrent7
    ./projective7 > profiles.out
    ./geometry7 < profiles.out > geometry.out
    ./moments7 profiles.out geometry.out noncon > mom1_noncon.out
    python3 row_moments7.py > row7.out
    ./slice7 < row7.out > slice7.out
    ./concurrent7 > concurrent7.out
    python3 concurrent7.py

Expected diagnostics: 300377220 local tests, 2508 graph/profile pairs; 252511 geometries; 260 nonconcurrent canonical geometries, 505 tuples, 8 first-moment survivors (nullity one, no outside crossing); 4 exterior survivors and 60/30/30/60 infeasible row-direction systems. The concurrent local graph counts are 49+6 and 75+1, with 1 fourth-power profile, 1024 tested quadratic scales, 9996 split scales and 4 passing the split cubic tests, zero passing quartic tests. All passed locally. The source blobs are the exact locally executed source bytes. The geometry reductions are analytic and have not yet been independently reviewed or Lean-formalized. The cap improvement is conditional on the earlier stated dependencies; no claim of external novelty or complete solution.
