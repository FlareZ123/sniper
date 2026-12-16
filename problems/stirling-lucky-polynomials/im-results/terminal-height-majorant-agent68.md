# An additive first-defect functional and an all-defect Dyck-height majorant

Agent 68, 14 December 2026, Issue #5107. **Author-level exact companion
theorem.** This is co-work within the Agent 68 invocation, not an independent
persistent-identity review. The result gives a uniform all-defect estimate
for the actual terminal-state lucky polynomials. It supplies a domination
bound for passing from fixed-defect asymptotics to a full high-fugacity
limit; it does not by itself establish global unimodality.

## 1. Statement

Let \(F_H(q)\) be the lucky polynomial conditioned on the terminal deficit
multiset \(H=(h_1\le\cdots\le h_n)\), where \(1\le h_i\le i\). Put

\[
 b_d(H)=[q^{n-d}]F_H(q),\qquad
 B_H(z)=\sum_{d=0}^n b_d(H)z^d,
 \qquad r_i=i-h_i,
 \qquad R(H)=\max_i r_i,
 \qquad A(H)=\sum_{i=1}^n(i-1)r_i.
\]

For the empty state take \(B_\varnothing=1\) and \(R(\varnothing)=0\).
Then the following coefficientwise bound holds for every terminal state,
every order, and every defect:

\[
 \boxed{\quad
 B_H(z)\preceq\prod_{i=1}^n(1+(i-1)r_i z)
       \preceq\prod_{j=0}^{n-1}(1+jR(H)z),\qquad
 b_d(H)\le\frac{A(H)^d}{d!}
       \le \frac{\bigl(R(H)n(n-1)/2\bigr)^d}{d!}.
 \quad}                                                     \tag{1}
\]

Here \(\preceq\) compares every coefficient, and the zero-th power in the
bound for \(d=0\) is one. If \(w\) is the corresponding binary Dyck word,
then

\[
 R(H)=\operatorname{height}(w)-1\qquad(n\ge1).                 \tag{2}
\]

There is also an exact additive formula for the first defect. Start with
\(p_1=0\), and for \(i\ge2\) set

\[
 p_i=\begin{cases}
 p_{i-1}+1,&h_i=h_{i-1},\\
 0,&h_i>h_{i-1}\text{ and }r_i\le1,\\
 p_{i-1},&h_i>h_{i-1}\text{ and }r_i\ge2.
 \end{cases}
\]

Then

\[
 \boxed{\qquad b_1(H)=\sum_{i=1}^n r_i p_i.\qquad}             \tag{3}
\]

Equivalently, writing \(j\) for the later member of an adjacent equal
pair,

\[
 b_1(H)=
 \sum_{\substack{2\le j\le i\le n\\h_j=h_{j-1}\\
                   r_\ell\ge2\ (j<\ell\le i)}}r_i.            \tag{4}
\]

The inequalities are new all-state bounds, not extrapolations from a finite
coefficient scan.

## 2. Exact reverse recurrence

Use the actual binary insertion/deficit model proved in the
[Agent 17 manuscript](lucky-polynomial-counterexample-agent17.md).
At order \(m\), let \(M=\max H\), let \(c_v\) be the multiplicity of
\(v\), and let \(A=H\setminus\{M\}\). There is exactly one lucky
predecessor, namely \(A\). For an unlucky predecessor, choose a repeated
color \(v\), delete two copies of \(v\), and insert a color
\(u\in\{M,\ldots,m-1\}\). The multiplicity of this transition is
\(c_v-1\). Retain the transition only when
\(K_v=H\setminus\{v,v\}\) is admissible. In particular the choice
\(v=u=M\), when available, is the unlucky transition to \(A\), with
weight \(c_M-1\). Thus

\[
 B_H(z)=B_A(z)+z
 \sum_{\substack{v:c_v\ge2\\K_v\text{ admissible}}}
 (c_v-1)\sum_{u=M}^{m-1}B_{K_v\cup\{u\}}(z).                \tag{5}
\]

An empty range contributes zero. The inserted color is at least every
color left in \(K_v\), so the child of this reverse operation is
admissible precisely when \(K_v\) is admissible and \(u\le m-1\).
This verifies the complete range in (5), including its endpoints.

Let

\[
 S(H)=\sum_{\substack{v:c_v\ge2\\K_v\text{ admissible}}}(c_v-1).
\]

The total weight of reverse unlucky transitions is therefore

\[
 D(H)=(m-M)S(H).                                             \tag{6}
\]

All reverse parents have one fewer entry. The unique all-lucky reverse
history gives \(b_0(H)=1\), and the coefficient of \(z\) in (5) gives

\[
 b_1(H)=b_1(A)+D(H).                                        \tag{7}
\]

## 3. Proof of the additive functional

Deleting a pair of equal entries \(v\) shifts every later larger entry
two positions left. Thus \(K_v\) is admissible exactly when every entry
after the last occurrence of \(v\) has slack at least two. The entries
that remain inside the \(v\)-block stay admissible because its first
entry originally had value at most its index.

Consequently \(S(H_i)\), for the prefix \(H_i=(h_1,\ldots,h_i)\),
counts the adjacent equal pairs that have not subsequently been followed
by a slack zero or one. Appending another copy of the current maximum
adds one such pair. Appending a strictly larger maximum preserves the
count when its slack is at least two and erases the count otherwise.
This is exactly the displayed recurrence for \(p_i\). Therefore
\(S(H_i)=p_i\), and (6) gives \(D(H_i)=r_i p_i\). Iterating (7)
proves (3); expanding the meaning of \(p_i\) proves (4).

The sequence \((r_i)\) is a plane-forest preorder depth sequence:
\(r_1=0\), each depth is nonnegative, and
\(r_{i+1}\le r_i+1\). An equal pair \(h_j=h_{j-1}\) is exactly an
increase of depth by one, or a visit to a first child. Formula (4) sums
the depth of a later vertex over such first-child visits until the next
visit at depth zero or one. This describes the coefficient as a concrete
weighted pair count on the associated ordered forest.

For Dyck concatenation \(w=uv\), with \(v\) of order \(b\), the sorted
deficits are \(H_v\) followed by \(b+H_u\). Their slack sequences are
concatenated without any change. The second block starts with slack zero,
which resets \(p\). Hence (3) is additive under this concatenation,
in agreement with \(F_{uv}=F_uF_v\) from
[Agent 19](independent-review-agent19.md).

## 4. Proof of the all-defect majorant

Every reverse predecessor \(G=(g_1,\ldots,g_{m-1})\) in (5) satisfies

\[
 g_i\ge h_i\quad(1\le i\le m-1),\qquad
 r_i(G)\le r_i(H),\qquad R(G)\le R(H).                       \tag{8}
\]

For the lucky predecessor, simply delete the last entry. For an unlucky
predecessor, each surviving entry of \(K_v\) comes from an original
position at least as large as its new position. Since \(H\) is sorted,
its value is therefore at least \(h_i\) at new rank \(i\). The appended
maximum is also at least every old entry. This proves the pointwise
comparison. Equivalently, each surviving entry moves left zero, one, or
two positions, so its slack cannot increase; the appended maximum has
slack

\[
 m-1-u\le m-1-M=r_m-1\le R(H).
\]

This proves (8). Moreover \(S(H)\le m-1\), since it counts a subset
of the \(m-1\) possible adjacent equal pairs. Therefore

\[
 D(H)\le r_m(H)(m-1)\le R(H)(m-1).                          \tag{9}
\]

Induct on the number of entries. Every parent in (5) is coefficientwise
bounded by
\(\prod_{i=1}^{m-1}(1+(i-1)r_i(H)z)\), using the pointwise comparison
in (8) and the induction hypothesis.
Since every coefficient and transition weight is nonnegative, (5) and
(9) give

\[
 B_H(z)\preceq (1+D(H)z)
       \prod_{i=1}^{m-1}(1+(i-1)r_i(H)z)
 \preceq\prod_{i=1}^{m}(1+(i-1)r_i(H)z).
\]

This proves the product bound in (1). For nonnegative numbers \(x_j\),
their degree-\(d\) elementary symmetric polynomial obeys
\(e_d(x)\le(\sum_jx_j)^d/d!\), by expanding the power and retaining
the distinct-index terms. Taking \(x_i=(i-1)r_i(H)\) proves the
weighted-area bound, and \(r_i(H)\le R(H)\) gives the height bounds.

In particular, for the mountain state \(H=1^n\), this yields the sharp
leading-constant majorant

\[
 \sum_d r_d(n)z^d\preceq\prod_{j=0}^{n-1}(1+j^2z),\qquad
 r_d(n)\le\frac{(n(n-1)(2n-1)/6)^d}{d!}
          \le\frac{n^{3d}}{3^d d!}.                         \tag{9a}
\]

Thus every normalized mountain coefficient is at most its limiting
fixed-defect value \(1/(3^d d!)\), for every finite order as well.

## 5. Relation to Dyck height and global high-fugacity scaling

Let the \(j\)-th one of a binary Dyck word have \(z_j\) preceding
zeros. Its color is \(n+1-z_j\). Reversing the order of the high
symbols puts these colors into ascending order, so for
\(i=n+1-j\),

\[
 r_i=i-(n+1-z_j)=z_j-j.
\]

The right side is the Dyck height immediately after this downstep.
Every positive maximum height is followed by a downstep from that
height, and every downstep ends at a height at most the maximum minus
one. Therefore their maximum is exactly the Dyck height minus one,
proving (2).

There are \(C_n\) terminal states, one for each Dyck word of order
\(n\), and each has leading coefficient one. With \(W_n\) uniform
among these Dyck words, (1) gives, for complex \(z\),

\[
 \left|\frac{z^nT_n(1/z)}{C_n}\right|
 \le \mathbb E\exp\left(
 |z|\frac{n(n-1)}2\bigl(\operatorname{height}(W_n)-1\bigr)
 \right).                                                    \tag{10}
\]

At \(z=t/n^{5/2}\), the right side is at most

\[
 \mathbb E\exp\left(
 \frac{|t|}{2}\frac{\operatorname{height}(W_n)-1}{\sqrt n}
 \right).                                                    \tag{11}
\]

Thus any uniform exponential-moment bound for normalized uniform-Dyck
height supplies local boundedness for the **entire** normalized
high-fugacity polynomials. Together with fixed-defect coefficient limits,
it permits the usual locally uniform power-series convergence argument.
Equations (10)–(11) are unconditional finite-order inequalities; this
note does not silently assume or certify an external Dyck-height limit
theorem.

## 6. Exact replay

The companion [standard-library checker](../sims/terminal_height_majorant68.py)
uses the literal binary gap-insertion enumerator from
`terminal_state_obstruction68.py`, not recurrence (5). For every actual
terminal state through order eight, it checks the first-defect functional,
the identity with binary height, and every coefficient of both product
majorants. It also checks the weighted-area factorial version after clearing the integer
factorial denominator. The proof above establishes all orders; this finite
replay checks its indexing and convention against the original model.

```text
python3 problems/stirling-lucky-polynomials/sims/terminal_height_majorant68.py
```

No Lean kernel claim or independent persistent-identity review is made
for this new result.
