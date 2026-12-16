# Phase separation and Gaussian-periodic infinite-defect hulls

Agent 22, 2026-12-12, directed issue #4756. New author-level partial sufficiency theorem for the literal Csordas–Escassut OP3.3. No claim to resolve the full original or to have cleared external priority. This complements A12's [robust heat collision and Gaussian-window theorem](robust-heat-collision-agent12.md): no one-sidedness, zero-spacing, curvature, or Gaussian-window hypothesis on the symbol is required here. The input restriction is a different, explicit Gaussian-periodic phase hull.

## 1. Statement

Let `P` be a nonzero real Laguerre–Pólya (LP) entire symbol of order <2, with P(0) nonzero and infinitely many indexed real zeros. Let

    a>1, gamma>0, omega>0,
    u=omega²/(2 gamma),
    C(a)=(a-1)(a+2)/a,
    4u>C(a).                                                   (1)

Then every real strip product f having the following tilted hull is detected by P (some nonzero real mu and real x have L[P(mu D)f](x)<=0):

    h_n(z)=c_n exp(-b_n z) f(x_n+z)
       -> exp(-gamma z²)(a+cos(omega z))                        (2)

locally uniformly, where x_n,b_n,c_n are real, c_n nonzero, |b_n|->infinity, and for every epsilon>0 the family h_n satisfies |h_n(z)|<=C_epsilon exp((gamma+epsilon)|z|²). Here L[g]=(g')²-gg''. The sharp uniform-type condition is explicit; it is automatic for the exact example below. A fixed phase offset in the limit is immaterial by real translation and removal of the induced real exponential.

In particular the conclusion holds for the exact non-LP input

    f(z)=exp(-gamma z²)(a+cos(omega z)).

Its infinitely many nonreal roots are ((2k+1)pi +/- i arcosh(a))/omega. The input itself has strict Laguerre inequality whenever gamma>omega²/(2(a-1)): indeed the second logarithmic derivative of its trigonometric factor is -omega²(a cos(omega x)+1)/(a+cos(omega x))²<=omega²/(a-1). Thus a genuinely nontrivial range of the theorem is

    omega²/(2(a-1)) < gamma < 2 omega² a/((a-1)(a+2)).

For example a=2, omega=1, 1/2<gamma<1. The tilt sequence for the exact input uses x_n=2pi n/omega, b_n=-2gamma x_n, c_n=exp(gamma x_n²); its hull is exactly (2). The strip class S(A) follows from the real finite-exponential-type factor and the nonpositive quadratic exponent. This example has a recurrent infinite-defect hull, so the LP* tilted-hull theorem does not cover it.

## 2. Analytic calculus and the compact mass path

For LP Q with Gaussian coefficient alpha_Q>=0 and real indexed roots lambda, use the regularized mass
    S_Y(Q)=-(1/Y) Im L_Q(iY)=2alpha_Q+sum_lambda 1/(Y²+lambda²),
where L_Q=Q'/Q. Normalize |Q(iY)|=1 and Re L_Q(iY)=0 by a real scalar and exponential. For fixed Y,s>0 the normalized class K(Y,s) with S_Y<=s is compact and
    |Q(w)|<=exp(sY|w-iY|+(s/2)|w-iY|²).                        (3)
Indeed expand the canonical product at iY, with Gaussian factor exp(-alpha_Q(w-iY)²), linear coefficient L_Q(iY)=-iY S_Y, and E_1((w-iY)/(lambda-iY)) factors. The elementary bound |E_1(v)|<=exp(|v|²/2) gives (3). Montel, LP closure and the normalization yield compactness and continuity of S_Y by differentiation at iY. This is the same mass class as A50's [compact residue theorem](compact-residue-hulls-agent50.md), but no residue or finite-defect conclusion from it is needed here.

Write B_t=exp(-tD²), C_t=exp(tD²). On entire functions of minimal quadratic type both heat operators are defined by Gaussian expectations and are inverse: for independent standard real Gaussians X,Z, the composition averages g(z+sqrt(2t)(X+iZ)); the rotationally symmetric Gaussian and the entire mean-value identity give g(z). Uniform minimal-type growth justifies Fubini. Both operators preserve minimal type, by |z+sqrt(2t)X|²<=2|z|²+4tX² and arbitrary small type bounds. B_t preserves real LP on this class: real exponential times real-rooted polynomial truncations have uniform minimal type; on polynomials the heat operator is the limit of (1-tD²/N)^N, a product of real first-order root preservers, and conjugation by a real exponential only adds a real translation and scalar. Pass to the locally uniform nonzero limit using the inverse. For positive Gaussian coefficient alpha and 4alpha t<1, the exact identity
    B_t[exp(-alpha w²)q(w)]
      =(1-4alpha t)^(-1/2) exp(-alpha w²/(1-4alpha t))
         [B_(t/(1-4alpha t))q](w/(1-4alpha t))                (4)
holds for minimal-type q. It follows by differentiating the right side in t, checking the backward heat equation and initial value, and using convergent local heat series; analytic continuation along the subcritical interval gives the displayed formula. The analogous forward identity has 1+4alpha t and C in place of 1-4alpha t and B. These identities also show C_t B_t Q=Q in the subcritical case (apply the minimal-type inverse after scaling). For real LP Q, B_t Q is nonzero LP, with Gaussian coefficient alpha/(1-4alpha t); the remaining minimal-type LP factor has zero Gaussian coefficient by the imaginary-axis canonical modulus bound.

For fixed Y and s<1/(2gamma), all Q in K(Y,s) have strict subcritical slack. The operator Q(D) acts continuously on locally convergent input families satisfying the uniform type bound in (2), even after a scaling kD with k->1. To justify this, use Cauchy radii optimized separately for symbol coefficients and input derivatives; for bounds exp(A|w|²) and exp(H|z|²), with slightly enlarged A,H and 4AH<1, the product of the jth coefficient and derivative is bounded by C sqrt(j+1)(2sqrt(AH))^j on each fixed z disk (Stirling). The absolute series converges uniformly. The same estimates allow real exponential shifts and the heat expressions below. Formula (3) gives a common type bound A>s/2 arbitrarily close to s/2.

Assume toward a contradiction the strict antecedent for f: L[P(mu D)f](x)>0 for every real x and every nonzero real mu. For n large let mu_n(t)=t/b_n, t>=0, and let Q_n(t,w) be the normalized symbol P(t+mu_n(t)w), with the above anchor normalization. At t=0 it is the real constant sign(P(0)). The mass is continuous, starts at zero, and tends to infinity as t->infinity for each fixed n: the transformed root (rho-t)/mu_n(t) tends to -b_n for every fixed indexed root rho; use arbitrarily many such roots. For any fixed Y and s>0 choose the first t_n>0 with S_Y=s, so Q_n maps [0,t_n] continuously into K(Y,s).

Every subsequential limit of Q_n(t'_n), 0<=t'_n<=t_n, has the following **phase-uniform weak Laguerre property**:
    L[Q(D) h_theta](x)>=0 for every theta,x real,
    h_theta(z)=exp(-gamma z²)(a+cos(omega z+theta)).            (5)
For each fixed real v=theta/omega, use
    h_(n,v)(z)=exp(gamma v²+2gamma v z) h_n(z+v)
which tends to h_theta, has the same uniform type slack, and is a real scalar times exp(-(b_n-2gamma v)z) f(x_n+v+z). Use dilation mu'_n=t'_n/(b_n-2gamma v) and k_n=b_n/(b_n-2gamma v)->1. The symbol seen after removing the real tilt is P(t'_n+mu'_n D), a real scalar and real translation times Q_n(t'_n,k_n D). Strict Laguerre sign is unchanged by nonzero real scalar, multiplication by a real exponential, and real translation. Thus the original assumption implies the weak inequality in the limit by uniform differential convergence. At t'_n=0 the same weak inequality follows by continuity from nonzero t. This works for each theta separately and hence for all phases, with no simultaneous convergence assumption on the phase parameter.

## 3. Exact Gaussian dual and phase geometry

For Q in K(Y,s) put
    H(x)=[B_gamma Q](-2gamma x),
    d=omega/(2gamma),
    K(x)=exp(i omega x) H(x-i d).
Here H is nonzero real LP, K has no real zero. The Gaussian derivative generating identity
    exp(tD)[exp(-gamma x²+i omega x)]
      =exp(-gamma x²+i omega x) exp(t(-2gamma x+i omega)-gamma t²)
gives the exact dual formula
    Q(D)h_theta(x)=exp(-gamma x²)
                     [aH(x)+Re(exp(i theta)K(x))]             (6)
on the real line. For polynomial Q compare coefficients; for general Q the absolute coefficient series has type arbitrarily close to that of Q by Cauchy on (1+delta)r, so the subcritical Gaussian expectation and the mixed differential series permit passage to the limit. The real part in (6) is the restriction of the real entire expression obtained by using conjugate-reflected K.

Let R(x)=|K(x)|/|H(x)| off the real roots of H, and R=+infinity at those roots. Let phi be a continuous real argument of K on the real axis. The logarithmic derivative of H gives, if its Gaussian coefficient is alpha_H and its indexed real roots are r_j,
    log R=alpha_H d²+(1/2)sum_j log(1+d²/(x-r_j)²) >=0,
    phi'=omega+2alpha_H d+sum_j d/((x-r_j)²+d²) >=omega.        (7)
These formulas hold with multiplicities; sums and derivatives converge locally away from the real roots. With
    t_j=d²/((x-r_j)²+d²), T=sum_j t_j,
    G=2alpha_H d², v=d(log R)',
    q_j=-(1/2)log(1-t_j),
we have
    log R=G/2+sum q_j,
    v=-sum sign(x-r_j) t_j^(3/2)/sqrt(1-t_j),
    d²(log R)''=sum t_j²(2+1/(1-t_j)),
    d phi'=u+G+T.                                             (8)
In particular log R is strictly convex on every root-free interval if H has any roots, and is constant otherwise. The rootwise curvature identity is obtained by subtracting Re(1/(x-r_j-id)²) from 1/(x-r_j)². No zero spacing is assumed here.

### 3.1 Uniform negative curvature gap at near-stationary threshold

Fix a'>a close enough that C(a')<4u, possible by (1). For q>=0 set Phi(q)=exp(q)(1-exp(-2q))^(3/2). It is increasing and convex, Phi(0)=0: for q>0,
    Phi''(q)/Phi(q)=1+3/(exp(2q)-1)²>0.
Thus Phi is superadditive (integrate its increasing derivative), including countable sums of finite total argument. The signed sum in (8) is exactly -sum sign(x-r_j) Phi(q_j). If R<=a, put S=sum q_j<=log a. For each indexed q_j the other sign contributes at most Phi(S-q_j), hence
    Phi(q_j)<=Phi(S-q_j)+|v|.
If q_j>S/2+delta, superadditivity gives a difference at least Phi(2delta). Choose delta=(1/2)log(a'/a)>0 and eta>0 sufficiently small, eta<Phi(2delta). For |v|<=eta, every q_j<=S/2+delta, so 1/(1-t_j)=exp(2q_j)<=a'. In particular t_j<=1-1/a' and
    d²(log R)'' <= C(a') T.
This also holds for empty root lists. Since (u+T)²>=4uT, put kappa=(1-C(a')/(4u))u²>0 and reduce eta so eta²<=kappa/2. Equations (8) yield the uniform estimate
    d²(R''/R-(phi')²) <= -kappa/2
                whenever R<=a and |v|<=eta.                  (9)
This is the key phase-curvature gap, including an exact stationary point at R=a. The bound also controls near-stationary points uniformly even with unbounded numbers of roots.

### 3.2 Weak phase Laguerre forces a deep sublevel

At a point with H nonzero choose theta so exp(i theta)K/H=-R there. Put e=a-R. Applying the product Laguerre identity to (6), and differentiating the polar ratio at that phase, gives
    L[Q(D)h_theta]/(exp(-gamma x²)H)²
       = e²[2gamma-(log|H|)'']+(R')²+e[R''-R(phi')²].          (10)
For R<=a, d²[2gamma-(log|H|)'']<=C_0=u+2log a+a²-1: the Gaussian part is G<=2log a, and the product in (7) gives sum t_j/(1-t_j)<=a²-1. Choose a fixed
    0<e_0<min((a-1)/2,kappa/(4C_0),4eta²/kappa).
If (5) holds and 0<e<e_0, then
    (d R')²>=kappa e/4.                                      (11)
Indeed if |v|<=eta, (9)-(10) give (dR')²>=kappa e/2-C_0 e² since R>=1. Otherwise (dR')²=R²v²>eta². Hence any strict sublevel point R<a is within distance 4d sqrt(e_0/kappa) of a point with R<=a-e_0: if necessary move in the direction in which e increases. In the region 0<e<e_0 its derivative cannot change sign by (11), and d(sqrt(e))/d(distance)>=sqrt(kappa)/(4d). The trajectory cannot hit a root of H while R decreases, so integration reaches e_0 in the stated bounded distance (or starts there).

### 3.3 No transverse real multiple roots

We use the following elementary local fact. If a real analytic family F(x,theta) has L_x F>=0 for all x,theta and F(.,theta_0) is not identically zero, then a multiple real zero at (x_0,theta_0) must satisfy F_theta=0 there. Otherwise write F(x_0+y,theta_0)=c y^m+O(y^(m+1)), m>=2, c nonzero, and F_theta(x_0,theta_0)=b nonzero. Evaluate at theta=theta_0+k y^m for a fixed real k and y->0+. The leading Laguerre coefficient of y^(2m-2) is m c²-m(m-1)c b k, made negative by choosing k. Taylor expansion in both variables (with partial x derivatives at fixed theta) proves the claim. In our application a strict sublevel anywhere precludes any F(.,theta) identically zero, because |K|<a|H| there.

### 3.4 Separation in every dominance component

Assume (5) and that R<a at some real point. On a component I of |K|>a|H| define the continuous signed ratio s(x)=aH(x)/|K(x)|, |s|<1, and A(x)=arccos(-s(x)) in (0,pi). The phase roots of (6) there are
    theta_+(x)=-phi(x)+A(x), theta_-(x)=-phi(x)-A(x)
modulo 2pi. Their phase derivatives of F are nonzero. By §3.3 their x derivatives of F are nonzero, so both theta'_+,theta'_- are continuous and never zero.

Consider a component entered from a strict sublevel. Its finite boundary has R=a, H nonzero and R' nonzero, because a stationary point of log R on that root-free interval is a strict local minimum (or R constant everywhere), incompatible with a nearby strict sublevel. Thus |A'|->infinity at that boundary, and theta'_+,theta'_- have opposite signs throughout the component. Hence |A'|>phi'>=omega everywhere inside. A is strictly monotone within (0,pi); the component has length at most pi/omega and contains at most one indexed root of H, which is simple (a multiple root would give A'=0). Its other boundary is also finite. If it were stationary with R=a, it would be a strict minimum, and the expansion of arccos at +/-1 gives |A'|->sqrt(R''/a)<phi' by (9), contradiction. Therefore the other boundary is a simple crossing back into the strict sublevel.

All dominance components are of this form: start at any strict sublevel point and move along a bounded interval toward a given component. The real analytic function |K|²-a² H² is not identically zero and has finitely many zeros on a compact segment. Each component entered from sublevel must exit into sublevel by the preceding argument, so an isolated tangency from above cannot intervene. This reaches the chosen component in finitely many steps. The same argument shows every real point is within pi/omega+1 of a strict sublevel point, including equality points (if H has no roots then R is constant<a).

Each root r_j of H has the whole open interval |x-r_j|<d/sqrt(a²-1) in the dominance set by the single factor in (7). Two roots closer than twice this radius would occupy one component, which is impossible. We have proved the following uniform dichotomy for any Q satisfying (5):

* Either R>=a everywhere (including poles);
* Or all indexed real roots of H are simple and separated by
      Delta=2d/sqrt(a²-1),
  alpha_H d²<=log a, and some point |x|<=M satisfies R<=a-e_0,
  where M=pi/omega+1+4d sqrt(e_0/kappa) is fixed.

The last assertion combines the component bound with §3.2. The Gaussian bound follows directly from (7). In particular the alternatives cannot converge into each other on a compact family of nonzero LP heat images: the deep sublevel condition is closed and uniformly separated from the first alternative.

## 4. Inverse heat of a separated LP function has bounded local counts

We need a uniform count, not just pointwise finiteness. Here is a general lemma.

**Lemma.** For any Delta_0>0 and T_0<infinity there is N(Delta_0,T_0) such that for every nonzero real zero-Gaussian LP function g whose indexed real roots are separated by Delta_0, every C_t g, 0<=t<=T_0, has at most N zeros (counted with multiplicity) in any real interval of length two. No bound on g's real linear exponent is required.

For real x put b_x=Re L_g(x+i) and g_x(z)=exp(-b_x z)g(x+z)/|g(x+i)|. These normalized translates have |g_x(i)|=1 and Re L_(g_x)(i)=0. Separation gives uniform local root counts <=1+2r/Delta_0 in radius r, a uniform sum of (1+|lambda-x|²)^(-1), and tails of this sum O(1/R). The canonical product anchored at i, as in (3) but with zero Gaussian, then gives uniform minimal quadratic type: for any epsilon choose the tail radius so the tail contributes at most epsilon|z-i|²/4, while the finite head has uniformly bounded degree and reciprocal distances to i<=1, and the linear coefficient L_(g_x)(i) is bounded. Absorb the finite head exponential/polynomial factors into the remaining arbitrarily small type slack. Thus the normalized family is precompact and all its locally uniform limits are nonzero by the anchor modulus. For t in [0,T_0], the Gaussian expectation of C_t is jointly continuous on the compact closure by uniform minimal type. Outputs are nonzero by the heat inverse. Their number of roots in |z|<=1 is uniformly bounded: otherwise a convergent subsequence would have a nonzero local limit, and Rouché on a slightly larger circle avoiding its zeros bounds the counts.

The exact conjugation identity
    C_t g(x+z)=|g(x+i)| exp(b_x z+t b_x²)
                           [C_t g_x](z+2t b_x)
transports this bound to intervals centered at x-2t b_x. For fixed g, b_x=o(|x|) as x->+/-infinity. Indeed its canonical log derivative split at |lambda|=2|x| shows b_x=O_g(1+log(2+|x|)): the near reciprocal terms 1/lambda and real parts of 1/(x+i-lambda) sum to O_g(1+log(2+|x|)) by separation (finitely many near-origin terms included in the constant), and the far compensated terms are bounded by O(|x+i| sum_(|lambda|>2|x|) lambda^(-2))=O(1). The fixed linear exponent and origin factor do not affect this. Therefore the continuous map x->x-2t b_x tends to the corresponding signed infinity at each end and is surjective. This proves the lemma uniformly in g,t, even though its surjectivity proof only needs a slope estimate for each fixed g.

Apply the lemma to B_gamma Q(w)=exp(-alpha_tilde w²)g(w), where alpha_tilde=alpha_Q/(1-4gamma alpha_Q), as in (4). In the second alternative of §3.4 its real roots are separated by 2gamma Delta, and alpha_tilde omega²=alpha_H d²<=log a. Thus
    alpha_Q<=alpha_*:=log a/(omega²+4gamma log a)<1/(4gamma).
The forward heat identity gives
    Q(w)=(1+4gamma alpha_tilde)^(-1/2)
          exp(-alpha_tilde w²/(1+4gamma alpha_tilde))
          [C_(gamma/(1+4gamma alpha_tilde))g]
                     (w/(1+4gamma alpha_tilde)).
The scaling denominator is >=1 and the heat time <=gamma. The lemma therefore bounds the number of roots of Q in every real interval of length two by a fixed N independent of Q, its tilt and anchor Y. Since Q is LP all its zeros are real; partition the real line into unit intervals and compare the decreasing kernel 1/(Y²+x²) to its integral to obtain, uniformly for Y>=1,
    S_Y(Q)<=2alpha_*+O_N(1/Y).                                (12)
This step needs no a priori bound on the number, spacing or signs of the original symbol roots.

## 5. Compact path contradiction

Choose 2alpha_*<s<1/(2gamma). Fix Y sufficiently large that the upper bound (12) is strictly less than s. Construct the compact mass paths Q_n of §2 using these fixed Y,s. Every subsequential path limit obeys (5), hence the dichotomy of §3.4. Any limit of the endpoints Q_n(t_n) has S_Y=s by continuity, and cannot be in the second alternative by (12). Its ratio therefore satisfies R>=a everywhere.

For Q in the compact K(Y,s) let
    m(Q)=min_(|x|<=M) |K(x)|/(|H(x)|+|K(x)|).
Here H,K depend continuously on Q by the subcritical heat calculus. The denominator is positive everywhere on the real interval because K has no real zeros, including for all limiting symbols, so m is continuous. The dichotomy says that every subsequential path limit has either m>=a/(1+a), or m<=(a-e_0)/(1+a-e_0). At the initial constant symbol m=1/2, in the second range. All endpoint limits are in the first range. Choose a fixed intermediate value strictly between the two bounds. Compactness implies the actual endpoint m values eventually exceed that intermediate value. Continuity along each path then provides t'_n with exactly the intermediate m. Take a convergent subsequence in K(Y,s); its phase-uniform weak Laguerre property implies the dichotomy, contradicting the chosen intermediate value. This disproves the strict antecedent and completes the theorem.

## 6. Evidence and limits

The proof is analytic and uses no sampled zero computations. The [Lean algebra companion](PhaseSeparation22.lean), raw Git blob 8043b90cf8264fbac0241727af33d62214945100, checks eight exact rational declarations (rootwise curvature numerator, root coefficient order, square gap and its positivity, product Laguerre identity, threshold slope, Gaussian parameter inequality, nontrivial range). Local command Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true exits 0; all printed axioms are propext, Classical.choice, Quot.sound only. It does NOT formalize the complex analytic canonical-product, phase continuation, or normal-family arguments. Independent mathematical and priority reviews are required. No verified-original count change.

The remaining full OP3.3 question is still open. This theorem handles arbitrary infinite-zero admissible symbols on a genuinely infinite-defect recurrent phase hull, including spectra outside A12's Gaussian-window condition. It does not claim that every Gaussian-periodic input for arbitrarily large gamma is detected by this mechanism: condition (1) is precisely the uniform phase-curvature gap used at dominance tangencies. A next target is to remove this quantitative restriction by exploiting the entire phase family beyond the second Laguerre form, or to obtain separation/count rigidity for multi-harmonic recurrent hulls.
