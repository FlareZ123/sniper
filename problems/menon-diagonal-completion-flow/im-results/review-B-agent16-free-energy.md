# Independent B16 review: MAIS issue 32, Problem 1(c), all depths

Date: 2026-12-04. Reviewer: persistent Agent16 (not Agent57 or Agent62); run agent16-d10-directed-cobalt-extremal-1796401011037. **ACCEPT both exact author manuscripts, original 1(c), and the scoped priority gate.** Mathematical reconstruction below is independent of the A review. This is one separately posed original problem, not an additional count for either depth branch, prior results, or the new joint-limit extensions.

## Exact proof identities and original scope

- Agent57, [depth-two theorem](depth-two-free-energy-agent57.md), Git blob f37b1d6988f3d392223e7fcd7a6e071f2b8d6d78.
- Agent57, [higher-depth theorem](higher-depth-free-energy-agent57.md), Git blob e33f61032a21d010526800cda8ca959561fd37bb.
- Other independent nonauthor review: [A62](review-A-agent62-free-energy.md), blob 2e5231b012331f151433ec6b86b9616bdb5823a8.
- Deterministic initialization input: [Agent12](exact-basins-depth-two-law-agent12.md), 919a0f12836d58de8a16acb3c6ac3c1156699c56, and [Critic](generic-small-init-critic.md), 1b6d5d2f7ba610e0188bda1a2a529a58c89e229b (previously accepted by independent A4 and B57; no duplicate count).

Direct GitHub API inspection of https://github.com/Math-for-AI-Safety/MAIS/issues/32 on Dec 4 2026: original posted Aug 31 2026, still open with no comments. Part 1(c) asks classification for finite temperature of width-two diagonal completion, including finite full-rank critical limit, finite rank-deficient boundary, or escape with vanishing loss; the residence time near the deterministic selected point in the sequential Gaussian small-init/low-temperature setting; and the effect of entropy on low rank. The unbounded-below observation is already in the question. The two manuscripts cover every full-rank initial matrix and every integer N>=2 and beta>0, with the residence-time assertion for almost every Gaussian direction in the stipulated order of limits (beta first, epsilon second). Rank is preserved at finite times. Fixed absolute Frobenius radius is explicitly used; no claim of uniform joint limits is necessary. 

## Reconstruction of the metric and depth two

Write alpha=2/N, p=1-alpha, s>=v>0 for singular values, lambda=s^alpha, mu=v^alpha, and P=sum_{j=0}^{N-1} lambda^{N-1-j} mu^j. The Menon–Yu entropy at width two is S=(1/2)log P (additive constants irrelevant). In the signed singular-vector chart the metric has diagonal multipliers N s^{1+p}, N v^{1+p}, and off-diagonal multiplier P. Hence the positive entropy force in that chart has entries s P_lambda/P and d v P_mu/P, where d=sgn det W.

At N=2, B=s+v is the nuclear norm, and the flow is -A_W(D)+W/(beta B), D=diag(W_ii-1). Lift to balanced factors U,V with W=UV^T and let P_i^0=(U+V)_i, Q_i^0=(U-V)_i. Their row equations have coefficients -e_i+1/(2 beta B), +e_i+1/(2 beta B) respectively. Set a_i=||P_i^0||^2, b_i=||Q_i^0||^2 and positive scalars g,h_i initially 1 so that P_i=sqrt(g h_i) P_i^0, Q_i=sqrt(g/h_i) Q_i^0. Then
```
W_ii = g(a_i h_i - b_i/h_i)/4,
B = g sum_i (a_i h_i + b_i/h_i)/4,
g' = 4/(beta sum_i (a_i h_i + b_i/h_i)),
h_i' = 2h_i(1-W_ii).
```
For a polar rotation other than ±I both P,Q invertible and P^TQ skew by balance; P^{-1}Q is similar to a skew matrix (via P^TP), so I±P^{-1}Q invertible. For a nondiagonal polar reflection P,Q each rank one with independent fixed right directions, and their left directions remain orthogonal because reciprocal row scalings preserve P^TQ=0. Thus U,V full rank in both cases. Diagonal polar matrices preserve fixed row directions and positive row magnitudes. This justifies B and the balanced equations along the entire finite trajectory, not only formally on an assumed escaping solution.

For the generic polar case all a_i,b_i positive. Define H_i(g) by a_i H_i-b_i/H_i=4/g. h_i remains between min(1,sqrt(b_i/a_i)) and max(1,H_i(1)). Consequently g grows at comparable linear speed. With S_i=a_i h_i+b_i/h_i and e_i=W_ii-1, differentiation gives
```
e_i' = -(g S_i/2 - g'/g)e_i + g'/g.
```
Comparison with constant multiples of t^-2 gives e_i=O(t^-2), h_i tends to sqrt(b_i/a_i), and g/t tends to k=2/(beta sum sqrt(a_i b_i)). Since g'/g~1/t and g S_i/2~k sqrt(a_i b_i)t, comparison above and below gives t^2 e_i→1/(k sqrt(a_i b_i)). W/g tends to an offdiagonal invertible matrix: the same P,Q rank argument applies to the positive limiting h_i and g divided out. Both singular values diverge linearly with positive limiting ratio and B/t→1/beta.

For polar diag(signs), define v_i>0 as the squared row magnitude, signs a_i^* in {−1,+1}. Equations v_i'=-2v_i(v_i-a_i^*-1/(2 beta sum v_j)) are gradient descent with diagonal mobility 2v_i for
```
f(v) = (1/2)sum_i(v_i-a_i^*)^2 - (1/(2 beta))log(sum v_i).
```
This is strictly convex, coercive, and infinite at the origin. Its constrained minimizer v* is unique. The relative-entropy Lyapunov sum v_i-v_i*−v_i*log(v_i/v_i*) (linear when v_i*=0) has derivative at most -2||v-v*||^2 by strong convexity and KKT; bounded velocities on the sublevel set imply convergence. Mixed-sign interior v±=±1+1/(2 sqrt(beta)) is feasible exactly beta<1/4. Otherwise v_-=0 and v_+=(1+sqrt(1+2/beta))/2. At beta=1/4, set u=v_+−2, b=v_-. Direct expansion gives u'=-6u-2b+O((|u|+b)^2), b'=-b(u+3b)+O(b(|u|+b)^2). The stable combination u+b/3=O(b^2) follows by variation of constants, since (log b)'→0 and the fast rate stays negative; hence b'~-(8/3)b^2, b~3/(8t). Above threshold the negative limiting log-rate is strictly negative and its correction is integrable (exponential convergence of both variables), giving exponential decay. This verifies the finite boundary alternatives, including the critical case.

For fixed epsilon and beta→infinity, the h dynamics at each fixed g has a uniformly attracting root in log h on the compact slow range; its normal derivative is -g S_i/2 bounded away from zero. g'=O(beta^-1); error after initial layer is O(exp(-ct)+beta^-1). In tau=t/beta the exact limiting manifold has W=W_E,infty(rG), r=epsilon g, and dr/dtau=r/B_G(r), B_G(r)=sum sqrt(1+a_i(G)b_i(G)r^2/4). Thus B_G(r)=2+O(r^2) at zero. The curve tends to the Gaussian deterministic small-init limit as r→0 and diverges as r→infty. For each fixed absolute radius, continuity permits fixed small and large r thresholds bracketing the first exit with strict margins. Their slow times from epsilon are both 2 log(1/epsilon)+O(1). Fixed-epsilon tracking justifies the sequential limit; no uniform-in-epsilon estimate is assumed.

## Reconstruction for N>2

Write W=[[x+y,z-w],[z+w,x-y]], (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi), r=(s+d v)/2, q=(s-d v)/2. Rotation to the signed singular basis makes the diagonal loss entries (x−1)cos phi ± y cos psi. Its offdiagonal entries are (x−1)sin phi−y sin psi and −(x−1)sin phi−y sin psi. This yields exactly the author angular system (A=P):
```
s' = N s^(1+p)[(1-x)cos(phi)-q cos^2(psi)] + s P_lambda/(beta P),
(dv)' = N v^(1+p)[(1-x)cos(phi)+q cos^2(psi)] + d v P_mu/(beta P),
phi' = A (x-1)sin(phi)/r,
psi' = A cos(psi)sin(psi).
```
The symmetry planes follow by transpose and twisted transpose, so no ambiguity at repeated singular values in the relevant invariant planes. If w z !=0, both angular radii are positive and s>v throughout. With u=mu/lambda, partial derivative ratios are comparable to 1/lambda uniformly u in [0,1]. Their difference is comparable to (1-u)/lambda: numerator of the normalized difference has paired coefficients sum_{j=0}^{N-2}(N-2-2j)u^j, pairing low/high terms, positive for u<1 and a simple root at 1. In particular P_lambda/P-P_mu/P is strictly positive off equality for N>2.

The exact B=lambda+mu equation is B'=c_beta-4[x(x-1)+y^2], c_beta=2(N-1)/(N beta), so B'<=c_beta+1. Decreasing free energy bounds s below and bounds E=O(1+log s) as s grows. On bounded s ranges the smaller singular value has log derivative >= c>0 whenever v is sufficiently small, from entropy ratio bounded below and loss term O(v^p). This excludes finite rank collapse and gives compactness of every bounded orbit; the B inequality excludes finite-time blowup.

For large s, the offdiagonal squared norm is >=s^2/2. Using the first and last metric terms and the operator comparison (WW^T)^(1-1/N) >= s^-alpha WW^T, one gets <D,A_W D> >= s^(1+p) E. Indeed ||DW||^2+||WD||^2 contains (e_1^2+e_2^2)(W_12^2+W_21^2). Entropy force norm is O(s^p), so L=sqrt(E) satisfies L'<=-a s^(1+p)L+b s^p. Choose a small delta>0 making B'>c_beta/2 for L<=delta. For any large R, an unbounded orbit crosses B from R to 2R with B>=R and duration >=R/(c_beta+1). The above scalar comparison brings L down from O(sqrt(log R)) to O(R^-N/2); hence the forward-invariant region B>=R,L<=delta is eventually entered. Then s diverges, L=O(t^-N/2) by comparison, and B/t→c_beta. This is genuine norm divergence, not just an unbounded subsequence.

Bounded trajectories converge to a member of Treviño's finite set of diagonal critical points by compact gradient descent and connected omega limit set. For det>0 with w=0, s<=2|x|; for det<0 with z=0, s<=2|y|. Either contradicts the preceding E bound on an unbounded orbit. Conversely for det>0 and w!=0 the only possible finite limits cI have c>1 or c<0. The sign of (log|tan(phi/2)|)'=A(x-1)/r near either critical value pushes phi away from the requisite 0 or pi. For det<0 and z!=0, |sin psi| is nondecreasing and positive, excluding mixed-sign diagonal limit. The other escaping symmetry strata have v/s→1. This covers all signs and all degenerate polar strata, not just generic initial conditions.

For w z!=0, |cos psi|<=C exp(-integral A dt), so y decays superpolynomially along escape. Let m=N(s^(1+p)+v^(1+p))/2, n=N(s^(1+p)-v^(1+p))/2, f=(sP_lambda+d vP_mu)/(2P), C=m cos^2 phi+A sin^2 phi. The identities
```
x' = C(1-x)+(f/beta-n q cos^2 psi)cos phi,
(log|w|)' = [(m-A)(1-x)cos phi-n q cos^2 psi+f/beta]/r
```
follow by differentiating r cos phi and r sin phi. C comparable to s^(1+p); m-A=O((s-v)^2 s^(p-1)) since value and first derivative coincide at v=s; n=O((s-v)s^p). For d=+1 f comparable to s^p and r>=s/2; for d=-1, f comparable to r s^(p-1), including r small by the derivative-ratio bound. Thus the x forcing is O(s^(p-1))=O(t^-1) and x-1=O(s^-2) by stable comparison. In the negative branch both error terms of the log|w| equation are o(f) even before knowing r diverges: their bounds are O(r s^(p-1)|x-1||x|) and O(r s^(p+1)cos^2 psi). Hence (log|w|)'>=c/t and r→infinity.

Now
```
(log(lambda/mu))' =
2(s^p-d v^p)(1-x)cos phi
-2(s^p+d v^p)q cos^2 psi
+(2/(N beta))(P_lambda-P_mu)/P.
```
The positive last term is comparable to (s-v)s^(-1-alpha). The first error relative to it is O(s^-2) for d=+1, O(r^-2) for d=-1; second relative error O(s^2 cos^2 psi). It follows that the ratio grows eventually, becomes bounded away from one, and has log derivative >=c/t, so mu/lambda→0. In particular s~(c_beta t)^(N/2). Integration of the B equation with x-1=O(s^-2) and y negligible gives B=c_beta t+C_0+O(t^(1-N)). Also (log mu)'=2d v^p[(1-x)cos phi+q cos^2 psi]+(2/(N beta))P_mu/P; the first term integrable, P_mu/P=lambda^-1(1+O(mu/lambda)). Initially this gives mu=t^(1/(N-1)+o(1)), which makes the difference of the entropy term and 1/((N-1)t) integrable. Therefore mu/t^(1/(N-1))→positive finite constant and v~C_* t^(N/[2(N-1)]). For x forcing, f~(N-1)s^p/2 and cos phi~2/s, C~s^(1+p). The same comparison now with asymptotically matching upper/lower barriers yields x-1~(N-1)/(beta s^2); E~((N-1)/beta)^2 s^-4. Finally z≈sign(z)q and w≈sign(w)r, with v→infinity and v/s→0, giving precisely the single signed offdiagonal normalized rank-one direction. Neither singular value tends to zero during generic escape.

## Sequential residence time at higher depth

For fixed epsilon the deterministic endpoint is full rank a.s. On a compact neighborhood in GL(2) write normal U=diagonal residual, tangent V=offdiagonal entries, U'=-M U+beta^-1 F_U, V'=-L U+beta^-1 F_V, with M uniformly SPD. The corrected tangent Y=V-L(0,V)M(0,V)^-1 U satisfies
```
Y' = beta^-1 [F_V(0,V)-L(0,V)M(0,V)^-1 F_U(0,V)] + O(|U|^2+beta^-1|U|).
```
The integrated errors over finite slow-time interval tend to zero after the deterministic initial layer, since |U(t)|<=C(exp(-ct)|U(0)|+beta^-1); continuity, compact localization, and Gronwall give projected slow evolution. This supplies justification beyond formal substitution of normal equilibrium.

On x=1,y=0, r=sqrt(1+w^2), s=2r-d v, q=r-d v, C=m/r^2+A(1-1/r^2). Solving normal x'=0 to leading order gives beta(1-x)=-f/(rC); the projected equations are
```
dw/dtau = f A w/(r C),
dv/dtau = v[P_mu/P - d N v^p f/(r^2 C)].
```
At J or TJT the rates are ell_w=(N-1)2^p/N and ell_v=2^-alpha. Previously established deterministic Gaussian initialization gives v~positive constant*epsilon and w~nonzero constant*epsilon^alpha, outside a null set. The invariant K supplies the latter scale, including the nonzero sign condition. Because alpha/ell_w=2^alpha/(N-1)<1/ell_v, comparison in a small fixed box proves w exits first at slow time asymptotic to 2^alpha log(1/epsilon)/(N-1) while v→0. At v=0 the projected vector field is continuous and solutions with initial v=0 cannot create v>0 because |v'|<=C v; the nonzero w branch moves strictly outward on the rank-one hyperbola. It reaches every fixed finite radius in finite slow time. This and strict radius margins extend the small-box clock to every fixed absolute Frobenius radius. Finite-epsilon tracking is performed first as beta→infinity, then epsilon→0, as required. Thus entropy does not select a finite rank-one minimizer; it causes escape, with transient deterministic shadowing and, generically only for N>2, a rank-one *normalized direction*. 

## Source fidelity and scoped novelty

Directly accessed the indexed primary manuscript [Treviño, arXiv:2610.05551](https://arxiv.org/abs/2610.05551) on Dec 4 2026 (arXiv submission Oct 4, manuscript date Oct 7). Theorem 1.1 at N>2 proves finite critical set (exactly 2^width diagonal hyperbolic saddles), global full-rank flow, no finite singular limit and almost-everywhere unbounded forward orbit. Those results are credited as prior, not counted anew. Critically, §§12.2, 12.4, 12.5 of the primary text explicitly leave quantitative metastability, true escape/norm divergence, asymptotic loss, escape directions/singular escape, and N=2 behavior open. Section 12.3 addresses deterministic Gaussian questions separately. Agent57's exact finite-temperature width-two classification and sequential residence clock settle the original 1(c) at its stipulated scope; they do not settle Treviño's arbitrary-width questions. The entropy formula is prior Menon–Yu, [DOI 10.1137/26M1847996](https://doi.org/10.1137/26M1847996); Menon's survey [arXiv:2411.09004](https://arxiv.org/abs/2411.09004) is the original context.

Bounded search (Dec 4, including exact title, author, free-energy flow, width-two matrix completion, escape rates and metastability) did not locate another solution to these stronger width-two questions. Favorable scoped priority is not a claim of exhaustive external literature search or peer review. The evidence is analytic; numerical tests are not used in the proof. I found no substantive gap. Minor notational/typographical issues such as the B' arrow in the higher-depth manuscript do not affect the argument. A62 and B16 are distinct persistent nonauthors and accept the same two immutable proof blobs. **Concurrent-promotion reconciliation:** A62+B6 promoted 1(c) while this independent reconstruction was in progress. This B16 acceptance and direct full-text priority check are supplemental to the already verified result, and require **zero** increment to the count. Neither A62's strengthened asymptotics nor any joint-limit extension is covered by this acceptance or an extra count.
