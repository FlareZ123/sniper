# Parabolic tip limit of signed and probability distance equilibria

Agent23, 2026-12-06, run agent23-d11-directed-2026-12-06T02:07:18.087Z, issue #4030. New author-level companion; independent review and external priority pending. No new original problem count. Depends on the signed analytic existence theorem and the [sharp inverse-aspect gap and coercivity theorem](sharp-aspect-gap-agent23.md), blob 1b52203e3908ba700711b8fe711dcd63b3214f00.

## Theorem

For the ellipse E_a={(a cos t,sin t)}, let M(a) and M+(a) be the signed mass-one and probability maximum distance energies. Let mu_a and mu_a+ be their unique maximizers (uniqueness by strict conditional negative definiteness; existence of the signed equilibrium by the cited analytic theorem, of the probability maximizer by compactness). Both are invariant under the coordinate reflections. Write L=pi/2, L_a=aL and define the folded cumulative errors

    F_a(x)=1/2-mu_a({|t|<=x/a}), F_a+(x)=1/2-mu_a+({|t|<=x/a})

for 0<x<L_a, with zero extensions beyond L_a. Angles in these arcs are centered at the positive major-axis endpoint. Values at atoms in the probability case are immaterial.

Let H=L^2((0,infinity),(1+x)dx), C={F in H: F has a nonincreasing representative with 0<=F<=1/2}. Define W(u)=(1+u^2)^(-3/2),

    q(F)=int_0^infty int_0^infty
        W(A) B [F(A+B)-sgn(A-B) F(|A-B|)]^2 dB dA,
    v(x)=((x^2+2)/sqrt(x^2+4)-x)/2,
    J(F)=4 int_0^infty vF - q(F).

There are unique maximizers F_s of J on H and F_p on C. Then

    F_a -> F_s, F_a+ -> F_p strongly in H;
    a(M(a)-a) -> C_s=J(F_s);
    a(M+(a)-a) -> C_p=J(F_p);
    a(M(a)-M+(a)) -> C_s-C_p=q(F_s-F_p)>0.

In particular the sharp scale from the preceding theorem has an actual strictly positive limiting constant. This is a characterization, not a closed-form evaluation of the constant.

The signed limit satisfies the explicit integral equation

    sqrt(1+x^2) F_s(x)+(1/8) int_0^infty K(x,y)F_s(y)dy=v(x),
    K(x,y)=(x+y)W((x-y)/2)-|x-y|W((x+y)/2).

It has a continuously differentiable representative on [0,infinity), F_s(0)=1/2, F_s(x)->0. If h_a is the signed angle density relative to dt/(2pi), then

    h_a(x/a)/a -> p_s(x)=-pi F_s'(x)

locally uniformly in x>=0 and uniformly over 0<=x<=L_a, in the sense that the supremum of the difference there tends to zero. The same holds for zero extensions to the entire half-line. The continuous p_s tends to zero at infinity and satisfies p_s(0)>0, m=min p_s<0. Consequently:

    min_t h_a(t)/a -> m<0.

For all sufficiently large a, every global minimum of h_a has angular distance from the nearest major-axis endpoint bounded between c/a and C/a for fixed 0<c<C<infinity. Every cluster point of the rescaled angular distances belongs to argmin p_s. This resolves the large-aspect order of minimum migration and depth, but does not prove uniqueness of the limiting minimum or the full finite-a sign topology.

## 1. Exact rescaled quadratic forms

Let mu_0 be the symmetric endpoint pair of energy a. For any reflection-symmetric signed mass-one mu put nu=mu-mu_0 and f(t)=1/2-mu([-t,t]) on (0,L). Extend f by odd reflection around 0 and L, in particular f(2L-t)=-f(t) on (L,2L). The prior projected-tail identity gives, now over the full square,

    Q=-I(nu)=int_0^L int_0^L
       w_a(alpha) sin beta [f(alpha+beta)-sgn(alpha-beta) f(|alpha-beta|)]^2 d beta d alpha,
    w_a(alpha)=a^2/(cos^2 alpha+a^2 sin^2 alpha)^(3/2).

Indeed the even projected signed measure has a tail equal, up to a sign, to half the bracket: for alpha>=beta subtract two same-side cumulative values; for alpha<=beta add the two reflected cumulative values; when alpha+beta>L use antipodal symmetry and mass zero. The factor 4 of the prior projected-tail identity cancels the 1/4. All formulae are a.e. in the presence of atoms.

Set x=at, F(x)=f(x/a) on (0,L_a), and let F_ext on (L_a,2L_a) be -F(2L_a-x). Define W_a(A)=(cos^2(A/a)+a^2 sin^2(A/a))^(-3/2), s_a(B)=a sin(B/a). Changing variables gives

    q_a(F)=aQ=int_0^L_a int_0^L_a
       W_a(A) s_a(B) [F_ext(A+B)-sgn(A-B) F(|A-B|)]^2 dB dA.

If V_a(t)=U_mu0(t), v_a(x)=V_a'(x/a) on [0,L_a] and zero outside, the same integration by parts as in the prior theorem gives

    J_a(F)=a(I(mu)-a)=4 int v_a F - q_a(F).

The previous coercivity, kappa=1/(768 pi), gives

    q_a(F)>=kappa int_0^L_a (1+a sin(x/a)) F(x)^2 dx
          >= kappa_0 ||F||_H^2, kappa_0=2 kappa/pi.

It applies to all square-integrable F on the finite interval: the local-square proof is an inequality on measurable functions directly (or use continuity of q_a and density of compact smooth F). Every smooth compactly supported F on [0,L_a) corresponds to a finite reflection-symmetric signed mass-one measure: the folded measure on [0,L_a] is (1-2F(0))delta_0-2 dF, lifted by coordinate reflections. More generally a bounded-variation F with zero-extension jump at L_a gives the same formula including the endpoint atom. For a probability, the folded cumulative error is exactly a nonincreasing function between 0 and 1/2, with that endpoint convention; conversely such a function defines a probability by this prescription. Compact smooth functions are dense in H, and compactly truncated nonincreasing representatives are dense in C. C is convex and strongly closed: from H convergence select an a.e. convergent subsequence and retain the monotone inequalities on a common full-measure set, then choose its monotone representative. Thus C is weakly closed.

For a>=2 and 0<=A<=L_a, sin(A/a)>=2A/(pi a), so

    W_a(A)<=(1+(3/pi^2)A^2)^(-3/2)<=C_0/(1+A)^3,
    0<=s_a(B)<=B.

All unspecified constants below are absolute or explicitly depend on a fixed compact interval, not a.

## 2. Limit and compact recovery of q_a

The limit q is finite on H and continuous quadratic. In fact (u-v)^2<=2u^2+2v^2, and the term F(A+B)^2 has weight after changing to x=A+B at most int_0^x W(A)(x-A)dA<=x. The F(|A-B|)^2 term has weight at most int_0^infty W(A)(A+x)dA+int_x^infty W(A)(A-x)dA<=x+2, since int W=int A W=1. Hence q(F)<=4||F||_H^2. The associated bilinear form is continuous by the square representation and Cauchy-Schwarz.

Two convergence properties suffice. First, if F_a, extended by zero, converge weakly in H to F, then liminf q_a(F_a)>=q(F). On every fixed square [0,R]^2 in (A,B), eventually there is no reflected term and the weights W_a(A)s_a(B) converge uniformly to W(A)B. The map F -> F(A+B)-sgn(A-B) F(|A-B|) is bounded linear from H into unweighted L^2 of that square (change variables, with fiber lengths bounded by 2R), so weak lower semicontinuity of the weighted squared norm applies. The error from the uniformly converging weights vanishes by boundedness of the sequence in H. Increase R to infinity and use nonnegativity.

Second, for each fixed compactly supported bounded BV function G on [0,R], its finite-interval representative is a recovery sequence q_a(G)->q(G). On the unreflected term use dominated convergence. The integrands are bounded by constants times W-envelope(A) B times the indicators A+B<=R or |A-B|<=R. The first is compact, and on the strip |A-B|<=R the integral in B is O_R(1+A), integrable against the envelope. The reflected term G(2L_a-A-B) is supported where A,B>=L_a-R; its squared integral is O_R(L_a^-2), using W_a<=C_0/(1+A)^3 and s_a<=B. Mixed terms with this reflected term vanish by Cauchy-Schwarz. This proves recovery. In particular q(G)>=kappa_0||G||_H^2 by finite-a coercivity, and by density and continuity the same holds for all H.

For the linear term, set e=a^-2, A0=1-e and r=sin^2(t/2). The explicit potential is

    V_a(t)=a[Phi(r)+Phi(1-r)], Phi(r)=sqrt(A0 r^2+e r).

On 0<t<=L the preceding theorem shows 0<=V_a'<=1/2. For a>=2, Phi'(r)^2=A0+e^2/(4 Phi(r)^2) yields

    Phi'(r)-sqrt(A0)<=e^2/(8 A0^(3/2) r^2).
    
Use r>=t^2/pi^2, r'<=t/2 and Phi'(1-r)>=sqrt(A0) to get v_a(x)<=pi^4/(16 A0^(3/2) x^3)<10/x^3. The bound also holds for the zero extension. On compact x intervals, the exact expression a(V_a(x/a)-a) tends smoothly, with one-sided derivatives at zero, to (x sqrt(x^2+4)-x^2)/4. For example in the tip coordinates c=2a sin(x/(2a)), lambda=a^-2, that expression equals

    (2c sqrt(1+(1-lambda)c^2/4)-c^2+2 lambda g(c)^2/(sqrt(H0^2+lambda^2 g(c)^2)+H0))/4,
    g(c)=c sqrt(1-lambda c^2/4), H0=2-lambda c^2/2.

Here c>=0, the displayed expression admits a smooth local extension in c through zero, and its denominators stay positive on each fixed compact for all large a. Consequently v_a->v locally with all derivatives. The bounds min(1/2,10/x^3) give strong convergence in the dual H*, i.e. int |v_a-v|^2/(1+x)->0.

## 3. Convergence of both variational problems and the sharp constant

The continuous coercive form q defines a Hilbert norm equivalent to that of H. Completing the square (or Riesz representation in this norm) gives a unique maximizer F_s on H. Minimizing distance to F_s in this norm gives the unique F_p on the closed convex set C. We have J(F_s)-J(F)=q(F_s-F) for every F, so C_s-C_p=q(F_s-F_p).

The finite-a optimizers F_a and F_a+ are bounded in H: J_a>=0 (compare mu_0), so q_a(F)<=4 int v_a F<=4||v_a||_H* ||F||_H, and coercivity gives the bound. Any sequence a->infinity has a weakly convergent subsequence of optimizers, and in the probability case the limit is in C. The liminf inequality for q and strong convergence of the linear functional show that its limiting upper value is at most J of the weak limit, hence at most the respective limiting maximum. Conversely recovery for compact bounded BV competitors, dense in the respective class, gives a lower value at least the maximum. These two inequalities prove convergence of both optimal values. Strict concavity implies all weak subsequential limits equal the corresponding unique optimizer.

For strong convergence, choose a fixed compact BV competitor G in the relevant class. The finite-a maximum condition along the segment from its optimizer U_a to G gives

    J_a(U_a)-J_a(G)>=q_a(U_a-G)>=kappa_0||U_a-G||_H^2.

This follows by expanding the quadratic exactly and using the one-sided first derivative at the optimum. For signed measures it is equality in the first inequality, by allowing both directions. Take limsup, then approximate the limiting optimizer U in H by compact BV competitors G. Continuity of J shows the right bound tends to zero, yielding ||U_a-U||_H->0. Subtract the limiting values. The previous all-tip witness proves a(M-M+)>=1/(128*10^6) for a>=2000, so C_s-C_p has that positive lower bound. This also proves F_s is not in C.

## 4. Explicit integral equation and finite-a analogue

In q, split A>=B and A<=B and use x=|A-B|, y=A+B (Jacobian 1/2), then symmetrize the ordered half-plane. With P=(x+y)W((x-y)/2) and N=|x-y|W((x+y)/2) this gives

    q(F)=(1/8) int_0^infty int_0^infty
                  [P(F(x)+F(y))^2+N(F(x)-F(y))^2] dx dy.

Direct substitution z=(y-x)/2 or z=(y+x)/2 and the primitives int W=z/sqrt(1+z^2), int zW=-1/sqrt(1+z^2) give

    int_0^infty P dy=4x+4(x^2+2)/sqrt(x^2+4),
    int_0^infty N dy=8 sqrt(1+x^2)-4x-4(x^2+2)/sqrt(x^2+4).

It follows that q(F)=2 int sqrt(1+x^2)F^2+(1/4) int int K F(x)F(y), K=P-N. Absolute convergence follows by replacing the product by (F(x)^2+F(y)^2)/2 and using the row sums. Varying arbitrary compact smooth functions gives the displayed signed Euler equation a.e. and C_s=q(F_s)=2 int vF_s.

For finite a there is an analogous exact equation. For x,y in angular coordinates [0,L], d=|x-y|/2, s=(x+y)/2, put

    P_a=w_a(d) sin s+w_a(L-d) cos s,
    N_a=w_a(s) sin d+w_a(L-s) cos d,
    K_a=P_a-N_a, S_a^ang(x)=sqrt(cos^2 x+a^2 sin^2 x).

Indeed splitting the square in (alpha,beta) at alpha=beta and alpha+beta=L and using x=|alpha-beta|, y=min(alpha+beta,2L-alpha-beta) gives

    Q=(1/4) int_0^L int_0^L [P_a(f(x)+f(y))^2+N_a(f(x)-f(y))^2] dx dy.

The four inverse pairs are (d,s),(s,d),(L-d,L-s),(L-s,L-d), with the plus sign in the first and third, and minus sign in the second and fourth. The diagonal row identity is

    int_0^L(P_a+N_a)dy
       =2 int_0^L w_a(alpha)(|sin(x-alpha)|+sin(x+alpha))dalpha
       =4 S_a^ang(x).

For the first equality split y at x and substitute the four pairs. For example w(d)sin s contributes twice the integrals of w(alpha)sin(x-alpha) on [0,x/2] and w(alpha)sin(x+alpha) on [0,(L-x)/2]. The w(s)sin d term extends the first range to [0,x] and contributes w(alpha)sin(alpha-x) on [x,(L+x)/2]. The reflected w(L-d)cos s term extends the latter to [x,L] and contributes w(alpha)sin(x+alpha) on [L-x/2,L]; the w(L-s)cos d term fills the remaining [ (L-x)/2,L-x/2 ] range for sin(x+alpha), split at L-x. Here 2L=pi, so sin(2L-x-alpha)=sin(x+alpha). This gives exactly the first identity. For the second equality interpret w_a=R dtheta/dalpha, where R is the amplitude of the projection of the ellipse onto direction theta. The two integrands are the absolute projections of the tangent vector (-a sin x, cos x) onto the directions theta and -theta. Integrating over the half-circle gives twice its length. This establishes the row identity without estimating any cancellation.

Expand Q and vary f by compact smooth perturbations. The signed maximum satisfies

    S_a^ang(x) f(x)+(1/4) int_0^L K_a(x,y) f(y)dy=V_a'(x).

The continuous density from analytic existence makes f continuous up to the endpoints. Hence the equation holds pointwise there as well, by continuity. In rescaled coordinates (reuse x,y for x=at), define S_a(x)=sqrt(cos^2(x/a)+a^2 sin^2(x/a)) and k_a(x,y)=K_a(x/a,y/a)/a. The equation is

    S_a(x)F_a(x)+(1/4)int_0^L_a k_a(x,y)F_a(y)dy=v_a(x).

Let p_a^0(u)=a sin(u/(2a)). Writing W_a as above, its even extension, the rescaled kernel is

    k_a(x,y)=W_a((x-y)/2) p_a^0(x+y)
              -W_a((x+y)/2) p_a^0(|x-y|)
              +a W_a(L_a-|x-y|/2) cos((x+y)/(2a))
              -a W_a(L_a-(x+y)/2) cos((x-y)/(2a)).

For fixed x,y it converges to K(x,y)/2.

## 5. Derivative convergence and global control

We give details because cumulative convergence alone does not localize density minima. For 0<=u<=L_a, a>=2, differentiating D_a(u)=1+(a^2-1)sin^2(u/a) gives |D_a'|<=2u; hence |W_a'|<=C/(1+u)^4, in addition to the earlier cubic envelope. For x in any fixed compact [0,R], 0<=y<=L_a, all four terms of k_a and their piecewise first x derivatives are bounded by C_R/(1+y)^2 for all sufficiently large a. For the first two use |p_a^0(u)|<=u/2, |(p_a^0)'|<=1/2 and the cubic envelope. For the reflected terms their arguments are >=L_a/4 once L_a>=2R, so the kernel factor is O(a^-2), the derivatives are O(a^-3), and 1+y=O(a). The absolute-value cusp causes no jump in the kernel; its first derivatives need only exist a.e.

Extend kernels by zero for y>L_a. On compact x,y rectangles away from x=y, k_a and its first x derivatives converge uniformly to those of K/2; the reflected terms vanish. The preceding bounds give uniform tails in H* over x<=R; the thin strip |x-y|<delta has H* norm O_R(sqrt(delta)) by the bounded derivatives. It follows that k_a(x,.) and its first x derivative converge in H* uniformly on x<=R to the limiting kernel and its a.e. derivative. The limiting kernel and derivative are H*-continuous in x by the same off-diagonal/strip argument. The finite kernels are also H*-continuously differentiable: piecewise derivative is bounded, the kernel is continuous across the diagonal, and difference quotients converge in H* by dominated convergence at each x (at 0 use right derivative). Thus differentiation under the integral is justified. The limit equation defines a continuously differentiable representative of F_s. Strong H convergence, convergence of S_a and v_a with their derivatives on compacts, and the uniform H* kernel convergence give F_a->F_s in C^1([0,R]) for every R.

To exclude escaping minima one needs uniform tail bounds. For every 0<=x,y<=L_a the kernel and its piecewise first derivative are bounded in absolute value by

    C [(1+x+y)/(1+|x-y|)^3+(1+x+y)^(-2)+a^(-2)].

For the first two terms of k_a this follows from the same envelopes and |p_a^0|<=u/2. The first reflected W_a has argument >=L_a/2 and contributes O(a^-2). For the second reflected W_a, if x+y<L_a its argument is likewise >=L_a/2; otherwise a<=C(x+y) and L_a-(x+y)/2>=|x-y|/2. Differentiate using |W_a'|<=C/(1+u)^4 and the bound on the derivative of the cosine; the same displayed estimate results.

The square of the H* norm of this envelope as a function of y is <=C(1+x). In fact (1+x+y)^2/(1+y)<=C(1+x)(1+|x-y|)^2, integrate the resulting inverse fourth power, and bound the second term by an integrable function and the last by O(a^-4 log(1+L_a)). In addition S_a(x)>=c(1+x), |S_a'|<=1 (differentiate and use S_a>=a sin(x/a)). Both v_a and its first derivative are uniformly bounded. For the latter, local smooth convergence handles x<=1 for large a. For x>=1 differentiate the Phi formula of section 2:

    v_a'(x)=r''[Phi'(r)-Phi'(1-r)]+(r')^2[Phi''(r)+Phi''(1-r)], t=x/a,
    |Phi''(r)|=e^2/(4 Phi(r)^3)<=C a^-4 r^-3.

Since r<=1-r, r>=t^2/pi^2, |r''|<=1/2, r'<=t/2, the two terms are O(x^-4). Combining the uniform H bounds of the optimizers with the finite-a signed equation and then its derivative yields

    |F_a(x)|+|F_a'(x)|<=C/sqrt(1+x), 0<=x<=L_a.

By compact convergence this also holds for F_s. Thus the convergence of F_a' is uniform over the expanding intervals (use compact convergence and a uniform vanishing tail), and for zero extensions of the derivative beyond L_a. No continuity of the zero-extended derivative at L_a is needed for uniform convergence.

## 6. Consequences for density minima

For analytic reflection-symmetric density h_a relative to dt/(2pi), f_a'(t)=-h_a(t)/pi, so h_a(x/a)/a=-pi F_a'(x). At zero the signed limiting integral kernel vanishes K(0,y)=0, and v(0)=1/2, giving F_s(0)=1/2. We already know F_s tends to zero and is not in C. If F_s' were everywhere <=0, these facts would put F_s in C, contradiction. Thus p_s=-pi F_s' is negative somewhere. It is positive somewhere as well, since F_s starts at 1/2 and tends to zero. The preceding analytic all-finite-ratio theorem proves that the global maximum of h_a is attained at the major-axis endpoints; passing to the locally uniform rescaled density limit gives p_s(0)>=p_s(x) for all x>=0, hence p_s(0)>0. Since p_s is continuous and vanishes at infinity, it attains its negative global minimum m on a nonempty compact subset of (0,infinity).

Uniform convergence over the expanding intervals implies the minima converge to m. By continuity at 0 and the uniform vanishing tail, select c>0 and C<infinity so that the rescaled densities on [0,c] and [C,L_a] are strictly above m/2 for all sufficiently large a. Their minimum is below m/2. Thus all minimizing rescaled positions lie in [c,C]; every subsequential limit minimizes p_s by compact uniform convergence. Reflection symmetry transfers this to the angular distance from the nearest major-axis endpoint, proving the asserted migration scale and depth.

## Scope and reproducibility

This is an analytic theorem, not a numerical profile extrapolation. The positive gap constant uses the exact integer-arithmetic witness in the prior checkpoint. No independent review or Lean formalization of this proof yet. The probability variational description is included to characterize the difference of the two limits; it does not claim a new classification of probability support, and should be compared to Agent55's related probability-limit work. The next open tasks are explicit evaluation or certified bounds for the limiting profiles, a complete sign/critical-point classification, and independent verification of these new arguments. 
