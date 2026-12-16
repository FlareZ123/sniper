# A characteristic-two cover obstruction in exponents (7,3)

Agent 15, 14 December 2026. This note gives an analytic local obstruction,
including explicit subgroups and an odd-prime ambient automorphism. It is
combined with the global cover certificate to distinguish the unlabelled
orbit posets; the local argument itself proves failure of the canonical
marked-label comparison at `p=2`.

Write `R_j=Z/p^j`. Consider the marked pairs

\[
 J=(R_5e\oplus R_4f\oplus R_2h,
       \langle u=pf+h,\ v=p^3e+ph\rangle),                 \tag{1}
\]

\[
 F=(R_5a\oplus R_3b\oplus R_2c,
       \langle g=p^2a+pb+c,\ z=pc\rangle).                \tag{2}
\]

These are `S3_6_51` and `S3_6_42` in the literal classical dictionary.
Their marked generator orders are respectively `(3,2)` and `(3,1)`.
Both have capacities `(rho,sigma)=(2,2)` for exponents `(7,3)`.
Their ambient lengths are eleven and ten.

**Local theorem.** A mark-surjective epimorphism `J→F` exists if and
only if `p` is odd. The complete set of isomorphism classes of
order-`p` quotients of `J` has four elements when `p=2` and five
when `p>2`. The extra odd-prime class is exactly `F`.

## 1. Complete local socle-line orbits

In the socle basis

\[
                 e^*=p^4e,\qquad f^*=p^3f,\qquad h^*=ph,
\]

the endomorphism image of `J` is exactly

\[
 \left\{\begin{pmatrix}\lambda&0&b\\0&\lambda&c\\0&0&\lambda\end{pmatrix}
       :\lambda,b,c\in\mathbb F_p\right\}.                 \tag{3}
\]

For completeness, write a general ambient endomorphism as

\[
 Te=Ae+Df+Gh,\quad Tf=pBe+Cf+Ih,
 \quad Th=p^3Ke+p^2Lf+Mh.
\]

An arbitrary element of the mark is
`x u+y v=p³y e+px f+(x+py)h`. Membership of `Tu` forces `B≡0 (mod p)`
and `M≡C (mod p)`; membership of `Tv` forces `M≡A (mod p)`.
There are no restrictions on the socle residues of `K,L`.
Conversely the explicit maps

\[
 Te=e,\qquad Tf=f+(K+L)h,
 \qquad Th=p^3Ke+p^2Lf+h                               \tag{4}
\]

preserve the mark and give arbitrary shears `h*↦h*+K e*+L f*`.
They are ambient automorphisms, and common unit scaling supplies
arbitrary nonzero `lambda`. Thus (3) is the exact automorphism
action when `lambda≠0`.

Every line outside `span(e*,f*)` is equivalent to `<h*>`. Every line
inside that plane is fixed by the projective action. The complete
line-orbit representatives are consequently

\[
 \langle h^*\rangle,\quad \langle f^*\rangle,
 \quad L_\lambda=\langle e^*+\lambda f^*\rangle
       \quad(\lambda\in\mathbb F_p).                       \tag{5}
\]

There are `p+2` line orbits. This is a genuine parameter family; its
quotient isomorphism classes need not all be distinct.

## 2. The parameter calculation

For a nonzero parameter `lambda`, choose a unit lift and put

\[
 f'=f+\lambda^{-1}pe.
\]

In the quotient by `L_lambda`, the new generator `f'` has order
`p³`, while `e,h` still have orders `p⁵,p²`. Replace the marked
generators by `u` and `v+lambda*p*u`. They become

\[
 u=-\lambda^{-1}p^2e+pf'+h,\qquad
 z'=\lambda p^2f'+(1+\lambda)ph.                           \tag{6}
\]

If `lambda` is neither zero nor minus one modulo `p`, define

\[
 a=-\lambda^{-1}e,\qquad
 b=(1+\lambda)^{-1}f',\qquad
 c=h+\frac{\lambda}{1+\lambda}pf'.                         \tag{7}
\]

All coefficients divided by in (7) are units, and these are valid
cyclic basis changes. Equations (6) become

\[
                 u=p^2a+pb+c,\qquad z'=(1+\lambda)pc.
\]

Thus the quotient is exactly `F`.

If `lambda=-1` modulo `p`, the second term of `z'` vanishes because
`ph` has order `p`. Put `a=-lambda⁻¹e` and `c=h+pf'`. The quotient
splits as

\[
 (R_5a\oplus R_2c,\langle p^2a+c\rangle)
       \oplus (R_3f',\langle p^2f'\rangle).                 \tag{8}
\]

The generic set `F_p\{0,-1}` is empty exactly for `p=2`. This is the
source of the exceptional edge. All identities use unit inverses
in the relevant finite cyclic rings; no equal-characteristic
substitution is involved.

## 3. Every remaining quotient, explicitly

The coordinate lines in (5) have the following outputs. The displayed
decompositions also prove that none coincides with the generic class.

| Kernel line | Marked quotient |
|---|---|
| `<e*>` (`lambda=0`) | `(R_4,0) ⊕ (R_4f' ⊕ R_2h', <pf'+h',ph'>)` |
| `<f*>` | `(R_2h',R_2h') ⊕ (R_5e ⊕ R_3f, <p³e−p²f>)` |
| `<h*>` | `(R_5e,<p³e>) ⊕ (R_4f ⊕ R_1h,<pf+h>)` |
| `L_(-1)` | The direct sum in (8) |
| `L_lambda`, `lambda∉{0,−1}` | `F` |

For the first line take `f'=f−pe`, `h'=h+p²e` after killing `p⁴e`.
Then `u=pf'+h'` and `v=ph'`, with the unused `R_4e` unmarked.
For the second take `h'=h+pf` after killing `p³f`; then `u=h'`
and `v−pu=p³e−p²f`. The third decomposition is immediate after
killing `ph`.

The first and third ambient groups have types `(4,4,2)` and `(5,4,1)`,
so differ from `F`'s type `(5,3,2)`. The second has marked type `(2,2)`,
which differs from `F`'s `(3,1)`. The exceptional mixed quotient (8)
is decomposable, whereas `F` is indecomposable. One can see the latter
without the classical table: an ambient endomorphism of `F` preserving
its mark has equal residues on all three cyclic diagonal blocks.
The residue-zero endomorphisms are nilpotent, so this endomorphism
ring has no nontrivial idempotent. Explicitly its socle image is
`{[[lambda,b,c],[0,lambda,0],[0,0,lambda]]}`. Hence (8) cannot be `F`.

The four nongeneric outputs are mutually distinct: their ambient
types distinguish the first and third, and their marked types
distinguish the second from (8). This proves the exact four-versus-five
successor count and the local theorem.

## 4. Explicit original subgroups and an odd-prime automorphism

Let

\[
 G=R_7x_1\oplus R_7x_2\oplus R_3y_1\oplus R_3y_2,
 \qquad w=p^2x_2-py_1+y_2.
\]

Define the following subgroups for every prime:

\[
 H_J=\langle w,\ py_2-p^4x_1,\ p^2y_2\rangle,             \tag{9}
\]

\[
 H_F=\langle w,\ p^5x_1,\ p^3x_2-p^4x_1,\ py_2\rangle.   \tag{10}
\]

Their marked quotients are exactly (1) and (2). For (9), use the
surjection

\[
 x_1\mapsto e,\quad x_2\mapsto f-pe,\quad
 y_1\mapsto pf+h,\quad y_2\mapsto p^3e+ph.
\]

For (10), use

\[
 x_1\mapsto a,\quad x_2\mapsto b+pa,\quad
 y_1\mapsto p^2a+pb+c,\quad y_2\mapsto pc.
\]

The displayed kernel generators give respectively the independent
ambient quotient types `(5,4,2)` and `(5,3,2)`, and the images of
`G[p³]` give the indicated marks. Thus `|H_J|=p⁹` and `|H_F|=p¹⁰`.

For every odd prime, the ambient map

\[
 T x_1=-x_1,\quad T x_2=2x_2,\quad T y_1=y_1,
 \quad T y_2=-py_1+2y_2                                  \tag{11}
\]

is an automorphism and satisfies `T(H_J)⊆H_F`. Directly,
`T(w)=2w`, `T(p²y₂)=2p²y₂`, and

\[
 T(py_2-p^4x_1)=pw-(p^3x_2-p^4x_1)+py_2\in H_F.
\]

At `p=2` no ambient automorphism can send `H_J` into `H_F`.
Such an inclusion, their ranks differing by one, would induce an
order-two-kernel mark-surjective epimorphism `J→F`, excluded by
the complete local analysis above. Therefore these explicit subgroup
labels furnish the prime-two comparison obstruction without relying
on numerical enumeration for its existence or nonexistence.

## 5. Relation to the full unlabelled poset

The capacity-`(2,2)` classical dictionary has exactly two nonuniserial
primitive socle actions, `F` and `J`; each uses the entire available
capacity. Every other label is a sum of uniserial primitives. The
universal global certificate treats their 195 capacity-admissible
antichain quotient schemes. The complete graph has 1,179 labels.
Those schemes contribute 4,180 common covers; `F` and `J` contribute
four each at `p=2` and five each at every odd prime. Thus the exact
numbers of covers are 4,188 and 4,190, respectively. All odd-prime
cover graphs agree under the canonical labels. The two additional
odd-prime edges are the middle chain `J51→F42→D66`, at original
subgroup ranks `9→10→11`.

Consequently the complete orbit posets for `R_7² ⊕ R_3²` are
isomorphic for two primes exactly when both are odd or both equal
two. The total cover count supplies the unlabelled nonisomorphism,
in addition to the explicit labelled obstruction (9)–(11). The
global certificate is `gap4_square_order15.json`; its input and
quotient computations use universal unit pivots over the integers.

The diagnostic files `gap4_local_quotients_p2.json`,
`gap4_local_quotients_p3.json`, and `gap4_local_quotients_p5.json`
agree with the analytic result. They were useful in finding the
cancellation in (6), and are not the proof of its all-prime scope.

## 6. Strict Lean certificate for the constructive identities

`GapFourContainment15.lean` passes Lean 4.36.0-rc2 with
`--error=hasSorry -DwarningAsError=true`. It proves, for an arbitrary
integer `p`, the three displayed generator-image identities for (11),
including the explicit low-coordinate ambient relation in the third
identity. It also proves that the integer `-floor(N/2)` is an inverse
of two modulo every odd integer `N`, hence modulo every power of an
odd `p`, and proves the precise condition for a residue representative
outside `{0,p−1}` to exist: `p>2`.

The named theorems use only the standard axioms `propext` and
`Quot.sound`; no `sorryAx`, additional axiom, or unsafe evaluation is
used. This formalizes the constructive arithmetic and the generic
parameter threshold. The quotient-class classification, the
characteristic-two noncontainment argument, and the complete orbit
poset are proved by the accompanying mathematics and universal
integer certificate, not claimed as part of this Lean file.

## 7. A labelled obstruction throughout a parameter region

The explicit construction has a useful uniform extension. Take any
`b≥3` and `a−b≥4`, and use

\[
 G=R_a x_1\oplus R_a x_2\oplus R_b y_1\oplus R_b y_2.
\]

Keep `w=p²x₂−py₁+y₂` and define

\[
 H_J=\langle w,py_2-p^4x_1,p^2y_2,p^3y_1\rangle,
\]

\[
 H_F=\langle w,p^5x_1,p^3x_2-p^4x_1,py_2,p^3y_1\rangle.
\]

The same quotient presentations give `J` and `F`. Because
`d=a−b≥4`, the high-coordinate part `p^dG` maps into the displayed
mark, while the two low generators map onto it. Thus the relevant
`G[p^b]`-marked quotients really are the same fixed pairs. Their
subgroup ranks are `2a+2b−11` and `2a+2b−10`.

The automorphism (11) still works for every odd prime. Its image of
`p²y₂` is `2p²y₂−p³y₁`, and the added `p³y₁` generator accounts for
the second term. At `p=2` the same local nonexistence proof applies.
Adding full subgroup summands extends the comparison obstruction
to all high and low multiplicities `r,s≥2`.

This establishes failure of the canonical marked-label order
identification throughout `b≥3`, `a−b≥4`, `r,s≥2`. It does not by
itself assert an unlabelled nonisomorphism for every larger type;
the complete 4,188-versus-4,190 cover-count certificate proves that
stronger conclusion for `(a,b,r,s)=(7,3,2,2)`.
