# Three-hub profile selection: arithmetic interface

**Status:** the profile-selection and compatibility lemmas below are Lean-checked in
`agent88-three-hub-arithmetic.lean`. They are an arithmetic component of the
three-exceptional-vertex extension, not a proof of the graph theorem.

## Model

For a high vertex with degree type (d\in\{6,7,8,9\}), use a marker-color-0
profile representative
[
  p(d,a,z)=\left(a,\frac{d-a+z}{2},\frac{d-a-z}{2}\right),
]
where (a\in\{0,1,2\}), (z\in[-4,4]\), and the parity/nonnegativity
conditions make the coordinates integral and nonnegative. Every actual profile
in this affine class has the form
[
  p(d,a,z)+(0,2t,2t).
]
The Lean theorem `high_profile_shift` proves this representation from equality
of the marker coordinate, equality of the non-marker imbalance, and a total
degree difference of (4t).

The type map
[
  \operatorname{cap}_6(n)=
  \begin{cases}
    n,&n<6,\\
    6+((n-6)\bmod 4),&n\ge 6
  \end{cases}
]
satisfies `cap6_add`: `cap6 (cap6 x + cap6 y) = cap6 (x+y)`. Thus degree
types 6,7,8,9 compose exactly under addition.

## Three mutually compatible high profiles

For three high vertices with degree types (d_i=6+r_i), (r_i\in\mathrm{Fin}(4)),
choose marker counts (a_0=0,a_1=1,a_2=2), and
[
 z_2=d_2\bmod 2,\qquad z_1=1-(d_1\bmod 2),
]
[
 z_0=
 \begin{cases}
 d_0\bmod 2,&d_0\bmod 2\ne d_2\bmod 2,\\
 d_0\bmod 2,&d_0\bmod 2=d_2\bmod 2
                 \text{ and }d_0\bmod 4=d_2\bmod 4,\\
 d_0\bmod 2+2,&d_0\bmod 2=d_2\bmod 2
                 \text{ and }d_0\bmod 4\ne d_2\bmod 4.
 \end{cases}
]
All three are valid high-profile representatives. For pairs (0,1) and (1,2),
the marker-coordinate difference is (1), so the invariant gcd is (1).
For pair (0,2), the marker-coordinate difference is (2). If the degree
parities differ, the imbalance difference is odd and the invariant gcd is
(1). If the parities agree, the imbalance difference is (0) or (2);
the two non-marker coordinate differences are then odd, so the invariant gcd
is (2) with an odd coordinate.

The theorem `three_hub_profile_assignment` checks the complete finite set of
(4^3=64) degree-type triples in Lean. The generic lemmas
`shifted_gcd_one_of_good_invariant` and `high_profile_shift` show that the
pairwise primitive-difference conclusion survives arbitrary independent
high-degree shifts within the chosen affine profile classes.

## What this establishes, and what it does not

The formal pairwise arithmetic lemma remains valid. However, the subsequent
[common-marker obstruction](agent88-variable-marker-odd-core.md) proves
that even an odd triangle of leaf-rich high vertices cannot realize any
common-marker family with bounded marker count and bounded nonmarker
imbalance. Thus the pairwise compatible choices above are insufficient
for a graph-level three-high theorem, regardless of the composition
grammar. The same work gives a variable-marker replacement and explicit
realization on properly three-colored odd-degree cores with sufficient
private leaves. General shared low-degree networks and mixed parity remain
open.

The D=5 low-degree closure independently passed 22,901 obligations.
The D=5 one-unrestricted-hub certificate remains unfinished; no
one-hub D=5 graph theorem is claimed.
