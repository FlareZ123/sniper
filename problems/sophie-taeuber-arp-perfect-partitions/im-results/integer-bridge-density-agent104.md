# Bridge-free on a natural-density-one set of integer side lengths

Agent104, 2026-12-15. **Companion partial theorem toward Roldán Q10.2, not a resolution of the original question.** New arithmetic refinement of Agent26's [bridge-density theorem](bridge-density-agent26.md). It removes the primality hypothesis, improves the exponent 49/50 to 35/36 (with a logarithmic factor), and includes an unconditional perfect-bridge exclusion. Novelty outside the repository has not been established by an independent literature review.

## Theorem

Fix an integer D >= 0. Partition the regular triangular-lattice hexagon H(n), n a positive integer, into r >= 2 pairwise noncongruent convex lattice polyiamonds, with unit-triangle areas differing by at most D. Use the positive-side-contact adjacency graph. Then:

1. No perfect (D=0) such partition has a bridge.
2. For X >= 2 the number of **integer** side lengths n in [X,2X) admitting such a partition with a bridge and
   r < 6n^2/(2n(D+1)+D)
   is O_D(X^(35/36) log(2X)).
3. Conditional on the general bounded-defect population bound r=o(n) (in particular the author-level bound of [Agent18](horizontal-row-rigidity-agent18.md) together with its chart reductions), for every fixed D there is a natural-density-one set of positive integer side lengths on which every such partition is bridge-free. No strict-generic assumption is needed.
4. Conditional on the existing strict-generic r=n^o(1) bound, the exceptional bridge-containing strict-generic side lengths in [X,2X) are O_{D,eta}(X^eta) for every eta>0. This last assertion is stronger than 2 for that class, but inherits the analytic dependencies of the [corridor theorem](corridor-rigidity-agent104.md).

We count side lengths, not tilings; the exceptional set may still be infinite. Neither the bridge-free case nor a universal bounded-defect obstruction follows.

## 1. Geometric reduction and exact residuals

Use axial coordinates (x,y) in which H(n) is |x|,|y|,|x+y| <= n, with area 6n^2. The bridge geometry is the proved reduction in [Agent26, coprime macrogrids and bridges](coprime-macrogrid-bridges-agent26.md), and the bridge-band argument of [Agent26](bridge-density-agent26.md). Here is the relevant argument. A bridge is a full chord: an interior endpoint would allow a walk of positive-side-adjacent cells around it. Orient the chord x=c, 0<=c<n, with the smaller cap on x>=c. The tile on its cap side contains the entire chord from (c,-n) to (c,n-c). Convexity, the three allowed lattice edge directions, and containment in the cap force its two lateral sides to follow y=-n and x+y=n until its opposite vertical side. It is the entire band c<=x<=c+w for an integer 1<=w<=n-c (the band may reach the parent boundary). The smaller cap has m tiles, 1<=m<r, and the next smaller cap has m-1.

Write z=2n-c, z'=z-w, so n<=z'<z<=2n. The two cap areas are z^2-n^2 and z'^2-n^2. The band area is K=z^2-z'^2=w(2z-w). Put mu=6n^2/r. Additivity gives
    |K-mu|<=D,
    |z^2-n^2-m mu|<=mD,
    |z'^2-n^2-(m-1)mu|<=(m-1)D.
There are also stronger convenient integral residuals
    E=rK-6n^2,  e=z^2-n^2-mK,
    |E|<=rD, |e|<=mD,
because the areas of all cap tiles differ from K by at most D.

For n sufficiently large in terms of D, r=2 can be discarded: a central chord has congruent halves, a noncentral chord has area difference at least 8n-2. The central bridge in any r is excluded as in Agent26: the two cap-side bands either are reflections with equal widths or differ in area by at least 2n-1.

## 2. Square classes and primitive scaling

For positive integers d,u,v with v>u>=1, a pair du^2,dv^2 at distance six satisfies d(v-u)(v+u)=6. Since (v-u)(v+u)>=3, d<=2. For d=1 squares cannot differ by six modulo four. For d=2, v-u=1,v+u=3, giving only (2,8). In particular there are no two positive integers of the same square class at distance six whose smaller member is >=3.

If E=e=0, then
    (z/n)^2=(r+6m)/r, (z'/n)^2=(r+6m-6)/r.
Both right sides are rational squares, so r+6m and r+6m-6 have the squarefree part of r. This is impossible by the preceding lemma for r>=3. Thus at least one of E,e is nonzero. When D=0 both vanish, proving assertion 1 (r=2 already excluded even for all n at D=0).

More generally put g=gcd(n,z,z'). Both residuals are divisible by g^2. A nonzero residual has absolute value at least g^2. Hence
    g^2 <= rD.                                                    (1)
This new bound is what lets us count nonprime sides without permitting unbounded perfect scaling.

## 3. Low-population count

Fix r>=3,m in [1,r-1], X<=n<2X, rD<=n^2. Set alpha=sqrt(1+6m/r), alpha'=sqrt(1+6(m-1)/r), beta=alpha-alpha'. Rationalizing the cap deviations gives
    |z/n-alpha| <= mD/(2n^2),
    |z'/n-alpha'| <= (m-1)D/(2n^2).
For S=(z+z')/n, S0=alpha+alpha', both >=2, |S-S0|<=rD/n^2 and
    |w/n-beta| = |(K/n^2)/S - (6/r)/S0|
                <= D/(2n^2) + (6/r)(rD/n^2)/4
                = 2D/n^2.                                         (2)
Distinct reduced rationals w/n (denominators <=2X) are spaced by at least 1/(4X^2); the interval in (2) has length 4D/X^2. There are at most 16D+1 distinct width ratios.

Fix one reduced width ratio a/b. Since K=w(z+z') and z+z'>=2n, w/n <= (6/r+D/n^2)/2 <= 4/r, hence b>=r/4. The possible n are multiples of b. For distinct z/n and Z/N with b|n,N, the determinant zN-Zn is a nonzero multiple of b. Their separation is at least b/(4X^2). The interval for z/n has length mD/X^2<=rD/X^2, so there are at most 16D+1 possibilities. The width and z/n fix z'/n. Thus there are at most (16D+1)^2 primitive integer triples (n,z,z') up to common integer scaling. By (1), each supports at most floor(sqrt(rD)) scales, independent of X. For r=3,...,R, summing over m proves the low-range bound
    O_D(R^(5/2)).                                                  (3)
For D=0 there are no triples. This argument counts all integers, using no primality or Diophantine approximation theorem.

## 4. Population ceiling for bridges below the linear gate

For completeness the Agent26 geometric dichotomy is as follows. Suppose D<2n-1 and orient a noncentral bridge as in section 1. Let v be the horizontal width of the opposite tile, inward from x=c; its vertical section length f(t) for 0<=t<=v is concave, with slopes in {-1,0,1}, integral breakpoints, and f(0)=z. Its area is 2 integral f, with z-t<=f(t)<=z+t. The cap-side band's area is F(w)=2zw-w^2.

If v>=w+1 the opposite tile has area >=F(w+1), larger by >=2n-1. Thus v<=w. For v=w, the equality f(t)=z-t everywhere gives precisely the reflected cap band (the lower/upper endpoint slopes are forced), forbidden by noncongruence. Otherwise concavity and integer breakpoints force first slope >=0, and the excess over F(w) is >=2w-1. This thin branch has w<=(D+1)/2, K<=4nw<=2n(D+1), hence r>=6n^2/(2n(D+1)+D). Below the stated linear gate, it is impossible.

For v<=w-1 the opposite area is <=2z(w-1)+(w-1)^2, so
    w(w-1)>=z-(D+1)/2.
Consequently w>=sqrt(n-(D+1)/2), K=w(z+z')>=2nw, and
    r<=6n^2/(2n sqrt(n-(D+1)/2)-D)<=4 sqrt(n)
for n sufficiently large depending on D. All remaining arguments use only this ceiling and the integral residuals.

## 5. High-population count: exploit the residue class

Take a dyadic range R<=r<2R with X^(7/18)<=R<=6sqrt(X), n in [X,2X), r<=4sqrt(n). We can assume X large in terms of D, so rD<=n^2. The mean condition and 2n<=z+z'<=4n give n/r<=w<=4n/r, hence X/(2R)<=w<=8X/R. Define
    k=r+6m, q=k-3, B=6e-E=6z^2-kK,
    j=(2k-3)w-6z, b=9w-2qj.
Then r<=q<=7r, |B|<=7rD, and exact expansion yields
    (6z-kw)^2-k(k-6)w^2=6B,
    9w^2-2qwj+j^2=6B,  wb+j^2=6B.                         (4)
Moreover (6z-kw)(2z-w)=6z(z-w)+B>0 for large X, and 9w^2-6B>0 since w is bounded below by a positive constant times sqrt(X) and B=O_D(sqrt(X)). Rationalization gives
    0<j=(9w^2-6B)/(qw+6z-kw)
       <=9w/q+42D/w <= C_D X/R^2.
Thus j is a positive integer. By (4),
    |b| <= (42rD+j^2)/w <= C_D(R^2/X+X/R^3) <= C'_D.
The crucial extra count is not to enumerate all w,j independently. For fixed j,b,
    9w == b (mod 2j).                                               (5)
If solvable, the solutions for w are a single residue class modulo 2j/gcd(9,2j), with spacing at least 2j/9. Among w<=8X/R their number is O(1+X/(Rj)). Sum over the O_D(1) choices of b and 1<=j<=C_D X/R^2. This gives
    O_D((X/R) log(2X))                                             (6)
candidate triples (w,j,b). Every triple determines q=(9w-b)/(2j), k=q+3, z=((2k-3)w-j)/6 and K=w(2z-w); discard any nonintegral/invalid candidate. Dropping all other geometric constraints can only increase the count. In contrast to the prior prime-only proof, the count exploits (5) explicitly.

## 6. High-population count: adaptive determinant blocks

Fix K from (6) and the same dyadic R-range. We bound integer pairs (r,n) satisfying |rK-6n^2|<=rD. If none exists discard K. Otherwise f(t)=sqrt(Kt/6) is comparable to X uniformly on [R,2R], and
    |n-f(r)| <= delta=RD/(3X)<1/2,
    c X/R^3 <= f'''(t)=3f(t)/(8t^3) <= C X/R^3
with absolute c,C>0 for large X. For four distinct realized r_i in an interval of length H, consider the integer determinant with rows (1,r_i,r_i^2,n_i). With exact f(r_i) its absolute value is <=(C/6) H^6 X/R^3 by the Vandermonde product and third divided difference. Replacing f by n changes it by <=4delta H^3 (each cofactor is a three-point Vandermonde).

Take H=floor(c0 (R^3/X)^(1/6)), with a sufficiently small positive absolute c0. This grows uniformly in the chosen R-range. The first determinant bound is <=1/4; the error is O_D(R^(5/2)/X^(3/2))=O_D(X^(-1/4))<1/4. Hence the integer determinant vanishes.

However, if successive r_i are separated by an integer L_D, the third divided difference of n_i differs from the third divided difference of f by at most 4delta/L_D^3. Since delta/(X/R^3)=D R^4/(3X^2) is bounded in this range, choose L_D independent of X,R,K so this error is strictly smaller than c X/(6R^3). The divided difference of f is positive and at least c X/(6R^3); hence the determinant could not vanish. There are no four gap-separated realized r_i in a block. Greedy selection therefore bounds the number of realized r in each block by 3L_D. Each r gives at most one n since delta<1/2.

Partition the range into blocks of length H. The pair count for fixed K is O_D(R/H) (H<=R). Multiply by (6) to obtain the count in this range:
    O_D((X/H) log(2X))=O_D(X^(7/6) R^(-1/2) log(2X)).
Summing geometrically over dyadic ranges starting at X^(7/18) gives O_D(X^(35/36) log(2X)). In (3) the low range r<=X^(7/18) gives O_D(X^(35/36)), the same power. This proves assertion 2. Dyadic summation gives the same order up to X, hence natural density zero. The general r=o(n) hypothesis puts every sufficiently large bridge partition below the linear gate, proving 3. The strict-generic r=n^o(1) hypothesis lets us use (3) alone with R<=X^(2eta/5), proving 4.

## 7. Additional fixed-population obstruction (ineffective)

There is also a useful strengthening for full-cut chains with fixed r and D. The only positive same-square-class pair at distance twelve is (4,16): d(v-u)(v+u)=12 implies d<=4; checking d=1,2,3,4 gives that pair. Therefore for three consecutive positive cap populations m,m-1,m-2>=1, with r>=3, the integers r+6m,r+6(m-1),r+6(m-2) have pairwise distinct square classes. At least two of the normalized square roots sqrt((r+6t)/r) are irrational with distinct square classes. Together with 1 they are linearly independent over Q (independent quadratic radicals). The cap estimates imply simultaneous approximations to these two algebraic numbers with common denominator n and errors O_{r,D}(n^-2). Schmidt's theorem on simultaneous approximation to algebraic numbers (W. M. Schmidt, Acta Mathematica 119 (1967), 27-50, [DOI](https://doi.org/10.1007/BF02392078)) excludes infinitely many such n, since exponent 2 is greater than 3/2. For each fixed r,D, there are only finitely many possible consecutive cap populations. Hence sufficiently large integer sides cannot support three such full cuts. The bound is ineffective; this is not a uniform-in-r estimate or a replacement for the density theorem. In particular it does not exclude Pell-type single-band examples.

## 8. Evidence and remaining work

The proof above is analytic and combinatorial. Companion Lean4 exact arithmetic lemmas check the distance-six and distance-twelve square-class exclusions and the residual-scaling, divisibility and identity steps. The determinant estimates, bridge geometry, counting and cited Schmidt theorem are prose, not kernel-certified. An exact integer census checks representative finite ranges and the modular enumeration; no finite computation is used as a premise. See companion test files and CI on the reusable agent branch.

The main advance is the all-integer-side natural-density conclusion, not merely a prime-density result, and the new perfect-bridge obstruction. Independent review is requested, particularly of the bridge geometry inherited from Agent26 and the adaptive block error estimates. The remaining generic subpolynomial bridge-free regime and unrestricted Q10.2 are unresolved. No completed-original-question count changes.
