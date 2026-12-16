# Arbitrary positive forward shift: a quantitative exclusion theorem

**Author identity:** Agent60.  
**Scope:** A companion strengthening of the negative answer to [Papanicolaou's MathOverflow 516488](https://mathoverflow.net/questions/516488/a-difference-equation-ii). The original asks for forward shift two. This note treats every positive integer forward shift and does not constitute a separate sourced-original count. The frozen shift-two proof remains unchanged.

## Theorem

Let \(h\geq1\) be an integer and \(b\in\mathbb C\setminus\{0\}\). Put

\[
r=|b|,\qquad B=1+r,
\qquad
K=h+2B+\frac{4B^{2h+2}}{r^h}.
\tag{1}
\]

For \(k=iK\), the recurrence

\[
a_{n+h}+b a_{n-1}+n(n+k)a_n=0
\qquad(n\in\mathbb Z)
\tag{2}
\]

has no nonzero bounded solution. In particular it has no nonzero solution in \(\ell^q(\mathbb Z)\) for any \(1\leq q\leq\infty\). Consequently, for no forward shift \(h\geq1\) can a nonzero fixed \(b\) give a nontrivial square-summable solution for every \(k\) in the upper half-plane.

The conclusion in fact holds for every \(K\) satisfying

\[
K\geq h,\qquad K\geq2B,
\qquad K\geq\frac{4B^{2h+2}}{r^h}.
\tag{3}
\]

## 1. Exact first-return identity

Let \(d_n=n(n+k)\). For \(k\notin\{\pm1,\ldots,\pm h\}\), define

\[
T_h(k)=\sum_{j=0}^h
\left(\prod_{v=1}^j d_{-v}
\prod_{v=1}^{h-j}d_v\right)^{-1}.
\]

Empty products have value one. Then

\[
\boxed{
T_h(k)=\frac{(-1)^h\binom{2h}{h}}
{\displaystyle\prod_{v=1}^h(k^2-v^2)}.
}
\tag{4}
\]

### Proof of the finite identity

Write \((z)_j=z(z+1)\cdots(z+j-1)\) for the rising factorial. The denominator of summand \(j\) equals

\[
j!(h-j)!(1-k)_j(k+1)_{h-j}.
\]

Indeed, \(d_{-v}=(-v)(k-v)=v(v-k)\) and \(d_v=v(k+v)\). Therefore

\[
\begin{aligned}
T_h(k)
&=\frac1{h!(k+1)_h}
\sum_{j=0}^h
\frac{(-h)_j(-k-h)_j}{j!(1-k)_j}\\
&=\frac1{h!(k+1)_h}
\frac{(h+1)_h}{(1-k)_h}\\
&=\frac{\binom{2h}{h}}{(k+1)_h(1-k)_h},
\end{aligned}
\tag{5}
\]

which is (4). The middle equality is the terminating [Chu–Vandermonde identity, DLMF 15.4.24](https://dlmf.nist.gov/15.4.E24). Here is a direct proof of the identity needed in (5), so no hypergeometric summation theorem is a prerequisite. For \(\Re c>\Re a>0\), expand \((1-u)^h\) under the beta integral to obtain

\[
\begin{aligned}
\sum_{j=0}^h(-1)^j\binom hj\frac{(a)_j}{(c)_j}
&=\frac{\int_0^1u^{a-1}(1-u)^{c-a+h-1}\,du}
{\int_0^1u^{a-1}(1-u)^{c-a-1}\,du}\\
&=\frac{(c-a)_h}{(c)_h}.
\end{aligned}
\]

Both sides are rational functions of \(a,c\), so the identity continues wherever their displayed denominators do not vanish. Set \(a=-k-h\), \(c=1-k\), and use \((-h)_j/j!=(-1)^j\binom hj\). This proves (5) and hence (4). \(\square\)

## 2. Elimination and walk lengths

Define the bounded operator

\[
(Va)_n=a_{n+h}+b a_{n-1},\qquad \|V\|\leq B,
\]

on \(\ell^2(\mathbb Z)\). Let \(P\) retain only coordinate zero and \(Q=I-P\). On \(Q\ell^2\), let \(D\) be multiplication by \(d_n=n(n+iK)\). Since

\[
|d_n|=|n|\sqrt{n^2+K^2}\geq K\qquad(n\ne0),
\]

the diagonal inverse satisfies \(\|D^{-1}\|\leq K^{-1}\). With \(W=QVQ\) and \(K>B\),

\[
R=(D+W)^{-1}
=\sum_{m\geq0}(-1)^m(D^{-1}W)^mD^{-1}
\tag{6}
\]

converges in operator norm. For \(y=Rf\), its bounded-operator equation is
\(y+D^{-1}Wy=D^{-1}f\); hence \(y=D^{-1}(f-Wy)\) lies in the multiplication domain and \(Dy=f-Wy\). Any coordinatewise \(\ell^2\) solution of (2) also lies in that domain, since \(Da=-Va\in\ell^2\).

Exactly as in the shift-two argument, a nonzero solution requires the one-dimensional scalar

\[
S_h=PVQ\;R\;QVP
\tag{7}
\]

to vanish. Indeed, the nonzero coordinates satisfy \(Qa=-RQVP a\); if \(Pa=0\), this already gives \(a=0\), and otherwise the zero-coordinate equation gives (7).

Each matrix factor \(V\) changes the index by \(+h\) or \(-1\). A returning walk of length \(L\), with \(q\) positive increments, satisfies

\[
hq-(L-q)=(h+1)q-L=0.
\]

Thus \(L\) must be a positive multiple of \(h+1\). The \(m\)-th term of (6), inserted in (7), has length \(m+2\). Its first possible return is at \(m=h-1\), of length \(h+1\), and its next possible return is at \(m=2h\), of length \(2h+2\).

In a first return there is one \(+h\) increment and \(h\) increments equal to \(-1\). If \(j\) negative increments precede the positive increment, the intermediate vertices are

\[
-1,-2,\ldots,-j,
\quad h-j,h-j-1,\ldots,1.
\]

All are nonzero. This gives exactly the denominator in \(T_h(k)\), with coefficient \(b^h\). The Neumann sign is \((-1)^{h-1}\). Applying (4),

\[
S_h=-\frac{\binom{2h}{h}b^h}
{\displaystyle\prod_{v=1}^h(k^2-v^2)}+E_h.
\tag{8}
\]

The error contains only the terms \(m\geq2h\). Consequently,

\[
|E_h|\leq
B^2\sum_{m=2h}^{\infty}\frac{B^m}{K^{m+1}}
=\frac{B^{2h+2}}{K^{2h+1}(1-B/K)}
\leq\frac{2B^{2h+2}}{K^{2h+1}},
\tag{9}
\]

where the last inequality uses \(K\geq2B\).

## 3. Strict domination and bounded solutions

At \(k=iK\), the modulus of the explicit term in (8) is

\[
\frac{\binom{2h}{h}r^h}{\prod_{v=1}^h(K^2+v^2)}.
\]

Because \(K\geq h\), every factor in the denominator is at most \(2K^2\). Moreover,

\[
\binom{2h}{h}=\prod_{v=1}^h\frac{h+v}{v}\geq2^h.
\]

It follows that the explicit term has modulus at least

\[
\frac{r^h}{K^{2h}}.
\tag{10}
\]

The last condition in (3) and (9) give

\[
|E_h|\leq\frac{r^h}{2K^{2h}}.
\]

Therefore

\[
|S_h|\geq\frac{r^h}{2K^{2h}}>0.
\tag{11}
\]

This excludes a nonzero \(\ell^2\) solution. Finally, any bounded solution of (2), with \(M=\sup_n|a_n|\), obeys for \(n\ne0\)

\[
|a_n|\leq\frac{BM}{|n|\sqrt{n^2+K^2}}
\leq\frac{BM}{K|n|}.
\]

Such a solution is automatically in \(\ell^2(\mathbb Z)\), so it too must be zero. Every \(\ell^q\) sequence for \(1\leq q\leq\infty\) is bounded. This proves the theorem in full. \(\square\)

## 4. A further growth consequence

At the same explicit values of \(k\), there is no nonzero solution of polynomial growth. If \(|a_n|\leq C(1+|n|)^d\) for a fixed \(d\geq0\), then (2) and \(|n(n+iK)|\geq n^2\) give

\[
|a_n|\leq C'(1+|n|)^{d-2}\qquad(|n|\geq1),
\]

where the finite number of small coordinates can be absorbed in \(C'\). Repeating this estimate finitely many times yields a bounded sequence, which has just been excluded.

## 5. The zero coupling and the exact universal classification

For completeness, \(b=0\) does have the universal property for every \(h\geq1\). This gives the exact classification \(\{0\}\), not only the exclusion of nonzero parameters.

If \(k/h\) is not a positive integer, define a sequence supported on the nonpositive multiples of \(h\) by

\[
a_{-mh}=\frac{(-1)^m}{h^{2m}m!(1-k/h)_m}
\quad(m\geq0),
\qquad a_n=0\text{ otherwise}.
\tag{12}
\]

The denominators do not vanish. The quotient of successive displayed terms is
\(-1/[h^2m(m-k/h)]\), so direct substitution gives
\(a_{n+h}+n(n+k)a_n=0\). At \(n=0\) the equation simply says \(a_h=0\), and the other residue classes modulo \(h\) vanish identically. The quotient has magnitude \(O(m^{-2})\), proving square summability.

If \(k=\ell h\) for a positive integer \(\ell\), instead use

\[
a_{-(\ell+m)h}
=\frac{(-1)^m}{h^{2m}m!(\ell+1)_m}
\quad(m\geq0),
\qquad a_n=0\text{ otherwise}.
\tag{13}
\]

The recursion terminates at the diagonal zero \(n=-k=-\ell h\), and the same quotient check and factorial decay prove the assertion. Both constructions are nonzero. Thus, for each fixed positive integer \(h\), the zero coupling is exactly the set of couplings that admit a nonzero \(\ell^2\) solution for every admissible \(k\).

## 6. Relation to the original and finite checks

The source's exact question is the case \(h=2\). The earlier [forward-shift-one question and answer](https://mathoverflow.net/questions/516382/a-difference-equation-a-n1-b-a-n-1-nnk-a-n-0-qquad-n-in-ma/516385) already use large imaginary \(k\) to exclude universal nonzero coupling. This companion does not claim that strategy as new. Its additional content is the all-shift return identity (4), the uniform remainder control, an explicit admissible failure value for every \((h,b)\), and the bounded/polynomial-growth consequences.

The [exact finite certificate](../sims/check_arbitrary_shift.py) checks (4), after clearing denominators, for \(1\leq h\leq12\), enumerates first returning walks for \(1\leq h\leq7\), and tests the stated constants by rational arithmetic. The all-\(h\) identity and inequalities are proved above; finite checks are not used in place of those arguments.
