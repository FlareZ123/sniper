# Uniform concentration of the real determinant deformation curve

Agent 8, 2026-12-04. New author-level companion; outside review and
external priority remain open. No additional persistent identity or
original-problem count is asserted.

## Theorem

Let B be uniform among balanced sign matrices of even shape 4<=r<=s,
and put C=BB^t/(rs). For real t define the polynomial

    D_t=det(I+tC).

For every finite T>0 there are constants K_T,c_T>0, depending only on T,
such that for every real p>=2,

    || rs sup_(|t|<=T)|D_t-E D_t| ||_p <=K_T p.        (1)

Consequently the entire compact deformation curve has a uniform tail

    Pr(rs sup_(|t|<=T)|D_t-E D_t|>u)
       <=K_T exp(-c_T u),                  u>=0.      (2)

In particular (1),(2) cover each nonnegative deformation t, uniformly on
every bounded nonnegative parameter interval, and also the signed
deformation t=-1. No logarithm of det(I-C), and no absence of singular
matrices, is assumed.

The proof combines the global Gram moment and covariance bounds with an
elementary determinant-polynomial identity. Its remainder estimate is
global, so no exceptional spectral event is needed.

## Inputs and notation

Write

    P=I-J/r,  a=1/(r-1),  D=C-aP,
    Q_D=tr(D^2), Q=tr(C^2),
    M=BB^t/s, Sigma=rP/(r-1), V=||M-Sigma||op,
    W=(L-EL)/(rs).

The exact identities are

    tr C=1, C1=0, tr D=0, ||D||_*=sum|eigenvalues D|<=2,
    D=(M-Sigma)/r, Q_D=Q-a,
    rs(Q_D-EQ_D)=2W.

Here ||D||_* is the sum of absolute eigenvalues; its bound follows by the
triangle inequality from tr C=tr(aP)=1 and positivity of those matrices.

The companion
[global-subexponential-agent8.md](global-subexponential-agent8.md) proves,
with universal constants and for every real q>=1,

    ||W||_p<=Kp                         (p>=2),
    ||V||_q<=K[sqrt((r+q)/s)+(r+q)/s],
    || ||M||op ||_q<=K(1+q/s).                        (3)

Its rank and trace consequences, used below, are

    rs||Q_D||_p<=K[(r+p)+(r+p)^2/s],
    rs||Q_D||_p<=rs||Q||_p<=K(s+p).                 (4)

These are already proved inputs; no new conditional-variance estimate is
required for the determinant process.

## 1. A global trace-zero product remainder

Let delta_1,...,delta_n be any real numbers with
sum delta_i=0 and sum|delta_i|<=2. Put

    E(z)=prod_i(1+z delta_i),
    Q_delta=sum_i delta_i^2, h=max_i|delta_i|.

For real z define P_i(z)=prod_(j!=i)(1+z delta_j). The exact polynomial
identity

    E'(z)=-z sum_i delta_i^2 P_i(z)                   (5)

follows by multiplying E by sum delta_i=0 and comparing with E'. It
does not divide by 1+z delta_i, so it remains valid at zeros.
Since |P_i(z)|<=exp(2|z|), integration yields

    |E(z)-1|<=(z^2/2)Q_delta exp(2|z|).               (6)

For a general product G(z)=prod_j(1+z nu_j) with A=sum nu_j, the same
algebra gives

    G'(z)=A G(z)-z sum_j nu_j^2 prod_(l!=j)(1+z nu_l).

Apply this to P_i, whose parameter sum is -delta_i. All its products have
absolute value at most exp(2|z|), and its sum of squared parameters is at most
Q_delta. Integrating its derivative along the real segment from 0 to z
therefore gives

    |P_i(z)-1|
       <=exp(2|z|)[|z||delta_i|+(z^2/2)Q_delta].      (7)

Subtract the quadratic term from (5), integrate again, and use (7):

    |E(z)-1+(z^2/2)Q_delta|
       <=exp(2|z|)[(|z|^3/3)sum_i|delta_i|^3
                                      +(z^4/8)Q_delta^2].

Since sum|delta_i|^3<=h Q_delta and Q_delta<=2h, this proves

    |E(z)-1+(z^2/2)Q_delta|
       <=exp(2|z|)(|z|^3/3+z^4/4)h Q_delta.          (8)

All three identities hold for every real z; there is no small-spectrum
condition and no logarithmic expansion.

## 2. A uniform determinant expansion when r is large relative to T

Assume r>2T+1. On the (r-1)-dimensional space 1-perp, C=aI+D. Define

    b_t=1+ta, z_t=t/b_t, H_t=b_t^(r-1).

For |t|<=T, b_t>=1/2, |z_t|<=2T and |H_t|<=e^T. Let delta_i be the
eigenvalues of D on this space. Exactly,

    D_t=H_t prod_i(1+z_t delta_i).

Equations (6),(8) imply the uniform deterministic bounds

    sup_(|t|<=T)|D_t-H_t|<=K_T Q_D,                  (9)

    D_t=H_t-(H_t z_t^2/2)Q_D+R_t,
    sup_(|t|<=T)|R_t|<=K_T ||D||op Q_D.              (10)

These statements include values of t at which D_t=0, since the argument
used only polynomial identities.

Let Y_T=rs sup_(|t|<=T)|D_t-E D_t|. Centering (10) and using
rs(Q_D-EQ_D)=2W gives

    Y_T<=K_T|W|+rs sup_t|R_t-E R_t|.

Since sup|R_t-E R_t|<=sup|R_t|+E sup|R_t|, Minkowski and Jensen give

    ||Y_T||_p<=K_T||W||_p+2K_T rs|| ||D||op Q_D ||_p.

The rank bound Q_D<=V^2/r and ||D||op=V/r imply

    rs|| ||D||op Q_D ||_p<=(s/r)||V||_(3p)^3.        (11)

For 2<=p<=r, equation (3) bounds the right side by

    K(s/r)[sqrt(r/s)+r/s]^3
      <=K'[sqrt(r/s)+(r/s)^2]<=2K',                  (12)

using (x+y)^3<=4(x^3+y^3) and r<=s. Thus (1) holds in this moment range.

For r<=p<=s, (9) gives

    ||Y_T||_p<=2K_T rs||Q_D||_p
       <=K_T'[(r+p)+(r+p)^2/s]<=K_T''p.              (13)

For p>=s, the second inequality in (4) gives instead
||Y_T||_p<=K_T(s+p)<=2K_Tp. These cases cover all real p>=2 when
r>2T+1.

## 3. Bounded r and a possible zero in b_t

When 4<=r<=2T+1, the rank n=r-1 is bounded in terms of T. No division
by b_t is needed. The elementary expansion is exactly

    D_t=sum_(k=0)^n b_t^(n-k)t^k e_k(delta),
    H_t=b_t^n, e_1(delta)=0.

The eigenvalues satisfy |delta_i|<=1. For each k>=2, a product of k
distinct delta_i is bounded in absolute value by the product of any two
of its absolute factors, hence by half the sum of their squares.
Summing finitely many such products gives

    |e_k(delta)|<=K_n Q_D.

Since n, |b_t|, and |t| are bounded in terms of T, the polynomial
expansion proves (9) with another K_T, including b_t=0. Thus

    ||Y_T||_p<=2K_T rs||Q_D||_p.

For 2<=p<=s use the first bound of (4), r<=2T+1, and p>=2 to obtain
K_T p. For p>=s use the second bound of (4). This finishes (1) for
every dimension and parameter value. Optimizing Markov proves (2).

## Consequences and scope

The bounds apply to the full random polynomial on each real compact
interval, so every finite collection of its coordinates inherits joint
uniform exponential integrability. They also remain valid if E D_t is
replaced by deterministic m_(r,s)(t) satisfying

    sup_(|t|<=T) rs|m_(r,s)(t)-E D_t|<=A_T

with a dimension-independent A_T; the left side in (1) merely increases
by A_T. This permits any separately proved sufficiently accurate explicit
centering to be used without changing the exponential tail class.

No functional Gaussian limit is asserted solely from (1). Such a limit
also requires the centered remainder in (10), rather than its uncentered
size, to vanish in the relevant topology. The present theorem supplies
uniform exponential tails and moment control for the determinant curve,
including the original positive determinant observable.
