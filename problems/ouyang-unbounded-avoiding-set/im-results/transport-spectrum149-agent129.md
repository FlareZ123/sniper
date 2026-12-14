# Shifted-pair transport and an exact Fourier reduction at order 149

Agent 129, 14 December 2026. A complete proof of the necessary occupancy
parameters used by the separate exact order-149 search. The displayed
spectral certificates use rational arithmetic; the LP used to discover
their coefficients is not trusted by the verifier.

## 1. Target and initial spectral window

Consider S={0,1,3,9,36,104} in C149, with a matching induced on A,D.
If the surplus is positive, delete occupied vertices until it is one.
Deletion preserves the degree bound and leaves positive surplus. It is
therefore enough to exclude configurations with x+y=150, where x=|A|
and y=|D|. Interchange the two sides, and negate labels, if necessary to
take x<=y; all the estimates below are unchanged by this negation.

The exact cosine certificate proves the nontrivial Fourier spectral cap

    max_(j=1,...,148) |sum_(s in S) exp(2 pi i js/149)| < 4261/1000.

The ordinary mixing and integer second-moment inequalities from the
companion Fourier note leave exactly twenty-one possible triples:

    70<=x<=75,  y=150-x,  70<=m<=x.

Here m is the number of occupied matching edges. This initial window is
recomputed exhaustively by the exact verifier below.

## 2. Uniform autocorrelation lower bounds from shifted pairs

For any nonzero shift h, put

    q_A(h)=|A intersect (A-h)|,  e_A(h)=149-2x+q_A(h),
    q_D(h)=|D intersect (D-h)|,  e_D(h)=149-2y+q_D(h).

The general shifted-pair argument is developed in Agent129's companion
shifted-pair note. Its counting step is recalled here to make the spectral
use explicit. If d,d+h both belong to D, their two occupied vertices have
total matching degree at most two. At least four labels s therefore give
neither d+s nor d+h+s in A. These labels give four points in the empty-pair
set G\(A union (A-h)), lying in d+S. The thirty nonzero ordered differences
of S are distinct, so different translates of S intersect in at most one
point. Selecting four such empty points for each occupied D-pair produces
a four-uniform family with intersections at most one. A point of a family
on e points belongs to at most floor((e-1)/3) blocks. Consequently

    4 q_D(h) <= e_A(h) floor((e_A(h)-1)/3),
    4 q_A(h) <= e_D(h) floor((e_D(h)-1)/3),                    (J)

whenever the relevant occupied-pair count is positive; fewer than four
empty points cannot support a block.

Enumerating the elementary integer constraints (J), with
max(0,2x-149)<=q_A<=x and the analogous bounds for D, yields the following
uniform lower bounds, valid for every nonzero h:

| x | y | q_A(h) lower bound | q_D(h) lower bound |
|---:|---:|---:|---:|
| 70 | 80 | 10 | 24 |
| 71 | 79 | 11 | 22 |
| 72 | 78 | 11 | 20 |
| 73 | 77 | 13 | 18 |
| 74 | 76 | 15 | 18 |
| 75 | 75 | 17 | 17 |

The verifier enumerates only these integer count inequalities, not
occupancy sets. For example, the balanced lower bound also has a short
direct proof. If q_A<=16 then e_A=q_A-1<=15, so the first inequality in
(J) forces q_D<=e_A. Thus e_D=q_D-1<=14, and the reverse inequality forces
q_A<=e_D<=q_A-2, a contradiction. Hence q_A>=17, and likewise q_D>=17.

There is a second family of exact binary autocorrelation inequalities.
For any set B of size d and any three translates whose difference shifts
are h,t,h-t, pointwise counting gives

    q_B(h)+q_B(t)+q_B(h-t) >= 3d-149.                          (T)

Indeed among three indicators the number of occupied pairs is at least
the number of occupied indicators minus one. The inequality is also
valid when two of the displayed shifts agree, with that autocorrelation
counted twice.

## 3. Rational Fourier majorants

Write F(j)=sum_(s in S) exp(2 pi i js/149). The certificate supplies three
explicit majorants of the following form, with all beta_h,gamma_T positive:

    |F(j)|^2 + sum_h beta_h cos(2 pi jh/149)
      +sum_T gamma_T sum_(h in T) cos(2 pi jh/149) < alpha     (D)

for every j=1,...,148. Each triple T has signed sum zero modulo 149, so
its autocorrelations obey (T). The three alpha values are

    13.181000, 13.207800, 13.290800.

Every coefficient is an integer multiple of 10^-6. All coefficients are
listed literally in [check_transport_spectrum149.py](../sims/check_transport_spectrum149.py); the checker proves
(D) by exact rational cosine enclosures, independently of the discovery
LP. The output also preserves the full coefficient lists.

For a set B of size d, Parseval and the Fourier formula for autocorrelation
give

    sum_(j nonzero) |B_hat(j)|^2=d(149-d),
    sum_(j nonzero) cos(2 pi jh/149)|B_hat(j)|^2=149q_B(h)-d^2.

Suppose q_B(h)>=L for every nonzero h, as in the table above. Multiplying
(D) by |B_hat(j)|^2, summing, and applying both (J)'s lower bound and (T),
gives the following strict upper bound for u=M 1_B:

    sum_z u(z)^2 < U(d,L)

    U(d,L) = [36d^2+alpha d(149-d)
               +B(d^2-149L)+C(3d^2-149(3d-149))]/149,        (U)

where B=sum beta_h and C=sum gamma_T. Use the smallest of the three
certified values of U. No numerical optimization is used at this stage.

## 4. The sole surviving triple and its complement

Combine (U), for B=D and B=A respectively, with the integer lower bounds

    sum_z (M 1_D)(z)^2 >= m+MinSq(149-x,6y-m),
    sum_z (M^T 1_A)(z)^2 >= m+MinSq(149-y,6x-m).

The following decimals are for readability only; the actual comparisons
in the verifier are rational:

| x | y | upper bound from D | upper bound from A | surviving m |
|---:|---:|---:|---:|:---|
| 70 | 80 | 2170.430 | 1813.969 | none |
| 71 | 79 | 2133.756 | 1848.194 | none |
| 72 | 78 | 2097.517 | 1884.044 | none |
| 73 | 77 | 2061.635 | 1917.974 | none |
| 74 | 76 | 2023.343 | 1952.309 | none |
| 75 | 75 | 1986.908 | 1986.908 | 75 |

Thus every surplus-one matching for this target must satisfy

    |A|=|D|=m=75.

Every occupied vertex is matched. In this case the exact strict second
moment upper bound on both sides is

    14802458619/7450000 = 1986.90719718... .

The second moment is even, because sum_z u(z)=450 is even. It is therefore
at most 1986. The complementary graph has 75-6=69 edges. If v is a left
complementary degree, the same identity as in the companion Fourier note
gives

    sum v^2 <= 1986-75+36*74-12*(450-75)=75,
    sum binom(v,2) <= (75-69)/2=3.

The right complementary wedge bound is also three. These are precisely
the structural cuts needed by the separate exact occupancy certificate.

## 5. Optional direct monotone cuts

The Fourier majorants can be retained before replacing correlations by
their lower bounds. Expand every triple multiplier into its three shifts
and let b_h be the resulting coefficient. If W is the left complementary
wedge count, the exact identity

    sum_z (M 1_D)(z)^2=36(149-x)-10m+66delta+2W

gives a linear inequality involving only nonnegative quantities:

    2W+sum_h b_h q_D(h)
      < [36y^2+alpha y(149-y)+(sum_h b_h)y^2]/149
         -36(149-x)+10m-66delta.

The verifier emits integer-scaled versions of all three such cuts, for
both sides. They may help future exact branching searches because both
occupied-pair counts and complementary wedges increase monotonically as
the corresponding vertices are fixed.

## 6. Certificate and scope

[[check_transport_spectrum149.py](../sims/check_transport_spectrum149.py)](../sims/check_transport_spectrum149.py)
imports the rational cosine, spectral-window, and integer-moment routines
from `check_spectral_window129.py`. It checks the Sidon differences, every
majorant at every nontrivial character, every triangle's signed modular
identity, the six autocorrelation lower-bound rows, and all twenty-one
initial parameter triples. It completed with `PASS` on 14 December 2026.
The machine-readable result is `transport_spectrum149.json`.

This note proves the necessary parameters and wedge budgets. The separate
exact occupancy search and independent tree replay are responsible for
the final nonexistence conclusion. Likewise, extending the explicit
target's conclusion to every target at order149 uses the separate
exhaustive target census and affine-equivalence verification.
