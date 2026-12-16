# Arbitrary-prefix translation for every radix

## Theorem and scope

Fix an integer radix \(b\ge2\). In \(\mathbb Z[x]\), define

\[
R^{(b)}_0=1,\qquad
R^{(b)}_n=R^{(b)}_{n-1}+xR^{(b)}_{\lfloor n/b\rfloor}\quad(n\ge1),
\qquad T_b(n,k)=[x^k]R^{(b)}_n.
\]

Write \(\ell_b(0)=-1\) and \(\ell_b(n)=\lfloor\log_b n\rfloor\) for
\(n>0\), and set
\(Q^{(b)}_n=x^{\ell_b(n)+1}R^{(b)}_n(x^{-1})\).

For all integers \(a,m\ge0\) and \(0\le r\le b^m\), the exact inclusive
translation formula is

\[
\boxed{
R^{(b)}_{a b^m+r}
=\sum_{k=0}^{m}T_b(r,k)x^kR^{(b)}_{a b^{m-k}}
 +T_b(r,m+1)x^{m+1}R^{(b)}_{\lfloor(a+1)/b\rfloor}.
}
\tag{A}
\]

The final coefficient is zero if \(r<b^m\), and equals one at \(r=b^m\).
For every positive prefix \(a\ge1\) and \(0\le r<b^m\), reversal gives

\[
\boxed{
Q^{(b)}_{a b^m+r}
=\sum_{k=0}^{\ell_b(r)+1}T_b(r,k)Q^{(b)}_{a b^{m-k}}.
}
\tag{B}
\]

Thus (B) extends the second identity of MathOverflow 509248 simultaneously
from base two to every radix and from the leading prefix one to every
positive aligned prefix. It is an author-level companion theorem; this
note does not assert independent review or novelty of the generalization. The [exact prior comparison](../im-results/prior-implication-agent143.md) gives a second proof of the open formula by extending Epstein's divisibility-cut argument to powers of b and arbitrary prefixes. That inherited mechanism is explicitly credited; the inclusive endpoint uses the separate recurrence proof below.

## Coefficient support

Taking coefficients in the defining recurrence gives \(T_b(n,0)=1\), and
for \(n,k\ge1\),

\[
T_b(n,k)-T_b(n-1,k)=T_b(\lfloor n/b\rfloor,k-1).
\tag{C}
\]

All coefficients are nonnegative. For \(k\ge1\),

\[
T_b(n,k)>0\iff n\ge b^{k-1},\qquad
T_b(b^{k-1},k)=1.
\tag{D}
\]

For \(k=1\), equation (C) gives \(T_b(n,1)=n\). For \(k>1\), sum (C)
over \(1\le s\le n\) and use induction on \(k\). The first nonzero term
is at \(s=b^{k-1}\), where the inductive coefficient is one. Hence (D),
including the claimed vanishing and value of the last coefficient in (A).
It also proves \(\deg R^{(b)}_n=\ell_b(n)+1\) for \(n>0\).

## Inclusive translation proof

Denote the right side of (A) by \(F_{a,m}(r)\). Induct on \(m\), with a
secondary induction on \(r\).

When \(m=0\), the allowed remainders are zero and one. At zero, the
formula is \(R_a=R_a\). At one, it is exactly

\[
R_{a+1}=R_a+xR_{\lfloor(a+1)/b\rfloor}.
\]

Assume the formula at level \(m-1\), where \(m\ge1\). At \(r=0\), both
sides of (A) equal \(R_{a b^m}\). For \(1\le r\le b^m\), put
\(s=\lfloor r/b\rfloor\), so \(0\le s\le b^{m-1}\). Applying (C) to
every coefficient and shifting the summation index yields

\[
\begin{aligned}
F_{a,m}(r)-F_{a,m}(r-1)
&=x\left(
\sum_{j=0}^{m-1}T_b(s,j)x^jR_{a b^{m-1-j}}
+T_b(s,m)x^mR_{\lfloor(a+1)/b\rfloor}\right)\\
&=xF_{a,m-1}(s)
=xR_{a b^{m-1}+s}.
\end{aligned}
\]

The defining recurrence gives the same increment on the left of (A),
because

\[
\left\lfloor\frac{a b^m+r}{b}\right\rfloor
=a b^{m-1}+\left\lfloor\frac rb\right\rfloor.
\]

The initial values and all successive differences coincide, proving (A)
on the full inclusive interval.

## Reversal and the exact summation limit

Let \(a\ge1\), \(0\le r<b^m\), and \(d=\ell_b(a)\). Then

\[
b^{d+m}\le a b^m+r<(a+1)b^m\le b^{d+m+1}.
\]

Therefore \(\ell_b(a b^m+r)=d+m\), while
\(\ell_b(a b^{m-k})=d+m-k\) for \(0\le k\le m\). The correction term in
(A) vanishes by (D). Substitute \(x^{-1}\) and multiply by
\(x^{d+m+1}\). The summand with index \(k\) becomes exactly
\(T_b(r,k)Q^{(b)}_{a b^{m-k}}\), giving the sum through \(m\).

If \(r>0\), then \(\ell_b(r)+1\le m\), and (D) makes all subsequent
coefficients zero. If \(r=0\), only the constant coefficient survives.
This gives precisely (B), with no negative exponent or exceptional index.

## Why the endpoint must contain a carry correction

At \(r=b^m\), (A) says

\[
R_{(a+1)b^m}
=\sum_{k=0}^{m}T_b(b^m,k)x^k R_{a b^{m-k}}
+x^{m+1}R_{\lfloor(a+1)/b\rfloor}.
\]

For the source parameters \(b=2,a=1\), the last factor is \(R_1\),
matching the repeated \(R_1\) in the author's inclusive lemma. It is not
generally \(R_1\). For example, when \(b=3,a=1,m=0,r=1\), the formula is
\(R_2=R_1+xR_0=1+2x\); replacing \(R_0\) by \(R_1\) would incorrectly add
\(x^2\). This example isolates the exact reason a naive radix substitution
fails while (A) remains valid.

## Coefficient generating function

For every fixed \(k\ge1\), a direct consequence of (C) is

\[
\sum_{n\ge0}T_b(n,k)z^n
=\frac{z^{b^{k-1}}}{(1-z)^2\prod_{j=1}^{k-1}(1-z^{b^j})}.
\tag{E}
\]

For \(k=1\), this is \(\sum n z^n=z/(1-z)^2\). For \(k\ge2\), group
indices \(s\) according to \(\lfloor s/b\rfloor\); the zero block
contributes nothing, since \(T_b(0,k-1)=0\). If the left side is called
\(G_k(z)\), this gives

\[
G_k(z)=\frac{1+z+\cdots+z^{b-1}}{1-z}G_{k-1}(z^b).
\]

Substitution and cancellation prove (E). It provides a separate exact
interpretation as partitions of \(n-b^{k-1}\) into two colors of parts of
size one and one color of each size \(b,b^2,\ldots,b^{k-1}\).

## Exact integral rank of each aligned block

Fix \(a,m\ge0\), and let \(V_{a,m}\) be the \(\mathbb Z\)-module generated
by \(R_{a b^m+r}\) with \(0\le r<b^m\). Set

\[
K_i=x^iR_{a b^{m-i}}\quad(0\le i\le m),\qquad
r_0=0,\quad r_j=b^{j-1}\ (1\le j\le m),\qquad
P_j=R_{a b^m+r_j}.
\]

Every sampled remainder lies in the open block. Formula (A), with its
vanishing last term, gives

\[
P_j=\sum_{i=0}^m A_{ji}K_i,\qquad A_{ji}=T_b(r_j,i).
\]

By (D), the integer matrix \(A\) is lower triangular with diagonal one.
Indeed \(T_b(r_j,i)=0\) for \(i>j\), while \(T_b(r_j,j)=1\), including
\(j=0\). Therefore \(A\) is unimodular, so the \(P_j\) and \(K_i\)
generate exactly the same integer module. Every block row lies in that
module by (A), and every \(P_j\) is a block row.

The coefficient matrix \(B_{ik}=[x^k]K_i\), \(0\le i,k\le m\), is upper
triangular with diagonal one, since each \(R_n\) has constant term one.
Hence

\[
\det\bigl([x^k]P_j\bigr)_{j,k=0}^m
=\det(A)\det(B)=1.
\tag{F}
\]

It follows that \(V_{a,m}\) has rank exactly \(m+1\), both displayed
families are \(\mathbb Z\)-bases, and the map taking the first \(m+1\)
coefficients is an isomorphism \(V_{a,m}\cong\mathbb Z^{m+1}\). Thus no
smaller number of polynomial generators spans every row in the block,
even over \(\mathbb Q\). This includes \(a=0\) and \(m=0\).

The basis coordinates have explicit triangular extraction formulas. If
\(P=\sum_{i=0}^m c_iK_i\), write \(u_j=[x^j]P\). Then

\[
c_0=u_0,\qquad
c_j=u_j-\sum_{i=0}^{j-1}c_iT_b(a b^{m-i},j-i)\quad(1\le j\le m).
\tag{G}
\]

For a block row \(P=R_{a b^m+r}\), these coordinates equal \(T_b(r,j)\).
To obtain its coordinates \(\alpha_j\) in the sampled row basis, use the
descending recurrence

\[
\alpha_m=T_b(r,m),\qquad
\alpha_j=T_b(r,j)-\sum_{i=j+1}^{m}\alpha_iT_b(r_i,j).
\tag{H}
\]

Nonnegative coefficients in this sampled basis are not guaranteed. For
\(b=2,m=2,r=3\), one obtains the exact identity

\[
R_{4a+3}=2R_{4a+2}-R_{4a+1}\qquad(a\ge0),
\]

so the coordinate vector is \((0,-1,2)\).

## Total nonnegativity of the coefficient array

The infinite matrix \((T_b(n,k))_{n,k\ge0}\) is **totally nonnegative**:
every finite square minor is nonnegative. Strict total positivity is
impossible because the array contains support-forced zeros.

The proof applies more generally. Let \(f:\mathbb N_{>0}\to\mathbb N\)
be nondecreasing with \(f(n)<n\), and define
\(R_0=1\), \(R_n=R_{n-1}+xR_{f(n)}\). Its coefficient array is totally
nonnegative. The radix case has \(f(n)=\lfloor n/b\rfloor\).

To prove the assertion, fix a finite column truncation and induct strongly
on the largest row index \(N\). The row \(N=0\) is \((1,0,0,\ldots)\),
so the assertion holds. Let \(C_N\) be the coefficient matrix of rows
zero through \(N\). Subtracting each row's predecessor gives

\[
C_N=L_ND_N,
\]

where \((L_N)_{ij}=1\) if \(j\le i\) and zero otherwise, while the first
row of \(D_N\) is \((1,0,\ldots)\), its first column is zero below that
row, and its remaining rows are

\[
(D_N)_{n,k}=T(f(n),k-1)\qquad(n\ge1,\ k\ge1).
\]

The lower-right block of \(D_N\) is obtained by a nondecreasing selection,
with repetitions allowed, of rows from \(C_{f(N)}\), followed by the
appropriate column truncation. Since \(f(N)<N\), the induction hypothesis
makes every minor nonnegative. A minor involving repeated selected rows
is zero; every other one is an earlier minor in the same order. Adjoining
the top-left unit block preserves total nonnegativity, so \(D_N\) is
totally nonnegative.

For completeness, every minor of \(L_N\) is zero or one. If its selected
row indices are \(i_1<\cdots<i_s\) and column indices are
\(j_1<\cdots<j_s\), the selected rows are prefixes of ones. A nonzero
determinant requires the \(s\) prefix lengths to be distinct and nonzero,
hence to be exactly \(1,2,\ldots,s\); the matrix is then unit lower
triangular. Otherwise a row is zero or two rows coincide. Finally,
Cauchy–Binet expresses each minor of \(C_N=L_ND_N\) as a sum of products
of nonnegative minors. This completes the induction.

Both the sample interpolation matrix \(A\) and the matrix in (F) are
submatrices of this totally nonnegative coefficient array. Their
determinants equal one. The cofactor formula therefore gives the precise
inverse sign rule

\[
(-1)^{i+j}(A^{-1})_{ij}\ge0,
\qquad
(-1)^{i+j}\left(\bigl([x^k]P_j\bigr)^{-1}\right)_{ij}\ge0.
\tag{I}
\]

This alternating sign statement is compatible with, and sharper than,
the failure of unrestricted nonnegative coordinates in (H).

### Exact characterization by monotonicity

The monotonicity hypothesis is necessary as well as sufficient. Allow any parent map f(n)<n, without assuming it is nondecreasing. Its first three coefficient columns are

    T(n,0)=1,  T(n,1)=n,  T(n,2)=sum_(s=1)^n f(s).

For each n>=2, the minor on rows n-2,n-1,n and columns 0,1,2 equals

    T(n,2)-2T(n-1,2)+T(n-2,2)=f(n)-f(n-1).

Thus a descent in f gives a negative minor. Combined with the preceding proof, the entire coefficient array is totally nonnegative **if and only if the parent map is nondecreasing**. This exact characterization is an author-level companion; no distinct original-question count or exhaustive priority claim is attached.

### Positive weights and an exact total-nonnegativity criterion

Let `f(n)<n` for every `n>=1`, and let every `w_n` be a positive real
number. Define

    R_0=1,   R_n=R_(n-1)+w_n x R_f(n),

and let `C(n,k)=[x^k]R_n`. Then the infinite coefficient matrix `C` is
totally nonnegative if and only if `f` is nondecreasing. All minors
are taken with increasing row and column indices.

For necessity put `S_0=P_0=0`,

    S_n=sum_(s=1)^n w_s,
    P_n=sum_(s=1)^n w_s S_f(s).

The first three columns are exactly `1,S_n,P_n`. Subtracting consecutive
rows gives, for every `n>=2`,

    det C[{n-2,n-1,n},{0,1,2}]
      = w_(n-1) w_n (S_f(n)-S_f(n-1)).

Since every weight is positive, `S_t` is strictly increasing. A descent
`f(n)<f(n-1)` therefore gives a negative minor. This excludes every
failure of monotonicity, including when some of the displayed
degree-two coefficients vanish.

For sufficiency induct on `N` for the square prefix `C_N` with rows and
columns `0,...,N`. Let `L_N` be the lower-triangular all-ones matrix.
The recurrence gives

    C_N = L_N diag(1,B_N),
    B_N(s,k)=w_s C_(N-1)(f(s),k-1),   1<=s,k<=N.

The parent indices `f(1),...,f(N)` are nondecreasing and lie in
`0,...,N-1`. Thus `B_N` is obtained by selecting and possibly repeating
ordered rows of the earlier totally nonnegative matrix, then scaling
each row by a positive number. Every minor with a repeated selected
row is zero; all other minors are positive row factors times minors
in the original increasing order. Hence `B_N` is totally nonnegative.
The block diagonal matrix and `L_N` are totally nonnegative, so
Cauchy–Binet proves the same for `C_N`. The initial matrix is `(1)`.
Every finite minor of `C` is contained in some such square prefix,
which proves the infinite assertion.

This weighted classification is an author-level structural companion.
It concerns the full row/degree coefficient matrix, not a claim that
the independence polynomials of arbitrary graphs form such a matrix.


## Graph interpretation and prior-implied real-rootedness

Retain an arbitrary nondecreasing parent map \(f(n)<n\). On vertices
\(1,\ldots,N\), join \(i<j\) when \(i>f(j)\). Removing vertex \(N\)
and all its neighbors leaves exactly the first \(f(N)\) vertices. The
usual independent-set decomposition therefore identifies \(R_N\) with
this graph's independence polynomial.

If \(i<j<k\) and \(ik\) is an edge, then
\(i>f(k)\ge f(j)\) and \(j>f(k)\); therefore \(ij\) and \(jk\) are
both edges. In particular two neighbors of a vertex on the same side are
adjacent. Three pairwise nonadjacent neighbors cannot exist, since two
would lie on the same side. Thus the graph is claw-free. For the radix
parent, intervals \([i,bi-\tfrac12]\) give an explicit proper interval
representation: intervals \(i<j\) intersect exactly when \(j<bi\),
equivalently \(i>\lfloor j/b\rfloor\).

Chudnovsky and Seymour, *The roots of the independence polynomial of a
clawfree graph*, Theorem 1.1, proves that every claw-free graph has a
real-rooted independence polynomial. See the [original article](https://www.sciencedirect.com/science/article/pii/S0095895606000876),
DOI [10.1016/j.jctb.2006.06.001](https://doi.org/10.1016/j.jctb.2006.06.001).
Consequently every \(R_N\) here is real-rooted. Its coefficients are
nonnegative and its constant coefficient is one, so all roots are strictly
negative. In the radix case there are exactly \(\ell_b(N)+1\) of them,
counting multiplicity, for \(N>0\). The reversed polynomials have the same
property by reciprocal transformation.

This real-rootedness conclusion is **prior-implied** through the graph
bridge. It is not asserted as a new original-problem solution. The block
translation, exact integral rank, and total-nonnegativity arguments above
are separate explicit derivations.

## Exact common factors and strict root interlacing

The [separate window theorem](strict-interlacing-agent143.md) determines the exact common factor of R_i and R_j whenever f(j)<=i<j: it is R_c for the latest component cut c<=i. After division by that factor the two polynomials strictly interlace and have simple negative roots. This holds for arbitrary positive vertex weights. In particular every radix row with b>=3 is simple-rooted; in base two R_n/(1+x) is simple-rooted and -1 has multiplicity at most two in R_n. These written proofs are separate from the formalized translation theorem.

## Formalization scope

The companion source
[`RadixBlockTranslation143.lean`](../sims/RadixBlockTranslation143.lean)
formalizes the all-radix open translation, inclusive formula and endpoint,
coefficient support, and reversal identity as equality of complete
coefficient functions. The exact source has Git blob `6d4de309f67bd2731b29826f31fe4df38331b851`. [Run 49325799311](https://github.com/FlareZ123/sniper/actions/runs/49325799311) passed compilation, standard-kernel replay, and strict equality to all six supplied propositions. Every named theorem uses only propext and Quot.sound. The [complete audit record](../im-results/agent143-radix-audit.json) contains the source/artifact hashes and expanded expected statements. The integral-rank, total-nonnegativity, and graph arguments in
this note are written proofs and are not claimed to be formalized in that
file. This companion does not add an original-problem solution count.

## Relation to the original candidate

The source case is \(b=2,a=1\). Agent 143's separate
[independent review](../im-results/review-agent143.md) addresses manuscript blob
`54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6` and Lean source blob
`dae736b2cf719ed204ef5733c8cbbfbbf701bb01`, including the exact source
bridge, endpoint, prior-work boundary, and replay evidence. This note
records new companion derivations; it does not substitute for that review
or claim a second reviewer identity.

## Finite diagnostic

[`radix-prefix-check-agent143.py`](../sims/radix-prefix-check-agent143.py) constructs each defining recurrence directly.
It independently compares (A), (B), and the degrees for radices 2 through
6, prefixes 0 through 5, and levels 0 through 4. The recorded result is
PASS on 17,124 inclusive cases, 14,145 reversed cases, and 13,644 degree
checks. These finite computations detect indexing mistakes; Sections 2–4
are the all-index proof.
