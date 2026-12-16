# General interior-core residue law for every northwest puncture

**Agent 3, 2026-12-14. Complete author-level theorem and exact reduction. Independent review and external novelty pending.** #4441, general residue-law lane. This is not a proof of the residual integer-monoid budget for arbitrary cores, or of the general repaired skew bound.

## 1. Statement

Let \(\lambda=(r+1,\nu_1+1,\ldots,\nu_\ell+1,1^{s-\ell})\), where \(r,s\ge1\), \(\nu\ne\varnothing\) is a partition with \(\nu_1\le r\), \(\ell=\ell(\nu)\le s\). Thus \(\nu\) is the interior core obtained by removing the first row and first column of \(\lambda\). Write \(n=r+s,\ m=|\nu|,\ N=n+m\), \(L_j(t)=\prod_{i=0}^{j-1}(t+i)\). Let \(\Omega_{\sigma}(t)\) count weak maps from the Young poset of a (possibly skew) shape \(\sigma\) into \([t]\); the empty shape has order polynomial 1.

**Theorem.** For every \(0\le k<\min(r,s)\),
\[
 \boxed{\quad \Omega_{\lambda/(1)}'(-k)=
 \frac{r!s!}{(n+1)!}\Omega_{\nu/(1)}(1-k).\quad}
\]
Equivalently, writing \(A_k=rs\binom{r-1}k\binom{s-1}k\), every residue of the normalized rational quotient is
\[
 \boxed{\quad \operatorname{Res}_{t=-k}\frac{N!\Omega_{\lambda/(1)}(t)}{L_r(t)L_s(t)}
   = \frac{N!}{(n+1)!}A_k\,\Omega_{\nu/(1)}(1-k).\quad}
\]
These are the only possible poles and they are at most simple.

The identity includes all arm lengths, all interior cores, and arbitrary height. In particular \(\Omega_{\lambda/(1)}'(0)=r!s!/(n+1)!\) whenever the interior is nonempty, regardless of the core shape and size. **This k=0 specialization is prior-implied**, namely Proposition 4.1 of [Ferroni--Morales--Panova, arXiv:2503.16403v3](https://arxiv.org/html/2503.16403v3#S4); the candidate new contribution is the simultaneous nonzero-root derivative law, explicit signed residue transport, and fixed-core reduction.

## 2. Proof by one determinant column operation

Use the standard Kreweras determinant for weak order polynomials of skew Young shapes, with rows and columns indexed from 0:
\[
 \Omega_{\lambda/\mu}(t)=
 \det\left[\binom{t+\lambda_i-\mu_j-1}{\lambda_i-\mu_j-i+j}\right]_{0\le i,j\le s}.
\]
Here \(\mu=(1,0,\ldots,0)\), and a negative lower binomial index is interpreted as 0. For a nonnegative lower index \(b\), \(\binom{x}{b}\) is the falling-factorial polynomial divided by \(b!\), so the formula extends to all real \(t\). This is the same determinant used in the existing FKM source and companion proofs; no new enumeration assumption is needed.

At \(t=-k\), where \(k<\min(r,s)\), every entry of the first row is zero. Indeed, the first column has upper/lower indices \(r-k-1,r\), and column \(j\ge1\) has indices \(r-k,r+1+j\). Thus by differentiating the determinant only the first-row derivative contributes. For \(j\ge1\) that derivative entry is
\[
 d_j=(-1)^{j+k}\frac{(r-k)!(j+k)!}{(r+j+1)!}.
\]
This follows by differentiating the unique zero factor of the falling factorial. The first-column derivative is not needed.

In this derivative determinant replace column \(s\) by
\[
 \sum_{j=s-k}^{s}\binom{k}{s-j}\operatorname{col}_j.
\]
It has coefficient 1 on the old column \(s\) and therefore preserves the determinant. All these columns have index at least 1, so \(\mu_j=0\). Pad \(\nu\) by zeros to length \(s\), indexing its parts by \(i=1,\ldots,s\). In lower row \(i\) the new entry equals
\[
 \sum_{j=s-k}^{s}\binom{k}{s-j}\binom{\nu_i-k}{\nu_i+1-i+j}
 =\binom{\nu_i}{\nu_i+1-i+s}=0.
\]
The equality is Vandermonde's identity, valid also for a negative upper integer via the formal power series for \((1+x)^{\nu_i-k}\). The last equality holds because \(i\le s\) and the upper index \(\nu_i\) is nonnegative.

Expansion on the new last column leaves the determinant of lower rows \(1,\ldots,s\), columns \(0,\ldots,s-1\). This is **exactly** the Kreweras determinant of \(\Omega_{\nu/(1)}(1-k)\). For column 0 the entry is \(\binom{\nu_i-1-k}{\nu_i-i}\); for column \(j\ge1\) it is \(\binom{\nu_i-k}{\nu_i+1-i+j}\). Those are the entries for the core, after subtracting one from the row index. Extra zero parts of the padded core give a triangular diagonal-1 block and do not change its determinant.

The scalar from the remaining top entry and cofactor sign is
\[
 (-1)^s\sum_{j=s-k}^s\binom{k}{s-j}d_j
 =\sum_{a=0}^k(-1)^{k-a}\binom ka
      \frac{(r-k)!(s+k-a)!}{(r+s+1-a)!}.
\]
Apply the elementary beta integral \(\int_0^1 x^b(1-x)^a\,dx=a!b!/(a+b+1)!\), which follows by integration by parts. The scalar is
\[
 \int_0^1 x^s(1-x)^{r-k}
      \sum_{a=0}^k(-1)^{k-a}\binom ka x^{k-a}\,dx
 =\int_0^1 x^s(1-x)^r\,dx
 =\frac{r!s!}{(n+1)!}.
\]
This proves the derivative formula, without assuming the core determinant is nonzero.

The top row of the original determinant also vanishes at every root of \(L_r\). By transposing, it vanishes at every root of \(L_s\). Therefore \(\Omega_{\lambda/(1)}\) is divisible by \(L_{\max(r,s)}\) over \(\mathbb Q[t]\). Dividing by \(L_rL_s\) creates at most the simple common poles \(-k\). Their coefficients follow from the derivative formula and
\[
 L_r'(-k)L_s'(-k)=k!^2(r-1-k)!(s-1-k)!,\qquad
 A_k=\frac{r!s!}{k!^2(r-1-k)!(s-1-k)!}.
\]
This finishes both identities.

## 3. A general polynomial-factor congruence

Let \(\Omega_1\) be the one-cell interior (near-hook) polynomial with the same arms \(r,s\). When one arm is 1 the one-cell formula follows either by swapping arms or the same determinant. Applying the theorem to the one-cell core gives constant derivative \(r!s!/(n+1)!\) at every common root.

For every interior core \(\nu\),
\[
 \Omega_{\lambda/(1)}(t)-\Omega_{\nu/(1)}(t+1)\Omega_1(t)
 \quad\text{is divisible by }L_r(t)L_s(t)\text{ in }\mathbb Q[t].
\]
Indeed both terms vanish at every arm root and their derivatives agree at every common root. This is the exact universal generalization of the earlier individual identities with multipliers \(1,t+1,(t+1)^2\), and \(S_2(t+1)\). It need not give an immediately positive polynomial remainder.

There is also an integral version. Write \(P=N!/(n+1)!\). The normalized polynomials \(N!\Omega_{\lambda/(1)}\), \((n+1)!\Omega_1\) and \((m-1)!\Omega_{\nu/(1)}\) have integer coefficients, by the linear-extension binomial expansion of order polynomials (or the elementary Newton binomial basis for integer-valued polynomials). Since \(P/(m-1)!=\binom N{m-1}\), the numerator
\[
 N!\Omega_{\lambda/(1)}(t)-P\,\Omega_{\nu/(1)}(t+1)\,(n+1)!\Omega_1(t)
\]
has integer coefficients. Division by the monic \(L_rL_s\) therefore gives an integer polynomial of degree at most \(m\).

## 4. All signed residues can be transported at the sharp cap

Let \(h\) be the height of \(\lambda/(1)\) and \(K=h-1\). We have \(h\ge\max(r,s,2)\), so \(K\ge1\). Set
\[
 H_k=P A_k\Omega_{\nu/(1)}(1-k).
\]
Every \(H_k\) is integral. At \(k=0\), \(H_0=P rs>0\). For \(k\ge1\), reciprocity gives
\[
 \Omega_{\nu/(1)}(1-k)=(-1)^{m-1}\Omega_{\nu/(1)}^\circ(k-1).
\]
Here the strict order polynomial at zero is zero for a nonempty poset and is 1 for the empty poset. Therefore nonzero residues with \(k\ge1\) have sign \((-1)^{m-1}=(-1)^{m+1}\), and vanish for \(k-1<h(\nu/(1))\) when the punctured core is nonempty.

Use local words
\[
 W_{k,x}(t)=\frac{L_r(t)L_s(t)}{t+k}\prod_{i=1}^{m+1}(t+x_i),\qquad x_i\in[0,K]\cap\mathbb Z.
\]
They have degree \(N\), with residue \(\prod_i(x_i-k)\) after dividing by \(L_rL_s\). For \(k=0\) expand \(H_0\) in radix \(K\) through degree \(m+1\), using a main word of \(m+1\) copies of \(K\) and for each nonzero digit at place \(j\) a word with \(j\) copies of \(K\), \(m-j\) copies of 1, and the digit. For \(K=1\) just use \(H_0\) copies of the all-1 word. For \(k\ge1\) expand \(|H_k|\) the same way in radix \(k\), and subtract the positive offsets from \(k\). If \(k=1\) use the all-zero word \(|H_k|\) times. All shifts remain in \([0,K]\), all multiplicities are nonnegative integers, and the sign is exactly the required \((-1)^{m+1}\).

Subtracting these local words from \(N!\Omega_{\lambda/(1)}\) cancels every common pole. The remainder is \(L_rL_s\) times an integer polynomial of degree at most \(m\), since the denominator is monic and divides the numerator. The residues are now *fully resolved* for all cores, without a case-dependent signed transport lemma.

A sufficient remaining task is to express that polynomial as a nonnegative integer combination of degree-\(m\) words with shifts in \([0,K]\). The selected radix transport is canonical but is not claimed to be necessary for feasibility: a different residue representation could succeed if this one fails. Nor does an arbitrary integral polynomial of degree \(m\) automatically lie in the word monoid.

## 5. Exact reduced test and evidence

[GeneralCoreResidues3.py](../sims/GeneralCoreResidues3.py) implements the derivative determinant directly: the other rows are evaluated at negative integers, while the top row is replaced by its exact rational derivative. It checks all partitions of each size 1 through 12, for tight arms, both arms extended by 2, and equal extended arms, at every common root (4,322 exact comparisons, no failures). Negative upper binomial indices use their generalized integer values. This corroborates the all-parameter proof; it is not the reason the theorem holds.

The immediate follow-up is the **residual polynomial budget**, not further individual residue calculations. Its degree is the core size, independent of the arm lengths. For fixed small cores one can compute the polynomial part exactly by evaluating the original determinant at only \(m+1\) positive arguments and subtracting the known poles, then transport and apply a degree-\(m\) radix completion. The existing one-cell, row-two, L, and square proofs supply explicit uniform estimates of this kind. General unrestricted positivity or integer feasibility remains open. The subsequent [uniform fixed-core tail theorem](fixed-core-tail-agent3.md) closes all sufficiently long arms for every fixed interior size, and together with A70's fixed-defect theorem reduces each fixed size to a finite exceptional region.

Recommend replacing the large #4441 umbrella's overlapping individual-residue work with: (i) independent review of the universal determinant identity and residue transport, (ii) a bounded general residual-budget theorem (fixed interior core / long arms), (iii) genuinely non-NW-punctured skew geometry. No original-problem count change.
