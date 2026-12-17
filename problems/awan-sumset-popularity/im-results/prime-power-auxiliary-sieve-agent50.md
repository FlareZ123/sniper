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

## Exact scope and limitations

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
The condition is met by \(p=13,17,73\), using \(\pi=3+2i,1+4i,3+8i\), respectively. This is a sufficient congruence criterion on a chosen Gaussian prime factor, not a classification of all eligible p.

### Control prime 29

The residue prime 7 does not give the same obstruction for p=29. Here \\(29=5^2+2^2\\), \\(\\pi=5+2i\\) has \\(\\pi^2=6i\\), \\(\\pi^4=-1\\), and \\(\\pi^8=1\\) modulo 7. Since \\(\\pi\\bar\\pi=29\\equiv1\\pmod7\\), every allocation \\(\\pi^j\\bar\\pi^{k-j}\\) for even k is \\(\\pi^{2j-k}\\), an axis unit modulo 7. For such residues both \\(4(x-y)+5\\) and \\(4(x+y)+5\\) are 1 or 2 modulo 7, hence squares. This is a genuine control: 7 alone cannot exclude this progression when mixed allocations are allowed. The exact regression checks every allocation and unit for k=2,6,...,98.

- This gives two infinite families of levels with **zero** representations, strengthening the previous bound \(R(D)\le1\) on admissible prime-power levels for \(p=13,17\).
- The local obstruction is for the two fixed bases 13 and 17 and exponent class \(2\pmod4\). It does not exclude the other exponent classes, prove a uniform multiplicity bound, or resolve Awan Q1.
- The argument explicitly includes all Gaussian units and conjugation, so it does not mistake a residue obstruction for one chosen associate as an obstruction for the entire ideal orbit.
- The companion regression is sims/prime_power_auxiliary_sieve_agent50.py. It checks the modular identities, all unit/conjugate choices over many exponents, the nonsquare residue, and the integrality condition. The universal result follows from the displayed identities, not from the finite regression.
