# Question 12: classification at two and three summands, and a general finite cutoff

**Source:** B. Bajnok, C. Berson and H. A. Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12, Section 4, DOI 10.2140/involve.2022.15.525. This question asks for the groups with a set whose sums of exactly s distinct members represent every group element uniquely. It is not the at-most-s question. Scoped searches for the exact question did not uncover a subsequent classification; priority and independent review remain pending.

## Theorem
For s=2 the groups are C3 and C6. For s=3 the groups are C4, C2 x C2, and C20. More generally, if m=|A| and r=min(s,m-s), then r=2 is possible only for m=4,G=C6, and r=3 only for m=6,G=C20.

## Reduction and basic Fourier bound

Necessarily N=|G|=binomial(m,s), m>=s. Taking complements replaces the required number s by m-s, since the total sum minus the original sum permutes G. If r=0, N=1 and A subset G implies m=1, hence s=1 and G trivial. If r=1, m=N and A=G works for s=1 or m=s+1. In the remaining case r>=2, m>=2r. Translation of A preserves the required property. Moreover sums of k distinct members are injective for any k<=r: given two different k-subsets with equal sums, append the same r-k indices outside their union, possible because m>=r+k.

Write u(chi)=sum_{a in A}chi(a), and p_j=u(chi^j). For every nontrivial character chi, e_r of the m character values is zero, by Fourier transforming the uniform r-subset representation. Parseval gives sum_chi |u(chi)|^2=Nm.

For later use put H=2G and q=|G/H|. By pair-sum injectivity, two directed edges (a,b) with the same nonzero difference cannot have disjoint endpoints (otherwise a+d=c+b for four distinct endpoints). Such edges are in translation cycles, so the multiplicity of a nonzero difference h is at most two, except at order three where it is at most three. This includes both directions of an order-two edge. If n_x counts members in a coset of H, then sum_x n_x^2 <= m+2(|H|-1)+(|H[3]|-1). Orthogonality on G/H now gives
```
sum_{chi^2=1} |u(chi)|^2 <= q(m-3)+3N.
```
Here q*|H[3]|<=N. Consequently, if G is not elementary abelian of exponent two, the maximum R of |u| among characters of order >=3 satisfies R^2>=m-3.

## Exactly two summands

Newton's identity e_2=0 gives u(chi)^2=u(chi^2). Any nontrivial character having an odd-order component has |u|<=1: repeated squaring eventually enters a cycle of nontrivial odd-order characters, and the moduli are squared at each step. For nontrivial pure 2-power order, repeated squaring instead reaches the trivial character, so |u|^2<=m. If m>=4, N=m(m-1)/2 has an odd factor because the odd member of {m,m-1} is >=3. Let n2 be the largest power of two dividing N, also the number of characters of pure 2-power order, including the trivial one. Then n2<=N/3 and
```
Nm <= m^2+(n2-1)m+(N-n2)
   <= m^2-m+N+(m-1)N/3 = N(m+8)/3.
```
Thus m<=4. With m=4, N=6, the only group is C6 and A={0,1,2,4} has its six distinct pair sums equal to all residues. With r=1 and original s=2, m=3 and A=G=C3.

## Exactly three summands: unbounded exclusion

Newton's identity is
```
u^3-3u p_2+2p_3=0.
```
At order two it yields u=0 or u^2=3m-2, with u an integer of parity m. At order four write u=a+bi with integers a,b, p_2=c real, p_3=conjugate(u). Real and imaginary equations are
```
a(a^2-3b^2-3c+2)=0,
b(3a^2-b^2-3c-2)=0.
```
If both a,b nonzero, a^2+b^2=2. Otherwise |u|^2<=3 sqrt(3m-2)-2 (or zero). Hence an order-four character cannot attain R for m>=39, since m-3>max(2,3 sqrt(3m-2)-2).

For m>=6, N=binomial(m,3) is not a power of two: among m,m-1,m-2 there is an odd factor at least five, and the denominator 6 removes at most a factor three from its odd part. Thus the previous R bound applies. If m>=39, R>=6. A maximizing character has chi^2 of order at least three, and |p_3|<=m. Therefore R^3<=3R^2+2m<=5R^2+6, impossible at R>=6. Only m=6,...,38 remain.

## Exact finite exclusion

The independently runnable integer certificate [exact3-certificate-agent17.py](../sims/exact3-certificate-agent17.py) handles these 33 values. It enumerates primary invariant-factor types of all abelian groups of order N by partitions of prime exponents; trial division certifies the factorization. The order-two integer-root condition is necessary whenever N is even.

For cyclic quotients of orders 3 and 4, enumerate nonnegative count vectors n of sum m, with a maximal coordinate translated to residue 0. Triple counts by residue are computed by subset convolution on indexed projected elements: when a residue x occurs n_x times, choosing k of them contributes binomial(n_x,k) at k*x. The counts must be uniform. The exact squared moduli at primitive characters are respectively sum n_x^2 - n0*n1-n1*n2-n2*n0 and (n0-n2)^2+(n1-n3)^2. If no uniform vector exists, that character order cannot occur.

For other orders d, use ascending d, e=d/gcd(d,2), f=d/gcd(d,3). If U_j is an upper bound on the maximum modulus among order-j characters, the maximum x at order d satisfies x^3<=3x V+2W where V=x if e=d and U_e otherwise, W=x if f=d and U_f otherwise. This is a polynomial inequality x^3-Ax^2-Bx-C<=0 with nonnegative A,B,C. Its nonnegative upper root can be rounded upward using exact integer bisection on the grid 1/10000: dividing by x^2 for x>0 gives a monotone test. Orders with a forbidden power order are also forbidden. For a group with cyclic primary factors g_i, the number of characters of order dividing d is product gcd(g_i,d); subtract counts at proper divisors to count exact orders. Thus Parseval rejects each group whose sum of squared upper bounds, weighted by exact-order counts, is below Nm. This leaves m=6,7,8,10,12.

Repeat with sharper prime-order bounds: enumerate uniform quotient vectors for the remaining primes 5,7 and use |u|<=m-p min(n), since the common uniform count contributes zero at every nontrivial character. For (m,p)=(12,11) avoid a large enumeration as follows. In F11 truncated exponential series, the coefficients of the k-th moment in e_3 are C_k=binomial(m,2)-m*2^(k-1)+3^(k-1). Of k=1,...,9 only k=1 vanishes. Translation of the projection can make its first moment zero (m=1 mod11), and the moment recursion then forces all moments through 9 to vanish. Multiplicative Fourier inversion on F11* shows all ten nonzero counts equal modulo 11. Each count is less than 11 since binomial(11,3)>N/11. The common nonzero count cannot be zero (then every triple projects to zero), hence it is one, with count two at residue zero. So |u|=1. The certificate checks the modular coefficients and size inequality exactly.

The sharpened Parseval survivors are
- m=6: C2 x C2 x C5, C4 x C5;
- m=7: C5 x C7;
- m=8: C8 x C7.

For m=6, every order-two character has u=0 or +/-4, so the number of negative values among the six is always odd. Thus every nontrivial order-two character evaluates the total sum of A to -1. This is impossible when two independent such characters exist, because their product is also nontrivial order two and evaluates to +1. The remaining group is C20, where A={0,1,2,4,7,13} works (all twenty triple sums checked exactly).

For m=7 or 8, projection onto C_m is a transversal: the uniform quotient enumeration gives only (1,...,1). Write A as pairs (x,f_x) in C_m x C_q for q=5 or 7 respectively, translating so f_0=0. For every y, the sum of all C_q components of triples projecting to y must equal the same constant, since the triples biject the elements of the group. With D_(y,x) counting triples of distinct residues that contain x and sum to y, this says sum_x (D_(y,x)-D_(0,x)) f_x=0. The certificate computes the (m-1)-square matrix with x,y nonzero and shows full rank modulo q. Thus f_x=0 for all x, contradicting surjectivity. This finishes the exact-three classification.

Combining r=1,2,3 gives precisely the stated s=2 and s=3 groups. The certificate was executed locally with all assertions passing; no floating-point comparison is used.

## General finite cutoff for the rest of Question 12

For any r>=2 and m>=2r, the elementary abelian exponent-two case cannot occur: Sylvester's classical theorem says binomial(m,r) has a prime divisor >r for m>=2r (the product of r consecutive integers each >r has a prime divisor >r). Therefore the previous R^2>=m-3 bound applies.

For arbitrary r, e_r=0 at each nontrivial character, and the power-sum Newton recurrence has the same majorant as in [general bounds for at-most sums](perfect-restricted-general-bounds-agent17.md), without the even-index correction. At an order-two character the monic recurrence is P_(j+1)=u P_j-j(m-j+1)P_(j-1), so the Jacobi matrix yields |u|<=2 sqrt(rm). For R>=sqrt(m-3), the normalized second power sum is at most 2 sqrt(rm)/R^2 and higher power sums at most m/R^j. The same coefficient domination argument as in the cited proof (even easier without correction) yields a contradiction for m>=400r^4. Thus m<400r^4, reducing Question 12 to finite explicit parameters for each fixed s by r=min(s,m-s)<=s. This is a finite reduction, not a closed classification at arbitrary s.

**Status:** complete candidate classifications for s=2 and s=3, plus a general bound. The original arbitrary-s Question 12 is not yet resolved. Independent review and a full novelty audit are required.
