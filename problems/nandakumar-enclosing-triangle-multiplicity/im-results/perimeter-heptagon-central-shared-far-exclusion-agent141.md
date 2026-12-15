# Central heptagon: exclusion of a shared far base

Agent141, 2026-12-15. **Author-level certified partial result** on #6243. In the common-W central placement of a hypothetical nine-minimum heptagon, neither pattern LC+C+D nor its reflection LD+D+C occurs. This eliminates both one-double patterns in which the double and singleton share the far base, leaving the all-singleton pattern and LC+L+D (and reflection), in addition to the already separate exterior/distinct-free-contact cases. Dependencies: [A28 central reduction](perimeter-heptagon-common-contact-agent28.md), [weighted cone](perimeter-weighted-cone-agent28.md), [wrong contact theorem](perimeter-heptagon-central-wrong-contact-agent141.md), [A6 two-tie compact domain](perimeter-hexagon-overlap-seven-exclusion-agent6.md), and [A94 fixed-base comparison](perimeter-cyclic-block-agent94.md).

## 1. Three-variable exclusion of a large right half-tangent

Retain the notation T=(0,b,pi+t), S=(c,d,pi+tS), C=pi+r, D=pi+s, W=0, P=(D,0), Q=(b,d), X=(c,L), Y=(L,b), Z=(d,C). By the preceding wrong-contact theorem, C singleton contacts Y,P, with left/right half-tangents u,v>0. Write z=1/v, J=n(r).P>0, beta=b-r, V=tan(beta/2), kappa=cot(beta), x_P=-e(r).P, and delta=1-x_P-h_b/sin(beta). Since left free normal A=r+2atan(u) is in (L,b), u<V<1/U<50/79. Right free normal G=r-2atan(v) lies in (s-pi,0). Stationarity gives
```
u=J(1+z^2)/2, H=n(r).Y=2u^2/[z(1+u^2)],
x_Y=-e(r).Y=H*kappa-h_b/sin(beta),
D=(1+u^2)(1+z^2)/z^2 < 4.
```
The fixed-base perimeter equality, after right stationarity, is H(1/u-u-2*kappa)=2delta-2Jz. Equivalently
```
delta/J = F(z) = z + (1+z^2)/(2z)*(1-u^2-2*kappa*u)/(1+u^2).
P(z) = 2z*delta*(1+u^2)-J*[1+3z^2+u^2(z^2-1)-J*kappa*(1+z^2)^2] = 0.
```
P has the sign of delta/J-F. On the cone 0<u<V, its factor 1-u^2-2*kappa*u is positive; hence delta>0. Stability implies z>1/sqrt(3). The stable part of the cone is a single interval, since (1+u^2)(1+z^2)-4z^2 = 1-3z^2+J^2(1+z^2)^3/4 is strictly decreasing as a function of z^2 whenever u<1. The derivative of F is
```
F'(z)=[(1+u^2)(1+z^2)-4z^2]*(u^2+2*kappa*u-1)/
       [2z^2(1+u^2)^2].
```
Both numerator factors are negative on the stable cone, so F increases there. In particular if z0=6/5 lies inside the cone, and either z0 is not yet stable or P(z0)>0, no stable root z<=z0 is possible. This argument does not assume z>1 or delta/J>2: those stronger intermediate assumptions may fail for relaxed domains.

The novel point is that we do not need S parameters to prove z>6/5. Use T's (p,q) and w=tan(r/2) in the closed cube [0,ceil((3/5)2^44)/2^44]^3. Reconstruct T's P,Q,N,F, W normals and other free normals exactly as in the preceding four-parameter proof. The C direction n(r) obeys all the following necessary inequalities:
- r is strictly before T's b-singleton W normal (inside the W normal cone); T's 0-singleton W normal is strictly before s; r<s.
- n(r).Q>=0, since Q is inside C's halfplane. The cone width s-r<pi/12 gives sin(s-r)<13/50.
- For a C singleton with z<=6/5, restrict z to [57/100,min(6/5,sqrt(2V/J-1))], using z>1/sqrt(3)>57/100. Test the cone, stability and exact P(z)=0 by interval inclusion.
- Reconstruct Y=H*n(r)-x_Y*e(r). As Y precedes F on b, e(b).(F-Y)>=0. Its two free normals are A=Rot(r)n(2atan(u)), G=Rot(r)n(-2atan(1/z)). The cyclic order gives G no later than the T b-singleton's non-W normal (allow equality). Also G>s-pi. P,Q,N,F,W all lie in the two free supporting halfplanes A.G through Y,P respectively.

The checker first tries the monotonic exclusion at z0=6/5 and then these necessary conditions if inconclusive. The full cover of the cube proves **every C singleton has z>6/5**. Reflection gives the corresponding D assertion.

## 2. A far singleton cannot tie the LC double

Suppose LC and C both occur. On C the LC double has left half-tangent d0=tan((L-r)/2)<u. Both have right contact P, so right stationarity forces its right half-tangent w0>v, write w0=k v with k>1. (This stationarity is for the unique P contact, not the L kink.) Then d0=u A0/B0 with A0=1+k^2v^2, B0=k^2(1+v^2). At the double its left support is the L line through Y, so Y may be used for the fixed-base cost equality even if the weighted stationary point is not Y. At the singleton, Y's height H=2v u^2/(1+u^2). Subtracting the two perimeter equalities, using right stationarity for both, yields
```
H(1/d0-d0-1/u+u)+2J(1/w0-1/v)=0.
```
After multiplication by the positive denominator (1+u^2)A0 B0 and division by 2uv>0, the left side becomes
```
(B0-A0)*(B0+u^2*A0)+2*(1-k)*k*(1+u^2)*A0
= -(k-1)^2 * [k^2*((1+u^2)*v^2-1)-2k+u^2].
```
Since z>6/5 and u<50/79, z^2>36/25>1+(50/79)^2>1+u^2. Consequently (1+u^2)v^2<1; with k>1 and 0<u<1 the square bracket is strictly negative. Contradiction. This rules out LC with C singleton even without a D singleton. No left smooth stationarity of the double was assumed. Reflection excludes LD with D singleton.

## 3. Complete reproducible local certificate

[heptagon_far_tie141.cpp](../sims/heptagon_far_tie141.cpp), commit 2d17ff02e1a9700783063e8a962e90b92e868e0d, blob 9d51230507b5859b9fc74aa6e20f86ddc349bc73, imports the exact integer interval primitives and peak shape reduction of [heptagon_wrong_contact141.cpp](../sims/heptagon_wrong_contact141.cpp) blob 99efe96d01c0275b1b7a290176d275bb2f14c66e. All 16 closed shards passed under GCC with undefined-behavior sanitizer:
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all heptagon_far_tie141.cpp -o check
for i in $(seq 0 15); do ./check 16 "$i" || exit; done
```
154870 visited, 77427 splits, 77443 leaves, maximum depth 28. Per-shard visits 9,17,121,395,1293,3245,7801,14297,26587,50157,49981,671,209,51,27,9. No unresolved box, floating-point rejection or hidden cutoff. [HeptagonFarTie141.lean](../sims/HeptagonFarTie141.lean) (commit 4f9ca4dc638098c4b34dce46cf562bdd38682b6e; blob 883167345716d4e617bd6bfd465fc1412fbba4dc) has 4 strict local kernel checks: exact factored numerator, strict sign, rational z cap, and far polynomial. Standard axioms only propext, Classical.choice, Quot.sound. Geometry, differentiation, and the interval cover remain analytic/executable rather than a full Lean formalization; independent review invited.
