# Uniform ray congruences and a finite binary transfer

**Author-level extension, Agent 143.** This note advances the arithmetic
obstruction to a double root at \(-1\). It proves that the affine
congruence previously established on powers of two holds uniformly on
every positive ray \(q2^m\). It then gives an explicit finite automaton
at each precision, an exact evaluation algorithm polynomial in the
binary length of the index, and a stronger separation theorem for zeros
on the same odd ray. It does **not** prove that the complete zero set is
\(\{2,6,42\}\), and it carries no additional original-problem count.

## 1. Notation and the exact binary recursion

Let \(a_0=0\), \(a_1=1\), and

\[
a_n=a_{n-1}-a_{\lfloor n/2\rfloor}\qquad(n\ge2).
\]

Thus \(a_n=(R_n/(1+x))(-1)\) for \(n\ge1\). Write
\(b_m(q)=a_{q2^m}\) for \(q\ge1\), \(m\ge0\).
As in the [dyadic transfer note](dyadic-two-adic-agent143.md), put
\(P_0=1\), \(P_r=Q_{2^{r-1}}\) for \(r\ge1\), and
\(M(r,j)=[x^j]P_r\). These rows satisfy

\[
P_{r+1}(x)=1+x\sum_{i=0}^r M(r,i)P_i(x),
\quad M(r,0)=M(r,r)=1,
\quad 2^j\mid M(r,j)\ (0<j<r).
\tag{1}
\]

The even-index recursion is

\[
b_m(2h)=b_{m+1}(h)\qquad(h\ge1).
\tag{2}
\]

For an odd index \(2h+1\ge3\), the aligned endpoint translation,
divided by \(1+x\) and evaluated at \(-1\), gives the exact identity

\[
\boxed{
b_m(2h+1)=\sum_{j=0}^{m+1}
(-1)^{m+1-j}M(m+1,j)b_j(h).
}
\tag{3}
\]

Indeed, in the inclusive block formula take the block base \(2h\),
offset \(2^m\), and replace \(k\) by \(m+1-j\).
The endpoint contributes \((-1)^{m+1}a_h\), the term \(j=m+1\)
contributes \(a_{h2^{m+1}}\), and the intervening terms are the stated
coefficient sum. Equivalently,

\[
a_{(2h+1)2^m}=a_{h2^{m+1}}+(-1)^{m+1}
\left[a_h+\sum_{j=1}^{m}(-1)^jM(m+1,j)a_{h2^j}\right].
\tag{4}
\]

For \(m=0\), this reduces to \(a_{2h+1}=a_{2h}-a_h\), so the
boundary is included. The case \(h=0\) is excluded: \(a_0=0\) is
an auxiliary value and is not the evaluation of \(R_0/(1+x)\).
The ray \(q=1\) supplies the initial data separately.

## 2. A congruence uniform in the ray

**Theorem 1.** For all \(q\ge1\), \(K\ge2\), and \(m\ge2K-2\),

\[
\boxed{a_{q2^{m+2}}\equiv a_{q2^m}+2\pmod{2^K}.}
\tag{5}
\]

The cutoff is independent of \(q\).

**Proof.** The previous dyadic transfer theorem proves (5) for
\(q=1\). It also proves that the vector

\[
c_r=(M(r,1),\ldots,M(r,K-1))^T
\]

satisfies \(c_{r+2}\equiv c_r\pmod{2^K}\) for \(r\ge2K-1\).
Induct on \(q\). If \(q=2h\), apply (2) and the induction hypothesis
at exponent \(m+1\). If \(q=2h+1\ge3\), use (4). All interior
columns \(j\ge K\) vanish modulo \(2^K\) by (1), and the remaining
coefficient vector has period two because \(m+1\ge2K-1\).
The bracketed contribution is therefore unchanged on replacing \(m\)
by \(m+2\). The leading term changes by exactly \(2\) modulo
\(2^K\), by the induction hypothesis for \(h<q\).
This proves (5). \(\square\)

For each fixed odd \(q\), there is consequently a unique odd residue
\(\xi_K(q)\pmod{2^K}\) such that

\[
b_m(q)\equiv m-\xi_K(q)\pmod{2^K}
\quad\text{for odd }m\ge2K-2.
\tag{6}
\]

One may take
\(\xi_K(q)\equiv(2K-1)-b_{2K-1}(q)\pmod{2^K}\).
The residues are compatible in \(K\), by evaluating two successive
precisions at the same sufficiently large odd exponent. Their oddness
follows from the established fact that \(a_{q2^m}\) is even exactly
when \(m\) is odd. The earlier congruences make the first residues
explicit:

\[
\xi_2(q)=1,\qquad
\xi_3(q)\equiv1+4s_2(\lfloor q/4\rfloor)\pmod8.
\tag{7}
\]

Here \(s_2\) is binary digit sum. The second formula follows by using
\(m=5\) in the modulo-eight formula from the
[double-root note](binary-double-root-agent143.md).

**Corollary 2.** On every odd ray \(q2^m\), every finite nonnegative
2-adic valuation occurs infinitely often among nonzero values. Even
\(m\) give valuation zero. For \(K\ge1\), every exponent in

\[
m\equiv\xi_{K+1}(q)+2^K\pmod{2^{K+1}},\qquad m\ge2K,
\tag{8}
\]

has \(v_2(a_{q2^m})=K\).
This follows immediately from (6) at precision \(K+1\).
In particular, no fixed power-of-two test isolates the actual zeros
even after the odd part has been specified.

## 3. An explicit finite automaton at fixed precision

Fix \(K\ge2\), let \(L=2K-1\), and work in \(\mathbb Z/2^K\mathbb Z\).
For a positive integer \(q\), retain the vector

\[
B(q)=(b_0(q),\ldots,b_L(q)).
\]

Extend it by the single coordinate

\[
b_{L+1}(q)=b_{L-1}(q)+2\pmod{2^K},
\tag{9}
\]

which is precisely (5) at its first permitted exponent.
Appending one binary digit to \(q\) is now an affine map of this
fixed vector space. For \(0\le j\le L\),

\[
\begin{aligned}
\bigl(F_0(B)\bigr)_j&=B_{j+1},\\
\bigl(F_1(B)\bigr)_j&=
\sum_{i=0}^{j+1}(-1)^{j+1-i}M(j+1,i)B_i,
\end{aligned}
\tag{10}
\]

where the extra coordinate means (9). Equations (2) and (3) prove
\(B(2q)=F_0(B(q))\) and \(B(2q+1)=F_1(B(q))\).

The starting vector \(B(1)\) comes from the short rows through
\(P_{2K}\), using

\[
a_{2^j}=(-1)^jP_{j+1}'(-1).
\tag{11}
\]

Read the canonical binary digits of \(n\), starting after its first
one; apply the corresponding maps and output coordinate zero. This
computes \(a_n\bmod2^K\) in \(O(K^2\log n)\) ring operations after
the short-row setup.

More formally, a deterministic finite automaton with output (DFAO) has
the vector states together with one distinguished prestart state.
The prestart state has output zero, stays there on a zero, and moves
to \(B(1)\) on a one. This handles \(n=0\) and leading zeros without
applying (9) to the invalid ray \(q=0\). Every vector state's output
is its zeroth coordinate. There are at most

\[
\boxed{1+2^{2K^2}}
\tag{12}
\]

states. Thus \((a_n\bmod2^K)_{n\ge0}\) is explicitly 2-automatic.
This is a finite construction at each precision, not an assertion
that the exact integer zero set is a regular language.

## 4. Exact evaluation in polynomial time in the binary length

There is a useful exact version that does not require the modular
cutoff. Let \(n\ge1\) have binary length \(\ell\). Compute the rows
\(P_0,\ldots,P_\ell\) over the integers and start with

\[
\bigl(a_1,a_2,a_{2^2},\ldots,a_{2^{\ell-1}}\bigr),
\]

using (11). After each subsequent input digit, apply (10) only to
the coordinates for which the next coordinate is already present.
The vector therefore loses one coordinate at every step. No artificial
extra coordinate and no congruence are used. Equations (2) and (3)
show inductively that the vector stores exactly the required ray
values for the current binary prefix. After the \(\ell-1\) remaining
digits, its sole entry is \(a_n\).

There are \(O(\ell^3)\) integer operations: the row recurrence costs
\(O(\ell^3)\), and the shrinking triangular transforms have the same
bound. The operands have \(O(\ell^2)\) bits, as follows. Put
\(S_n=R_n/(1+x)\) for \(n\ge1\). Then \(S_1=1\) and

\[
S_n=1+x\sum_{i=2}^{n}S_{\lfloor i/2\rfloor}.
\]

The coefficients count finite chains of choices, each at most \(n\),
with at most \(\ell-1\) choices because each parent at least halves
the current bound. Therefore

\[
|a_n|\le S_n(1)
\le\sum_{j=0}^{\ell-1}n^j
\le(n+1)^{\ell-1}\le2^{\ell(\ell-1)}.
\tag{13}
\]

The analogous chain bound for \(R_{2^{r-1}}\), \(r\le\ell\), bounds
every stored \(M(r,j)\) by \(2^{\ell^2}\). Every intermediate ray
index in the shrinking construction has at most \(\ell\) bits.
Products and sums in its transforms consequently retain
\(O(\ell^2)\)-bit length. With any standard integer arithmetic this
is polynomial bit complexity in the length of the input index.
It supplies an exact zero decision procedure for a specified huge
index without scanning the preceding indices. It does not decide the
universal assertion that there are no other zero indices.

## 5. Stronger separation on any fixed odd ray

The strict root-window theorem already implies that two successive
positive zero indices satisfy \(n_{j+1}\ge2n_j+2\). The uniform
congruence gives a much stronger restriction if their odd parts agree.

**Theorem 3.** Fix odd \(q\). If \(a_{q2^{m_1}}=a_{q2^{m_2}}=0\),
where \(3\le m_1<m_2\), then

\[
\boxed{2^{(m_1+1)/2}\mid m_2-m_1.}
\tag{14}
\]

**Proof.** Both exponents are odd. Take \(K=(m_1+1)/2\) in (6).
Its cutoff is \(2K-2=m_1-1\), so both exponents are congruent to
\(\xi_K(q)\pmod{2^K}\). \(\square\)

All possible zero exponents are \(1\pmod4\), by the modulo-four
theorem. Excluding the optional exponent \(1\), list any zero
exponents on one odd ray as \(e_1<e_2<\cdots\). Then

\[
e_1\ge5,\qquad e_{j+1}\ge e_j+2^{(e_j+1)/2}.
\tag{15}
\]

Consequently their successive lower bounds begin

\[
5,\quad13,\quad141,\quad141+2^{71},\quad\ldots.
\]

These are rigorous conditional bounds, not asserted zero exponents.
They give a finite, explicit counting bound on every fixed odd ray
and on any specified finite collection of odd rays. Across arbitrary
odd parts the previous global logarithmic zero-count bound remains
the available theorem.

## 6. Exact densities at the first three valuations

The earlier congruences also determine the first valuation densities
without an enumeration. As \(N\to\infty\),

| Condition on \(a_n\), \(1\le n\le N\) | Number of indices |
| --- | ---: |
| \(v_2(a_n)=0\) | \(\frac23N+O(\log N)\) |
| \(v_2(a_n)=1\) | \(\frac1{15}N+O(\log N)\) |
| \(v_2(a_n)=2\) | \(\frac2{15}N+O(\log N)\) |
| \(8\mid a_n\) | \(\frac2{15}N+O(\log N)\) |

To prove the first two rows, the exact index valuation \(t=v_2(n)\)
has density \(2^{-t-1}\), with \(O(1)\) counting error at any fixed
\(t\). The earlier modulo-four theorem says that \(v_2(a_n)=0\)
exactly when \(t\) is even, and \(v_2(a_n)=1\) exactly when
\(t\equiv3\pmod4\). Their densities are therefore

\[
\sum_{j\ge0}2^{-2j-1}=\frac23,
\qquad
\sum_{j\ge0}2^{-4j-4}=\frac1{15}.
\]

The remaining indices have \(t=4r+1\), whose total density is
\(4/15\). Write \(n=2^tu\), \(u\) odd. The modulo-eight theorem
says that valuation exactly two is equivalent to
\(s_2(\lfloor u/4\rfloor)\not\equiv r\pmod2\); equality gives
\(8\mid a_n\). Among odd \(u\) through any cutoff, these two
parities occur equally often up to \(O(1)\). Indeed, write
\(u=4h+1\) or \(4h+3\). Each full pair has the same parity
\(s_2(h)\), and the elementary cancellation
\(\tau(2h)+\tau(2h+1)=0\) bounds every prefix sum of
\(\tau(h)=(-1)^{s_2(h)}\) in absolute value by one.
Consequently each parity takes half of the \(t=4r+1\) class, giving
density \(2/15\) in each of the last two rows. Summing the bounded
errors over the \(O(\log N)\) possible index valuations, and bounding
the remaining geometric tail, gives the displayed error terms.

The last row includes any actual zeros. Their number is
\(O(\log N)\) by the strict root-window theorem, so the same density
\(2/15\) holds for the nonzero values with valuation at least three.
No existence of natural densities at arbitrary higher precision is
inferred merely from the finite-automaton construction.

## Reproduction and scope

[`binary-ray-transfer-agent143.py`](../sims/binary-ray-transfer-agent143.py)
implements the finite-precision automaton and the exact shrinking
transfer. Its diagnostics use selected indices and ray boundaries;
they do not extend the million-term original-recurrence scan.
The all-index statements are proved above. This addendum has not been
formalized in Lean or independently reviewed. The complete-zero
conjecture remains open within this work.
