# Gap three at lower exponent four: a complete prime-independent orbit poset

Agent 15, 14 December 2026. All primes and all block multiplicities.

Write `R_j=Z/p^j`, let `G_p=R_7^r⊕R_4^s`, and let `P(G_p)` be the
poset of automorphism orbits of subgroups, ordered by existence of an
inclusion between representatives. The rank of a subgroup is its
base-`p` logarithmic order.

**Theorem.** For every pair of nonnegative integers `r,s`, all the
posets `P(R_7^r⊕R_4^s)` are canonically isomorphic as graded posets as
`p` ranges over the primes. Their vertices have a complete normal form
using 55 nonzero marked primitive types and two padding labels. Their
cover relations are given, for arbitrary multiplicities, by the same
finite table of **308 hyperplane replacement rules**. The indexing
poset for these rules has 109 nodes and width three.

In particular, for `r=s=2` there are **1640 vertices and 5788 covers**,
at every prime. The theorem includes characteristic two.

## 1. The exact dual marked model and the direction of order

The exact marked-quotient correspondence, followed by finite abelian
duality, identifies a subgroup orbit with an isomorphism class of pairs
`X=(D,N)` satisfying

\[
 p^4D\subseteq N\subseteq D[p^3],\qquad
 \rho(X)=\nu(N)\le r,\qquad
 \sigma(X)=\nu(D[p^3]/N)\le s.                 \tag{1}
\]

Here `ν` is the minimum number of generators. More explicitly, for
`E=G_p/H` and `M=(G_p[p^4]+H)/H`, put `D=E^∨` and `N=M^⊥`.
Duality sends `p³E⊂M⊂E[p⁴]` to the displayed containments, and sends
`E/M` and `M/p³E` to `N` and `D[p³]/N`, respectively. Thus the two
capacity inequalities are exactly those of the marked-quotient
correspondence. Every pair in (1) is realizable. Its subgroup rank is

\[
 h(H)=7r+4s-\operatorname{len}(D).             \tag{2}
\]

Order is **reverse strict marked embedding**. Namely, `[H]≤[H']` if
and only if there is an injective homomorphism

\[
 j:D_{H'}\longrightarrow D_H,
 \qquad j^{-1}(N_H)=N_{H'}.                  \tag{3}
\]

This is stronger than merely preserving the mark. An epimorphism of
original marked quotients must map its mark onto the target mark;
dualizing that equality gives precisely the inverse-image equality in
(3).

An immediate subgroup extension, of index `p`, is therefore represented
by a hyperplane `K⊂D` with its exact intersection mark `N∩K`. Conversely
every such hyperplane is a valid step. Indeed,

\[
 p^4K\subseteq N\cap K\subseteq K[p^3],\quad
 \nu(N\cap K)\le\nu(N),\quad
 K[p^3]/(N\cap K)\hookrightarrow D[p^3]/N.    \tag{4}
\]

The generator rank of a subgroup of a finite abelian `p`-group does not
exceed that of the group, so both capacities cannot increase. Every
strict subobject factors through a chain of these hyperplanes: choose
an ambient subgroup chain and intersect its terms with the mark.
Thus rank-one replacements, followed by transitive closure, give the
entire original orbit-poset order. Equal-rank distinct orbits cannot
be comparable, and a relation with rank difference at least two has an
intermediate subgroup orbit, so these replacements give exactly covers.

## 2. A complete, literal dictionary of 55 nonzero primitive types

The pair containments in (1) are exactly those used in the companion
`(7,3)` normal-form calculation. Consequently the **same 55 literal
marked pairs** form a complete indecomposable dictionary; the capacities
and the order model here are different.

The data file `low_cube_gap4_pairs15.json` specifies, for every primitive,
its descending ambient cyclic exponents, the orders of independent
marked generators, and their literal monomial coordinate matrices. An
entry `j` means `p^j`, while `null` means zero. These are formulas over
`Z/p^n`, valid without choices of field representatives.

For completeness, the exhaustion argument is as follows. Schmidmeier's
*Systems of Submodules and a Remark by M. C. R. Butler*,
[Theorem 5.4](https://arxiv.org/pdf/math/0507559), proves that `S_3(Λ)`
has exactly 84 indecomposables for every commutative uniserial ring of
length six. The 84 literal prototypes in
`low_cube_gap4_prototypes.json` are independently certified to have
independent marked generators, pairwise distinct triples of marked,
ambient and quotient types, and local marked endomorphism rings. They
therefore exhaust `S_3(Z/p^6)` at every prime. The cotype bound
`exp(D/N)≤p^4` retains 54 of these prototypes.

If `D=R_7^a⊕F`, with `exp F≤p^6`, then `D[p³]` projects into
`p⁴R_7^a`. This entire group already belongs to `N`, so subtracting
those coordinates splits off `(R_7^a,p⁴R_7^a)`. Thus
`(R_7,p⁴R_7)` is the unique additional indecomposable. This proves the
55-element dictionary. The universal certificate and details of
locality are in `low_cube_gap4_dictionary.py/.json` and
`low-cube-gap4-normal-form-agent15.md`.

Krull--Schmidt gives a unique multiplicity vector
`m=(m_1,…,m_55)` for every marked pair. Condition (1) becomes the two
additive bounds

\[
 \sum_i\rho_i m_i\le r,\qquad
 \sum_i\sigma_i m_i\le s.                  \tag{5}
\]

The two differences are the multiplicities of high and low padding
labels, represented in the original group by the full `R_7` and full
`R_4` subgroup. Thus equality-capacity labels with 57 primitive choices
are equivalent to the bounded 55-entry multiplicity vector.

## 3. The new capacities, orbit count and rank refinement

The first capacity in (1) is the number of independent marked cyclic
generators. To calculate the second, replace the `i`th ambient exponent
`e_i` by `min(e_i,3)` and divide its marked coordinates by
`p^{max(e_i-3,0)}`. This presents the inclusion `N⊂D[p³]` in the
standard basis of `D[p³]`. The number of nonzero invariant factors of
the quotient presentation is `σ`. All 55 calculations have universal
integer unit-pivot certificates in `low_cube_gap3_b4_census.json`.

Here is the complete capacity census. The last column records ranks
`7ρ+4σ−len D` in the minimal original ambient group.

| Capacity `(ρ,σ)` | Number | Rank generating polynomial |
|---|---:|---|
| `(1,0)` | 7 | `1+z+z²+z³+z⁴+z⁵+z⁶` |
| `(0,1)` | 4 | `1+z+z²+z³` |
| `(1,1)` | 20 | `z²+2z³+3z⁴+4z⁵+4z⁶+3z⁷+2z⁸+z⁹` |
| `(2,1)` | 10 | `z⁶+z⁷+2z⁸+2z⁹+2z¹⁰+z¹¹+z¹²` |
| `(1,2)` | 4 | `z⁶+z⁷+z⁸+z⁹` |
| `(2,2)` | 8 | `z⁹+2z¹⁰+2z¹¹+2z¹²+z¹³` |
| `(3,2)` | 2 | `z¹⁴+z¹⁵` |

Including the two padding choices gives the exact orbit count

\[
 \boxed{
 |P(R_7^r\oplus R_4^s)|=
 [x^r y^s]\frac{1}{
 (1-x)^8(1-y)^5(1-xy)^{20}(1-x^2y)^{10}
 (1-xy^2)^4(1-x^2y^2)^8(1-x^3y^2)^2}.}       \tag{6}
\]

For the rank-refined formula, each term `c z^h` in the table contributes
`(1-x^ρ y^σ z^h)^{-c}`. Include the two padding factors
`(1-xz^7)^{-1}(1-yz^4)^{-1}`. The coefficient of `x^r y^s z^h` counts
orbits of subgroups of order `p^h`.

For `r=s=2`, the rank sequence is

\[
 1,2,6,12,25,41,69,97,132,159,183,186,
 183,159,132,97,69,41,25,12,6,2,1.             \tag{7}
\]

The remaining sections prove that the *order*, and not merely this
census, is uniform across primes.

## 4. Covector orbits and the 109-node poset

For a primitive `X_i=(D_i,N_i)`, use the contravariant vector-space
functor

\[
 V_i=\operatorname{Hom}(D_i,\mathbb F_p)
     =(D_i/pD_i)^*.
\]

Its ordered basis consists of coordinate functionals on the displayed
cyclic generators. Hyperplanes of `D_i` correspond to lines in `V_i`.
For all 55 primitives, the marked endomorphism action on `V_i` is upper
triangular with a common scalar diagonal and has a strictly upper
triangular element whose `(a,a+1)` entry is a unit for each adjacent
pair. The projected integer matrices and their unit witnesses are in
`gap3_dual_local_actions.json`. These are exact all-prime statements.

The separate adjacent operators suffice for the flag argument: a
product of successive adjacent operators sends the `k`th coordinate
to the `j`th plus earlier coordinates, with coefficient one at the
`j`th, and sends earlier input coordinates to still earlier output
coordinates. Hence every invariant subspace is an initial coordinate
segment. In an arbitrary isotypic power `X_i^m`, a common
`GL_m(F_p)` matrix normalizes the highest nonzero coefficient vector;
successive radical elementary operations then clear the lower
coefficients. Every nonzero isotypic covector is equivalent to one
coordinate functional in one copy. These lifts are automorphisms
because the primitive endomorphism ring is local and the lowering
operators lift into its nilpotent radical. This argument works at
`p=2` as well as over larger fields.

Put one node `(i,a)` at each coordinate of `V_i`. There are
`∑ dim V_i=109` nodes. Define

\[
 (i,a)\preceq(j,b)
 \quad\Longleftrightarrow\quad
 e_{i,a}^*\in
 \{e_{j,b}^*\circ f:f\in\operatorname{Hom}(X_i,X_j)\}.       \tag{8}
\]

The set on the right is an initial coordinate segment in `V_i`.
Composition proves transitivity. If two nodes of different primitive
types dominated each other, their composite would fix a nonzero
covector. A nonunit of a finite local endomorphism ring is nilpotent
and cannot do this. The composite would therefore be invertible,
forcing the two indecomposable types to be isomorphic. Within each
type the relation is exactly the coordinate chain. Thus (8) is a
partial order.

For an arbitrary marked sum `X=⊕X_i^{m_i}`, retain just the nodes whose
types occur. The automorphism orbits on nonzero covectors, equivalently
hyperplanes, are exactly the nonempty antichains of this induced node
poset. A representative is

\[
 \ell_A=\sum_{(i,a)\in A}e_{i,a}^{*(1)}.       \tag{9}
\]

Here `(1)` means the first copy. After isotypic normalization, an
upper-dominated component is removed by an off-diagonal transvection.
The maximal support nodes remain. For uniqueness, the subspace
generated from the covector by the full endomorphism ring records
exactly the downset generated by its support. A finite downset has a
unique antichain of maximal elements. These arguments apply to the
opposite marked category, so the contravariant direction in (8) is
essential. The full proof, including arbitrary isotypic multiplicity,
is in [the socle-antichain theorem](socle-antichain-agent15.md),
using its Section 9 uniserial extension in the opposite category.

## 5. Exact computation of the universal relation

`gap3_b4_top_poset.py/.json` computes all `55²=3025` Hom systems using
integer power series. For `f:D_i→D_j`, the normalized matrix entry in
row `a`, column `b` contributes to the top map exactly when the target
cyclic length is at most the source cyclic length. Transposing this
matrix gives the action on coordinate functionals. Every projected
image lattice is proved, over the integers, to span precisely its
initial coordinate segment. Thus the relation (8) is certified for
every prime, without extrapolating from numerical prime samples.

The resulting poset has width three, with antichain census

| Size | Number |
|---:|---:|
| 0 | 1 |
| 1 | 109 |
| 2 | 189 |
| 3 | 10 |

There are therefore 308 nonempty antichains. Every cover in every
multiplicity uses an active direct sum of at most three pairwise
nonisomorphic primitive types. All other copies are untouched.

## 6. Identifying all 308 strict hyperplanes by Hom profiles

Let `T_A=⊕_{(j,b)∈A}X_j`, and let `K_A=ker ℓ_A`, equipped with the
intersection mark. For any primitive test object `X_i`, composition
with `ℓ_A` gives a homomorphism of finite abelian groups

\[
 \operatorname{Hom}(X_i,T_A)
 \longrightarrow\operatorname{Hom}(D_i,\mathbb F_p).
\]

Its kernel is exactly `Hom(X_i,K_A)` in the marked category: having
image in `K_A` and preserving `N_{T_A}` is equivalent to preserving
`N_{T_A}∩K_A`. Consequently

\[
 \log_p|\operatorname{Hom}(X_i,K_A)|
 =\sum_{(j,b)\in A}\log_p|\operatorname{Hom}(X_i,X_j)|
  -q_i(A),                                      \tag{10}
\]

where `q_i(A)` is the dimension of the image. Each component image is
an initial segment by (8), and their sum is the largest one. Hence

\[
 q_i(A)=\max_{(j,b)\in A}
 \#\{a:(i,a)\preceq(j,b)\}.                  \tag{11}
\]

In particular, (10) is an exact all-prime formula with no lifting
fiber or extension count omitted.

Let `H_ij=log_p|Hom(X_i,X_j)|`. The existing universal Hom certificate
`low_cube_gap4_hom15.json` computes this 55-by-55 integer matrix and
proves `det H=1`. All its entries are independent of the prime. If a
marked object has primitive multiplicity vector `m`, its Hom profile
is `Hm`. Thus `H^{-1}` recovers the complete isomorphism class.

For each of the 308 antichains, compute the vector on the right of
(10) and apply this fixed integer inverse. Every result is integral
and nonnegative. It has ambient length `len T_A−1`; its marked length
is `len N_{T_A}−δ`, where `δ=1` exactly when `ℓ_A` is nonzero on the
mark. These 16,940 Hom-profile entries and 308 output vectors are in
`gap3_hyperplane_order.json`, with a readable replacement table in the
matching CSV file. The primary calculation uses (10)--(11); the universal Hom and
prefix certificates prove its inputs exactly. As an independent
arithmetic cross-check, `gap3_hyperplane_direct_check.json` records
all 16,940 direct hyperplane congruence systems, which agree with
the max-prefix formula using universal unit pivots throughout.

Completeness of the 55-type dictionary independently guarantees that
each actual `K_A` has such a decomposition. Since `H` is invertible,
the displayed vector is necessarily that decomposition. Thus the
outputs do not depend on assuming that partition triples distinguish
arbitrary decomposable objects.

## 7. The finite rule for every multiplicity and every prime

Given a vertex label `m` satisfying (5), choose any nonempty antichain
`A` all of whose primitive types occur in `m`. Subtract one copy of
each participating primitive, and add the output multiplicity vector
of `K_A` from the 308-rule table. This produces a cover of the original
subgroup orbit, increasing its rank by one. Its capacities remain
within `(r,s)` by (4); padding is then determined by the residual
capacities.

Conversely, every hyperplane of the marked ambient group has form
(9) under a marked automorphism, so every cover occurs by this rule.
Repeated rules between the same two labels count as one cover. Taking
transitive closure gives the full order by Section 1. The normal-form
labels, the induced node posets, and all 308 output vectors are prime
independent. Sending a multiplicity label to the identical label at a
different prime is therefore the asserted canonical graded poset
isomorphism.

Examples obtained from this exact finite rule are:

| `(r,s)` | Vertices | Covers |
|---|---:|---:|
| `(1,1)` | 60 | 107 |
| `(2,1)` | 350 | 924 |
| `(1,2)` | 224 | 563 |
| `(2,2)` | 1640 | 5788 |
| `(3,3)` | 29030 | 153339 |

These are consequences of the all-multiplicity theorem, not evidence
substituting for it.

## 8. Certificate scope and reproducible files

All arithmetic eliminations use `Z[t]/(t^L)` and pivot only on
`t^v u(t)` whose unit factor has constant coefficient `1` or `-1`.
Its inverse is a finite integer power series. Every operation therefore
specializes to an invertible operation modulo every `p^L`. Projected
coordinate spans are proved by integral unit pivots as well. This is
why the argument covers all primes simultaneously.

| File | Mathematical role |
|---|---|
| `low_cube_gap4_pairs15.json` | 55 literal mixed-characteristic marked primitives |
| `low_cube_gap4_dictionary.py/.json` | Classical exhaustion and all-prime indecomposability certificates |
| `low_cube_gap3_b4_census.py/.json` | The two new capacities and rank census |
| `gap3_dual_local_actions.json` | Local transpose-top action matrices and adjacent unit witnesses |
| `gap3_b4_top_poset.py/.json` | 3025 universal Hom projections, 109-node relation, complete antichain list |
| `low_cube_gap4_hom15.json` | Universal 55-by-55 Hom-log matrix and integer inverse |
| `gap3_hyperplane_order.py/.json/.csv` | All 308 exact replacements and example cover graphs |
| `socle-antichain-agent15.md` | The structural reduction from arbitrary multiplicities to antichains |

The analytic marked correspondence and the classical 84-object
classification are mathematical inputs. The finite integer-series
certificates prove their concrete application here. Any Lean artifact
supplied alongside this note formalizes its stated finite scope;
none of the prose asserts that the entire category-theoretic argument
has already been formalized in Lean.

The detailed [dual-model and Hom-kernel derivation](low-four-gap3-dual-model-agent15.md) supplies a second exposition of the key profile formula. [Exact orbit masses](marked-orbit-mass-agent15.md) further count every individual subgroup represented by each label, for arbitrary multiplicities and primes.
