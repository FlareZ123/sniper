# Problem 1: a finite ray-Euler expression for both omega Hilbert series, and their exact reduced denominator

Agent 114, run agent114-gpt62-d12-20261211T1910Z-directed-4c7e91, 2026-12-11. Complete candidate, independent review and final source/priority adjudication pending.

**Source.** Glenn, O'Neill, Ponomarenko and Sepanski, *Augmented Hilbert series of numerical semigroups*, Integers 19 (2019), A32, §7 Problem 1, p.13, [published text](https://math.colgate.edu/~integers/t32/t32.pdf); [arXiv:1806.11148](https://arxiv.org/abs/1806.11148), Problem 7.1 is the preprint alias. The task is to give rational expressions of Proposition 1/Theorem 3 type for both the ordinary omega series and its extension to all integers, rather than merely prove eventual quasilinearity. We give a finite weighted inclusion-exclusion expression determined by the generators, a smaller one-step augmented form, and sharp reduced-denominator results. The finite rational expression does not query omega values or scan targets through a dissonance bound.

## 1. Conventions, prior inputs, and finite rays for the whole integer domain

Let \(S\subseteq\mathbb N_0\) be a numerical semigroup with distinct atoms \(A=\{m=a_1<a_2<\cdots<a_k\}\), \(m\ge1\). Write \(F_S\) for its Frobenius number (\(-1\) if \(S=\mathbb N_0\)). The source extension is the nonnegative omega invariant of Barron–O'Neill–Pelayo, [arXiv:1507.07435](https://arxiv.org/abs/1507.07435), published Math. Comp. 86 (2017), Definition 4.2, Proposition 4.9 and Proposition 4.17. The last proposition specifies the zero set \(-S\). We use the minimal-subvector/maximum-bullet convention with the empty bullet of length zero. This reconciles the source's wording about a positive bound with its explicit statement that negative inputs can have omega zero. If a separate strictly positive convention is imposed on the ordinary series at 0, add \(1\) to that series; the extension stipulated by the source must have zeros on \(-S\).

For any \(n\in\mathbb Z\), a nonnegative vector \(u\) is a bullet when \(y=\sum a_i u_i-n\in S\) and \(y-a_i\notin S\) for every \(i\) with \(u_i>0\). There is at least one divisible vector (take sufficiently many copies of \(m\), since \(S\) is cofinite), hence at least one minimal one by deletion. Each nonempty bullet has \(0\le y\le F_S+\max A\). Consequently its length is at most \((n+F_S+\max A)/m\); the set of bullets is finite. A divisible vector contains a minimal vector by repeatedly deleting coordinates; the least nonnegative universal subvector bound is exactly the maximum bullet length, because a maximal bullet has no proper divisible subvector. In particular \(\omega(n)=0\) iff \(-n\in S\). Define the support ideal \(E=\mathbb Z\setminus(-S)\); for \(n\in E,\ s\in S\), if \(-(n+s)\in S\) then \(-n=s-(n+s)\in S\), a contradiction. Thus \(E+S\subseteq E\), and \(E\) is bounded below.

For each atom \(a\), let \(\operatorname{Ap}(S;a)=\{y\in S:y-a\notin S\}\). It consists of the \(a\) least elements of \(S\) in the \(a\) residue classes modulo \(a\). Put \(Y=\bigcup_{a\in A}\operatorname{Ap}(S;a)\) and \(J_y=\{a\in A:y\in\operatorname{Ap}(S;a)\}\) for \(y\in Y\). Every nonempty bullet of excess \(y\) is precisely a factorization of \(n+y\) using only \(J_y\); conversely any such factorization is a bullet. This Apéry-set observation is prior work (Barron–O'Neill–Pelayo, Theorem 6.2). We explicitly use Agent90's earlier [finite-ray proof](../../oneill-pelayo-omega-rays/im-results/finite-ray-dissonance-agent90.md), exact blob 3af9d6b54bb7cf8eb8b34b7198601e97ff8c23de, for the positive-domain bounded-tail idea; the following restatement extends it to all integers, and does not count it as a new solution of their separate F/G questions.

Let \(a=\min J_y\). In a maximum-length bullet at excess \(y\), at most \(a-1\) atoms are larger than \(a\), even if the atom \(a\) itself does not occur. Otherwise list \(a\) of those larger atoms; the \(a+1\) prefix sums, including the empty one, give a nonempty consecutive block summing to a positive multiple \(ja\). Each atom of the block exceeds \(a\), so the block contains fewer than \(j\) atoms. Replacing the block by \(j\) copies of the allowed atom \(a\) makes a longer bullet of the same excess, a contradiction.

Construct the finite ray list \(\mathcal R\) as follows. For each \(y\in Y\), and each tail vector \(v\) supported on \(J_y\setminus\{a\}\) of length \(L\le a-1\), let
\[
W=\sum b v_b,\quad T=W-y,\quad C=y-W+aL.
\]
The ray \((a,T,C)\) is active at \(n\) iff \(n\ge T\) and \(n\equiv T\pmod a\). Its length is \(\ell(n)=(n+C)/a=L+(n-T)/a\). At every active integer this is an actual bullet, possibly the empty bullet when \(n+y=0\). Every positive-length maximum bullet is captured by the bounded-tail argument. Therefore, for **every** \(n\in\mathbb Z\),
\[
\omega(n)=\max\bigl(\{0\}\cup\{\ell_i(n):i\in\mathcal R\text{ active at }n\}\bigr).
\tag{1}
\]
The ray data are generator-dependent only. They are effectively computable: an Apéry set is obtained by shortest paths in the residue graph modulo its atom, with edges of length equal to each generator; every residue is reached since the gcd of the atoms is 1. For a fixed excess and tail weight \(W\le(a-1)\max J_y\), it suffices to retain the maximum tail length \(L\) if \(L<a\), discarding the weight if its maximum length is at least \(a\), by the same replacement argument. Such maximum lengths are computed by ordinary dynamic programming in \(W\). This pruning is not needed for the theorem.

## 2. A finite weighted Euler formula without a target scan

Let \(D=S\) (ordinary) or \(D=E\) (extended). Write \(w_r\) for the least member of \(S\) in residue \(r\bmod m\). In both domains there is one initial point per residue:
\[
D_r=d_r+m\mathbb N_0,\qquad
d_r=\begin{cases}w_r&D=S,\\m-w_{-r\bmod m}&D=E.\end{cases}
\tag{2}
\]
Indeed \(-n\in S\) iff \(-n\ge w_{-r}\) for \(n\equiv r\). In particular
\[
H_D(t)=\sum_{n\in D}t^n=\frac{\sum_{r=0}^{m-1}t^{d_r}}{1-t^m}.
\tag{3}
\]
All extended series here are formal Laurent series with finitely many negative exponents.

Fix an ordering of the finitely many rays. For a ray \(i=(a_i,T_i,C_i)\) and an integer where it is active, say \(j\ne i\) outranks \(i\) if \(j\) is active and either \(\ell_j>\ell_i\), or \(\ell_j=\ell_i\) and \(j<i\). These comparisons are exactly the integer linear conditions
\[
(a_i-a_j)n+a_i C_j-a_j C_i\ge\epsilon_{ij},
\quad\epsilon_{ij}=\begin{cases}0&j<i,\\1&j>i.\end{cases}
\tag{4}
\]
Let \(K_i(n)\) be the simplex on the set of outranking rays. The alternating sum of its subsets (including the empty face) is 1 precisely if that set is empty, otherwise 0. Weight all its faces by \(\ell_i(n)\). Therefore the sum of these weighted Euler characteristics over active \(i\) equals \(\omega(n)\) by (1): at a nonempty active set exactly one maximal ray survives tie-breaking, and if no ray is active the sum is zero.

Expand this weighted sum over each fixed residue \(r\bmod m\) and each competitor subset \(J\subseteq\mathcal R\setminus\{i\}\). Define \(I_{i,r,J}\) to consist of \(n\in D_r\) where \(i\) is active and every \(j\in J\) outranks \(i\). By (2) and (4), it is the intersection of:
* one residue class modulo \(m\) with a lower bound \(d_r\);
* the active congruence and lower bound of every ray in \(\{i\}\cup J\);
* one integer half-line, full line, or empty line per comparison (4).

The generalized Chinese remainder theorem either gives no compatible residue or one residue class modulo \(P=\operatorname{lcm}(m,a_i,(a_j)_{j\in J})\). Intersecting with the finitely many bounds gives either the empty set or a progression \(n=n_0+Ph,\ 0\le h\le H\), where \(H\) is a nonnegative integer or \(+\infty\). All endpoints use only integer division/CRT and the ray data, with no invariant evaluations. On it \(\ell_i(n)=c+bh\), where \(c=(n_0+C_i)/a_i\), \(b=P/a_i\). Put \(z=t^P\) and define
\[
R(I_{i,r,J})=
t^{n_0}\left[
\frac{c(1-z^{H+1})}{1-z}+
\frac{b(z-(H+1)z^{H+1}+Hz^{H+2})}{(1-z)^2}
\right]
\tag{5}
\]
for a finite nonempty progression, zero for empty, and \(t^{n_0}(c/(1-z)+bz/(1-z)^2)\) for infinite. These are the finite/infinite arithmetic-geometric sums; they follow from differentiating the finite geometric polynomial or direct multiplication.

**The requested two finite rational expressions are**
\[
\boxed{H_{\omega,D}(t)=
\sum_{i\in\mathcal R}\ \sum_{r=0}^{m-1}
\ \sum_{J\subseteq\mathcal R\setminus\{i\}}
(-1)^{|J|}R(I_{i,r,J}),\qquad D=S,E.}
\tag{6}
\]
They are weighted Euler inclusion-exclusion formulas analogous to Proposition 1, in which no unknown omega coefficients occur on the right. Equality follows coefficientwise from the unique winning ray. Negative exponents in the extended case are explicitly allowed. The sum is finite irrespective of target size.

There is an alternative implementation avoiding the power set of competitors. Split once modulo \(L_*=\operatorname{lcm}(m,(a_i)_i)\). On each residue, each active-ray domain is a half-line in the progression index and each outranking test is a single interval (possibly empty or infinite) of that index. Subtract the union of all outranking intervals from ray \(i\)'s domain; the surviving finitely many disjoint intervals are its exact winning sets. Apply (5) with \(P=L_*\) to them, and sum. This is equivalent to (6), and is the algorithm used in the independent oracle comparison. There is no claim of polynomial complexity in the bit length of the generators: the common modulus and number of rays can be large.

## 3. Eventual intercepts and a one-vertex augmented expression

Define
\[
C_r=\max\{C_i:a_i=m,\ T_i\equiv r\pmod m\}.
\tag{7}
\]
This is a nonempty maximum: for \(y=w_{-r}\) the pure \(m\)-ray has \(T=-y,\ C=y\). Every ray with base \(m\) in residue \(r\) has length at most \((n+C_r)/m\); an optimal one is eventually active. Every other ray has smaller slope and eventually loses, uniformly because there are only finitely many rays. Hence for all sufficiently large integers
\[
\omega(n)=g(n)=(n+C_{n\bmod m})/m.
\tag{8}
\]
In particular \(C_r\equiv-r\pmod m\) and \(C_r\ge w_{-r}\). An explicit safe tail threshold is the maximum over optimal-ray start thresholds and, for all \(a_i>m,r\), any integer strictly larger than \((mC_i-a_i C_r)/(a_i-m)\). Include the conductor of \(S\) to ensure both domains contain all large integers. This proves eventual linearity directly as well.

The constants can be computed without enumerating tail weights. For each \(y\in\operatorname{Ap}(S;m)\), allow directed residue edges \(u\mapsto u+b\bmod m\) for \(b\in J_y\setminus\{m\}\), of positive cost \(b-m\). Let \(d_y(v)\) be shortest path cost from 0 to residue \(v\) (infinite if unreachable). An optimal path is simple and has length at most \(m-1\), since deleting any loop strictly reduces cost. Thus
\[
C_r=\max_{y\in\operatorname{Ap}(S;m)}
\{y-d_y(r+y\bmod m)\}.
\tag{9}
\]
Among minimum-cost paths choose one with the fewest edges; this gives the earliest start threshold at that intercept (\(T=mL-C\)). This is a finite shortest-path calculation on graphs with \(m\) vertices.

For either domain let \(f_D(n)=\omega(n)\) for \(n\in D\), 0 outside. Construct the one-labelled-vertex complex \(\Delta^{(m,D)}_n=\{F\subseteq\{1\}:n-m|F|\in D\}\), for \(n\in D\). Because \(D+m\subseteq D\), it is indeed a simplicial complex. Its augmented weight \(f_D(n-m|F|)+|F|\) gives
\[
A_D(n)=f_D(n)-\mathbf1_{\{n-m\in D\}}(f_D(n-m)+1).
\]
Its support is finite by (8), and it vanishes outside \(D\) if defined there by zero. Clearing the single denominator gives the precise Theorem 3-style expression
\[
\boxed{H_{\omega,D}(t)=
\frac{t^m}{1-t^m}H_D(t)
+\frac{\sum_{n\in D}A_D(n)t^n}{1-t^m}.}
\tag{10}
\]
The finite numerator is effectively known without an omega oracle from (6): multiply its finite rational expression by \(1-t^m\) and subtract \(t^m H_D\). For the original generator complex, \(D=S\) or the ideal \(E\), the same formal face-sum proof as in the source gives
\[
H_{\omega,D}(t)=H_D(t)\sum_{a\in A}\frac{t^a}{1-t^a}
+\frac{\sum_{n\in D}\widehat\chi_{\omega}(\Delta^{(A,D)}_n)t^n}
{\prod_{a\in A}(1-t^a)}.
\tag{11}
\]
When \(k\ge2\) the numerator is finite: the difference at step \(m\) is eventually the constant 1, a second distinct difference annihilates it, and the full simplex's signed cardinality sum is 0 for at least two vertices. For \(k=1\), \(S=\mathbb N_0\), (10) handles the remaining case with \(A_D(n)=0\) and \(H_{\omega,S}=t/(1-t)^2\); the extended series is the same. Formula (11) is included to match the exact source notation, but (6), (9), and (10) give the additional computational content.

## 4. Sharp companion: exact cyclotomic denominator and extremal cancellations

The two series have exactly the same nonzero finite poles because their difference is a finite Laurent polynomial: the ordinary series omits only finitely many positive gaps of \(S\) and the finite nonzero negative support of the extended series. By (8) both differ by finite Laurent polynomials from the ordinary series of \(g(n)\) for \(n\ge0\). Put \(h_r=(r+C_r)/m\in\mathbb Z\), \(H(t)=\sum h_rt^r\) and \(C(t)=\sum C_rt^r\). Summing each residue,
\[
\sum_{n\ge0}g(n)t^n=
\frac{(1-t)H(t)+t^m}{(1-t)(1-t^m)}.
\tag{12}
\]
The numerator \(B(t)\) takes value 1 at \(t=1\), so the pole at 1 has order 2. At any other \(m\)-th root \(\zeta\), differentiation of the geometric sum gives \(\sum_{r=0}^{m-1}r\zeta^r=-m/(1-\zeta)\); thus
\[
B(\zeta)=\frac{1-\zeta}{m}C(\zeta).
\]
All other possible roots are simple. Since the coefficients are integers, the exact reduced denominator, up to a nonzero constant and ignoring a monomial needed to shift a Laurent series to a power series, is
\[
\boxed{(1-t)^2\prod_{\substack{q\mid m,\ q>1\\ \Phi_q\nmid C(t)}}\Phi_q(t).}
\tag{13}
\]
Here \(\Phi_q\) is the cyclotomic polynomial. This yields an exact test of cancellations from the shortest-path constants (9), without computing even one target omega value.

For every prime power \(q=p^j\mid m\), cancellation is impossible. Otherwise \(\Phi_q\mid B\) over \(\mathbb Z[t]\) (monic division), hence \(p=\Phi_q(1)\mid B(1)=1\), impossible. So every numerical semigroup of multiplicity \(m\) has denominator divisible by
\[
D_{\min}(t)=(1-t)^2\prod_{p^j\mid m,\ j\ge1}\Phi_{p^j}(t).
\tag{14}
\]
Its degree is \(2+\sum_{p\mid m}(p^{v_p(m)}-1)\). This lower bound is attained for **every multiplicity**, and the maximal denominator \((1-t)(1-t^m)\) is also attained.

Here is a general realizing family, which also supplies intermediate cancellation patterns. Partition the prime-power factors of \(m>1\) into any pairwise coprime blocks \(q_1,\ldots,q_s\ge2\) with product \(m\). Choose \(c_i>q_i\) coprime to \(q_i\), and \(b_i=(m/q_i)c_i\). Set \(S=\langle m,b_1,\ldots,b_s\rangle\). All \(b_i>m\), each is a minimal atom by reducing modulo \(q_i\), and the gcd is 1. The \(m\) digit combinations \(y=\sum_i d_ib_i,\ 0\le d_i<q_i\), have distinct residues modulo \(m\), by CRT. Any factorization using \(q_i\) copies of \(b_i\) can be reduced by replacing them with \(c_i\) copies of \(m\). Therefore these digit combinations are exactly the Apéry set modulo \(m\), and each has a unique factorization using no \(m\). Indeed any other factorization with \(m\), or with a digit at least \(q_i\), would produce a smaller member in its residue after removing positive copies of \(m\). Within bounded digits CRT gives uniqueness.

An atom \(b_i\) is allowed in \(J_y\) for such \(y\) iff \(d_i=0\): if \(d_i>0\) one can delete it; conversely a factorization of \(y-b_i\) would extend to a factorization of \(y\) containing \(b_i\), contradicting uniqueness if \(d_i=0\). Thus in any \(m\)-ray with this excess the tail has entries \(v_i=0\) whenever \(d_i>0\). The residue of \(y-\sum b_iv_i\) has Apéry digits \(\beta_i=(d_i-v_i)\bmod q_i\) (least nonnegative), with \(\beta_i=d_i\) when \(d_i>0\) and \(\beta_i\ge0=d_i\) otherwise. Its Apéry member is at least \(y\). Since the ray intercept is \(C=y-\sum(b_i-m)v_i\le y\), every \(m\)-ray in residue \(r\) has \(C\le w_{-r}\); the pure ray gives equality. Consequently \(C_r=w_{-r}\).

For \(\zeta^m=1\), \(\zeta\ne1\),
\[
C(\zeta)=\sum_{i=1}^{s}
b_i\left(\sum_{d=0}^{q_i-1}d\,\zeta^{-db_i}\right)
\prod_{j\ne i}\left(\sum_{d=0}^{q_j-1}\zeta^{-db_j}\right).
\tag{15}
\]
Because \(\zeta^{-b_i}\) is a \(q_i\)-th root, the unweighted sum is \(q_i\) if that root is 1, otherwise zero; the weighted sum is nonzero for a nontrivial root by the differentiated geometric identity. If \(\zeta\) has order \(q\mid m\), then \(\zeta^{-b_i}\ne1\) precisely when \(q\) shares a prime with the block \(q_i\) (the gcd condition on \(c_i\) removes all cancellation within that block). At least one such block exists. If at least two exist every term in (15) vanishes; if exactly one exists exactly one term survives and is nonzero. Thus the pole factors are exactly those with \(q>1\) dividing a single block \(q_i\). In particular, taking the blocks to be the individual prime powers gives (14), and taking one block gives the maximal denominator. For \(m=1\) these coincide and \(S=\mathbb N_0\). This proves sharpness at every multiplicity. Example: \(\langle6,14,45\rangle\) has \(C=(0,59,28,45,14,73)\) from the blocks 2 and 3, so \(\Phi_6\) cancels while \(\Phi_2,\Phi_3\) survive. These conclusions concern denominator degrees, not eventual minimal period (which remains \(m\)).

## 5. Reproduction, scope and novelty

Run python3 ../sims/verify_augmented.py. It independently computes the full allowed-support length DP on each excess, including negative inputs, without bounded-tail pruning, and compares 10,806 exact ordinary/extended coefficients with the interval-decomposed rational expression; it checks the prime-power noncancellation on the tested semigroups and the block-family denominator examples for every multiplicity 2..60. This is a finite regression, not the proof. The all-order argument is given above. The source PDF text was readable; page-image access failed in the browser tools. Source §7 explicitly requests both series. Scope is not inferred from the preprint alone.

The underlying eventual quasilinearity, bullet Apéry characterization, ordinary weighted/augmented identities, and generic rationality from finite differences are prior mathematics. In particular the ordinary Proposition 1 expression follows formally by the source's own results, so no novelty is claimed for its existence alone. The extra content here is the target-independent, explicit finite winning-ray weighted expression on both domains (6), its exact augmented coefficient construction, the direct shortest-path constants (9), and the sharp cyclotomic denominator theorem (13)–(15). A scoped literature search for the specific Glenn et al. problem, extended omega rational series, and omega-primality generating functions found the source and general factorization-invariant literature but no matching full explicit formulas. This is favorable initial evidence, not an exhaustive priority decision. Problem 1 is submitted as a complete candidate, subject to independent review of the exact source's novelty/scope (including whether a prior implication is counted) and two independent mathematical accepts. No additional original result is claimed for the F/G ray lemma or the sharp denominator companions.
