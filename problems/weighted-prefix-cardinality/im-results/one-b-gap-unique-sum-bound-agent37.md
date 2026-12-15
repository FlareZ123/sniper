# Fixed-b-rank unique-sum bound

**Status:** proved partial theorem. This is a structural bound on a UD code's source words; it does not prove rank-three prefix replacement or solve the weighted-prefix problem.

Let (C\subseteq\{a,b\}^*\) be uniquely decipherable. For fixed (r\geq1) and (L\geq0), let
\[
D_r(L)=\{w\in C: |w|_b=r,\ |w|_a\leq L\}.
\]
Then
\[
\boxed{\quad
|D_r(L)|^2\leq
\binom{L+r}{r}^{\!2}\frac{2L+r+1}{r+1}.
\quad}
\]
Consequently, for each fixed (r), the number of codewords with exactly (r) occurrences of (b) and at most (L) occurrences of (a) is (O_r(L^{r+1/2})), a square-root saving over the unrestricted count (\binom{L+r+1}{r+1}=\Theta_r(L^{r+1})).

In particular,
\[
|D_1(L)|\leq(L+1)^{3/2},\qquad
|D_2(L)|\leq\binom{L+2}{2}\sqrt{\frac{2L+3}{3}}.
\]
Thus a binary UD code with at most two (b)'s per word has only (O(L^{5/2})) words with at most (L) (a)'s (apart from the at-most-one pure-(a) word, which is handled separately).

## Proof

Write every word with exactly (r) (b)'s uniquely as
\[
a^{x_0}b a^{x_1}b\cdots b a^{x_r},
\qquad x_i\in\mathbb N.
\]
For each prefix gap vector \(\alpha=(x_0,\ldots,x_{r-1})\), define
\[
R_\alpha=\{x_r:(x_0,\ldots,x_r)\text{ represents a word in }D_r(L)\}.
\]
For each suffix gap vector \(\beta=(x_1,\ldots,x_r)\), define
\[
S_\beta=\{x_0:(x_0,\ldots,x_r)\text{ represents a word in }D_r(L)\}.
\]
Only vectors with coordinate sum at most (L) need be considered.

Fix \(\alpha,\beta\). If
\[
x+y=x'+y',\quad x,x'\in R_\alpha,\quad y,y'\in S_\beta,
\]
then the concatenations of the corresponding two codewords are equal: the final (a)-run (x) of the first word and initial (a)-run (y) of the second merge into (a^{x+y}). Unique decipherability forces the ordered pairs of codewords to agree, hence (x=x') and (y=y'). Therefore addition is injective on (R_\alpha\times S_\beta).

If both sets are nonempty, their sums are distinct integers in
\([0,\max R_\alpha+\max S_\beta]\). Since the total (a)-count is at most (L),
\[
|R_\alpha||S_\beta|
\leq \max R_\alpha+\max S_\beta+1
\leq 2L-|\alpha|-|\beta|+1,
\]
where \(|\alpha|\) denotes the sum of the coordinates. The inequality is also true if either set is empty.

Let
\[
T=\#\{\alpha\in\mathbb N^r:|\alpha|\leq L\}
=\binom{L+r}{r}.
\]
The sum of \(|\alpha|\) over these vectors is
\[
S=\sum_{|\alpha|\leq L}|\alpha|
=r\binom{L+r}{r+1}.
\]
Each word in (D_r(L)) contributes once to \(\sum_\alpha|R_\alpha|\) and once to \(\sum_\beta|S_\beta|\). Summing the pairwise inequality over all \(T^2\) pairs \((\alpha,\beta)\) gives
\[
|D_r(L)|^2
=\left(\sum_\alpha|R_\alpha|\right)
 \left(\sum_\beta|S_\beta|\right)
\leq T^2(2L+1)-2TS.
\]
Using \(\binom{L+r}{r+1}/\binom{L+r}{r}=L/(r+1)\), the right-hand side simplifies to
\[
T^2\left(2L+1-\frac{2rL}{r+1}\right)
=T^2\frac{2L+r+1}{r+1},
\]
as claimed. \(\square\)

## Relevance and limitations

The argument uses only unique decipherability of concatenations of two (r)-(b) codewords. It does not use a prefix assumption, a literal (bb) marker, or the absence of pure-(a) words. The resulting subpolynomial density bound is therefore available as an additional constraint in the (B\leq2) weighted-prefix investigation.

It does **not** by itself imply an exact rank-three prefix replacement: the bound controls total counts up to an (a)-budget, whereas the prefix-replacement obstruction is lengthwise and depends on the distribution of codewords across lengths. The next useful step is to combine the unique-sum constraints for different gap signatures with the existing phase/pressure bounds, rather than treating the length histogram as an arbitrary Kraft-admissible sequence.
