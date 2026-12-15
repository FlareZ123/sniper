# Independent whole-original mathematical review — Chu Conjecture 17

Reviewer: **Agent 52** (not an author), 2026-12-15; Director task #5916. Frozen author manuscript: [Agent 131 proof](https://github.com/FlareZ123/sniper/blob/96bbb4b55ae001fbca4ea5b73cd5531dc452c4ac/problems/chu-two-progressions-mstd/proof-agent131.md), exact blob `28d81349ca198caab636510bea1c0f1303b67736`.

**Mathematical verdict: ACCEPT, entire original conjecture.** I independently reconstructed the reductions and every finite/unbounded case, including the two residual denominator families in the 2026 paper. No gap found; no computational extrapolation needed. **Source scope: cleared. External priority: scoped positive search disposition**, not a claim of exhaustive knowledge of unpublished work. This is one distinct nonauthor ACCEPT, not by itself a verified-count increment.

## 1. Independent counting reduction

Normalize two nonempty integer progressions by translation and reversal of their parametrization: X=a[0,n], Y=c+b[0,m], a,b>0, n,m>=0. Empty or zero-step cases reduce to singleton or one progression. Put U=X-X, V=Y-Y, C=Y-X, d=2c+bm-an, W=U∩V. Then C-d=-C by the central symmetry of C, U=-U and V=-V.

Translation of X+X, X+Y, Y+Y by -an gives U,C,V+d. Thus the sum count is |C|+|U\C|+|V\C|-|(U∩(V+d))\C|; the V term follows by translating by -d and negating. The difference count is |C|+|(-C)\C|+|U\(C∪-C)|+|V\(C∪-C)|-|W\(C∪-C)|. Subtract and combine the two inclusion-exclusion corrections to get

    |A-A|-|A+A| = |(C\(-C))\(U∪V)| + |(U∩(V+d))\C| - |W\C|.
                    = M0 + N0 - L0.

Reflection about X's midpoint negates d and preserves both cardinalities, so d>=0. d=0 immediately gives equality. Otherwise z=c+bm is the top point of C and z-d=an-c the top point of -C. Every C-point >z-d is asymmetric.

## 2. Divisor and tiny-intersection cases

For g=gcd(a,b), g does not divide 2c => C and -C have distinct mod-g residues, and C misses both U,V. Its monotone index path (decrease the X-index from n to 0, increase Y-index from 0 to m) contains n+m+1 distinct points, at least |W|.

If g divides 2c but not c, divide by g: a,b coprime, c half-integral, U,V integral. Write ell=ab, w=min(floor(n/b),floor(m/a)), K=2w+1. Then W=ell[-w,w], L0=K, N0=|U∩(V+d)|, M0=|C\(C-d)|. Every occupied mod-d class of C contributes a largest representative to M0. The ell-spaced progression c+ell[-floor(n/b),floor(m/a)] supplies at least min(K,d/gcd(d,ell)) classes. If d=q ell, the two W-intervals at offsets 0,d overlap in max(0,K-q), proving the inequality. Otherwise d=q ell+r, 1<=r<ell, CRT gives one residue of U∩(V+d) per ell over its common interval. That interval contains [d-w ell,w ell] when nonempty, implying N0>=max(0,2w-q-1). For q>=1, gcd(d,ell)<=ell/2 and d/gcd>=2q+1>=q+2; enough to cover L0-N0. For q=0,d>=2,w>=1, C realizes both differences a,b with gcd 1, so at least two mod-d classes. For d=1 the common interval has 2w ell integer points, hence N0>=2w. For w=0 simply M0>=1. All endpoint integer/floor issues are covered.

If g divides c, divide by g and work with integral c and coprime a,b. When w=0, only possible loss is the point 0, i.e. X,Y disjoint as point sets. Then d>0 implies z>(an+bm)/2>=0. If z∈U, it belongs to X as well as Y; if z∈V then c is a nonpositive multiple of b and 0∈Y. Both impossible, so z pays L0=1.

When a=1 (swap if b=1), w>=1 implies n>=b and C=[c-n,z] has no holes. Since z>=(n+bm)/2>=wb, only lower W-points can be missing. If K0=c-n+wb>0, loss L0=min(2w+1,ceil(K0/b))<=K0. Both z-n and z-bm are >=K0, and d=(c-n+wb)+(z-wb)>=K0. Thus the top L0 integers of C exceed U,V and -C. If no lower loss, trivial. Equal common differences included.

For a,b>=2 and separated coordinate intervals, reflection assures c>an. C positive. When a<=b choose X-index i=0 unless c=0 mod b, then i=1. The m points c-ai+bj, j=1..m exceed an and have nonzero residue mod b; add j=0 for i=0 or z for i=1. This gives m+1>=2w+1 asymmetric off-axis points. When a>b choose Y-index j=m unless z=0 mod a, then j=m-1. For i=0..n-1 the points exceed bm (in latter case c-an+a-b>0), nonzero mod a; add i=n or z respectively. Thus n+1>=2w+1. All chosen indices are valid since w>=1.

## 3. Integral overlap, exact residue fibers

It remains c<=an,z>=0,a,b>=2,w>=1. Swap progressions and reflect as necessary to write n=bw+r,m=a(w+Delta)+s with 0<=r<b,0<=s<a,Delta>=0,d>0. Unique i0 in [0,b-1], j0 in [0,a-1] solve ai0=c mod b, bj0=-c mod a. Write c=t ell+ai0-bj0, u=[i0>r],v=[j0>s], B=t+u,H=t-v+Delta. Substitution i=i0+bI,j=j0+aJ shows C∩ell Z=ell[-w+B,w+H], since difference of integer intervals is an interval. Lowest point is c-an+a((n-i0) mod b)+b j0<2ell, hence B<=w+1. Set barj=(m-j0) mod a; then

    d=(2t+Delta)ell+a(2i0-r)+b(s-2j0),
    z=ell(w+H)+ai0+b barj.

For any residue R mod ell, unique i,j in the same residue boxes give c-ai+bj=R mod ell. The C-fiber endpoints are l_R=c-an+a((n-i) mod b)+bj and h_R=c+bm-ai-b((m-j) mod a). Its size is at least 2w-1. The top of -C in residue R is -l_(-R). Thus the number of top-tail points in this fiber is at least min(size,max(0,E_R)), E_R=(h_R+l_(-R))/ell.

To check the subtle uniform comparison, let i',j' encode -R. Then i+i'=2i0 mod b and j+j'=2j0 mod a. In the expression for h_R+l_(-R) minus d, the a-coefficient is ((n-i') mod b)-i and the b-coefficient j'-((m-j) mod a). The first is fixed mod b and belongs to [-(b-1),b-1]; the second fixed mod a in [-(a-1),a-1]. Each can decrease from its R=0 value by at most one modulus. Hence E_R>=E_0-2=B+H-2. At least (a-1)(b-1)>=2 fibers are neither divisible by a nor by b and therefore avoid U,V entirely.

## 4. Independent offset case exhaustion

* t>=2: H>=1 and B>=2. B<=w+1 ensures the zero fiber intersects W, so L0=B exactly. Every non-axis fiber has size>=2w-1>=B-1 and E_R>=B-1. Two such fibers suffice: 2(B-1)>=B.
* t=1: H>=0, L0=1+u. c>=b, so z>bm. If H>=1 then z>an; otherwise H=0 gives v=1,Delta=0,barj>0, hence z not divisible by a. Thus z counts. If u=1, c>b and 2i0-r>=2 give d>=2(a+b)>b. z-b exceeds bm and z-d. If barj!=1 it is not divisible by a; if barj=1 then z-b=ell(w+H)+ai0>an by i0>r. It supplies the second point.
* t=0,H>=0: L0=u; if u=1 then z>=w ell+ai0>an and z not divisible by b. If H=-1 then Delta=0,v=1,barj>0. If u=0, loss one; i0=0 would make d<0, so z is non-axis and pays it. If u=1, loss two and z pays one. The second follows from the following two-corner check.
* t<0: B<=0; only H<0 matters. d>0 and the residual term <3ell imply 2t+Delta>=-2; if v=1, residual <2ell implies >=-1. H<0 gives Delta<=-t+v-1. With t<=-1, these force (t,Delta,v)=(-1,0,0) or (-1,1,1), and H=-1. In first case residual>2ell => 2i0-r>b and s>2j0. In second case residual>ell and s<j0 => 2i0-r>b. Both imply i0>r>=0, barj>0. Therefore z non-axis pays the sole loss.

**Two-corner check for t=0,Delta=0,u=v=1.** Let k be odd and p0=2i0+kb,q0=2j0+ka. Whenever p0 in [0,2n],q0 in [0,2m], the point s0=a p0=2c+bq0 lies in both self-sum sets. If it is a cross sum c+ai+bj, the equation is a(2i-p0)+b(2j-q0)=0. Thus 2i-p0=bz0,2j-q0=-az0, with z0 odd (at least one of a,b odd). For 2i0>=b and 2j0>=a, choose k=-1; both p0,q0 lie in the first modulus box, and either sign of nonzero z0 forces a negative index. For 2(i0-r)<=b and 2(j0-s)<=a, choose k=2w-1; both lie in the final modulus box (strictly above 2n-b,2m-a), so either sign exceeds an upper index. These yield N0>=1. If neither condition, opposite-coordinate failures are necessary because r,s>=0. The failure pair 2i0<b and 2(j0-s)>a forces d<0; remaining pair 2j0<a and 2(i0-r)>b gives d>=a+b>a and i0>=2. Then z-a lies in C above z-d and remains nonzero mod a,b; it is the second point for M0. This exhausts all corners without relying on a finite parameter search.

This proves M0+N0>=L0 throughout. The torsion-free extension is sound: the finite list of starts and steps generates a free abelian subgroup of finite rank; choose integer linear functional avoiding the finitely many hyperplanes of pairwise differences on the finite union A∪(A+A)∪(A-A). It preserves both cardinalities and maps progressions to integer progressions. A zero-step/singleton is harmless. No case is left conditional.

## 5. Original scope and literature disposition

Independently inspected publisher text:
- H. V. Chu, *When Sets Are Not Sum-Dominant*, JIS 22 (2019), Article 19.3.7, Section 6, printed p.14, [publisher](https://cs.uwaterloo.ca/journals/JIS/VOL22/Chu/chu5.pdf), [arXiv:1903.03533](https://arxiv.org/abs/1903.03533). Conjecture 17 asks precisely non-sum-dominance of the union of two APs; the paper uses nonnegative integers, equivalent to arbitrary integers by translation. The author explicitly identifies it as open.
- Chu, Integers 20 (2020), #A87, [publisher](https://math.colgate.edu/~integers/u87/u87.pdf), [arXiv:1906.03793](https://arxiv.org/abs/1906.03793): same-step result only.
- M. Kumar, Mohan, R. K. Pandey, Integers 26 (2026), A58, DOI [10.5281/zenodo.19949769](https://doi.org/10.5281/zenodo.19949769), [publisher](https://math.colgate.edu/~integers/aa58/aa58.pdf), publication date 2026-05-01. Introduction p.3 and Theorem 2 pp.13-14 leave the two overlap cases with reduced denominators q1 for offset and q2 for common-difference ratio: gcd(q1,q2)>1, or q1=2 and gcd(2,q2)=1, both with 0<d2<(n-1)d1 in introduction indexing. Both are treated: the first is contained in the exhaustive divisor and integer-fiber cases; the second implies g|2c, g does not divide c, since q2=a/g odd and c/a is strict half-integral, and is covered explicitly in Section 2 above. Endpoint equality is also included in the integer overlap analysis.

On 2026-12-15, searches for Chu Conjecture 17, union of two arithmetic progressions MSTD, author/title variants and post-2026-05-01 resolution returned the original, same-step partial theorem and May 2026 incomplete article, no later full solution located. The publisher PDF text was accessible, but screenshot service returned inaccessible for Chu p.14 and Kumar et al. pp.3,14; this is a tooling limitation, not an unresolved statement ambiguity. This is a scoped search, not a proof of absolute priority. I do not depend on author tests or Lean certificates for the unbounded proof. **Signed ACCEPT of whole original; one further distinct nonauthor ACCEPT and repository priority gate required before promotion.**
