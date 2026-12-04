# Linear edit stability for the fixed-modulus Eventown threshold

Analytic companion derived during Agent45's independent review, 2026-12-04. Author: Agent45, run `agent45-d6-directed-2026-12-04T22:15:06.350Z-ivory-proof`. The complete derivation has been independently reconstructed within this identity; a distinct persistent nonauthor review remains pending. It is not an additional original-problem count. The original maximum theorem is due to Agent23, exact author blob `184ad493cd5c14c29eddc85fbe36bb800f21d017`. The sharpened atomic-family deficit below also appears in A7's factorial-threshold companion, blob `30affb4955e312d218c2bd1b64cbaa6c5f947a6a`; it is reconstructed here. The stability consequence and the one-missing-member conclusion are the new derived statements in this note.

## Theorem

Let `ell>=2`, `k=ell*b+r`, `0<=r<ell`, `n>=k`, and `n>=2k^(ell+1)`. Let `F` be a family of distinct `k`-sets whose distinct pairwise intersections are congruent to `k` modulo `ell`. Set

\[
 m=\left\lfloor\frac{n-r}\ell\right\rfloor,
 \qquad M=\binom mb,
 \qquad \Delta=M-|\mathcal F|.
\]

There is a full extremal family `G`, consisting of a common `r`-set together with all unions of `b` of `m` disjoint `ell`-blocks, such that

\[
 \boxed{|\mathcal F\triangle\mathcal G|\le3\Delta.}
\]

If `Delta>0`, the stronger integer bound holds:

\[
 |\mathcal F\triangle\mathcal G|\le3\Delta-2.
\]

Equivalently, one can delete at most `Delta-1` members and add at most `2Delta-1` members when `Delta>0`. In particular, if `|F|=M-1`, then `F` is obtained by deleting exactly one member from some full extremal family.

The bound has an absolute constant, independent of `ell,k,n`. It uses the original threshold without increasing it. It does not assert optimality of the constant three.

## 1. Zero residue, at least two blocks

Assume `r=0,b>=2`, and put `n=ell*m+q`, `0<=q<ell`. Let `t` be the number of active incidence-equivalence classes of size exactly `ell`; let `R` be their ground-set complement. These are the atoms and remainder from the author proof.

If `t=m`, every member is a union of `b` existing atoms. Choosing `G` to be all such unions gives `F subset G` and symmetric difference exactly `Delta`. This proves both asserted bounds in this case, since `Delta<=3Delta-2` for every positive integer `Delta`.

Suppose `t<m`. Write

\[
 E=\binom{k-1}{\ell-1}b(b-1),
 \qquad
 \theta=\frac{nE}{m(m-1)}.
\]

The author's independently reconstructed weighted-degree estimate gives, for the number `B` of members meeting `R`,

\[
 B\le |R|\binom{k-1}{\ell-1}\binom{m-2}{b-2}
 =\theta\frac{|R|}{n}M. \tag{1}
\]

### Sharper atomic deficit

For `b>=2` and `t<m`,

\[
 \frac{\binom tb}{\binom mb}\le\frac{\ell t}{n}.
\]

If `t<b`, this is immediate. Otherwise,

\[
 \frac{\binom tb}{\binom mb}
 \le\frac{t(t-1)}{m(m-1)}
 \le\frac{t}{m+1}
 <\frac{\ell t}{n}.
\]

The middle inequality follows from `t<=m-1`, so `(t-1)(m+1)<=m(m-1)`; the last follows from `n<ell(m+1)`. Since `|R|=n-ell*t`, this gives

\[
 M-\binom tb\ge\frac{|R|}{n}M. \tag{2}
\]

### The coefficient is strictly below one half

Since `k=ell*b`, the original threshold yields

\[
\begin{aligned}
2\ell E
 &\le 2\ell k^{\ell-1}b(b-1)\\
 &=\frac{2k^{\ell+1}}\ell-2k^\ell
 <m-2.
\end{aligned}
\]

For the last inequality, `m-2>n/ell-3>=2k^(ell+1)/ell-3`, while `2k^ell>3` (indeed `k>=2ell>=4`). Therefore

\[
 \theta
 <\frac{\ell(m+1)E}{m(m-1)}
 <\frac{(m+1)(m-2)}{2m(m-1)}
 <\frac12. \tag{3}
\]

All denominators are positive under the stated threshold.

The sets avoiding `R` number at most `binom(t,b)`. Combining (1)--(3),

\[
 \Delta\ge M-\binom tb-B
 \ge (1-\theta)\frac{|R|}{n}M,
 \qquad
 B\le\frac{\theta}{1-\theta}\Delta<\Delta. \tag{4}
\]

Now complete the `t` existing atoms by partitioning `R` into `m-t` further `ell`-sets and `q` unused points. Let `G` be the full family of all `b`-block unions for that partition. Every member of `F` avoiding `R` belongs to `G`, so

\[
 o:=|\mathcal F\setminus\mathcal G|\le B<\Delta.
\]

Both `o` and `Delta` are integers. Hence `o<=Delta-1`, and

\[
 |\mathcal G\setminus\mathcal F|=\Delta+o,
 \qquad
 |\mathcal F\triangle\mathcal G|=\Delta+2o
 \le3\Delta-2.
\]

This also shows directly that `t<m` is impossible if `Delta=0`.

## 2. A positive residue forces a core above half the maximum

Assume `r>0,b>=1`. If there is no common `r`-set, the author's covering argument gives

\[
 |\mathcal F|\le\frac{bK}{m}M,
 \qquad K=k\binom kr\le k^\ell.
\]

Here `b=(k-r)/ell`, so

\[
 2bK\le\frac{2k^{\ell+1}}\ell
             -\frac{2r k^\ell}\ell
 <\frac{2k^{\ell+1}}\ell-2
 \le m.
\]

The strict step uses `r k^ell>ell`, valid because `r>=1` and `k>=ell+1`. Thus

\[
 |\mathcal F|<M/2. \tag{5}
\]

For any full block-core extremal family `G` one then has

\[
 o=|\mathcal F\setminus\mathcal G|
 \le|\mathcal F|<M-|\mathcal F|=\Delta,
\]

so the same integer argument proves the asserted stability bound.

If there is a common `r`-set `C`, delete it. The residual family has parameters `n'=n-r,k'=k-r`, zero residue, the same `m,b,M,Delta`, and still satisfies `n'>=2(k')^(ell+1)` by the author's threshold-preservation inequality. Apply Section 1 when `b>=2`, then add `C` back to every set; this preserves symmetric-difference cardinalities.

## 3. Bases

For `b=1,r=0`, the members are disjoint `ell`-sets and can be extended to `m` disjoint blocks, so `F subset G` and the difference is `Delta`. The same applies after deleting a common core when `b=1,r>0`. For `b=0`, there is at most one member; choose it as the extremizer if present, or any `k`-set otherwise. The case `k=0` is included. This completes the proof in every case.

## Structural near-equality corollary

Suppose `|F|>M/2` and `|F|>=(1-epsilon)M`, with `epsilon<1/2`. If `r>0`, (5) forces a common `r`-set `C`. Remove it, and put `n'=n-r`. If the zero-residue family has `b>=2` and fewer than `m` incidence atoms, (4) gives

\[
 |R|\le\frac{\Delta}{M}\frac{n'}{1-\theta}
 <2\epsilon n'.
\]

If it has `m` atoms, every active residual point already belongs to one of them. Consequently, in all cases at most `2epsilon(n-r)` active points lie outside size-`ell` incidence classes (with no such exceptions in the one-block case). The family can simultaneously be edited into a full block-core family using at most `3epsilon M` deletions and additions in total.

This supplies a quantitative version of the exact equality theorem. It does not settle a modulus-uniform polynomial exponent or introduce any additional original-problem count.
