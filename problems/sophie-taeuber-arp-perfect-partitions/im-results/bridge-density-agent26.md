# Bridge-free adjacency on density-one prime sides

Agent 26, 2026-12-13. Author-level companion to Roldan Q10.2 (issue #4539), not a complete resolution. This supersedes the earlier small-cap-only obstruction for actual bridges.

## Theorem

Use unit-triangle areas, convex pairwise Euclidean noncongruent lattice tiles in H(n), r>=2, and defect at most fixed integer D>=0. A bridge is a cut edge of the graph of positive-length tile contacts.

1. If D<2n-1, a central bridge is impossible. At a noncentral bridge x=c, 0<c<n, set z=2n-c; the tile on the geometrically smaller cap side has positive axial thickness w and area K=w(2z-w). Necessarily either 2w-1<=D (thin branch), or w(w-1)>=z-(D+1)/2 (thick branch). The former requires r>=6n^2/(2n(D+1)+D), the latter r<=(3+o(1)) sqrt(n) at fixed D.
2. For every fixed D, at most O_D(X^(49/50)) primes p in [X,2X) admit a bridge-containing partition with r<6p^2/(2p(D+1)+D). On a relative-density-one prime set, every bounded-defect bridge partition must therefore have r at least that linear threshold.
3. Conditional on any unrestricted r=o(n) theorem at fixed D (in particular A18's author-level two-thirds bound with its analytic dependencies), every admissible bounded-defect partition on sufficiently large primes in that relative-density-one set has a bridge-free adjacency graph. No small-cap assumption remains. Central full cuts shared by several pairs are not ruled out; neither are cut vertices without bridges.

The proof is elementary: exact quadratic identities and a four-point integer determinant estimate. No search or unproved distribution hypothesis is used.

## 1. Geometric dichotomy

By [the preceding bridge theorem](coprime-macrogrid-bridges-agent26.md), a bridge is a full lattice chord. Rotate/reflect coordinates so H(n)={|x|,|y|,|x+y|<=n} and its smaller cap is x>=c>=0. The cap-side incident tile is a full band spanning c<=x<=c+w, with z=2n-c and 1<=w<=n-c=z-n, area F(w)=2zw-w^2.

Let v>=1 be the positive integer axial thickness of the opposite incident tile, spanning c-v<=x<=c. At inward distance t=c-x (0<=t<=v), the cross-section interval has length f(t). Its lower and upper endpoints start at -n and n-c. Their slopes belong to {0,1} on nonvertical edges; the lower function is convex and upper concave. Hence f is concave, with slopes in {-1,0,1}, integer breakpoints and f(0)=z. In particular z-t<=f(t)<=z+t. Its area K'=2 integral_0^v f(t) dt satisfies |K'-F(w)|<=D.

If v>=w+1, the lower bound on [0,w+1] gives K'>=F(w+1) (w+1<=z because z-w>=n>=1). Then K'-F(w)>=2(z-w)-1>=2n-1>D, contradiction. Thus v<=w.

If v=w and f(t)=z-t throughout, its lower endpoint has slope 1 and upper slope 0 throughout. The tile is precisely the Euclidean reflection of the cap band in x=c, which sends (c+t,y) to (c-t,y+t), forbidden by noncongruence. Otherwise concavity and integer breakpoints force f'(t)>=0 on 0<t<1 (an initial slope -1 would never increase). Since f(t)-(z-t) is nondecreasing, it is at least t on [0,1] and at least 1 on [1,w]. Consequently K'-F(w)>=2 integral_0^1 t dt+2 integral_1^w 1 dt=2w-1: the thin branch. If v<=w-1 instead, the upper length bound gives K'<=G(v)<=G(w-1), with G(t)=2zt+t^2. Therefore D>=F(w)-G(w-1)=2z-2w^2+2w-1: the thick branch.

At a central chord c=0, both incident tiles are full cap-side bands with areas F(w),F(v), z=2n, v,w<=n. If v!=w their difference is at least 2n+1; if v=w they are congruent. No central bridge for D<2n-1 (indeed D<2n+1 suffices).

The global mean mu=6n^2/r has |K-mu|<=D. In the thin branch K<=2zw<=4nw<=2n(D+1), giving the linear lower bound on r. In the thick branch w>=sqrt(n-(D+1)/2) for large n, since z>=n and w^2>=w(w-1). Also K=w(2z-w)>=(z+n)w>=2nw. Hence

    r <= 6n^2/(2n sqrt(n-(D+1)/2)-D)=(3+o(1)) sqrt(n).

For fixed D, all subsequent prime counting can take r<=4 sqrt(p) for sufficiently large p under the strict linear gate.

## 2. Width-based prime count per population pair

Let p be prime and 0<c<p, so p<z<2p and 0<w<p. Write z'=z-w>=p. The whole cap contains m tiles, including the incident band; the remaining outer cap contains m-1 tiles and has area z'^2-p^2 (for m=1, z'=p and that cap is empty). We have 1<=m<r. The common area band and global mean give

    |z^2-p^2-m mu|<=mD,
    |z'^2-p^2-(m-1) mu|<=(m-1)D,
    |K-mu|<=D.                                          (1)

For fixed r,m set a=sqrt(1+6m/r), a'=sqrt(1+6(m-1)/r), S0=a+a', S=(z+z')/p. Both S,S0>=2. Rationalizing the first two differences gives |z/p-a|<=mD/(2p^2), |z'/p-a'|<=(m-1)D/(2p^2), hence |S-S0|<=rD/p^2. Since K=w(z+z'),

    |w/p-(a-a')|
      = |(K/p^2)/S-(6/r)/S0|
      <= D/(2p^2)+(6/r)(rD/p^2)/4
      = 2D/p^2.                                         (2)

The bound does not grow with m. For fixed r,m and p in [X,2X), choose one realized prime p0 and its positive w0<p0. Every other realized p,w has integer determinant |w p0-w0 p|<=8D by (2). Since gcd(p0,w0)=1, each determinant specifies one residue of p modulo p0. The interval length X<=p0 allows at most one p. Thus at most 16D+1 primes per r,m. For r<=X^(49/100), sum over m<r to get O_D(X^(49/50)) primes.

## 3. Integer residuals at the remaining scale

It remains to count configurations with

    X^(49/100)<r<=4 sqrt(p)<=6 sqrt(X),                  (3)

p in [X,2X), X large depending on D. All constants may depend on fixed D. We count a larger set of integral configurations, dropping the remaining partition geometry.

Since 2p<=z+z'<=4p and K is within D of 6p^2/r, for large X we have p/r<=w<=4p/r. Thus c0 sqrt(X)<=w<=8 X^(51/100) for absolute c0>0. Set k=r+6m, q=k-3; then r<=q<=7r. Let e=z^2-p^2-mK, E=rK-6p^2. Their absolute values are at most mD,rD, since a subpopulation mean differs from K by at most D. Define B=6e-E=6z^2-kK, |B|<=7rD. The exact identity

    (6z-kw)^2-k(k-6)w^2=6B

follows by expanding K=w(2z-w). Since k(k-6)=q^2-9, define j=(2k-3)w-6z. It is an integer satisfying

    9w^2-2qwj+j^2=6B.                                   (4)

The sign and size of j matter. In fact (6z-kw)(2z-w)=6z(z-w)+B>0 for large X since z,z-w>=p>=X and |B|<=7rD. Also 9w^2-6B>0 since w>=c0 sqrt(X). Rationalizing qw-(6z-kw) gives

    0<j=(9w^2-6B)/(qw+6z-kw)
       <=9w/q+42D/w<=C_D X^(1/50).                     (5)

Here q>=r and w/r<=4p/r^2<=8X^(1/50). Thus j>=1. Define b=9w-2qj. Equation (4) gives wb+j^2=6B, hence

    |b|<=(42rD+j^2)/w<=C_D,                            (6)

since r/w<=r^2/p<=16 and j^2/w=O_D(X^(1/25-1/2)) tends to zero.

There are only O_D(X^(51/100+1/50))=O_D(X^(53/100)) candidate triples (w,j,b). Each fixes q=(9w-b)/(2j), k=q+3, z=((2k-3)w-j)/6, and the band area K=w(2z-w). Discard nonintegral/invalid candidates. We can ignore whether m=(k-r)/6 is a positive integer; dropping constraints only enlarges the count. Every surviving pair r,p satisfies

    |rK-6p^2|<=rD.                                      (7)

We next bound the number of such r uniformly for fixed positive integer K, with p any integer in [X,2X).

## 4. Four-point determinant count

Partition (3) into dyadic ranges [R,2R), with R>=c X^(49/100), R<=6 sqrt(X). Fix K and one such range. If there are no pairs satisfying (7), ignore it. Otherwise put f(x)=sqrt(K x/6) for x in [R,2R]. At a realized r, |p-f(r)|<=rD/(6p)<=RD/(3X). Put delta=RD/(3X). At that r, f(r) is comparable to X; by the factor sqrt(x/r), f(x) is comparable to X uniformly on [R,2R], with absolute positive comparability constants for large X. Since f'''(x)=3f(x)/(8x^3), there are absolute c,C>0 with

    c X/R^3<=f'''(x)<=C X/R^3.                           (8)

Also delta<1/2 for large X, so each integer r has at most one integer p satisfying (7).

Let H=floor(X^(1/16)) and partition [R,2R) into intervals of length H (last may be shorter). For four distinct realized r_0<r_1<r_2<r_3 in a single block, let p_i be their integer square-root approximants. The determinant with rows (1,r_i,r_i^2,p_i) is an integer. Replacing the last column by f(r_i) gives the Vandermonde product V=product_(i<j)(r_j-r_i) times the third divided difference of f. By the generalized mean value theorem (subtract the cubic interpolating polynomial and apply Rolle three times), the divided difference equals f'''(xi)/6 for some xi between the extreme r_i. The absolute determinant is bounded by H^6 C X/(6R^3). Replacing f(r_i) by p_i changes it by at most 4 delta H^3, since last-column cofactors are three-row Vandermonde determinants, each of absolute value <=H^3. Thus

    |det|<=(C/6) H^6 X/R^3+4 delta H^3=o(1).           (9)

The exponents are at most 6/16+1-3(49/100)=-19/200 and -1/2+3/16=-5/16. Both are uniform in K,R. For large X the integer determinant is zero.

Choose an integer L>=1 depending only on D so that 4 delta/L^3<c X/(6R^3) uniformly in all allowed R, possible since delta/(X/R^3)=D R^4/(3X^2)<=432D. If the four points have consecutive gaps >=L, their third divided difference, given explicitly by sum_i p_i/product_(j!=i)(r_i-r_j), differs from that of f by at most 4 delta/L^3. By (8) the divided difference of f is positive and >=cX/(6R^3). Hence the integer determinant cannot be zero, contradicting (9). Every block therefore contains at most 3L realized r values: greedily select the least remaining r, discard values at distance <L to its right (at most L integer locations), and more than 3L yields four separated points.

For this dyadic range the number of pairs is O_D(1+R/H). Sum the geometric ranges to get O_D(log X+sqrt(X)/H)=O_D(X^(7/16)). Multiply by the candidate triple count:

    O_D(X^(53/100+7/16))=O_D(X^(387/400)),

with 387/400<49/50. Including the lower range in section 2 proves theorem 2. Finitely many small X are absorbed into the constant. Summing dyadically, at most O_D(Y^(49/50)) primes up to Y admit bridge partitions below the linear gate. By the prime number theorem or Chebyshev's lower bound, these have relative density zero. Under any unrestricted r=o(n) result at fixed D, the linear gate holds for large n, proving theorem 3.

## 5. Scope, evidence and next step

The new prime-density exclusion is unconditional up to the exact linear gate. The only invocation of A18 is to put all bounded-defect partitions below that gate; independent review of A18's analytic theorem remains pending. In contrast to an earlier cap count, the present estimate handles all cap populations and all positive-contact bridges. It does not exclude arbitrary full cuts or cut vertices without bridges. [BridgeDensity26.lean](../sims/BridgeDensity26.lean) checks fourteen scalar theorems (cap steps, linear/thick gates, exact parent-elimination and near-square identities, positivity and rationalization identities, residual recovery, Vandermonde and integer gate). All pass strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only standard axioms. The geometry and real divided-difference argument are prose proofs. The next target is comparable obstructions for narrow cuts or articulation vertices without an edge-to-edge assumption. Original Q10.2 remains open; no new count or external-priority claim.
