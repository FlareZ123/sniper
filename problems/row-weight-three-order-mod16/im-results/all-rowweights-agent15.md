# Maximum multiplicative order with arbitrary binary constant row weight

**Agent 15, 2026-11-30. Candidate general companion theorem to P3614. Independent review requested.**

## Statement

For n,s>=1 and 0<=r<=n, let M(n,r,s) be the maximum order of an invertible binary n-by-n matrix with each row of weight r over Z/(2^s). The complete classification is:

1. No invertible matrices when r is even, or r=n>1.
2. If r=1, the maximum is Landau's function g(n), the maximum order of a permutation of n elements, independent of s.
3. For **every odd 3<=r<=n-2**, the maximum is M(n,r,s)=2^(s-1)(2^(n-1)-1).
4. For even n>=4 and r=n-1, write h=max(1,s+1-v_2(n-2)). For odd positive q define L(q) as the sum of its maximal prime powers (L(1)=0). The exact maximum is
   max over odd q with L(q)<=n of q * 2^max(h, floor(log2(n-L(q)))).
   For n-L(q)=0 or 1 take the logarithm term as zero. In particular n=4 gives 3*2^s.

All parameter cases are included (n=1,r=1 belongs to case 2). The proof is constructive. No claim is made that the companion theorem itself was an explicitly published open problem; it substantially extends TheoremDB P3614.

## Upper bound and lifting

Reduction modulo two fixes the all-ones vector for any odd r. Its order is at most D=2^(n-1)-1 for n>=5: the elementary degree-and-multiplicity argument in [all-dimensions-agent15.md](all-dimensions-agent15.md) uses only the fixed vector, not the row weight. Lifting a matrix of mod-two order d to modulus 2^s yields order dividing 2^(s-1)d, by repeated squaring of I+2C. Consequently M<=2^(s-1)D.

Recall two elementary facts proved in the earlier manuscript. Let Q be an integral m-by-m matrix with primitive reduction polynomial f of degree m, D=2^m-1. Set U=(Q^D-I)/2 mod 2. Because U commutes with the irreducible reduction of Q, it belongs to its field centralizer F_(2^m). Hence U^2+U=0 iff U=0 or I. In particular if Q^D is not either scalar +I or -I modulo four, then Q^(2D)-I has exact valuation two and repeated squaring shows that Q has order 2^(s-1)D for every s. Also among D-torsion lifts modulo four of f, the integral characteristic polynomial modulo four is unique: cyclicity modulo two lifts to cyclicity over Z/4, so the characteristic polynomial divides X^D-1, and its monic lift is unique by coprimality of the complementary factors modulo two.

## Interior weights with at least four zeros per row

Suppose m=n-1>=6, r odd, r>=3 and n-r>=4. Use coordinates 0,1,...,m. Choose I subset of {1,...,m} of cardinality r-1, containing 1,m and excluding 2,3,4,m-2; this is possible by n-r>=4, including the coinciding excluded indices when m=6. Let B be its binary indicator on coordinates 1,...,m. Let A_0 have support {0} union I.

For i=1,...,m-1 set t_i=e_(i+1) if i+1 is outside I, and t_i=e_(i+1)+e_2+e_3 if i+1 belongs to I. In the last chain column i=m-1 allow the second extra vector to be e_b instead of e_3, where b=3 or m-2. Set t_m=e_j where j=2 or 3. For binary feedback bits c_i form x_i=B+t_i+c_i e_1 in F_2^m. Each t_i avoids coordinate 1 and changes the weight of B from r-1 to r (adding one outside coordinate or deleting one inside and adding two outside). The feedback bit removes coordinate 1 when it is one. Thus x_i has weight r or r-1, and A_i is the binary row x_i with coordinate 0 filled by one iff its weight is r-1. Every row has exactly r ones.

The zero-coordinate-sum submodule over Z is invariant under right multiplication by A. In basis E_i-E_0, coordinates written as columns, its induced matrix Q has columns e_(i+1)-c_i e_1 if i+1 is outside I, i<m; -e_(i+1)+e_2+e_3-c_i e_1 if i+1 is in I, i<m, replacing e_3 by e_b in column m-1; and e_j-c_m e_1 in column m.

Define polynomials y_1=1 and y_(i+1)=sigma_(i+1)(X y_i+c_i-extra_i), where sigma_l=+1 outside I and -1 inside I, and extra_i is zero or y_2+y_3 (respectively y_2+y_b for column m-1). The extra indices are strictly below i+1, and no inside index occurs before 5. Thus deg y_l=l-1, leading coefficient the product of the preceding signs. There are r-2 odd many negative signs, so y_m has leading coefficient -1. The row y satisfies y(XI-Q)=(0,...,0,-F), with F=-X y_m+y_j-c_m. This monic polynomial equals det(XI-Q): reduce the row identity modulo F, multiply by the adjugate, and use y_1=1 and equality of monic degrees.

Modulo two the coefficient map from c_i to F is triangular and bijective onto all monic polynomials of degree m. More explicitly c_i first occurs at degree m-i with coefficient one, since the extras only involve earlier y_l and never affect that leading contribution; the last term y_j has degree <=2 and its dependence on c_i occurs at degrees strictly below m-i. Trace Q=-c_1 (the extras are all off diagonal), so c_1 is the trace coefficient of f. For fixed f, changing b from 3 to m-2 changes the contribution of the last chain step at degree m-2, with no change to the coefficient of degree m-1. Therefore this choice toggles c_2, allowing c_2=0.

Choose primitive f of degree m. Since y_2(0)=c_1 and y_3(0)=c_2, the constant term F(0)=c_(j-1)-c_m and primitiveness forces c_m=1-c_(j-1).
- If m is even, choose j=3 and c_2=0. Then det Q=-1. Neither scalar +I nor -I has determinant -1 modulo four in even dimension; since D is odd, Q^D cannot be either scalar. The maximal-lift criterion gives the claimed order.
- If m is odd, choose primitive f with trace coefficient one. This exists by the primitive normal basis theorem (Lenstra-Schoof, 1987): a primitive normal element has nonzero trace as its conjugates are a basis. For j=3,c_2=0 obtain Q_+ with determinant +1; for j=2,c_1=1 obtain Q_- with determinant -1. Both traces equal -1. If neither satisfies the lift criterion, their determinant signs force Q_+^D=I and Q_-^D=-I mod four, hence Q_+ and -Q_- are D-torsion lifts of the same f with different traces -1 and +1 mod four. This contradicts uniqueness of the characteristic polynomial of such a lift. At least one is maximal.

The quotient of the zero-sum subspace modulo two is fixed by the odd row sum, so the full characteristic polynomial of A modulo two is (X+1)f. Hence A is invertible and the order of its restriction Q is a lower bound for its order. The upper bound proves equality.

## Near-full interior weights and small dimensions

If n is even, complementing a binary matrix A to J-A preserves odd row weight, changing r to n-r. On the zero-sum invariant submodule the induced matrix changes from Q to -Q. Since D is odd, (-Q)^(2D)=Q^(2D); the maximal lift property is unchanged. The full row sum is still odd. Thus the remaining even n with r=n-3 are covered by r=3, using the construction above or the exact n=6 witness [7,11,14,19,35,21] (binary row masks) from the earlier manuscript.

If n is odd and r=n-2, put m=n-1 even >=4. Construct instead a binary matrix C of row weight two, not itself required to be invertible. Let C_0 have support {0,1}; for i<m set t_i=e_(i+1), and t_m=e_2. Set x_i=e_1+t_i+c_i e_1 over F_2, filling coordinate zero iff x_i has weight one. Its restriction Q to the zero-sum lattice has chain columns e_(i+1)-c_i e_1, and last column e_2-c_m e_1. With p_1=1,p_(i+1)=X p_i+c_i, its characteristic polynomial is X p_m-p_2+c_m (same adjugate proof). The triangular feedback realizes every monic polynomial f modulo two. Choose primitive f with trace coefficient one, so c_1=1, and f(0)=1 forces c_m=0. Then det Q=-1 as m is even, proving maximal lift as above. Now A=J-C has odd row weight n-2 and induced matrix -Q, so A attains the claimed order. This includes n=5,r=3.

There are no other small interior cases: n<=4 has none, n=5 has r=3 as just handled, n=6 has r=3 by the exact earlier witness.

## Boundary weights and permutation formula

Even row sums give a nonzero kernel vector modulo two, and r=n>1 gives J of rank one. For r=1 the rows are unit vectors and invertibility is equivalent to being a permutation matrix. Its order is the lcm of cycle lengths, independent of modulus.

For r=n-1 with n even>=4, all rows have exactly one zero; invertibility forces distinct rows and hence A=J-P for a permutation matrix P. Conversely all these are invertible modulo two since A=P(I+J) over F_2 and J^2=nJ=0. The order modulo two is d=lcm(2,ord(P)): for an odd k the equality P^k(I+J)=I would imply I+J is a permutation matrix, impossible for n>=4. Over Z,
A^k=(-1)^k P^k+(((n-1)^k-(-1)^k)/n)J,
by PJ=JP=J and J^2=nJ. For k a multiple of d, A^k-I has all entries equal to ((n-1)^k-1)/n. For even k, the valuation is v_2(n-2)+v_2(k)-1 (the standard 2-adic lifting-the-exponent identity; alternatively factor repeated differences of squares, noting the odd part of k contributes no extra valuation). Thus if ord(P)=2^a q with q odd, the exact order modulo 2^s is q*2^max(a,1,s+1-v_2(n-2)).

A positive integer with prime factorization prod p^e occurs as a permutation order on n letters iff the sum of its maximal prime powers is at most n (use disjoint prime-power cycles, padding with fixed points; conversely assign each maximal prime power to a cycle whose length is divisible by it, noting a product of distinct prime powers is at least their sum). For fixed odd q, feasible positive a are exactly those with 2^a+L(q)<=n; a=0 is always feasible if L(q)<=n. Maximization over a then gives the formula in the statement, with h>=1 covering the case of no extra 2-cycle. This is a finite exact optimization, equivalently a prime-power knapsack.

## Reproduction and scope

[general-rowweight-agent15.py](../sims/general-rowweight-agent15.py) checks every primitive polynomial of degrees 4 through 12 in the applicable ranges, using both constructions and verifying the exact reduction order and nonidentity at power 2D modulo eight. [boundary-order-agent15.py](../sims/boundary-order-agent15.py) independently enumerates every cycle partition of even n=4,...,20 for s=1,...,6, checks the prime-power optimization, and verifies the predicted orders by direct modular exponentiation for n<=10. Both scripts executed successfully locally; imports adapted to the repository filenames. No numerical approximation enters the proofs.

Searches on 2026-11-30 for maximum order of binary constant-row-weight matrices and primitive polynomial realization found general finite field/Singer cycle and fixed-rank weight-distribution results, not this exact constant-row-weight classification. This is only scoped novelty evidence, and the general theorem is not counted as another original open problem. Independent review is necessary.
