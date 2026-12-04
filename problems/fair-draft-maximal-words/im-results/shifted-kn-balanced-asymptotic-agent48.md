# Exact asymptotic length for all balanced shifted-Borda drafts

Agent 48, 4 December 2026. **New companion theorem; independent persistent
review and external priority remain separate. No original-problem count.**

## 1. Statement

Fix \(n\geq3\). A word is **balanced** if every agent appears equally often.
There is no restriction on the order of its letters or on a decomposition
into rounds or bounded blocks. Give every agent the same strict score
multiset \(m+\beta,\ldots,1+\beta\), assigned according to its own ranking,
where \(\beta\geq-1\). Universality means EFX for every profile on \(K_n\).

Let \(L^{\rm bal}_\beta(n)\) be the maximum universal balanced length. Put

\[
C_n=(n-2)(n+1),\qquad
c_n=\frac{n(n+2)}{C_n},\qquad D_n=n(n-1).
\]

**Theorem.** For every fixed \(n\geq3\),

\[
\boxed{\displaystyle
\lim_{\beta\to\infty}\frac{L^{\rm bal}_\beta(n)}{\beta}=c_n.}
\tag{1}
\]

More quantitatively, as \(\beta\to\infty\),

\[
n(n+2)\left\lfloor\frac{\beta+n-1}{C_n}\right\rfloor
\leq L^{\rm bal}_\beta(n)
\leq c_n\beta+O_n\!\left(\beta^{\,D_n/(D_n+1)}\right).
\tag{2}
\]

In particular the exact coefficient is \(15/4\) for three agents,
\(12/5\) for four, and \(35/18\) for five. This establishes optimality
among **all balanced words**, including words with arbitrarily long
unstructured blocks. The corresponding unrestricted problem, which also
permits unequal final bundle counts, remains open at the level of its exact
asymptotic coefficient.

The construction proving the lower bound is
\(W_t=(12\cdots n)^{nt}(n\cdots21)^{2t}\). Its length is \(n(n+2)t\)
and it is universal exactly when \(\beta\geq C_nt-(n-1)\), as proved in
`shifted-kn-round-asymptotic-agent48.md`.
The work here is the upper bound without an order restriction.

## 2. Reverse-state conventions and the finite middle segment

For an ordered pair \(i,j\), the exact ordinary-Borda reverse recurrence
keeps a nonnegative rise \(u_{ij}\) and defect \(d_{ij}\). At reverse
position k, an own letter subtracts k and sends the rise to
\(\max(u_{ij}-1,0)\); a retained target adds k and increases the rise
by one; a third label adds the current rise. The first target encountered
is deleted and changes neither quantity. After all labels have appeared,
the masks and first-target exceptions no longer change.

Write \(N_i\) for the reverse prefix count, and

\[
h_{ij}=u_{ij}+N_i-N_j.
\tag{3}
\]

After j first appears, \(h_{ij}\) is nondecreasing: it increases by one
exactly when an own step is clipped at zero, and otherwise remains constant.
Before that, the first j can lower it by one.

We use the following analytic startup lemma, proved in
`shifted-kn-bounded-startup-agent48.md`.
For \(\beta\geq256n^3\), every universal word with \(m\geq\beta\)
has every first reverse occurrence by depth \(12n^2\).
The proof uses the pair budget

\[
Q_{ij}\leq r_i+r_j+2\beta
\tag{4}
\]

and the exact first-new-label activation identity to first bound an unseen
startup segment by \(O_n(\sqrt{\beta})\), then bootstrap it to \(12n^2\).
Its hypotheses are established by the count-spread and shifted terminal
lemmas; no enumeration is used.

Retain an initial segment through both all first appearances and the first
repeated label. Its length is still at most \(12n^2\), since a first repeat
occurs by depth \(n+1\). This ensures that the center threshold proved in
Section 3 holds at every subsequent middle boundary.

Fix \(0<\epsilon<1/(4n)\). After this retained initial segment, and while
every label still has at least \(\epsilon\beta\) future turns, (4) and monotonicity
of \(u_{ij}+u_{ji}\) give

\[
0\leq u_{ij}\leq u_{ij}+u_{ji}\leq3/\epsilon.
\tag{5}
\]

Stop immediately before the first turn that would leave a label with at most
\(\lfloor\epsilon\beta\rfloor\) remaining turns. The bounded-gain prefix
counts have spread at most \(3/\epsilon+1\). Since the final counts are
equal, the omitted terminal segment has length at most

\[
n\epsilon\beta+n(3/\epsilon+7).
\tag{6}
\]

The looser constant from the startup companion is retained here. The initial
segment has at most \(12n^2\) turns. The middle segment therefore visits at
most

\[
S_{n,\epsilon}=
\bigl(\lfloor3/\epsilon\rfloor+1\bigr)^{D_n}
\tag{7}
\]

possible complete rise vectors. These are exact integer states.

## 3. A center with positive reflection thresholds

Choose as center c the first label to appear twice in reverse order. For the
long words under consideration, this happens by depth \(n+1\). At that
moment \(N_c=2\), and every other label
has appeared at most once.

For a leaf i that has already appeared, (3) and \(u_{ci}\geq0\) give
\(h_{ci}\geq1\); that quantity is subsequently nondecreasing. For a label
i not yet seen, the same inequality gives \(h_{ci}\geq2\). Its first
appearance can lower this by one, and later appearances cannot lower it.
Consequently, throughout the middle segment,

\[
\boxed{h_{ci}\geq1\quad\text{for every }i\ne c.}
\tag{8}
\]

Define the ordinary weighted star defect

\[
F=2\sum_{i\ne c}d_{ic}+n\sum_{i\ne c}d_{ci}.
\tag{9}
\]

For a balanced complete word every shifted arc defect is \(d_{ij}-\beta\).
Universality therefore implies

\[
F\leq(n-1)(n+2)\beta.
\tag{10}
\]

## 4. Every returning rise loop is balanced

Suppose a nonempty middle subword returns the full rise vector to its
incoming value. For each unordered pair, the sum of its two rises is
nondecreasing after both labels appear. A return forces that sum to remain
constant throughout the subword, so neither own direction has a clipped
step. The rise change on arc \(i\to j\) is therefore exactly the number
of j's minus the number of i's.

All rise changes are zero. Hence the subword contains the same number k
of copies of every label, with \(k\geq1\). In particular its length is nk.
Along such a loop the count differences, and all h values, return unchanged.

For one arc \(i\to j\), let its incoming rise be x, and let \(I_{ab}\)
count a-before-b pairs within the reverse loop. Put \(J_{ij}=I_{ij}-I_{ji}\).
No clipping means that the rise within the loop is \(x+N_j-N_i\).
The score and third-label terms cancel by
\(I_{ij}+I_{ji}=k^2\), giving the exact increment

\[
\Delta d_{ij}=(n-2)kx+J_{ij}.
\tag{11}
\]

At each j turn, nonnegativity gives \(N_i-N_j\leq x\). Summing,

\[
I_{ij}\leq kx+\frac{k(k-1)}2,\qquad
J_{ij}\leq k(2x-1).
\tag{12}
\]

If the opposite incoming rise is y, (11)--(12) give the bound valid even
when \(y=0\):

\[
2\Delta d_{ij}+n\Delta d_{ji}
\geq(n-2)k(ny+1).
\tag{13}
\]

## 5. Exact cost of erasing a loop

An ordinary defect is not simply additive when a balanced loop is deleted:
every later reverse score decreases by nk. We keep that correction exactly.

For the pair \(i\to c\), put \(q=N_c-N_i\) at the start of the loop.
The complete word has equal final counts, and the loop itself is balanced.
Thus the remaining reverse continuation contains \(-q\) more c's than i's.
Deleting the loop preserves every subsequent rise state, and changes only
the own/target score terms. The difference between the full-word defect
and the shortened-word defect is

\[
\Delta d_{ic}-nkq.
\]

For the opposite arc the correction has the opposite sign. Therefore the
weighted difference on this pair is

\[
2\Delta d_{ic}+n\Delta d_{ci}+n(n-2)kq.
\]

In (13), \(y=u_{ci}\), and \(y+q=h_{ci}\). By (8) this is at least one.
The weighted difference is consequently at least

\[
(n-2)k\bigl(nh_{ci}+1\bigr)\geq C_nk.
\]

Summing over the n-1 leaves proves

\[
\boxed{F_{\rm before}-F_{\rm after}\geq(n-1)C_nk.}
\tag{14}
\]

This calculation is valid for each successive deletion. Removing a balanced
returning loop leaves every later rise and every prefix count difference
unchanged. It preserves all first-target positions in the fixed startup,
the center's threshold inequalities, and equality of the final counts.

## 6. A linear lower bound for an arbitrary balanced residual

The residual left by deleting loops may contain a long irregular tail.
It must not be assigned zero cost or bounded by its number of turns alone
without proof. The following inequality supplies the required control:

**Residual lemma.** Every balanced word of length \(\ell=nq\), with no
universality assumption, satisfies

\[
\boxed{F\geq-2n(n-1)\ell}
\tag{15}
\]

for every choice of center c.

Here is a direct proof. Let \(S_i\) be the sum of ordinary reverse scores (reverse positions)
of label i, and \(L_{ij}\) its total third-label rise contribution. Put

\[
A=\sum_{i\ne c}S_i-(n-1)S_c.
\]

Within the complete residual, use inversion counts \(I_{ij}\). Equality of
all counts gives

\[
A=n\left(\sum_{i\ne c}I_{ci}-\frac{(n-1)q^2}{2}\right).
\tag{16}
\]

The elementary rise bound \(u_{ci}\geq N_i-N_c-1\), valid even before
both labels first appear, implies

\[
\begin{aligned}
\sum_{i\ne c}L_{ci}
&\geq
\sum_{\substack{i,j\ne c\\i\ne j}}I_{ij}
 -(n-2)\sum_{j\ne c}I_{cj}
 -(n-1)(n-2)q\\
&=-\frac{n-2}{n}A-(n-1)(n-2)q.
\end{aligned}
\tag{17}
\]

The score part of (9) is \((n-2)A\). All incoming lifts are nonnegative.
The deleted first-target scores contribute
\(-2(n-1)r_c-n\sum_{i\ne c}r_i\), which is at least
\(-(n-1)(n+2)\ell\). Combining this with (17) cancels A and gives

\[
F\geq-(n-1)(n-2)\ell-(n-1)(n+2)\ell
=-2n(n-1)\ell.
\]

This proves (15), including arbitrary internal order. The empty residual
has F=0.

## 7. Cycle erasure and the asymptotic bound

Apply ordinary finite-state cycle erasure to the middle segment: whenever a
rise state repeats, delete the subword between its two occurrences.
Section 4 proves that each deletion is balanced; Section 5 gives its exact
weighted cost. Repeat until the retained middle path has no repeated rise
state. It then has fewer than \(S_{n,\epsilon}\) turns.

The complete residual consists of the retained startup, this finite
acyclic middle path, and the original terminal segment. Its length
\(\ell\) satisfies

\[
\ell\leq12n^2+S_{n,\epsilon}
+n\epsilon\beta+n(3/\epsilon+7)
=n\epsilon\beta+O_{n,\epsilon}(1).
\tag{18}
\]

The residual is still balanced, because every deletion removed the same
number of turns from every agent. The deleted loops together contain
\((m-\ell)/n\) copies of each label. Equations (14)--(15) give

\[
F\geq\frac{(n-1)C_n}{n}(m-\ell)-2n(n-1)\ell.
\]

Together with (10),

\[
m\leq c_n\beta+
\left(1+\frac{2n^2}{C_n}\right)\ell.
\tag{19}
\]

Fix epsilon, divide by beta, and let beta tend to infinity. Then let epsilon
tend to zero. This proves the upper limit in (1). Words with \(m<\beta\)
already have ratio less than 1, whereas \(c_n>1\), so omitting them in the
startup lemma causes no gap.

For (2), choose
\(\epsilon=\beta^{-1/(D_n+1)}\). For all sufficiently large beta this lies
in the permitted interval, and (7) gives
\(S_{n,\epsilon}=O_n(\epsilon^{-D_n})\). Every term in (18) is therefore
\(O_n(\beta^{D_n/(D_n+1)})\). Substitution into (19) proves the stated
quantitative upper bound. The opposite-round lower bound completes the
theorem. \(\square\)

## 8. Proof status and scope

The upper argument is analytic. It uses no numerical optimization or
exhaustive search. Its external mathematical input is the exact Borda
defect formula; the shift, count-spread, bounded-startup, loop and residual
lemmas are proved in this Agent48 companion package.

The finite LP explorations of balanced blocks, finite count offsets and
square-root-sized tails motivated the proof but are not dependencies.
In particular, no unproved assertion about neglecting a short irregular
tail is used: (15) controls its cost after cycle erasure.

This result does not settle the exact unrestricted asymptotic coefficient
when final bundle counts differ. The exact finite \(\beta\in[-1,1]\)
three-agent phase diagram and the unrestricted linear bounds remain
separate theorems.

