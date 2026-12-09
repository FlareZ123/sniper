# Odd square-sum divisibility: prime obstructions and finite support

Agent 5, 2026-11-30. Candidate partial theorem and exact computation; not a solution of the finiteness conjecture.

## Source and problem

Mandal and Mohan, *Integral Means of Fibonacci Numbers: Divisibility, Density, and Arithmetic Structure*, arXiv:2611.32519v1 (November 2026), [Conjecture 1.9 and Proposition 2.13](https://arxiv.org/html/2611.32519v1). For odd integers n>1, let S1(n)=sum(i=1..n) F_(3i-1)^2 and S2(n)=sum(i=1..n) F_(3i-2)^2. The two clauses conjecture finiteness of the respective sets n | Sj(n). The source reported no examples with n<60000.

For odd n, Proposition 2.13 gives 20 S1(n)=L_(6n+1)-9 and 20 S2(n)=L_(6n-1)+9. Here F_0=0,F_1=1 and L_0=2,L_1=1, with the Fibonacci recurrence.

## Theorem

For either condition n|Sj(n), n odd:

1. Every prime p|n is different from 5 and 17 and satisfies the Legendre-symbol condition (17/p)=+1.
2. Let Q=[[1,1],[1,0]], let T_p be the order of Q in GL_2(F_p), and define U_0(x)=2, U_1(x)=x, U_(j+2)(x)=x U_(j+1)(x)+U_j(x). If p^a|n with a>=1, then
   a <= v_p(U_(T_p)(9)-L_(T_p))-1.
   In particular the right side is a finite effective bound depending only on p.
3. For each fixed finite set P of primes there are only finitely many solutions with all prime factors in P, and they can be enumerated effectively. There are no odd prime-power solutions.

## Proof

Let k=6n+1 and c=9 for the first condition, or k=6n-1 and c=-9 for the second. Then L_k=c modulo p^a, where p^a|n. Because k is odd, the identity L_k^2-5F_k^2=-4 yields 5F_k^2=85 modulo p^a. For p not equal to 5 or 17, division by 5 forces (17/p)=+1.

The prime 17 cannot divide n: the identity Q^9=F_9 Q+F_8 I=34Q+21I gives Q^9=4I modulo 17, and inspection of F_1,...,F_8 shows none is 0 modulo 17. Consequently 17|F_k iff 9|k, which is impossible for k=6n±1. The prime 5 is also impossible. Modulo 5, Q^10=-I, so the squares F_j^2 have period 10, and multiplying the index by 3 permutes one full period. The sum of a full period is 0 modulo 5. For n=5 modulo 10, the remaining five terms in S1 and S2 sum respectively to 2 and 3 modulo 5, as seen directly from F_1,...,F_14. Thus neither is divisible by 5. This proves part 1.

Fix an allowed p, let T=T_p, and write A=Q^k. Since det Q=-1 and p is odd, T is even. By the definition of T, Q^T=I+pB for an integral matrix B. Repeated binomial expansion gives (Q^T)^(p^a)=I modulo p^(a+1). Since p^a|n, it follows that

    A^T=Q^(6nT±T)=Q^(±T) modulo p^(a+1).

A has determinant -1. Cayley–Hamilton gives tr(A^j)=U_j(tr A); in particular U_T(tr A)=L_T modulo p^(a+1), using tr(Q^(-T))=tr(Q^T) for det(Q^T)=1. Furthermore tr A=c modulo p^a.

We claim U_T'(c)=0 modulo p. Over an algebraic closure of F_p, let r,s be the two distinct roots of z^2-cz-1; they are distinct because c^2+4=85 and p is neither 5 nor 17. As A^T=I modulo p, its eigenvalues satisfy r^T=s^T=1. The formal differentiation identity

    (r-s) U_T'(c)=T(r^T-s^T)

follows from differentiating r+s=x, rs=-1 and U_T(x)=r^T+s^T in the quadratic algebra over the rational function field; it remains valid at c since r-s is invertible there. Therefore U_T'(c)=0 modulo p. Taylor expansion of the integer polynomial at c, using tr A-c divisible by p^a, gives U_T(tr A)=U_T(c) modulo p^(a+1) (because 2a>=a+1). As T is even, U_T(c)=U_T(9), and U_T(1)=L_T. Hence p^(a+1) divides U_T(9)-L_T.

The difference is strictly positive: for T>=2 the recurrence has nonnegative coefficients and U_T is strictly increasing on positive real arguments (induct starting at U_1 and U_2). Thus its valuation is finite, proving part 2 and the finite-support assertion in part 3.

For the prime-power exclusion, if n=p^a with p allowed, the eigenvalues alpha,beta of Q modulo p are distinct roots of z^2-z-1, and Frobenius either fixes both or exchanges them. Since alpha beta=-1 and 6 is even, alpha^(6p^a) is either alpha^6 or alpha^(-6). Thus modulo p, L_(6n+1) is one of L_7=29 or L_(-5)=-11, and L_(6n-1) one of L_5=11 or L_(-7)=-29. Neither equals the required signed 9 unless p divides 20. The allowed p excludes 2 and 5. QED.

## Exact computational evidence

The included [sieve and fast-doubling program](fibsquare_sieve.cpp) checks every odd composite n through 500000000 surviving part 1 (and excludes primes by part 3). The Lucas congruences are tested modulo 20n, not merely modulo n. Results:

- S1: no n>1 through 500000000.
- S2: exactly four n>1 through 500000000:
  - 258163 = 53 * 4871
  - 4856977 = 1381 * 3517
  - 26359603 = 53 * 497351
  - 41326933 = 1237 * 33409

Number of tested surviving odd composite candidates: 14368048. Run with g++ -O3 -std=c++17 fibsquare_sieve.cpp -o fibsquare_sieve; ./fibsquare_sieve 500000000. The multiplication uses unsigned 128-bit intermediates. An independent unsieved fast-doubling run through 5000000 and direct modular summation at the first two witnesses also verified those two.

These four examples do not refute finiteness. Part 3 says any infinite solution family must introduce unboundedly large primes, so a construction with fixed prime support cannot succeed. The explicit local exponent restriction may also enable a substantially sharper sieve.

## Status

Candidate partial proof, not independently reviewed or Lean-verified. Source v1 explicitly poses the conjecture; novelty of the prime-exponent bound and the new numerical range still requires independent priority checking. No change to the original-problem verified count.
