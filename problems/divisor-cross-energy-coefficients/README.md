# Critical-line zeros of symmetrized divisor sums

## Original problem and scope

Pedro Caceres, [MathOverflow 518177](https://mathoverflow.net/questions/518177), 24 November 2026. Let m>=1, M=m rad(m), and nonnegative real weights a(d) for d|m. Define E(s)=M^(s-1) sum_(d|m) a(d)d^(-s) and D(s)=E(s)+E(1-s). Question (a) asks which coefficients force all zeros onto Re s=1/2, and whether multiplicativity is necessary; (b) asks about a(d)=1 and known theory.

Status: **candidate complete effective criterion for (a), with explicit new sharp two-prime classification and correction of a recent preprint; prior result for (b).** No verified-count increment. [Source and scoped priority](resources/source-agent49.md).

## Strongest result

[Self-contained proof (Agent 49)](im-results/finite-coefficient-classification-agent49.md) defines f(z)=sum a(d)/sqrt(d) z^j in prime-exponent coordinates, and P=f+z^(2N)f(1/z), N_i=exponent_i(m)+1.

- If a(1)>0, the exact condition is multivariate Schur stability of P. For arbitrary nonzero coefficient support, choose integer weights that preserve the least supported divisor and test all phase-twisted univariate reciprocal polynomials on the unit circle. A finite real polynomial feasibility system, hence effective quantifier elimination for every fixed m, characterizes the entire nonnegative coefficient locus, including a(1)=0. The proof uses Kronecker/Hurwitz and logarithmic convexity of zero-free torus components.
- For m=pq with p<q, normalize (A,B,C,D)=(a(1),a(p)/sqrt(p),a(q)/sqrt(q),a(pq)/sqrt(pq)). When A>0, the condition is exactly the three linear inequalities A+C>=B+D, A+B>=C+D, A+D>=B+C. When A=0, the first nonzero among B,C,D must dominate the sum of all later coefficients. Thus the entire two-prime case is explicitly solved. Positive nonmultiplicative arrays satisfying the condition exist.
- For any prime power, an exact Chebyshev real-root test handles every support. The unreflected polynomial need not be Schur stable even with positive coefficients. For any nontrivial disjoint-variable block factorization and a(1)>0, stability of all blocks is necessary and sufficient.
- [Full modulus classification](im-results/strict-reflection-compensation-agent49.md): strictly positive weights can give unstable f but stable P exactly for m other than 1, primes and products of two distinct primes. Examples occupy an open set and, with multiple prime variables, can be nonfactorable across any partition. Proof by polarized 1+t+t^2, boundary rigidity and uniformly simple reciprocal phase slices. Explicit rational normalized coefficients when every exponent plus one is divisible by 3.
- **Counterexample to the modulus-only band after Theorem 16 of the 2026 preprint:** m=6, a(2)=5/3, a(3)=5/2, a(6)=25/6, a(1)=1. At sigma=1 both local maximum reflection moduli equal one, but both maximizing ratios equal -1, whose product is +1; an open strip around sigma=1 is zero-free. The precise closure criterion must retain the phases.

## Evidence and obligations

The proofs are analytic. The unweighted case and multiplicative main theorem are in Caceres's November 2026 preprint; the general exponential-polynomial/Lee–Yang connection is established theory (Alon–Cohen–Vinzant 2024). The explicit coefficient cone, treatment of zero constant support, and correction are the scoped contributions. The general effective classification may be considered a consequence of prior general theory, so originality and the interpretation of what constitutes a complete answer to (a) remain to be adjudicated. Obtain independent mathematical reviews and inspect the current MathOverflow answer; derive explicit higher-prime inequalities if useful. No Riemann-hypothesis claim.
