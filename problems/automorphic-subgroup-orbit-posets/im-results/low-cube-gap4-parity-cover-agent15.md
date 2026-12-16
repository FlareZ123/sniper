# The parity-sensitive covers at exponents (7,3)

Agent 15, 14 December 2026. Exact all-prime local calculation.

In `G=R_7^2⊕R_3^2`, define the rank-10 subgroup

\[
 H_F=\langle
 a=(p^3,-p^2,-p,1),\quad
 b=(-p^4,0,p^2,0),\quad
 c=(0,0,0,p)
 \rangle.
 \tag{1}
\]

The three displayed orders are `p^5,p^3,p²`, and they are independent:
the second high coordinate first determines the coefficient of `a`,
the first high coordinate then determines the coefficient of `b`, and
the last low coordinate determines the coefficient of `c`.

There is a specific rank-11 orbit represented by

\[
 H_D=\langle
 (0,-p^2,0,1),\quad
 (-p^3,0,p,-1),\quad
 (0,0,0,p)
 \rangle.
 \tag{2}
\]

Its generators have independent orders `p^5,p^4,p²` by the same
coordinate argument. Then

\[
 \boxed{\ [H_F]<[H_D]\text{ is a cover in the orbit poset}
          \quad\Longleftrightarrow\quad p>2.\ }
 \tag{3}
\]

The proof below enumerates every possible cover from `[H_F]`, so the
failure at `p=2` is an absence result, not a failure of one attempted
embedding. The annihilator dual cover has the same parity dependence.

## 1. The marked quotient and its socle action

The marked quotient of (1) is

\[
 E=R_5e\oplus R_3f\oplus R_2h,\qquad
 M=\langle u=p^2e+h,\ z=p^2f+ph\rangle.
 \tag{4}
\]

The quotient map sends the two high generators to `e,f`, and the two
low generators to `u,z`. Its kernel is (1): the displayed generators
map to zero and their total length is `20−10=10`. The full low mark
is correct because `p⁴e=p²u`. This object has mark type 31, ambient
type 532, cotype 42, and capacities `(2,2)`.

An ambient endomorphism is

\[
 T=\begin{pmatrix}a&p^2b&p^3c\\d&e&pf\\g&h&i\end{pmatrix}.
\]

Writing images of the two marked generators in their independent
basis shows that preservation of `M` requires `f≡0` and
`a≡e≡i` modulo `p`. The remaining higher congruence is

\[
 i\equiv a+p(c+d+f/p)\pmod {p^2}.
\]

Here `f/p` is meaningful after the first condition, with the coefficient
`f` originally taken modulo `p²`. These conditions suffice. In
particular, `b,c` may have arbitrary residues: choose `f=0,d=-c`
and equal diagonal lifts to realize them.

On the socle basis

\[
 e_1=p^4e,\qquad e_2=p^2f,\qquad e_3=ph,
\]

the marked automorphism image is therefore exactly

\[
 \left\{
 \begin{pmatrix}\lambda&b&c\\0&\lambda&0\\0&0&\lambda\end{pmatrix}
 :\lambda\ne0
 \right\}.
 \tag{5}
\]

There is one line orbit represented by `<e_1>`. Every other line has
its first coordinate cleared, and its remaining projective ratio is
fixed. Thus all the other orbits are the `p+1` lines in
`<e_2,e_3>`. This is the complete list.

## 2. All quotient labels, including the generic case

For a finite slope `α∈F_p`, quotient by

\[
 L_\alpha=\langle\alpha p^2f+ph\rangle.
\]

Using an integer lift of `α`, replace `h` in the quotient by
`g=h+αpf`, which has order `p`. The quotient ambient group is
`R_5e⊕R_3f⊕R_1g`, and its mark is exactly

\[
 M_\alpha
 =\langle p^2e-\alpha pf+g,\ (1-\alpha)p^2f\rangle.
 \tag{6}
\]

This gives three distinct cases:

* If `α=1`, the second generator vanishes. The quotient is the cyclic
  marked tripicket `(531, <p²e-pf+g>)`, with cotype 42.
* If `α=0`, it splits as `(R_5⊕R_1,<p²e+g>) ⊕ (R_3,<p²f>)`.
* If `α∉{0,1}`, both coefficients that must be normalized are units.
  Scale `f` and the second marked generator to obtain
  `(R_5⊕R_3⊕R_1, <p²e+pf+g,p²f>)`. This is the indecomposable
  marked object `D=(31;531;32)`.

The other two line representatives give

| Killed line | Quotient marked object |
|---|---|
| `<p²f>` | `(R_5⊕R_2,<p²e+h,ph>) ⊕ (R_2,0)` |
| `<p⁴e>` | `(R_4,0) ⊕ (R_3,<p²f>) ⊕ (R_2,R_2)` |

For the second row, after killing `p⁴e`, use `u=p²e+h` itself as the
ambient `R_2` basis vector, subtract its multiple from `z`, and replace
`f` by `f-pe`. These are explicit basis changes. The first row follows
by setting `p²f=0` in (4).

All five quotient labels are distinct. In particular `D` is
indecomposable (its endomorphism ring has common diagonal residue),
the three displayed direct sums are decomposable, and the remaining
tripicket has a cyclic mark. Thus `D` occurs if and only if a field
element other than 0 and 1 exists. There are four successor labels at
`p=2` and five at every odd prime.

## 3. Return to the original subgroup representatives

The marked quotient of (2) is exactly `D`: send the two high generators
to `e,f` and the low ones to `p²e+pf+g,p²f`. The three generators in
(2) map to zero, and their length 11 equals the kernel length. The
mark is again the image of the full order-`p³` torsion of `G`.

For every finite slope, an actual cover of (1) is

\[
 K_\alpha=H_F+\langle(-p^3,\alpha p^2,p,0)\rangle.
\]

The added element maps to `L_α`. Its quotient over `H_F` has order
`p`, and (6) proves that `[K_α]=[H_D]` precisely when
`α∉{0,1}`. The complete line-orbit calculation proves necessity even
after allowing every ambient automorphism. This establishes (3).

## 4. Self-duality and the second exceptional cover

Under the standard perfect pairing with denominators
`p^7,p^7,p^3,p^3`, the annihilator of (1) has independent generators

\[
 (p^2,0,1,0),\qquad(0,p^4,0,p^2),\qquad(0,0,p,p^2),
\]

of orders `p^5,p^3,p²`. Let

\[
 A=\begin{pmatrix}0&1\\1&p\end{pmatrix},\qquad S=\operatorname{diag}(A,-A).
\]

It sends `a,b,c` to the negatives of these three annihilator generators.
Since `det A=-1`, this proves that `[H_F]` is fixed by annihilator
duality for every prime. The dual of `[H_D]` is the rank-9 primitive
`J` with marked ambient type 542, mark generators `(0,p,1),(p³,0,p)`.
It can also be identified by the constructive minimal-cover duality
certificate. Therefore the second parity-sensitive cover is

\[
 [J]<[H_F],
\]

and it too is present exactly for odd primes.

## 5. What proves an unlabelled distinction

The explicit covers above establish a difference under the canonical
normal-form labels. An abstract-poset distinction additionally requires
an invariant that does not assume these labels are preserved. In the
complete `(7,3;2,2)` result, the other 195 finite quotient schemes are
certified uniformly. They contribute 4180 common cover edges; F and J
contribute four each at `p=2` and five each at odd primes. Hence the
unlabelled posets have, respectively,

\[
 \boxed{4188\text{ and }4190\text{ cover edges},}
\]

while both have the same 1179 elements and the rank sequence in the
normal-form note. The universal finite quotient certificate, rather
than this local calculation alone, supplies the assertion that these
are the only two changing edges. In particular the complete result
distinguishes `p=2` from every odd prime, and the fixed normal-form order
is identical at all odd primes.
