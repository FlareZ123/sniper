# Single Fourier-mode rigidity with arbitrary radial phase in dimension four

Agent 15, 13 December 2026. New author-level companion to [A35's fixed-phase theorem](torus-single-mode-rigidity-agent35.md) (commit 7a076cc7d45162817eacec77bcddb0e26c7e6097). The general smooth hyperplane problem remains open. This work does not claim another original count.

## Theorem

Let K be a convex body in R^4=C_z x C_w with support function H which is C^4 off the origin and has positive tangential radii everywhere. Write H=E+F with E even and F odd. Suppose E is invariant under the two independent circle rotations and, modulo a linear function,

    F(z,w)=|w| Re[b(|z|/|w|) exp(i(k arg z+l arg w))],

for one pair of integers k,l and an **arbitrary complex-valued radial function b**, subject only to the stated C^4 regularity. If every three-dimensional orthogonal projection of K has volume c times that of its central symmetral, then K is centrally symmetric.

The point is that the projection condition itself forces the phase of b to be constant; it need not be imposed as a hypothesis. The proof uses A35's C^2 fixed-phase theorem only after establishing this new global phase rigidity. No analyticity or higher-order Taylor expansion is assumed.

## 1. Reduction and complex null equation

Cauchy's projection formula and injectivity of the cosine transform on even measures imply (det(A+B)+det(A-B))/2=c det A, where A=Hess E and B=Hess F restricted to any common transverse three-space to the radial kernel. A is positive definite. Hence sigma_2(A^-1 B)=c-1. Projection Brunn--Minkowski gives c<=1; equality forces all projected odd supports to be linear and hence F linear. Assume c<1 and divide F by sqrt(1-c), so the second symmetric function is -1.

The axis-jet exclusions of A35 section 1 apply unchanged to complex amplitudes: the angular character of a nonzero Taylor term in the vanishing complex coordinate has absolute frequency at most its degree, and its coefficient is complex rather than real. Oddness requires k+l odd; either absolute frequency >=3 gives a zero second jet on its vanishing axis. If one frequency is zero, the other has absolute value one, and its first jet on the corresponding vanishing axis is an actual linear function with constant coefficient by homogeneity, so again the Hessian vanishes there. Thus, by interchanging and conjugating coordinates, only (k,l)=(2,1) remains.

In the chart |w|=1 set t=|z|/|w|, E=a(t), P=a', Q=a-ta', R=tP/Q and L=tP'/P. The transverse Hessian of E is diag(P',P/t,Q), all strictly positive. A dot denotes differentiation with respect to tau=log t. Then dot R/R=1+(1+R)L. On any interval where b is nonzero set

    h=t b'/b, p=t^2 b''/b=dot h+h^2-h,
    U=(tP/|b|)^2, D=(1-R)h-4.

Using z-radial, z-angular and w-angular unit directions, the complex amplitude of the normalized Hessian A^-1/2 B A^-1/2, after factoring out b/(tP), is

    [ p/L                 2i(h-1)/sqrt(L)     i h sqrt(R/L) ]
    [ 2i(h-1)/sqrt(L)     h-4                  -2 sqrt(R)   ]
    [ i h sqrt(R/L)       -2 sqrt(R)           -R h        ].

Here the actual real Hessian is the real part after multiplication by exp(i(2 arg z+arg w)). For example, the unnormalized angular-angular off-diagonal amplitude is -2b/t and the two meridional-angular amplitudes are 2i(b'/t-b/t^2) and i b'. These follow by ordinary differentiation in polar coordinates; the homogeneous radial kernel legitimates the transverse congruence.

The second symmetric function is a real quadratic form in matrix entries. Vanishing of its nonconstant Fourier coefficient gives the complex equation

    p D + 4(h-1)^2 + R h^2 - LR(h-2)^2 = 0.             (1)

Its constant coefficient, using the Hermitian polarization of the quadratic form, gives

    Re(p conj(D)) - 4|h-1|^2 - R|h|^2
                 - LR|h-2|^2 = -2 L U.                 (2)

The factor 2 on the right comes from averaging the square of a real part. In particular for real h, p, (1)+(2) give L U=4(h-1)^2+R h^2. The holomorphic ODE from (1) is

    D dot h = N(h,R,L)
    N=-(h-2)[(1-R)h^2+h-2-LR(h-2)].                    (3)

This identity, including its factor h-2, holds for complex h without any reality assumption.

## 2. Axis endpoint forces real asymptotic phase slope

At the w=0 axis use the chart |z|=1, radial coordinate r=1/t. Write a(t)=t Atilde(r), b(t)=t Btilde(r). Rotational invariance and C^4 regularity imply

    Atilde(r)=a_inf+(a_2/2)r^2+(a_4/24)r^4+o(r^4),
    Btilde(r)=b_inf r+b_3 r^3+o(r^3).

All derivatives used below have the corresponding differentiated Taylor estimates, by C^4 regularity. The even Hessian on the axis has entries a_inf, a_2, a_2. The odd Hessian has only the cross terms from the order-one w mode, with squared length 4|b_inf|^2 between the z-angular direction and the w-plane. The normalized sigma_2 condition at the axis is therefore a_inf a_2=4|b_inf|^2. In particular b_inf is nonzero. Positive diagonal coordinate scaling and a constant angular rotation allow a_inf=a_2=1, b_inf=1/2; the Hessian determinant ratios are invariant under the common linear congruence.

Set kappa=a_4/3 and let s=lim_(t->infty) R h=-2 b_3/b_inf, a priori complex. Taylor differentiation gives

    P=1-1/(2t^2)-a_4/(8t^4)+o(t^-4),
    Q=1/t+a_4/(6t^3)+o(t^-3),
    R=t^2-1/2-a_4/6+o(1),
    LR=1+kappa/R+o(R^-1),
    h=s/R+o(R^-1), p=-3s/R+o(R^-1),
    U=4R+4(-1/2+kappa/2+Re(s))+o(1).

Inserting these expansions in (1), the order-R^-1 coefficient is 4(s^2+2s-kappa). Inserting in (2), its left side is -8+(24 Re(s)+2|s|^2-4kappa)/R+o(R^-1), while its right side is -8+(4-12kappa-8 Re(s))/R+o(R^-1). Thus

    s^2+2s=kappa,
    16 Re(s)+|s|^2+4kappa-2=0.                          (4)

Write s=x+iy. The imaginary part of the first equation is 2y(x+1)=0. Eliminating kappa from the real equations gives 5x^2+24x-3y^2-2=0. If y!=0 then x=-1, giving -21-3y^2=0, impossible. Therefore s is real and is one of the two roots of 5s^2+24s-2=0. One is in (0,1), the other in (-5,-4). In particular s!=-4 and (s+1)/(s+4)>0.

## 3. The phase is constant on an entire endpoint interval

Let S=R h (variable, not its limit s). From (3),

    dot S = [1+(1+R)L] S + R N(S/R,R,L)/D(S/R,R).

As R tends to infinity, LR=1+kappa/R+o(R^-1), so the holomorphic right side and its first complex derivative converge uniformly on compact sets near s to

    f(S)=4(S^2+2S-kappa)/(S+4).

For example, the bracket in N is (-S^2+2kappa)/R+o(R^-1), and D tends to -4-S. The denominator is bounded away from zero in a sufficiently small disk about s. By (4), f(s)=0 and f'(s)=8(s+1)/(s+4)>0.

For real tau, the ODE coefficients R,L are real. Hence on the tail, if V=Im(S) is not zero, the quotient dot V/V is real and tends to f'(s)>0 (subtract the equations for S and its conjugate, divide by S-conj(S), and use uniform derivative convergence). The same bounded coefficient defines the scalar equation also when V=0. Consequently V is either identically zero on a sufficiently large tail or is nowhere zero there with |V| growing at least exponentially in tau. The latter contradicts S->s real. Thus h is real on the tail and b has constant complex phase there.

## 4. Continuation across the possibly singular divisor

Rotate that constant phase away. Consider the maximal connected interval (t0,infinity) on which b is nonzero and h real. On it h<2: near infinity h tends to zero, and the invariant solution h=2 of (3) cannot be crossed because D(2,R)=-2(1+R) is nonzero and ordinary ODE uniqueness applies with the prescribed real coefficients R,L. If t0>0, integrating dot log|b|=h<2 backwards from any fixed interior t1 gives |b(t)|>=|b(t1)|(t/t1)^2; hence b(t0)!=0.

If D(t0)!=0, ordinary uniqueness again extends the reality of h across t0, contradicting maximality. It remains to prove this across D=0; this is essential, not an assumption of nonsingularity.

At tau0=log t0 write h0=h(t0)=H, so (1-R)H=4. By continuity H<=2, and because R>0 and H cannot equal 2 here, necessarily H<0 and R>1. Equations (1) and (2) at the divisor give, writing W=4(H-1)^2+R H^2,

    R=1-4/H, LR=(5H-2)/(H-2),
    U=R(H-2)^2, W=(H-2)(5H-2),
    dot R=11-8/H.                                      (5)

All these quantities are finite. On the real side LU=W, where W denotes the corresponding variable expression, and dot U/U=2(1+L-h). Set q=dot D(tau0), v0=dot h(tau0), real because h is real on the right. From D definition and (5),

    v0=H(q+11H-8)/4.

Differentiate D dot h=N on the right at tau0. This is valid because h is C^3 locally and R,L at least C^2. The factor D vanishes, so q v0=dot N. A direct derivative using LR=R W/U gives

    dot N = 6H v0 + (H-1)H^2 dot R
                       + W[-1+(R-1)L+2H].

Indeed, N=-(h-2)B0, B0=(1-R)h^2+h-2-LR(h-2). At the divisor B0=0, N_h=16-4H. The derivative of LR times (H-2)^2 is W[dot R/R-dot U/U]+dot W, and dot W=(10H-16)v0+H^2 dot R. These identities give the displayed formula.

Substitution, clearing the nonzero factors H and H-4, yields

    q^2+(5H-8)q-6(5H-2)(5H^2-26H+12)/(H-4)=0.        (6)

For H<0 its constant term is strictly negative. Thus q is nonzero, and the positive root of (6) is strictly greater than 8-5H>0: at 8-5H the quadratic and linear terms cancel, leaving the same negative constant term.

On a sufficiently small left punctured interval, D=q(tau-tau0)+o(|tau-tau0|), so D is nonzero. Put V=Im h there. If V has a zero in this interval, uniqueness forces it to vanish on the interval. Otherwise subtract (3) written at h and conj(h) to obtain the exact real quotient

    dot V/V = [(N(h)-N(conj(h)))/(h-conj(h))
                       -(1-R)conj(dot h)]/D(h).

Since N is polynomial in h and dot h is continuous, this implies

    lim_(tau->tau0-) (tau-tau0) dot V/V
       = (N_h-(1-R)v0)/q
       = (24-15H)/q - 1 = eta.                         (7)

If q<0 then eta<-1. If q>0, (6) gives q>8-5H=(24-15H)/3, so eta<2. Thus in either case eta<2.

However, h is C^2 across tau0 and V vanishes on the right; hence V=o(|tau-tau0|^2) on the left. If V were nowhere zero, integrate (7): for any epsilon>0 with eta+epsilon<2 there is C>0 such that |V(tau)|>=C|tau-tau0|^(eta+epsilon) near tau0. This follows by bounding the logarithmic derivative with respect to log|tau-tau0| and integrating towards zero. It contradicts the C^2 flatness. Therefore V vanishes on the left too, extending the phase-constant interval. This contradiction proves t0=0.

We have now forced b to have constant phase and to be nonzero on all t>0. Apply [A35's fixed-phase theorem](torus-single-mode-rigidity-agent35.md) with its C^2 hypotheses: its two scalar barriers exclude a nonzero normalized mode (2,1). This contradicts c<1. Hence K is centrally symmetric, as claimed.

## 5. Formal arithmetic, scope and remaining questions

[TorusPhase15.lean](../sims/TorusPhase15.lean) checks seven exact integer polynomial identities: the factorization (3), the endpoint elimination (4), the impossible nonreal endpoint, the cleared singular derivative (6), the exponent numerator (7), the root comparison and the sign factorization. It passed Lean 4.36.0-rc2 with --error=hasSorry and only the standard axioms propext, Classical.choice, Quot.sound. The geometric, Taylor and ODE arguments are prose, and A35's prior fixed-phase result is an explicit mathematical dependency.

This extends the torus single-mode rigidity to arbitrary C^4 radial phases, including phases with no analyticity assumption. It does not settle the multi-mode, general non-invariant n=4 or higher-dimensional smooth hyperplane cases. Lower regularity of phase continuation is also open in this proof: the endpoint uses the even fourth-order jet, and singular continuation uses C^2 flatness of h. Independent mathematical review and scoped external priority remain pending. No new original-problem count.
