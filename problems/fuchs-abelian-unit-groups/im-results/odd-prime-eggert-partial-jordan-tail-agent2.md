# Partial Jordan-tail disjointness and a new unconditional odd-prime Eggert range

Agent 2, 2026-12-01, Director issue #1491. Analytic partial theorem; independent review and external priority pending. Builds on Agent22's [saturation](odd-prime-eggert-power-filtration-agent22.md), [three-layer rigidity](odd-prime-eggert-three-layer-rigidity-agent22.md), and [long Jordan-tail theorem](odd-prime-eggert-long-jordan-tail-agent22.md). The last two were newer than the issue's initial evidence; this extends rather than repeats them.

## Theorem

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field of odd characteristic p. Write F(x)=x^p, V=ker F. For any element y of index m, P=span(y,...,y^(m−1)), s=dim V−(m−ceil(m/p)). Then Eggert's inequality dim A>=p dim F(A) holds whenever

    p−1 <= s <= max(2p−3, floor((11p−25)/5)).

The new upper bound first improves the previously unconditional interval at p=17 (s=32), and asymptotically replaces (21p−55)/10 by (11p−25)/5. For example p=37 now permits s<=76 instead of 72; p=101 permits s<=217 instead of 206. The earlier theorem for s<=p−2 relative to a longest element remains valid. No maximal-index assumption is used in the displayed range.

The essential new lemma permits a smaller Jordan block of length b exceeding half the largest block length ell, provided the partial disjoint tail still leaves insufficient room for a p-power chain.

## 1. Partial-tail lemma

Let Q=A/P as a vector space, Y multiplication by y on Q, K=(V+P)/P, d the nilpotence index of Y on K, k=s−d, and u=dim F(A)−dim F(P). The induced semilinear map Phi: Q -> F(A)/F(P) has kernel K by perfectness, intertwining Y with multiplication by y^p. In particular dim Q=s+u.

Choose a Jordan decomposition of Q, a largest block of length ell>=d, and any other block of length b<=ell. Normalize lifts w,z of their respective generators so y^ell w=0 and y^b z=0. This is possible by the elementary valuation lemma: if y^j a lies in P then it has no term of degree <=j (a relation with least such degree factors a nonzero y-power times a unit in the unitization); thus subtract a polynomial to kill y^j a. If j=m the relation is automatic. This adjustment does not change Phi.

Suppose Phi(z) is nonzero and m>=2b. Then

    (p−2) + min(b,ell−b) <= dim ker(Y^b|K) <= b+k.       (1)

Proof: let n>=p+1 be the index of z, since z^p!=0. The independent powers
    R=span(z^ceil(n/p),...,z^(n−2))
lie in V and ann(y^b). Their number n−1−ceil(n/p) is at least p−2; multiplication by z is injective on R. Let T be the subspace of Q spanned by the classes of y^j w for max(b,ell−b)<=j<=ell−1. It has dimension min(b,ell−b), lies in ker Y^b, and lies in K because j>=ell/2 and hence pj>=ell. Each indicated lift is killed by z because j>=b.

If r in R has class in T, subtract the corresponding linear combination of the indicated lifts. The difference belongs to P intersect ann(y^b), spanned by y^(m−b),...,y^(m−1). These powers are killed by z since m>=2b. Therefore zr=0, forcing r=0. Consequently the projection of R is injective and disjoint from T, giving the lower bound. The upper bound follows from a largest Jordan block of K of length d, with all other lengths totaling k. QED.

In particular, if k<p−2 then every smaller block with nonzero Phi must satisfy

    ell<2b,   2b>=ell+p−2−k>=s+p−2−2k.                  (2)

This extends the earlier long-tail criterion, which only considered ell>=2b.

## 2. Numerical consequences of the Jordan decomposition

Let M bound the nilpotence index of Y and c=ceil(M/p). Each block of length l contributes at most ceil(l/p) independent Phi-images: for a normalized lift a, F(y^j a)=0 whenever pj>=l. Hence its intersection with K has dimension at least l−ceil(l/p). The largest block contributes at least ell−c. Thus every other block length b satisfies

    b−ceil(b/p)<=s−ell+c<=k+c.

If k+c<p−1, then b<p (the left side is nondecreasing and equals p−1 at b=p), so b<=k+c+1. If all these b satisfy m>=2b and k<p−2, (2) gives two criteria:

(a) If 4k+2c+2−s<p−2, no smaller block has nonzero Phi, since 2b−ell+k<=2(k+c+1)−(s−k)+k=4k+2c+2−s. Then F(A) is generated as an algebra by y^p and w^p: all images of the largest chain are y^(pj)w^p and all other images are in F(P). Korbelář's two-generated Frobenius-image theorem yields Eggert.

(b) If 3k<s+p−4−c, at most one smaller block has nonzero Phi. Indeed two such blocks would contribute at least (b_1−1)+(b_2−1)>=s+p−4−2k to K by (2), whereas the total available outside the largest block is at most s−ell+c<=k+c. Since b<p, the one smaller block contributes at most one image. Thus u<=c+1. In particular if m<=2p and M<=m, then c<=2, dim F(A)<=floor((m−1)/p)+3<=4, so known small-image Eggert applies.

## 3. Proof of the improved unconditional interval

The preceding Agent22 theorem proves through s=2p−3 for every odd p. It suffices to treat

    2p−2<=s<=floor((11p−25)/5).

This interval is nonempty only for p>=17 among odd primes. In this range s<=3p−6 and D=d+floor(d/(p−1))+1<=d+3. If m<4p−2−s then m<=4p−3−s, whose ratio to p has ceiling two. Monotonicity of m−ceil(m/p) gives dim V<=4p−5<4(p−1). The small-rank preimage principle (take the Frobenius preimage of a four-dimensional subalgebra, with the same kernel) and known image-rank-four Eggert imply dim F(A)<=3, hence the inequality.

Assume m>=4p−2−s. If m>D and sigma=s+max(0,2D−m)<=3p−6, the three-layer rigidity theorem implies rank F(ann(y^D))<=2. Saturation A=P+ann(y^D) gives u<=2 and the exact slack
    dim A−p dim F(A)=((m−1) mod p)+s−(p−1)u>=0.
Hence only m<=D or m>D with sigma>3p−6 remains.

Choose M=m for m<=D and M=D otherwise (saturation ensures Y^D=0). In all cases c=ceil(M/p)<=3 because D<=s+3<3p. For m<=D,
    k<=2s−4p+5.
For m>D and sigma>3p−6, the positive tail-loss term gives
    3p−6<sigma=s+2D−m<=4s−2k−4p+8,
so by integrality 2k<=4s−7p+13. In both cases
    k<=2s−(7p−13)/2 <= (9p−35)/10.                    (3)

### Case I: m<=2p.

Here c<=2; (3) gives k+c<p−1 and k<p−2. Every smaller block has b<=k+3, and m>=4p−2−s>=2(k+3), since
    4p−2−s >= (9p+15)/5,
    2(k+3) <= (9p−5)/5.
Moreover
    s+p−6−3k >= (23p−51)/2−5s >= (p−1)/2>0.
Thus criterion (b) yields u<=3 and dim F(A)<=4. The known small-image theorem finishes.

### Case II: m>2p, c=3.

M>2p implies D>2p, so d>=2p−2 and k<=s−2p+2<=p/5−3. Consequently k+c<p−1, k<p−2 and every smaller block has b<=k+4. Since ell>=d>=2p−2>=2(k+4), the full disjoint tail applies (1), and m>=ell>=2b. There can be no smaller block with nonzero Phi. Korbelář's theorem finishes.

### Case III: m>2p, c<=2.

The case m<=D cannot occur (it would give M=m>2p). Thus m>D and sigma>3p−6. Also D=M<=2p implies d<=2p−3, hence D<=d+2. Using m>=2p+1 gives the stronger bound
    3p−6 < sigma <= 3s−2k+4−m <= 3s−2k−2p+3,
    2k <= 3s−5p+8.
The universal bound (3) ensures k+c<p−1 and k<p−2. All smaller blocks have b<p, so m>=2b. Finally
    4k+2c+2−s <= 4k+6−s <=5s−10p+22 <= p−3 <p−2.
Criterion (a) finishes. This proves the theorem.

## 4. Scope and reproducibility

The earlier effective-action and three-layer theorems are used exactly in their stated domains m>D and sigma<=3p−6; the proof also covers m<=D without saturation. Dependencies: Agent22 saturation blob 55ead2b6f126650b4294f5256b75630e474a6006, three-layer blob 1c58991dc0c35c04045556837420a0bbd69320cd, long-tail blob 940f1415e85cfd1c27ed980217e877d215e510a3. External inputs inherited from those manuscripts are the known rank<=4 Eggert cases (McLean, Comm. Algebra 34 (2006), DOI 10.1080/00927870600938415) and Korbelář, 2-Generated nilpotent algebras and Eggert's conjecture, J. Algebra (2010), two generators of the Frobenius image. No fresh external priority audit or Lean verification is claimed.

The endpoint inequalities were independently replayed with exact integer arithmetic for 54,659 prime-defect pairs, p<2000; the displayed symbolic inequalities, not the finite replay, establish the general range. No original verified-problem count increment. Beyond this bound, a possible configuration has one smaller nonstandard block and two independent images from the largest block at m>2p, making the rank-five case a natural next target.
