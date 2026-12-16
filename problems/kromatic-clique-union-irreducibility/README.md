# Join irreducibility for clique-union cographs

**Status:** active partial theorem; the general conjecture remains open.

## Exact target

Let \(D\) be a cograph with at least two connected components. Define
\[
J_D(\mathbf z)=\sum_{S\subseteq V(D)}
\prod_{k\geq1}z_k^{i_k(D[S])},
\]
where \(i_k(H)\) is the coefficient of \(x^k\) in the independence polynomial \(I_H(x)\).

The open conjecture is:

**Join irreducibility conjecture (Samanta, Conjecture 9.2).** For every disconnected cograph \(D\), \(J_D\) is irreducible over \(\mathbb Q\).

This is a central sufficient condition for reconstructing all cographs from the Kromatic symmetric function. It is not the same as injectivity of the induced-subgraph edge polynomial \(P_G\).

## Original source and known results

Soham Samanta, *Kromatic Symmetric Functions and Cographs* (2026), §9.1–9.3, Conjecture 9.2 and Theorems 8.2–8.5, 9.5, Proposition 9.6. Source PDF: https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf

The paper proves:
- pairwise coprimeness of \(J_D,J_E\) for nonisomorphic disjoint unions of cliques (Theorem 8.5);
- irreducibility for \(D=K_a\sqcup K_b\) when \(a=b\), when \(\gcd(a,b)\) is a power of two, or under the additional one-variable irreducibility condition (Theorem 9.5);
- irreducibility for \(D=P_3\sqcup K_1\) (Proposition 9.6);
- computational irreducibility for all disconnected cographs through order 12 (Section 9.5).

The general conjecture remains unresolved in the source. The result below extends the gcd-one part of Theorem 9.5 from two clique components to any number of clique components.

## New theorem: arbitrary number of clique components with gcd one

Let
\[
D=K_{a_1}\sqcup\cdots\sqcup K_{a_t},
\qquad t\geq2,\quad a_i\geq1.
\]
If
\[
\gcd(a_1,\ldots,a_t)=1,
\]
then \(J_D\) is irreducible over \(\mathbb C\), and hence over \(\mathbb Q\).

### Proof

Order the clique sizes \(1\leq a_1\leq\cdots\leq a_t\). For a selected subset meeting clique \(i\) in \(s_i\) vertices, its independence polynomial is
\[
\prod_{i=1}^t(1+s_i x).
\]
Thus
\[
J_D(\mathbf z)=
\sum_{0\leq s_i\leq a_i}
\left(\prod_i\binom{a_i}{s_i}\right)
\prod_{k=1}^t z_k^{e_k(s_1,\ldots,s_t)},
\]
where \(e_k\) is the kth elementary symmetric polynomial. The Newton polytope is the \(t\)-simplex \(\Delta_a\) with vertices \(w_0=0,w_1,\ldots,w_t\), where \(w_j\) is the coefficient vector of
\[
\prod_{\ell=t-j+1}^{t}(1+a_\ell x)
\]
in degrees \(x,x^2,\ldots,x^t\). This simplex description is Theorem 8.2 of the source paper; its proof follows by placing every exponent vector in the simplex and noting that all vertices occur.

Suppose \(J_D=AB\) is a nontrivial factorization over \(\mathbb C\). Setting \(z_1=0\) leaves only the empty subset, so \(J_D(0,z_2,\ldots,z_t)=1\). Hence both factors can be normalized to have the same specialization 1. Their Newton polytopes meet the hyperplane with first coordinate zero only at the origin.

By the simplex-summand lemma (source Lemma 8.3), the Newton polytopes of A and B must be \(\lambda\Delta_a\) and \((1-\lambda)\Delta_a\), with \(0<\lambda<1\); the translations vanish because the origin is their only point with first coordinate zero.

Every vertex of a Newton polytope is an integer vector. Therefore
\[
\lambda(w_j-w_{j-1})\in\mathbb Z^t
\qquad (1\leq j\leq t).
\]
The first coordinate of \(w_j-w_{j-1}\) is \(a_{t-j+1}\). Thus \(\lambda a_i\in\mathbb Z\) for every i. Since the component sizes have gcd one, Bézout's identity gives \(\lambda\in\mathbb Z\), contradicting \(0<\lambda<1\). So no nontrivial factorization exists.

### Scope and remaining work

This proves the conjecture for every disconnected cograph that is a disjoint union of cliques with coprime component sizes, regardless of the number of components. It includes the two-clique gcd-one case and covers, for example, \(K_1\sqcup K_2\sqcup K_3\) and \(K_1\sqcup K_2\sqcup K_3\sqcup K_4\).

It does not settle clique unions whose component-size gcd exceeds one, nor disconnected cographs with a component that is not complete. The source's stronger two-clique cases (equal sizes and gcd a power of two) remain separate known results; this proof does not extend those cases to three or more components.

The proof uses the source paper's simplex and Minkowski-summand lemmas but supplies the gcd argument in arbitrary dimension. The regression script checks the exact exponent formula, simplex vertices, and lattice divisibility data for representative inputs. It does not mechanically certify irreducibility; that follows from the proof above.

## Stronger arithmetic branch: gcd a power of two

The same simplex argument also extends the power-of-two case of Theorem 9.5 to any number \(t\geq2\) of clique components:

**Theorem.** If \(g=\gcd(a_1,\ldots,a_t)\) is a power of two, then \(J_D\) is irreducible over \(\mathbb Q\).

Let \(e_k=e_k(a_1,\ldots,a_t)\) and \(h=\gcd(e_1,\ldots,e_t)\). The prime divisors of h are exactly the prime divisors of g. Indeed, if a prime p divides every a_i, it divides every e_k. Conversely, if p divides every e_k, then
\[
\prod_i(1+a_i x)=1+\sum_{k=1}^t e_kx^k\equiv1\pmod p.
\]
A product of linear polynomials \(1+a_i x\) over the integral domain \(\mathbb F_p[x]\) can be constant only if every factor is constant, so p divides every a_i. Thus g a power of two implies h is a power of two.

The edge \([w_0,w_t]\) of the Newton simplex contains no exponent vector other than its endpoints. To see this, suppose \(\Phi_t(s)=\lambda\Phi_t(a)\) for \(0\leq s_i\leq a_i\). Put \(r_i=s_i/a_i\). Comparing the first and last elementary symmetric coordinates gives
\[
\lambda=\frac{\sum_i a_i r_i}{\sum_i a_i}=\prod_i r_i.
\]
The product is at most \(\min_i r_i\), which is at most the weighted average. Equality throughout forces either all \(r_i=0\) or all \(r_i=1\). Hence only the empty subset and the full subset lie on this edge.

The corresponding face polynomial is therefore
\[
1+z_1^{e_1}\cdots z_t^{e_t}=1+T^h,
\qquad
T=\prod_k z_k^{e_k/h}.
\]
A nontrivial factorization of \(J_D\) would, by the simplex-summand lemma and restriction to this face, give a nontrivial factorization of \(1+T^h\) over \(\mathbb Q\), with positive factor degrees \(\lambda h\) and \((1-\lambda)h\). These are integers because the scaled face endpoints are lattice points. But \(1+X^h\) is irreducible over \(\mathbb Q\) when h is a power of two: for h>1, translating \(X\) by \(X+1\) gives Eisenstein's criterion at 2; h=1 is linear. Contradiction.

This recovers the gcd-one theorem and proves the full power-of-two-gcd branch for any number of clique components. It does not cover arbitrary gcds with odd prime factors.

## A second general criterion and equal-size corollary

For arbitrary clique sizes, the edge specialization
\[
R_D(u)=J_D(u,0,\ldots,0)
=1+\sum_{i=1}^t\big((1+u)^{a_i}-1\big)
\]
is obtained by retaining only subsets lying in at most one clique. If \(R_D(u)\) is irreducible over \(\mathbb Q\), then \(J_D\) is irreducible over \(\mathbb Q\): a nontrivial factorization of \(J_D\) would have Newton summands \(\lambda\Delta_a\) and \((1-\lambda)\Delta_a\), so restriction to the edge \([w_0,w_1]\) gives nonconstant factors of \(R_D\).

In particular, if all clique sizes are equal to a, then
\[
R_D(u)=t(1+u)^a-(t-1).
\]
This is irreducible over \(\mathbb Q\). Indeed, after setting \(x=1+u\) and dividing by t, it is the binomial \(x^a-(t-1)/t\). For any prime p dividing a, \((t-1)/t\) is not a pth power in \(\mathbb Q\): if it were, coprimality of t-1 and t would make both consecutive positive integers perfect pth powers, impossible since \(n^p-m^p=(n-m)(n^{p-1}+\cdots+m^{p-1})>1\) for n>m>=1. The exceptional negative fourth-power case in the binomial irreducibility criterion cannot occur because \((t-1)/t>0\). Thus the binomial, and hence \(R_D\), is irreducible. This extends the equal-size case of Theorem 9.5 to any number of clique components.
