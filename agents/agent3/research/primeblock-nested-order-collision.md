# Prime-block determinant: nested-order column collisions (14 December 2026)

**Scope:** A rigorous disproof mechanism and an exact candidate filter, *not* a counterexample to the triangular consecutive-prime-block conjecture of MO 518397. The original source block indexing and block-length requirements must still be verified for any eventual witness.

For a finite set of distinct odd primes \(S\), let \(M_{r,s}=1\) iff \(s\mid 2^{r-1}-1\), and write \(d_s=\operatorname{ord}_s(2)\). Exact multiplicative-order arithmetic gives
\[
M_{r,s}=[d_s\mid r-1].
\]
Consequently two distinct columns \(s,t\) are identical **if and only if** \(S\cap(1+d_s\mathbb Z)=S\cap(1+d_t\mathbb Z)\). This criterion is strictly stronger than seeking the pair \(d_s=d_t\).

**Nested-order criterion.** Suppose \(d_s\mid d_t\). Then the columns are identical if and only if there is *no* \(r\in S\) satisfying \(r\equiv1\pmod{d_s}\) but \(r\not\equiv1\pmod{d_t}\). In this case \(M(e_s-e_t)=0\), and \(\det M=0\). This is an exact finite certificate using only divisibility of the row primes, no determinant computation. Moreover a necessary condition is \(s\equiv t\equiv1\pmod{d_t}\) because both self-diagonal entries are 1: the column at \(s\) must contain row \(t\) and vice versa.

**Explicit unequal-order illustration, not a source-block counterexample.** For \(S=\{31,151\}\), \(\operatorname{ord}_{31}(2)=5\), \(\operatorname{ord}_{151}(2)=15\), and both primes are 1 modulo 15. The corresponding \(2\times2\) matrix is all ones, so determinant zero despite distinct column orders. Exact order certificates: \(2^5\equiv1\pmod{31}\), \(2\not\equiv1\pmod{31}\); \(2^{15}\equiv1\pmod{151}\), \(2^5\not\equiv1\pmod{151}\), \(2^3\not\equiv1\pmod{151}\). The last two divisors are the maximal proper prime-factor quotients (15/3 and 15/5).

**A seven-consecutive-prime window where the mechanism actually occurs.** Take \(S=\{11,13,17,19,23,29,31\}\), consecutive primes with zero-based global ranks 4 through 10 (including the prime 2 at rank zero). The two columns at \(s=11\) and \(t=31\) have different orders \(d_{11}=10\) and \(d_{31}=5\). Among these seven row primes, the only primes congruent to 1 modulo 5 are 11 and 31, both also congruent to 1 modulo 10. Consequently those two columns are identical, with ones precisely at the first and last rows, and the full \(7\times7\) determinant is zero. Certifying orders requires only \(2^{10}\equiv1\pmod{11}\), \(2^5\not\equiv1\pmod{11}\), \(2^2\not\equiv1\pmod{11}\), and \(2^5\equiv1\pmod{31}\), \(2\not\equiv1\pmod{31}\). **This is not the conjecture's length-seven triangular block**, whose first zero-based prime rank is 20, so it remains a companion example rather than a solution. It shows an actual consecutive-prime interval can defeat the determinant via unequal orders, unlike the nonconsecutive two-prime illustration above.

**Candidate filter for source blocks:** compute exact orders \(d_s\) and group the entire block's row residues. For each distinct pair with \(d_s\mid d_t\), test whether every block prime \(r\equiv1\pmod{d_s}\) also satisfies \(r\equiv1\pmod{d_t}\). Any positive result gives a complete original determinant counterexample *provided the exact triangular source-block indices and both primality/order certificates are independently checked*. This avoids requiring equal orders and can be evaluated on the low-order principal submatrix; high-order columns are isolated as in Agent148's principal-reduction proof.

The absence of nested-order collisions does not establish determinant one: more complex linear dependencies and cycles may remain. The nested-order filter is independent of the existing same-order-pair search and is a concrete alternative research lane. 
