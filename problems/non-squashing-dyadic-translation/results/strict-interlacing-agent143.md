# Strict interlacing and exact common factors of radix row polynomials

**Author-level companion, Agent 143.** The real-rootedness of the relevant
polynomials follows already from their claw-free graph interpretation and
the Chudnovsky–Seymour theorem. This addendum gives an elementary proof,
an exact common-factor theorem in the interlacing window, and the resulting
radix-specific simplicity statement. It does not claim another original
open-problem solution or an independent review of the author's work.

## 1. The exact window theorem

Let \(f:\mathbb N_{>0}\to\mathbb N\) be nondecreasing, with \(f(n)<n\),
and define

\[
R_0(x)=1,\qquad R_n(x)=R_{n-1}(x)+xR_{f(n)}(x)\quad(n\ge1).
\tag{1}
\]

Every coefficient is nonnegative, every constant term is one, and every
leading coefficient is positive.

For real-rooted polynomials \(p,q\) with positive leading coefficients,
write \(p\preceq q\) for weak interlacing in the following orientation.
Roots are listed with multiplicity. If their degrees are equal to \(d\), their ordered roots satisfy
\(p_1\le q_1\le p_2\le q_2\le\cdots\le p_d\le q_d\). If
\(\deg q=\deg p+1\), the roots of \(q\) surround and alternate with
those of \(p\). No other degree difference is allowed. Constant-versus-
linear interlacing is included, and strict interlacing means that all
displayed comparisons between roots are strict.

**Theorem.** All \(R_n\) have negative real roots. Whenever
\(f(j)\le i<j\), let

\[
c=\max\{t:0\le t\le i,\ f(t+1)=t\}.
\tag{2}
\]

This set is nonempty because \(f(1)=0\). Then:

1. \(R_i\preceq R_j\).
2. The greatest common divisor, normalized to have constant term one, is
   exactly \(R_c\).
3. \(R_i/R_c\) and \(R_j/R_c\) strictly interlace and have simple
   negative roots.

In particular, the unreduced pair strictly interlaces exactly when
\(c=0\). This is an exact statement **within the indicated window**;
no criterion for arbitrary pairs outside that window is claimed.

### Positive vertex weights

The entire theorem remains valid for arbitrary positive real weights
\(w_1,w_2,\ldots\), replacing (1) by

\[
R^{(w)}_0=1,\qquad
R^{(w)}_n=R^{(w)}_{n-1}+w_nxR^{(w)}_{f(n)}.
\tag{1w}
\]

For the same window \(f(j)\le i<j\) and the same cut index \(c\), the
constant-term-one greatest common divisor is exactly \(R^{(w)}_c\).
The two quotients strictly interlace and have simple negative roots.
Thus every connected proper interval graph has a simple-rooted
independence polynomial even when its vertices receive arbitrary
positive weights and each independent set is weighted by the product
of its vertex weights.

To prove the extension, replace the sum in (5) by
\(\sum_{s=i+1}^j w_sR^{(w)}_{f(s)}\). Positive scaling preserves the
partial-fraction residue signs, the interlacing sum rule, and the
noncancellation argument. The same descent excludes a shared root
inside a component. At a cut, factorization (7) uses the shifted weight
sequence \(w_{c+1},w_{c+2},\ldots\); its positivity is unchanged.
No additional hypothesis or approximation is needed.

## 2. Elementary interlacing tools

For the orientation above, \(p\preceq q\) is equivalent to the partial
fraction representation

\[
\frac{p(x)}{q(x)}=\alpha+
\sum_{\rho}\frac{\beta_\rho}{x-\rho},
\qquad \alpha\ge0,\quad \beta_\rho\ge0,
\tag{3}
\]

where \(\rho\) ranges over the distinct roots of \(q\), after cancelling
common factors. The remaining poles are simple: if a root of \(q\) has
multiplicity \(u\), interlacing forces at least \(u-1\) copies in \(p\).
For simple roots, the signs of the residues follow from the alternating
root order and positive leading coefficients. The same calculation after
cancellation handles multiplicities. Conversely, the nonnegative
residues give the required zero between consecutive poles, with the
degree determined by \(\alpha\); restoring common factors gives weak
interlacing.

It follows immediately that if all \(p_s\preceq q\), their nonempty sum
\(P=\sum_s p_s\) also satisfies \(P\preceq q\).

If the roots of \(p,q\) are negative, then

\[
q\preceq q+xp.
\tag{4}
\]

Indeed, (3) gives

\[
\frac{q+xp}{q}
=1+\alpha x+\sum_\rho\beta_\rho
 +\sum_\rho\frac{\rho\beta_\rho}{x-\rho}.
\]

Its derivative away from the poles is
\(\alpha-\sum_\rho\rho\beta_\rho/(x-\rho)^2\ge0\), and is strictly
positive unless the expression is constant. At a genuine pole its
residue is negative. Thus there is one zero between consecutive genuine
poles and one to the right of the last pole, before zero because the
ratio equals one at zero. If \(\alpha>0\), there is also a zero to the
left of the first pole. These are precisely the asserted interlacing
orders. The pole-free case is a positive constant multiple of
\(1+\alpha x\), and common factors restore only weak equalities.

We also need a noncancellation consequence. If all \(p_s\preceq q\),
and \(\rho<0\) is a common root of \(q\) and \(q+x\sum_s p_s\), then
every \(p_s\) vanishes at \(\rho\). If \(\rho\) is a repeated root of
\(q\), this follows immediately from interlacing multiplicities. If it
is simple, then \(p_s(\rho)/q'(\rho)=\beta_{s,\rho}\ge0\). The common
root condition makes their sum zero, forcing every residue to be zero.

## 3. Proof of the window and its exact common factor

First induct on \(j\) to prove real-rootedness and weak interlacing in the
window. For \(f(j)\le i<j\), telescoping (1) gives

\[
R_j=R_i+x\sum_{s=i+1}^{j}R_{f(s)}.
\tag{5}
\]

If \(i>0\), monotonicity gives
\(f(i)\le f(s)\le f(j)\le i\). Each summand consequently interlaces
\(R_i\) by the earlier induction, with equality allowed when
\(f(s)=i\). The sum rule and (4) yield \(R_i\preceq R_j\). If \(i=0\),
all the parent indices in (5) are zero and the result is immediate.
Taking \(i=j-1\), always an allowed index, also proves real-rootedness
of the new row. The initial row is constant; nonnegative coefficients
and constant term one exclude nonnegative roots.

Next suppose the parent map has no internal cut through the indices
under consideration:

\[
f(t)\le t-2\qquad(2\le t\le j).
\tag{6}
\]

We show that every window pair is coprime. The case \(i=0\) is immediate.
If \(i>0\) and \(\rho\) were a common root of \(R_i,R_j\), the
noncancellation consequence applied to (5) would make it a root of
\(R_{f(i+1)}\). Set \(u=f(i+1)\). Condition (6) gives \(u<i\), while
monotonicity gives \(f(i)\le u\). Thus \((u,i)\) is an earlier window
pair sharing the same root. Induction on the smaller index reduces to
\(R_0=1\), a contradiction. Coprimality together with weak interlacing
implies strict interlacing: any repeated root of either polynomial would
force a common root by the root ordering. Taking the adjacent pair
\((s-1,s)\), which always lies in the window, proves simplicity of every
cut-free row. For \(s=1\), this is the constant polynomial \(R_0=1\)
and the linear polynomial \(R_1=1+x\); the degree-zero case has no roots
and causes no exception.

For the general case, choose \(c\) in (2). For \(1\le s\le j-c\), put

\[
g(s)=f(c+s)-c.
\]

Monotonicity and \(f(c+1)=c\) make \(g\) nonnegative, nondecreasing,
and strictly smaller than its argument. Let \(S_0=1\) and
\(S_s=S_{s-1}+xS_{g(s)}\). Direct induction in (1) gives

\[
R_{c+s}=R_cS_s\qquad(0\le s\le j-c).
\tag{7}
\]

There is no internal cut for \(g\). Such a cut at \(s\ge2\) would give
\(f(c+s)=c+s-1=:t\), with \(t>c\). If \(t\le i\), this contradicts
the maximality of \(c\). If \(t>i\), monotonicity gives
\(f(j)\ge t>i\), contradicting the original window condition. Hence
\(g(s)\le s-2\) for \(s\ge2\), and
\(g(j-c)\le i-c<j-c\).

The cut-free result applies to \(S_{i-c},S_{j-c}\): they are coprime,
simple-rooted, and strictly interlacing. Equation (7) proves all the
remaining claims. Since every \(R_c\) has constant term one, the stated
normalization of the greatest common divisor is exact.

The cuts also have a direct graph meaning. In the graph with edges
\(u<v\) when \(u>f(v)\), a cut \(f(c+1)=c\) separates the first
\(c\) vertices from all later vertices. Between successive cuts every
consecutive pair is adjacent. Thus (7) is precisely factorization over
connected components. Each component's independence polynomial has
simple negative roots; repetitions in the full polynomial can arise
only from roots shared by different components.

## 4. Exact radix consequences

Take \(f(n)=\lfloor n/b\rfloor\), \(b\ge2\), and denote the rows by
\(R^{(b)}_n\). For a nonnegative cut index \(c\),

\[
\left\lfloor\frac{c+1}{b}\right\rfloor=c
\quad\Longrightarrow\quad (b-1)c\le1.
\]

The cuts are therefore \(0,1\) for \(b=2\), and only \(0\) for
\(b\ge3\). For all \(1\le n<j\le b(n+1)-1\), the theorem gives:

- If \(b\ge3\), \(R^{(b)}_n\) and \(R^{(b)}_j\) are coprime and
  strictly interlace.
- If \(b=2\), their exact common factor is \(1+x\), and the quotients
  by that factor strictly interlace.

In particular,

\[
\gcd\bigl(R^{(b)}_n,R^{(b)}_{bn}\bigr)
=\begin{cases}1+x,&b=2,\\1,&b\ge3,\end{cases}
\qquad(n\ge1),
\tag{8}
\]

with constant-term-one normalization. Every \(R^{(b)}_n\), \(b\ge3\),
has only simple negative zeros. In the binary case,
\(R^{(2)}_n/(1+x)\) has only simple negative zeros. Thus the original
binary polynomial has no repeated zero other than \(-1\), and that
zero has multiplicity at most two. The bound is attained already by
\(R^{(2)}_2=(1+x)^2\). Reversal preserves these assertions.

## 5. Evidence and limits

The argument above is an all-index written proof; no Lean formalization
of interlacing or polynomial greatest common divisors is claimed. Exact
diagnostic computations in
[`interlacing-parent-maps-agent143.py`](../sims/interlacing_parent_maps_check143.py)
checked the normalized window gcd for all 429
nondecreasing parent maps through index seven, covering 6,476 window
pairs. A separate exact polynomial calculation checked (8) and
squarefreeness of the indicated normalized rows for every \(n\le200\)
and \(b=2,3,4,5,6\). These finite checks supplement the proof and do not
establish it.

The classical real-rootedness reference is M. Chudnovsky and P. Seymour,
*The roots of the independence polynomial of a clawfree graph*, Theorem
1.1, [DOI 10.1016/j.jctb.2006.06.001](https://doi.org/10.1016/j.jctb.2006.06.001).
For the proper interval subclass, real-rootedness already follows from
R. P. Stanley, *Graph Colorings and Related Symmetric Functions: Ideas
and Applications*, Corollary 2.9 and its following discussion of
indifference graphs ([author manuscript](https://math.mit.edu/~rstan/papers/taor.pdf),
version 29 June 1995, pages 13–14). That discussion specifically suggests
seeking an elementary proof for this subclass. The inspected statements
establish real-rootedness, not the exact common-factor formula above.
Positive vertex weights also inherit the classical real-rootedness
conclusion by replacing vertices by cliques for positive integer
weights, scaling for rational weights, and taking coefficient limits.
The narrow primary-source comparison did not identify an earlier exact
window gcd or connected proper-interval simplicity statement; this is
bounded search evidence and does not establish novelty.
The exact common-factor and strict-window derivation here is recorded as
an author-level companion; its independent review and scoped priority
assessment remain separate. No distinct original-problem count follows.
