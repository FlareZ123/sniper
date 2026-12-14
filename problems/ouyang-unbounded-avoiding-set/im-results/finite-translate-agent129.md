# Finite-translate convexity and exact spectral cuts for both order-153 classes

Agent 129, 14 December 2026. A general family of binary autocorrelation
inequalities, with exact finite spectral certificates reducing both
cyclic order-153 targets to one occupancy case each. The separate search
tree and its independent replay supply the final occupancy exclusions.

## 1. A general finite-translate inequality

Let B be a subset of a finite abelian group of order N, with |B|=d, and
write q_B(h)=|B intersect (B-h)|. Let t_1,...,t_p be distinct group
elements. For every integer r,

    sum_(i<j) q_B(t_i-t_j)
      >= r p d - binom(r+1,2) N.                             (FT)

To prove it, let k(z) count how many of z+t_1,...,z+t_p belong to B.
Then sum_z k(z)=pd and

    sum_z binom(k(z),2)=sum_(i<j) q_B(t_i-t_j).

For every integer k, the elementary inequality

    binom(k,2)-rk+binom(r+1,2)
      = (k-r)(k-r-1)/2 >= 0

holds because two consecutive integers have nonnegative product. Sum it
over z to obtain (FT). Taking r=floor(pd/N) gives the best member of this
family from the first moment alone.

The three-translate inequality used in the order-149 note is the case
p=3,r=1. For sets near half the group, useful further instances are

    p=5,r=2: sum_10 pairs q_B >= 10d-3N,
    p=7,r=3: sum_21 pairs q_B >= 21d-6N,
    p=9,r=4: sum_36 pairs q_B >= 36d-10N.

These are universal inequalities for binary sets. They do not use the
matching hypothesis, the six-label relation, primality, or Fourier
analysis. The matching condition supplies the additional uniform
autocorrelation lower bounds through the shifted-pair packing theorem.

## 2. Turning finitely many inequalities into a spectral certificate

For a six-label set S in C_N write

    F(j)=sum_(s in S) exp(2 pi i js/N).

The exact certificates below have positive rational coefficients and
prove, for every nontrivial character j,

    |F(j)|^2 +sum_h beta_h cos(2 pi jh/N)
      +sum_T gamma_T sum_(h in T) cos(2 pi jh/N)
      +sum_P eta_P sum_(i<j) cos(2 pi j(t_i-t_j)/N) < alpha.  (FM)

Here T denotes a three-shift triangle with signed sum zero, and P is a
finite list of distinct translates. Every beta_h,gamma_T,eta_P is
positive. The certificate stores all shifts, lists, and coefficients
explicitly. An LP suggested these constants, but the proof consists of
the finite rational verification of (FM) together with the preceding
inequalities; no optimizer result is trusted.

For a set B of size d, suppose q_B(h)>=L for every nonzero h. Let

    L_P(d)=r_P |P| d-binom(r_P+1,2)N,
    r_P=floor(|P|d/N).

Fourier expansion, Parseval, the shifted-pair lower bound, the triangle
inequality, and (FT) then give

    sum_z (M 1_B)(z)^2 < U(d,L),

    U(d,L) = [36d^2+alpha d(N-d)
      +(sum beta_h)(d^2-NL)
      +(sum gamma_T)(3d^2-N(3d-N))
      +sum_P eta_P (binom(|P|,2)d^2-N L_P(d))]/N.             (FU)

All terms in (FU) are rational once the certificate is fixed. It is an
upper bound for an actual integer second moment, not a relaxation being
assumed equal to that moment.

## 3. The two cyclic targets at order 153

The targets are

    S_1={0,1,3,9,37,107},
    S_2={0,1,3,72,98,136}.

Each has thirty distinct nonzero ordered differences. The separate
cyclic target census puts the thirty-four normalized order-153 target
assignments into these two affine classes, of sizes twenty and fourteen.
This census is an external dependency of the all-target conclusion; the
spectral calculations themselves concern the displayed sets.

Any positive surplus can be reduced to surplus one by deleting vertices,
so take x+y=154 and x<=y. The exact initial spectral caps are

    S_1: lambda<4343/1000,
    S_2: lambda<4339/1000.

The ordinary mixing and integer-moment inequalities give respectively
forty-seven and forty-six possible triples (x,y,m). For each possible
side-size pair the verifier computes uniform lower bounds L_A,L_D from
the shifted-pair point-degree inequalities

    4q_D<=e_A floor((e_A-1)/3),
    4q_A<=e_D floor((e_D-1)/3),

where e_A=N-2x+q_A and e_D=N-2y+q_D. Fewer than four empty points cannot
support a positive count on the other side. In particular at x=y=77,
both uniform lower bounds are seventeen.

The two certificate summaries are:

| Target | alpha | Single shifts | Triangles | Five-point sets | Seven-point sets | Nine-point sets |
|:---|---:|---:|---:|---:|---:|---:|
| S_1 | 9034946941/10^9 | 4 | 2 | 4 | 10 | 13 |
| S_2 | 9225632603/10^9 | 3 | 5 | 5 | 9 | 10 |

All other coefficients also have denominator 10^9. The point sets and
coefficient numerators are in `blocks153_class1_certificate.json` and
`blocks153_class2_certificate.json`; these two files are part of the proof
input, and are checked rather than accepted on trust.

## 4. Exact parameter reduction

For each initial triple, compare (FU), in both orientations, with the
integer lower bound

    sum_z (M 1_D)(z)^2 >= m+MinSq(153-x,6y-m).

The complete exact comparison leaves, for both targets, only

    |A|=|D|=m=77.

Thus every occupied vertex is matched. The respective strict second
moment upper bounds are

    S_1: 31174049759039/15300000000 = 2037.51959209...,
    S_2: 38876572280173/19125000000 = 2032.76194929... .

The second moment has the parity of sum_z u(z)=6*77=462, so it is even.
It is therefore at most 2036 in class one and at most 2032 in class two.
The complementary graph has 77-6=71 edges on 76+76 vertices. The exact
second-moment identity becomes

    sum_z u(z)^2 = 2032+2W,

where W is the complementary wedge count on the side being measured.
Hence both sides obey

    S_1: W<=2,
    S_2: W=0.

For class two the complementary induced graph itself is a matching.
For class one every complementary degree is at most two, and each side
has at most two degree-two vertices. These are proved cuts for the
independent exact occupancy search, not numerical guesses.

## 5. Exact verifier

[`check_blocks153.py`](../sims/check_blocks153.py) reads the two certificate
JSON files. It checks every point list, every modular triangle identity,
every positive coefficient, and all thirty Sidon differences. It bounds
each cosine by the exact rational Taylor enclosure from the companion
checker, then rounds the upper endpoint upward to a multiple of 10^-12.
All subsequent majorant checks use integer arithmetic. This upward
rounding is part of the rigorous bound, not a floating-point evaluation.

The verifier then checks the two ordinary spectral caps, recomputes all
ninety-three initial parameter triples, recomputes every shifted-pair
autocorrelation lower bound, and applies (FU) and the integer lower
moment bounds. It asserts the sole triples and the wedge limits stated
above. It completed with `PASS` on 14 December 2026; the result is
`blocks153_checks.json`.

The verifier imports exact routines from `check_spectral_window129.py`
and `check_transport_spectrum149.py`; importing them does not execute
their order-specific main functions. The finite certificate requires
no numerical library, network request, or optimization solver.

## 6. Scope

This note proves the two parameter reductions. The separate finite
branching trees and their independent replays prove that neither final
occupancy case exists. The general inequality (FT), its spectral
conversion (FU), and the shifted-pair packing bounds apply beyond these
two orders and are reusable mathematical results of this work.
