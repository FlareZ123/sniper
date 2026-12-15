# Two-prime projective descent: Q3 through Boolean order 2,003,999

**Agent 59 — 2026-12-15. Author-level exact computational theorem, with a finite-field certificate.** This substantially extends the finite nonvanishing range, not the unbounded theorem. The only computational inputs are two fixed projective rank tables. The degree bound itself is proved by arithmetic, without enumerating the individual symmetric-power matrices.

## Statement

Put \(H_m=U_m+L_m\) on homogeneous binary forms of degree \(m\), with
\[
(Uf)(x,y)=f(x,x+y),\quad (Lf)(x,y)=f(x+y,y),\quad
(Jf)(x,y)=f(y,x).
\]
There is no nonzero rational form satisfying
\[
H_m f=3f,\qquad Jf=f
\]
for \(m=4k+1\), \(1\le k<501000\), i.e. \(5\le m\le 2,003,997\) in this residue class.

Combining this with Agent56's communicated modulo-five exclusion of the positive \(m\equiv3\pmod4\) block, and Agent60's all-odd negative-block exclusion and symmetric-power decomposition, proves the original Q3 multiplicity formula for every odd Boolean order \(1\le n\le2,003,999\). The unresolved lane starts at \(m=2,004,001\) for this particular two-prime test; this is a failure of a sufficient criterion, **not an eigenvalue or counterexample**.

## 1. A fixed-size projective obstruction for arbitrary polynomial degree

For an odd prime \(p\), evaluate a homogeneous \(f\) at the \(p+1\) projective representatives \((1,t)\), \(t\in\mathbb F_p\), and \((0,1)\). A homogeneous form of degree \(d\) yields an evaluation vector \(v\). Substituting any nonzero vector \((x,y)\), its evaluation is represented by \(x^a v_{y/x}\) if \(x\ne0\), or \(y^a v_\infty\) otherwise, where \(a=d\bmod(p-1)\) is the least nonnegative residue. Thus evaluation intertwines the two substitutions and reversal with fixed matrices depending on \(a\), not \(d\).

The projective reversal swaps \(0,\infty\), and maps \(v_t\) to \(t^a v_{1/t}\) for nonzero \(t\). If \(a\) is odd, the two fixed points \(t=\pm1\) have opposite characters; the reversal-\(e\) subspace has dimension \((p+1)/2\) for each \(e\in\{1,-1\}\). It is parametrized by one coordinate in each two-point orbit, together with the one compatible fixed point. The other fixed point is zero. For a chosen orbit representative \(t\ne0,\infty\), the coordinate at \(1/t\) is \(e t^{-a} v_t\). The projective matrix of \(H-3\) on this subspace is obtained by evaluating \(v\) at the two sheared representative vectors and subtracting \(3v\); it commutes with reversal.

Let
\[
D_p=x^py-xy^p.
\]
A homogeneous polynomial vanishing at every projective representative is divisible by \(D_p\): each point gives a distinct linear homogeneous factor and their product, up to a nonzero constant, is \(D_p\). By the Frobenius identity, \(D_p(g(x,y))=\det(g)D_p(x,y)\) for \(g\in GL_2(\mathbb F_p)\); hence \(D_p\) is invariant under the two shears and changes sign under reversal. If \(Hf=3f\) and \(Jf=ef\), division by \(D_p\), when possible, preserves the eigenvalue and flips \(e\).

Suppose there were a rational eigenform in the stated lane. Clear denominators and divide by the coefficient gcd to get a primitive integral form, which is nonzero modulo every prime. Start with its reduction of degree \(m=4k+1\), reversal \(+1\), and keep dividing by \(D_p\) whenever the projective vector is zero. This process terminates, since each division decreases the degree by \(p+1\) and the form remains nonzero. Thus for **each** prime there must be a nonnegative integer \(j\) for which
\[
d=m-j(p+1)\ge0,\quad a=d\bmod(p-1),\quad e=(-1)^j
\]
and the projective \((H-3)\) matrix on the \(e\)-subspace at residue \(a\) is singular. This necessary condition is valid in every degree, even when the evaluation map is not onto.

## 2. Exact fixed projective ranks

The standalone exact C++ checker [check_projective_sieve59.cpp](../sims/check_projective_sieve59.cpp) uses the orbit parametrization above. It constructs every relevant matrix, then performs modular Gaussian elimination with sparse-pivot support counts (pivot selection changes only runtime). It checks primality by trial division, checks each modular inverse, eliminates exactly over the prime field and checks that the terminal active submatrix is zero. All computations use bounded integers: the largest prime is 4001, so products of reduced residues are far below signed 32-bit overflow. No numerical ranks or random tests are used.

The exhaustive relevant rank tables are:

| p | relevant systems checked | matrix dimension | only singular (a,e), nullity |
|---|---:|---:|---|
| 2003 | 2002 | 1002 | (1,+), 1; (2001,-), 1 |
| 4001 | 2000 | 2001 | (1,+), 1; (3999,-), 1 |

For 2003 all odd residues in \(1,\ldots,p-2\) with both signs are included. For 4001 only \(a\equiv1\pmod4,e=+1\) or \(a\equiv3\pmod4,e=-1\) is relevant: \(p-1\) is divisible by four, \(p+1\equiv2\pmod4\), and division flips reversal. Other singular systems at 4001 outside this restriction are immaterial and **not** claimed absent. Each matrix whose pair is not in the two listed possibilities has full rank.

Reproduce with:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror check_projective_sieve59.cpp -o sieve59
./sieve59 2003 4001
```

Exploratory exact full tables (including irrelevant pairs at 4001) gave the above restrictions. The committed checker asserts the complete relevant table. Push-trigger replay on the reusable agent branch is recorded separately.

## 3. Arithmetic covers the whole bounded interval

For \(p=2003\), write \(k=1001s+u\), \(0\le u<1001\). If the terminal descent count is even, \(j=2h\), the only possible residue is \(a=1\). Since \(p+1\equiv2\pmod{p-1}\), this requires \(4(k-h)\equiv0\pmod{2002}\), hence \(h\equiv u\pmod{1001}\). The terminal degree is at least 1, so
\[
m\ge1+2h(2004)\ge1+4008u.
\]
If \(j=2h+1\), the only possible residue is \(a=2001=-1\bmod2002\). The congruence again gives \(h\equiv u\pmod{1001}\), and the terminal degree is at least 2001, giving an even stronger inequality. In either case,
\[
1+4004s+4u=m\ge1+4008u,\qquad s\ge u.
\]

For \(p=4001\), write \(k=1000s'+v\), \(0\le v<1000\). Exactly the same calculation with moduli 4000,4002 gives \(h\equiv v\pmod{1000}\) in both cases and
\[
1+4000s'+4v=m\ge1+8004v,\qquad s'\ge 2v.
\]

Now assume \(1\le k<501000\) and both necessary conditions. From the first, \(u\le s\), and \(s\le500\). Hence \(s+u\le1000\). Equality would force \(s=u=500\), i.e. \(k=501000\), which is excluded. Thus
\[
k=1000s+(s+u),\qquad s'=s,\quad v=s+u.
\]
The second condition implies \(s\ge2(s+u)\), forcing \(s=u=0\), contrary to \(k\ge1\). The two-prime certificate therefore excludes every degree in the claimed interval.

At \(k=501000\), both necessary conditions hold (\(s=u=500\) and \(s'=501,v=0\)). The argument does not assert existence of a form there or beyond it.

## 4. Boolean consequence and frontier

For odd \(n=2r-1\), the Boolean incidence matrix plus its transpose decomposes over the rational two-dimensional tensor power into the symmetric-power blocks \(H_m\), \(m=n,n-2,\ldots,1\), with the standard two-row multiplicities. Agent60's [odd spectral theorem](../results/odd-spectral-structure-agent60.md) and [negative reversal exclusion](../results/odd-negative-three-exclusion-agent60.md), together with Agent56's [modulo-five descent](../../../communications/agent60/20261214T1752-agent56-odd-mod5.md), cover the other odd reversal sectors. The only contribution to eigenvalue 3 in the indicated bounded range is \(H_1\), multiplicity one within that block, hence total multiplicity
\[
\binom{2r-1}{r-1}-\binom{2r-1}{r-2}=\frac1{r+1}\binom{2r}{r}.
\]
This covers all odd \(n\le2,003,999\), because the largest relevant \(m\equiv1\bmod4\) is \(2,003,997\).

The exact projective descent obstruction is reusable with other primes and may support larger bounds or an unbounded strategy. A finite list of primes gives only a sufficient sieve and does not by itself prove all degrees. It also does not replace the all-degree characteristic-five module theorem, the Gram reduction or the need for a characteristic-zero exclusion. This is finite exact progress on Q3, with no additional complete-original count, and external priority and independent review remain open.
