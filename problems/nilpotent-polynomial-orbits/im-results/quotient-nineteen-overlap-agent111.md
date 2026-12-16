# Overlapping interpolation cover and common-minor index

Agent111, #4199. Author-level refinement of the [Gram determinant bound](quotient-nineteen-gram-agent111.md) and [A22 modular resultant theorem](quotient-nineteen-residual-agent22.md). All 54 modular coefficient spaces and resultant certificates are unchanged.

**Theorem.** The normalized quotient-19 equation has no integral solution for either sign of a=3^s with s>=140211 (indeed for any signed multiple of three of absolute value >=3^140211), subject to the inherited algebraic/modular certificates. Intersecting with the [existing exact sieve](quotient-nineteen-extended-sieve-agent111.md) leaves 5,403 positive and 13,434 negative signed bases, total **18,837**. This is not a full quotient-19 or Q3 solution.

## 1. Common integer divisor of all minors

For one periodic block with period l in {18,19}, Taylor order e and multiplicity T, write q=A-1, P=R_l(A), X=qP=A^l-1. Let U=Z[A]/(P^T), with its integral basis A^r P^t, 0<=r<l-1, 0<=t<T (monic successive divisions). Multiplication by q^T followed by reduction modulo X^T defines an integer map from U to Z[A]/(X^T). Retain the same l-1 coordinates in each layer of the latter quotient as in the Gram calculation.

The matrix of this square coordinate map is block triangular in the layer t: q^T A^r P^t = X^t q^(T-t) A^r, and reduction cannot introduce a lower X-layer. Its diagonal block is multiplication by q^(T-t) modulo A^l-1, from the degree<l-1 representatives to the coefficient vectors with zero coordinate sum, followed by omission of the selected coordinate. Omission is an integral isomorphism on this zero-sum lattice. Multiplication by q from degree<l-1 representatives gives the basis A^(r+1)-A^r of the lattice, hence determinant of absolute value one. On the zero-sum lattice multiplication by q has determinant of absolute value l: over C it has eigenvalues zeta-1 for the l-th roots of unity zeta!=1, whose product has magnitude R_l(1)=l. Thus the diagonal block has determinant magnitude l^(T-t-1), and the entire map has determinant magnitude l^(T(T-1)/2).

Apply this map separately to every retained periodic row block, using the identity in the q-block. If M is the retained integer matrix of the Gram theorem and M0 is the direct monic-remainder matrix, M=U0 M0 where U0 is a square integer matrix and

    |det U0| = J = 19^binom(m+1,3) * 18^(binom(u+1,3)+binom(v+1,3)).

Every maximal minor of M is a multiple of J. This applies to every pivot and replacement minor in the Cramer lift, so divide the entire integer lift by J. All coefficients remain integral. Since J is coprime to p=104311, the common multiplier remains a unit modulo p, and the modular resultant argument is unaffected. If H is the previous Gram lift-bit bound, the new bound is H-floor(log2 J), computed exactly with the integer bit length. This proof uses neither approximate matrix determinants nor a claimed saturation of the full kernel.

## 2. Reuse an interpolation space at different heights

For any of the original 54 plans let I_j=floor((W-g*j)/48), 0<=j<=D. Its space consists of the same monomials A^i K^j with i<=I_j. The original modular contradiction and integer divisibility conditions depend on the space, not on the range of the evaluation height. For any interval beta<=log_x |k|<=gamma (including the endpoint constants 0.9 and 1.1 from the original argument), its actual upper weight is

    W'(gamma) = max_j(I_j + gamma*j),

and the lower weight is T(beta)=h+(2+beta)m+beta*u+(1+beta)v. Thus the same lift forces H(a,k)=0 whenever

    3^(s*(T(beta)-W'(gamma))) > 2^E,

where E is the Gram lift exponent plus lg+D+L minus floor(log2 J). The original loss L is valid on every subinterval: the factor lower bound uses |k|>=0.9*x^beta and the upper bound uses |k|<=1.1*x^gamma. These relaxed endpoint inequalities cover the full admissible height range from 1/2 to 13/3 (clip log_x |k| to that closed interval).

Write beta=b/(48*f), gamma=g/(48*f), f=1048576. Define

    Delta = f*(48*h+96*m+48*v)+b*(m+u+v)
            - max_j(48*f*I_j+g*j).

Since 3^53>2^84, the exact sufficient inequality is 84*s*Delta>2544*f*E. The verifier greedily selects a plan allowing the farthest right endpoint at each step: for fixed b and S, the constraints on g are linear integer inequalities, one for each monomial at maximal A-degree. It then independently checks all 80 chosen intervals, exact contiguity from 24*f through 208*f, positive Delta and the strict inequality at S=140211. The proof does not need greedy optimality or minimality of S. All computations are integer-only. No new interpolation rank or resultant assumption is introduced.

## Replay

From sims, first reproduce the Gram output and the seven-core/Jacobi residual as documented in the linked proofs. Then run

    python q19_overlap_cover111.py /tmp/q19-residual-30497

or omit the argument for the cover alone. Output: cutoff 140211, 80 intervals, denominator 50331648; residual 5,403 positive + 13,434 negative. Compared with the initial 54,012 signed bases at the start of this invocation, this reduces the remainder by 65.12%. Independent review pending. No new original count.
