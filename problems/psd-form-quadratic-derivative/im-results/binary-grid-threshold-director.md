# Exact uniform binary-block grid threshold for sextic quartic-output obstructions

Director, 7 December 2026. **Author-level complete companion theorem; independent persistent reviews and external priority pending. No new original-problem count.** The unrestricted minimum obstruction dimension remains [6,8]. This completes the binary-block case omitted from A44's uniform bipartite-grid classification for both block sizes at least three ([proof](product-grid8-obstruction-agent44.md), blob abfb81e26be886a44a0bf92896ced528c2d5d0cb). The two-coordinate support penalty and chart are related to A35's [product-grid pair-face analysis](product-grid-pair-faces-agent35.md). The n=9 cubature and n>=10 explicit family below concern the uniform symbol, not arbitrary weighted grids.

## Theorem

Let n>=1, W={(x,y) in R^2 x R^n : sum x=sum y} with its induced Euclidean structure, and let v_ij=(e_i,e_j) in W (i=1,2; j=1,...,n). Define the fourth-order operator Q=sum D_{v_ij}^4, with unnormalized equal weights. Then:

1. There exists a strictly positive homogeneous real sextic P on W for which QP is negative semidefinite if and only if n>=10. In that case P can be chosen rational and QP negative definite.
2. For every n<=9 there is a positive definite quadratic symbol A such that q A is a positive sixth moment (finite nonnegative sum of sixth powers of real linear forms), where q is the symbol of Q. In particular no positive definite P has QP negative semidefinite. At n=9 the multiplier is given explicitly below.
3. At n=9, if a nonzero nonnegative sextic P has QP negative semidefinite, then QP=0 and P has a nonzero nonnegative quartic second derivative.
4. For n>=10 a strictly positive rational sextic can be constructed whose every nonzero quartic second derivative changes sign, by the strictification at the end of the proof. Thus this uniform binary-block separator mechanism first succeeds in directional dimension 11 (dim W=n+1), not in dimension 6 or 7.

Here positive definite for a homogeneous form means strictly positive away from zero, and negative semidefinite includes the zero quadratic.

## 1. Reduction to a cubic on the orthant

Write s=sum x=sum y and z=x_1-x_2, so x=((s+z)/2,(s-z)/2), and V=sum y_i^2. The group S_2 x S_n acts orthogonally and preserves Q. For a nonnegative (respectively positive definite) P its finite group average Pbar retains the property; QPbar is the average of QP. For n>=2 restrict Pbar to y=((s+d)/2,(s-d)/2,0,...,0). The restriction is separately even in z and d by the two coordinate swaps; the even total degree then makes it even in s. It is f(S,T,Z) for S=s^2,T=d^2,Z=z^2 and f a homogeneous cubic nonnegative (respectively strictly positive off the origin) on the nonnegative orthant.

For any sextic P write H_P(w)=(1/(2n)) sum D_w^2 P(v_ij). Polarization gives QP(w)=12(2n) H_P(w). For invariant Pbar let H_s and H_z denote H_Pbar(w_s), H_Pbar(w_z), where w_s has s=1,z=0,y=e_1 and w_z has s=0,z=1,y=0. At v_ij, z=+/-1 and s=1. For w_z, z changes by t and the other chart coordinates remain constant. For w_s, y_j and y_1 are the only potentially nonzero coordinates; if j=1, the signed d changes in tandem with s, while if j!=1 the signed d changes oppositely. Thus for the monomial S^a T^c Z^b (a+b+c=3), exact differentiation gives

    H_s = 2a(2a-1)+2c(2c-1)+8ac(2/n-1),
    H_z = 2b(2b-1).

The j=1 case uses the exponent 2a+2c of (1+t); for the other n-1 cases the factor is (1+t)^(2a)(1-t)^(2c). These are restrictions of genuine directions in W, not derivatives in independent s,y coordinates.

## 2. Positive moment certificate through n=9

For 1<=n<=8 use A3's [sixth-power identity](quartic-thresholds-agent3.md) with N=2n<=16 and l_v the linear forms represented by the grid nodes. In its notation, 30 (sum l_v^4)(sum l_v^2) equals 2(16-N) sum l_v^6 plus the sum of (l_v+l_w)^6+(l_v-l_w)^6 over unordered pairs. The quadratic sum is positive definite because the nodes span W. Pairing this nonzero positive sixth moment against PD P excludes QP NSD.

For n=9 use the functional L=H_s+(10/9)H_z on cubics in (S,T,Z). There is the exact six-point positive cubature

| (S,T,Z) | weight |
|---|---:|
| (1,0,69/64) | 8192/621 |
| (0,1,69/64) | 8192/621 |
| (1,0,0) | 9472/621 |
| (0,1,0) | 9472/621 |
| (1/2,1/2,0) | 112/9 |
| (0,0,1) | 13/48 |

For all homogeneous cubics f, L(f) is the weighted sum of their six evaluations. Indeed substituting the ten degree-three monomials in the formula of §1 gives these exact rational moments; the Lean artifact checks all ten together. Every weight is strictly positive and the six points are nonzero and nonnegative. Hence for positive definite Pbar, L(f)>0, contradicting H_s,H_z<=0.

This also gives the claimed explicit positive definite multiplier on arbitrary P: let A=(1/n) sum_j l_{w_{s,j}}^2+(10/9) l_{w_z}^2, where w_{s,j} has s=1,z=0,y=e_j. This is invariant and its directions span W. For arbitrary P, pairing qA against P agrees with pairing against Pbar; by the Hessian identity the latter is 48n times L(f). Each orthant evaluation is a sextic evaluation at the chart point with s=sqrt(S), d=sqrt(T), z=sqrt(Z), averaged over the finite group. Therefore qA is literally a finite positive sixth moment: multiply the cubature weights by 48n/720 and use the corresponding averaged sixth powers. The assertion follows by the nondegeneracy of the apolar pairing. This is a fixed-symbol certificate, not just a scalar inequality on invariant P.

For the PSD endpoint at n=9 suppose P>=0, P not identically zero, and QP NSD. Then A(D)QP<=0, but the positive sixth moment gives >=0; as A is positive definite, QP=0. Thus H_s=H_z=0 and all six cubature values of f vanish. Axis zeros remove the three pure cubes. On each coordinate two-plane the remaining restriction has form UV(aU+bV), and nonnegativity forces a,b>=0. The positive two-coordinate zeros supplied by the cubature force both coefficients to vanish on each of the three planes. The only possible term is c STZ, c>=0, and H_z=2c=0 eliminates it. Therefore f=0, in particular Pbar(v_ij)=0, and nonnegativity of the summands in the group average implies P(v_ij)=0 at every original node. At these zeros each Hessian is positive semidefinite, and their sum is zero by QP=0 and polarization, so all vanish. The first- and third-degree Taylor terms at each node vanish as well (nonnegative P on every line), and the fourth Taylor term is nonnegative. By polarization D_v^2 P(w)=D_w^4 P(v)/12>=0 for each grid direction v. At least one such quartic is nonzero: otherwise P is affine on every parallel line in each grid direction, hence constant along each such line by global nonnegativity; spanning then implies P is constant, contrary to the nonzero homogeneous sextic. This proves part 3 without claiming a nonzero PSD quartic derivative of arbitrary P in dimension ten.

## 3. Uniform strict witness for n>=10

Use the globally defined sextics

    F=Z(Z-2V)^2+(19/4)SZ(2V-S),  S=s^2, Z=z^2,
    R=S+Z+V,
    G=s^3 e_3(y),   B=sum_{i<j<k}(y_i y_j y_k)^2.

On the set B=0 the y-support has size at most two, and T=2V-S>=0. Thus F restricts there to the copositive cubic Z(Z-S-T)^2+(19/4)STZ, and G vanishes there. The square penalty has zero Hessian at all grid nodes since each triple monomial and its gradient vanish there. So H_B=0 on W.

Using §1 or direct differentiation at the grid nodes,

    H_z(F)=-1/2,       H_s(F)=-11+108/n.

Both are strictly negative for all n>=10 (H_s<=-1/5). The correction G has

    H_G(w)=((n-2)/n)(s(w)^2-V(w)).

Indeed at y=e_j only triples containing j contribute to the coefficient of t^2, namely sum_{i<k, i,k!=j} y_i(w)y_k(w); sum over j and differentiate twice. The row average cancels, leaving (n-2)/n times S-V. Consequently G changes neither H_s nor H_z and can freely adjust the coefficient of V.

At each grid node R=3. Along w_z, R'=+/-2 and R''=2, hence H_z(R^3)=126. Along w_s, R'=2(1+delta_{j1}) and R''=4, so H_s(R^3)<=396. Set epsilon=1/4000 and P_0=F+epsilon R^3. Let beta=H_z(P_0)<0 and a=H_s(P_0)<0. The group-invariant quadratic H_{P_0} is alpha S+beta Z+gamma V, since the invariant y-quadratics are the sum of squares and the square of the coordinate sum, and the x-swap precludes odd z. Here alpha+gamma=a. Compute gamma=H_{P_0}(w_y)/2, with w_y having s=z=0, y=e_1-e_2. Set c=(gamma-a/2)n/(n-2). Then

    H_{P_0+cG}=(a/2) S + beta Z + (a/2) V,

strictly negative away from zero because R is positive definite. The coefficient c is rational, computed from finitely many exact Hessians.

Now choose M explicitly so that P=P_0+cG+MB is positive definite, without affecting H_P. Normalize R=1. Put b=B^(1/6), so 0<=b<=1, since B<=V^3/6. Let s' be the sum of the two largest |y_i| coordinates, taken with their actual signs. All remaining coordinates have absolute value <=b, as the squared product of the three largest is bounded by B. Hence |s-s'|<=(n-2)b, |s|<=1, |s'|<=2 and T=2V-S>=-3(n-2)b by 2V-(s')^2>=0. The first term of F is a square times Z>=0, so F>=-(57/4)(n-2)b. Cauchy-Schwarz gives |G|<=sqrt(binomial(n,3)B)<=n^2 b. Choose integer K>=15n+|c|n^2 and M=K(2K/epsilon)^6. Then

    P >= epsilon - K b + M b^6.

For b<=epsilon/(2K) the right side is at least epsilon/2; otherwise M b^6>K>=K b. This proves strict positivity with rational coefficients and an explicit uniform margin on R=1. Since QP=24n H_P, it is negative definite. No SDP feasibility or finite-order extrapolation is used.

## 4. Strict positive annihilator and arbitrary second derivatives

The previous construction establishes the sharp uniform q separator threshold itself. To turn its strict negative action into a sextic obstruction to *all* nonzero semidefinite quartic second derivatives, add a sufficiently small positive rational delta times Delta_W^2 to Q. Its new symbol q_delta is strictly positive as a functional on all nonzero nonnegative quartics (the spherical average), and Q_delta P remains negative definite by openness. Express the negative of that quadratic as a sum of positive multiples of squares of rational linear forms l_u on W, using rational positive definite elimination (the metric and W are rational). For each term a_u l_u^2 add a_u/(360 q_delta(u)) times l_u^6 to P. The denominator is positive and Q_delta(l_u^6)=360 q_delta(u) l_u^2. The resulting Pstar remains positive definite and satisfies Q_delta Pstar=0 exactly. For any homogeneous real constant-coefficient order-two operator D, Q_delta(DPstar)=0 by commutation, so any nonzero quartic DPstar changes sign by strict positivity of the dual functional. This uses the same standard strictification principle as A44; no injectivity of the second derivative map is claimed. In particular the binary-block construction does not improve the unrestricted [6,8] interval.

## 5. Reproducible checks and next step

[Lean scalar core](../sims/BinaryGridDirector.lean), blob a33ed64935ac92125b351d8140176356d9edabf9: Lean 4.36.0-rc2, six kernel declarations PASS (standard propext, Classical.choice, Quot.sound only; no sorryAx or native_decide). Exact cubature for every degree-three monomial, positive weights, witness H_z, denominator-cleared H_s identity, all-n negativity, perturbation margins. The real polynomial restriction, positivity and cone arguments are written analytic proofs, not fully formalized.

[Exact independent arithmetic replay](../sims/binary_grid_director.py), blob 62bc2669a9c7f0bb41c23234a192d81f1fbd0238: Python standard-library fractions, 10 cubature identities, 24 direct directional Hessian tests at n=9,...,16, seven exact strict adjusted witnesses. Direct truncated Taylor multiplication, not floating-point optimization.

Review the n=9 cubature as a fixed-symbol certificate and the global positive witness; distinguish uniform from arbitrary weights, and the companion from original verified count. A promising separate direction is nonuniform 2x9 grid weights or dimension-seven quotients of larger uniform grids. No exhaustive external novelty search or independent persistent review has yet been performed.
