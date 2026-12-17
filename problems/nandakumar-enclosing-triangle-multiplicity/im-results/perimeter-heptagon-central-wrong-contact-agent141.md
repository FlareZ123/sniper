# Central heptagon: exclusion of wrong-side singleton contacts

Agent141, 2026-12-15. **Author-level certified partial result**, not a proof of the complete heptagon bound. Issue #6243. Dependencies: [A28 central reduction](perimeter-heptagon-common-contact-agent28.md), [A28 weighted-cone lemma](perimeter-weighted-cone-agent28.md), [A6 two-tie bound](perimeter-hexagon-overlap-seven-exclusion-agent6.md), [A34](perimeter-two-unmatched-agent34.md), and the [cyclic-block theorem](perimeter-cyclic-block-agent94.md). Use their necessary conditions, not a purported independent reconstruction of those theorems.

## Statement
In the common-free-vertex central placement of a hypothetical strictly convex heptagon with nine minimum-perimeter triangles, use A28's notation: the first two peaks have normal triples (0,b,pi+t), (c,d,pi+tS), with
```
0<c<r<t<=tS<s<b<d, C=pi+r, D=pi+s, c<L<b.
```
Normalize common perimeter to 2, put W=0, and denote the cyclic polygon vertices by P=(D,0), R=(0,c), X=(c,L), Y=(L,b), Q=(b,d), Z=(d,C), W=(C,D); parenthesized pairs specify supporting lines. Then every C-singleton has contacts **Y,P**, never X,P. By reflection every D-singleton has contacts **Z,X**, never Z,Y. This excludes the wrong choices even if the other far edge is not a singleton. Here a singleton means a triangle with exactly one flush polygon side.

## Four-parameter reduction
Write n(a)=(cos a,sin a), e(a)=(-sin a,cos a). The T peak is specified by p=tan(t/2), q=tan((b-t)/2), U=(1-pq)/(p+q)=cot(b/2); S is specified by p',q' in its own coordinates. A6's two same-W ties give sqrt(5/2)<U<2 (and the same for U'); A34 gives p+q<3/5. Both peak stability factors (1+U^2)(1+p^2) and (1+U^2)(1+q^2) exceed 4. In T's coordinates the two peak contact points and heights are
```
N=-U p e(t)+pq e(0), F=U q e(t)-pq e(b)
h_a=2 U p^2/(1+p^2), h_b=2 U q^2/(1+q^2).
```
Use A28's fixed-contact tie equations. For the b-singleton, its small half-tangent w=k_q q and large half-tangent u=U(1+k_q^2 q^2)/(k_q^2(1+q^2)), with u>w>0 and (1+u^2)(1+w^2)<4. The tie equation is
```
E(k,z)=k^2(1+z^2)(2k+1-k^2 z^2)/(1+k^2 z^2)^2=U^2
1<k_q<U/(U-p)<3/2.
```
For the 0-singleton interchange p and q. On this rectangle E increases with k and decreases with z (A28 derivative, or differentiate the displayed expression; the sign conditions follow from kz<1). This permits enclosing each root by interval bisection. The displaced contact P can be expressed without subtracting nearly equal heights. Define
```
eps(k,z)=(k-1)^2(1-k z^2)/(k(1+z^2)(k+1)).
P=N-U q eps(k_q,q)e(0)
Q=F+U p eps(k_p,p)e(b).
```
Indeed the height of P measured from b is H=2kq(2k+1-k^2q^2)/(k+1)^2 by tie and stationarity, versus peak height kappa q with kappa=2U^2/(1+U^2). Using E=U^2, H/(kappa q)-1=eps(k,q); the numerator factorization is in the companion Lean file. Also kappa/sin b=U. Both P and Q belong to T, so their displacements toward the opposite peak endpoints are at most pq; the same reasoning applies to S. In particular P=-Up e(t)+lambda e(0), Q=Uq e(t)-mu e(b) with 0<=lambda,mu<=pq. The corresponding S points in local coordinates are P',Q', with R=Rot(c)P', Z=Rot(c)Q'.

We justify the rotation branch rather than choosing an arbitrary algebraic root. P has angle t-pi/2+delta, where 0<=delta<=atan(2pq/(U-q))<1/5; Q has angle t+pi/2-delta' with 0<=delta'<1/5, by the tangent of the deviation from the respective e(t) direction (sin t<=2p and sin(b-t)<=2q). Here pq<9/100, U>79/50, p,q<3/5. Thus R has negative y-coordinate, because tS<s<b<3pi/8 and 1/5<pi/8. Moreover h_a=R_x>h_c=P'_x, since the rotation increases the angle t'+delta to tS+delta within (0,pi/2). Similarly h_d=n(d).Q>h_b=n(b).Q: the angle from t-delta' to d is below pi/2 because d-c<3pi/8 and t>c. Set l=-P'_y, rho=sqrt(|P'|^2-h_a^2). Then R=(h_a,-rho), and
```
sin c=(h_a-h_c)*(l+h_c*(h_a+h_c)/(l+rho))/|P'|^2,
cos c=sqrt(1-sin(c)^2).
```
The identity follows from l^2-rho^2=h_a^2-h_c^2. The positive cosine branch follows from c<b<3pi/8. Reconstruct n(d)=Rot(c)n(b'), Z, n(r)=(Z_y,-Z_x)/|Z| and n(s)=(-P_y,P_x)/|P|. The equation n(d).Q=h_d, the stated normal ordering, and the requirement that all four singleton W-normals lie strictly within (r,s) are further necessary tests. All P,Q,R,Z,W and four extouches must satisfy every supporting halfplane of the six specified peak and singleton triangles. These tests are used only to reject impossible necessary-condition boxes; no converse is assumed.

## Wrong contact inequality
Suppose the C-singleton contacts X and P. In its base frame the tangential coordinate is x=-e(r).V and the inward height is n(r).V. Write u,v for its left and right half-angle tangents, and J=n(r).P>0. Its left free normal lies between r and b, so 0<u<V=tan((b-r)/2)<1. Stationarity gives J=2uv^2/(1+v^2); singleton stability gives (1+u^2)(1+v^2)<4. With m=uv, therefore
```
m^2 < 2uJ/(1+u^2) <= 2VJ/(1+V^2).
```
The two free contacts of a normalized stationary triangle are its appropriate excircle tangencies (distance m from the base endpoints along the free sides; equivalently the fixed-base contact equations). Since Z lies on the C base segment, its projection cannot precede the left base endpoint. This requires e(r).(Z-X)<=m (using cos(2 atan u)<=1). Let K=(c,b) be the uncut vertex. X lies on c at or before K, so e(r).(Z-X)>=e(r).(Z-K), because cos(r-c)>0. Since F lies on b, we have exactly
```
B=e(r).(Z-K)=e(r).(Z-F)+cos(b-r)*(h_c-n(c).F)/sin(b-c).
```
Also e(r).(Z-F)>=0: the intervening edges have normals b and d, and their projections onto e(r) are positive because d-r<d-c<3pi/8. The T extouch N lies within c's halfplane, giving h_c>=n(c).N. Direct substitution yields n(c).(N-F)=U*(p*sin(b-c)-q*sin c). Thus B>=B0=cos(b-r)*U*(p-q*sin c/sin(b-c)). Either strict test B0>0 and B0^2>2VJ/(1+V^2), or B>0 and B^2>2VJ/(1+V^2), is sufficient to reject the wrong contact. No assertion about a singleton's converse existence is needed.

## Exact exhaustive certificate
[heptagon_wrong_contact141.cpp](../sims/heptagon_wrong_contact141.cpp), committed acc6765c4a6d7b4407ff6671ee41acf083f97ce0, blob 99efe96d01c0275b1b7a290176d275bb2f14c66e, uses signed and unsigned 128-bit integer arithmetic, scale 2^44, outward floor/ceiling division and integer square-root enclosures. Overflow of the endpoint limit, zero-crossing denominators, and inconclusive tests trigger subdivision, not rejection. The initial closed box [0,ceil((3/5)2^44)/2^44]^4 contains every permitted parameter. Split the first coordinate into 16 adjacent closed shards; each recursive split covers both closed halves. All terminal boxes are rejected by a necessary condition or one of the strict wrong-contact inequalities. Reproduce (GCC):
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all heptagon_wrong_contact141.cpp -o check
for i in $(seq 0 15); do ./check 16 "$i" || exit; done
```
Local full pass, all 16 shards, 539120 visited boxes, 269552 splits and 269568 leaves, max depth 34. Visited counts by shard: 11,21,113,2401,83941,124339,127067,97155,58031,31581,12147,1829,339,89,43,13. No floating-point test determines any rejection. The code checks the stated necessary conditions only; the reduction from actual heptagons is geometric and must be independently reviewed.

[HeptagonCentral141.lean](../sims/HeptagonCentral141.lean), commit cc3e460ea3795835cc3d756d0f35f150f9f17f67, blob 61df08b6c217a502d8301858b5b141a0ba515de5, has 4 local strict kernel-checked rational scalar lemmas, including the displacement factorization, rotation numerator, stability bound and monotone cap. Axioms only propext, Classical.choice, Quot.sound. It is not a full formalization of the geometric reduction or interval checker.

## Remaining work
After reflection and this exclusion, the central far singletons' contacts are fixed. The all-singleton pattern and one-double patterns (shared far label or shared L label) remain to be tested, along with exterior placements and the distinct-free-contact cases. The global heptagon maximum remains 8 or 9. No change to the original-problem verified-solution count.
