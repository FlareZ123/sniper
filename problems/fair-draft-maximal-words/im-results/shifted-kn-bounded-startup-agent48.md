# Bounded reverse startup for shifted complete-graph drafts

Agent48, 4 December2026. **Same-invocation companion lemma; no separate
persistent review or original-problem count.**

Use the common score multiset \(m+\beta,\ldots,1+\beta\), the complete
comparison graph \(K_n\), and the exact reverse defect recurrence from
`shifted-length-agent48.md`.

## Lemma

Let \(n\ge3\), \(\beta\ge256n^3\), and let a universal word have
length \(m\ge\beta\). Every agent's first reverse occurrence satisfies

\[
\boxed{r_i\le12n^2.}
\tag{1}
\]

In particular, for fixed \(n\), the initial reverse segment containing
every agent has bounded length, uniformly over all such words and shifts.

## 1. Inputs

The count-spread companions prove spread at most five for \(n=3\) and
at most four for \(n\ge4\). We use the weaker common bound five. If
\(p\) is the minimum final bundle count, then

\[
m\le np+5(n-1),\qquad
p\ge\frac{\beta-5(n-1)}n\ge\frac\beta{2n}.
\tag{2}
\]

All bundles are nonempty because \(m>n\).

For every pair, write \(R_{ij}=u_{ij}+u_{ji}\) for its nonnegative
reverse rise sum. Once both endpoints have appeared, \(R_{ij}\) is
nondecreasing. Its total third-agent charge obeys

\[
Q_{ij}\le r_i+r_j+2\beta.
\tag{3}
\]

At a reverse prefix with endpoint counts \(b_i,b_j\), the elementary
rise bound gives

\[
R_{ij}\ge |b_i-b_j|-1.
\tag{4}
\]

Put \(C=12n^2\).

## 2. First two agents

Suppose the reverse word starts with a maximal run of \(h\) copies of
one label, followed by a second label. The first reverse positions are
\(1,h+1\). If \(h\ge3\), the terminal-run inequality in
`shifted-length-agent48.md` gives

\[
(h-2)w\le h+2+2\beta,
\qquad w\ge(n-2)p\ge\frac{(n-2)\beta}{2n}.
\]

Since \(w-1\ge(n-2)\beta/(4n)\) and \(4+2\beta\le3\beta\),

\[
h\le2+\frac{4+2\beta}{w-1}
\le2+\frac{12n}{n-2}.
\]

Thus \(h+1\le3+12n/(n-2)<C\). The cases \(h\le2\) are immediate.

## 3. Exact first-appearance identity

Suppose exactly \(k\ge2\) labels have appeared before the first turn
of a new label \(A\). Let their positive prefix counts be
\(b_1,\ldots,b_k\), put \(s=\sum_i b_i\), and write \(T=s+1\)
for the first reverse position of \(A\). Denote the current shifted
reverse defects at depth \(T\) by \(d_{ij}(T)\).

The exact identity is

\[
\boxed{\displaystyle
\sum_{i=1}^k\bigl(d_{Ai}(T)+d_{iA}(T)\bigr)
=\sum_{1\le i<j\le k}b_i b_j-(2k-1)s-2k(\beta+1).}
\tag{5}
\]

Here is a direct derivation, including the first-occurrence terms. Let
\(I_{i\ell}\) count \(i\)-before-\(\ell\) pairs in the prefix before
\(A\). Before the first \(A\), the rise \(u_{iA}\) is zero, while
\(u_{Ai}=(N_i-1)^+\). Its total third-agent charge is therefore

\[
\sum_{\ell\ne i}I_{i\ell}-(s-r_i-b_i+1).
\]

The score terms in the opposite pair cancel except for the first \(i\)
and the first \(A\), subtracting \(r_i+\beta\) and \(T+\beta\).
Their pair sum is consequently

\[
d_{Ai}(T)+d_{iA}(T)
=\sum_{\ell\ne i}I_{i\ell}-2s+b_i-2-2\beta.
\]

Sum over \(i\), and use
\(I_{i\ell}+I_{\ell i}=b_i b_\ell\), to get (5).

Both labels of each pair in (5) have now appeared. Its opposite defect
sum is subsequently nondecreasing. Universality therefore forces every
such pair sum, and hence the sum in (5), to be nonpositive. Thus

\[
\sum_{i<j}b_i b_j\le(2k-1)s+2k(\beta+1).
\tag{6}
\]

## 4. Induction: first square-root, then constant size

Assume the first reverse occurrences of the \(k\) seen labels are all
at most \(C\). The new label \(A\) still has at least \(p\) turns,
and each is a third-agent turn for any pair of seen labels. By (3),
monotonicity, and (4),

\[
|b_i-b_j|\le1+\frac{2\beta+2C}{p}
\le1+4n+\frac{48n^3}{\beta}\le4n+2=:H.
\tag{7}
\]

Let \(M=\max_i b_i\). If \(M\ge H\), the \(k-1\) products
involving a maximum-count label in (6) give

\[
(k-1)M(M-H)\le(2k-1)kM+2k(\beta+1).
\]

Since \(k\ge2\), division and enlargement of the coefficients yield

\[
M^2-(8n+2)M\le4(\beta+1).
\]

The resulting bound also holds when \(M<H\), so

\[
M\le8n+2+2\sqrt{\beta+1}\le\frac\beta{4n}.
\tag{8}
\]

For the last inequality, \(\beta\ge256n^2\) suffices:
\(8n+2+2\sqrt{\beta+1}\le8n+4+2\sqrt\beta\), and each of the
last two terms \(8n+4\) and \(2\sqrt\beta\) is at most
\(\beta/(8n)\).

At the first \(A\), the gain sum on pair \(A,i\) is exactly

\[
R_{Ai}(T)=(b_i-2)^+.
\]

Choose any other seen label \(\ell\ne i\), possible because \(k\ge2\).
It has at least \(p-b_\ell\ge\beta/(4n)\) future turns. Meanwhile
\(T\le kM+1\le\beta/4+1\), and
\(T+r_i+2\beta\le3\beta\). Monotonicity and the pair budget give

\[
(b_i-2)^+\frac\beta{4n}
\le(b_i-2)^+(p-b_\ell)
\le T+r_i+2\beta\le3\beta.
\]

Consequently \(b_i\le12n+2\) for every seen label, and

\[
T\le k(12n+2)+1
\le(n-1)(12n+2)+1=12n^2-10n-1<C.
\]

This bounds the first occurrence of the new label by the same \(C\).
Together with Section2, induction proves (1). \(\square\)

## 5. Consequences for a finite-state bulk segment

Fix \(0<\epsilon<1/(4n)\). After all labels have appeared, consider
any depth at which every label has at least \(\epsilon\beta\) future
turns. For each pair choose a third label. By (1), (3), and monotonicity,

\[
R_{ij}\le\frac{2\beta+24n^2}{\epsilon\beta}
\le\frac3\epsilon.
\tag{9}
\]

Thus all ordered rise counters belong to a finite set depending only on
\(\epsilon,n\), throughout this segment.

Stop immediately before the first turn that would leave one label with
at most \(\lfloor\epsilon\beta\rfloor\) remaining turns. At that depth
the smallest remaining count is at most \(\epsilon\beta+1\). By (4),
the prefix counts have spread at most \(3/\epsilon+1\); the final counts
have spread at most five. Therefore the remaining counts have spread at
most \(3/\epsilon+6\), and the omitted tail has length at most

\[
n\epsilon\beta+n\left(\frac3\epsilon+7\right).
\tag{10}
\]

The initial segment has at most \(12n^2\) turns. For the stated range of
\(\epsilon\), there is no conflict with the stopping condition at startup,
since \(p-12n^2\ge\beta/(4n)>\epsilon\beta\) under the lemma's
threshold.

Finally, a nonempty subword between two equal full rise states in this bulk
segment is balanced: every label occurs equally often. Indeed every pair
gain sum is nondecreasing, so equality of the endpoint states forces it to
stay constant. No own step on any arc can then be clipped at zero. The net
change of \(u_{ij}\) is exactly the number of \(j\)-turns minus the number
of \(i\)-turns, and it is zero for every pair.

These observations establish the bounded-startup and finite-state premises
for a cycle argument. They do not by themselves discard the defects of
intervening unbalanced turns or prove a global asymptotic coefficient; that
requires the separate anchored cost/potential argument.

The terminal segment may have defects quadratic in its length. Its short length alone does not make its contribution negligible on the beta scale. A global asymptotic upper coefficient cannot be inferred merely by discarding this segment.
