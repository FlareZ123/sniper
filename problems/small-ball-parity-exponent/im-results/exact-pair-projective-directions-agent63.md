# Central-binomial multiplicity and reduction to simple projective configurations

**Status:** Established partial theorem and structural reduction; the unrestricted high-dimensional exponent problem remains open.

## Setup and notation

Let \(d\geq3\), \(n\not\equiv d\pmod2\), and \(V=(v_1,\ldots,v_n)\in(S^{d-1})^n\). Partition the vectors into their \(q\) distinct unoriented projective directions, with class sizes \(m_1,\ldots,m_q\). Let \(r\) be the number of odd class sizes and \(s\) the number of singleton classes. For \(m\geq1\), put
\[
b(m)=2^{-m}{m\choose\lfloor m/2\rfloor}.
\]
Let \(U\) be the list consisting of one unit representative from each odd-sized projective class. These \(r\) representatives have pairwise distinct projective directions, and \(r\equiv n\not\equiv d\pmod2\). Write \(P(U)\) for the probability that a uniformly random signing of \(U\) has squared norm at most \(d-1\); set \(P(\varnothing)=1\).

## Exact multiplicity-transfer theorem

The original small-ball probability satisfies
\[
\boxed{\quad
P(V)\ \geq\
P(U)\prod_{m_j\ {\rm even}}b(m_j)
      \prod_{m_j\ {\rm odd}}2b(m_j).
\quad}
\]
This is the useful structural reduction: all nontrivial geometry is transferred to \(U\), whose projective directions are pairwise distinct. The remaining factor is explicit and depends only on the multiplicities of the original projective classes.

### Proof

Choose a unit representative \(u_j\) for each projective direction and write \(v_i=\delta_i u_j\) for \(i\in C_j\), with \(\delta_i\in\{-1,1\}\). The change of variables \(\xi_i=\delta_i\varepsilon_i\) is a bijection on signings. The contribution of class \(C_j\) is
\[
\left(\sum_{i\in C_j}\xi_i\right)u_j.
\]
For an even class, restrict to sign sequences with coefficient zero; their number is \({m_j\choose m_j/2}\). For an odd class, restrict to coefficient \(+1\) or \(-1\); for either prescribed sign the number is \({m_j\choose\lfloor m_j/2\rfloor}\). The signs of the odd-class coefficients form exactly a signing of \(U\). Every good signing of \(U\) therefore has a fiber of size
\[
\prod_{m_j\ {\rm even}}{m_j\choose m_j/2}
\prod_{m_j\ {\rm odd}}{m_j\choose\lfloor m_j/2\rfloor}.
\]
Dividing by \(2^n\) and comparing with the \(2^r\) equally likely signings of \(U\) gives the displayed transfer inequality. \(\square\)

## Consequences from the known parity theorem

Since \(r\equiv n\not\equiv d\pmod2\), there is at least one good signing of \(U\): if \(r<d\), the mean squared norm of a random signing is \(r\leq d-1\); if \(r\geq d\), use Zhao–Li, *A sharp parity bound for signed sums of Euclidean unit vectors*, Theorem 1.1 (arXiv:2611.40315). When \(r>0\), the antipodal signing is distinct, so \(P(U)\geq2^{1-r}\); for \(r=0\), \(P(U)=1\).

It follows that the number of good signings of \(V\) is at least
\[
c_r\prod_{j=1}^q {m_j\choose\lfloor m_j/2\rfloor},
\qquad c_r=\begin{cases}1&r=0,\\2&r>0.\end{cases}
\]
Equivalently,
\[
P(V)\geq c_r\prod_{j=1}^q b(m_j)
\geq c_r\prod_{j=1}^q\frac1{m_j+1}
\geq c_r\left(1+\frac nq\right)^{-q}.
\]
The middle inequality holds because the central binomial coefficient is the largest of the \(m_j+1\) binomial coefficients summing to \(2^{m_j}\); the last is AM–GM.

There is also a sharper exponent bound in terms of singleton classes. We have \(b(1)=1/2\), while
\[
b(m)\geq2^{-m/2}\qquad(m\geq2).
\]
For \(m=2k\), this follows from
\[
{2k\choose k}=\prod_{i=1}^k\frac{k+i}{i}\geq2^k.
\]
For \(m=2k+1\geq3\), use
\[
{2k+1\choose k}={2k\choose k}\frac{2k+1}{k+1}
\geq2^k\cdot\frac32\geq2^{k+1/2}.
\]
Multiplying the \(s\) singleton factors and all other class factors gives
\[
\boxed{\quad P(V)\geq c_r\,2^{-(n+s)/2}.\quad}
\]

Consequently:

1. If \(q=o(n)\), then \(P(V)=2^{-o(n)}\); a sublinear number of projective directions cannot produce exponential decay.
2. If \(s=o(n)\), then \(P(V)\geq2^{-n/2-o(n)}\), even when \(q\) is linear in \(n\).
3. If \(s=0\), then \(P(V)\geq2^{-n/2}\).
4. If \(s=O(1)\), then \(P(V)\geq2^{-n/2-O(1)}\). The standard Sorkin upper construction uses near-antipodal pairs rather than exactly parallel pairs, so it lies in the large-singleton regime and does not provide a matching upper bound for the bounded-singleton subclass. Thus the restricted infimum over configurations with bounded singleton count has exact exponential rate \(1/2\).

In particular, any counterexample with exponential rate strictly greater than \(1/2\) must have linearly many singleton projective directions.

## Reduction of the original problem

It suffices to establish the conjectured lower exponent for configurations with pairwise distinct projective directions. Indeed, suppose every such \(r\)-vector configuration \(U\) satisfies \(P(U)\geq2^{-r/2-o(r)}\). The transfer theorem and the class-factor estimate give
\[
P(V)\geq2^{-r/2-o(r)}\,2^{-(n-2r+s)/2}
=2^{-n/2+(r-s)/2-o(r)}
\geq2^{-n/2-o(n)},
\]
since \(r\geq s\). Thus repeated projective directions can be removed at an explicit multiplicative cost; the unresolved core is the case in which no two vectors are parallel or antiparallel. This reduction is not itself a solution of that core problem.

## Relation to prior work and formal verification

Zhao–Li §1.1 uses compression of even groups and sign-lifting to establish existence. Hollom–Portier–Souza, Proposition 2.1 and Claim 4.2, use pairings to obtain small-ball probability bounds; Claim 4.2 gives \(2^{|M|-n}\) from a suitable matching. The transfer theorem here specializes the lifting principle to exact projective classes and counts the entire central-binomial fiber, rather than only the two assignments supplied by each pair. This is an elementary counting refinement of those methods, not a new improvement to their underlying parity theorem. A wider novelty audit is still pending.

[PairLiftAgent63.lean](../sims/PairLiftAgent63.lean) is checked by Lean 4.36.0-rc2 with \`--error=hasSorry -DwarningAsError=true\`. It formalizes the scalar antipodal cancellation identity and the \(2^k\) distinct pair-choice words. It does not formalize the central-binomial fiber count, the transfer theorem, or the cited parity theorem. No claim is made that the unrestricted problem is solved.
