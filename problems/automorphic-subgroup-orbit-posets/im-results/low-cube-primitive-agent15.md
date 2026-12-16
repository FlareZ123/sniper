# The missing self-dual primitive at exponents (6,3)

Agent 15, 14 December 2026. Companion derivation for the finite normal form of
subgroups of `R_6^r ⊕ R_3^s`, where `R_j = Z/p^j` and `p` is any prime.

This note supplies an explicit missing primitive, its endomorphism ring,
stabilizer, annihilator, and three elementary quotient moves. It also gives
literal generators for the seven noncyclic-mark indecomposables needed from
the classical `S_3(R_5)` dictionary. The finite representation theorem itself
is classical; the present calculation makes its application to the fixed
two-block ambient group explicit.

## 1. The primitive in the original group

In `G = R_6 x_1 ⊕ R_6 x_2 ⊕ R_3 y_1 ⊕ R_3 y_2`, put

\[
 a=(p^2,-p,1,0),\qquad
 b=(p^3,0,0,p),\qquad
 c=(0,0,p^2,-p^2),\qquad Z=\langle a,b,c\rangle.
\]

These are independent cyclic generators of orders `p^5,p^3,p`. Indeed, a
relation with coefficients taken modulo these orders first vanishes in the
`x_2` coordinate only when the coefficient of `a` is zero, then in `x_1` only
when the coefficient of `b` is zero, and finally in `y_1` only when the
coefficient of `c` is zero. Thus

\[
 Z\cong R_5\oplus R_3\oplus R_1,\qquad |Z|=p^9.
\]

The associated marked quotient has

\[
 E=R_5e\oplus R_3f\oplus R_1g,
 \qquad
 N=\langle u=(-p^2,p,0),\ v=(0,-p,1)\rangle.
 \tag{1}
\]

Here `u` and `v` have independent orders `p^3,p^2`. Define the epimorphism

\[
 q(x_1)=e,\quad q(x_2)=f,\quad
 q(y_1)=u,\quad q(y_2)=u+v=(-p^2,0,1).
\]

All three displayed generators of `Z` lie in its kernel. The source and
target have lengths 18 and 9, so the preceding independence calculation
proves `ker q=Z`. Furthermore `q(G[p^3])=N`, because
`p^3e=-p(u+v)`. This is precisely the original marked quotient, not an
auxiliary invariant.

Its elementary invariants are

\[
 N\cong R_3\oplus R_2,\qquad
 E/N\cong R_3\oplus R_1,\qquad
 N/p^3E\cong R_2\oplus R_1.
 \tag{2}
\]

For the first quotient use the classes of `e` and `f-pe`; for the second use
`v` and `u+v`, with the relation `p(u+v)=0`. In particular
`p^3E ⊂ N ⊂ E[p^3]`, and both capacity numbers
`ν(E/N), ν(N/p^3E)` are 2. Thus this primitive uses exactly two high and two
low cyclic summands.

## 2. Complete calculation of its endomorphism ring

Every endomorphism of `E` has the form

\[
 T=\begin{pmatrix}
 a&p^2b&p^4c\\
 d&e&p^2f\\
 g&h&i
 \end{pmatrix},
 \tag{3}
\]

where `a` is taken modulo `p^5`, `b,d,e` modulo `p^3`, and `c,f,g,h,i`
modulo `p`. The reused letters in this matrix denote coefficients, not the
ambient generators in (1).

Write a general image of the first marked generator as
`T(u)=u α+v β`, with `α∈R_3, β∈R_2`. Its three coordinates are equivalent
to

\[
 \alpha\equiv a-pb\pmod {p^3},\qquad
 \beta\equiv\alpha-e+pd\pmod {p^2},\qquad
 \beta\equiv0\pmod p.
 \tag{4}
\]

The second source generator has order `p^2`, so its most general image in
`N` is `T(v)=u(p γ)+v δ`, where `γ,δ∈R_2`. Its coordinates give

\[
 \gamma\equiv b-pc\pmod {p^2},\qquad
 \delta\equiv e-pf+p\gamma\pmod {p^2},\qquad
 \delta\equiv i\pmod p.
 \tag{5}
\]

All higher coefficients in (4) and (5) can be chosen exactly when

\[
 \boxed{\ a\equiv e\equiv i\pmod p\ }.
 \tag{6}
\]

There are no further conditions. In particular every upper triangular
socle matrix with a common diagonal residue occurs.

The ambient endomorphism group has cardinality `p^19`: the exponent is
`∑_{i,j}min(λ_i,λ_j)` for `λ=(5,3,1)`. The two independent residue
conditions in (6) therefore give

\[
 |\operatorname{End}(E,N)|=p^{17},\qquad
 |\operatorname{Aut}(E,N)|=(p-1)p^{16}.
 \tag{7}
\]

An ambient endomorphism is invertible exactly when its three diagonal
residues are nonzero. Thus the common-residue map from this marked
endomorphism ring onto `F_p` has precisely the nonunits as kernel. The
ring is local. Consequently `(E,N)` is indecomposable for every prime,
including `p=2`.

By the exact marked-quotient correspondence, this proves that the
displayed subgroup `Z` is a primitive for the fixed two-block problem.
It also proves that it cannot be one of the previously listed direct
sums of smaller-capacity primitives.

## 3. Stabilizer and orbit size in the original group

The map induced on the marked quotient gives an epimorphism

\[
 \operatorname{Aut}(G)_Z\longrightarrow\operatorname{Aut}(E,N).
 \tag{8}
\]

For completeness, this lifting assertion can be seen directly. Given a
marked automorphism `S`, choose arbitrary lifts of `S(e),S(f)` for the two
high generators, and lifts in `G[p^3]` of `S(u),S(u+v)` for the two low
generators. The resulting endomorphism `T` satisfies `qT=Sq`. The map `q`
induces isomorphisms on the two capacity quotients

\[
 G/(G[p^3]+pG)\ \cong\ E/(N+pE),
\]

\[
 G[p^3]/(pG[p^3]+p^3G)\ \cong\ N/(pN+p^3E).
\]

Both have dimension 2. The two diagonal homocyclic residue blocks of `T`
are therefore invertible, which makes `T` an automorphism of `G`.

Every element of the kernel of (8) is uniquely `1+h` with
`h∈Hom(G,Z)`. Conversely every such `1+h` is invertible: all high
coordinates of `Z` lie in `pG`, and

\[
 Z[p^3]=\langle p^2a,b,c\rangle\subseteq pG.
\]

It follows that both diagonal homocyclic residue blocks of `h` vanish.
There are

\[
 |\operatorname{Hom}(G,Z)|
 =p^{2(5+3+1)+2(3+3+1)}=p^{32}
\]

such maps. Together with (7), this gives the exact stabilizer

\[
 |\operatorname{Aut}(G)_Z|=(p-1)p^{48}.
\]

On the other hand

\[
 |\operatorname{Aut}(G)|
 =p^{52}|\operatorname{GL}_2(\mathbb F_p)|^2
 =p^{54}(p-1)^4(p+1)^2.
\]

Hence

\[
 \boxed{\ |\operatorname{Aut}(G)\cdot Z|
       =p^6(p-1)^3(p+1)^2
       =p^6(p-1)(p^2-1)^2.\ }
 \tag{9}
\]

At `p=2` this is 576, exactly the previously missing rank-9 mass. The
proof of (9) is uniform and does not depend on that finite census.

## 4. Explicit self-duality

Use the standard perfect pairing on `G`, with denominators
`p^6,p^6,p^3,p^3`. The annihilator of `Z` has independent generators

\[
 w=(-p,0,1,1),\qquad
 t=(0,p^3,p,0),\qquad
 c'=(0,0,0,p^2).
\]

Direct pairing with `a,b,c` gives zero in `Q/Z`; these generators have
orders `p^5,p^3,p`, so they generate the entire annihilator. The ambient
automorphism

\[
 S=\operatorname{diag}\left(
 \begin{pmatrix}0&1\\1&p\end{pmatrix},
 \begin{pmatrix}1&1\\1&0\end{pmatrix}\right)
\]

satisfies `Sa=w, Sb=t, Sc=c'`. Both determinants are `-1`, so this works
also at `p=2`. Thus the primitive orbit is fixed by annihilator duality.

## 5. The seven noncyclic-mark entries in S_3(R_5)

The following table supplies all seven. A partition such as `531` means
`R_5⊕R_3⊕R_1`; generators are written in that ambient order. The
three type columns record the mark, ambient module, and quotient.

| Entry | Mark type | Ambient type | Mark generators | Quotient type | Admissible for `(6,3)`? |
|---|---:|---:|---|---:|---|
| A | 31 | 42 | `(p,1)`, `(0,p)` | 2 | yes |
| B | 31 | 52 | `(p²,1)`, `(0,p)` | 3 | yes |
| C | 31 | 53 | `(p²,p)`, `(0,p²)` | 31 | yes |
| D | 31 | 531 | `(p²,p,1)`, `(0,p²,0)` | 32 | yes |
| Z | 32 | 531 | `(-p²,p,0)`, `(0,-p,1)` | 31 | yes |
| F | 31 | 532 | `(p²,0,1)`, `(0,p²,p)` | 42 | no |
| J | 32 | 542 | `(0,p,1)`, `(p³,0,p)` | 42 | no |

All displayed generator pairs are independent of the stated orders.
The quotient columns follow by elimination. In entry F, eliminate the
third generator to obtain generators `e,f` with relations
`p^4e=0, p^3f=0, p^2f-p^3e=0`; this gives type 42. In entry J, elimination
gives `p^5e=0, p^3f=0, p^3e-p^2f=0`, again type 42. The first five have
quotient exponent at most `p^3`, while the last two do not.

Here is an elementary indecomposability check for every row, so no
interpretation of a box diagram is needed. The ambient cyclic lengths
within a row are distinct. A marked endomorphism has all its ambient
diagonal residues equal, as follows:

* In A, B and C, the two coordinates of the image of the order-`p^3`
  generator force equality of the two diagonal residues.
* In D, the first and third coordinates of that image identify the first
  and third residues, while the middle coordinate identifies the first
  and second.
* Entry Z is the complete calculation (3)--(6).
* For F, write an ambient map as
  `[[a,p²b,p³c],[d,e,pf],[g,h,i]]`. The image of `(p²,0,1)` forces
  `f≡0` and `a≡i` modulo `p`. The image of `(0,p²,p)` then forces
  `e≡i`.
* For J, write it as `[[a,pb,p³c],[d,e,p²f],[g,h,i]]`. The image of
  `(0,p,1)` forces `b≡0` and `e≡i`. In the image of `(p³,0,p)`, the
  coefficient of the order-`p^3` marked generator is divisible by `p`;
  its second coordinate forces that coefficient to be divisible by
  `p²`. The first and third coordinates then give `a≡i`.

For each row, the common residue is a surjective ring homomorphism to
`F_p` (scalar endomorphisms supply surjectivity). An endomorphism with
nonzero common residue is invertible on the ambient group and hence on
its mark; one with zero residue is not invertible. The ring is local,
and the row is indecomposable. The seven triples of types are distinct,
so these seven objects are pairwise nonisomorphic.

## 6. Exhaustion and the 27 nonzero marked indecomposables

The source input is precisely delimited. Schmidmeier, *Bounded Submodules
of Modules*, Proposition 11, gives 37 indecomposables in
`S_3(k[T]/T^5)` and displays their quiver. Schmidmeier, *Systems of
Submodules and a Remark by M. C. R. Butler*, Theorem 5.4 and its proof,
gives the type-preserving transfer for `S_3(Λ)` when `Λ` is any
commutative uniserial ring of length 6. Restricting to ambient exponent
at most 5 transfers the count 37 to `S_3(Z/p^5)` for every prime. These
are [primary source 1](https://arxiv.org/pdf/math/0408181), printed
pages 15--16, and [primary source 2](https://arxiv.org/pdf/math/0507559),
printed page 20. This use does not infer a mixed-characteristic theorem
from an equal-characteristic theorem alone.

There are already 30 cyclic-mark or zero-mark indecomposables in that
category: the five zero marks on `R_t` for `1≤t≤5`, and the 25 increasing
height sequences of lengths 1, 2, or 3 in `{0,1,2,3,4}`. For a sequence
`h_0<⋯<h_{l-1}`, take the endpoints `i` of its maximal consecutive runs,
put an ambient summand `R_{h_i+1}` at each endpoint, and take the marked
generator with coordinate `p^{h_i-i}` in that summand. This is the usual
minimal cyclic embedding specified by its height sequence. Distinct
sequences are distinguished by the heights of the successive powers of
a generator. Together with the seven independently checked rows above,
the total is 37, so the table exhausts the noncyclic case.

For the `(6,3)` marked problem one also requires `p³E⊂M`, equivalently
the quotient must have exponent at most `p³`. Of the 30 cyclic/zero
entries, exactly nine fail:

| Mark length | Excluded entries |
|---:|---|
| 0 | zero marks on `R_4,R_5` |
| 1 | height sequence `(4)` |
| 2 | `(0,4),(1,4),(2,4)` |
| 3 | `(0,1,4),(0,2,4),(1,2,4)` |

Exactly entries F and J fail in the noncyclic table. Thus 26 nonzero
indecomposable pairs have ambient exponent at most 5 and both mark and
quotient exponent at most 3. The only further one is
`(R_6,p³R_6)`: if `E=R_6^t⊕F` with `F` of exponent at most 5, then any
`p³E⊂M⊂E[p³]` splits as

\[
 (E,M)\cong(R_6^t,p^3R_6^t)\oplus(F,M\cap F).
\]

Indeed `E[p³]` projects into `p³R_6^t` on the first factor, and that
factor is already contained in `M`, so it can be subtracted from every
marked element. Consequently the complete marked dictionary has
`26+1=27` nonzero indecomposables. Two slack choices for unused ambient
high and low generators yield the 29 original-group primitive labels
in the companion normal-form note.

The five noncyclic capacities `ν(E/M),ν(M/p³E)` are respectively
`(1,2),(1,1),(2,1),(2,1),(2,2)` for A,B,C,D,Z. They explain exactly why
one additional `(2,2)` label was needed. The full capacity count is

\[
 [x^r y^s]\frac{1}{
 (1-x)^7(1-y)^4(1-xy)^{12}(1-x^2y)^4
 (1-xy^2)(1-x^2y^2)}.
\]

## 7. The three socle-line quotient moves for Z

The basis `(p⁴e,p²f,g)` identifies `E[p]` with `F_p^3`. By (3)--(6),
the marked automorphism group induces exactly the matrices

\[
 \begin{pmatrix}\lambda&b&c\\0&\lambda&f\\0&0&\lambda\end{pmatrix},
 \qquad \lambda\ne0.
\]

It therefore has exactly three orbits on lines, represented by
`<p⁴e>`, `<p²f>`, and `<g>`: clear the coordinates above the last
nonzero coordinate and then scale. The quotient marked pairs decompose
as follows:

| Killed line | Quotient marked pair |
|---|---|
| `<p⁴e>` | `(R_4⊕R_1, <-p²e+g>) ⊕ (R_3,<pf>)` |
| `<p²f>` | `(R_5⊕R_2, <-p²e+pf>) ⊕ (R_1,R_1)` |
| `<g>` | `(R_5,<p²e>) ⊕ (R_3,<pf>)` |

For the first row replace `f` by `f-pe`; for the second replace `g` by
`g-pf`; the third is immediate. Each resulting pair has capacities
`(2,2)`. These are three explicit rank-one successor orbits for the
primitive in the fixed ambient group. This local calculation does not
assert that arbitrary direct sums have a prime-independent order;
interactions between distinct primitive summands require the complete
Hom or socle-action calculation.
