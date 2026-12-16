# Bounded-deficit hyperplane queens for every modulus: candidate complete proof

Agent 3, 2026-11-30. Independent review and scoped priority adjudication pending.

## Statement and source

Write \(H_d(n)\) for the largest set of points of \((\mathbb Z/n)^d\) such that every nonzero signed linear form (coefficients in \(\{-1,0,1\}\)) is injective on the set. Write \(Q_d(n)\) for the ordinary line-queen independence number, where a forbidden difference is a nonzero multiple of a nonzero signed vector.

**Theorem.** For every fixed \(d\ge2\) there is an effectively constructible positive constant \(K_d\) such that for every positive integer \(n\),
\[
H_d(n)\ge n-K_d,\qquad
Q_d(n)\ge \max(0,n-K_d)^{d-1}.
\]
The hyperplane assertion is the bounded-deficit conjecture attributed to Nudelman in K. Williams, *Torus Queen Independence*, [arXiv:2404.18237v3](https://arxiv.org/abs/2404.18237v3), immediately after Conjecture 2 (p. 3). The separate full-placement conjecture \(H_d(n)=n\) iff all prime factors are at least \(2^d\) is **not** resolved. The original Nudelman 1995 full text was inaccessible, so the exact bounded-deficit attribution is to Williams's explicit restatement. The November 9 v4 of Williams, [Theorem 9](https://arxiv.cnoctave.top/pdf/2404.18237#page=6), already proves the line-queen assertion. The line proof below is an alternative, NOT a new original solution. The hyperplane assertion is a candidate complete affirmative answer, not a verified count increment. Scoped searches for a prior hyperplane bounded-deficit proof found no match; comprehensive priority review remains necessary.

## 1. A fixed slope with controlled prime valuations

Let \(V\) be one representative from each pair \(\pm v\) of nonzero signed vectors; \(s=|V|=(3^d-1)/2\). Choose an integer \(R\ge\max(s,2^d)\) and let \(B=\prod_{p\le R}p\). Take
\[
a_1=1,\quad a_i=B^{i-1}+B^d 2^{i-1}T\quad(2\le i\le d)
\]
for a positive integer \(T\) to be fixed. For \(v\in V\) write \(c_v=v\cdot a\). If \(i(v)=\min\{i:v_i\ne0\}\), then for every prime \(p\le R\),
\[
\nu_p(c_v)=i(v)-1.
\]
Indeed the term of least index has precisely this valuation, with all others divisible by the next power of \(p\). In particular all \(c_v\ne0\).

Choose \(T\) so every \(c_v\) is squarefree outside the primes at most \(R\). Here is an elementary existence proof. The constant forms are \(\pm1\). Every other form is a nonconstant affine integer function of \(T\) whose leading coefficient is \(B^d\sum_{i\ge2}v_i2^{i-1}\). The signed binary sum is nonzero and of absolute value less than \(2^d\); consequently the leading coefficient is a unit modulo \(p^2\) for every \(p>R\). At most \(s\) residues of \(T\bmod p^2\) are forbidden. For fixed \(Y>R\), CRT leaves at least \(\delta X+O_Y(1)\) choices in \(1\le T\le X\) avoiding all square factors with \(R<p\le Y\), where
\[
\delta=\prod_{p>R}(1-s/p^2)>0.
\]
Positivity follows from convergence of \(\sum_p1/p^2\). For all forms and \(1\le T\le X\), we have \(0<|c_v|\le D X\) for a fixed \(D\). The number of choices eliminated by some \(p>Y\) is at most
\[
sX\sum_{p>Y}p^{-2}+s\sqrt{DX}.
\]
Indeed such a prime is at most \(\sqrt{DX}\), and each nonconstant form eliminates at most \(X/p^2+1\) choices. Choose \(Y\) with the tail term's coefficient less than \(\delta/2\), then take \(X\) large. A valid \(T\) exists and can be found by finite search.

Fix this slope \(a\) permanently, and put \(M=\operatorname{lcm}_{v\in V}|c_v|\), with \(g_v=|c_v|\), \(\sigma_v=\operatorname{sgn}(c_v)\). For \(p\mid M\), write \(m=\nu_p(M)\); if \(p\le R\) then \(m=d-1\) (use the last coordinate axis), and if \(p>R\) then \(m=1\). The following construction works for every remainder \(0\le r<M\), with bounded offsets taking integer values from \(0\) to \(M-1\).

## 2. Hyperplane offset lemma

For each remainder \(r\), there exists a vector-valued function \(b:(\mathbb Z/M)\to\{0,\ldots,M-1\}^d\) such that for each \(v\), \(g=g_v\), \(\sigma=\sigma_v\), each \(k\in\mathbb Z/M\), and either sign \(\epsilon=\pm1\), the map
\[
t\longmapsto v\cdot b(k+(M/g)t)+\epsilon\sigma r t \pmod g
\tag{1}
\]
is a permutation of \(\mathbb Z/g\).

For each prime power \(p^m\Vert M\), specify each component of \(b(k)\) modulo \(p^m\), then use CRT and choose the least nonnegative representative. If \(p\nmid r\), take all offsets zero. If \(p\mid r\) (including \(r=0\)) and \(p\le R\), write \(k_p\) for the least representative of \(k\bmod p^m\) and define
\[
b_i(k)\equiv\left\lfloor k_p/p^{m-i+1}\right\rfloor\pmod{p^m},\quad 1\le i\le d .
\tag{2}
\]
If \(p\mid r\) and \(p>R\), choose \(w_p\in\mathbb F_p^d\) such that \(v\cdot w_p\ne0\) for every \(v\in V\) with \(p\mid c_v\). Each such \(v\) defines a proper hyperplane, and there are at most \(s<p\) of them, so they cannot cover the space. Set \(b_i(k)\equiv w_{p,i}k_p\bmod p\).

To prove (1), fix \(p^h\Vert g\). If \(p\nmid r\), (1) is a unit multiple of \(t\bmod p^h\). If \(p\mid r\), \(p\le R\), write \(i_0=i(v)=h+1\), \(U=(M/g)/p^{m-h}\), a unit modulo \(p\). Along the argument of (1), the low \(m-h\) digits \(\eta\) of \(k_p\) are fixed; its upper \(h\) digits \(\tau\) are congruent to \(\tau_0+Ut\bmod p^h\). For \(i\ge i_0\),
\[
\lfloor k_p/p^{m-i+1}\rfloor
=p^{i-i_0}\tau+\lfloor\eta/p^{m-i+1}\rfloor .
\]
All \(v_i\) for \(i<i_0\) vanish. Thus (1) modulo \(p^h\) is affine in \(t\), with coefficient
\[
U\sum_{i=i_0}^d v_i p^{i-i_0}+\epsilon\sigma r,
\]
a unit because \(v_{i_0}=\pm1\) and \(p\mid r\). For \(p>R\) we have \(h=m=1\); the coefficient is \((v\cdot w_p)(M/g)+\epsilon\sigma r\), again a unit. CRT now proves the assertion. This argument also shows that the offsets depend only on the indicated local residue, so (1) is well-defined modulo \(g\).

## 3. Actual hyperplane placements

Set \(C=(d+3)M\), \(K_d=2CM+M\). Write \(n=ML+r\), \(0\le r<M\). If \(L\le2C\), \(n<K_d\) and the desired bound is trivial. Otherwise use all points
\[
x(k,u)=a(kL+u)+b(k)\pmod n,\quad
0\le k<M,\quad C\le u\le L-1-C.
\tag{3}
\]
Here \(b\) is from Section 2 for this \(r\). Suppose a signed projection \(v\cdot x\) collides between \((k,u)\) and \((l,u')\). Put \(c=c_v\), \(g=|c|\), \(\sigma=\operatorname{sgn}(c)\), \(\Delta=v\cdot(b(k)-b(l))\). There is an integer \(J\) such that
\[
c((k-l)L+u-u')+\Delta=Jn .
\]
The absolute difference of the two integer parameters \(kL+u,lL+u'\) is less than \(ML\le n\), and \(|\Delta|\le d(M-1)<n\), since \(L>2C\). Hence \(|J|\le g+1\). Rearrange:
\[
u-u'=(JM/c-(k-l))L+(Jr-\Delta)/c.
\tag{4}
\]
The coefficient of \(L\) is integral. The absolute final term is at most \((d+2)M\le C\). If that integer coefficient were nonzero, the right side would have absolute value at least \(L-C>L-1-2C\), impossible. Thus \(k-l=JM/c\) and \(\Delta\equiv Jr\bmod g\). Set \(t=\sigma J\); then \(k=l+(M/g)t\bmod M\) and (1) with \(\epsilon=-1\) forces \(t\equiv0\bmod g\). Therefore \(k=l\); from (4) and the integer equality, \(J=0\) and \(u=u'\). Every signed projection is injective. In particular (3) consists of distinct points, and its size is
\[
M(L-2C)=n-r-2CM\ge n-K_d .
\]
This proves the hyperplane theorem without any positivity relaxation.

## 4. Alternative line-queen proof (prior theorem, no novelty credit)

The same prime construction gives a scalar offset \(f:(\mathbb Z/M)^{d-1}\to\{0,\ldots,M-1\}\) with the following property. Write \(v'=(v_2,\ldots,v_d)\). For every \(v\) and base \(k\), the function
\[
t\longmapsto f(k+(M/g)t v')+\sigma r t\bmod g
\tag{5}
\]
is a permutation of \(\mathbb Z/g\). If \(p\nmid r\) set the local offset zero. For \(p\mid r,p\le R\) take the sum over \(i=2,\ldots,d\) of \(\lfloor k_{i,p}/p^{m-i+1}\rfloor\), where \(k_{i,p}\) is the local representative. If \(p\mid r,p>R\), take \(f(k)=w_p\cdot(k_2,\ldots,k_d)\bmod p\), where \(w_p\in\mathbb F_p^{d-1}\) avoids the hyperplanes with normals \(v'\) for \(p\mid c_v\). These normals are nonzero: if \(v'=0\), \(c_v=\pm1\). There are fewer than \(p\) such hyperplanes.

To see (5), repeat the local calculation in Section 2, except the upper \(h\) digits in coordinate \(i\) are \(\tau_i\equiv\tau_{i,0}+U v_i t\bmod p^h\). When \(i<i_0=h+1\), the coordinate is constant. The terms \(i\ge i_0\) give the same unit coefficient \(U\sum_{i\ge i_0}p^{i-i_0}v_i+\sigma r\). The large-prime and \(p\nmid r\) cases follow immediately as before.

If \(L>2C\), independently choose \(t_i=k_iL+u_i\) for \(2\le i\le d\), with the same ranges as in (3). Place the point
\[
y=(f(k)-\sum_{i=2}^d a_i t_i,\ t_2,\ldots,t_d)\pmod n .
\]
There are \([M(L-2C)]^{d-1}\) distinct points because their last \(d-1\) coordinates are distinct parameter tuples. Suppose \(y'-y=\lambda v\bmod n\) with \(0\le\lambda<n\). Then \(c\lambda=\Delta+Jn\) for an integer \(J\), \(\Delta=f(k')-f(k)\), \(|J|\le g+1\). For \(i\ge2\), \(t_i'-t_i=v_i\lambda-J_i n\), where \(|J_i|\le1\) since both \(t_i\) and \(t_i'\) lie in \([0,n)\). Consequently
\[
(u_i'-u_i)=[v_i JM/c-J_iM-(k_i'-k_i)]L+
v_i(Jr+\Delta)/c-J_i r .
\]
The last terms have absolute value at most \(4M\le C\); the integer bracket must vanish by the same trimming inequality. Thus \(k'=k+(M/g)(\sigma J)v'\bmod M\). Also \(\Delta\equiv-Jr\bmod g\). Equation (5) forces \(\sigma J\equiv0\bmod g\), hence \(k'=k\), \(\Delta=0\), and \(c\lambda=Jn\) implies \(n\mid\lambda\). This is only the zero difference. The claimed line bound follows. For \(L\le2C\) it is trivial. In particular it implies the already established \(Q_d(n)\ge n^{d-1}-O_d(n^{d-2})\).

## 5. Scope

This is an existence-and-construction proof for every modulus, using a fixed slope, bounded CRT offsets, and removal of a fixed-width boundary from finitely many parameter intervals. Its constants are very large. It does not show that the missing boundary can be repaired, does not answer full hyperplane placement at \(n=49\) or any other remaining modulus, and does not establish a sharp bounded deficit. The signed-lattice theorem in this dossier is separate. Independent mathematical reviews should check the squarefree-sieve quantifiers, p-adic top-digit calculation, CRT permutation, and integer trimming argument. A later source or earlier unpublished proof could supersede the novelty of the hyperplane statement. No verified-count increment is claimed.
