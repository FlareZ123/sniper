# Exterior common-W paths: reduction to eight extended patterns

Agent135, 2026-12-15. Author-level analytic partial reduction for #6243. Dependencies: A94 fixed-base order, pair comparison and equality paths; A34 peak/one-way/cone geometry; A28 flank exclusion and track reduction; [exterior singleton and unextended exclusion](perimeter-heptagon-exterior-singletons-agent135.md). We do not claim a complete exterior or heptagon solution.

Normalize perimeter 2. Use 0<c<r<t<=tS<s<b<d<L<C=pi+r<D=pi+s<2pi, common W=0, T=(0,b,pi+t), S=(c,d,pi+tS). Set P=(D,0), R=(0,c), K=(c,b), Q=(b,d), Z'=(d,L), Z=(L,C). Reflect for the other exterior placement.

## 1. Outer height obstructions

A b-singleton between S and T has third normal G>D, since A=b and the gap G to A+2pi is <pi, so its unique G-contact is P. If its B-normal lies in (d,L), its B-contact is Z'. On b, the P-height is H>=kq with k=2U^2/(1+U^2), as in A28. The Z'-height is J<=n_t dot(F-Z')<=n_t dot F<2q^2<H^2: the boundary from the T far extouch F to Z' has only normals b,d, both with theta-t<pi/2. This violates the strict stable-singleton height inequality H^2<J. If B lies in (L,C), the same proof excludes contact Z provided L-t<pi/2, because then every intervening normal b,d,L still lies in the same monotone-sine range.

A c-singleton with G>D is impossible without any bound on L-t. Its B-normal lies in (d,C), and B-c<pi; its B-contact V is Z' or Z. The c-height of V is H>=k' p' by projection from the S far extouch F_S along the outer edges d and, if V=Z, L. The projection signs hold because d<=theta<=L<B<c+pi. Here p'=tan((tS-c)/2), U'=cot((d-c)/2), k'=2U'^2/(1+U'^2). The c-height J of P is at most n_tS dot(N_S-P)<2p'^2: along the boundary from P to the S near extouch N_S the normals are 0,c, and 0<=c-theta<tS-theta<pi/2. Also n_tS dot P>=0 because P is in S. Since k'^2>2, J<H^2, again impossible. Thus every c-singleton has G<D and W as its G-contact.

## 2. No additional high-high peak; directed links

Between T and S, the only other nodes are the 0-singleton (contacts Q,W) and the d-singleton (contacts R,W), by the three tracks and disjoint components, just as A28. Between S and the cyclic shift of T, the tracks are A in [c,b], B in [d,pi+t], G in [pi+tS,2pi]. The possible singleton labels are c,b,L,C,D. The possible two-flush sets are cL,cD,bL,bC,LD: C,L are on one track, c,C and b,D violate the gap inequalities, C,D violate the diameter barrier, and 0,d belong to the outgoing/incoming blocks on the other side. Three-flush nodes cannot belong to positive components (the A94 equality-path condition); the only possible triple in these tracks includes c and hence is in S's component, so none occurs.

On c, the angle at B is strictly larger than the angle at G, since this is true at S and the fixed-base sign is invariant. On b, the angle at G is larger than at B. A high-high double must have its obtuse angle at the intersection of its two flush sides. This excludes cD,bC,bL as high-high. LD cannot be high-high, by the one-way theorem applied with T, whose free vertex W is incident to D. A high-high cL would have short arc (c,L) alternating with (0,b). Its free contact is W if G<D, P if G>D. In the first case choose cL in place of S: the remaining label d lies in the flank (b,L), excluded by A28. In the second case P is incident to T's matched label 0, excluded by A34 one-way incidence. G=D would give a triple in the positive path and is impossible. Thus the only high-high nodes in the two positive components are their selected T,S.

For each shared-label link write its sign according to whether the fixed-base D=(1+u^2)(1+v^2) increases or decreases along cyclic order. The first link of a positive path is increasing from its singleton; the last decreases to its singleton. Every + to - transition is a high-high peak, by pair comparison and fixed-base monotonicity (A34). Therefore all links before T in T's path increase, and all links after S in S's path decrease. This conclusion includes repeated links on a single base.

## 3. No bL or cD handoff

For a bL double, let alpha be its angle at b,L, beta at L,G, gamma at G,b, so gamma>alpha from the invariant b sign. To hand off from L to b before T, its incoming L link would increase and end at D_L>4 (pair comparison). On L, as A,G increase the angle at A increases and at G decreases, so an increasing L link requires alpha>beta. Hence alpha>pi/2, contradicting gamma>alpha. For bC the identical argument (C in place of L) excludes handoff from C to b. Thus T's path starts in these tracks with the b-singleton, and any bL/bC are repeated b-link nodes after it. If bL occurs, that singleton has B in (d,L), impossible by Section 1. Consequently bL is absent; the only possible T-extension is the single repeated bC after b-singleton. When bC occurs, b-singleton necessarily has B in (L,C), with contact Z (B in (d,L) is excluded, and B=L would be another flush label). The bC has no other C-use in its component, and indeed no other C-use at all since C is restricted to that double or a singleton and labels cannot belong to different components.

For cD, denote the angles at c,B; B,D; D,c by alpha,beta,gamma; alpha>gamma from the c sign. On D, as A,B increase, the angle at A decreases and the angle at B increases. An outgoing decreasing D-link would require gamma>beta and D_D>4 at its start, hence gamma>pi/2, contradicting alpha>gamma. So cD cannot hand off to D. It is a repeated c-link node. The same proof excludes an outgoing handoff from L to D at LD in S's path: the angle at A,D has tangent tan((s-A)/2)<tan((s-c)/2)<tan((d-c)/2)=1/U'<1, so if it is the larger D-angle, both are acute and D_D<4, impossible at the start of a decreasing link.

If cD occurs and c's path ends in a c-singleton, that singleton lies after cD with G>D, excluded by Section 1. Thus cD is possible only if a later cL hands off from c to L.

## 4. A single-tie lower bound; cL handoff requires contact P

A high-high peak with parameters U,p,q and just its far-base singleton retaining W and touching the near flush line obeys p>1/20. Indeed that one tie gives A6's equation U^2=E(K,q), E(K,q)=K^2(1+q^2)(2K+1-K^2 q^2)/(1+K^2 q^2)^2, and 1<K<U/(U-p). If p<=1/20, U^2>1199/401 by the near high condition. In particular U>79/50 and K<26/25. Since E(K,q)<=K^2(2K+1)<(26/25)^2*(77/25)<4, we get U<2. Then q=(1-Up)/(U+p)>18/41, and the sharper E(K,q)<=K^2(2K+1)/(1+q^2) gives
U^2 < (26/25)^2*(77/25)/(1+(18/41)^2) < 1199/401,
a contradiction. Both rational comparisons are strict by cross multiplication. This bound applies to S, because its d-singleton always retains W and contacts R on c.

Suppose cL hands off to L after S and G<D, so its free contact is W. Write a,v for the half-tangents at c,L and c,G, and z=(1-av)/(a+v) at L,G. The outgoing L link decreases and starts with D_L=(1+a^2)(1+z^2)>4, with z>a by the L-angle order. Hence z>1 and 0<a<1. On c, smooth stationarity for W gives h_c=2a v^2/(1+v^2). The cone bound gives v<tan((s-c)/2)<k'p', so
a > U'/k'^2 * (1+k'^2 p'^2)/(1+p'^2) > 3/4.
Here U'/k'^2=(1+U'^2)^2/(4U'^3) has minimum 4/(3sqrt(3))>3/4, as follows by differentiation, and k'>1. Substituting z into D_L>4 gives
(1-a^2)^2 - 8av - (1-a^2)(a^2+3)v^2 > 0.
Consequently v < (1-a^2)^2/(8a) < 49/1536 < 1/30. It follows that h_c<2v^2<1/450. On the other hand p'>1/20 and U'>79/50 give h_c=2U'p'^2/(1+p'^2)>79/(25*401)>1/450. Contradiction.

Thus a cL handoff requires G>D and contact P (G=D would be triple). Since D must be used at M=9, its occurrence is earlier than cL. All earlier nodes between S and cL still have A=c, and the only possible D-use there is cD. Hence cL handoff forces the sequence cD,cL on S's c-block. D is already used, and LD cannot occur later since D's G-coordinate is earlier. The endpoint on L is therefore a singleton with contacts K,P. The sequence after S begins cD,cL,L.

## 5. Exclusion of repeated cL and residual list

If cL occurs but does not hand off, the path ends in c-singleton. The latter must have G<D (Section 1), hence cL also has G<D; no cD can occur. The cL has an outgoing decreasing c-link, so D_c>4 and its larger c-angle alpha at c,L is obtuse. It is not high-high, so D_L<=4. Comparing the two D factors at their common alpha gives gamma>beta, where gamma at c,G and beta at L,G. In angles this says G>pi+(c+L)/2. Since G<D=pi+s, L<2s-c. Thus
L-t < (s-c)+(s-t) < 3pi/8+pi/12 = 11pi/24 < pi/2.
L cannot have another use (cL is a repeated c-link, its neighbors in the c-block do not use L, and blocks are contiguous). D cannot be in cD, LD or CD or bD, hence must be singleton. If C is singleton too, Section 1 of the exterior-singletons note excludes it. Otherwise C is used in bC, which forces the b-singleton to contact P,Z; but L-t<pi/2 now excludes that singleton by Section 1 of this note. Therefore repeated cL is impossible.

Exactly five nodes are between S and the cyclic shift of T (M=9 and the two other matched singletons plus the peaks account for four). If S extends, the preceding arguments force cD,cL,L, leaving two nodes for T and C. They are either C,b or b,bC. If S does not extend, it ends with c-singleton. The unextended T case has already been excluded in the exterior-singletons note. If T extends it ends the interval with b,bC, leaving two unmatched-only nodes covering L,D. The only sets are L,D,LD, each unique; the two can be L and D in either order, L and LD in either order, or D and LD in either order. Thus the **eight necessary ordered patterns** remaining are:

    cD, cL, L, C, b
    cD, cL, L, b, bC
    c, L, D, b, bC
    c, D, L, b, bC
    c, L, LD, b, bC
    c, LD, L, b, bC
    c, D, LD, b, bC
    c, LD, D, b, bC

These are necessary combinatorial patterns only; no assertion that any is geometrically feasible. Further exact inequalities are needed. The unextended case is conditionally excluded by the existing A6 interval certificate, not a new independent replay. The distinct-W and central C+L+D cases remain open. No original count change.
