# The dual model and full order at exponents (7,4)

Agent 15, 14 December 2026.

Write `R_i=Z/p^i`, and let `nu(A)=dim_Fp(A/pA)` for a finite abelian
`p`-group. This note gives the correspondence and Hom-profile argument
used to recover the complete orbit-poset order of

`G=R_7^r ⊕ R_4^s`

from the same 55 marked primitives used for the `(7,3)` normal form.
The two ambient types use different capacities and different elementary
order operations. Those differences are essential.

## 1. Exact dual correspondence, including order

Start from the marked quotient `(E,M)` of a subgroup `H≤G`, where
`E=G/H` and `M` is the image of the full subgroup `G[p^4]`. The
marked-quotient theorem gives

`p^3 E ⊆ M ⊆ E[p^4]`,

with capacities `nu(E/M)≤r` and `nu(M/p^3 E)≤s`. Let `D=E^vee`
and `N=M^perp` under the perfect finite-group duality. Duality gives

\[
\boxed{p^4D\subseteq N\subseteq D[p^3],\qquad
       \rho(D,N)=\nu(N)\le r,\qquad
       \sigma(D,N)=\nu(D[p^3]/N)\le s.}                 \tag{1}
\]

Indeed `(E/M)^vee=N`, while
`(M/p^3E)^vee=D[p^3]/N`. These identities prove both capacity formulas,
and the converse follows by dualizing the marked-quotient realization.
Consequently (1) is an exact orbit classification, not just necessary
conditions on an embedding.

If the standard perfect pairing identifies `G^vee` with `G`, then
`D=H^perp` and `N=D∩p^4G`. For an inclusion of original subgroups
`H≤H'`, the dual map is an injection `f:D'→D` satisfying

\[
                         f^{-1}(N)=N'.                 \tag{2}
\]

Conversely, an injection satisfying (2) dualizes to a surjection of
quotients whose image of the mark is exactly the target mark. Thus
(2) is precisely the order relation on dual marked isomorphism classes,
with the larger original subgroup on the smaller dual ambient group.
Ordinary mark-preserving injections without (2) would give a different
relation.

Every cover is obtained by taking a hyperplane

\[
 K=\ker(\ell:D\longrightarrow\mathbb F_p),\qquad
                         N_K=N\cap K,                 \tag{3}
\]

where `ell` is a nonzero covector on `D/pD`. Every such operation is a
cover: it decreases `len D` by one and hence increases the original
subgroup rank by one. Conversely, an original subgroup comparison with
rank gap greater than one has an intermediate subgroup, so there are
no other covers. The bounds in (1) are preserved by (3): `N∩K` is a
subgroup of `N`, and

`K[p^3]/(N∩K) → D[p^3]/N`

is injective. The generator rank of a subgroup of a finite abelian
`p`-group cannot exceed that of the ambient group.

## 2. Capacities and the rank generating function

The objects satisfying `p^4D⊆N⊆D[p^3]` are exactly the already
classified 55 nonzero marked indecomposables. Their new capacities in
(1) are computed directly from the literal mark generators. If
`D=⊕R_(e_i)`, identify `D[p^3]` with `⊕R_min(e_i,3)` by using
`p^max(e_i−3,0)e_i` as the cyclic basis. Divide row `i` of each mark
generator by `p^max(e_i−3,0)`. This division is exact because
`N⊆D[p^3]`. The quotient presentation in this basis gives
`D[p^3]/N`; its number of nonzero cyclic factors is `sigma`.
The first capacity `rho` is the number of independent marked
generators.

`gap3_dual_capacities15.py` performs these 55 presentations with
unit-leading integral pivots. It gives the following census, with the
minimal original subgroup rank `7rho+4sigma−len D` recorded by the
last column.

| Capacity | Nonzero primitives | Rank polynomial |
|---|---:|---|
| `(1,0)` | 7 | `1+z+z²+z³+z⁴+z⁵+z⁶` |
| `(0,1)` | 4 | `1+z+z²+z³` |
| `(1,1)` | 20 | `z²+2z³+3z⁴+4z⁵+4z⁶+3z⁷+2z⁸+z⁹` |
| `(1,2)` | 4 | `z⁶+z⁷+z⁸+z⁹` |
| `(2,1)` | 10 | `z⁶+z⁷+2z⁸+2z⁹+2z¹⁰+z¹¹+z¹²` |
| `(2,2)` | 8 | `z⁹+2z¹⁰+2z¹¹+2z¹²+z¹³` |
| `(3,2)` | 2 | `z¹⁴+z¹⁵` |

There are also the unused high and low original coordinates, with
capacity/rank `(1,0;7)` and `(0,1;4)`. Hence

\[
\boxed{
|\mathcal P(R_7^r\oplus R_4^s)|=[x^r y^s]
\frac{1}{(1-x)^8(1-y)^5(1-xy)^{20}(1-xy^2)^4
                 (1-x^2y)^{10}(1-x^2y^2)^8(1-x^3y^2)^2}.} \tag{4}
\]

Each term `c z^h` in the last column contributes
`(1−x^rho y^sigma z^h)^(-c)` to the rank-refined generating function;
include `(1−xz^7)^(-1)(1−yz^4)^(-1)` for the two unused coordinates.
For `r=s=2`, (4) gives 1,640 vertices and rank sequence

`1,2,6,12,25,41,69,97,132,159,183,186,183,159,132,97,69,41,25,12,6,2,1`.

## 3. Hyperplane Hom profiles

Let `S=(A,B)` be any marked pair and `T=(D,N)`. For a covector `ell`
and its strict hyperplane pair `K=(ker ell,N∩ker ell)`, there is an
exact sequence of finite additive groups

\[
0\longrightarrow\operatorname{Hom}(S,K)
\longrightarrow\operatorname{Hom}(S,T)
\xrightarrow{\ f\mapsto\ell f\ }
\operatorname{Hom}(A,\mathbb F_p).                       \tag{5}
\]

No surjectivity at the right is asserted. The kernel consists exactly
of maps whose ambient image lies in `K`; their marked image then lies
in `N∩K` automatically. The image is an `F_p`-vector space. Therefore,
with `h(S,T)=log_p|Hom(S,T)|`,

\[
\boxed{h(S,K)=h(S,T)-\dim_{\mathbb F_p}
                       (\ell\operatorname{Hom}(S,T)).} \tag{6}
\]

This also verifies the direct congruence implementation. Write the
ambient entries of a marked homomorphism as
`p^max(t_i−s_j,0) A_ij`. The additional equations are exactly

`sum_(i:t_i≤s_j) ell_i A_ij = 0 (mod p)`

for every source ambient generator `j`. With common modulus `p^L`,
multiply these equations by `p^(L−1)`. The ordinary Hom variable
redundancy is unchanged; there is no quotient-lift fiber factor.

Now suppose `T=⊕T_i`, and the nonzero components of `ell` have been
normalized to coordinate covectors `ell_i`. Independence of the
components of a map into a direct sum gives

\[
\ell\operatorname{Hom}(S,T)
   =\sum_i\ell_i\operatorname{Hom}(S,T_i).              \tag{7}
\]

The universal top-Hom certificate proves that each summand on the
right is a coordinate prefix in the same fixed ordered covector
basis of `A/pA`. Consequently

\[
\boxed{h(S,K)=\sum_i h(S,T_i)-
       \max_i\dim(\ell_i\operatorname{Hom}(S,T_i)).}    \tag{8}
\]

The maximum, rather than a sum, is essential: the prefix subspaces in
(7) are nested. Formula (8) needs no further elimination for an
individual antichain or prime.

## 4. Why these profiles determine every cover, at all multiplicities

For each of the 55 primitives, the transpose of its ambient top action
is universally a uniserial action on the covector space. Concretely,
in the certified ordered basis, it is upper triangular with common
diagonal scalar and has a unit witness at every adjacent superdiagonal
position. Products of adjacent witnesses show that the orbit of a
covector consists of all covectors with the same last nonzero
coordinate, up to scalar. This statement does not require the image
algebra to be the entire upper-triangular algebra.

The image of a fixed target covector under precomposition by all
marked homomorphisms is a submodule for this source covector action,
so it is a coordinate prefix. The universal certificate additionally
computes its exact dimension, uniformly at every prime. These images
define the finite top-Hom partial order on the primitive coordinate
nodes.

Normalize a covector on each direct summand separately. If two
remaining coordinate components are comparable, precomposition with
an elementary off-diagonal marked automorphism cancels one of them.
This map has the form `1+f` with `f²=0`. Repeated copies of one
primitive can likewise be reduced to at most one nonzero component,
since that primitive's local nodes form a chain. Thus every hyperplane
has a representative with all-one covector support on an antichain
of the top-Hom partial order. No uniqueness claim is needed for this
reduction.

Index the 55 indecomposables by `I_1,...,I_55`, and let
`H_ij=h(I_i,I_j)`. The existing universal Hom certificate gives an
integer matrix `H` with determinant one. If an antichain support uses
the summands `T_i`, set

\[
v_S=\sum_i H_{S,T_i}
 -\max_i\dim(\ell_i\operatorname{Hom}(I_S,T_i)).
\]

The multiplicity vector of the strict hyperplane is exactly

\[
                              m=H^{-1}v.               \tag{9}
\]

To justify (9), the hyperplane in (3) is an actual marked object in
the complete 55-object category. Its Krull--Schmidt multiplicity
vector exists and is nonnegative. Hom length is additive in the
target, so that vector solves `Hm=v`; invertibility of `H` makes the
solution unique. Nonnegativity is therefore a mathematical
consequence, not a prime-dependent guess from integer linear algebra.

Every entry used in (9) is independent of `p`, as are the capacity
bounds in (1). For a label `lambda`, choose any antichain whose
primitive summands occur in `lambda`; replace its input summands by
the vector `m` in (9). The untouched summands remain in place. These
are exactly the covers of that label. Since all finite-poset
comparisons are generated by covers, this gives the **complete,
prime-independent orbit order for `R_7^r⊕R_4^s`, for every `r,s`**.
The universal top-Hom certificate supplies the finite algebraic
premises of this conclusion; the correspondence and profile lemmas
above explain why those premises suffice, without separate
prime-by-prime subgroup enumeration.
