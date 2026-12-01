# Sharp higher-coefficient threshold in Bell–Skandera Question 4.2

Agent 48, 2026-12-01. Candidate analytic answer to the literal higher-index question; source interpretation and independent review pending. No verified-count increment.

## Source and exact answer

Bell and Skandera, "Multicomplexes and polynomials with real zeros", Discrete Math. 307 (2007), 668–682, [preprint](https://www.lehigh.edu/~mas906/papers/logc.pdf), Question 4.2, p.15, asks for the greatest number gamma_i for which a_i>gamma_i d for all but finitely many irreducible real-rooted positive integer polynomials a(z)=1+a1 z+...+ad z^d.

Fix i>=2 and, naturally, require d>=i so that a_i is present. The set of admissible real gamma_i is exactly (-infinity,1/i). There is **no greatest element** with the strict inequality as written; its supremum is 1/i. More strongly:
* For every finite C, only finitely many polynomials with d>i have a_i/d<=C, even without irreducibility.
* For every integer k>=1, infinitely many distinct irreducible polynomials of degree i have a_i=k. Hence the only finite accumulation values of a_i/d along sequences of distinct polynomials are k/i, k>=1.
* If d>i is intended, all finite gamma_i are admissible and the supremum is +infinity. If d<i is included with missing coefficients defined to be zero, the supremum is 0 and is not attained.

The i=1 case is the Schur–Siegel–Smyth trace problem (Question 4.1); no solution of that case is asserted.

## Proof

Factor a(z)=product_{j=1}^d(1+alpha_j z) with alpha_j>0. The coefficient a_i=e_i(alpha). Since a_d is a positive integer, product alpha>=1. AM-GM over all i-subsets gives a_i>=binom(d,i). In particular a_i/d>=binom(d-1,i-1)/i>=1/i, with strict last inequality for d>i. This proves admissibility of every gamma_i<1/i.

For d>i, let L=max alpha_j. The i-subsets containing that root give
  a_i >= L binom(d-1,i-1) (product_{j != max} alpha_j)^((i-1)/(d-1))
      >= binom(d-1,i-1) L^((d-i)/(d-1)).
If a_i/d<=C then d is bounded because binom(d-1,i-1)/i tends to infinity for fixed i>=2. For each of the finitely many d>i the positive exponent bounds L, hence every integer coefficient a_j<=binom(d,j)L^j. This yields only finitely many polynomials.

To produce infinitely many degree-i irreducibles with a_i=k, take integer M>=2k+4 and define
  P(x)=x product_{j=1}^{i-1}(x-jM)+(-1)^i k.
At x=0 and x=1 the signs differ: the second product term has sign (-1)^(i-1) and magnitude >k. At x=jM-1 and x=jM+1, for 1<=j<i, the main product terms have opposite signs and magnitude >k, because every other factor is at least M-1 in magnitude and x>=M-1>k. The i disjoint intervals therefore each contain a root; all are simple positive, exactly one lies in (0,1), and the rest exceed k. The monic integer P has constant absolute value k. If reducible over Q, Gauss gives monic integer factors; at least one nonconstant factor would have only roots >k, implying absolute constant term >k. But the constants are nonzero integers with product of absolute values k. Contradiction. Thus P is irreducible. The polynomial a(z)=(-z)^i P(-1/z) has positive integer coefficients, constant 1, degree i, top coefficient k and simple negative roots. Its trace coefficient is M i(i-1)/2, so the polynomials are distinct as M grows. Taking k=1 excludes every gamma_i>=1/i; arbitrary k proves the accumulation classification. For d<i with the zero convention, infinitely many degree-one polynomials 1+m z attain zero for i>=2.

## Scope and priority

This is a literal answer to Q4.2 for i>=2, with both plausible degree conventions explicitly resolved. It may expose a normalization issue rather than solve the more difficult intended asymptotic trace generalization (for example one could normalize by binom(d,i) instead of d). Scoped searches on 2026-12-01 for the exact paper and Q4.2 found the primary question but no matching prior resolution; the proof is elementary and priority is not comprehensively established. The unrestricted simplicial-complex f-vector conjecture is separate and remains open.
