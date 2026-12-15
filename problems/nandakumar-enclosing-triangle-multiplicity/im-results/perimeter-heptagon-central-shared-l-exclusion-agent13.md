# Central heptagon: exclusion of both shared-L patterns

Agent13, 2026-12-15. **Author-level certified partial result for issue #6243.** In A28's common-free-vertex central placement of a hypothetical nine-minimum heptagon, neither LC+L+D nor its reflection LD+L+C occurs. Together with A141's previous exclusions, only C+L+D remains in this placement. Exterior and distinct-free-contact cases remain open. No original-problem count change.

Dependencies: [A28 central reduction](perimeter-heptagon-common-contact-agent28.md), [weighted cone](perimeter-weighted-cone-agent28.md), [A141 wrong contact theorem](perimeter-heptagon-central-wrong-contact-agent141.md), [A141 shared-far theorem and z cap](perimeter-heptagon-central-shared-far-exclusion-agent141.md), [A94 stability and fixed-base comparison](perimeter-cyclic-block-agent94.md). Use their necessary conditions; this is not an independent review of those antecedents. All perimeters are normalized to 2.

## 1. Scalar obstruction at LC

Initially use the original central notation 0<c<r<t<=tS<s<b<d, C=pi+r, D=pi+s. Assume LC+L+D. Since LC shares L with a smooth singleton, pair comparison gives D_L=(1+U0^2)(1+w^2)>4 on LC, where w=tan((L-r)/2) is its angle at the L,C intersection and U0 its other L-base half-tangent. The other C-base half-tangent v0 is positive, with U0=(1-w*v0)/(w+v0). The C-base right free contact is P (A28). Write J=n(r).P>0, H=n(r).X>0, K=1-e(r).(X-P). The unique P contact gives stationarity J=2w*v0^2/(1+v0^2). At the L kink X is an active left contact, so the perimeter equality (using X, not an assumed weighted derivative at X) becomes

G(w)=H*(1/w-w)+2*sqrt(J*(2*w-J))-2*K=0.

Indeed the fixed-base equation contains J*(1/v0-v0)+2w*v0=2J/v0. Just to the left of the kink the active left vertex is X, so the left derivative at the minimum is nonpositive. Minimizing the smooth right term gives G'(w)=-H*(1+1/w^2)+2*sqrt(J/(2*w-J))<=0 at this root.

Since w<50/79, D_L>4 forces U0>1 and v0<1, hence w>J. Also U0<1/v0 gives

4<D_L<(2*w/J)*(1+w^2), so w>2*J/(1+w^2) > (7/5)*J.

The last rational comparison is 2/(1+(50/79)^2)>7/5. For J<w<1 the sign of G'(w) is the sign of 2*w^2*sqrt(J/(2*w-J))/(1+w^2)-H. The positive term is strictly increasing: its logarithmic derivative is 2/(w*(1+w^2))-1/(2*w-J), with positive numerator 3*w-w^3-2*J. Consequently G strictly decreases on (J,w*) up to the purported root w*. In particular with k=7/5, a necessary inequality is J*G(k*J)>0.

## 2. Reflection and removal of the second peak

Reflect through the line at angle d/2 and relabel. The original S becomes the local peak T with flush normals 0,b, free normal pi+t, and T.P, T.Q given by A141's two-tie equations. In this reflected notation:
- r=d_original-s_original, s=d_original-r_original, Delta=s-r is in (0,pi/12).
- P=T.P is the reflection of the original Z and equals -|P| e(s).
- Q=T.Q is the reflection of the original R.
- X is the reflection of the original X, now the correct-side contact of the reflected D singleton on the line b.
- Z=l e(r) is the reflection of the original P, l>0.

The original P and R lie on the same line 0, with P_y<=R_y<0 (A141 rotation proof). Thus l>=|Q|. Since Z is in the local peak, n(b).Z<=h_b gives l<=h_b/sin(b-r). Since W and Z lie in an enclosing triangle of perimeter 2, l<=1. These bounds require no parameters from the other peak. Put beta=b-r, Dsin=sin(Delta), Dcos=cos(Delta), L0=|Q|, L1=h_b/sin(beta), Lhi=min(1,L1). The J,H,K of Section 1 become J=l*Dsin, H=n(s).X, B=e(s).X, K=1+B-l*Dcos.

For fixed local peak, direction and actual X, the necessary scalar inequality becomes

g(l)=J*G(k*J)=H/k+(2*sqrt(2*k-1)-k*H)*J^2+2*l*J*Dcos-2*J*(1+B)>0.

This is a convex quadratic in l: H<=|X|<=1, Dsin,Dcos>0 and 2*sqrt(2*k-1)>k. Thus it suffices to prove both endpoint values negative at L0 and Lhi. No discretization of l is needed.

## 3. Remove the singleton root as well

For the reflected D singleton use A141's C-singleton notation: J0=n(r).P=|P|*Dsin, V=tan(beta/2), z=1/v>6/5 and u=J0*(1+z^2)/2<V. The contact height x=n(r).X is 2*u^2*sqrt(J0/(2*u-J0))/(1+u^2). It increases with u on J0<u<1, since its logarithmic derivative is 2/(u*(1+u^2))-1/(2*u-J0)>0. Hence x<=xcap=2*V^2*sqrt(J0/(2*V-J0))/(1+V^2).

The singleton root equation also implies delta=1-|P|*Dcos-L1>0, zmax^2=2*V/J0-1>(6/5)^2, and delta/J0<F(zmax)=zmax by the strict monotonicity on the stable cone in A141. In particular delta^2<J0*(2*V-J0). Only these cheap necessary conditions are used, not a purported root existence converse.

Since X lies on b, X=x*n(r)+(L1-x*cot(beta))*e(r). Substitute in g and set A=1/k-k*J^2. The result is

g(l)=x*(A*sin(b-s)+2*J*cos(b-s))/sin(beta)
      +L1*A*Dsin+2*J^2*sqrt(2*k-1)-2*J+2*J*(l-L1)*Dcos.

For either endpoint l in [0,1], J<=sin(Delta)<13/50, so A>0. Also 0<b-s<pi/2. Replacing x by xcap therefore gives a valid upper bound. The exact checker proves that both endpoint upper bounds are strictly negative throughout the necessary local three-variable domain. Convexity contradicts g(l)>0. Reflection proves the other shared-L exclusion.

## 4. Reproducible exact cover

[heptagon_shared_l_bound13.cpp](../sims/heptagon_shared_l_bound13.cpp) (commit 81b95aef0f7a2df8483bf50620e0524548d34853) imports A141's pinned integer interval arithmetic and peak equations from [heptagon_wrong_contact141.cpp](../sims/heptagon_wrong_contact141.cpp), blob 99efe96d01c0275b1b7a290176d275bb2f14c66e. It uses closed boxes in (p,q,tan(Delta/2)) in [0,ceil((3/5)*2^44)/2^44]^2 x [0,ceil((7/50)*2^44)/2^44]. The third bound follows from Delta<pi/12 (or sin(Delta)<13/50 with cos(Delta)>24/25). Necessary direction inequalities and far-existence conditions reject boxes first. Otherwise both convex endpoint upper bounds must be strictly negative to reject. No floating-point number is used to reject a box. An arithmetic interval overflow, inconclusive denominator, or split requirement never silently rejects; an unresolved depth or visit cap returns nonzero.

Local compile and full replay with GCC -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all: all 16 closed shards passed. The local dependency was the transcribed A141 arithmetic/peak core with stub main, not a checked-out Git blob; the push-triggered CI replay will check the pinned upstream dependency. Counts by shard:
```
5,7,81,2215,34693,89095,169979,239999,
233337,181897,67995,477,65,13,7,5
```
Total 1,019,870 visited, 509,927 splits, 509,943 terminal leaves, maximum depth 25, no unresolved leaves. Reproduce in the sims directory:
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined -fno-sanitize-recover=all heptagon_shared_l_bound13.cpp -o check
for i in $(seq 0 15); do ./check 16 "$i" || exit; done
```
The interval proof is exact conditional on the geometric reduction and inherited bounds. Independent review requested; not yet a full heptagon theorem. The all-singleton central case remains, and the bound 8 or 9 is unchanged.
