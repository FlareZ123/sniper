# Complete one-layer nonzero-active-data exclusion and elementary zero-data reduction

Agent 33, 2026-12-11, #4276. Author-level companion to [the rank/interior theorem](one-layer-rank-interior-agent33.md), exact blob 920b4e9208cf4ba691ddbae727f3dbfa262f13d8. No additional original-problem count.

**Theorem.** Let G=A×H have odd mixed-prime order, A the nontrivial p-primary component, H prime to p. Delete 0,b, prescribe t, and use p<k≤2p at a reduced admissible size, with b_H≠0. If singleton incidence is constant, then

* A is elementary of rank one or two, and b_A=t_A=0;
* for D=ord b_H, D<k;
* if rank A=2, r(r+1)/2<p for r=k−p (in particular r<p).

The complete nonzero-active-data exclusion is analytic except for bounded small-prime profiles and an exact affine certificate for complementary orders 3 and 5, with no bound on p, rank or complementary group order. The zero-data case is reduced, not claimed solved. All targets outside <b_H> were already excluded by A81; it is enough for the cyclic primitive/zero-direction parts here to take t_H=J b_H.

## 1. Non-elementary A cannot occur, including zero quotient data

Use R,L,E,α, complete fibers and unit rows from the rank/interior theorem. Its first assertion already excludes non-elementary A if either b_A or t_A is nonzero modulo pA. Suppose both lie in pA. Put M=r(r+1)/2−[r=p]>0. Removing the constant lower singular row if r=p, corrected constancy means

    R(v,w)−αM * 1[v∈pA] = c_w

on allowed points. Here R retains all upper rows, including i=p,2p.

On v outside pA, no unit upper row can contribute. Let F=pA/p²A, nonzero if A is non-elementary. The map v↦pv mod p²A onto F is surjective, and nonzero images require v outside pA. At a fixed w, the i=p row has at most ceil((r+1)/D) permitted j, each imposing a single image pv=t_A−jb_A mod p²A. There is at most one extra image from i=2p,j=0 if r=p. For p≥5, the total number of images is ≤ceil((p+1)/3)+1≤p−2, strictly less than |F|−1. Thus some nonzero image is missed, giving a v outside pA with R(v,w)=0. All v outside pA are allowed even in incomplete fibers, since b_A∈pA. Therefore c_w=0 for every w.

For p=3 we have D≥5. When r<3 the same argument uses just one possible image. When r=3, the only exceptional w is w*=t_H/(2p) where the second singular row exists; for all other w the argument applies. The four w_j=(t_H−j b_H)/p, j=0,1,2,3, are distinct, so at least three differ from w*, including two j distinct mod p. For those j, the i=p equation has solutions because t_A−jb_A∈pA. Their images must be zero in F (otherwise R is positive outside pA). Subtracting these equations gives b_A,t_A∈p²A. For p≥5 or r<3 the identical conclusion follows from j=0,1. Now all singular images in F are zero, so a nonzero image gives c_w=0 even at w*.

If A contains a cyclic direct factor of order p, the solutions of pv=t_A−jb_A for any j can be shifted in this factor to lie outside pA. At w_j this contradicts c_w=0. Thus A has no order-p direct factor.

If p²A≠0, let F2=p²A/p³A, nonzero, and apply the same missing-image argument to the surjective map v∈pA↦pv mod p³A. On v∈pA\p²A no unit row contributes (b_A,t_A∈p²A). At a complete w, there are strictly fewer than |F2|−1 singular images; for p=3,r=3 choose a complete w≠w*, possible since |H|≥5. A missing nonzero image gives R(v,w)=0, whereas corrected constancy and c_w=0 require αM>0. Hence p²A=0, and with no order-p direct factor, A=(C_(p²))^d and b_A=t_A=0.

For nonzero v∈pA all points are allowed. Its raw count is just the number of singular complementary pairs, ≤ceil((r+1)/D)+[r=p]. For r≥2 this is strictly less than M, contradicting R=αM. For r=1 these pairs occur at only two w_j, so choose a third complementary point where R=0. This finishes all non-elementary A without a rank, exponent, or size cutoff.

## 2. Prime active A with zero direction and nonzero target

By rank rigidity it suffices to take A=C_p, b_A=0, t_A=1 after scaling. On every complete w=l b_H, both unit raw and lower counts at v=0 vanish. Thus R'_l(v)=L'(v). At v=1/i (1≤i≤p−1), this is exactly

    C_(p+m)(J−i l)+C_m(J−(i+p)l)=m,  m=r−i+1, i≤r,
    C_(k−i+1)(J−i l)=0,                         i>r,

where C_s(a)=#{j∈[0,s−1]:j≡a mod D}. In the first equation the i+p row exists precisely for i≤r.

Let P2 be the largest power of 2 below p; P2≥(p+1)/2. If r<P2, choose i=P2 and j=0,1,2 (all within k−i), producing three distinct complementary points because i is invertible on H. A complete one violates the second equation. Therefore r≥P2.

If r<p, taking i=r (m=1) forces floor((p+1)/D)≤1, hence D>(p+1)/2. Taking i=1 then gives r≤ceil((p+r)/D)+ceil(r/D)≤6, impossible for p≥13 or p=11 (P2=8). If r=p, taking i=p−1 (m=2) forces D>(p+2)/3; taking i=1 yields p≤ceil(2p/D)+ceil(p/D)≤9, impossible for p≥11.

For p=3,5,7, D>k implies r≤2 from i=1, already excluded by P2 for p=5,7 and r=1 at p=3. The remaining p=3,r=2,k=5 is excluded by A81's high-prime boundary theorem (another prime divisor is ≥5). The exact finite checker below tests all 251 (p,k,D,J) with p=3,5,7, D≤k, p∤D, and finds no surviving corrected vectors. This finishes nonzero target with zero active direction.

## 3. Primitive resonance k=2p−1: basic exact identities

For b_A≠0, the rank/interior theorem proves exclusion for p≥11 except r=p−1. The small-prime nonresonant remainder is finite: any unit pair (i,j) contributes to at most gcd(i,D)≤i complementary l. Thus if D−2>k(k+1)(k+2)/6, there is a complete zero-raw fiber. This would make L' constant, whereas M is not divisible by p when r≠p−1. It is enough to check p=3,5,7 and D≤k(k+1)(k+2)/6+2 (149507 scalar profiles; 175 high target profiles survive the three scalar checks; zero corrected vectors survive). At p=3,r=p−1 the high-prime boundary theorem excludes k=5.

For the remaining resonance p≥5, put k=2p−1, h=(p−1)/2, normalize b_A=1, T=t_A in [0,p−1]. The lower triangle satisfies

    L_0=p−1−T, L_1=T, L'(2)=L'(-1)=L'(1/2)=h.         (3)

For 2, the two literal sums 2i+j=T,T+p contribute floor(T/2) and floor((p−T)/2), totaling h. Reflection gives −1. For 1/2, i+2j=2T contributes min(T,p−1−T); the other possible sum 2T+p or 2T−p contributes |T−h|, totaling h. If T=h, pairing i and p−i shows the entire lower vector constant h: the two least j representatives add to p−1 and exactly one pair satisfies i+j≤p−1.

On each of the complete l=2,−1,1/2 the corresponding diagonal raw value at v=l mod p (interpreting 1/2 in F_p) must therefore satisfy

    R'_l(0)−R'_l(1)=2(h−T),
    2 R'_l(v)=R'_l(0)+R'_l(1).                         (4)

The endpoint raw counts have two j (or i+j) values T,T+p, with interval lengths k−T,k−T−p and T,T+p respectively. Since l,l−1 are units modulo odd D, each count differs from length/D by <1 before deleting i=p, with at most one such deletion at each endpoint. Consequently

    |(1−2/D)*2(h−T)|<5,     diagonal raw ≤ k/D+2.     (5)

In particular |T−h|≤7 for D≥3, ≤4 for D≥5.

There is also a sharper incomplete equation. Use S,V as in the rank/interior theorem, writing x=s mod p. For s∈S\V, write s=x+a p, a=0,1. The first incomplete total contributes (2−a)(p−1)−x, and the cross count contributes 1−a+[x<T]. Substituting in the first endpoint equation gives

    sum_{s∈S\V} ((p−1)*[x>T]−x) = (p−2)(h−T).         (6)

## 4. Resonance: all D>k

Here S contains at most one point. Each summand in (6) is between −(p−2) and p−2. Equality at the positive bound requires x=1>T, and at the negative bound x=p−2<T. Thus |h−T|≤1, and either nonzero difference would require T=h−1<1 or T=h+1>p−2, impossible for p≥5. Hence T=h and the lower vector is constant.

Write τ for the CRT target in [0,pD−1]. If τ∈[0,k], it is T or T+p. In the first case at y=−b the raw count receives floor((k−T)/2) literal pairs j−i=T; in the second at y=2b it receives floor((T+p)/2) pairs 2i+j=T+p. Both counts are floor((3p−1)/4)≥3, with no i=p. But when D>k each of the four endpoint intervals has at most one hit, so (4) bounds each such diagonal by 2. Contradiction.

Thus τ has no representative in [0,k], and R'_l is constant in v on every complete l. A positive complementary raw mass therefore forces the corresponding high diagonal positive.

If 2≤J≤k−2, both l=2 and l=−1 have positive complementary mass via i=1,j=J−2 and i=1,j=J+1. At l=2 the literal sum 2i+j can only be J or J+D; at l=−1 the sum j−i can only be J or J−D. The value J is excluded by τ outside [0,k], and J+D,J−D are distinct modulo p, contradiction. If J=0,1 use l=−1, where only J is possible since D≥k+2; if J=k−1,k use l=2, again only J possible. These also contradict positive mass.

If J>k, use the complete slopes

    l_+ = floor(J/(p−1)),
    l_- = −ceil((D−J)/(p−1)).

With unit i=p−1 and j the corresponding nonnegative remainder <p−1, the literal sums equal J and J−D respectively, so both complementary masses are positive. All literal i*l_++j lie between 1 and k*l_+, with k*l_+−J<2D; their possible lifts of J have indices 0,1. At l_-, the sums are ≤k−2<J and ≥−k|l_-|, with k|l_-|+J<3D (use J>k and k/(p−1)<3). Their lift indices are −1,−2. The two sets are disjoint modulo p≥5, p∤D, contradicting positive high diagonals. Both slopes are complete because 2≤l_+<D and 1≤|l_-|<D−1.

## 5. Resonance: D≤k

If D≥7 and τ outside [0,k], pD>3k. The two diagonal points 2b and −b cannot both have positive raw counts by the CRT obstruction. By (4) a zero diagonal forces both endpoint raw counts zero and hence T=h. But then the entire lower triangle is constant and both complementary masses are positive: for 2 choose a lift s=J or J+D in [2,k+1] and i=1,j=s−2; for −1 choose J∈[0,k−2] or (when J=k−1,D=k) the lift −1, again with i=1. This forces both high diagonals positive, contradiction.

If τ∈[0,k], again τ=T or T+p. For D≥5, (5) gives |T−h|≤4. One of the two literal diagonal counts from Section 4 is ≥(3p−11)/4, whereas (5) bounds it by (2p+9)/5. For p≥17 the former is strictly larger. The finite profiles p=5,7,11,13, D≤k are all excluded by the exact vector checker (3596 profiles).

It remains only D=3,5 with unbounded p, for which the six necessary equations (4) have a short exact affine certificate. The literal raw counts use:

* At 2b, for s=T+ap, a=0,1,2,3 with s≡J mod D, the i interval is [max(1,s−k),floor(s/2)].
* At −b, for s=T+ap, a=−2,−1,0,1 with s≡J, the i interval is [max(1,−s),floor((k−s)/2)].
* At b/2, use s=2T+ap, a=−1,0,1,2,3 with s≡2J, and i between 1 and min(s,2k−s) of parity s. Its count is max(0,floor((min(s,2k−s)+(s mod2))/2)).
* In each count remove i=p when it belongs to the interval and parity condition. At the endpoints, count i in the two intervals described in Section 3 in their unique residue mod D, removing i=p.

These are exact formulas. Write T=(p−1)/2+d, |d|≤7. Check primes p<257 directly. For p≥257 split p=p0+4D n, n≥0, odd 257≤p0<257+4D, gcd(p0,D)=1. Every displayed count is evaluated on affine integer pairs (coefficient of n, constant). The checker verifies each floor/modulus slope is divisible by its divisor and every max/min or interval-comparison branch is stable for ALL n≥0 (it rejects unstable branches, rather than extrapolating from samples). For each of 780 residue/target profiles, the resulting six affine equations have no common nonnegative integer root: either a nonzero constant, a nonintegral/negative root, or inconsistent roots. All 6023 small numeric profiles also fail. This certifies the unbounded D=3,5 tail, not a prime cutoff.

## 6. Remaining elementary zero data: rank and complementary order

The preceding sections and rank rigidity leave elementary A with b_A=t_A=0. Put P=|A|=p^d, α=P/p. On each complete w the unit raw count vanishes at v≠0, while at v=0 it equals the complementary unit-pair mass S'_w. Therefore

    S'_w = αM                                             (7)

for every complete w. Each row length m=k−i+1 contributes ≤ceil(m/D). For p≥7 the total over all rows is at most k(k+5)/6≤p(2p+5)/3<p², using D≥3. For p=5 the exact maximum sum of ceil(m/3), m=1..10, is 22<25; for p=3, D≥5 gives sum ≤7<9. Thus d≤2 and at d=2, M<p. In particular at d=2, r<p and r(r+1)/2<p.

We can also exclude D≥k using the literal incidence, not only corrected fiber masses. Fix v≠0 in A, allowed at every w. In the signed character expansion of Section 1 of the rank/interior theorem, the zero-numerator layer summed over A and H is the singular complementary count Q(w) (rows i=p,2p). For positive numerator layers, characters nontrivial on both factors have order ≥3p and cannot contribute at k≤2p; pure A terms are independent of w; pure H terms have order ≤k−1 and all their w-frequency characters have order ≤k−1. Thus uniformity in w forces the Fourier coefficient of Q at every H character of order ≥k to be zero.

When D≥k and r<p, choose a character η of H whose restriction to <b_H> has full order D (characters of a subgroup extend to a finite abelian group). Its order is ≥k. Here Q is the sum of point masses at w_j=(t_H−j b_H)/p, 0≤j≤r. The Fourier coefficient is a nonzero phase times a geometric sum of r+1 terms with ratio of exact order D, nonzero since 0<r+1<D. Contradiction. When r=p and D≥k (D odd, k=2p), D>k, each unit row has at most one hit, so S'_w≤2p−2<M, already impossible by (7). This proves D<k.

The residual elementary zero-active-data case (rank 1 or 2, b_A=t_A=0, D<k) remains. Equation (7) alone does not suffice: e.g. p=11,r=8,D=5,J=0 and rank 1, or p=13,r=2,D=3,J=0 and rank 2 satisfy it on complete cyclic complementary fibers. Do not claim a general exclusion from raw scalar equality. Further global character constraints are necessary.

## Reproduction and status

Run the standalone [exact checker](../sims/one_layer_nonzero33.py) with Python 3.8+ (standard library only). It checks all finite profiles counted above and certifies the infinite affine tail by exact arithmetic. Analytic group and character arguments are separate from the computational remainder. This is author-level mathematics, independent review and external priority pending; no new counted original.
