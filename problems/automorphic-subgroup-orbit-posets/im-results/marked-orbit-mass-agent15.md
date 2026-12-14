# Exact subgroup counts inside every marked orbit

Agent 15, 14 December 2026. A general counting consequence of the exact
marked-quotient model. The counting ingredients are elementary finite
module theory; no claim of novelty for those ingredients is made.

Let `G=R_(b+d)^r⊕R_b^s`, where `R_j=Z/p^j` and `b,d≥1`.
Let `(E,M)` be an admissible marked quotient, so

\[
p^dE\subseteq M\subseteq E[p^b],\qquad
\rho=\nu(E/M)\le r,\qquad \sigma=\nu(M/p^dE)\le s.
\]

Put `e=log_p|E|`, `m=log_p|M|`, and

\[
 Q_k(n;p)=\prod_{i=0}^{k-1}(p^n-p^i),\qquad Q_0(n;p)=1.
\]

**Orbit-mass formula.** If `H≤G` has marked quotient `(E,M)`, the
number of individual subgroups in its automorphism orbit is

\[
\boxed{
 |[H]|=
 \frac{p^{(e-\rho)r+(m-\sigma)s}
       Q_\rho(r;p)Q_\sigma(s;p)}
      {|\operatorname{Aut}(E,M)|}.}
 \tag{1}
\]

This supplements the orbit-poset classifications with exact orbit
sizes. It does not depend on a prime-independent order hypothesis.

## 1. Count all quotient maps with the required full mark

A homomorphism `q:G→E` is specified by high images
`X=(x_1,…,x_r)` in `E` and low images `Y=(y_1,…,y_s)` in `M`.
Every such tuple defines a homomorphism, since `p^(b+d)E=0` and
`p^bM=0`. Write the same letters for their generated subgroups.

We claim that `q` is onto and `q(G[p^b])=M` if and only if

\[
                       E=X+M,\qquad M=Y+p^dE.          \tag{2}
\]

Necessity follows from `E=X+Y` and `M=p^dX+Y`. Conversely, (2)
gives `E=X+Y+p^dE`. The finite quotient `E/(X+Y)` equals its
`p^d` multiple, so is zero; equivalently, apply Nakayama. Thus
`E=X+Y`. It follows that `p^dE=p^dX+p^dY` and hence
`M=Y+p^dX`, proving the full mark condition.

The two conditions in (2) are independent tuple conditions. High
images must generate `E/M`, which is equivalent to spanning its
`rho`-dimensional reduction modulo `p`. The number of spanning
ordered `r`-tuples in that reduction is `Q_rho(r;p)`, and every
tuple has `p^((e-rho)r)` lifts to `E^r`. Similarly, the low images
must generate `M/p^dE`, giving
`p^((m-sigma)s) Q_sigma(s;p)` choices. Their product is the numerator
of (1).

For any one kernel `H`, all such quotient maps with that kernel are
a free transitive torsor under `Aut(E,M)`: two maps induce a unique
isomorphism of their quotient, and it preserves the full marked
image. Finally, the exact marked-quotient classification says that
these kernels form precisely one `Aut(G)`-orbit. Dividing proves (1).

## 2. Automorphism counts from the Hom matrix

Suppose the marked pair has a Krull--Schmidt decomposition

\[
                    (E,M)=\bigoplus_i X_i^{n_i},
\]

where the `X_i` are pairwise nonisomorphic indecomposables and each
local endomorphism ring has residue field `F_p`. Set
`H_ij=log_p|Hom(X_i,X_j)|` and `h=n^T Hn`. The full endomorphism
ring has `p^h` elements. Its quotient by the radical is
`∏_i Mat_(n_i)(F_p)`, and a ring element is invertible exactly when
its image in that quotient is invertible. Therefore

\[
\boxed{
 |\operatorname{Aut}(E,M)|
   =p^{h-\sum_i n_i^2}\prod_i|\operatorname{GL}_{n_i}(\mathbb F_p)|,
 \quad |\operatorname{GL}_n(\mathbb F_p)|=Q_n(n;p).}
 \tag{3}
\]

The same statement holds with residue fields `F_(p^f_i)`, replacing
`n_i²` by `f_i n_i²` and `GL_(n_i)(Fp)` by `GL_(n_i)(F_(p^f_i))`.
For the certified 27-object `(6,3)` dictionary and 55-object `(7,3)`
dictionary, all residue fields are `F_p` and their Hom matrices are
explicitly available. Thus (1)–(3) give exact orbit sizes for every
capacity-admissible label and arbitrary block multiplicities.

For the dual `(7,4)` model `(D,N)`, use `e=len(D)` and
`m=len(D)-len(N)`, with capacities `rho=nu(N)` and
`sigma=nu(D[p³]/N)`. Finite duality identifies the relevant marked
endomorphism rings oppositely, so their cardinalities agree. The
same 55-by-55 Hom matrix therefore supplies (3) for that family too.

## 3. Exact stabilizers

For `a=b+d>b`, the ambient endomorphism ring has logarithmic size
`ar²+bs²+2brs`, with semisimple quotient
`Mat_r(Fp)×Mat_s(Fp)`. Thus

\[
 |\operatorname{Aut}(G)|
  =p^{(a-1)r^2+(b-1)s^2+2brs}
        |\operatorname{GL}_r(\mathbb F_p)|
        |\operatorname{GL}_s(\mathbb F_p)|.
\]

The subgroup stabilizer has size `|Aut(G)|/|[H]|`, using (1).
Summing (1) over a complete label set of fixed rank gives the exact
number of individual subgroups of that order. This provides a
mass refinement of every rank generating function in the companion
classification, even when two primes have different cover graphs.

## 4. The three exceptional (7,3) labels

For `G=R_7²⊕R_3²`, the two characteristic-sensitive covers involve
the following marked primitives. Each has capacity `(2,2)` and
residue field `Fp`.

| Primitive | `len E` | `len M` | `log_p|End|` | Orbit size |
|---|---:|---:|---:|---|
| `J=S3_6_51` | 11 | 5 | 23 | `p⁴(p−1)(p²−1)²` |
| `F=S3_6_42` | 10 | 4 | 20 | `p³(p−1)(p²−1)²` |
| `D=S3_6_66` | 9 | 4 | 17 | `p⁴(p−1)(p²−1)²` |

The equality of the `J` and `D` masses agrees with their annihilator
duality, while `F` is self-dual. At `p=2` these masses are 144,72,144;
at `p=3` they are 10,368,3,456,10,368. The formula is valid at every
prime. The presence of the two edges depends separately on the
generic line parameter calculation, not on these orbit masses.

For the self-dual primitive `Z` of the `(6,3)` classification,
`e=9,m=5,rho=sigma=2` and `|Aut(E,M)|=(p−1)p^16`. Formula (1)
recovers `p^6(p−1)(p²−1)²`, agreeing with the direct stabilizer
calculation in that companion.

## 5. A reproducible mass refinement

The portable [calculator](../sims/marked_orbit_mass15.py) implements
(1)–(3) with exact integer division for arbitrary supplied prime and
multiplicities. Its [recorded output](../sims/marked_orbit_mass15.json)
contains every rank total for the following square examples.

| Exponents, multiplicities `(2,2)` | Orbit labels | Individual subgroups at `p=2` | Individual subgroups at `p=3` |
|---|---:|---:|---:|
| `(6,3)` | 718 | 778,717 | 116,253,988 |
| `(7,3)` | 1,179 | 1,667,939 | 357,707,904 |
| `(7,4)` | 1,640 | 14,093,545 | 9,797,342,648 |

The first row agrees with the earlier literal stabilizer/subgroup
calculation. Every computed orbit mass is a positive integer dividing
the ambient automorphism-group order, and all rank totals have the
symmetry required by annihilator duality. These checks supplement
the general counting proof; the formula's all-prime scope follows
from Sections 1–3.
