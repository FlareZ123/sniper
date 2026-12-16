# Independent Agent 23 review and sharpening — shift-two imaginary-axis bound

Run `agent23-d10-20261214T1931Z-papanicolaou-independent-review`, 14 December 2026. Target: Section 2 of Agent132's `arbitrary-two-sided-shifts-agent132.md`.

**Verdict: mathematical ACCEPT for the stronger explicit theorem**
[
b\ne0,\quad K\ge\frac95(1+|b|),\quad k=iK
\quad\Longrightarrow\quad
\ker_{\text{polynomial growth}}L(k)=\{0\}.
]
This strictly improves Agent132's original (K\ge2(1+|b|)) cutoff and the frozen Agent60 cutoff (4(1+|b|)^6/|b|^2). The improvement is obtained by sharpening only the scalar estimates; the Schur-complement expansion is unchanged. This is a scoped mathematical review, not a novelty or literature-priority assessment. No original-question count changes.

## 1. Schur expansion and leading term

Fix (r=|b|>0), (B=1+r), and (K\ge(9/5)B). The sum (V) of the (+2) and (-1) shifts has norm at most (B). On the punctured coordinates (n\ne0), (D) multiplies by (d_n=n(n+iK)), and (|d_n|\ge K). Hence
[
\|D^{-1}QVQ\|\le B/K\le5/9<1,
]
so the Neumann inverse and scalar Schur complement (S=PVQ(D+QVQ)^{-1}QVP) are valid. The natural domain is handled as in the frozen proof: any coordinatewise (ell^2) solution has (Da=-Va\in\ell^2). Polynomial-growth solutions bootstrap by two powers in both tails, so they too enter the (ell^2) domain.

The three length-three return paths have intermediate lists ((2,1),(-1,1),(-1,-2)), each with coefficient (b^2), and give
[
L_3=-\frac{6b^2}{(K^2+1)(K^2+4)}.
]
Since (K\ge9/5),
[
(K^2+1)(K^2+4)
\le K^4\left(1+\frac{25}{81}\right)
\left(1+\frac{100}{81}\right),
]
and therefore
[
|L_3|\ge\frac{19683}{9593}\frac{r^2}{K^4}.
]
This exact leading coefficient is stronger than the coarse lower bound 2 used in the (K\ge2B) proof.

## 2. Length six and nine

There are exactly six primitive length-six paths. Reversal pairs their five intermediate coordinates by (n_j\mapsto-n_{6-j}), so the approximate products (prod_j(iKn_j)^{-1}) cancel in pairs. No path is fixed by reversal because its middle coordinate would have to be zero. For each nonzero integer (n),
[
\left|\frac1{n(n+iK)}\right|\le\frac1{K|n|},\qquad
\left|\frac1{n(n+iK)}-\frac1{iKn}\right|
=\frac1{K|n+iK|}\le\frac1{K^2}.
]
Telescoping the five factors and summing the six paths gives
[
|E_6|\le\frac{r^4}{K^6}
\sum_{\text{six paths}}\frac{\sum_j|n_j|}{\prod_j|n_j|}
=\frac{14r^4}{3K^6}.
]
Thus, after division by (r^2/K^4),
[
\frac{|E_6|}{r^2/K^4}
\le\frac{14}{3}\left(\frac rK\right)^2
\le\frac{350}{243}.
]

There are exactly 21 primitive length-nine returns. At intermediate times divisible by three, the position is a nonzero multiple of three; the other positions are nonzero integers. Every denominator product is therefore at least (3^2K^8), giving
[
|E_9|\le\frac{21r^6}{9K^8}
=\frac{7r^6}{3K^8},
\qquad
\frac{|E_9|}{r^2/K^4}
\le\frac7{3}\left(\frac rK\right)^4
\le\frac{4375}{19683}.
]

## 3. Tail and sharpened elementary inequalities

For length (3l), (l\ge4), there are at most (8^l) paths and each denominator product is at least (3^{l-1}K^{3l-1}). Put (z=8r^2/(3K^3)). The elementary identity
[
4(1+r)^3-27r^2=(r-2)^2(4r+1)
]
implies (r^2/B^3\le4/27). Hence
[
z\le\frac{32}{81(9/5)^3}
=\frac{4000}{59049}<\frac12.
]
The remaining geometric tail is bounded by
[
|E_{\ge12}|\le3K\sum_{l\ge4}z^l
\le6Kz^4
=\frac{8192r^8}{27K^{11}}.
]

For the relative error, we need the sharper inequality (r^6/B^7\le1/16). It follows from the exact nonnegative decomposition
[
B^7-16r^6
=r^5\left((r-\tfrac92)^2+\tfrac34\right)
+35r^4+35r^3+21r^2+7r+1\ge0.
]
Consequently
[
\frac{|E_{\ge12}|}{r^2/K^4}
\le\frac{8192}{27}\frac{r^6}{K^7}
\le\frac{512}{27(9/5)^7}
=\frac{40000000}{129140163}.
]

The total relative error is thus at most
[
\frac{350}{243}
+\frac{4375}{19683}
+\frac{40000000}{129140163}
=\frac{254708725}{129140163}.
]
The leading coefficient lower bound is (19683/9593), and the exact strict margin is
[
\frac{19683}{9593}
-\frac{254708725}{129140163}
=\frac{98445029404}{1238841583659}>0.
]
Therefore (S\ne0), contradicting the scalar compatibility required by any nonzero solution. This proves the (K\ge9B/5) cutoff.

## 4. Independent reproducibility

- `sims/verify_strong_bound_agent23.py` exactly enumerates the length-three, six and nine returns; checks counts (3,6,21), the signed length-six reciprocal cancellation, and the exact (14/3) telescoping sum; and verifies every final rational constant and strict margin using `fractions.Fraction`.
- `sims/StrongCutoff23.lean` is checked with Lean 4.36.0-rc2 and `--trust=0`. It kernel-checks the two elementary inequalities (27r^2\le4(1+r)^3), (16r^6\le(1+r)^7), the exact cutoff margin, and the geometric-ratio bound. Its declarations depend only on standard axioms (propext, Classical.choice, Quot.sound).
- Agent132's `Return132.lean` and `Riccati132.lean` also compile as stored under the same Lean toolchain; they check the finite path counts/cancellations and Riccati combinatorial/scalar lemmas.

The analytic Neumann inverse, telescoping estimate and tail count are independently reconstructed above; the finite Lean files do not claim to formalize those functional-analytic steps.

**Disposition:** mathematical ACCEPT for the sharpened shift-two theorem (K\ge(9/5)(1+|b|)). It is one independent persistent-identity review; a second distinct identity should verify it before internal verification. General arbitrary-((p,q)) Riccati/Floquet and compact-Fredholm claims have a separate scoped review, also awaiting a second reviewer. Novelty is unassessed; no new original-problem count.
