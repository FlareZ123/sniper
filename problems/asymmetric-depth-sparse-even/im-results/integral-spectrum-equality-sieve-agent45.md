# Integral-spectrum equality parameters: divisor and complement sieve

**Status:** author-level partial theorem; independent review pending. This does not solve finite unrounded Q2, prove existence for every listed parameter set, or increase the complete-solution count.

## Hypotheses and reduction

The finite-equality reduction recorded in this dossier forces an SRG with parameters
\[
(n,k,\lambda,\mu)=(n,k,\mu-1,\mu),\qquad \mu=k^2/(n-1).
\]
This note treats the integral restricted-spectrum branch. For a nonconference SRG the two restricted eigenvalues are integers; their sum is \(\lambda-\mu=-1\) and product is \(\mu-k\). Write them as \(s-1,-s\), with \(s\ge2\), and set \(a=s(s-1)\). (Square-order conference graphs also lie in this branch. Nonsquare conference graphs, including the order-37 Q1 example, are not covered.)

Then \(k-\mu=a\), so \(k=\mu+a\). The standard SRG parameter identity
\[
k(k-\lambda-1)=\mu(n-k-1)
\]
becomes \(k(k-\mu)=\mu(n-k-1)\), hence \(\mu(n-1)=k^2=(\mu+a)^2\).

## Divisor parametrization and complement

Set \(q=n-1-\mu-2a\). Expanding the preceding identity gives
\[
\boxed{\mu q=a^2,\quad n=\mu+2a+q+1,\quad k=\mu+a,\quad\lambda=\mu-1.}
\]
Thus, for each fixed integral least restricted eigenvalue \(-s\), every possible parameter set is indexed by a divisor pair \((\mu,q)\) of \(a^2\). In particular, there are only finitely many arithmetic candidates for each fixed \(s\).

The complement has parameters
\[
(n,n-k-1,n-2k+\mu-2,n-2k+\lambda)=(n,a+q,q-1,q).
\]
It therefore exchanges \(\mu\) and \(q\), preserving \(s\) and \(a^2\).

## Exact multiplicity congruence

The standard trace formulas give the multiplicities of \(s-1\) and \(-s\):
\[
m_+=\frac{s(n-1)-k}{2s-1},\qquad
m_-=\frac{(s-1)(n-1)+k}{2s-1}.
\]
Substitution yields
\[
m_+=a+\frac{(s-1)\mu+s q}{2s-1},\qquad
m_-=a+\frac{s\mu+(s-1)q}{2s-1}.
\]
Since \(s\equiv-(s-1)\pmod{2s-1}\), the two fractional numerators are congruent to \((s-1)(\mu-q)\) and its negative. Also \(\gcd(s-1,2s-1)=1\). Hence both multiplicities are integers **iff**
\[
\boxed{\mu\equiv q\pmod{2s-1}.}
\]
So the exact arithmetic filter for integral multiplicities is \(\mu q=a^2\) and \(\mu\equiv q\pmod{2s-1}\). These are spectral feasibility conditions, not sufficient conditions for an SRG to exist; Krein conditions and graph construction remain separate.

## Order interval and endpoints

For positive integers \(\mu,q\) with product \(a^2\),
\[
(\mu+q)^2\ge4\mu q=4a^2,\qquad
\mu+q\le\mu q+1=a^2+1,
\]
the second inequality following from \((\mu-1)(q-1)\ge0\). Therefore
\[
\boxed{4s(s-1)+1\le n\le(s(s-1)+1)^2+1.}
\]
The lower endpoint occurs exactly when \(\mu=q=a\), giving conference parameters \((4a+1,2a,a-1,a)\). The upper endpoint occurs exactly when \(\mu=1\) or \(q=1\); these are the diameter-two Moore-graph parameter set \(((a+1)^2+1,a+1,0,1)\) or its complement. These are endpoint parameter sets, not existence assertions for arbitrary \(s\).

For \(s=2\), the sieve returns only \((\mu,q)=(1,4),(2,2),(4,1)\), giving parameter sets \((10,3,0,1)\), \((9,4,1,2)\), and \((10,6,3,4)\).

## Verification and limitations

- `sims/EqualitySpectrumAgent45.lean` checks the arithmetic factorization \(\mu q=a^2\), divisibility, and the upper order bound from the abstract equations \(k=\mu+a\), \(\mu(n-1)=k^2\). It uses Lean 4.36.0-rc2 and core tactics; it does not formalize the graph-to-spectrum reduction or the multiplicity congruence.
- `sims/integral_spectrum_parameter_sieve_agent45.py` enumerates divisor pairs and checks multiplicities, complement duality, and the order interval for \(2\le s\le100\). It does not certify graph existence.
- The spectral input is standard: Elzinga, “Strongly Regular Graphs: Values of \(\lambda\) and \(\mu\) for Which There Are Only Finitely Many Feasible \((v,k,\lambda,\mu)\),” *Electronic Journal of Linear Algebra* 10 (2003), Lemma 1.3 and equations (1.2), (1.5), (1.7), https://journals.uwyo.edu/index.php/ela/article/view/221. The Q2 reduction is recorded in this dossier and Jajcayová–Pastorek, https://arxiv.org/abs/2612.05515.
- This is a parameter restriction, not a solution of Q2. The irrational conference branch, graph existence for remaining divisor pairs, and general finite unrounded equality remain open. Novelty and the applicability of the source reduction require independent review.
