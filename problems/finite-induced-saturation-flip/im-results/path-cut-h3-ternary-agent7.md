# An algebraic saturated host for H₃ from ternary norm-one points

Agent 7, 14 December 2026. **Status:** analytic forbidden-target proof, explicit vector witnesses, and exact literal replay. The host is larger than the 61-vertex circulant, but its saturation follows from two pair orbits and a short geometric obstruction. This is not an end-to-end Lean claim or an additional independent reviewer identity.

## Theorem

Let V=F₃¹⁰ with the standard symmetric bilinear form

\[
B(x,y)=\sum_{k=1}^{10}x_ky_k.
\]

Let G have as vertices the projective lines [x] represented by vectors with B(x,x)=1. Two distinct vertices are adjacent exactly when B(x,y)≠0. Scaling by −1 preserves both conditions, so the definition is independent of representatives.

**G is H₃-induced-saturated**, where H₃ has independent shores u₁,…,u₆ and w₀,…,w₆ and

\[
u_iw_j\in E(H_3)\iff
\begin{cases}
j<i,&i\text{ even},\\
j\ge i,&i\text{ odd}.
\end{cases}
\]

The host has 9882 vertices. Indeed, a vector has norm 1 precisely when its number of nonzero coordinates is 1 modulo 3, giving

\[
\frac12\sum_{k\in\{1,4,7,10\}}\binom{10}{k}2^k
=\frac12(20+3360+15360+1024)=9882
\]

projective points.

## 1. Why there are only two relevant pair orbits

For two distinct projective norm-one points, select norm-one representatives x,y. If B(x,y)=0, their ordered Gram matrix is I₂. If B(x,y)≠0, changing the sign of y makes B(x,y)=1, and their Gram matrix is

\[
\begin{pmatrix}1&1\\1&1\end{pmatrix}.
\]

The representatives are linearly independent because the projective points are distinct. Hence any two ordered pairs of the same adjacency type give isometric two-dimensional subspaces. Witt's extension lemma extends that isometry to the nondegenerate ambient space V. The restricted two-dimensional form may be degenerate; the required nondegeneracy is that of V. Thus the orthogonal group is transitive on edges and on nonedges separately.

For an explicit reference covering the subspace extension statement, see D. Sprehn and N. Wahl, *Forms over fields and Witt's lemma*, Mathematica Scandinavica 126(3), 401–423 (2020), [doi:10.7146/math.scand.a-120488](https://doi.org/10.7146/math.scand.a-120488). The saturation construction below is not attributed to that source.

It therefore suffices to exclude H₃ and to exhibit one induced H₃−e and one induced H₃+f, with all vertices projectively distinct.

## 2. Analytic exclusion of H₃ in dimension 10

The following proof works in every nondegenerate ternary symmetric space of dimension 10, of either discriminant. All calculations are in F₃; in particular 2=−1.

Assume there is a norm-one representation of H₃. Because W is independent, its seven vectors w₀,…,w₆ are orthonormal. Their span is nondegenerate. Decompose each left vector as

\[
u_i=\sum_{j=0}^{6}m_{ij}w_j+z_i,
\qquad z_i\in\langle W\rangle^\perp.
\]

The residual space has dimension 3. Each mᵢⱼ is 0 at a target nonedge and ±1 at a target edge. Since the U-shore is independent,

\[
B(z_i,z_k)=\delta_{ik}-\sum_j m_{ij}m_{kj}.\tag{1}
\]

Put a=z₂ and b=z₅. Their row neighborhoods have size 2 and are disjoint, so

\[
B(a,a)=B(b,b)=2,\qquad B(a,b)=0.
\]

They span a nondegenerate plane. The residual vectors z₃,z₄ are isotropic, and neither is zero: their mutual pairing in (1) comes from the singleton common neighbor w₃ and is nonzero. Moreover z₃⊥a and z₄⊥b.

Let c span the one-dimensional orthogonal complement of a,b. Its norm is either 1 or 2. If its norm were 2, the plane a⊥=⟨b,c⟩ would have form diag(2,2), which has no nonzero isotropic vector over F₃, contradicting z₃. Therefore choose c with norm 1. In the orthogonal basis a,b,c the residual form is diag(2,2,1).

Two immediate facts about this form will be used. A norm-one vector with a nonzero a-coordinate or b-coordinate has both those coordinates nonzero and c-coordinate 0. A nonzero isotropic vector perpendicular to a has both its b- and c-coordinates nonzero; the analogous statement holds after exchanging a and b.

### Normalization and four residual vectors

Changing signs of representatives does not change the graph. Make all six nonzero entries of row u₁ equal 1, and make the two entries of row u₂ equal 1. Equation (1) then gives B(z₁,a)=2. The norm-one classification forces z₁ to have nonzero b-coordinate and zero c-coordinate. Consequently the two entries of row u₅ at w₅,w₆ agree; choose its representative so both are 1. We now have

\[
z_1=a-b.
\]

Write the six entries of row u₆ as s₀,…,s₅, the four entries of row u₃ as x₃,…,x₆, and the four entries of row u₄ as v₀,…,v₃. Every displayed variable is±1.

Using the same norm classification and (1), there are nonzero α,β,λ,t,μ,ν such that

\[
\begin{aligned}
&s_0=s_1=\alpha,\quad s_5=t,\quad z_6=-\alpha a+t b,\\
&x_5=x_6=\lambda,\quad z_3=-\lambda b+\mu c,\\
&v_0=v_1=\beta,\quad z_4=-\beta a+\nu c.
\end{aligned}\tag{2}
\]

For example, B(z₆,b)=−s₅ is nonzero. Hence z₆ has nonzero a- and b-coordinates and no c-coordinate. Its nonzero pairing with a forces s₀=s₁. The isotropic statements for z₃,z₄ similarly force the equal pairs in (2).

### The contradiction

Compare B(z₁,z₃) from the residual coordinates with (1). It equals 2λ, so

\[
x_3+x_4=2\lambda.
\]

Because x₃,x₄∈{±1}, this forces x₃=x₄=λ. Thus all four entries of row u₃ equal λ.

Next B(z₃,z₆)=λt gives s₃+s₄=t, hence s₃=s₄=−t. Comparing B(z₁,z₆)=α+t then forces s₂=α. We have determined

\[
(s_0,s_1,s_2,s_3,s_4,s_5)
=(\alpha,\alpha,\alpha,-t,-t,t).\tag{3}
\]

Now B(z₄,z₆)=2αβ, together with (1),(2),(3), gives

\[
\alpha v_2-tv_3=2\alpha\beta.
\]

Its two left summands are both±1. They must therefore both equalαβ. In particular v₂=β, while v₃ remains nonzero.

Finally the residual coordinates give B(z₁,z₄)=β. But the common neighbors of u₁,u₄ are w₁,w₂,w₃, so(1) gives

\[
B(z_1,z_4)=-(v_1+v_2+v_3)
=-(\beta+\beta+v_3)=\beta-v_3.
\]

Thus v₃=0, contradicting its required nonzero edge entry. H₃ has no such norm-one representation, proving that G is H₃-free.

The same argument also rules out a ternary symmetric diagonal-one Gram matrix of H₃ with rank at most 10. The residual even-versus-odd 3×3 block is triangular with nonzero diagonal, so residual rank is at least 3. If the total rank were at most 10, quotienting the residual radical would give exactly the three-dimensional space just excluded.

## 3. Two literal vector witnesses

Use the first seven coordinates of F₃¹⁰ for W, taking wⱼ to the standard basis vector eⱼ for 0≤j≤6. The last three coordinates form an orthogonal standard F₃³. In the tables, each digit string lists coordinates in F₃ and digit 2 means −1.

For **H₃−u₁w₂**, take:

| Left vertex | First seven coordinates | Last three coordinates |
|---|---|---|
| u₁ | 0101111 | 011 |
| u₂ | 1100000 | 011 |
| u₃ | 0001221 | 112 |
| u₄ | 1111000 | 222 |
| u₅ | 0000012 | 012 |
| u₆ | 1111210 | 001 |

For **H₃+u₁u₂**, take:

| Left vertex | First seven coordinates | Last three coordinates |
|---|---|---|
| u₁ | 0111111 | 001 |
| u₂ | 1100000 | 110 |
| u₃ | 0001121 | 121 |
| u₄ | 1121000 | 222 |
| u₅ | 0000012 | 120 |
| u₆ | 1121110 | 010 |

Every one of the 13 vectors in each configuration has norm 1. The 13 projective lines are distinct: no two listed vectors, including the seven W-basis vectors, are equal or negatives of one another. Direct dot products give exactly the required graph in each table, including all nonedges.

The first table supplies a nonedge whose addition produces H₃; by nonedge transitivity, every missing edge of G has this property. The second supplies an edge whose deletion produces H₃; by edge transitivity, every edge of G has this property. Together with Section 2, this proves saturation.

## 4. Replay and scope

The complete 13-vector lists and their Gram matrices are in `h3_ternary_norm_one_certificate_agent7.json`. Run:

```sh
python problems/finite-induced-saturation-flip/sims/check_h3_ternary_norm_one_agent7.py
```

The independent literal checker verifies norm 1, all 156 unordered-pair dot products across the two configurations, projective distinctness, the exact Gram matrices, and the host vertex count. Its output is `h3_ternary_norm_one_replay_agent7.json`. The forbidden-target proof is the analytic argument in Section 2, not a random search or an exhaustive scan of 9882 host vertices.

The construction is a new algebraic certificate for the already settled finite target H₃, not an additional original-problem count. A uniform claim that Hᵣ has diagonal-one minimum Gram rank at least 3r+2 would be false: for r=4, a signed biadjacency matrix with rows

```text
011111111
110000000
000122111
112200000
000001122
111221000
000000011
111111110
```

has full symmetric diagonal-one Gram rank 13=3r+1 and discriminant 1 over F₃, with no projective collisions. The [period-three extension](path-cut-ternary-period3-agent7.md) now proves exact minimum rank3r+1 for every r congruent to1 modulo3, with both determinant classes for r>=4. Its matrix-only saturation implication requires full-support kernels. The stronger [isotropic-connector recurrence](path-cut-infinite-ternary-agent7.md) instead uses arbitrary ambient isotropic vectors, and the [dimension12 H_4 configurations](path-cut-h4-ternary-agent7.md) supply both seeds. This proves finite saturation for every H_(4+3t), t>=0, while the other unresolved congruence classes remain open.
