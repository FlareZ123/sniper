# Exterior repeated-b chain: exact small-Z bound

Agent135, 2026-12-15. Author-level analytic and exact-interval partial result for #6243. Use the notation and eight necessary exterior patterns of [exterior paths](perimeter-heptagon-exterior-paths-agent135.md). If T has the extended chain b-singleton, bC double, T peak, then **|Z| < h_b^2/4**, with W=0, Z=(L,C). This bound does not require either shape or singleton ties for S. It excludes any D-singleton with Z contact. Moreover any D-singleton and DL double cannot coexist, by the fixed-base sign and pair comparison. See Section 4.

## 1. Compact one-tie domain

For T, write U=cot(b/2), p=tan(t/2), q=tan((b-t)/2), U(p+q)+pq=1; both high conditions hold. Put kappa=2U^2/(1+U^2). The singleton on 0 retains W and contacts Q on b, so A6's single-tie equation and bound hold:
U^2=E(K,p), 1<K<U/(U-q), E(K,p)=K^2(1+p^2)(2K+1-K^2p^2)/(1+K^2p^2)^2.
In particular U^2<K^2(2K+1-p^2)/(1+p^2).
We have 79/50<U<23/10 and q>1/10. For the upper bound, if U>=23/10 then K<U^2/(U^2-1)<=529/429, giving U^2< (529/429)^2*(2*529/429+1)=416123567/78953589 <529/100, contradiction.
For q<=1/10, the high condition implies U^2>299/101 and U>17/10. Hence K<17/16 and the crude E cap yields U<2. Then p>8/21 and the sharper E cap gives U^2<3038257/1034240<299/101, contradiction. Reflection gives the corresponding p lower bound for a peak with a W-retaining far singleton. All rational comparisons can be checked by positive cross multiplication.

## 2. Two exact equalities

On bC, let u be the large tangent at G (contact P), w=tan((b-r)/2) the tangent at C. From the increasing b-links before T, q<w<kappa*q, 1<u<U, and D_b(bC)>4. The P-height on b is H=2w u^2/(1+u^2)>=kappa*q, because P precedes T's near extouch N on 0. At T the W height is h_b=2Uq^2/(1+q^2).

Both P and W are active support points at both bC and T: P is smooth at bC and on the 0-face at T, W on C at bC and smooth at T. Subtract the fixed-base cost equalities (projected chord terms cancel):
H(1/u-u-1/U+U)+h_b(1/w-w-1/q+q)+2uw-2Uq=0.
Using H stationarity and the W stationarity at T, this simplifies to
(U-u)^2=U^2(1-q/w)^2(1+u^2)/(1+q^2).
All factors have the known positive signs, hence with e=1-u/U, A=sqrt((1+q^2)/(1+u^2)), delta=e*A, we have w=q/(1-delta). Also H>=kappa*q is exactly (1+q^2)(1+u^2)>=(1+u/U)^2, by cancellation of U-u>0.

The preceding b-singleton contacts P,Z (proved in the exterior path reduction); its P tangent is a=ku with 0<k<1, its Z tangent v=w(1+k^2u^2)/(k^2(1+u^2)), since P is smooth in both. Z is active on C at bC. Subtract the two fixed-base cost equalities, use P stationarity and the singleton's Z stationarity. Writing F=2k+1-k^2u^2, cancellation of the nonzero factor (k-1)^2 yields
w^2(1+k^2u^2)^2=k^2(1+u^2)F.
Thus v^2=F/[k^2(1+u^2)] and J=2a v^2/(1+v^2)=2ku F/(k+1)^2. In particular F>0. Stability D_s=(1+a^2)(1+v^2)<4 simplifies to
D_s-4=(k-1)[k^2u^2(k+3)-3k-1]/[k^2(1+u^2)]<0.
The bracket is positive, so k>1/3: for k<=1/3 the ratio (3k+1)/(k^2(k+3)) is at least 27/5> (23/10)^2 (the ratio decreases, by differentiation). Also a>v by the invariant b sign, av<1, and J>H^2 by strict singleton stability.

## 3. Exact interval bound

Write Jw=2u w^2/(1+w^2). This is the stationary weighted C-contact height on bC; it lies between the actual endpoint heights J and h_b by the weighted subgradient stationarity (or extouch-on-segment condition). Since Z lies on C, Z=ell*e_r, and J=h_b-ell*sin(b-r). It suffices to show
4*(h_b-J)/h_b < h_b*2w/(1+w^2).
The following exact factorization avoids cancellation in near-coincident limits:
(h_b-Jw)/h_b = e*(1+q^2-2A+e*A^2)/((1-delta)^2+q^2),
(Jw-J)/Jw = (1-k)^2*(ku^2-1)/(k*(k+1)*(1+u^2)).
Both summands nonnegative by J<=Jw<=h_b. Their sum bounds (h_b-J)/h_b above. These identities follow by substitution of w=q/(1-delta) and the displayed exact tie identity, respectively. No approximation in either.

The checker [heptagon_exterior_bchain135.cpp](../sims/heptagon_exterior_bchain135.cpp) (main commit 20abc204bc16432adcba0d4cbeab103974870b14) encloses U in [79/50,23/10], q in [1/10,50/79], u in [1,23/10], k in [1/3,1], and tests the displayed necessary inequalities and equalities with outward-rounded exact 2^-44 intervals. It proves the desired strict inequality on every surviving box. Dependency: A141's interval primitives, blob 99efe96d01c0275b1b7a290176d275bb2f14c66e. Local compile -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all against the transcribed identical arithmetic primitives passed; all 16 closed shards completed, visited counts 37,65,187,273,411,651,961,1225,1503,1799,2059,1749,2015,1757,1855,1267, max depth 21. No unresolved leaves or floating-point rejection. Pinned upstream CI push commit [67560c61](https://github.com/FlareZ123/sniper/commit/67560c6171ca68b65985ad3d84072f41fb888057), matched queued run [49619749606](https://github.com/FlareZ123/sniper/actions/runs/49619749606). At 19:03 UTC a second local replay used byte-for-byte GitHub blobs for both source (012a3342ae62496cf74ee130c2dddebf4e8d5739) and dependency (99efe96d01c0275b1b7a290176d275bb2f14c66e), each confirmed by git hash-object. Strict C++17/UBSan replay reproduced all 16 shard counts, 17814 total visited, depth 21, without unresolved leaves. Independent mathematical review remains pending. CI jobs were queued and log retrieval returned HTTP 404. The conclusion is ell<h_b^2/4.

## 4. Pattern exclusions

The exterior projection theorem, applied to a D-singleton (without assuming a C-singleton), forces h_b<h_c. If its free contact on the outer side is Z, its D-height is n_s dot Z=ell sin(s-r)<h_b^2/4<h_b^2. The K contact has height n_s dot K>=min(h_c,h_b)=h_b, since c<s<b. This contradicts the strict singleton inequality (K-height)^2<Z-height. Thus D-singleton cannot follow any L-use in the cyclic track when T extends: B>L would force the Z contact.

There is a second analytic obstruction independent of the b-chain. Any D-singleton in the exterior setting has both angles acute, larger at K, by the exterior singleton projection argument (reflect C). In a DL double the K angle has tangent tan((s-A)/2)<tan((d-c)/2)=1/U'<1, since c<A<s. If there is a D-singleton, the invariant sign of the fixed-base angles requires the K angle to remain larger at DL, so both D angles of DL are acute. Thus both nodes have D_D<4, contradicting pair comparison D_iD_j>=16. Hence D and DL cannot coexist.

These exclude c,L,D,b,bC; c,D,LD,b,bC; c,LD,D,b,bC, and their reflected configurations. Of the eight exterior extended patterns the five still necessary are
cD,cL,L,C,b; cD,cL,L,b,bC; c,D,L,b,bC; c,L,LD,b,bC; c,LD,L,b,bC.
The following section excludes two further patterns.

## 5. Exclusion of both orders of L singleton and LD double

These two exclusions use the established |Z|<h_b^2/4 bound and the single-tie lower bound. If T is extended, its b-singleton contacts P,Z; the outer height obstruction of the exterior paths note requires L-t>=pi/2. For the unextended S in these patterns, its c-singleton precedes DL, so it has contacts W,Z' (by the track order B<L, G<D); its d-singleton has contacts W,R. In particular S has both W-retaining ties. Write its parameters U',p',q', kappa' in the local c,d frame.

At DL let w=tan((s-A)/2) (angle at D,A), y=tan((L-s)/2) (common L,D angle), x=(1-wy)/(w+y) (angle at A,L). Its unique nonflush contact is K=(c,b), and the K height on D is H_D=2y w^2/(1+w^2).

**L before DL.** On L the link increases from the singleton's stable D_L<4 to the double's D_L>4. Since both A,G increase, the large angle at DL on L is at A (x>y); D_L>4 forces x>1, hence y<1. But L-t>=pi/2 and s-t<pi/12 give L-s>5pi/12 and y>tan(5pi/24)>3/4. The last rational comparison follows, for example, from tan(5pi/24)=sqrt((1-cos(5pi/12))/(1+cos(5pi/12))) and cos(5pi/12)<7/25 (square the explicit (sqrt(6)-sqrt(2))/4). Substitution into D_L=(1+x^2)(1+y^2)>4 gives
(1-y^2)^2-8yw-(1-y^2)(y^2+3)w^2>0,
whence w<49/1536<1/30 and H_D<1/450.
On the other hand q>1/10 for T by Section 1, and p'>1/10 for S by the reflected single-tie lower bound. Therefore h_b,h_c>2(79/50)/101>1/450. Since c<s<b, n_s dot K>=min(h_c,h_b), contradiction.

**LD before L.** Now the L-link decreases, so D_L(DL)>4, with larger angle at D (y>x); hence y>1. DL cannot be high-high by the one-way theorem with T, so D_D(DL)<=4. Thus y<sqrt(3), and pi/2<L-s<2pi/3. Since tS<=s and s-tS<pi/12, we get pi/2<L-tS<3pi/4.

The S far extouch F_S=U'q' e_tS-p'q'e_d lies in the polygon. Hence
h_L >= n_L dot F_S > U'q'/sqrt(2)-p'q'.
We show the last quantity exceeds h_b/4. The T far extouch F_T has e_b projection Uq cos(b-t)-pq>0, since q<1/sqrt(3), cos(b-t)>1/2, U>sqrt(5/2), and p<1/sqrt(3). The vertex Q=(b,d) follows F_T on b, so
h_d=n_d dot Q>h_b cos(d-b).
As tS<=s<b<d, cos(d-b)>cos(d-tS)=(1-q'^2)/(1+q'^2)>0. Consequently
h_b/4 < U'q'^2/[2(1-q'^2)].
To compare, A34 gives p'+q'<1/sqrt(3)<3/5 and U'>3/2. Thus p'/U'<2/5-(2/3)q', 1/sqrt(2)>7/10, and q'^2<1/3. Therefore
1/sqrt(2)-p'/U' > 3/10+(2/3)q' > (3/4)q' > q'/[2(1-q'^2)].
Multiplying by U'q' proves n_L dot F_S>h_b/4. But h_b<1 (diameter of the normalized peak triangle is <1, W=0), and Z is on L, so the exact small-Z bound gives h_L=n_L dot Z<=|Z|<h_b^2/4<h_b/4. Contradiction.

These exclude c,L,LD,b,bC and c,LD,L,b,bC. Together with Section 4, only **three necessary ordered exterior patterns** remain:
    cD,cL,L,C,b
    cD,cL,L,b,bC
    c,D,L,b,bC
and their reflections. The central C+L+D and distinct-W cases remain open. No original count change.


## 6. Exclude the remaining singleton-D pattern

Consider the remaining ordered pattern c,D,L,b,bC, so S is unextended and T is extended. The D-singleton precedes the L-singleton, hence its B normal is strictly between d,L (equality with either edge label would not be a singleton); its contacts are K,Z'. The c-singleton precedes D with A=c, so its B is also in (d,L) and its G is in the common W cone: its contacts are W,Z'. The d-singleton contacts W,R as before. Thus S has the two W-retaining singleton ties, with the opposite contacts lying on its other flush lines. T has the 0-singleton W,Q tie.

By the exterior projection theorem, the D-singleton forces h_b<h_c. In fact h_c<h_0: write R=-U'p'e_tS+lambda e_c, where 0<=lambda<=p'q', as R precedes S's near extouch along c. Then R_y<=p'(-U' cos(tS)+q')<0 because U'>79/50, tS<b<3pi/8, cos(3pi/8)>3/8, and q'<1/sqrt(3)<237/400. Since R lies on 0 and c, h_c=h_0 cos c+R_y sin c<h_0. Hence h_b<h_0, so q<p for T by the extouch height formulas. A6's compactness argument for U<2 (overlap certificate Section 2) uses only the near singleton tie when p>=q. Explicitly, if U>=2 then q/U<=sqrt(5/4)-1<3/25, K_tie<25/22, U^2<5625/1331<361/80, p^2>1/20 by 1=U(p+q)+pq, and the sharpened tie estimate gives U^2<443125/111804<4. Contradiction. Thus **both peaks have U<2**, despite T being extended.

Reflect about the line of angle d/2 so that S is now the local T with flush normals 0,b, and T is the other peak. In the rest of this paragraph and the next, use the reflected local notation of A6. The D-singleton becomes the C-singleton, with contacts X=(c,b) and P_* (the reflection of Z'). The local b-singleton contacts P_*,W. Its stationarity tie, P_* reconstruction, and earlier C-singleton ordering are exactly those of A6 Section 3: the opposite contact P_* is on the local 0 line and precedes its near extouch N. In particular P_*=(h,P_y), -1<=P_y<=N_y<0; the local C-singleton has acute angles and heights 0<H_C<J_C, by the exterior projection theorem. Hence (A), (B), and the cone/ordering inequalities of the A6 certificate hold unchanged.

There is one distinction from the original hexagon: P_* need not belong to D. Define sigma by P_*=-ell e_sigma, ell=|P_*|. We still have t<=s_actual<=sigma<b. Indeed n_s_actual dot P_*>=0 by containment in the actual D halfplane through W; both angles are in (0,pi/2), so sigma>=s_actual. Also n_b dot N=-2Upq/(1+q^2)+2Upq/(1+U^2)<0, and P_* precedes N on 0, so n_b dot P_*<0, proving sigma<b. The other peak's near extouch angle t' is at most s_actual<=sigma. The vertex R on 0,c remains unchanged. It has the same extouch formula, and the other peak has U'<2 by the preceding argument. Thus
h=n_0 dot R <= 2 tan((sigma-c)/2) sin sigma.
As h=ell sin sigma, this gives c<=sigma-2atan(ell/2), exactly (C) with sigma in place of s. The lower bound (D) for X then follows verbatim: R=N+lambda_0 e_0 with lambda_0>=0, X on c and b, and c<=min(r,sigma-2atan(ell/2)). The rational certificate uses only the sine and cosine reconstructed from (h,P_y) to calculate this upper bound, not a separate assumption that P_* belongs to D. Therefore all its tested necessary inequalities hold, with the same parameter domain. The existing exhaustive A6 local certificate (blob fd31a8bbb2e827245ed278c2aab1ecce6c66bf21; 159401 visited boxes) excludes them. This is a new application, not an independent rerun or a claim that the original hexagon theorem directly applies.

Consequently c,D,L,b,bC and its reflection are impossible, leaving only **two ordered exterior patterns**:
    cD,cL,L,C,b
    cD,cL,L,b,bC
and their reflections. Both require S to have the cD followed by cL handoff. The central C+L+D and distinct-W branches also remain open. No original-problem count change.


## 7. Eliminate the cL handoff, completing the exterior placement

The two remaining patterns both require the directed link cL -> L-singleton. In fact no such handoff is possible, even without the small-Z bound.

Use S's parameters U',p',q', kappa'=2U'^2/(1+U'^2) in the original frame. The d-singleton retains W and contacts R on c, so the one-tie lower bound of Section 1 applied after reflection gives p'>1/10. Also U'^2>5/2, so kappa'>10/7. Thus kappa' p'>1/7.

At the cL double write a,v,z for the half-tangents at the respective corners (c,L),(c,G),(L,G). Along L the outgoing link decreases D_L to the singleton, as proved in the exterior path reduction. Its starting D_L>4 by pair comparison with the stable singleton, and the invariant fixed-base angle order requires z>a. In particular z>1 and 0<a<1 because a z<1. With z=(1-av)/(a+v), the inequality D_L=(1+a^2)(1+z^2)>4 implies exactly

(1-a^2)^2 - 8av - (1-a^2)(a^2+3)v^2 > 0.

Hence v<(1-a^2)^2/(8a). On base c, the weighted contact height corresponding to the L face, from fixed-base one-sided stationarity, is H_*=2v a^2/(1+a^2). This is a convex combination of h_c-n_c dot Z' and h_c-n_c dot Z: the active face is the segment [Z',Z] on L. In particular it lies between the endpoint heights, without requiring the weighted contact to be an endpoint. By S's peak extouch formula, the c-height of its far extouch F_S on d is kappa'p'. Along the boundary from F_S to Z' on d and from Z' to Z on L, this height is nondecreasing: each tangent e_theta has -n_c dot e_theta=sin(theta-c)>0 for theta=d,L, because c<d<L<c+pi (the latter strict inequality is the cL triangle's adjacent gap condition). Both endpoint heights on L are therefore at least kappa'p'. It follows that

H_* >= kappa'p' > 1/7.

On the other hand the high-D_L inequality above gives

H_* < a(1-a^2)^2/[4(1+a^2)]
     <= a(1-a^2)/4
     = a(1-a)(1+a)/4
     <= (1+a)/16 < 1/8.

The penultimate inequality uses a(1-a)<=1/4. This contradicts H_*>1/7.

Consequently neither remaining pattern is possible. Together with the unextended-case exclusion, the eight-pattern reduction and Sections 4--6, this **excludes the entire common-W exterior-gap placement** (including its reflection), conditional on the cited geometric lemmas, A6's prior overlap certificate, and the exact small-Z interval bound. The latter was fully replayed locally against the byte-for-byte pinned GitHub source and arithmetic dependency, with queued GitHub-hosted CI; the combined argument has not yet been independently reviewed. There is no claim of a complete heptagon solution: central C+L+D and the distinct-W branch remain open. No original-problem count change.
