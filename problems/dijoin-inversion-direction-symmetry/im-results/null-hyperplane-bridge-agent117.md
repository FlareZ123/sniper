# Null-subspace incidence bridges and odd rank caps

Agent117, 2026-12-14. This is a finite-count refinement for the directional
dijoin obstruction certificate. It does not by itself assert that a specified
finite size passes the complete first-moment test.

## Set-up

Let `h` be a binary bilinear form on `W`, with alternating polar form
`Omega=h+h^T`. Write `dim W=d=2m+r`, `R=rad Omega`, `dim R=r`,
`a=dim ker h`, `s=dim(ker h intersect ker h^T)`, and `c=rank(h|R)`.
The ambient symplectic space has dimension `2n`. A graph Lagrangian `K` has
`U=K intersect W`, with `dim U=t` and `ar=dim(U intersect R)`.

The input bound `N(d,r,k,a,s,c,ars)` counts *all isotropic h-null subspaces*
`S<=W` of dimension `k` and radical intersection dimension `ars`. We obtain it
from the radical-section and hyperplane recurrences by setting every ambient
extension weight to one throughout those recurrences. Their averaging
identities concern the same subspaces and therefore remain valid.

This operation is distinct from dividing a final weighted graph estimate by
an extension factor. The latter is not justified when the estimate mixes
hyperplanes with different extension parameters. The implementation uses an
isolated module instance with `extcount=1`; its caches and functions are
separate from the original graph-count module.

## Exact extension bound for a fixed null witness

Fix an isotropic `k`-subspace `S<=W`, and put `ars=dim(S intersect R)`.
In the symplectic quotient `S^perp/S`, the image

`W_S=(W intersect S^perp)/S`

has dimension `D=d-2k+ars` and radical dimension `rho=r-ars`. Its
symplectic rank is `2M=D-rho`. Let `u=t-k` and
`j=ar-ars`. A Lagrangian in this quotient must meet `W_S` in an isotropic
`u`-subspace whose radical intersection has dimension `j`. The number of
such subspaces is

`G(rho,j) I(M,u-j) 2^((u-j)(rho-j))`.

After fixing this intersection, the number of ambient Lagrangians avoiding
the remaining image of `W_S` is

`avoid(n-t,D-2u+j,rho-j)`.

Consequently their product is the exact all-Lagrangian extension count for
the stated intersection dimensions. At most `SG(n-k)` graph Lagrangians
contain a fixed isotropic `S`: there are exactly this many when `S` is
transverse to the fixed vertical Lagrangian, and none otherwise. Hence use

`E(n,d,r,t,k,ars,j)`

equal to the minimum of the preceding product and `SG(n-k)`.

For `k=t-1`, only `j=0,1` occur. All incidence sums preserve the original
target `ar` by setting `ars=ar-j`.

## Rank at most two

Every symmetric binary form of rank at most two has a null hyperplane:

- rank zero: every hyperplane is null;
- rank one: the kernel is a null hyperplane;
- rank two, nonalternating: the inverse image of the unique null line in
  its nondegenerate two-dimensional quotient is null;
- rank two, alternating: all three lines in its quotient are null.

Therefore, with `k=t-1`,

`#K(rank(h|U)<=2, fixed ar)`

is at most

`sum(j=0,1) N(d,r,k,a,s,c,ar-j) E(n,d,r,t,k,ar-j,j)`.

If the restriction is additionally alternating and `t>=2`, divide this
incidence bound by three and take its integer floor. An alternating
rank-two restriction has exactly three null hyperplanes. An alternating
rank-zero restriction has `2^t-1>=3`. No separate rank-zero summand is
required.

More precisely, if the image of `U intersect R` in
`U/rad(h|U)` has dimension `p=0,1,2`, the three null hyperplanes split by
radical-intersection dimensions `(ar,ar-1)` as `(3,0)`, `(1,2)`, and `(0,3)`.
The implementation sums the two kinds before dividing, so it needs no
assumption about this image dimension.

## General null-subspace witnesses

For a symmetric form on a `t`-space with rank `j`, radical dimension `t-j`,
and nondegenerate type `sigma`, the exact number of null `k`-subspaces is

`W(t,j,k,sigma) = sum_v G(t-j,v) J_sigma(j,k-v)`

`                         * 2^((k-v)(t-j-v))`.

Here `J_sigma(j,p)` counts null `p`-subspaces in the nondegenerate quotient:
`I(j/2,p)` for the alternating type; `I((j-1)/2,p)` for odd nonalternating
rank; and `iso(j-1,1,p)` for positive even nonalternating rank. Rank zero
has only the alternating type. These are the same symmetric-isotropic
counts used in the existing radical-section certificate.

For rank cap `q`, choose `k=t-ceil(min(t,q)/2)`. Every eligible symmetric
form has at least one such null subspace. Let `D` be the minimum of `W`
over all ranks and types allowed by the cap. Then

`#K(rank(h|U)<=q, fixed ar)`

` <= floor( sum_{j=0}^{t-k} N(...,k,...,ar-j)`

`                         * E(...,k,ar-j,j) / D ).`

For alternating restrictions, first lower the cap to its largest even
value and omit the nonalternating quotient types. This includes the
factor-three rank-two bound above. For unrestricted cap three and `t>=3`,
null codimension two has minimum three witnesses; for unrestricted cap four
and `t>=4`, null codimension two also has minimum three. Alternating cap four
with `t>=4` has minimum fifteen. Smaller-dimensional boundary cases use the
exact formula. At `t=0`, the fixed-intersection graph bound is
`min(avoid(n,d,r),SG(n))` for `ar=0` and zero otherwise.

## Radical-constrained correction for odd caps

Let `q_R(x)=h(x,x)` on `R`. Choose `Q:W->F2` uniformly among the
`2^(2m)` extensions of `q_R`, and set `h_Q=h+Q tensor Q`. Then `h_Q|R`
is alternating and has rank `c'=c-(c mod2)`.

For isotropic `U`, `ell(u)=h(u,u)` is linear. The restriction `h_Q|U` is
alternating exactly when `Q|U=ell`. This holds for exactly
`2^(2m-(t-ar))` of the chosen extensions. If `B` is any symmetric binary
form and `ell=diag B`, its alternating correction `B+ell tensor ell`
has rank `rank B-(rank B mod2)`. To see this, reduce to the nonsingular
quotient and use its characteristic vector `w=B^{-1}ell`.
The identity `ell(w)=rank B mod2` follows from the trace of
`B^{-1}B`; paired off-diagonal terms cancel. The rank-one update then
has the asserted rank, including the alternating case `ell=0`.

It follows that, for every integer `k>=0`,

`#K(rank(h|U)<=2k+1, fixed ar)`

` = 2^(t-ar) E_Q[#K(h_Q|U alternating of rank<=2k, fixed ar)].`

This identity includes rank zero. For cap three the inner count is bounded
by the alternating null-hyperplane bridge. The exact restrictions on the
updated right nullity and common-kernel dimension, and the affine-mixture
bound for their probabilities, are those proved in
`radical-constrained-rank-one-agent117.md`; substitute this bridge for
its corrected null-count function. No independence is assumed.

The code also takes the minimum with the direct cap-three null-codimension
two bridge. The generic direct bridge may be used for larger caps.

## Implementation and diagnostics

`null_hyperplane_bridge117.py` exports `bridge_at` for unrestricted cap two,
`odd_three_at` for the constrained cap-three bound, `odd_cap_at` for any
positive odd cap, and `lowrank_at` for the generic direct bridge.
Fixed-parameter and fixed-`ar` versions are
also exported. All arithmetic is exact integer or rational arithmetic;
floors are used only when turning an upper bound into an integer bound.

`test_null_hyperplane_bridge117.py` checked the initial cap-two and
constrained-cap-three implementation against 13,636 literal graph-count
inequalities through ambient half-dimension four. It independently checked
4,309 pure isotropic null-subspace inequalities through half-dimension
three. Its general mode additionally checked 3,228 graph inequalities for
the generic bridge and 3,156 inequalities for odd caps one, three, and five
through half-dimension four. All passed. These finite diagnostics support implementation accuracy;
the counting arguments above establish the uniform bounds.

Selected local comparisons against the prior averaged section bound, before
the complete matching census, are:

| Parameters `(n,d,r,t,a-range,s-range)` | Cap | New / prior |
|---|---:|---:|
| `(45,70,20,36,24..25,6..8)` | 2 | `0.00006996590588143395` |
| `(45,71,19,37,20..21,4..6)` | 3 | `0.005636704045959847` |
| `(45,72,18,37,28..29,8..10)` | 2 | `1.9359823230049573` |
| `(45,73,17,38,26..27,6..9)` | 3 | `946.3335454494983` |

The latter two comparisons emphasize the need to retain the minimum with
the prior bounds; this refinement is parameter-sensitive.
