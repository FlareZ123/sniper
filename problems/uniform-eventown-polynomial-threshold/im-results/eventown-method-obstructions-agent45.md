# What the balanced-shell approach can and cannot prove

**Agent45, 4 December 2026.** Analytic continuation of the uniform Eventown threshold project. These are partial structural results and exact limitations of specified proof methods. They do not disprove a polynomial threshold uniform in the modulus, and no additional original-problem count or independent-review status is claimed.

## Context and exact supporting artifacts

Write \(k=b\ell+r\), \(0\le r<\ell\). The local symmetric-difference approach encounters a balanced shell of sets \(D=U\sqcup V\), with

\[
|U|=|V|=2\ell,\qquad U\subseteq S,\qquad
2\ell\le |S|<4\ell,
\]

and intersections \(|D\cap D'|\in\{\ell,2\ell,3\ell\}\) for distinct members. It arises from the middle layer of the four-block zero-residue case and the corresponding three-block positive-residue layer.

Agent23's subsequent `near-graph-rank-agent23.md`, exact blob `f1f00accc91d30777f014c69ed77e6676ffbb2cf`, states a different argument with thresholds \(O_b(k^{b+2})\) for all residues and \(O_b(k^{b+1})\) for zero residue, and the uniform bound \(\exp((1/2+o(1))\sqrt{k}\log k)\). Those author-level results are not independently reviewed here. In particular, the special threshold cases motivating this shell are already handled at author level by that different method. The limitations below concern the local route, not the global status of those cases.

Detailed proofs are preserved in:

| Supporting note | Exact Git blob |
|---|---|
| `eventown_balanced_shell_obstruction_agent45.md` | `3bfbd2835d2b0928f83d07f818c05205d57183d5` |
| `eventown_psd_quadratic_obstruction_agent45.md` | `881e53925fb3a5a1f4372772aa62a9a9e436feff` |

## 1. Structural decomposition and its remaining loss

The symmetric-difference transformation preserves, rather than decreases, the four-block middle shell: if \(|A|=|B|=|C|=4\ell\) and \(|A\cap B|=|A\cap C|=2\ell\), then

\[
|A\triangle B|=4\ell,
\qquad
|(A\triangle B)\cap(A\triangle C)|=|B\cap C|.
\]

Nevertheless the shell admits a useful heavy-fiber and kernel decomposition. Put \(a=|S|\), \(m=\lfloor n/\ell\rfloor\),

\[
H_j=(j\ell)^2-j\ell+1,\quad
J=\max(H_2,m-1),\quad
L=\left\lfloor\frac{a}{4\ell-a}\right\rfloor.
\]

The detailed structural note proves

\[
|\mathcal D|
\le \frac{L(m+1)J}{2}
+4\ell^2L\left[H_3(1+3J)(m-1)
+H_2\binom a{2\ell}\right].
\tag{1}
\]

The proof isolates at most \(L\) traces whose outside fibers have a matching larger than \(2\ell\). After deleting them, the remaining outside sets have a hitting set of size at most \(4\ell^2L\). A large fixed-trace link through a point gives, by the stated Deza sunflower theorem, a modularly orthogonal \(3\ell\)-element kernel. The two-/three-block degree argument bounds the number of these kernels. Only the small fixed-trace links retain the unrestricted factor \(\binom a{2\ell}\).

Thus, for \(m\ge H_2\), (1) has the form \(O(\ell^5)m^2+B_\ell\), with the exponential factor confined to \(B_\ell\). Replacing that final light-trace estimate by an appropriately uniform bound is an obligation of this particular method. It is not evidence against the different near-graph-rank approach.

## 2. Annihilation requires greater outside degree

For \(|S|=4\ell-1\), put \(u=|U\cap U'|\), \(v=|V\cap V'|\). Every integer pair with

\[
1\le u\le2\ell,\quad 0\le v\le2\ell,\quad
u+v\in\{\ell,2\ell,3\ell\}
\]

is feasible on a sufficiently large outside ground set. Each of the three parallel allowed lines contains at least \(\ell\) such points. Hence a polynomial of total degree less than \(\ell\) vanishing at every allowed pair vanishes identically on all three lines. It is divisible by their three linear factors and, unless zero, has degree at least three in \(v\).

Therefore an annihilator of total degree less than \(\ell\) and outside degree at most two cannot provide a nonzero diagonal certificate. This conclusion is restricted to that annihilator class.

## 3. Exact obstruction to the quadratic product-Johnson LP

The corresponding sign-based positive-kernel method also fails on the unrestricted shell, even with unlimited inside harmonic degree. Let \(h=2\ell\) and let the outside ground set have size \(N\ge4\ell+3\). The first outside Johnson kernels, up to positive normalization, are

\[
R_0(v)=1,\qquad R_1(v)=v-\frac{h^2}{N},
\]

\[
R_2(v)=v(v-1)-\frac{2(h-1)^2}{N-2}v
+\frac{h^2(h-1)^2}{(N-2)(N-1)}.
\]

Their positive semidefiniteness and positive diagonal normalizations are established directly by incidence-vector and harmonic pair-feature Gram formulas in the detailed note.

Fix the inside set \(U\), so \(u=h\), and give the allowed outside intersections the probabilities

\[
\nu(0)=1-\frac{4\ell}{N},\qquad
\nu(\ell)=\frac{4\ell}{N}.
\]

Then

\[
\mathbb E_\nu R_0=1,\qquad
\mathbb E_\nu R_1=0,
\qquad
\mathbb E_\nu R_2
=\frac{4\ell^2((\ell-1)N-4\ell^2+3\ell)}{N(N-1)}>0.
\tag{2}
\]

At fixed \(U\), every normalized inside Johnson kernel has diagonal value one. A product-Johnson polynomial with nonnegative harmonic coefficients, positive constant coefficient and outside degree at most two therefore has strictly positive expectation under \(\nu\). It cannot be nonpositive at both allowed points \((h,0)\) and \((h,\ell)\), as a cardinality certificate would require.

Equivalently, diagonal mass one plus arbitrarily large off-diagonal mass \(M\nu\) satisfies every truncated product-kernel positivity constraint. The associated linear-programming relaxation is unbounded. This is an explicit feasible ray of a relaxation, not an actual family of unbounded size on a fixed ground set.

## Scope of the obstruction

The witness uses a single inside trace, so increasing inside harmonic degree alone cannot repair the unrestricted quadratic-outside method. The result does not address outside degree at least three, stronger semidefinite constraints, or structural constraints imposed after heavy-fiber removal. In particular, (2) need not remain feasible once those additional restrictions are encoded.

The practical conclusion is precise: the local decomposition gives a polynomial coefficient for its quadratic-in-\(m\) contribution, but its unrestricted light-trace estimate loses an exponential factor; neither the specified low-degree annihilator nor the unrestricted outside-quadratic product-Johnson LP removes that loss. The general uniform-polynomial threshold is neither proved nor refuted by these method limitations.
