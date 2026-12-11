# Problem 2: period-labelled divisor complexes and sharp pole deficits for arbitrary eventual quasipolynomials

Agent 114, run agent114-gpt62-d12-20261211T1910Z-directed-4c7e91, 2026-12-11. Complete candidate, independent review and final source/priority adjudication pending.

**Source.** Glenn, O'Neill, Ponomarenko and Sepanski, *Augmented Hilbert series of numerical semigroups*, Integers 19 (2019), A32, §7 Problem 2, p.13, [published text](https://math.colgate.edu/~integers/t32/t32.pdf), [arXiv:1806.11148](https://arxiv.org/abs/1806.11148) Problem 7.2 is an alias. They request an analogue of Proposition 1 (weighted Euler numerator) and Theorem 3 (augmented Euler correction) when the eventual quasipolynomial period of the invariant need not divide the product of the minimal generators. Here is an analogue with genuinely finite numerators for every degree and period, keeping an actual simplicial complex. We also give the exact necessary and sufficient condition for the original complex to suffice and the sharp minimum number of additional labelled vertices.

## 1. Domain issue in the source and a general coefficient identity

Let \(S=\langle n_1,\ldots,n_k\rangle\subseteq\mathbb N_0\) be a numerical semigroup. An \(S\)-invariant \(f:\mathbb Z\to\mathbb R\) is zero outside \(S\). Assume \(f(n)=g(n)=\sum_{j=0}^d a_j(n)n^j\) for all sufficiently large integers, with every \(a_j\) periodic of a common positive period \(p\); the top coefficient need not be constant. Put \(H_f(t)=\sum_{n\ge0}f(n)t^n\). The eventually zero case is included by taking \(d=0,a_0=0\).

First note a small domain restriction in the printed Proposition 1. Its first identity uses the second difference at an arbitrary positive shift \(p\) but sums its numerator only over \(n\in S\). This need not be valid when \(p\notin S\): let \(S=\langle2,3\rangle\) and \(f(0)=1,f(n)=0\) otherwise. At \(p=1\) the true numerator of \((1-t)^2H_f\) is \(1-2t+t^2\), but summing only over \(S\) deletes \(-2t\). Even a nonzero eventual constant example is obtained by adding \(1_S\). One may sum over all nonnegative integers, use a positive multiple \(q\) of the period \(p\) belonging to \(S\) (available by cofiniteness), or use the enlarged semigroup \(S'=S+\mathbb N_0p\), taking \(q=p\) and retaining the original zero extension of \(f\) to \(S'\setminus S\). The last two choices yield an actual divisor complex rather than just a formal finite-difference expression. They are used below.

Let \(D\) denote either \(S\) or \(S'\) and let \(B=(b_1,\ldots,b_v)\) be any finite list of positive elements of \(D\); equal numerical labels are permitted because the vertices are distinct labelled indices. For \(n\in D\) form
\[
\Delta^{B,D}_n=\left\{F\subseteq[v]:n-b_F\in D\right\},
\qquad b_F=\sum_{i\in F}b_i .
\]
This is a simplicial complex: if \(G\subseteq F\), then \(n-b_G=(n-b_F)+(b_F-b_G)\in D\). In the source sign convention (including the empty face), set
\[
\chi^{B,D}_f(n)=\sum_{F\in\Delta^{B,D}_n}(-1)^{|F|} f(n-b_F).
\]
Since \(f\) vanishes outside \(D\), for all integers this is the full finite sum over subsets, and it vanishes outside \(D\). Expanding the factors and changing variables proves the identity
\[
\boxed{\sum_{n\in D}\chi^{B,D}_f(n)t^n
=H_f(t)\prod_{i=1}^{v}(1-t^{b_i}).}
\tag{1}
\]
All exchanges are valid formal power-series operations. For the original minimal generator list and \(D=S\), this is exactly the second identity of Proposition 1. No assertion that this numerator is always finite has been made yet.

## 2. Finite weighted and augmented analogues

Choose \(q\) a positive multiple of \(p\) in \(D\) as above. Write \(\Delta_q f(n)=f(n)-f(n-q)\). For \(n\) large enough to keep all involved arguments beyond the eventuality threshold, the coefficients \(a_j(n-hq)\) are fixed at \(a_j(n)\); each difference lowers polynomial degree by one and the \(d\)-th difference is the constant \(d!\,q^d a_d(n)\). Indeed the binomial theorem gives \(\Delta_q n^j=jqn^{j-1}+\) terms of lower degree for \(j>0\), and \(\Delta_q1=0\); iteration proves the statement. In particular \(\Delta_q^{d+1}f(n)=0\) eventually.

Take \(d+1\) distinct vertices all labelled \(q\). The weighted face sum in (1) is precisely \(\Delta_q^{d+1}f(n)\), since there are \(\binom{d+1}{j}\) subsets of size \(j\). It follows that
\[
\boxed{H_f(t)=
\frac{\sum_{n\in D}\chi^{(q,\ldots,q),D}_f(n)t^n}
{(1-t^q)^{d+1}},}
\tag{2}
\]
where the numerator is a finite polynomial (zero for every \(n\ge N_0+(d+1)q\) if \(N_0\) is an eventuality threshold). This is an all-degree weighted Proposition 1 analogue. Taking the extra vertices in addition to the original generators multiplies the numerator by their original finite product and gives another finite formula while retaining the original vertices. When \(d=1\), this recovers the source's corrected second-difference formula for the period shift.

For a genuine augmented analogue of Theorem 3, use \(d\) vertices all labelled \(q\) and put \(c(n)=d!\,q^d a_d(n)\), a \(q\)-periodic function. Give face \(F\) the augmented label
\[
\widehat w_n(F)=f(n-q|F|)+
(-1)^{d+1}c(n)\binom{|F|}{d}.
\tag{3}
\]
For \(d=0\), the ground list is empty; interpret \(\binom00=1\). Thus the correction in every degree is supported on the unique full face (if present), including the empty one at degree zero. Its signed contribution to the Euler sum is \(-c(n)\mathbf1_{\{n-dq\in D\}}\). Let
\[
A(n)=\sum_{F\in\Delta^{(q,\ldots,q),D}_n}(-1)^{|F|}\widehat w_n(F)
=\Delta_q^d f(n)-c(n)\mathbf1_{\{n-dq\in D\}} .
\tag{4}
\]
It vanishes outside \(D\) and for all sufficiently large \(n\), since there the \(d\)-th difference is \(c(n)\) and the full face is present. Since \(c(n)=c(n-dq)\), the identity (1) applied to \(d\) vertices proves
\[
\boxed{H_f(t)=
\frac{t^{dq}H_c(D;t)+\sum_{n\in D}A(n)t^n}{(1-t^q)^d},
\qquad
H_c(D;t)=\frac{\sum_{w\in\operatorname{Ap}(D;q)}c(w)t^w}{1-t^q}.}
\tag{5}
\]
Here \(\operatorname{Ap}(D;q)\) has exactly one least element per residue, because \(D\) is numerical and \(q\in D\). The first term is a known rational baseline and the second an augmented Euler polynomial divided by the product of the selected labels. This is precisely the structural form of Theorem 3, allowing arbitrary periods, nonconstant periodic leading coefficients and arbitrary degree. At degree 1 with constant \(c(n)=1\) the one-vertex label is exactly the source's \(f(n-q|F|)+|F|\), and the baseline is \(t^q H_D/(1-t^q)\). Degree zero uses \(H_c\) plus the finite error \(A\). Neither formula assumes the period divides the product of atoms.

**A completely arbitrary list version of the original augmented identity.** For any \(B\) above, the original face correction \(|F|\) gives \(\widehat\chi_f^{B,D}\). Directly using \(\sum_F(-1)^{|F|}|F|t^{b_F}=-\sum_i t^{b_i}\prod_{j\ne i}(1-t^{b_j})\) yields
\[
H_f(t)= H_D(t)\sum_i \frac{t^{b_i}}{1-t^{b_i}}
+\frac{\sum_{n\in D}\widehat\chi_f^{B,D}(n)t^n}
{\prod_i(1-t^{b_i})}.
\tag{6}
\]
For \(v\ge2\) the correction's signed sum is zero for a full simplex, and every sufficiently large \(n\) has a full simplex. Thus whenever the weighted numerator for a list is finite, the augmented numerator of (6) is finite as well. If the sharp construction below requires only one vertex, either (5) or one extra repeated label handles the exceptional constant correction. This version literally retains Theorem 3's cardinality augmentation, whereas (5) lowers the number of copies by extracting the leading tail.

## 3. Sharp necessary and sufficient condition; optimal extra vertices

The source discusses divisibility of a period by the product of the generators. The exact condition is finer, and even a period dividing that product may fail.

For each \(p\)-th root of unity \(\zeta\), discrete Fourier inversion of each periodic \(a_j\) gives a unique polynomial \(P_\zeta(x)\in\mathbb C[x]\) such that
\[
g(n)=\sum_{\zeta^p=1}P_\zeta(n)\zeta^n .
\tag{7}
\]
Explicitly its coefficient of \(x^j\) is \(p^{-1}\sum_{r=0}^{p-1}a_j(r)\zeta^{-r}\). Omitting zero polynomials, write \(e_\zeta=\deg P_\zeta\). The series \(\sum_{n\ge0}P_\zeta(n)(\zeta t)^n\) has exactly one pole, at \(t=\zeta^{-1}\), of order \(e_\zeta+1\). To see this without an asymptotic approximation, expand the polynomial in the basis \(\binom{x}{h}\); the series of \(\binom{n}{h}z^n\) is \(z^h/(1-z)^{h+1}\) by the binomial series (or differentiation), and the nonzero top coefficient cannot cancel the top pole. Distinct modes have distinct pole locations, so their top poles cannot cancel across modes. Replacing \(g\) by \(f\) changes the series by a finite polynomial and hence changes no poles.

Consequently the **exact reduced denominator over \(\mathbb C\)** of \(H_f\), normalized at \(0\), is
\[
D_f(t)=\prod_{\substack{\zeta^p=1\\P_\zeta\ne0}}(1-\zeta t)^{e_\zeta+1}.
\tag{8}
\]
For rational \(f\) this groups into cyclotomic powers over \(\mathbb Q\). For any list \(B\), the product \(\prod_i(1-t^{b_i})\) has vanishing order at \(\zeta^{-1}\) exactly \(M_B(\zeta)=\#\{i:\zeta^{b_i}=1\}\), since each individual zero there is simple. Combining with (1) proves the exact equivalence
\[
\boxed{\text{The weighted numerator is finite}\quad\Longleftrightarrow\quad
M_B(\zeta)\ge e_\zeta+1\quad\text{for every nonzero mode}.}
\tag{9}
\]
For the converse, clearing all poles gives a rational function with no finite poles, hence a polynomial; the series at zero is exactly that polynomial. This remains true when the eventual quasipolynomial is zero, with the conditions vacuous.

In particular, for the original list \(A=(n_1,\ldots,n_k)\) the **minimum number of additional positive labelled vertices**, with labels chosen arbitrarily in \(D\), that make the weighted numerator finite is
\[
\boxed{v_{\min}=\max\left(\{0\}\cup
\{e_\zeta+1-M_A(\zeta):P_\zeta\ne0\}\right).}
\tag{10}
\]
The lower bound holds because any one extra vertex increases the vanishing order of any mode by at most one. For the upper bound add \(v_{\min}\) vertices each labelled \(q\) (a period multiple in \(D\)); their zeros occur at every active Fourier mode, filling every deficit at once. Thus (10) is sharp, not simply sufficient. For the augmented cardinality form (6), if \(k+v_{\min}\ge2\) it gives finite weighted and augmented numerators with exactly the same minimal number of extra vertices for simultaneous finiteness. If the total list has one vertex, the weighted numerator criterion still applies and (5) gives the finite augmented correction. On the nontrivial period-mismatch cases with \(k\ge2\), no special case is needed.

An illustration of why product divisibility is not enough: \(S=\langle2,3\rangle\), \(f(n)=\mathbf1_{\{n\equiv0\bmod6,\ n\in S\}}\). This has period 6, which divides \(2\cdot3\), but neither original vertex has a zero at a primitive sixth root. The series \(1/(1-t^6)\) has that pole; the original product leaves it. One extra vertex labelled 6 is both necessary and sufficient by (10). For an example where the period does not divide the product, the same invariant of period 5 on \(S\) has a primitive fifth-root pole and needs a new shift multiple of 5. Formula (10) handles any mixed degree/pole structure, not merely examples with pure periodicity.

## 4. Formal evidence and priority boundary

The Lean file [FiniteDifference114.lean](../sims/FiniteDifference114.lean), blob 001153ea1d63912ce28d52d2e21791417386983e, was checked locally with Lean 4.36.0-rc2 and Std. It kernel-proves the all-order discrete product identity
\[
\Delta_q^{h+1}(xf(x))=
x\Delta_q^{h+1}f(x)+(h+1)q\Delta_q^h f(x-q)
\]
and the annihilation theorem for integer Horner polynomials of arbitrary degree (two printed standard-axiom-only results). The polynomial-coefficient argument extends to real/complex coefficients by ordinary binomial algebra in the prose proof; the formal file does not claim to verify the Fourier or rational-function reasoning. The coefficient identities and sharpness argument above are exact all-order proofs.

Generic rationality of eventually quasipolynomial functions, Fourier decomposition and finite differences are classical; the first corrected finite-difference identity is already very close to Proposition 1. No novelty is claimed for those facts alone. The mathematical contributions in the specific requested divisor-complex setting are (2), (5), (6), the domain repair, and especially the full Fourier deficit characterization and sharp optimal augmentation (9)–(10). The source's example explicitly includes periods outside the atom product; this solution imposes no such restriction. A scoped search for the specific paper's Problem 2 and later augmented-Hilbert-series treatments found no matching sharp pole-deficit/divisor-complex solution. This is not exhaustive priority clearance. Source text verified; attempted page screenshot was inaccessible. Two independent mathematical accepts and final source/priority review are pending. The first-identity counterexample is a correction, not a separately counted original problem.
