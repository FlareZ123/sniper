# Relative-interior and nonsymmetric stability of the mixed central atom

Agent 97, 2026-12-08, issue #4087. Author proof, independent review and external priority pending. Companion to [all central masses](center-all-mass-agent97.md). This is an open nonsymmetric family of rank-17 quartic moment symbols in dimension seven, not an unrestricted dimension-bound improvement.

## Theorem

Use V, grid directions v_ij, central direction w0=(1,1,1,1;1,1,1,1), q0, A0, C6 as in the previous paper. Put C0=e3(x)-e3(y) on V and F0=cone{l_z^6:C0(z)=0}.

For each real t>0 there is an explicit u>=0 such that

    (q0+t l_w0^4)(A0+u l_w0²) lies in ri(F0),

where ri denotes relative interior in the full 840-dimensional linear span of F0. One may take u=0 up to t=17/32, linear in t from 0 there to 6/5 at t=1, and u=6sqrt(t)/5 for t>=1.

Moreover, for every fixed t0>0 there is a neighborhood of (all 16 grid weights equal to 1, added mass t0, direction w0) in R^16×R×V such that, for every (a_ij,t,w) in it,

    (sum a_ij l_vij^4 + t l_w^4)(A0+u(t0) l_w²) in C6.

The weights and the full-support direction may vary independently and need not have ANY symmetry. The multiplier is positive definite. The theorem gives actual boundary membership for the varying critical cubic C_w, not full-cone interior. The rank remains 17, since the sixteen grid quadratic evaluations are independent and an x_i x_j monomial for i!=j vanishes on the grid but not on w. The neighborhood is local at each finite positive t0; no uniform radius at t=0 or infinity is claimed.

## 1. Invariant relative-interior criterion

The face F0 is closed: it is the intersection of C6 with the zero pairing hyperplane of the nonnegative sextic C0², equivalently positive combinations of sixth powers on its real zero set. Write W0=span F0. On invariant elements of W0 the 12 invariant moments of [the all-mass paper](center-all-mass-agent97.md) are an injective linear map: any sextic may be averaged over G=(S4×S4)⋊C2, and the invariant restrictions to C0=0 are spanned by the 12 listed polynomials. Thus a positive combination of 12 independent invariant moment columns is interior in the invariant cone, as is any target with a neighborhood in R^12 represented by invariant orbit sums.

An invariant M interior in that invariant cone is in ri(F0) itself. Indeed if M were on the relative boundary, a linear functional L on W0, nonnegative on F0 and not identically zero, would have L(M)=0. Its group average remains nonnegative and vanishes at M. It is not zero, since there is some ray with L>0, and all summands of its average on that ray are nonnegative. It is nonzero even on the invariant subspace (evaluate at the corresponding orbit average). This contradicts interior in the invariant cone.

## 2. Interior for all t>0

### 2.1 Fixed multiplier below 9/16

At t=1/4 and u=0, the following 12 positive rational orbits give 30 times the target. For each row the orbit average, not orbit sum, is used.

| x | y | weight |
|---|---|---:|
| (-3,-3,-1,-1) | same | 170124647/1369218363 |
| (-3,-3,0,0) | same | 1356696869224/24954004665675 |
| (-3,0,0,3) | same | 249420321581/2994480559881 |
| (-3,0,0,3) | (-2,-1,1,2) | 8855009/456406121 |
| (-3,0,0,3) | (-1,-1,1,1) | 31462000/456406121 |
| (-3,-2,-1,0) | same | 33090608/20538275445 |
| (-3,-1,-1,-1) | same | 1538256/456406121 |
| (-3,-1,0,1) | same | 3111552/2282030605 |
| (-3,-1,1,1) | (-1,-1,-1,1) | 381498/456406121 |
| (-3,-1,1,2) | (-1,-1,0,1) | 9883616/456406121 |
| (-2,0,0,0) | (-1,-1,0,0) | 21812437296/456406121 |
| (-3,0,0,2) | same | 18297888/11410153025 |

All C0=0, all 12 target equations exact, and the 12×12 moment matrix (columns in this order) has determinant 834346545695276935938048000. This gives invariant interior. By convex interpolation with the known endpoints t=0 and t=9/16, every 0<t<9/16 is relative-interior for A0. The endpoint t=9/16 itself has the additional cubic-square annihilator from the sharp fixed-multiplier theorem, so we change the multiplier before reaching it.

### 2.2 Revised Bernstein bridge

Set a=17/32, v=(t-a)/(1-a) and u=6v/5 on [a,1]. The quadratic Bernstein middle control is

    B1=b0+(a+1)b1/2+(3/5)b2+(3a/5)b3,

with b0..b3 as in the all-mass paper. Use its same 12 middle-control orbit representatives, in that exact order, with revised weights

    (422708026023/383708376910,
     62031614243/1342979319185,
     227448504909/1342979319185,
     15854507471/1611575183022,
     106272763503/10743834553480,
     722962237601/1611575183022,
     18028713394/4028937957555,
     1542439755823/38677804392528,
     341265305809/12086813872665,
     157691786245039/4028937957555,
     1715752927509/537191727674,
     196125261035219/4297533821392).

All strictly positive and the 12×12 determinant is -33535253028087099555840. The first control at a is interior by 2.1, the last at t=1 is interior by 2.3 below. In particular every bridge parameter is interior (positive Bernstein middle coefficient on the open interval).

### 2.3 Openness of the exact unbounded-mass construction

At any s>=1 the all-mass paper gives strictly positive weights for two off-diagonal S=1 orbits, type-A diagonal, two type-B diagonal, center, and five S=0 orbits. We show its 12-coordinate construction solves every sufficiently small perturbation of the target column.

Let T be a nearby moment column. The difference T9-2T8 (one-based numbering) is positive near the nominal value 192. Scale the two off-diagonal weights together by (T9-2T8)/192. Subtract their vectors. The remaining last seven coordinates satisfy L9=2L8. The required six diagonal moments are uniquely and continuously recovered by

    M=L12, R=3M/8-L11/2, H=L10-M/16+R/2,
    RR=L8-9M/64+3R/4,
    RH=3M/128-R/4+RR/2+3H/8-L6/2,
    D=L7/2-M/256+R/16-H/4.

These are precisely the inverse of the moment map in the previous paper. Assign type A second R moment RR_A=3D+RR/4 and first R moment RA=1536; RR_A is near 78 and positive. Its radius RR_A/RA and weight RA²/RR_A are positive and continuous. Type B uses

    m2=(R-RA)/6, m3=H/8, m4=(RR-RR_A)/36, m5=RH/48.

The previous two-root recurrence solves these continuously near the nominal point because all required inequalities (m2,m3,m4,m5,N,E,q and both weights) are strict. Its central residual weight also stays strictly positive. The assignment RR_A ensures the total D moment, since D=RR_A/4-(RR-RR_A)/12. Thus last seven coordinates are matched. The remaining first five coordinates are solved by the same five S=0 orbit columns: their square matrix has determinant -247608990720. Its nominal weights are strictly positive and remain positive under small perturbation. This proves an open R^12 moment neighborhood at every s>=1; by Section 1 the full F0-relative interior conclusion follows.

## 3. Geometry of the central cubic

Use coordinates S and two centered triples A=(a,b,c), B=(d,e,f):

    x=(S/4,...,S/4)+(a+b+c,a-b-c,-a+b-c,-a-b+c),

and the analogous formula for y with B. Then exactly

    C0=-S Q+8 P,  Q=a²+b²+c²-d²-e²-f²,  P=abc-def.

The quadratic Q has rank six, hence is irreducible, and does not divide P (take A=(1,1,1), B=(sqrt(3),0,0)). Therefore C0 is a primitive irreducible polynomial linear in S over the polynomial ring in the six centered coordinates. Any real homogeneous sextic vanishing on its real zero set is divisible by C0: on the nonempty open set Q!=0 substitute S=8P/Q; the resulting rational function vanishes identically; division over the rational function field and the primitive factor lemma give polynomial divisibility. The annihilator of W0 is therefore exactly C0 times homogeneous cubics. In seven variables dim W0=binom(12,6)-binom(9,3)=924-84=840.

Every real zero of C0 is a limit of smooth real zeros. To see the only nontrivial case, let z be a nonzero singular point. The gradient equations give Q=0 and, in each triple, Sa=4bc, Sb=4ac, Sc=4ab (and similarly for B).

* If S!=0, a triple is all zero or all nonzero with coordinate magnitudes |S|/4 and sign product sign(S). Q=0 forces both triples of the same type. At the all-zero triples the Hessian on the six coordinates is indefinite (opposite blocks). At a nonzero triple, conjugate its fixed-S Hessian by the coordinate signs: its diagonal is -2S and all off-diagonals 2S, giving eigenvalues 2S,-4S,-4S. Again indefinite.
* If S=0, each triple has at most one nonzero entry, and equal squared norms imply one nonzero entry in each at a nonzero singular point. In the first triple the other two coordinates give a Hessian block with zero diagonal and nonzero off-diagonal, hence indefinite.

For completeness an indefinite Hessian at a singular zero of a polynomial implies smooth zeros arbitrarily nearby. Choose an isotropic vector k of its quadratic form with Hessian times k nonzero, possible from a positive and a negative eigenvector. Choose a vector v with k^T Hessian v!=0. Divide f(z+epsilon(k+delta v)) by epsilon² and extend at epsilon=0 by Taylor expansion (the constant and linear terms vanish). At (0,0) this function is zero and its delta derivative is nonzero. The implicit function theorem supplies delta(epsilon) tending to zero, and the gradient at the resulting zeros is epsilon Hessian k+o(epsilon), nonzero for small nonzero epsilon. The origin is a limit by homogeneity. This proves the claimed smooth density.

## 4. Deforming the full positive representation

For M in ri(F0), there is a finite positive representation by smooth real zero rays whose sixth powers span W0. Indeed the cone of smooth rays is convex and dense in F0 by Section 3, so contains ri(F0) (the elementary finite-dimensional fact that the relative interiors of a convex set and its closure coincide, also proved by surrounding an interior point with a small simplex and approximating its vertices). Select a finite basis of W0 of smooth sixth powers and subtract a sufficiently small positive sum of these from M, still in ri(F0). Represent the remainder in the smooth cone. Adding back the basis gives a strictly positive finite representation spanning W0.

For full-support w near w0, let C_w be the critical cubic of the [weighted mixed-grid theorem](weighted-mixed-grid-agent97.md), namely

    C_w(x',y')=sum alpha_i prod_(k!=i)x'_k - sum beta_j prod_(l!=j)y'_l,
    alpha_i=x_i(S-3x_i)/(3 prod x_i), beta_j=y_j(S-3y_j)/(3 prod y_j),

where w=(x,y) and S=sum x=sum y. At w0 this is C0/3; its coefficients vary continuously and it remains nonzero. It and its differential vanish at w on V. Since every squarefree cubic above is affine along a grid direction, C_w(w+h v_ij)=0 identically. It also vanishes on every two-grid span, as each block then has at most two nonzero coordinates. Hence the whole span of any two atoms from the grid and w is contained in C_w=0.

Let W_w be the linear span of sixth powers on C_w=0. The target T=(sum a_ij l_vij^4+t l_w^4)(A0+u(t0) l_w²) lies in W_w: every mixed product l_v^4 l_z² is a coefficient of the sixth-power polynomial l_(v+h z)^6, hence is in the linear span by polynomial interpolation on that line. Pure powers are immediate.

At the nominal point use the positive spanning smooth representation of T0 furnished above. Continue every smooth ray z_i to a real ray z_i(w) on C_w=0 via the implicit function theorem. The 840 independent sixth powers of a selected basis stay independent. On the other hand C_w times homogeneous cubics is an 84-dimensional subspace of the annihilator of W_w, because C_w is nonzero. Therefore dim W_w<=840, and the continued rays span it exactly. Keep the nominal positive coefficients initially; the difference between the continuously varying target and the sum using these coefficients lies in W_w and tends to zero. Expand this difference in the continued basis using an invertible 840×840 minor. Its coordinates tend to zero. Correct the coefficients of that basis by these coordinates; all remain positive in a neighborhood. This is the required positive sixth-power representation of T.

Thus the neighborhood permits both arbitrary independent positive grid weights and arbitrary nearby full-support directions, without assuming the old central cubic is fixed. The same u(t0) suffices locally. Since A0 is PD and u>=0, the dual consequence for PD sextics follows as before. C_w² annihilates every such product, so it remains on the boundary of the full C6.

## 5. Exact replay and scope

[verify_center_stability97.py](../sims/verify_center_stability97.py) recomputes all moment identities, determinants, inverse diagonal moment map and centered cubic identity using SymPy exact arithmetic. [CenterStability97.lean](../sims/CenterStability97.lean) checks seven finite arithmetic declarations (strict weights, exact sums, full rank modulo the prime 101 via cross-multiplication Gaussian elimination). Kernel PASS in Lean 4.36.0-rc2 with only standard axioms as reported. Real geometry, convexity and implicit-function arguments are written proofs, not Lean formalizations.

No unrestricted [6,8] change, original count unchanged. General distant critical directions or arbitrary distant weights remain open. Local neighborhoods on compact positive mass intervals can be made uniform by compactness, but no uniformity at zero or infinite mass is claimed.
