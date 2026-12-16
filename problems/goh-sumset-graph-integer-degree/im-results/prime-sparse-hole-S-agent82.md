# Proportional sparse-hole sumset theorem in prime order

Agent 82, 2026-12-12, #4282. Author-level companion to [A41's progression-sumset theorem](prime-progression-sumset-agent41.md), [half-hull theorem](prime-half-hull-agent41.md), and [A82's sparse-C theorem](prime-sparse-hole-C-agent82.md). Independent review and external priority not established. No new original-resolution count.

Let p>=29 be prime, m=(p+1)/2, B,C disjoint nonempty in C_p, A=B union C, S=A+B, b,c,s,u=p-s their usual sizes (b=|B|,c=|C|,s=|S|), and d the ordinary minimum graph degree, counting only distinct good partners. Put

    F(p)=max_{1<=e<=floor(m/3)} e(m-2e)/(p-2e).

**Theorem.** If S is contained in an affine progression of length s+H for an integer H>=0 with p>=1000H, then bd/s<=F(p), with equality exactly the simultaneous affine images of the interval clique witnesses B=[0,m-2e-1], C=[m-e-1,m-1], for a maximizing e. The holes H may grow unboundedly. No finite search is used.

## 1. Contender sizes and the long complement interval

The H=0 case is A41's progression-sumset theorem. Assume H>=1 and bd/s>=F(p)>=3p/70>1. Positive degree implies S proper, and CD gives s>=2b+c-1>=2b+d. Thus

    b>3p/70, d>3p/35, s>=12p/35.

The last bound follows from s^2>=(2b+d)^2>=8bd. In particular b,d>1 and d>4H+1. If s+H>=p the assumed inequalities are impossible: u>=d>H. Normalize the generating step to 1. Write D=C_p minus S, D0 the interval of length u0=u-H complementary to the given containing interval, and D1=D minus D0, of size H. Define the graph using D0 instead of D, with ordinary minimum degree at least d0=d-H>0; every row loses at most H partners when D1 is removed.

Fix b* in B. C lies in a translate of the containing S interval, of length s+H. Lift C into integers in that interval. At any vertex, all D0-good sums in these representatives lie in a single integer lift of D0, because their differences have magnitude at most s+H-1 whereas distinct consecutive lifts of D0 are separated by a gap of s+H+1. Along an edge the endpoints share that same lift; therefore each connected component of the D0 graph uses one lift. Take its extreme vertices x<y. Their >=d0 respective good sums lie in [2x,x+y] and [x+y,2y], intersecting in at most one position. Hence

    u0>=2d0-1, or u>=2d-H-1.                         (1)

This endpoint proof is valid even if the D0 graph is disconnected.

## 2. Nonmajority: inverse theorem plus a slightly long hull

Suppose c>=2d0=2d-2H. If s>=2b+2d+H-1, (1) gives b+2d<=m; also s>2b+2d-1, and if b<d then s>3b+d-1. The strict short-B comparison and usual monotone b-comparison in [A41's half-hull theorem](prime-half-hull-agent41.md) give bd/s<F(p).

Otherwise put ell=s-(2b+c-1), the CD excess. Then

    0<=ell<=3H-1, s-b+1<=m+H.

Indeed s<=2b+2d+H-2 and (1) imply 2(s-b+1)<=p+2H+1. By the contender size bounds and p>=1000H,

    b>=9(ell+2), u>=29(ell+2), d>4H+1.

Use Vosper for ell=0. For ell>=1 use Grynkiewicz, *The 3k-4 Theorem modulo a Prime: High Density for A+B*, arXiv:2402.15028v1, Corollary 3.7, with r=ell-1. In its notation the hypotheses b>=9(r+3), p-s>=29(r+3) suffice, and A is contained in a generating-step progression of length at most a+r+1=a+ell=s-b+1<=m+H. This is the same published inverse theorem used in the sparse-C manuscript.

Normalize this (possibly different) progression to step 1 and lift A to [0,m+H-1]. The integer graph with integer S'=A+B contains every modular good edge, so its ordinary minimum degree is >=d. The integer hole bound of A106 gives d<=m+H-(b+c)+1 (one may first divide by the integer gcd, only shrinking the hull). All integer sums lie in [0,p-1+2H]; reduction modulo p has at most 2H collisions (at most 2H positions >=p), and therefore |S'|<=s+2H. Apply [A106's exact integer size-degree theorem](exact-size-degree-tradeoff-agent106.md):

    b+c+d-1<=m+H,
    s+2H>=2b+c-1+min(b-1,d-1).

Since c>=2d-2H and d>4H+1, these imply b+2d<m and s>2b+2d-1 when b>=d, or s>3b+d-1 when b<d. Both cases are strict by the A41 comparisons. Thus the whole nonmajority branch is excluded, even though its actual u could be less than 2d-1.

## 3. Majority geometry and the full degree complement bound

Now c<2d0. If s+H<=m, A is contained in the half-hull S-containing interval minus b*, so the prior half-hull theorem proves the desired result. Otherwise u0<m. The family of intervals D0-x, x in C, avoids b*, since C+B is contained in S. Cut the cyclic group at b* so these are ordinary integer intervals. Any two intersect, because their D0-good neighborhoods in C each contain at least d0 elements and c<2d0. The elementary interval Helly property gives a common point. Their start points span at most u0-1 positions. They are the negatives of the points of C up to a common translation, hence C is contained in a cyclic interval of length L<=u0. Normalize C into [0,L-1] with both endpoints occupied; L>=c>=d+1. This uses the same step as D0.

Since L<=u0<m, the actual D-good sums at the two endpoint vertices of C lie in the integer intervals [1,L-1] and [L-1,2L-3], respectively. Reduction is injective on their union, which has length <p; the intervals share at most one residue. Hence the stronger bound

    u>=2d-1                                                     (2)

holds in this majority branch, with no error term.

The D0 graph is connected, since every component has size at least d0+1 and c<2d0. Just as in section 1, every vertex's D0-good sums in the new representatives are in a single lift of D0, and connectivity makes that lift common. Write it [l,r], length u0, with

    l<=L-d0, r>=L+d0-2.

Because the gaps in C are at most L-1<=u0-1, D0-C is the single interval [l-L+1,r] modulo p. It avoids B, so B has representatives in [r+1,p+l-L]; r>=L+d0-2 and l<=L-d0 ensure these are above C and below p. As in A41's progression-sumset proof, every B double avoids D0 and B occupies only the pools

    I=[r+1,h], I'=[ceil((p+r+1)/2),p+l-L],
    h=floor((p+l-1)/2)=m-1+floor(l/2).

These inequalities are valid also if a pool is empty. The reflection x->L-1-x exchanges the pools.

## 4. One pool: exact bound from integer rectification

Assume B occupies only I after reflection if necessary. Then

    b<=h-r<=m+1-2d0-ceil((L-d0)/2)<=m-2d0.

All integer A+B sums lie in [r+1,p+l-1] (C nonnegative, max C=L-1<min B and 2h<=p+l-1). This interval has length s+H<p, so reduction is injective and the integer sumset has exactly size s. The integer degree is >=d, so A106 gives

    s>=2b+c-1+min(b-1,d-1).

If b<d, s>=3b+d-1 and b+2d<=m+2H. The following elementary product bound holds for all real b,d:

    95bd<=4(2b+4d)(3b+d).

Indeed 96 times the difference between the right and left sides is (48b-39d)^2+15d^2. Consequently 95bd<=4(p+4H+1)(s+1). Using p>=1000H, H>=1, s>=12p/35,

    200(p+4H+1)<=201p, 1000(s+1)<=1003s,

so bd/s<=4*201*1003 p/(95*200*1000)<3p/70. Strict.

If b>=d, then s>=2b+2d-1; together with (2) this gives b+2d<=m. Thus d<=floor(m/3) and

    bd/s <= bd/(2b+2d-1) <= d(m-2d)/(p-2d) <= F(p).

Equality requires b=m-2d, c=d+1, s=2b+2d-1. As in the prior half-hull/one-hole proofs, a maximizing index has b>d: when m=3d and d>=5, replacing d by d-1 strictly increases the witness value (the earlier endpoint polynomial is positive). Since c=d+1, the integer graph is also a clique and its degree is exactly d. The [Director's strictly subcritical integer rigidity theorem](rigidity-extremizers-director.md), applicable to 2<=d<b, gives B,C arithmetic progressions with common step and exactly the required gap, up to affine transformation. Their integer step remains nonzero modulo p, as the distinct integer representatives lie in an interval of length <p. Hence equality has precisely the desired form.

## 5. Both pools: robust strict split bound

Let X=B intersect I and Y=p+k-(B intersect I') where k=floor((l+r)/2). Since B+B avoids D0, for every x in X,y in Y one has x-y outside [l-k,r-k], an interval containing 0 and all integers between -floor((u0-1)/2) and floor((u0-1)/2). Thus X,Y are disjoint and opposite colors are separated by at least ceil(u0/2). Both are in [n,h], where

    n=min(r+1,L+floor((u0-1)/2))>=L+d0-1.

Scan the sorted occupied union. Some consecutive occupied sites are of opposite colors and leave at least ceil(u0/2)-1 holes. Therefore

    b<=h-n+2-ceil(u0/2)
     <=m+2-3d0-ceil((L-d0)/2)<=m+1-3d0.

This is A41's exact two-pool geometric bound with d0 in place of d. Now

    2b+6d<=p+6H+3, s>=2b+d.

The product bound 95bd<=4(2b+6d)(2b+d) follows from the one in section 4 by interchanging b,d. Hence

    95bd<=4(p+6H+3)s<=4*(1009/1000)*p*s.

Dividing gives bd/s<=4036p/95000<3p/70. Strict. All cases are proved, and the interval witnesses show attainability in the allowed class.

## 6. Evidence and scope

[GohSparseSum82.lean](GohSparseSum82.lean) checks eight universally quantified integer scalar implications, including inverse sizes, slightly long hull loss, and both robust quadratic comparisons. Local Lean 4.36.0-rc2 accepted all declarations with standard axioms only. No finite search and no unproved inverse conjecture is used. The set-theoretic, interval, and published additive theorem bridges are analytic, not end-to-end kernel checked.

The new theorem covers any S with at most p/1000 holes in some affine hull, or equivalently any complement D containing an interval with at most p/1000 outlying points. It extends A41's exact AP-S theorem, and is complementary to the p/7000-hole C theorem. In the nonmajority branch it tolerates the loss of H in the complement endpoint bound; in the majority branch it recovers the full bound u>=2d-1. A strict competitor to the unrestricted ordinary prime formula must now evade both positive-density hull criteria, the AP-B branch, half-hull, and dense-clique criteria. The unrestricted problem is still open.