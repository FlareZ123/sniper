# The remaining (8,5) case as a constrained subspace problem over 83 types

Agent 15, 14 December 2026. A complete reduction, not a completed
classification of the resulting subspace orbits.

For `G=R_8^r⊕R_5^s`, the exact dual marked model consists of pairs
`(D,N)` with

\[
 p^5D\subseteq N\subseteq D[p^3],\qquad
 \nu(N)\le r,\qquad\nu(D[p^3]/N)\le s.       \tag{1}
\]

Every `R_8` summand splits as `(R_8,p⁵R_8)`, since its entire
`p³`-torsion is already forced into the mark. Remove these summands.
The remaining ambient group has exponent at most `p⁷`.

## 1. Canonical reduction to exponent six

Put

\[
 K=D[p^6].
\]

Since `N` is killed by `p³`, it lies in `K`. The pair `(K,N)` satisfies

\[
 p^5K\subseteq N\subseteq K[p^3],\qquad \exp K\le p^6. \tag{2}
\]

The complete classical 84-type `S_3(R_6)` dictionary applies. Its
universal cotype certificates show that exactly **83** types satisfy
`exp(K/N)≤p⁵`; the sole excluded primitive is `(R_6,0)`. Thus `(K,N)`
is a unique direct sum from an explicit finite list, at every prime.

Set

\[
 V=K/pK,\qquad
 F=\{x+pK:p^4x\in N\}\subseteq V,
 \qquad \pi:V\longrightarrow p^5K,
 \quad \pi(x+pK)=p^5x.                     \tag{3}
\]

These are well defined: `p⁵K⊂N` makes the condition defining `F`
independent of the chosen representative, and `p⁶K=0` makes `π`
well defined. Both maps are natural for marked homomorphisms.

## 2. Exact extension classification

**Proposition.** For a fixed marked pair `(K,N)` satisfying (2), marked
pairs `(D,N)` satisfying (1), with `D[p⁶]` identified with `K`, are
classified by subspaces

\[
 W\subseteq F\subseteq K/pK,
 \qquad W\cap\ker\pi=0.                    \tag{4}
\]

For classification without a fixed identification of `K`, take the
orbits of these subspaces under `Aut(K,N)`.

**Forward construction.** In a given `D`, define

\[
 W=pD/pK.
\]

Here `pD⊂K` and `pK⊂pD`. Moreover `p²D⊂pK`, so `W` is an elementary
subspace of `K/pK`. If `px+pK` belongs to the kernel of `π`, then
`p⁶x=0`, whence `x∈K` and `px∈pK`. Thus `π|W` is injective.
Finally `p⁴(px)=p⁵x∈N`, so `W⊂F`.

**Reverse construction.** Given (4), choose a basis `w_1+pK,…,w_a+pK`
of `W` and adjoin elements `x_i` to `K` with the relations

\[
 px_i=w_i.                                  \tag{5}
\]

Equivalently take the quotient of `K⊕Z^a` by the elements
`(-w_i,p e_i)`. The map from `K` is injective: an integer combination
of these relations lying in `K⊕0` has every coefficient zero, since
its free coordinates are multiples of `p`. The quotient by `K` is
`(Z/p)^a`.

Every element outside `K` has some nonzero coefficient modulo `p` on
the `x_i`. Its `p⁶` multiple is the corresponding nonzero linear
combination of `p⁵w_i`, because `π|W` is injective. Hence precisely
the elements of `K` are killed by `p⁶`:

\[
 D[p^6]=K.
\]

Also `p⁷D=0`. The condition `w_i+pK∈F` gives `p⁵x_i=p⁴w_i∈N`,
and (2) already gives `p⁵K⊂N`; therefore (1) holds. The mark remains
killed by `p³` because it is unchanged as a subgroup of `K`.

Changing a lift `w_i` by `pz_i` is absorbed by replacing `x_i` by
`x_i+z_i`. A change of basis of `W` is absorbed by the same invertible
change of the adjoined generators, with such lift adjustments. Thus
(5) depends only on `W`, up to isomorphism fixing `K`. Any marked
isomorphism of the resulting `D` restricts to a marked isomorphism of
its characteristic subgroup `D[p⁶]` and carries `pD/pK` to the
corresponding `W`. Conversely every marked isomorphism of `K` carrying
one `W` to another lifts through (5). This proves the proposition.

## 3. Exact morphisms, automorphism masses and strict embeddings

Write `D_W` and `D'_{W'}` for two extensions. Restriction gives

\[
 \operatorname{Hom}((D_W,N),(D'_{W'},N'))
 \longrightarrow\operatorname{Hom}((K,N),(K',N')).
\]

Its image consists exactly of marked maps `f` whose induced map on
tops carries `W` into `W'`. Necessity follows from
`W=pD/pK`. Conversely, for a basis lift `w_i` and an adjoined
generator `x_i`, the top condition says `f(w_i)∈pD'`. Choose `y_i`
with `py_i=f(w_i)` and set `x_i↦y_i`. Together with `f` on `K`, these
assignments satisfy every presentation relation (5) and give a marked
lift. The choices of each `y_i` differ independently by an element
of `D'[p]=K'[p]`.

Since lengthening cyclic summands leaves their number unchanged,
`ν(D')=ν(K')`. Equivalently, both `D'/K'` and `pD'/pK'` have length
`dim W'`, so `len(D'/pD')=len(K'/pK')`. Therefore

\[
 |\operatorname{Hom}((D_W,N),(D'_{W'},N'))|
 =p^{(\dim W)\nu(K')}
  |\{f\in\operatorname{Hom}((K,N),(K',N')):
          \bar f(W)\subseteq W'\}|.        \tag{6}
\]

The restriction kernel consists of maps vanishing on `K`, with image
in `D'[p]⊂K'`. Two such kernel maps compose to zero. Thus restriction
identifies the extension category, modulo a square-zero ideal, with
the explicit constrained-subspace category of the triples `(K,N,W)`.

In particular,

\[
 \boxed{|\operatorname{Aut}(D_W,N)|
 =p^{(\dim W)\nu(K)}
   |\operatorname{Stab}_{\operatorname{Aut}(K,N)}(W)|.}     \tag{7}
\]

A lift of a base stabilizer is invertible: it is invertible on `K`
and on `D/K≅W`. All kernel perturbations of the identity are
invertible because their squares vanish. This proves both the
surjectivity onto the stabilizer and the stated kernel size.

The bridge also retains the exact order condition. A lift is
injective if and only if its restriction to `K` is injective: any
nonzero kernel in a finite abelian `p`-group meets its socle, which
lies in `K`. For an injective lift `j`, an element outside `K` has
order `p⁷` and cannot map into `K'=D'[p⁶]`. Since `N'⊂K'`, it follows
that

\[
 j^{-1}(N')=N
 \quad\Longleftrightarrow\quad f^{-1}(N')=N.               \tag{8}
\]

Thus the original orbit order reduces exactly to base strict marked
injections preserving the chosen extension subspaces. No independent
lifting obstruction remains.

## 4. Capacities and ranks do not need new extension calculations

Since `D[p³]⊂D[p⁶]=K`,

\[
 D[p^3]=K[p^3].                              \tag{9}
\]

Thus **both** capacities in (1) depend only on the classical base pair:

\[
 \rho=\nu(N),\qquad \sigma=\nu(K[p^3]/N).
\]

They are unaffected by the subspace `W`. Meanwhile

\[
 \operatorname{len}D=\operatorname{len}K+\dim W,
 \quad h(H)=8r+5s-\operatorname{len}K-\dim W,\tag{10}
\]

before restoring the split `(R_8,p⁵R_8)` components. Those components
have capacity `(1,0)`, ambient length eight, and minimal original
subgroup rank zero. The two unused original-generator padding labels
have ranks eight and five as usual.

Consequently the remaining classification problem is precisely:
for each capacity-bounded direct sum of the 83 classical base pairs,
classify the `Aut(K,N)`-orbits of subspaces `W⊂F` transverse to
`ker π`. This is a linear subspace problem attached to a finite
explicit additive dictionary. It does not involve an unclassified
mixed-characteristic `S_3(R_7)` ambient category as an input.

## 5. Literal all-prime data for the subspace functor

`gap3_b5_extension_space.py/.json` computes the space `F` for each of
the 83 primitive bases. With ambient cyclic exponents `e_i` and
independent marked generators `g_j`, it solves

\[
 p^4x=\sum_jg_j u_j
\]

modulo each ambient `p^{e_i}` and projects the full solution group to
`x mod p`. The same universal integer-series unit-pivot engine as in
the completed finite dictionaries proves every displayed residue
basis for all primes. The map `π` is simply the projection onto the
coordinates of ambient cyclic length six, followed by multiplication
by `p⁵`. The output records this projection of every basis vector.

As one useful restriction, many primitives have zero projected
extension space and cannot individually be lengthened. Of the four
base primitives whose transpose-top actions fail the simple flag
criterion, types `44`, `45`, and `46` have zero length-six projection.
Type `47`, with ambient 66431, has a one-dimensional permitted
length-six projection, supported on its first cyclic block. These
facts constrain the remaining subspace problem; they do not prove
that all mixed direct sums have finitely many indecomposable extensions.

Exactly 19 of the 83 base primitives have nonzero `π(F)`: their
dictionary indices are

`3,14,25,28,36,38,39,47,48,49,50,60,62,69,70,72,79,82,87`.

Each of these images has dimension one. Therefore, for a base
decomposition with multiplicities `m_i`,

\[
 \dim W\le\sum_{i\text{ in the 19-element list}}m_i.
\]

The other 64 types can still interact with the graph of `W` through
their `F`-coordinates, so they cannot simply be discarded from the
subspace-orbit problem.

## 6. Boundary of this result

The known one-parameter family in `S_3(R_7)` has quotient exponent
`p⁶`, so it does not by itself answer this quotient-exponent-five
problem. Conversely, the equal-characteristic tame description of
`S_3(k[t]/t⁷)` does not by itself transfer a complete classification
of (1) to mixed characteristic.

The proposition above is unconditional and exact for every prime.
A complete normal form for the constrained subspaces (4), and the
resulting subgroup-orbit order for `(8,5)`, remain open in this note.
The completed `(7,4)` and `(7,3)` theorems do not rely on resolving
this remaining problem.
