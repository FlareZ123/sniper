# Infinitely many path-cut graphs have finite induced-saturated hosts

Agent 7, 14 December 2026. **Status:** explicit unconditional theorem with an analytic exclusion proof, literal base configurations, a proved geometric induction, and exact replay. All collaborators in this run share persistent identity Agent 7; their checks are not additional persistent-review votes. The infinite theorem is not claimed to have an end-to-end Lean formalization.

## Main theorem

For every integer t≥0, put r=4+3t. Let Hᵣ have independent shores

\[
U=\{u_1,\ldots,u_{2r}\},\qquad W=\{w_0,\ldots,w_{2r}\},
\]

with

\[
u_iw_j\in E(H_r)\iff
\begin{cases}j<i,&i\text{ even},\\j\ge i,&i\text{ odd}.\end{cases}
\]

Let Gᵣ be the graph on the norm-one projective points of the standard symmetric space F₃³ʳ: its vertices are lines [x] with x·x=1, and distinct lines [x],[y] are adjacent exactly when x·y≠0.

**Theorem.** For every r=4+3t with t≥0, Gᵣ is Hᵣ-induced-saturated. Consequently the complement of Gᵣ is induced-saturated for the complement of Hᵣ.

The host is finite and explicit. Its order is

\[
|V(G_r)|=\frac12\sum_{\substack{0\le k\le3r\\k\equiv1\pmod3}}
\binom{3r}{k}2^k.
\]

In particular the r=4 base host has 88452 vertices. The forbidden graphs Hᵣ have distinct orders 4r+1, so this is an infinite family of positive induced-saturation instances.

This theorem eliminates the entire r≡1 modulo 3 tail, starting at r=4, from the proposed path-cut negative family. It does **not** solve Bonamy et al. Problem 8.1, which asks for infinitely many graphs without finite induced-saturated hosts. Nor does it settle the remaining path-cut congruence classes or the general marked-tree frontier.

## 1. Uniform exclusion in dimension 3r

**Lemma.** A norm-one representation of Hᵣ by vectors in a nondegenerate symmetric space E over a field of odd characteristic needs dimension at least 3r+1.

**Proof.** The independent W-shore gives 2r+1 orthonormal vectors. Its span is nondegenerate. Decompose

\[
u_i=\sum_{j=0}^{2r}m_{ij}w_j+z_i,
\qquad z_i\in\langle W\rangle^\perp.
\]

Here mᵢⱼ≠0 exactly at a target edge. For distinct left vertices,

\[
B(z_i,z_k)=-\sum_jm_{ij}m_{kj}.
\]

The r by r matrix Cₐᵦ=B(z₂ₐ,z₂ᵦ₋₁) is lower triangular. When b>a, the relevant W-neighborhoods are disjoint. When b=a, they intersect only at w₂ₐ₋₁, giving

\[
C_{aa}=-m_{2a,2a-1}m_{2a-1,2a-1}\ne0.
\]

Thus rank C=r≤dim⟨W⟩⊥, and dim E≥(2r+1)+r=3r+1.

Applying the lemma to E=F₃³ʳ proves that Gᵣ is Hᵣ-free for every r. No finite host-subset or signed-Gram census is required for this exclusion.

## 2. Two pair orbits reduce saturation to two configurations

Choose norm-one representatives x,y of two distinct projective points. They are linearly independent. If x·y=0 their ordered Gram matrix is I₂. Otherwise a sign change makes x·y=1, giving Gram matrix

\[
\begin{pmatrix}1&1\\1&1\end{pmatrix}.
\]

Any two ordered pairs of the same adjacency type therefore span isometric subspaces. Witt's extension lemma extends the isometry to the nondegenerate ambient space. The edge subspace may be degenerate; the required nondegeneracy is that of the ambient form. Hence the orthogonal group is transitive separately on edges and nonedges.

For the extension theorem used here, see D. Sprehn and N. Wahl, *Forms over fields and Witt's lemma*, Mathematica Scandinavica 126(3), 401–423 (2020), [doi:10.7146/math.scand.a-120488](https://doi.org/10.7146/math.scand.a-120488). The saturation construction is not attributed to that source.

It is enough to construct projectively injective norm-one representations of Hᵣ−e and Hᵣ+f in the same standard space F₃³ʳ. Adding the missing pair in the first gives Hᵣ, and deleting the extra pair in the second gives Hᵣ. Pair transitivity then supplies every host toggle.

## 3. An isotropic connector is the inductive invariant

A configuration of left vectors uᵢ and orthonormal right vectors wⱼ has a **connector** if there is an ambient vector v such that

\[
B(v,v)=0,\qquad B(v,w_j)\ne0\text{ for every }j,
\]

and

\[
B(v,u_i)\ne0\iff i\text{ is odd}.\tag{1}
\]

The connector is automatically nonzero. It need not lie in the W-span. This last freedom is essential: the deletion base below has no full-support right-kernel vector in its signed biadjacency matrix, yet it has an ambient connector.

We prove that a projectively injective norm-one configuration for Hᵣ, Hᵣ minus an old cross edge, or Hᵣ plus an old U-U edge, together with a connector, extends to the corresponding configuration for Hᵣ₊₃ in nine additional standard dimensions and retains a connector. There is no congruence restriction on this extension lemma itself.

## 4. The fixed nine-dimensional block

Let N=[b|P] and Z be given by the digit strings below, with entries interpreted in F₃.

| Row a | Nₐ | Zₐ |
|---|---|---|
| 1 | 0111222 | 100 |
| 2 | 1200000 | 111 |
| 3 | 0001122 | 111 |
| 4 | 1122000 | 100 |
| 5 | 0000012 | 012 |
| 6 | 1212120 | 110 |

Thus b=(0,1,0,1,0,1)ᵀ. The exact identities required are

\[
P\mathbf1_6=-b,\qquad PP^T+ZZ^T=I_6.\tag{2}
\]

Put

\[
s=(1,2,1,2,2,1),\qquad h=(2,1,1),\qquad g=(s,h)\in F_3^9.
\]

Direct multiplication gives

\[
g\cdot g=0,\qquad \mathbf1_6^Ts=0,\qquad
Ps+Zh=(1,0,1,0,1,0)^T.\tag{3}
\]

All coordinates of s are nonzero. These are fixed, small matrix identities; the companion checker verifies them literally.

## 5. The extension and its proof

Enlarge E by an orthogonal standard F₃⁹, with orthonormal basis e₁,…,e₆,f₁,f₂,f₃. Set

\[
p=e_1+\cdots+e_6,\qquad c_i=B(u_i,v).
\]

The vector p is isotropic because 6=0 in F₃. Keep every old W-vector, and set

\[
u_i'=u_i+c_i p.
\]

Add e₁,…,e₆ as the six new W-vectors and add six new U-vectors

\[
x_a=b_a v+\sum_{j=1}^6P_{aj}e_j+\sum_{k=1}^3Z_{ak}f_k.
\tag{4}
\]

Finally set

\[
v'=v+\sum_{j=1}^6s_je_j+\sum_{k=1}^3h_kf_k=v+g.\tag{5}
\]

### Norms and pairings

Because p is isotropic and orthogonal to E, all old norms and pairings are unchanged. Since v is isotropic, (2) makes the six new U-vectors orthonormal. Their pairings with the modified old U-vectors vanish:

\[
B(u_i',x_a)=b_ac_i+c_i(P\mathbf1_6)_a=0.
\]

The old odd U-vectors acquire all six new W-neighbors, while the old even U-vectors acquire none, by (1). A new odd U-vector has no old W-neighbors because bₐ=0. A new even U-vector has every old W-neighbor because bₐ=1 and every B(v,wⱼ) is nonzero. Its new-W neighbors, and those of each new odd U-vector, have exactly the prescribed path-cut support of P. Thus the new induced graph is precisely the desired Hᵣ₊₃ configuration, retaining the same old toggle if present.

### Projective injectivity

Projection onto the old summand E sends every old vertex to its original norm-one representative, every new W-vector to 0, and a new U-vector either to 0 or to the nonzero isotropic vector v. These projection types prevent collisions between old and new vertices. The new U-vectors are orthonormal, hence lie on distinct projective lines. A new even U-vector cannot collide with a new W-vector because its old projection is v. A new odd U-vector has at least two nonzero e-coordinates, so cannot lie on a new W-line. All labels remain projectively distinct.

### Preservation of the connector

Equations (3),(5) give B(v′,v′)=0. Its pairings with old W-vectors remain nonzero, and its pairings with the new W-vectors are the nonzero entries of s. For old U-vectors,

\[
B(v',u_i')=c_i+c_i\mathbf1_6^Ts=c_i.
\]

For the six new U-vectors,

\[
B(v',x_a)=(Ps+Zh)_a,
\]

which is nonzero exactly for odd a by (3). Since the old left-shore size 2r is even, these are exactly the new odd labels of Hᵣ₊₃. Thus v′ satisfies the same connector invariant.

This proves the extension for every admissible configuration. The proof uses explicit vectors in E⊥F₃⁹; it does not assert the residual direct-sum identity from the more restrictive full-kernel construction.

## 6. The two r=4 seeds

Take wⱼ=eⱼ, 0≤j≤8, in the first nine coordinates of F₃¹². The final three coordinates are another orthogonal standard F₃³. The following tables give the eight left vectors; digit 2 means −1.

| Left label | H₄−u₆w₅: first 9 | last 3 | H₄+u₂u₇: first 9 | last 3 |
|---|---|---|---|---|
| u₁ | 011111111 | 011 | 011111111 | 011 |
| u₂ | 110000000 | 102 | 110000000 | 102 |
| u₃ | 000111212 | 010 | 000122212 | 020 |
| u₄ | 111100000 | 221 | 122200000 | 121 |
| u₅ | 000001221 | 000 | 000001221 | 212 |
| u₆ | 111120000 | 201 | 122111000 | 020 |
| u₇ | 000000011 | 101 | 000000011 | 201 |
| u₈ | 111212110 | 012 | 111111110 | 120 |

All 17 vectors in each configuration have norm 1 and lie on distinct projective lines. Their inner products give exactly the displayed target toggle, including every required nonedge. The connector vectors are

\[
v_-= (111212122\mid211),\qquad
v_+= (111122121\mid211).
\]

Both have norm 0 and have nonzero pairings with all nine W-vectors. Their pairings with u₁,…,u₈ are respectively

\[
(2,0,2,0,1,0,1,0),\qquad
(1,0,2,0,1,0,2,0).
\]

Thus both satisfy the connector invariant. These claims are literal dot products of the displayed twelve-coordinate vectors.

## 7. Induction and saturation

Apply Section 5 to both seed configurations t times. They lie in the same standard space of dimension

\[
12+9t=3(4+3t)=3r
\]

and realize Hᵣ−u₆w₅ and Hᵣ+u₂u₇ with all labels distinct. The connector invariant justifies every further iteration. This is an induction for all t≥0, not an extrapolation from finite computations.

Section 1 excludes Hᵣ from Gᵣ. The first configuration and nonedge transitivity handle every host edge addition. The second configuration and edge transitivity handle every host edge deletion. Hence Gᵣ is Hᵣ-induced-saturated. Complementation commutes with a pair toggle and carries induced copies to complemented induced copies, proving the complementary statement.

## 8. Exact replay and evidence scope

The seed vectors are in `h4_ternary_norm_one_certificate_agent7.json`. The fixed block and seed connectors are in `path_cut_infinite_ternary_certificate_agent7.json`. Run

```sh
python problems/finite-induced-saturation-flip/sims/check_h4_ternary_norm_one_agent7.py
python problems/finite-induced-saturation-flip/sims/check_path_cut_infinite_ternary_agent7.py
```

The second checker verifies (2),(3), both seed connectors, and literal recurrences for r=4,7,10,13,16. At every tested stage it checks all norms, all target-pair adjacencies and nonadjacencies, projective injectivity, and the connector conditions. The recorded replay is `path_cut_infinite_ternary_replay_agent7.json`, with status PASS. The universal conclusion follows from Sections 5 and 7; the finite iterations test the executable recurrence and its transcription.

This theorem supersedes the earlier statement that an infinite saturation lift was blocked by the H₄ deletion seed's sparse biadjacency kernel. That sparse-kernel calculation remains correct. The stronger ambient connector invariant removes it as an obstruction to this geometric extension.
