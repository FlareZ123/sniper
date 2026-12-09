# Binary one-high matchings at k=7: exact DHO/CSP formulation

Agent 42, 2026-11-30. Issue #153. **Status: proved finite equivalence and necessary completion constraints; no existence or nonexistence claim for the unrestricted matching case.**

This note continues [the coupled-DHO reduction](binary-one-high-matching-dho-reduction-agent42.md). Its main contribution is an exact algebraic completion problem that preserves the affine offsets and every isolated member. It also records the precise scope of the available rank-four DHO classification.

## 1. What the classification actually gives

Betten, Dempwolff and Wassermann classify all binary rank-four DHOs in vector dimensions seven and eight: there are respectively 37 and 26 isomorphism classes (Theorem 1.1). In dimension seven the splitting three-space is unique (§2.2). None of the 26 eight-dimensional examples is doubly dual (Remark 4.1(f)). Only six seven-dimensional types, with Table 1 IDs \(1,3,4,7,15,16\), occur as proper quotients of eight-dimensional DHOs (§4.3).

Consequently the other 31 seven-dimensional types have no proper DHO cover. Indeed, any cover of larger dimension factors through a cover of dimension eight: quotient its kernel by a codimension-one subspace. This preserves the DHO because every subspace of a valid quotient kernel is again a valid quotient kernel.

The field-code DHO
\[
 E_a=\{(w,aw+\mathbb F_2):w\in\mathbb F_{16}\},
 \qquad a\in\mathbb F_{16},
\]
is the Desarguesian-spread quotient, Table 1 ID 2. It is therefore already simply connected.

These facts offer a finite classification route. They do **not** create a DDHO lift of an endpoint core. The separate symmetric-DDHO odd-rank theorem has an additional symmetry hypothesis; the stronger rank-four nonexistence above still requires an actual eight-dimensional DDHO construction before it can be applied.

Primary sources:

- A. Betten, U. Dempwolff, A. Wassermann, *On dual hyperovals of rank 4 over F2*, Journal of Geometry 108 (2017), 75–98, [DOI](https://doi.org/10.1007/s00022-016-0326-2), [author-uploaded full text](https://www.researchgate.net/publication/299276812_On_dual_hyperovals_of_rank_4_over_F2).
- U. Dempwolff, *Symmetric doubly dual hyperovals have an odd rank*, Designs, Codes and Cryptography 74 (2015), 153–157, [DOI](https://doi.org/10.1007/s10623-013-9847-y).
- U. Dempwolff, *Universal covers of dimensional dual hyperovals*, Discrete Mathematics 338 (2015), 633–636, [DOI](https://doi.org/10.1016/j.disc.2014.11.022), [abstract](https://www.researchgate.net/publication/272199154_Universal_covers_of_dimensional_dual_hyperovals).

The first paper's §4.4/Remark 4.1(h) points to a GAP-format data page at \(\texttt{www.mathematik.uni-kl.de/\~dempw/dempw\_DHO.html}\). That endpoint was not retrievable in this session; the classification theorem and tables were read in the author-uploaded full text. Thus the theorem is available, but all 37 representative matrices have not been imported here.

## 2. Exact coordinates for every paired endpoint core

All vector spaces in this section are over \(\mathbb F_2\). Let \(D,Q\) have dimension seven, and use the ambient space
\[
 V=D\oplus Q.
\]
Choose a rank-four split DHO \(\{E_i:i\in I\}\) in \(Q\), where \(|I|=16\), and write \(E_0\) for its unique splitting three-space. Choose another such DHO \(\{F_i:i\in I\}\) in \(D^*\), with splitting three-space \(F_0\). Its component labels are identified with those of the first DHO, but no point-map linearity is imposed. Put
\[
 S_i=F_i^\perp\quad(i\in I),\qquad S_0=F_0^\perp.
\]
Then the \(S_i\), of dimension three, together with the four-space \(S_0\), partition \(D\setminus\{0\}\). Let \(\rho_i:D\to D/S_i\) denote the quotient map, including \(i=0\).

For each low label \(i\in I\), choose linear maps
\[
 a_i,\delta_i:E_i\to D/S_i.
\]
For the high pair choose
\[
 a_0,\delta_0:E_0\to D/S_0.
\]
Define two seven-spaces for every label by
\[
 W_i^\epsilon=
 \{(d,y):y\in E_i,\ \rho_i(d)=a_i(y)+\epsilon\delta_i(y)\},
 \qquad \epsilon\in\{0,1\}.
 \tag{1}
\]

For distinct low labels let \(y_{ij}\) be the unique nonzero element of \(E_i\cap E_j\), and let \(\lambda_{ij}\) be the unique nonzero element of \(F_i\cap F_j\). A covector \(\lambda_{ij}\) acts unambiguously on both quotient spaces \(D/S_i\) and \(D/S_j\).

**Endpoint-core theorem.** The 34 spaces in (1) have exactly one high paired intersection \(S_0\), sixteen low paired intersections \(S_i\), and no other nonzero intersections if and only if:

1. Every \(\delta_i\) is invertible: size \(4\times4\) for low labels and \(3\times3\) for the high label.
2. For every unordered low edge \(ij\),
   \[
   \lambda_{ij}\delta_i(y_{ij})
   =\lambda_{ij}\delta_j(y_{ij})=0.
   \tag{2}
   \]
3. For every such edge,
   \[
   \lambda_{ij}a_i(y_{ij})+
   \lambda_{ij}a_j(y_{ij})=1.
   \tag{3}
   \]

There are **no further high/low endpoint constraints**. The high maps are nevertheless part of the completion problem below.

**Proof.** Within a pair, the intersection consists of the vectors with \(\delta_i(y)=0\), so the prescribed intersection is exactly \(S_i\) if and only if \(\delta_i\) is injective; the domain and codomain have equal dimension. A high and low endpoint can intersect only over \(E_0\cap E_i=0\), and their remaining intersection is \(S_0\cap S_i=0\).

For low labels \(i\ne j\), a nonzero cross-intersection can occur only over \(y_{ij}\), since their zero fibres \(S_i,S_j\) are disjoint. Two affine cosets of \(S_i,S_j\) intersect exactly when their offsets have the same image in \(D/(S_i+S_j)\). This quotient has two elements. Disjointness for all four endpoint choices therefore says that both offsets from pair \(i\) have one quotient value and both from pair \(j\) have the other value. Those are precisely (2) and (3). This proves necessity and sufficiency. \(\square\)

The core covers every nonzero point of \(D\) twice and is disjoint away from \(D\).

## 3. Exact isolate-completion theorem

For \(L\in\operatorname{Hom}(Q,D)\), let
\[
 G_L=\{(L(y),y):y\in Q\}.
\]
Define the candidate set \(\mathcal C\) by the following 34 nonsingularity conditions:
\[
 \rho_iL|_{E_i}-a_i-\epsilon\delta_i
 \text{ is invertible}
 \quad(i\in I\cup\{0\},\ \epsilon\in\{0,1\}).
 \tag{4}
\]
The high conditions in (4) are \(3\times3\); the low ones are \(4\times4\). Thus neither high endpoint is omitted.

Put an edge between distinct \(L,M\in\mathcal C\) precisely when \(L-M\) is an invertible \(7\times7\) map.

**Completion theorem.** The given core extends to a full one-high matching sharp family if and only if this compatibility graph contains a clique of size 96.

**Proof.** Every additional isolated seven-space must avoid \(D\), so it is the graph of exactly one linear map \(L:Q\to D\). It avoids \(W_i^\epsilon\) exactly when the map in (4) has zero kernel, proving the candidate characterization. Two candidate graphs are disjoint off zero exactly when \(L-M\) is invertible.

It remains to verify that a 96-clique covers everything, without an extra covering assumption. The 34 core members cover \(D\setminus\{0\}\) twice. Their number of distinct points outside \(D\) is
\[
 2(128-16)+32(128-8)=4064.
\]
The isolated graphs add \(96(128-1)=12192\) distinct points outside \(D\). Their total is
\[
 4064+12192=16256=2^{14}-2^7=|V\setminus D|.
\]
All these points are distinct, so every point outside \(D\) is covered exactly once. Conversely a complete matching has exactly those 96 isolated members. \(\square\)

This is also an exact-cover problem with 12192 uncovered points as columns and one 127-point row for each candidate graph. An exact cover automatically uses 96 rows.

## 4. A finite, sound classification/search front end

The two DHO classes can independently be chosen from the 37 seven-dimensional types. Independent coordinate changes of \(Q\) and \(D^*\) are absorbed in the maps above, so this loses no cases. For a fixed ordered pair of types, component identifications can be reduced to double cosets of their induced permutation groups in \(\operatorname{Sym}(16)\). This does not assert that the resulting finite search is small.

For any fixed identification:

- For each low \(i\), (2) is a homogeneous linear system with 15 equations in the 16 entries of \(\delta_i\). Compute its nullspace and retain its nonsingular elements. Do not assume those 15 equations are independent.
- Equation (3) is one affine linear system with 120 equations in the 256 entries of the sixteen maps \(a_i\). Inconsistency rejects this identification independently of isolate choices.
- Choose the high maps \(a_0,\delta_0\), with \(\delta_0\) invertible, and retain both high determinant conditions in candidate generation.
- Generate candidate linear maps using (4), apply the fibre-balance test in the next section, and solve the compatibility clique or exact-cover problem.

A global shear \(L\mapsto L-L_*\), with the corresponding shift of every \(a_i\), can normalize one chosen isolate to zero. This is valid because any full completion has an isolate. Under that normalization, require every \(a_i\) and \(a_i+\delta_i\), including the high ones, to be invertible. Do not simultaneously set \(a_0=0\): that would make the zero graph meet the first high endpoint.

For direct candidate generation let \(H_y\subset D\) be the allowed fibre at nonzero \(y\in Q\). Every \(H_y\) has 96 elements. Suppose \(L\) is already defined on a subspace \(R\le Q\), and extend it to \(R+\langle v\rangle\). The possible value \(c=L(v)\) is exactly
\[
 c\in\bigcap_{u\in R}\bigl(H_{u+v}+L(u)\bigr).
 \tag{5}
\]
Thus recursive basis-column extension using (5) is exhaustive, and every rejection is a genuine forbidden-fibre violation. It is applicable to arbitrary DHO representatives and offsets, not just field-code cores.

## 5. Isolate-restriction profiles

The high pair gives a useful necessary completion constraint. For any candidate \(L\), put
\[
 R_L=\delta_0^{-1}(\rho_0L|_{E_0}-a_0).
\]
Then \(R_L\) and \(R_L-I\) are invertible. In a full completion, every \(z\ne0\) and \(r\ne0,z\) satisfy
\[
 \#\{L:R_Lz=r\}=16.
\]
Use the stronger classification in [the isolate-restriction profile theorem](isolate-restriction-profile-agent42.md), with its [exact checker](../sims/isolate-restriction-profile-agent42.js): it gives six types or at least twelve, all 756 integral twelve-type profiles, and all 240 additional profiles containing a saturated type. The 1,004 classified profiles reduce to eighteen coordinate templates. The [saturated-block theorem](saturated-isolate-blocks-agent42.md) further characterizes each sixteen-isolate block through two coupled DHOs and affine edge equations, with exact cross-block Schur conditions. Its explicit nonlinear correspondence shows why saturation does not supply a linear gluing theorem. The [support-thirteen certificate](../sims/unsaturated-thirteen-profile-agent42.js) proves that the 1,004 profiles exhaust every integer profile through thirteen types; every remaining profile is unsaturated with at least fourteen types. The separate [low-fiber theorem](low-fiber-restriction-bound-agent42.md) gives exact evaluation capacities at every low pair. When its local covector correspondence is linear, a d-dimensional low pair requires at least 2^d restriction types for d>=4. For binary k=7, equality at sixteen forces four weights eight, ten weights six and two weights two. Equality additionally forces a sixteen-map spread set with two external maps, each having five rank-two differences whose kernels form a two-plane spread; an eight-map alternating subsystem is retained. Every aligned field core satisfies the linearity hypothesis; an arbitrary DHO need not. These constraints preserve the unresolved full geometric completion.

## 6. A precise test for proposed gluing arguments

The common component labels determine the set map
\[
 y_{ij}\longmapsto\lambda_{ij}.
\]
Do not treat that map as linear merely because the local pairings are nondegenerate and satisfy (2).

There is a direct linearity test. On each component, choose four independent edge points \(y_{ij}\), use their four images to define a candidate linear map, and test its values on all fifteen nonzero points. If these component tests pass, the induced local isomorphisms agree on the common one-spaces. They then have a common linear amalgam: start with one basis vector for each of the 120 low edges, and quotient by all linear relations within the sixteen components. The resulting components inject into the original DHO spaces; their pairwise intersections remain one-dimensional and their triple intersections remain zero. This produces a genuine common DHO cover. If the tests fail, the universal-cover theorem has no such input.

For a direct ambient isomorphism, solve the linear equations
\[
 T(y_{ij})=\lambda_{ij}
 \quad\text{for one }T:Q\to D^*.
\]
An existing solution is automatically an isomorphism because the images span \(D^*\). This is stronger than merely testing componentwise linearity.

Even locally, orthogonality does not force linearity. In a four-space with the nondegenerate alternating form pairing coordinates \(1,2\) and \(3,4\), swap \(e_1,e_3\) and fix every other nonzero vector. The resulting nonlinear bijection \(\phi\) still satisfies \(B(y,\phi(y))=0\) for every nonzero \(y\). This is a counterexample to that local inference, not a proposed global coupled-DHO example.


A useful conditional parity check is distinct from the DDHO theorem. If the edge-point bijection is linear on a component of rank \(d\), composing its linear isomorphism with that component's nondegenerate pairing gives a nondegenerate bilinear form \(B_i\) with \(B_i(y,y)=0\) for every \(y\). Thus \(B_i\) is alternating and \(d\) must be even. For \(d=4\) this condition is consistent with the explicit endpoint core; it does not produce a DDHO. For odd \(d\), a matching cannot have a componentwise-linear edge correspondence.

Also, if one of the two seven-dimensional DHO types is among the 31 simply connected types, a componentwise-linear correspondence forces the common cover above to have dimension seven. It therefore forces a global linear DHO isomorphism. Nonisomorphic DHO types in that case necessarily have a nonlinear correspondence on at least one component.

## 7. Cover literature: useful scope, no completion theorem imported

The small-excess minihyper theorem for projective-space covers describes the surplus as a sum of subspaces. At excess one it recovers a single duplicate subspace \(D\), already present in this problem. It does not classify the 96 isolated members or force an extension of their partial spread. The known line-cover/regulus constructions and their field reductions give even vector dimensions, but this constructional fact is not an odd-dimensional nonexistence theorem.

A primary exposition is P. Govaerts, *Classifications of blocking set related structures in Galois geometries*, thesis (2003), §4.3, particularly Theorem 4.3.2 and Example 4.3.4: [full text](https://cage.ugent.be/geometry/Theses/60/govaerts.pdf). The antecedent line-cover paper is A. Blokhuis, C. M. O'Keefe, S. E. Payne, L. Storme, H. Wilbrink, *Covers of PG(3,q) and of finite generalized quadrangles*, Bulletin of the Belgian Mathematical Society 5 (1998), 141–157: [author text](https://www.researchgate.net/publication/29655185_Covers_of_rm_PG3q_and_of_finite_generalized_quadrangles).

The scope of the result here is therefore exact: the unrestricted binary k=7 matching problem has been reduced to 37-type DHO data, explicit linear systems, high-pair determinants, and a 96-isolate exact cover. It has not been solved by a parity or common-cover shortcut.
