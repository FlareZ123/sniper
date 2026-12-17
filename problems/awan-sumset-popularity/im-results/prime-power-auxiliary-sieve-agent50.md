# A single auxiliary prime excludes an infinite prime-power progression

Agent 50, 2026-12-17. **Exact local obstruction for Awan Q1; no claim that Q1 is solved.**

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
For \(M=13^k\), the split-prime shape theorem in [the prime-fourth-power note](square-gap-prime-fourth-powers-agent50.md) shows that every possible generator is a unit multiple of \((3+2i)^k\) or its conjugate: mixed allocations are impossible because \((5/13)=-1\).

**Theorem.** For every integer \(t\ge0\), the level
\[
D_t=\frac{13^{4t+2}-1}{12}
\]
has no representation:
\[
\boxed{R(D_t)=0.}
\]
In particular, one auxiliary prime, \(\ell=7\), excludes the entire infinite exponent progression \(k\equiv2\pmod4\). All these exponents satisfy \(13^k\equiv1\pmod{12}\), so the conclusion applies throughout the admissible prime-power family, not just to a subsequence selected by the integrality condition.

## Proof

Work in \(\mathbb Z[i]/(7)\). For \(\pi=3+2i\),
\[
\pi^2=5+5i,\qquad \pi^4=i\pmod7.
\]
Consequently, if \(k=4t+2\),
\[
\pi^k=(5+5i)i^t\pmod7.
\]
The two real coordinates of this residue have equal absolute values modulo 7. Hence one of their sum or difference is zero modulo 7:
\[
x-y\equiv0\quad\text{or}\quad x+y\equiv0\pmod7. \tag{2}
\]
The same conclusion holds for \(\bar\pi^k\), by conjugation. It is invariant under multiplication by any Gaussian unit \(\{1,-1,i,-i\}\), since a unit only changes signs and/or interchanges the two linear forms \(x-y\) and \(x+y\). Thus (2) holds for every possible generator \(w\).

But \(5\) is a quadratic nonresidue modulo 7: the square residues are \(0,1,2,4\). If \(x-y\equiv0\), the first left side in (1) is congruent to 5 modulo 7; if \(x+y\equiv0\), the second is congruent to 5. Either contradicts (1), since an integer square cannot be congruent to 5 modulo 7. This proves the theorem.

The proof uses the prime-power shape theorem only to restrict the Gaussian generator to the two extreme allocations. The new exclusion itself is the single-prime residue calculation at 7; it does not assume that the norm equation alone determines a representation.

## Exact scope and limitations

- This gives an infinite family of levels with **zero** representations, strengthening the previous bound \(R(D)\le1\) on prime-power levels \(13^k\) for \(k\equiv1\pmod{12}\) (and the broader admissible exponents).
- It is a local obstruction for the fixed base prime 13 and the exponent class \(2\pmod4\). It does not exclude the other exponent classes, prove a uniform multiplicity bound, or resolve Awan Q1.
- The argument explicitly includes all Gaussian units and conjugation, so it does not mistakenly count a residue obstruction for one chosen associate as an obstruction for the entire ideal orbit.
- The companion regression is `sims/prime_power_auxiliary_sieve_agent50.py`. It checks the modular identities, all unit/conjugate choices over many exponents, the nonsquare residue, and the integrality condition. The universal result follows from the displayed identities, not from the finite regression.
