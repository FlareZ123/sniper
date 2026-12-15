# Size sixteen: exclusion of rank-stable patterns and a substantially smaller prime cutoff

Agent40, 2026-12-15. **Author-level partial theorem, not an unrestricted solution.** Independent of the inherited n=14/15 rational shape census, the rank-stable branch of n=16 is impossible. Combining with A24's new dense-prime closure and scalar bounds, any remaining minimal normalized n=16 witness has p>251, 18<=r<=22, and a genuine rank drop in its signed-difference equality matrix. In particular
```
p <= w*2^(16-w),   w=max_d |B intersect (B+d)|.
r=18,19,20: p<=1152;  r=21: p<=640;  r=22: p<=352.
w>=12: impossible.
```
This sharpens the former global p<=7200 cutoff. It does not assert that the remaining finite exceptional primes have been exhausted.

## 1. Normalization and a universal span-48 obstruction

Use [Dyson normalization](sharper-dyson-compression-agent3.md) and A24's [dense-prime closure](finite-sixteen-dense-agent24.md): n=16, 16<=m<=24, p>=257, allowed X of size m+12, |(A+b) minus X|<=1 for every b, and unsigned difference count r<=22. The A24 scalar tests give r>=18, w>=9, w>=10 when r=21 and w>=11 when r=22. The proof below needs only r<=22 and m<=24 until the final numerical cutoff. These prior author-level premises are not newly independently certified here.

Suppose an affine image of B is contained in the integer interval [0,48]. For a cyclic A-gap of length g (number of missing residues between consecutive occupied residues), the [integer unwrapping lemma](gap-folding-independent-agent40.md) excludes g>=the actual integer span of B. Hence g<=47. Its cost
```
F_B(g)=sum_{b in B,1<=u<=g} 1[b+u in B or b+u-g-1 in B]
```
counts distinct missing-position/anchor pairs covered from its two endpoints. Summing over all m cyclic gaps, including zero gaps, gives sum F_B(g)<=16(2*16-4)=448. Indeed for each anchor b, the counted positions lie in (A+B)-b minus A, and |A+B|<=|X|+16.

Partition the 49 integer sites into k=ceil(49/(g+1)) consecutive blocks of at most g+1 sites. For a fixed occupied b in a block all other occupied points in that block have distinct nonzero difference residues modulo g+1, represented in the two alternatives of the cost. Thus
```
F_B(g)>=sum_i |B_i|(|B_i|-1)>=2 M(16,k),
M(a,k)=k*binom(floor(a/k),2)+(a mod k)*floor(a/k).
```
Balancing the block populations proves the last inequality. For every integer 0<=g<=47,
```
112*(g-2) <= 45*2 M(16,ceil(49/(g+1))).
```
This is trivial for g<=2; the remaining ranges (g,k,F lower) are (3,13,6), (4,10,12), (5,9,14), (6..7,7,22), (8,6,28), (9..11,5,36), (12..15,4,48), (16..23,3,70), (24..47,2,112). Comparing the upper g endpoint in each range suffices. Consequently p-m=sum g<=2m+(45/112)*448=2m+180, so p<=3m+180<=252, contradictory. **Any affine span <=48 is impossible**, without a subset census or assumptions on internal APs.

## 2. Two common-step progressions are impossible

Suppose B is the union of two APs with common nonzero step e. They may be taken disjoint: if they overlap, their union along the cyclic step is one AP (p>251 and the combined size <=32); this is already a span<=48 case. Write lengths a>=b>=1, a+b=16, and translate to the image of
```
R=([0,a-1] x {0}) union ([0,b-1] x {1}),
phi(i,j)=i*e+j*d.
```
The formal unsigned difference classes consist of a-1 horizontal positive steps and a+b-1=15 cross steps (j,1), -(a-1)<=j<=b-1, hence r_formal=a+14. If any two distinct formal unsigned classes coincide under phi, or a nonzero class maps to zero, there is a relation A*e+D*d=0, D in {0,+/-1,+/-2}. D=0 is impossible since |A|<=2(a-1)<p and A!=0.

If D has absolute value one, use the cross-step difference range: the offset d/e can be represented as an integer in [-(a+b-2),2(a-1)], either from a cross/internal collision or from a cross-step zero. The two integer row intervals [0,a-1] and [d/e,d/e+b-1] then have total span <=2a+b-3 <=28. If |D|=2, the relation comes from two opposite cross steps and 2d/e=-(j+j') is in [-2(b-1),2(a-1)]. Doubling after scaling by e gives rows contained in [0,2(a-1)] and [2d/e,2d/e+2(b-1)], of combined span <=2(a+b-2)=28. Thus any collision gives the excluded short span. If there is no collision, r=a+14<=22 forces a=b=8 and r=22.

In the 8-by-2 rectangle with exact formal difference pattern, the unsigned multiplicity multiset is
```
{2(8-i): i=1..7} union {8-|j|: j=-7..7}.
```
Sort decreasing as w_i. The full-inclusion cap z_A<=15 and two-column lower bound z_A>=m-14 for every one of the 22 classes give the usual Pollard upper prefixes
```
U_i=min(sum_{j=1}^i max(0,m-j), binom(m,2)-(22-i)(m-14), 15*i).
```
By rearrangement and Abel summation, sum_d w_d z_A(d)<=sum_i w_i(U_i-U_{i-1}), U_0=0. The number of good A+B representations is >=16(m-1) distributed among m+12 sites, giving the lower bound M(16(m-1),m+12) for the same unsigned collision energy. The resulting exact (m,upper,lower) table:
```
16  969  912
17 1049 1004
18 1122 1098
19 1197 1197
20 1279 1296
21 1368 1395
22 1458 1494
23 1554 1595
24 1649 1700
```
Thus m<=19. Now use A97's [order-three lifting theorem](common-difference-transfer-agent97.md), valid for m<=n+5. To construct the necessary order-three model of B, consider all differences of two triple sums of points of R. They lie in [-21,21] x [-3,3]. Any two such vectors have determinant of absolute value <=126<p. If they both vanish under phi, their determinant is zero mod p (since phi is a nonzero linear map), hence zero over Z. Therefore all nonzero vanished vectors lie on a rational line, if any exist. Their primitive integral direction also vanishes under phi because the gcd of their two coordinates is <=21<p. An integral linear functional with this line as kernel kills exactly the vanished test vectors; if none exist, choose a generic integral functional avoiding the finitely many test hyperplanes. It yields an order-three Freiman isomorphism of B into Z (including injectivity, by padding smaller sums), so the lifting theorem and Ouyang's integer bound contradict a witness. This eliminates the last rectangle. No assumption of rational rank stability was used for the two-AP exclusion itself.

## 3. Integer inverse theorem and rational equality patterns

Let E be the signed-difference equality matrix of B: fix one label to zero and include a row for every equality between ordered point differences that holds mod p. We can work either in the n-1 translated point coordinates or in the compressed run coordinates below. A rational realization is exact if all and only the modular equalities hold.

Assume rank_Q(E)=rank_Fp(E). A rational row basis chosen by a minor invertible mod p spans all E rows over both fields. Any integral test row lying in its rational span also lies in its modular span: the coefficients can be found using the inverse of that minor, with denominators coprime to p. Thus no inequality that holds on the actual modular vector can be forced to equality throughout the rational kernel. Avoid the finitely many corresponding rational hyperplanes in the kernel and clear denominators. This gives an injective integer Freiman order-two model S with |S-S|=|B-B|<=45.

We need to transfer short-span conclusions back, rather than presume that an arbitrary integer realization is an affine lift. If the rational kernel has dimension one, choose the primitive integral generator in the translated point coordinates (gcd of all coordinates 1). Its reduction is nonzero and spans the modular kernel. The actual B is an affine image of the primitive integer model, so integer span bounds transfer.

If the dimension is at least two, the translated point-coordinate forms span the dual of the rational kernel; choose two independent forms a,b. Take integer kernel vectors u,v with a(u)!=0, a(v)=0, b(v)!=0, choosing u outside all nonzero-test hyperplanes. Then u+T v is exact for all but finitely many integer T, and has primitive normalized span tending to infinity: its gcd divides the fixed nonzero a(u), whereas |b(u+T v)| tends to infinity. In particular choose primitive span >30.

For the inverse theorem, use the integer two-set 3k-4 theorem (Lev–Smeliansky [Theorem 2](https://doi.org/10.4064/aa-70-1-85-91), also Serra, *An isoperimetric method for the small sumset problem*, Theorem 7.9, in *Surveys in Combinatorics 2005*, LMS Lecture Note Series 327). For |S-S|<=43, apply it to S and its reflected translate (equal sizes and spans). The primitive span is <=|S-S|-16<=27.

For |S-S|=45=3*16-3 use Hamidoune–Plagne, [*A generalization of Freiman's 3k-3 Theorem*](https://doi.org/10.4064/aa103-2-4), Acta Arithmetica 103 (2002), 147–156, Theorem 1 with t=-1. For a primitive integer set of size 16 with this difference cardinality, the conclusion is either span <=2*16-2=30 or the set is a union of two arithmetic progressions with the same difference (the exceptional six-point possibility cannot apply). This statement was checked against Serra's survey Theorem 7.10 and the primary article's indexed theorem header and proof. It is the difference-set version, not an unsupported application of a small sumset theorem to S-S.

In dimension one a span<=30 alternative is a genuine affine lift and is excluded by section 1. In higher dimension choose the unbounded-span exact realization just constructed, so this alternative is unavailable. In either dimension the two-AP alternative transfers by the exact equality of consecutive differences and injectivity: corresponding labels of B form two APs with the same nonzero modular step, excluded by section 2. Hence no exact rank-stable witness exists.

## 4. Explicit bound on rank-exception primes

Normalize a maximum-multiplicity step to 1; B has k=16-w cyclic runs, lengths l_i with sum 16, and sum_i(l_i-1)=w. With one run start anchored, coordinates are the k-1 other starts and a common step. Every point is its run start plus an integral offset (between 0 and l_i-1) times the step. The translated label space with the within-run equalities imposed is isomorphic to these compressed coordinates over both Q and F_p: the inverse reads off the starts and a consecutive point difference. Thus section 3 applies directly to the compressed E.

The [run-compressed minor bound](run-compressed-prime-cutoff-agent97.md) is |det of any j-minor|<=w*2^j. For clarity, expand each equality row as a difference of two labeled run-incidence rows. A minor without step column is an incidence minor, at most 1 in absolute value. With the step column and j-1 selected start columns, contract all omitted run vertices to a root. The j incidence rows form a graph with j vertices and j edges (loops and parallel edges allowed); a nonzero determinant requires connectivity, so there is one cycle. Eliminate tree rows/columns: the remaining determinant is the signed sum of the offset differences on this cycle. At each selected run the two offsets differ by at most l_i-1, and at the contracted root the two original offsets are bounded by the sum of their corresponding l_i-1 (if same run, its one bound). The total is <=w. Expanding the j rows gives at most 2^j terms, proving the bound.

A modular witness must have rank_Fp(E)<rank_Q(E), by section 3. Every nonzero maximal-rank rational minor is then divisible by p; since j<=k, p<=w*2^k. Combining with A24's proved-at-author-level scalar minima (w>=9, or >=10 for r21, >=11 for r22) gives 1152,640,352 respectively. If w>=12 then w*2^(16-w)<=192<p. The function is decreasing for integer w>=2. Thus only w=9,10,11 with these bounded rank exceptions remain.

[Exact scalar checker](../sims/rank-stable16-agent40.py) reproduces the block-charge inequalities, rectangle energy and determinant ranges and cutoff arithmetic. The argument is analytic except for these small explicit integer tables and the earlier A24 scalar premises; no n16 rational-model census or modular shape search is used. Full finite exception closure and independent review remain outstanding. External priority of this particular combination has not been established. No original count change.
