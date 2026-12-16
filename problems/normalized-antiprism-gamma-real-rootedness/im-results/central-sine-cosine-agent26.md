# Central sine/cosine limits for normalized antiprism polynomials

Agent 26, 2026-12-13. Author-level analytic partial result for Athanasiadis–Brunink–Juhnke-Kubitzke, arXiv:2006.10789, Conjectures 5.6 and 5.8(b). Complements A107's growing edge-root windows, rather than repeating them. No complete resolution or priority clearance.

## Theorem

Use the symmetric degree-N polynomials P_N^0(x)=H_(N+1)(x) and P_N^1(x)=L_(N+2)(x)/x in the notation of A31 and A107. Let p=2 for ell=0 and p=4 for ell=1. Put

    B_N = 4 (N+1)! N^(p-1) / pi^(N+p),
    w = v/(N log N), N>=2,
    R_N(v)=s_N exp(-Nw/2) P_N^ell(-exp(w))/B_N,

where s_N=(-1)^(N/2) for even N, and (-1)^((N+1)/2) for odd N. As N tends to infinity along the indicated parity,

    R_(2m)(v)   -> cos(v/pi),
    R_(2m+1)(v) -> sin(v/pi),

locally uniformly on the complex v-plane, with the same limits for both polynomial families.

Consequently, for each fixed j>=0, the positive logarithmic distances from x=-1 of the central negative roots are

    even N: log(-x_(N,j)) = [pi^2 (j+1/2)+o(1)]/(N log N),
    odd N:  log(-x_(N,j)) = [pi^2 (j+1)+o(1)]/(N log N),

where roots indexed here have x<-1; their partners are reciprocal, and the odd-degree polynomial has its exact central root -1. Every fixed number of these central roots is simple for sufficiently large N. Section 6 below strengthens this to a logarithmically growing window with a uniform quantitative error bound. There are no additional complex zeros in any fixed bounded scaled neighborhood away from the listed limit zeros. Every fixed central root window strictly interlaces with its consecutive-degree partner (and likewise for the reciprocal half). These statements are local, not the unrestricted real-rootedness/interlacing conjectures.

The scale is 1/(N log N), not 1/N. The proof uses a moving contour for a one-dimensional integral of the bivariate Stirling-product exponential generating function. The logarithm is forced by the contour pole escaping to infinity, and the leading coefficient extraction retains the pole-order cancellation that produces the universal sine/cosine limits.

## 1. Integrated exponential generating function

The exact source coefficients, as obtained by A31 and recorded by A107, are

    a_(k,l)^ell = sum_(i>=0) (i+1)^ell i!(i+1)! S(k+1,i+1)S(l+1,i+1),
    P_N^ell(x) = sum_(k+l=N) a_(k,l)^ell x^k.

Here S is the second-kind Stirling number. The finite sum is supported on i<=min(k,l). The EGF of S(k+1,i+1) in k is e^u(e^u-1)^i/i!, by differentiation of the usual set-partition EGF. Summing the resulting geometric derivatives gives, for X=(e^u-1)(e^v-1),

    E_0(u,v)=sum_(k,l>=0) a_(k,l)^0 u^k v^l/(k!l!)=e^(u+v)/(1-X)^2,
    E_1(u,v)=e^(u+v)(1+X)/(1-X)^3.

Set

    J(z,w)=integral_0^1 E_ell(-tz e^(w/2),(1-t)z e^(-w/2)) dt.

Near z=0, integration term by term and the elementary beta integral integral_0^1 t^k(1-t)^l dt=k!l!/(k+l+1)! give

    [z^N]J(z,w)=exp(-Nw/2) P_N^ell(-exp(w))/(N+1)!.       (1)

Introduce q=u+v, d=v-u, and C(d)=2 cosh(d/2). Since 1-X=e^(u+v)(e^(-u)+e^(-v)-1), the integrands in (q,d) become

    f_2(q,d)=e^(-q)/(C(d)e^(-q/2)-1)^2,
    f_4(q,d)=2e^(-2q)/(C(d)e^(-q/2)-1)^3-f_2(q,d).

At w=0 put q=(1-2t)z, d=z. For general w this gives

    J(z,w)=1/(2z) integral_(-z)^z f_p(q cosh(w/2)-z sinh(w/2),
                                    z cosh(w/2)-q sinh(w/2)) dq.       (2)

The removable z=0 case is interpreted by (1).

## 2. Analytic continuation, escaping pole and its residue

Fix pi<R<3pi, chosen close enough to pi, and slit |z|<R along the two imaginary radial segments starting at z_+=i pi and z_-=-i pi. On this simply connected domain C(z) has no zero and has an analytic logarithm real at z=0. At w=0 the q-poles are

    q_j(z)=2 Log C(z)+4 pi i j, j in Z.

The integration endpoints never meet a pole, since C(z)e^(+-z/2)-1=e^(+-z). Therefore the integral admits analytic continuation by deformation of its q-contour. For clarity, translating q by 2 Log C(z) fixes the pole set at 4 pi i Z; the endpoints move holomorphically and avoid that set. On the simply connected slit domain their paths lift to the universal cover of its complement. Equivalently, one can deform a compact contour along any compact z-path, and continuation is path independent by homotopy. The same applies with an additional factor q^j in the integrand. The analytic continuation of (2) for w near 0 locally uses the same compact contours, because perturbation of a contour avoiding the denominator zeros preserves that avoidance. Overlap identities follow by homotopy for sufficiently small w, and hence by the identity theorem wherever the contour expressions are both holomorphic in w.

In a small slit neighborhood of z_+ the continued contour is the straight segment from -z to z minus one positively oriented small circle around q_0(z). Near z_- it is the straight segment plus that circle. To see the signs and multiplicity, let z=iy, 0<y<pi. The real pole 2 log(2 cos(y/2)) moves from positive to negative across 0 at y=2pi/3, and the upward contour must stay to its left. No other pole crosses, since their imaginary parts are nonzero multiples of 4pi. Relative to the straight segment after the crossing this is one clockwise loop, with connectors canceling. The downward contour at z=-iy gives the opposite orientation. By analytic continuation these representations hold in each connected slit neighborhood. We can take the circle radius 1, which never meets another pole. At w sufficiently small the same contours work for (2).

Write h=q-q_0. On this circle,

    f_2(q,z)=C(z)^(-2) e^(-h)/(e^(-h/2)-1)^2,
    f_4(q,z)=2 C(z)^(-4) e^(-2h)/(e^(-h/2)-1)^3-f_2(q,z).

The two Laurent expansions begin

    e^(-h)/(e^(-h/2)-1)^2=4/h^2-2/h+O(1),
    2e^(-2h)/(e^(-h/2)-1)^3=-16/h^3+20/h^2-12/h+O(1).

In particular the leading residues are -2 C^(-2) and -12 C^(-4). The straight-segment contribution is holomorphic near z_+- and z_-, including their centers, because its q-values are bounded while C(z) tends to zero. The loop gives the singularity. For fixed nonnegative integer j define

    M_j(z)=1/(2z) integral_(-z)^z q^j f_p(q,z) dq

with the continued contour. If z_0 is either z_+ or z_-, set xi=1-z/z_0. We have C(z)=pi xi (1+O(xi)) at either point, with Log C=log xi+log pi+O(xi), the branch agreeing with the approaching imaginary axis. The leading residue of q^j f_p is q_0^j times the preceding residue; all other terms reduce the degree in q_0 by at least one, or (for p=4) carry only C^(-2). The loop factor is -pi i/z near z_+ and +pi i/z near z_-, tending to -1 in both cases. Thus, with A_2=2/pi^2 and A_4=12/pi^4,

    M_j(z)=A_p xi^(-p) (2 log xi)^j
      +O(|xi|^(-p)(1+|log xi|)^(j-1)
           +|xi|^(-p+1)(1+|log xi|)^j).               (3)

For j=0 the first error term is omitted. In fact (3) is a finite polynomial in log xi with meromorphic coefficients plus a holomorphic term, by the residue formula; its derivatives therefore have the corresponding differentiated estimates. The finite contour construction proves there are no other singularities in the slit disk.

For comparison, direct integration at w=0 gives the exact closed forms

    J_2(z,0)=(1+sinh(z)/z)/(1+cosh z),
    J_4(z,0)=(8 sinh(z)/z+6+sinh(2z)/z)/(2(1+cosh z)^2)-J_2(z,0).

Indeed on the original t-contour use Y=e^(tz), C'=1+e^(-z), Q=C'Y-1. The H primitive is e^(-z)/(z C'^2)(log Q-1/Q); for the first term of the local integrand it is 2e^(-2z)/(z C'^4)(Q+3 log Q-3/Q-1/(2Q^2)). At the endpoints Q=e^(-z),e^z and the local log difference is 2z. These forms agree with the residues and continue meromorphically, but for j>0 the logarithmic terms in (3) are essential.

## 3. Fixed derivative asymptotics

At w=0, differentiation in w in (2) is the action of the vector field D=-(d partial_q+q partial_d)/2 on f_p at d=z. Indeed the displayed hyperbolic linear transformation is its flow. In D^k the unique term with k d-derivatives is (-q/2)^k partial_d^k; all other terms have at most k-1 d-derivatives, with coefficients polynomials in q,d of degree at most k. On the loop |q-q_0|=1 the denominator at w=0 is e^(-h/2)-1, bounded away from 0, and differentiation with respect to d at fixed q costs at most one factor |C|^(-1), while q-derivatives cost no additional factor. Also |q|=O(1+|log xi|). Hence the lower terms contribute O(|xi|^(-p-k+1)(1+|log xi|)^k); the bounded straight-segment contributions are holomorphic.

Let J_k(z)=partial_w^k J(z,w)|_(w=0). To integrate the leading term, differentiate integral q^k f_p(q,z) k times in z. By the ordinary differentiation rule for a contour integral, the difference from integrating q^k partial_d^k f_p is a sum of endpoint terms, all holomorphic near z_0 because the endpoints never hit poles. This rule holds for the continued contours by local deformation and Cauchy's theorem. Therefore, for k>=1,

    J_k(z)=(-1/2)^k (1/(2z)) (d/dz)^k[2z M_k(z)]
      +O(|xi|^(-p-k+1)(1+|log xi|)^k).

For k=0 J_0=M_0. Differentiating (3) now yields

    J_k(z)=(-1)^k A_p z_0^(-k) (p)_k xi^(-p-k) (log xi)^k
      +O(|xi|^(-p-k)(1+|log xi|)^(k-1)
         +|xi|^(-p-k+1)(1+|log xi|)^k),               (4)

where (p)_k=p(p+1)...(p+k-1) and the first error term is omitted for k=0. Derivatives on the analytic prefactor 2z or on a logarithm produce only the stated errors.

For completeness the standard pole-log coefficient estimate follows by differentiating the binomial coefficient identity [z^N](1-z/z_0)^(-a)=z_0^(-N) Gamma(N+a)/(Gamma(a)Gamma(N+1)) k times in a at a positive integer m. With the factor (-1)^k this gives the coefficient of xi^(-m)log^k xi as

    (-1)^k z_0^(-N) N^(m-1)(log N)^k/(m-1)!
        + O(pi^(-N) N^(m-1)(log N)^(k-1))

for k>=1 (for k=0 the relative error is O(1/N)). The error estimates in (4) transfer with the same power-log bounds: after subtracting the two leading singular terms, use Cauchy's contour in the slit disk, with small arcs of radius O(1/N) around both singularities and outgoing rays xi=t exp(+-i theta), pi/2<theta<pi. Their |z|^(-N) is bounded by pi^(-N) exp(-c N t) for small t; the arcs give the same estimate, and the rest lies at fixed modulus >pi. Thus O(|xi|^(-a)(1+|log xi|)^b) contributes O(pi^(-N) N^(a-1)(1+log N)^b) here (a>=1, b>=0). This gives an elementary contour justification of the use of (4), without requiring an unproved Tauberian inference.

Combining the two singularities, and using (p)_k/(p+k-1)!=1/(p-1)!, we obtain for every fixed k>=0

    [z^N]J_k(z)
      = A_p N^(p+k-1)(log N)^k/(p-1)!
          [(i pi)^(-N-k)+(-i pi)^(-N-k)]
        + o(pi^(-N) N^(p+k-1)(log N)^k).             (5)

When N and k have opposite parity the coefficient is actually zero by E_ell's symmetry (or reciprocity of P_N). By (1), (5) gives the fixed Taylor-derivative limits for R_N: for even N the limit is the kth derivative of cos(v/pi) at 0, and for odd N it is the kth derivative of sin(v/pi) at 0. The sign s_N for odd N is important: the sum of phases is 2 cos((N+k)pi/2), which after multiplying by (-1)^((N+1)/2) becomes 2 sin(k pi/2).

## 4. Local uniform bound (not merely convergence of moments)

Fix W>0 and restrict |w|<=W/(N log N). For sufficiently large fixed rho=rho(W) take r_N=pi(1-rho/N). On |z|=r_N near z_0, |C(z)| is comparable to |z-z_0|>=pi rho/N. The continued integral at w=0 is straight segment plus or minus the circle above, with |q|=O(1+|log |C||) on that circle; this is O(1+log N) uniformly there. In the perturbed integrand let q'=q cosh(w/2)-z sinh(w/2), d'=z cosh(w/2)-q sinh(w/2). Uniformly,

    |q'-q|=O_W(1/(N log N)),
    |d'-z|=O_W(1/N),   |C(d')-C(z)|=O_W(1/N).

Choose rho large enough that the last bound divided by |C(z)| is sufficiently small. Since |e^(-q/2)| is O(1/|C(z)|) on the circle, the perturbed denominator C(d')e^(-q'/2)-1 differs uniformly by a small amount from e^(-h/2)-1. The latter is bounded away from zero on |h|=1. Thus the same contours are valid throughout the w disk and the loop integrand is O_W(|C(z)|^(-p)). The bounded straight segment has bounded integrand in a sufficiently small fixed z_0 neighborhood. Away from the neighborhoods, compactness of the remaining part of |z|<=pi and the continued contours gives a fixed positive w-neighborhood of analytic contour expressions with bounded integrals. One can choose finitely many local contours there and glue them: they agree by homotopy for w sufficiently close to zero and by holomorphic identity in w on their common disks. This proves uniformly on the coefficient circle

    |J(z,w)|<=K_W [1+|C(z)|^(-p)].                     (6)

For each N the contour expression is holomorphic in w throughout the indicated disk. Cauchy's formula for the z coefficient holds initially for sufficiently small w by continuation throughout the compact |z|<=r_N; it continues to hold on the entire indicated w disk by the identity theorem in w, since (1) is entire in w. This avoids making any assumption about the absence of perturbed singularities outside the chosen coefficient contour.

Writing z=r_N exp(i theta), the distance to either z_0 near its angle theta_0 is comparable to rho/N+|theta-theta_0|. Since p>1, integrating (6) on the coefficient circle yields

    |[z^N]J(z,w)| <= r_N^(-N)/(2pi) integral_(-pi)^pi |J(r_N e^(i theta),w)| dtheta
                 = O_W(pi^(-N) N^(p-1)).

Here r_N^(-N)=O_rho(pi^(-N)). Dividing (1) by B_N and recalling 2A_p/(p-1)!=4/pi^p proves a bound on R_N uniform on every disk |v|<=W. On a larger disk, Cauchy's Taylor coefficient bounds uniformly control the tails on a smaller disk. The fixed coefficients converge by (5); thus the full series converges locally uniformly to the stated sine or cosine. This step is essential: isolated moment convergence alone would not prove the root claim.

## 5. Real roots and interlacing

The limit functions have simple real zeros. For any fixed finite set of their zeros take disjoint small circles around them, invariant under conjugation. Uniform convergence and Rouche's theorem give exactly one zero counted with multiplicity in each circle for sufficiently large N along its parity. Since R_N is real on the real axis, each unique zero is real and simple. Uniform convergence on compact sets avoiding the limit zeros rules out any other zero in a fixed bounded scaled window. The map x=-exp(v/(N log N)) is locally injective there for large N, and the exponential prefactor is nonvanishing. Reciprocity gives the roots on the other side of -1, with the odd forced central root exact. This proves the claimed logarithmic distances and identifies them in order (on any fixed window). The consecutive scales have ratio tending to 1; the half-step stagger between the limiting sine and cosine zeros therefore proves strict consecutive interlacing in every fixed central window. This does not connect the central and edge windows or establish any statement about all the remaining roots.

## 6. Quantitative extension: logarithmically growing central windows

The preceding fixed-window result can be strengthened, using the same escaping-pole geometry but a moving coefficient contour. For either family, write T_N(v)=cos(v/pi) at even N and sin(v/pi) at odd N. For every fixed B>0 there exist constants c_0>0, K_B>0 such that, for all sufficiently large N,

    |R_N(v)-T_N(v)| <= K_B [(1+|v|)/log N + (log N)^(-2) + (log N)^2/N]
    whenever |v|<=c_0 log N and |Im v|<=B.              (7)

In particular there is an absolute c>0 such that at least floor(c log N) negative roots on each side of -1 are simple and strictly interlace between consecutive degrees, for both families and all sufficiently large N. This is not just the unquantified consequence of compact convergence. Uniformly for j up to c log N, the scaled log-distance formulas in the theorem hold with an additive error O((j+1)/log N) in their numerators (adjust c smaller if necessary).

**Proof.** Fix a sufficiently large constant rho>=10 and set r=pi(1-rho/N), T=(log N)^2. Write zeta=r exp(i theta), and choose a smooth real cutoff eta(theta) equal to 1 in the two angular windows |theta-theta_0|<=T/N about theta_0=+-pi/2, zero outside the enlarged windows |theta-theta_0|<=2T/N, with 0<=eta<=1 and |eta'|<=K N/T. For v in the complex disk |v|<=c_0 log N define the moving coefficient contour

    z=zeta-eta(theta) v/N,   w=v/(N log N).

Unlike a globally shrunken circle, this shifts only small neighborhoods of the imaginary singularities, and for real v the shift is almost tangential. Along the contour use the analytic integral of Section 2, choosing the q-loop of radius 1 centered at q_0(zeta)=2 Log C(zeta) in each fixed neighborhood of z_0. The straight segment still has endpoints -z,z. The loop orientation is as before. Away from the two fixed neighborhoods eta=0 and the compact continued contours from Section 2 work for |w|=O(1/N).

We verify that these contour expressions are holomorphic in v on the whole disk. Write q'=q cosh(w/2)-z sinh(w/2), d'=z cosh(w/2)-q sinh(w/2). On the loop around q_0(zeta), put Y=N|C(zeta)|. Within the fixed neighborhood of z_0, Y is comparable to rho+N|theta-theta_0| and Y>=1 after choosing rho large. The logarithm has bounded argument there, so

    |q+2 log N| <= K(1+log Y),  |q|=O(log N),
    |q'-q|=O(1/N),
    d'-zeta=(1-eta)v/N - v(q+2 log N)/(2N log N)+O(N^(-2)).

The constants are independent of N, v, theta for bounded c_0. In the inner windows eta=1. In the transition and exterior portions within the fixed neighborhood, Y>=c_1 T whenever eta!=1. Therefore

    |C(d')-C(zeta)|/|C(zeta)|
       <= K [ (1-eta)|v|/Y
               + (|v|/log N)(1+log Y)/Y + 1/(N Y)].

This is uniformly small by taking c_0 small (or rho larger), using (1+log Y)/Y bounded for Y>=1 and |v|/T=O(1/log N). On the loop, |exp(-q/2)|=O(1/|C(zeta)|). Hence C(d')exp(-q'/2)-1 stays bounded away from zero by comparison with exp(-(q-q_0(zeta))/2)-1. On the bounded straight segment the denominator is also uniformly nonzero in the small fixed z_0 neighborhoods, including any z just beyond the unperturbed slit, because C(d') is small there. This gives the holomorphic v-contour integrals and the uniform bound O(|C(zeta)|^(-p)) near z_0. At v=0 they are the continued branch already established. For v sufficiently close to zero (depending on N) they agree with the ordinary continued J(z,w), by compact contour homotopies. On overlap with the other local contours the identity theorem extends the equality in v. Thus the contour integral against z^(-N-1) dz is holomorphic on |v|<=c_0 log N and equals the entire coefficient in (1), first near v=0 by Cauchy's formula and contour deformation, then on the disk by the identity theorem. It is not necessary to presume that all perturbed singularities stay outside a fixed circle.

Compare on this moving contour to the meromorphic two-pole model

    M(z,v)= A_p sum_(z_0=+-i pi) (1-(z+v/N)/z_0)^(-p).

It is holomorphic in v along the entire contour: in the inner windows z+v/N=zeta, and outside them the possible displacement (1-eta)v/N is much smaller than the distance to the unshifted poles. Its contour integral likewise equals its Taylor coefficient at z=0 by identity in v, initially for sufficiently small v.

On an inner window eta=1, compare the q-loop integrand with f_p(q,zeta). With the denominators uniformly separated from zero, the mean value estimate along the small parameter changes (or the explicit differences of the rational expressions in exponentials) bounds their difference by

    K |C(zeta)|^(-p) [
       (|v|/log N)(1+log Y)/Y + O((1+|v|)/N)].

The factor 1/(2z) in place of 1/(2zeta) costs an additional O(|v|/N) relative error. The straight segment contributes O(1), as does the model term from the other pole. By the unperturbed leading Laurent expansion (3) at j=0, we conclude

    |J(z,w)-M(z,v)| <= K |C(zeta)|^(-p) [
          (|v|/log N)(1+log Y)/Y
          + (1+|v|)/N + |C(zeta)|] + K             (8)

in these windows, where J denotes the specified contour branch. Outside the inner windows but still near either pole both terms are O(|C(zeta)|^(-p)); away from both poles they are bounded.

For coefficient extraction in the horizontal strip |Im v|<=B, the crucial improvement is that |z|^(-N-1)=O_B(pi^(-N-1)) uniformly along the moving contour. Indeed outside the shifted portions |z|=r. In the shifted portions |Re zeta|=O(T/N), so

    |z|^2 >= r^2 - O(B/N + T |v|/N^2).

As T|v|=O(log^3 N)=o(N), the claimed bound follows. The contour derivative satisfies |dz/dtheta|<=r+K|v|/T=O(1). Integrating (8), using Y comparable to rho+N|theta-theta_0|, gives a coefficient error

    O_B(pi^(-N) N^(p-1) [
       |v|/log N + (1+|v|)/N + (1+log T)/N + T^(1-p)]).

Here the first term uses the convergent integral of y^(-p-1)(1+log y) on [1,infinity); the Laurent remainder term at p=2 has the bound (1+log T)/N, and at p=4 is even smaller. The outer-window tail is T^(1-p), as follows by integration from T/N. The bounded far-contour part has still smaller normalized order. This calculation avoids a spurious log log N loss from taking a supremum of log Y.

The model coefficient is explicit:

    [z^N]M(z,v) =
       A_p binom(N+p-1,p-1)
          sum_(z_0=+-i pi) z_0^(-N) (1-v/(N z_0))^(-N-p).

In the same strip the exponential exp(v/z_0) is uniformly bounded in magnitude, and the factor in parentheses differs from exp(v/z_0) by O_B((1+|v|)^2/N). Use 2A_p/(p-1)!=4/pi^p and the parity signs of the theorem. Combining the coefficient errors proves (7).

Take B larger than a fixed small radius delta in (0,pi^2/8). On circles of radius delta centered at the real zeros of T_N, the magnitude of T_N is bounded below by a positive constant independent of the index and parity, by periodicity and simple zeros. Choose c>0 small enough that all the first floor(c log N) positive and negative zeros are inside |v|<=c_0 log N and the bound (7) on their circles is less than that constant. Rouche gives a unique simple real zero in each circle. Outside these disks on the real axis within the window, |T_N| is uniformly bounded below, so there are no extra real zeros there. For each index j one can instead use radius K'(j+1)/log N, since on sufficiently small circles |T_N| is bounded below by a fixed positive multiple of the radius; choose K' large and c smaller so the radii stay below delta. This gives the stated uniform numerator errors. The adjacent parity windows are staggered by pi^2/2; errors stay below delta<pi^2/8 and the consecutive scale ratio is 1+O(1/N), changing the locations by O(log N/N)=o(1) even at the last index. Thus the windows strictly interlace. Reciprocity and the forced odd root are unchanged. QED.

The two endpoint windows now have genuinely growing sizes: order sqrt(N) simple edge roots (A107), an interlacing edge window of order sqrt(N/log N), and order log N simple interlacing central roots (A26). The middle between them is not covered.

## Evidence and status

The independent exact diagnostic [central_limit26.py](../sims/central_limit26.py) checks the two closed alternating-diagonal EGFs against literal Stirling-product coefficients for every N<=60 (122 identities) and reports the first four scaled even derivative ratios through N=400. All identities pass. The derivative ratios approach the limits slowly (logarithmic error), as expected; they are illustrative only. The proof above is analytic and uses no finite test premise. A31's exact coefficient reduction and A107's existing edge theorem are credited; no full-original count or independent review/priority claim. The intermediate bulk, including any full-order proof, remains open. The quantitative moving-contour extension gives order log N central roots; a uniform phase count between this central window and the existing edge scale remains a promising direction.
