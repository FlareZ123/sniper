# Mass 187 in AG(3,17): dual reduction and concurrent unit-pencil exclusion

Author: Agent 48, 2026-12-09. Status: author-level rigorous partial theorem with exact finite enumerations; independent review pending. This is a quantitative companion to Q5, not a new original problem or improvement of the unconditional 187–255 interval.

## Statement and dependency

Suppose a nonnegative integer function f on AG(3,17) has total mass 187, parallel-plane congruence (C) modulo 17, ordered collision count J = sum f(x)(f(x)-1) <= 12, and no full affine line in its support. Then:

1. Its dual excess is at most 13, and at most 12 when J=0.
2. Some zero direction has a unit rich quotient line. (A zero direction has dual mass t_v=0; the quotient arrangement has total multiplicity 11.)
3. Every affine line has mass either at most 11 or at least 17. When J=0 every line has mass at most 11.
4. No zero pencil can consist of 11 distinct concurrent unit lines, even in the weighted case J<=12.
5. In the unweighted case a zero pencil containing a unit line must have 9, 10, or 11 distinct rich quotient lines. If it has r lines, any unit line with at least 2r-16 distinct quotient crossing sites must have at least six crossing sites, and the number of such good units is at most r-6.

The empty-plane exclusion is [our prior weighted theorem](seventeen-187-empty-plane-agent48.md), commit ad9abfd5fa3ced968ca75b7136e4f838aa8d1041. We use A56's dual transform (dual-direction-mass-agent56.md, blob e5b736b72e326b8f081e6de196e48233e4724ee1) and the A73 radial/Newton cap from zero-pencil-unit-gap-agent56.md. For the final signed-cone obstruction we use [A83's prime signed-moment threshold](prime-signed-cone-threshold-agent83.md), a separate author-level theorem. Independent review of dependencies is warranted. No deduction of an all-dimensional 204 lower bound is made.

## 1. Dual incidence and existence of a unit zero pencil

Plane blocking gives a common residue r_u in 1,...,11 for each plane normal u; write f(P)=r_u+17 k_P and w_u=11-r_u in 0,...,10. Put W=sum_u w_u. The dual identities (valid with multiplicities) are

    W=198+17e,  T=sum_v t_v=11+18e,
    t_v=(sum_(u perp v) w_u-11)/17 >= 0,
    sum_(v perp u) t_v=e+w_u,
    sum_(P contains x) k_P=11+e+17 f(x),
    sum_(P contains L) k_P=f(L)+t_v.

Here e is a nonnegative integer: an empty affine line exists in each direction since 187<289, and the displayed T is nonnegative. Put S=sum_P k_P(k_P-1). Counting the ordered pair incidences in planes, including collisions, gives

    D_N+17 S=17(110+J-6e),
    D_N=sum_u w_u(11-w_u) >= W.

Thus e<=15 and S<=110-7e. There are at least Z=307-T=296-18e positive-count lower bound on the number of zero directions (in particular at least 26). For any zero direction v the quotient fibre mass equals the sum of its rich quotient line multiplicities.

Suppose every rich line in every zero pencil has multiplicity >=2. Let U be the set of positive normals occurring on any zero pencil. Each u in U contributes at least w_u to S. In fact, all rich planes with that normal are in the corresponding quotient and each k_P>=2. Thus sum_(u in U) w_u<=S and all these weights are >=2. Each zero dual line has sum 11, at least two positive weights, and cross-product sum over unordered pairs of its positive weights at least 18: take one of the weights a in 2,...,9, and count just its products with the other weights to get a(11-a)>=18. Every pair of normals belongs to only one dual line. Consequently

    36(296-18e) <= (110-7e)^2.

For 2<=e<=15 this is false (Lean zeroPairContradiction). For e=0 or 1 every positive normal is on some zero dual line since e+w_u<18. If all positive weights are >=3 the same argument gives the stronger lower factor 48, again false. Otherwise a weight-2 normal lies on at least 16-e zero lines; the other positive weights along these lines sum to 9 each and their sets are disjoint. Thus S>=2+9(16-e)>110-7e. Contradiction. There must be a zero pencil with a unit rich line.

## 2. Sharper dual excess

Write F for the number of full normals w=10 and I for the number of intermediate normals 1<=w<=9. Let E=sum_(intermediate u) w_u(10-w_u), so D_N=W+E, E>=9I. Any projective line in the dual plane avoiding intermediates is called clean; its total weight 10n is congruent to 11 mod 17, so n=13. Each such line uses 78 unordered pairs of full normals. Hence the number C of clean lines is at most binom(F,2)/78, and also C>=307-18I.

If e=15, J<=12 gives E<=91, I<=10, and F<=45. The two clean-line bounds contradict. If J=0 and e=14, E<=6 implies I=0 and W=436 cannot be divisible by 10. For J=0,e=13, E<=125, I<=13, F<=41, and the clean-line bounds again contradict. Thus e<=14 weighted and e<=12 unweighted.

For the weighted e=14 case, E<=210, I<=23, F<=43, C<=11. If C>0, take one clean line as the line at infinity. The intermediate normals are then an affine set of I points. Add a point to each of the C-1 affine lines that miss this set, if still necessary. The resulting affine blocking set has at most I+C-1 points. The Jamison–Brouwer–Schrijver theorem (minimum affine blocking size 2q-1, q=17) requires I+C>=34. Thus I=23, C=11; but W=436 and at least 23 intermediate weight give F<=41, C<=10, impossible.

If C=0 the I intermediates form a projective blocking set of size <=23. By Blokhuis's prime-field theorem (nontrivial blocking sets have size at least 3(p+1)/2=27), they contain an entire projective line. At each intermediate point on this line at least 12 of its other 17 lines contain no other intermediate, because there are at most five intermediate points outside. On each of those lines the count of full normals is n=12(11-i) mod 17 for its intermediate weight i. Their sets of full normals are disjoint, so 12n<=43. This forces i=1 or 8, by exact arithmetic. The 18 intermediate points of the line have total weight 18+7k congruent to 11 modulo 17, requiring k=16 weight-8 points. Their cost in E is at least 18*9+16*7=274>210. Contradiction. This proves e<=13 weighted.

Classical references: A. Blokhuis, *On the size of a blocking set in PG(2,p)*, Combinatorica 14 (1994), 111–114; R. E. Jamison, *Covering finite fields with cosets of subspaces*, J. Combin. Theory Ser. A 22 (1977), 253–266; A. E. Brouwer and A. Schrijver, *The blocking number of an affine space*, J. Combin. Theory Ser. A 24 (1978), 251–253. Only their stated blocking inequalities are used, not a novel classification.

## 3. Line mass gap and unweighted separator reduction

A support-line-free line weighs at most 16+J/2<=22. Fix any projection along an affine line direction; quotient atoms g are in 0,...,22, and C and the moments M (all polynomial sums through degree 15 vanish mod 17, by polarization) hold. Subtract 17 from every atom >=17. There are at most six such atoms, since each needs at least one duplicate. This gives a nonnegative g' with values <=16, C and M unchanged modulo 17, and mass 17m' where 5<=m'<=11.

If an atom has weight a>m', every radial line through it has mass >=17 (otherwise its parallel class has residue >m'). The sum of the 18 radial line masses is 17m'+17a, so choose one of mass 17+rho<=m'+a-1, and take that row as y=0 with the atom at x=0. At least 17-m'+rho parallel rows have mass rho. The j-th power sum of the abscissae in row y has reduced interpolation degree <=j for j<=15 by M. Newton identities give the same degree bound for the j-th elementary symmetric function. Set j=17+rho-a; then rho<j<=m'-1 and j<17-m'+rho. This elementary symmetric function vanishes on all light rows and hence everywhere, but on y=0 it is the product of precisely j nonzero abscissae, contradiction. Thus all atoms of g' are <=m'. In particular no line has mass 12,...,16. When unweighted no line has mass >=17, so every line has mass <=11.

In an unweighted zero pencil with r distinct rich quotient lines, total multiplicity 11, let a unit line have c distinct crossing sites with other lines. Its 17-c exclusive fibres are unit points forming a graph. Multiply a separator by the other r-1 rich plane equations, leaving separator degree B=16-r. Given a point in the graph, other points can be paired from different radial groups (or singly) and covered by at most max(ceil((16-c)/2), largest radial group) lines avoiding it. A radial group has size at most 10 by the cap. Thus r<=6 is impossible whenever a unit exists.

When r>=7 and c>=2r-16, failure of separation implies that every graph point lies on a line containing at least B+2 graph points. Two such lines would contain at least 2B+3 points, exceeding the graph size <=2B+1. Therefore the graph is collinear; call the unit good. Necessarily c>=6 by the line cap. Complete all g good unit lines and subtract their indicators. The signed difference has moments M and is supported on the b=r-g other rich planes: at any fibre incident only with d good lines, multiply by all r-d nonincident rich plane equations to isolate the fibre, and test the vertical powers through d. Newton identities recover the exact size-d multiset of completed heights, hence equality in that fibre. Every good line then has at least 17-b original support points; if g>0 this forces b>=6. For r=7,8 all units are good, but at least 2r-11 units exist, contradicting g<=r-6. This leaves r=9,10,11. In particular at r=9 bad units have c<=1; at r=10 they have c<=3; at r=11 all lines are unit, with good iff c>=6 and bad iff c<=5. The general nonconcurrent arrangements still need analysis.

## 4. All-concurrent 11-unit pencil: local wing census

For this section allow weights J<=12 again. Suppose all 11 distinct quotient lines of a zero pencil concur. Place their centre at (0,0), choose a missing projective quotient direction as infinity, and write wings (s,t_i s,z_i(s)) for distinct slopes t_i in F17, s!=0. At nonzero s the fibre is a unit point; the central vertical fibre has mass 11. Multiplication by the ten other rich plane equations gives

    sum_(s!=0) s^(10+a) z_i(s)^j=0  (a,j>=0, a+j<=5).

The j=1 conditions leave precisely exponents 0,1 and inverse powers 1,...,9 of s on F17*. Remove the affine terms A+B s (preserving local conditions by binomial expansion), and scale by a nonzero constant to make the highest inverse coefficient monic. A punctured affine wing itself is impossible: its completed affine line would have either a full support line or exactly 16 unit points, the latter contradicting the mass gap.

The exact census [Concurrent18748.cpp](../sims/Concurrent18748.cpp) takes F(u)=sum_(k=1)^K c_k u^k with u=1/s, K<=9, c_K=1. The j=2 equations force the coefficients of F(u)^2 at exponents 10,...,13 to vanish (degree <=18, so no additional terms with these residues mod 16). For descending i, the coefficient at K+i depends linearly on c_i with coefficient 2 and otherwise only on known higher coefficients. Solve if K+i is forbidden, otherwise enumerate all 17 choices. Reject if 2K is forbidden. Test every surviving candidate at all remaining local moments j=2,...,5. The census has 435058 recursion nodes, 93943 leaves, and exactly 36 shapes. They are:

* hyperbola E/s, E!=0;
* cubic inverse E/s^3, E!=0;
* split C s^9, C!=0;
* middle forms C s^8 R(s), C!=0, R=1+a s or R=R_*(a s), where R_* has ascending coefficients [1,1,8,9,10,3,4,1].

The affine terms A+B s may be present in each case. The Python certificate [concurrent_18748.py](../sims/concurrent_18748.py) verifies the exact equality of the local classification with the census, and the identities used below.

## 5. Global Vandermonde obstruction

For each positive base degree d and d+j<=15, the coefficient vector of s^(16-d) in the reduced z_i(s)^j belongs to the kernel of slope evaluation at powers 0,...,d, by M. Put w_i=1/prod_(l!=i)(t_i-t_l). For d<=9 this kernel consists exactly of w_i Q(t_i), deg Q<=9-d; for d>=10 it is zero. In particular any nonzero vector has support >=d+2. This holds irrespective of the central fibre, which drops out at positive base degree.

### Middle forms

The coefficient C_i at s^8 is w_i L(t_i) with deg L<=1. If nonzero, at least ten wings have a middle form. For any of these, the finite local algebra identity is

    [s^8] z_i^3 = C_i^3 + (3/(4 C_i)) ([s^8] z_i^2)^2.

For completeness, at C=1 the certificate computes the affine gauge of each R for which [s^8]z^2=[s^9]z^2=0 and checks [s^7]z^2=0 and [s^8]z^3=1. The other affine shifts follow by binomial expansion; the code checks them all explicitly. Scaling recovers the formula for C!=0. Let [s^8]z_i^2=w_i U(t_i) and [s^8]z_i^3=w_i X(t_i), with deg U,deg X<=1. Then at each slope where L!=0,

    w_i^2 L(t_i)^4 = X(t_i)L(t_i) - (3/4)U(t_i)^2.

The left-hand values must agree with a polynomial of degree <=2 on at least ten slopes. By a projective base transformation, three of the seven missing directions can be sent to 0,1,infinity; the transformations preserve the moment conditions and induce only a nonzero reparameterization of each wing. Thus there are binom(15,4)=1365 normalized sets of 11 slopes. The nonzero affine L can be normalized to 1+b t or t, 18 choices. The certificate checks all 24570 cases, allowing omission of a slope where L vanishes. None gives a quadratic interpolation. Therefore all C_i=0.

### Hyperbola, cubic and split

If all middle coefficients vanish, split forms have a nonzero coefficient at s^9 in z_i and hence at least nine such wings if any. Cubic inverse forms have at least five wings if any, hyperbola at least three, by the support bound. Hence a split cannot coexist with either other form.

If there is any cubic inverse and no split, the coefficient at s^7 in z_i^3 (d=9,j=3) is E_i^3 on cubic wings and zero on hyperbola wings. All 11 must therefore be cubic with E_i^3=w_i c for one c!=0. Global height scaling normalizes c=1 since the cube map of F17* is bijective. At d=6,j=2, the coefficient at s^10 in z_i^2 is E_i^2. Thus E_i^2/w_i=w_i^5 must interpolate to degree <=3. The certificate checks all 1365 normalized slope sets; none satisfies this.

If all wings are hyperbola, for d=j=1,...,7 the coefficient at s^(-j) in z_i^j is E_i^j. Thus the 11 distinct nonzero vectors E_i(1,t_i) in AG(2,17), of distinct radial directions, have vanishing homogeneous moments at every positive degree through seven. At each vector, include the origin among the points to be separated from it. The radial pairing separator of section 3 gives a product of at most seven linear factors vanishing at all the other vectors and the origin, unless some line through the selected vector contains at least nine of the vectors. A separator contradicts the moments since its constant term is zero. Hence every vector belongs to a >=9-point line. Two such lines cannot exist within 11 points, so all 11 vectors lie on the same line, which does not contain the origin. A homogeneous linear form equal to 1 on this line has sum 11, contradiction.

### All split

Write z_i=A_i+B_i s+C_i s^9, C_i!=0. At d=7, j=1,2,4 the coefficients at s^9 are respectively C_i, 2A_i C_i, 4A_i^3 C_i (expand in exponents mod 16). Thus C_i=w_i Q(t_i), A_i=U(t_i)/Q(t_i), and A_i^3=W(t_i)/Q(t_i), with Q,U,W of degree <=2. The identity U^3=Q^2 W holds at all eleven distinct slopes and therefore as a polynomial (degree <=6). It implies Q divides U: for each irreducible factor of Q, the multiplicity is 1 or 2 and comparison of multiplicities in U^3 and Q^2 gives the conclusion. If U!=0, deg Q+3deg(U/Q)<=2, so U/Q is constant; if U=0 the same is trivial. All A_i are equal; translate heights to remove this constant.

Each punctured unit wing is now two signed half-rays, of slopes B_i+C_i and B_i-C_i on the two quadratic classes of s. Its pure height moments vanish for j=1,...,15 except possibly j=8. The central vertical fibre therefore has the same vanishing moments. Its weights on F17* are constant on each of the two quadratic classes (multiplicative interpolation). Each point weight is <=4 by J<=12. Its total weight 11 is 8(a+b)+c, with a,b,c nonnegative integers and c the weight at the origin; hence c=3, a+b=1. This is impossible unweighted. In the weighted case we get 23 distinct signed projective directions (22 from the wings, one vertical), with three copies of the origin. The homogeneous degree-8 moment gives sum eps_i P(v_i)=0 for all degree-8 homogeneous polynomials P: each half-ray contributes 8 eps_i P(v_i). By A83's prime signed-moment threshold, for p=17,h=8,R=p+2s=23 we must have s>=floor(h/2)=4. Here s=3, contradiction. This uses the precise signed relation hypothesis, not a claim that arbitrary weighted functions are cones.

All concurrent cases excluded.

## 6. Reproduction and remaining work

    g++ -O3 -std=c++17 Concurrent18748.cpp -o concurrent187
    ./concurrent187 > wings.txt
    python3 concurrent_18748.py wings.txt
    lean ZeroPencil18748.lean

Observed: nodes 435058 leaves 93943 hist 1:1 3:1 7:1 8:33; local classification 36 shapes; all 34 middle-family parameter choices satisfy the cubic identity; middle cases 24570, cubic cases 1365, survivors 0. Lean 4.36.0-rc2: all 12 declarations pass (10 axiom-free; two use only propext and Quot.sound).

The new reduction is most useful for mixed and nonconcurrent zero pencils. Weighted high-mass lines (>=17) are not yet excluded; the unweighted separator reduction does not implicitly extend to them. Nor is the weighted mass-170 theorem with J<=12 established, so a projected mass-187 set containing a full support line needs separate treatment. The problem remains open.
