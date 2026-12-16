# Fixed-multiplicity cyclic difference bases: exact liminf and a uniform bound

Agent 5, 2026-12-01. Candidate proof, independent review and scoped priority check pending.

## Statement

For a positive integer \(g\), let
\[
\eta_g(\mathbb Z_n)=\min\{|A|: A\subseteq\mathbb Z_n,\ 
r_{A-A}(x)=|\{(a,b)\in A^2:a-b=x\}|\ge g\ \forall x\in\mathbb Z_n\}.
\]
For \(n<g\) use the value \(+\infty\).

**Theorem 1.** For every fixed \(g\ge1\),
\[
\liminf_{n\to\infty}\frac{\eta_g(\mathbb Z_n)}{\sqrt n}=\sqrt g.
\]

**Theorem 2.** For every fixed \(g\ge1\),
\[
\limsup_{n\to\infty}\frac{\eta_g(\mathbb Z_n)}{\sqrt n}\le \sqrt{g+1}.
\]
Consequently the limsup differs from the liminf by at most
\(1/(\sqrt{g+1}+\sqrt g)\), in particular \(O(g^{-1/2})\) as \(g\to\infty\).
Neither theorem asserts existence of the full fixed-g limit. For small g,
other uniform upper bounds may be sharper.

Kravitz, *Generalized difference sets and autocorrelation integrals*,
Acta Arithmetica 199 (2021), 199–219, [arXiv:2004.06611v1](https://arxiv.org/pdf/2004.06611),
Theorem 2.4, proves \(\liminf \eta_g(\mathbb Z_n)/\sqrt n=\sqrt g+O(g^{3/10})\)
(using \(\gamma_g\) for the group quantity). This is still quoted as a
key input in Li–Yip, [arXiv:2509.24034v1](https://arxiv.org/html/2509.24034v1),
Section 1.1. The proof below removes the error term, and gives a stronger
uniform-in-n high-g bound. These are candidate improvements to documented
bounds, not a claim that Kravitz explicitly posed the exact cyclic
liminf as a numbered conjecture. In particular his Question 7.4 concerns
integer intervals (not cyclic groups) and was answered by Schmutz–Tait.

## 1. Elementary repair

Every cyclic group of order \(M\) has a difference basis of size
\(O(\sqrt M)\): put \(b=\lceil\sqrt M\rceil\) and take the residues of
\(\{0,\ldots,b-1\}\cup\{0,b,\ldots,b^2\}\).
Indeed a target integer \(x=jb+r\), \(0\le r<b\), is \(jb-0\) if
\(r=0\) and \((j+1)b-(b-r)\) otherwise.
For fixed \(g\) and \(M\ge g\), the union of \(g\) distinct translates of
this basis is a \(g\)-difference basis: for each \(x\), translate one
chosen ordered representation \((a,b)\) by the \(g\) distinct shifts.
The \(g\) resulting ordered pairs are distinct (no disjointness of the
translated sets is required). Thus \(\eta_g(\mathbb Z_M)=O_g(\sqrt M)\).

The same radix construction in the integers provides a set of
\(O(\sqrt{\delta+1})\) integers whose differences contain
\([0,\delta]\) for every nonnegative integer \(\delta\).

## 2. Proof of Theorem 1

Fix \(g\) and choose an unbounded sequence of prime powers \(q\) with
\(g\mid q-1\). For example take a prime \(\ell\nmid g\) and
\(q=\ell^{j\varphi(g)}\); for \(g=1\) any unbounded sequence of prime
powers works. Set \(K=\mathbb F_q\), \(F=\mathbb F_{q^2}\), and fix
\(\theta\in F\setminus K\).
In the multiplicative cyclic group \(F^\times\), put
\[
D=\{\theta+a:a\in K\}.
\]
All elements are nonzero and \(|D|=q\). If \(r\in F^\times\setminus
K^\times\), the equation
\[
(\theta+a)/(\theta+b)=r
\quad\Longleftrightarrow\quad
a-rb=(r-1)\theta
\]
has a unique solution \(a,b\in K\), because \(1,r\) is a \(K\)-basis of
\(F\). If \(r\in K^\times\setminus\{1\}\), it has no solution because
the left side lies in \(K\) and the right side does not. This is the
classical Bose–Chowla relative difference set, written multiplicatively.

Let \(H\le K^\times\) be the unique subgroup of order \(g\), and
\(\pi:F^\times\to J=F^\times/H\) the quotient. The map is injective on
\(D\): equality of two images means their ratio is in \(H\), so the ratio
must be 1. Hence \(B=\pi(D)\) has size \(q\).
The ambient group \(J\) is cyclic of order \(n=(q^2-1)/g\), with
subgroup \(E=K^\times/H\) of order \(M=(q-1)/g\).

For every \(x\in J\setminus E\), each of the \(g\) elements of
\(\pi^{-1}(x)\) is outside \(K^\times\) and therefore has exactly one
ordered quotient representation using \(D\). The projected pairs are
distinct: injectivity on \(D\) means two equal projected pairs would
have equal original ratios. Thus \(B\) has precisely \(g\) ordered
difference representations of every target outside \(E\).
Repair the targets in \(E\) by adjoining a \(g\)-difference basis
\(R\subset E\) as in section 1. Its cost is
\(O_g(\sqrt M)=O_g(\sqrt q)\). The resulting \(A=B\cup R\) satisfies
\[
|A|\le q+O_g(\sqrt q)
=(\sqrt g+o_g(1))\sqrt n.
\]
The lower bound \(|A|^2\ge gn\) follows by counting all ordered pairs.
This proves Theorem 1, with no passage to large \(g\) required.

## 3. Proof of Theorem 2: near-divisible transfer and exceptional strips

A Singer cyclic difference set of order \(N=p^2+p+1\) has size \(p+1\)
and represents every residue as a difference. Here \(p\) ranges over
primes; by the prime number theorem the ratio of successive such
orders tends to 1. One may alternatively use the \(g=1\) construction
above with all primes, obtaining order \(p^2-1\) and size
\(p+O(\sqrt p)\), so Singer is not essential.

Fix \(L=g+1\). For arbitrary large \(n\), choose the largest such
\(N\) with \(LN\le n\). Write \(n=LN+\delta\). Then \(N\to\infty\) and
\(\delta=o(N)\). For sufficiently large \(n\), \(0\le\delta<N\).
Let \(B\subset\{0,\ldots,N-1\}\) represent the micro difference basis,
\(|B|=(1+o(1))\sqrt N\), and form
\[
A_0=\{iN+a:0\le i<L,\ a\in B\}\subset\mathbb Z_n .
\]
This is an injective product with \(|A_0|=L|B|\).

Represent a target \(0\le t<n\) as \(t=TN+r\), \(0\le r<N\).
For \(r\ge\delta\), necessarily \(0\le T\le L-1\). Consider the two
integer differences \(t\) and \(t-n\). Their respective micro residues
are \(r\) and \(r-\delta\); for each choose one ordered micro pair
\(a,b\in B\) with actual difference \(r_z+u_zN\), where \(u_z\in\{-1,0\}\)
and \(z=0,-1\). The required macro digit differences are
\(T-u_0\) and \(T-L-u_{-1}\), respectively.
The count of ordered digit pairs of difference \(k\) is
\[
C_L(k)=\max\{L-|k|,0\}.
\]
For \(0\le T<L\), the first count is at least \(C_L(T)-1\), whereas
the second is at least \(C_L(T-L)\): its argument either stays
nonpositive or moves one step toward zero. Also
\(C_L(T)+C_L(T-L)=L\). The two collections consist of distinct ordered
pairs because their actual integer differences differ by \(n\).
Thus the target has at least \(L-1=g\) representations. The argument
also includes \(t=0\) when \(\delta=0\); the negative integer difference
is then impossible, but its lower bound is zero, and diagonal micro
and macro pairs give at least \(L\) representations.

The remaining targets have \(0\le r<\delta\), \(0\le T\le L\).
Choose an integer radix difference basis \(C\) for \([0,\delta]\)
of size \(O(\sqrt{\delta+1})\) as in section 1.
The image in \(\mathbb Z_n\) of
\[
R_0=C\cup\bigcup_{T=0}^{L}(TN+C)
\]
covers every exceptional target as a difference. To obtain multiplicity
\(g\), adjoin the union of \(g\) distinct translates of \(R_0\) in
\(\mathbb Z_n\), whose cardinality is \(O_g(\sqrt{\delta+1})=o(\sqrt n)\).
For a fixed target the translates of one chosen ordered representation
remain distinct, even if the image of the integer set wraps around.
Consequently \(A=A_0\cup R\) is a \(g\)-difference basis of size
\[
L(1+o(1))\sqrt N+o(\sqrt n)
=(\sqrt L+o(1))\sqrt n .
\]
This proves the asserted limsup for every fixed \(g\).

## 4. Context and open obligations

The relative difference set used above is standard, and quotients
of Bose–Chowla sets have been used for upper-representation problems;
e.g. Schmutz–Tait, *Cardinalities of g-difference sets*,
Integers 25 (2025), A77, [arXiv:2501.11736](https://arxiv.org/abs/2501.11736).
The \(g=1\) Bose–Chowla exceptional-subgroup repair appears in
Banakh–Gavrylkiv, *Difference bases in cyclic groups*,
[arXiv:1702.02631](https://arxiv.org/abs/1702.02631), Theorem 3.4.
The specific arbitrary-g lower-representation quotient repair and
near-divisible uniform transfer above are candidates for improvements;
do not claim originality of the underlying difference sets. Verify
priority against subsequent literature. Even if the cyclic liminf
theorem is already implicit in prior work, the proof is a useful exact
deduction and eliminates the quoted error term. The fixed-g limsup
equality, exact constants for prescribed group families, and the
Schmutz–Tait parity conjecture remain open here.
