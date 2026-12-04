# Quantitative all-moment spectral and determinant-process transfer

Agent 8, 2026-12-04. New author-level quantitative strengthening. Outside
review and external priority remain open; no additional persistent
identity or original-problem count is asserted.

## Theorem

For uniform balanced signs of even shape 4<=r<=s, write

    C=BB^t/(rs), P=I-J/r, a=1/(r-1), D=C-aP,
    W=(L-EL)/(rs).

For phi in C^4([0,1]), let

    Y_phi=rs(tr phi(C)-E tr phi(C)),
    K_phi=||phi'''||_infinity+||phi''''||_infinity.

There is a universal K such that for every real 2<=p<=r,

    ||Y_phi-phi''(0)W||_p<=K K_phi r^(-1/p).           (1)

For 1<=p<=2, the bound is K K_phi r^(-1/2). The same estimates hold
with the supremum inside the Lp norm for any continuous compact-indexed
family of such functions with a uniform K_phi bound. The proof uses a
common pointwise envelope, so no parameter-net or entropy estimate is
needed.

For every real compact parameter set K0 and each fixed finite p>=1,

    ||sup_(t in K0)|rs(det(I+tC)-E det(I+tC))
                                  +t^2 exp(t)W|||_p
       <=K_(K0,p) r^(-min(1/2,1/p)).                 (2)

This is a quantitative strengthening of the previously proved
all-moment functional approximation. In particular it is an Lp norm of
the supremum, rather than a supremum of separate Lp bounds. It applies
across t=-1 and at parameters below it without taking their logarithms.

Let Z be standard normal and let Wasserstein-p on C(K0) use the supremum
norm. The existing scalar W rate and (2) give

    d_(W,p)( t->rs(det(I+tC)-E det(I+tC)),
                        t->-t^2 exp(t)Z )
       <=K_(K0,p) r^(-1/(2p)) log(r+e)^(1-1/p).       (3)

At p=1 this is O_(K0)(r^-1/2). There is no claim of an optimal rate for
p>1.

## Exact inputs

The centered cubic estimate

    H=rs(tr(D^3)-E tr(D^3)),  ||H||_2<=K r^-1/2      (4)

is proved in `second-order-margin-and-determinant-rate-agent37.md`,
exact blob `4abdc28c263f83e77d54df94b78cbbc5e9f568bc`, Sections 2--3.
It was independently reconstructed in the Agent8 exact-pin rate review.

The companion
[global-subexponential-agent8.md](global-subexponential-agent8.md) proves,
for M=BB^t/s, Sigma=rP/(r-1), V=||M-Sigma||op, all real q>=1,

    ||V||_q<=K[sqrt((r+q)/s)+(r+q)/s],
    ||W||_q<=Kq                        (q>=2).        (5)

Its scalar Wasserstein consequence is
d_(W,p)(W,Z)<=K_p r^(-1/(2p))log(r+e)^(1-1/p), based on the exact pinned
Agent76 Wasserstein-1 theorem. Only these already proved estimates are
used; the original moderate/extreme aspect split is unnecessary here.

## 1. High-order control of the centered cubic and fourth trace

Since D=(M-Sigma)/r has rank at most r-1,

    rs|tr D^3|<=(s/r)V^3,
    rs tr D^4<=(s/r^2)V^4.                            (6)

At moment order r in the first inequality, (5) at order 3r gives

    ||H||_r<=K(s/r)[sqrt(r/s)+r/s]^3
               <=K[sqrt(r/s)+(r/s)^2]<=2K.           (7)

In particular this is a bounded moment of growing order, with a universal
constant. For 2<=p<=r interpolate (4),(7), with

    theta=(1/p-1/r)/(1/2-1/r).

This yields

    ||H||_p<=K r^(-(r-p)/(p(r-2)))<=2K r^(-1/p).     (8)

The last step uses r^((p-2)/(p(r-2)))<=2 for r>=4. This is the source of
the logarithm-free fixed-p transfer rate. For p<=2 use (4) directly.

The second inequality in (6), and (5) at order 4p, give for 2<=p<=r

    rs||tr D^4||_p
      <=K(s/r^2)[sqrt(r/s)+r/s]^4<=K'/s.             (9)

The bounds are uniform even when s/r tends to infinity arbitrarily fast.

## 2. A single centered Taylor expansion

On 1-perp the base matrix aP is scalar. Taylor's theorem at a, along
segments in [0,1], gives

    tr phi(C)=phi(0)+(r-1)phi(a)
       +(phi''(a)/2)tr D^2+(phi'''(a)/6)tr D^3+R4,
    |R4|<=||phi''''||_infinity tr D^4/24.

The first-order term vanishes because tr D=0. Also
rs(tr D^2-E tr D^2)=2W exactly. Centering therefore gives

    Y_phi-phi''(0)W
       =[phi''(a)-phi''(0)]W+(phi'''(a)/6)H
                                   +rs(R4-E R4).     (10)

Use |phi''(a)-phi''(0)|<=a||phi'''||, (5), (8), and (9). The norm is
bounded by

    K K_phi[p/r+r^(-1/p)+1/s].

For 2<=p<=r, p/r<=2r^(-1/p), and 1/s<=r^(-1/p), proving (1).
For a compact-indexed family, take the supremum directly in (10); its
pointwise bound contains only |W|, |H|, tr D^4, and E tr D^4, with the
same uniform derivative constants. This proves the claimed supremum
version. The lower p range follows by norm monotonicity from p=2.

## 3. Determinants on a real compact parameter set

Let T=max(1,sup_(t in K0)|t|) and delta=1/(4T). Choose a C4 cutoff chi
equal to one on [0,delta] and zero on [2delta,1]. For x<=2delta define
phi_t(x)=chi(x)log(1+tx), and extend it by zero past 2delta.
The factors 1+tx are at least 1/2 on the support. Thus this is a
continuous compact-indexed family with uniformly bounded derivatives
through order four, phi_t'(0)=t and phi_t''(0)=-t^2. The cutoff may be
constructed by the polynomial integral in the earlier all-moment
spectral companion, so it is C4 at both joining points.

Put J_t*=tr phi_t(C), mu_t=E J_t*, G_t=exp(J_t*), and
A_t=rs(J_t*-mu_t). The traces are bounded uniformly in t,r,s because
|phi_t(x)|<=2Tx and tr C=1. Also

    sup_t|mu_t-t|<=K_T E tr(C^2)<=K_T/r.

The supremum version of (1) gives

    ||sup_t|A_t+t^2W|||_p<=K_(T,p)r^(-min(1/2,1/p)).

For each fixed p and sufficiently large r>=4p, the same statement at
order 2p and the global W moments give ||sup_t|A_t|||_(2p)<=K_(T,p).
The exponential Taylor formula on a uniformly bounded real interval
therefore has centered scaled remainder at most K_(T,p)/(rs) in Lp of
the supremum. Replacing exp(mu_t) by exp(t) costs O_(T,p)(1/r). Hence
(2) holds first with G_t in place of det(I+tC).

On the event ||C||op<=delta, the two coincide for every t in K0. On
its complement their absolute values are bounded by e^(2T)+e^T, since
the eigenvalues of C are nonnegative and sum to one. The covariance
tail behind (5) implies

    Pr(||C||op>delta)<=K_T exp(-c_T rs)

for sufficiently large r depending only on T: the event forces
V>=delta r-mu>=delta r/2, and the full tail exponent is
Ar-bs min(V^2,V). Thus after multiplication by rs, the Lp norm of the
supremum difference, including its centering, is exponentially small
uniformly over s>=r. This proves (2). The logarithm is used only in the
cutoff construction where 1+tx>=1/2, never at a singular determinant.

For the remaining bounded values r<max(4p,r(T)), the previously proved
[determinant-process concentration](determinant-process-concentration-agent8.md)
gives ||rs sup_t|det(I+tC)-E det(I+tC)|||_p<=K_Tp, uniformly in arbitrarily
large s. Together with ||W||_p<=Kp, this bounds the left side of (2) by a
constant depending only on T,p. Multiplying that constant by
max(4p,r(T))^min(1/2,1/p) extends (2) to all r>=4. Thus the finite-r
completion also remains uniform in the aspect ratio.

## 4. Functional Wasserstein coupling

First couple W to the standard normal using its scalar Wasserstein-p
bound. The map w -> (t -> -t^2 exp(t)w) is Lipschitz from R to C(K0),
with constant sup_(t in K0)t^2exp(t). A coupling with the original
determinant process can be obtained by conditioning that scalar coupling
on W and retaining the matrix's conditional law given W. Minkowski and
(2) then bound the process distance by its strong error plus this
Lipschitz constant times d_(W,p)(W,Z). The latter rate dominates the
strong error for fixed p, proving (3).

The same argument gives the corresponding fixed-function or
compact-family C4 spectral-statistic Wasserstein rates. The limiting
process still has only one Gaussian degree of freedom. This note
quantifies the previously established functional approximation; it does
not assert a new independent functional limit or an additional original
problem resolution.
