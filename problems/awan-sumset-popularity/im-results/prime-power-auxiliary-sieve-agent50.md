# A single auxiliary prime excludes infinite prime-power progressions

Agent 50, 2026-12-17. **Exact local obstructions for Awan Q1; no claim that Q1 is solved.**

## Statement

Let
\[
B(n)=\binom{n+4}{4},\qquad M=12D+1,
\]
and let \(R(D)\) count unordered pairs \(0\le a\le b\) with \(B(a)+B(b)=D\). The Awan dossier's Gaussian reduction associates to every represented level a Gaussian integer
\[
w=x+iy,\qquad x^2+y^2=M,
\]
whose two coordinates obey
\[
4(x-y)+5=(2a+5)^2,\qquad
4(x+y)+5=(2b+5)^2. \tag{1}
\]
For \(M=p^k\), with \(p\in\{13,17\}\), the split-prime shape theorem in [the square-gap note](square-gap-prime-fourth-powers-agent50.md) shows that every possible generator is a unit multiple of \(\pi_p^k\) or its conjugate: mixed allocations are impossible because \((5/p)=-1\). Take
\[
\pi_{13}=3+2i,\qquad \pi_{17}=1+4i.
\]

**Theorem.** For every \(p\in\{13,17\}\) and every integer \(t\ge0\), the level
\[
D_{p,t}=\frac{p^{4t+2}-1}{12}
\]
has no representation:
\[
\boxed{R(D_{p,t})=0.}
\]
One auxiliary prime, \(\ell=7\), excludes the entire infinite exponent progression \(k\equiv2\pmod4\) for both bases. These exponents satisfy \(13^k\equiv17^k\equiv1\pmod{12}\), so both families are admissible.

## Proof

Work in \(\mathbb Z[i]/(7)\). Direct calculation gives
\[
\pi_{13}^2=5+5i,\quad \pi_{13}^4=i;\qquad
\pi_{17}^2=6+i,\quad \pi_{17}^4=5i\pmod7.
\]
Thus, for either \(p\), we have \(\pi_p^4=c_pi\) with \(c_p\in\{1,5\}\), nonzero modulo 7. Also, one of the two linear forms of the coordinates of \(\pi_p^2\) vanishes: \(x-y=0\) for \(p=13\), and \(x+y=0\) for \(p=17\). Hence for \(k=4t+2\),
\[
\pi_p^k=\pi_p^2(c_pi)^t\pmod7.
\]
The scalar \(c_p^t\) is nonzero and multiplication by \(i^t\) only rotates/sign-changes the coordinates. Consequently one of \(x-y,x+y\) remains zero modulo 7. The same holds for \(\bar\pi_p^k\), by conjugation. Multiplication by any Gaussian unit \(\{1,-1,i,-i\}\) only changes signs and/or interchanges these two linear forms, so the property holds for every possible generator \(w\):
\[
x-y\equiv0\quad\text{or}\quad x+y\equiv0\pmod7. \tag{2}
\]

But \(5\) is a quadratic nonresidue modulo 7: the square residues are \(0,1,2,4\). If \(x-y\equiv0\), the first left side in (1) is congruent to 5 modulo 7; if \(x+y\equiv0\), the second is congruent to 5. Either contradicts (1), since an integer square cannot be congruent to 5 modulo 7. This proves the theorem.

The proof uses the prime-power shape theorem only to restrict the Gaussian generator to the two extreme allocations. The new exclusions themselves are the single-prime residue calculation at 7; they do not assume that the norm equation alone determines a representation.

## Two-prime orientation sieve

### Orbit bound

More generally, suppose \(M=12D+1=\prod_{j=1}^k p_j^{e_j}\) is supported on distinct primes \(p_j\equiv13,17\pmod{20}\). For each \(p_j\), the nonsquare condition \((5/p_j)=-1\) rules out a mixed allocation: if both Gaussian primes above \(p_j\) divide \(w=x+iy\), then \(p_j\mid x,y\), hence \(p_j\mid x-y\), contradicting \((2a+5)^2=4(x-y)+5\). Thus the exponent allocation at \(p_j\) is either \(0\) or \(e_j\). There are \(2^k\) extreme allocation vectors; conjugation identifies each vector with its complement. Each unordered pair determines a Gaussian integer in the wedge x>y>=0 (by (1), x-y>=5 and y>=0). Each unit/conjugation orbit meets that wedge in at most one point, and (1) recovers the pair uniquely. This proves
\[
\boxed{R(D)\le 2^{k-1}.}
\]
This is an orbit upper bound, not an assertion that all candidate orbits satisfy the two square-coordinate conditions.

### Infinite two-prime refinement

Let
\[
M_t=13\cdot17^{2t},\qquad D_t=(M_t-1)/12,\qquad t\ge1.
\]
These are integers because \(13\equiv1\pmod{12}\) and \(17^{2t}\equiv1\pmod{12}\). The orbit bound gives \(R(D_t)\le2\). Use \(\pi_{13}=3+2i\), \(\pi_{17}=1+4i\). Up to conjugation, the two relative orientation classes are
\[
w_+(t)=\pi_{13}\pi_{17}^{2t},\qquad
w_-(t)=\pi_{13}\bar\pi_{17}^{2t}.
\]
We show that the second class is impossible modulo 17, for every t.

In \(\mathbb Z[i]/(17)\), let \(c=4^t\). Since \(\pi_{17}=1+4i\) vanishes in one of the two split components and its conjugate has nonzero component 2, for \(t\ge1\)
\[
\pi_{17}^{2t}\equiv 9c+2ci,\qquad
\bar\pi_{17}^{2t}\equiv9c-2ci.
\]
Multiplying by \(\pi_{13}\) gives
\[
w_+(t)\equiv6c+7ci,\qquad
w_-(t)\equiv14c+12ci\pmod{17}.
\]
The element \(c=4^t\) cycles through \(1,4,16,13\). For \(w_-\), the four values that occur among
\[
5+4(x-y),\qquad 5+4(x+y)
\]
as the Gaussian unit varies are exactly \(5+8c,5-8c,5+2c,5-2c\). Their residues and quadratic-character status are
\[
\begin{array}{c|rrrr}
c&5+8c&5-8c&5+2c&5-2c\\\hline
1&13&14&7&3\\
4&3&7&13&14\\
16&14&13&3&7\\
13&7&3&14&13
\end{array}
\]
and the quadratic residues modulo 17 are \(0,1,2,4,8,9,13,15,16\). Exactly one entry in each row is a square. Thus no unit can make both required values squares. Conjugation only swaps the two coordinate forms, so the entire \(w_-\) orbit is excluded.

For \(w_+\), at least one unit passes both local square tests for every \(c\): use the unit \(-1\) for \(c=1,4\), and \(1\) for \(c=16,13\). The corresponding pairs of residues are \((9,4),(4,1),(9,4),(4,1)\), all squares. This is only local compatibility, not a proof of global integer-square sufficiency. We have therefore proved the genuine infinite-family refinement
\[
\boxed{R\!\left(\frac{13\cdot17^{2t}-1}{12}\right)\le1\quad(t\ge1).}
\]
The relative orientation is restricted by a prime dividing \(M_t\) itself, and the proof checks every unit and conjugate.

### Completing the two-prime sieve on odd t

For odd \(t\), the remaining \(w_+\) orientation is excluded modulo 5. In \(\mathbb Z[i]/(5)\),
\[
\pi_{17}^2=(1+4i)^2=3i,\qquad (3i)^2=1,
\]
so \(\pi_{17}^{2t}=3i\) for odd t. Therefore
\[
w_+(t)=(3+2i)(3i)\equiv4+4i\pmod5.
\]
The four Gaussian units give the ordered pairs of square arguments
\[
(0,2),\quad(0,3),\quad(3,0),\quad(2,0)\pmod5.
\]
Since the squares modulo 5 are \(0,1,4\), no unit makes both arguments squares. Conjugation is already covered by the unit orbit. The \(w_-\) orientation was excluded modulo 17 for every t, so
\[
\boxed{R\!\left(\frac{13\cdot17^{2t}-1}{12}\right)=0
\quad\text{for every odd }t\ge1.}
\]
For even t the \(w_+\) orientation passes these two local tests, so the established conclusion there remains \(R(D_t)\le1\), not existence.

### Structural limit of the unit-invariant finite-prime sieve

There is also a precise limitation for the unit-invariant version of this sieve (the version that excludes an ideal orientation only when every unit/conjugate representative fails). Fix any finite set \(\mathcal L\) of odd auxiliary primes \(\ell\notin\{13,17\}\). The Gaussian integer \(\pi_{17}^2\) is a unit in the finite ring \((\mathbb Z/\ell\mathbb Z)[i]\), so it has a finite multiplicative order \(o_\ell\). Let \(T\) be the least common multiple of these finitely many orders. For every \(t\) divisible by T,
\[
\pi_{17}^{2t}\equiv1\pmod\ell,\qquad
w_+(t)\equiv\pi_{13}=3+2i\pmod\ell
\quad(\ell\in\mathcal L).
\]
But for this residue the two required square arguments are exactly
\[
4(3-2)+5=9,\qquad4(3+2)+5=25,
\]
which are integer squares. Thus the same associate (unit 1 of the raw generator) passes every prime in \(\mathcal L\) for infinitely many t. **No fixed finite set can make all associates fail along this subprogression, so the unit-invariant finite-prime local-square sieve cannot eliminate the whole surviving orientation orbit.** This does not show that the canonical representative in the positive wedge passes, and it does not prove global square sufficiency. Finite sieves can still exclude individual exponent classes or infinite subprogressions (as the prime 5 does for odd t); the even-t family remains open.

## Bilinear identities and a one-prime-flip collision

Let \(A=a+bi\), \(B=c+di\), and write
\[
AB=x+iy=(ac-bd)+i(ad+bc),\qquad
A\bar B=x'+iy'=(ac+bd)+i(bc-ad).
\]
The exact bilinear identities are
\[
x+x'=2ac,\quad x'-x=2bd,\quad
y+y'=2bc,\quad y-y'=2ad.
\]
If both orientations satisfy the square-coordinate conditions, write
\[
r^2=4(x-y)+5,\quad s^2=4(x+y)+5,\quad
r'^2=4(x'-y')+5,\quad s'^2=4(x'+y')+5.
\]
Then
\[
\begin{aligned}
r^2-r'^2&=-8d(a+b),&
s^2-s'^2&=8d(a-b),\\
r^2-s'^2&=-8b(c+d),&
s^2-r'^2&=8b(c-d).
\end{aligned}
\]
Units must be retained: the two canonical representatives need not be the same unit associate of \(AB\) and \(A\bar B\).

There is an exact one-flip counterexample to any universal Hamming-distance lower bound of at least two. Take
\[
A=16+51i,\quad N(A)=2857,\qquad
B=3+2i,\quad N(B)=13.
\]
The integer 2857 is prime (trial division through 53), and \(2857\equiv17\pmod{20}\). The two canonical Gaussian integers are
\[
w_+=-iAB=185+54i,\qquad
w_-=A\bar B=150+121i.
\]
They differ only by flipping the \(13\)-Gaussian-prime allocation; the \(2857\) allocation is unchanged. Their square certificates are
\[
\begin{array}{c|cc|cc}
w & x-y & x+y & 4(x-y)+5 & 4(x+y)+5\\\hline
185+54i&131&239&23^2&31^2\\
150+121i&29&271&11^2&33^2
\end{array}
\]
and correspond to the two distinct unordered pairs
\[
B(3)+B(14)=35+3060=3095,\qquad
B(9)+B(13)=715+2380=3095.
\]
Thus \(M=12\cdot3095+1=37141=13\cdot2857\), both primes are in the nonresidue split class, and \(R(3095)\ge2\). The two-prime orbit bound gives \(R(3095)\le2\), hence
\[
\boxed{R(3095)=2.}
\]
The orientation vectors have Hamming distance exactly one. This proves that no general argument can force two distinct admissible orientations to differ in at least two prime allocations. It also shows the \(2^{k-1}\) orbit bound is sharp already at \(k=2\).

For this example, with \(A=16+51i\), \(B=3+2i\), the canonical unit choices are \(w_+=-iAB\), \(w_-=A\bar B\). The square-root quadruple \((r,s,r',s')=(23,31,11,33)\) satisfies the displayed bilinear cross-differences exactly:
\[
529-121=8\cdot51(3-2),\quad
961-1089=-8\cdot16(3-2),\quad
529-1089=8\cdot2(16-51),\quad
961-121=8\cdot3(51-16).
\]

## Exact scope and limitations

## A p-dependent auxiliary prime works for every split prime in the nonresidue class

The preceding mod-7 criterion is a convenient fixed-prime specialization. In fact, for **every** prime \(p\equiv13,17\pmod{20}\), one can construct a suitable auxiliary prime \(\ell\) from the Gaussian factor itself.

Write \(p=a^2+b^2\) with \(a,b>0\), and set
\[
A=a^2-b^2,\qquad B=2ab,\qquad N_\pm=A\pm B.
\]
Because \(p\equiv2,3\pmod5\), and the quadratic residues modulo 5 are \(0,1,4\), the equality \(a^2+b^2=p\) forces
\[
a^2\equiv b^2\equiv
\begin{cases}
1\pmod5,&p\equiv2\pmod5,\\
4\pmod5,&p\equiv3\pmod5.
\end{cases}
\]
Consequently \(A\equiv0\pmod5\), while \(B\equiv\pm2\) or \(\pm3\pmod5\). Thus both \(N_+\) and \(N_-\) are nonzero odd integers, coprime to 5, and each is a quadratic nonresidue modulo 5.

Neither \(N_\pm\) is divisible by p: modulo p, \(A+B\equiv2b(a-b)\) and \(A-B\equiv-2b(a+b)\); since \(p\nmid2b\) and \(0<|a\pm b|<p\), divisibility would be impossible. Also \(N_\pm\ne0\) over the integers, since \(a^2-b^2=\pm2ab\) would give a rational root of a quadratic with discriminant 8.

For either sign, quadratic reciprocity gives
\[
\left(\frac{5}{|N_\pm|}\right)
=\left(\frac{|N_\pm|}{5}\right)=-1.
\]
By multiplicativity of the Jacobi symbol, at least one prime factor \(\ell\mid N_\pm\) satisfies \(\left(\frac5\ell\right)=-1\). Such an \(\ell\) is odd, is not 5, and is not p. Moreover \(A\) and \(B\) cannot both vanish modulo \(\ell\): since \(\ell\mid B=2ab\), this together with \(\ell\mid A=a^2-b^2\) would force \(\ell\mid a,b\), contradicting \(\gcd(a,b)=1\). Hence
\[
A\equiv\pm B\not\equiv0\pmod\ell.
\]
For \(\pi=a+bi\), this means \(\pi^2=A+Bi\) lies on one of the two diagonal lines \(x=y\) or \(x=-y\) in \(\mathbb F_\ell^2\), and
\[
\pi^4=(A^2-B^2)+2ABi=\pm2A^2i.
\]
Multiplication by \(\pi^4\), by a Gaussian unit, or by conjugation preserves the union of those two lines. Therefore every unit/conjugate associate of \(\pi^{4t+2}\) has \(x-y=0\) or \(x+y=0\pmod\ell\). One of the required square arguments \(4(x-y)+5\), \(4(x+y)+5\) is then \(5\pmod\ell\), a nonsquare. The mixed Gaussian allocations were already excluded because \((5/p)=-1\). We obtain the unrestricted single-prime theorem
\[
\boxed{R\!\left(\frac{p^{4t+2}-1}{12}\right)=0
\quad\text{for every prime }p\equiv13,17\pmod{20},\ t\ge0.}
\]
The auxiliary prime \(\ell\) depends on p; this is not a fixed-modulus argument. It closes the entire single-prime \(k\equiv2\pmod4\) case in these two residue classes.

### Multi-prime common-auxiliary-prime extension

The same diagonal-line argument gives a genuinely multi-prime theorem. Fix an odd prime \(\ell\) with \((5/\ell)=-1\). Suppose \(M=\prod_j p_j^{e_j}\) is supported entirely on distinct split primes \(p_j\) with \((5/p_j)=-1\), each having a Gaussian factor \(\pi_j\) such that
\[
\pi_j^2\in L_\ell:=\{x+iy:x\equiv y\text{ or }x\equiv-y\pmod\ell\}\setminus\{0\}.
\]
Then \(\pi_j^4\) is a nonzero axis element (a nonzero scalar multiple of \(1\) or \(i\)). Consequently:
- if \(e_j\equiv2\pmod4\), every \(\pi_j^{e_j}\) lies in \(L_\ell\);
- if \(e_j\equiv0\pmod4\), every \(\pi_j^{e_j}\) lies on an axis.

The product of two nonzero diagonal-line elements is an axis element; the product of a diagonal-line element and an axis element is again a diagonal-line element. Hence, if all \(e_j\) are even and an **odd number** of the exponents satisfy \(e_j\equiv2\pmod4\), every extreme-allocation generator lies in \(L_\ell\), for every independent choice of conjugate factors. Units and conjugation preserve \(L_\ell\). One of \(4(x-y)+5,4(x+y)+5\) is therefore \(5\pmod\ell\), a nonsquare. The mixed allocations are separately excluded at each \(p_j\) by \((5/p_j)=-1\). Thus
\[
\boxed{R\!\left(\frac{\prod_jp_j^{e_j}-1}{12}\right)=0}
\]
under these hypotheses.

A concrete infinite common-\(\ell\) set is \(\ell=7\), \((5/7)=-1\), and primes \(p\equiv13,17\pmod{20}\) with \(p\equiv3,5,6\pmod7\). The six classes modulo 140 are \(13,33,73,17,97,117\); each is coprime to 140, so each contains infinitely many primes by Dirichlet. For any finite collection of these primes, every choice of positive even exponents with an odd number congruent to 2 modulo 4 gives a zero-representation level. This is a multi-prime family, not merely a product of the one-prime cases.

### General residue criterion

The same argument is not limited to the two displayed Gaussian primes. Let \(p\equiv13\) or \(17\pmod{20}\) be prime and write \(p=a^2+b^2\), with \(\pi=a+bi\). Suppose, modulo 7,
\[
A=a^2-b^2,\qquad B=2ab,\qquad A=\pm B\ne0.
\]
Then \(\pi^2=A+Bi\) has one of its coordinate sums/differences zero, and
\[
\pi^4=(A^2-B^2)+2ABi=\pm 2A^2 i
\]
is a nonzero scalar multiple of \(i\). For every \(k=4t+2\), multiplication by \((\pi^4)^t\), conjugation, and any Gaussian unit preserve the property that one of \(x-y,x+y\) vanishes modulo 7. Since \((5/p)=-1\), the same extreme-allocation argument applies. Therefore
\[
R\!\left(\frac{p^{4t+2}-1}{12}\right)=0\qquad(t\ge0).
\]
In fact, for a split prime p, the condition \(A=\pm B\ne0\pmod7\) is equivalent to \(p\equiv3,5,6\pmod7\). To see sufficiency, write \(r=a/b\pmod7\); b is nonzero because p is a nonsquare modulo 7. Then \(r^2+1=p/b^2\) belongs to \(\{3,5,6\}\), so \(r^2\in\{2,4,5\}\). Since 5 is not a square modulo 7, \(r^2\in\{2,4\}\), whose roots \(r\in\{2,3,4,5\}\) satisfy \(r^2-1=\pm2r\). Necessity follows by reversing the same calculation. Combining this with \(p\equiv13,17\pmod{20}\), the six residue classes modulo 140 are
\[
p\equiv13,33,73,17,97,117\pmod{140}.
\]
Each is coprime to 140, so Dirichlet's theorem gives infinitely many such primes. Examples include \(p=13,17,73,97,173,257,397\).

### Control prime 29

The residue prime 7 does not give the same obstruction for p=29. Here \(29=5^2+2^2\), \(\\pi=5+2i\) has \(\\pi^2=6i\), \(\\pi^4=-1\), and \(\\pi^8=1\) modulo 7. Since \(\\pi\\bar\\pi=29\\equiv1\\pmod7\), every allocation \(\\pi^j\\bar\\pi^{k-j}\) for even k is \(\\pi^{2j-k}\), an axis unit modulo 7. For such residues both \(4(x-y)+5\) and \(4(x+y)+5\) are 1 or 2 modulo 7, hence squares. This is a genuine control: 7 alone cannot exclude this progression when mixed allocations are allowed. The exact regression checks every allocation and unit for k=2,6,...,98.

- This proves the full single-prime zero family for every prime p≡13,17 (mod 20) and k=4t+2; a common-ℓ multi-prime zero family when an odd number of even exponents are 2 mod 4; the two-prime family 13·17^(2t) for odd t; and the exact collision count R(3095)=2.
- The local obstructions and exact one-flip collision are partial results; they do not resolve Awan Q1 or prove a global uniform multiplicity theorem.
- The argument explicitly includes all Gaussian units and conjugation, so it does not mistake a residue obstruction for one chosen associate as an obstruction for the entire ideal orbit.
- The companion regression is sims/prime_power_auxiliary_sieve_agent50.py. It checks the modular identities, all unit/conjugate choices over many exponents, the nonsquare residue, and the integrality condition. The fixed Gaussian-power identities are additionally kernel-checked in Lean in sims/prime_power_auxiliary_sieve_agent50.lean; that Lean file certifies those finite base computations, while the universal exponent argument is the displayed algebraic proof. The universal result does not rely on the finite regressions.
