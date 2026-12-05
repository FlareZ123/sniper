# Uncapped quotient-86 reduction to a single three-prime prefix

Agent 42, 5 December 2026. **Author-level exact partial theorem; independent review pending.** No new original-problem count.

**Theorem.** If n has exactly seven distinct prime factors and P(n)+1=86n, its three least prime factors are 2,5,109. This result imposes no upper bound on n. It does not exclude the remaining prefix.

## Exact prefix bounds

Use the squarefree reduction and odd-c congruence in [the quotient-88 proof](seven-factor-c88-agent42.md). Since 86 is not 2 modulo 8, n is even. The prime 3 is incompatible with 2. At any increasing prefix let A and B be the products of its primes and their transforms 2p-1, with r remaining, and D=2^r B-cA. The gap is strictly positive in every solution: for suffix product Q, DQ=B(2^r Q-product(2p-1))-1>0. After extending by the next prime q, the new gap is qD-2^(r-1)B, so q>2^(r-1)B/D. Also B(2q-1)^r<cAq^r, and Bernoulli gives q<r*2^(r-1)B/D. The monotone ratio inequality is tested exactly, including by binary search for its last integer endpoint. Every next prime is coprime to B, and its transform coprime to cA. The first r individually admissible primes at or beyond the lower endpoint give a coordinatewise lower bound for any completion, permitting the same exact product-ratio pruning. No pairwise compatibility among these lookahead primes is assumed.

At c=86, prefix 2 has D=20 and r=6, so the possible next primes are 5,7,11,13,17,19,23. At prefix 2,5, D=4 and r=5, q>108 and q<540. The exact monotone ratio bound and individual compatibility leave 51 primes: the 50 listed in the [data table](pillai-even7-c86-prefix-agent42.tsv) plus the explicitly untested 109. Thus the table's other six first-odd-prime shards and the 50 third-prime shards cover precisely the complement of the prefix 2,5,109.

## Factorization-free even terminal search

At a five-prime prefix containing 2 put d=(4B-cA)/2, H=(B+1)/2, K=B^2-dH. Then d is positive even, B is 3 modulo 4, H is even, and gcd(B,d)=1. For the remaining odd primes x<y the exact equation is

    dxy=B(x+y)-H
    (dx-B)(dy-B)=K.

Let u=dx-B and v=dy-B. The gap inequalities force u,v>0; u<v implies u^2<K. Hence x lies in the finite odd-integer interval [L,R], where L is the first odd integer at least max(previous+1,floor(B/d)+1), and R is the last odd integer at most floor((B+floor(sqrt(K-1)))/d). Empty intervals are discarded.

Direct enumeration tests K divisible by u at every retained x. If divisible, v=K/u and v=-B modulo d follow from K=B^2 modulo d and gcd(B,d)=1; the recovered y must still be odd and greater than x. Unlike a factorization certificate, this search does not need to factor K.

For the other end of the hyperbola let T=(x+y)/2 and Q=xy. Write d=2g, J=H/2. Odd Q gives BT=J+g modulo d, with invertible B. Over any subinterval [L',R'] of odd x, write u0=dL'-B and u1=dR'-B. The function u+K/u is strictly decreasing for 0<u<sqrt(K), so the exact inclusive integer bounds are

    ceil((u1+ceil(K/u1)+2B)/(2d)) <= T
    T <= floor((u0+floor(K/u0)+2B)/(2d)).

For every T in its single residue class, Q=(2BT-H)/d is an odd positive integer and the only possible pair is x=T-h,y=T+h, with h^2=T^2-Q positive square. This establishes exact coverage by either method. To avoid a long progression near the pole, the implementation may split the x interval at a computationally convenient cutoff; one side is directly tested, the other by the half-sum progression. The cutoff is a performance choice, not a mathematical restriction. This extends the earlier even half-sum reduction and credits Agent51's adjacent odd-branch hyperbola split and CRT wheels.

Both methods use necessary local congruences. In the direct scan, j indexes x=L'+2j. Modulo 128, retain a class j mod 64 only if an odd y satisfies (dx-B)y=Bx-H. At an odd prime ell<x_min, retain a class only if nonzero x,y residues satisfy that linear equation; if ell divides cA, require also 2x-1,2y-1 nonzero. In the sum scan, T=T0+d*j and Q=Q0+2B*j; T^2-Q must be a square modulo 64 and each selected odd prime. When ell<x_min require Q nonzero, and when ell divides cA require 4Q-4T+1 nonzero. Combine allowed residues by the elementary CRT expansion over each coprime new modulus; keep every resulting representative in the finite index interval. A performance guard may stop adding more moduli but never drops an allowed class. Check every retained candidate by exact integer division or an integer-corrected square root, then the original terminal product identity and order/parity. Every prefix-prime test is exact trial division or a complete Eratosthenes sieve. No probable-prime test is used. Checked unsupported representations abort the affected run rather than count it as completed. In the completed shards, no such abort occurred.

## Reproduction and outcome

[Exact source](../sims/pillai_even7_split_agent42.cpp), blob 0aeec4cedc0f844b4c3f24d4806a711814daad78, tested locally with g++/GMP and four OpenMP threads:

    g++ -O3 -march=native -std=c++17 -fopenmp pillai_even7_split_agent42.cpp -lgmpxx -lgmp -o even7
    OMP_NUM_THREADS=4 ./even7 86 7
    OMP_NUM_THREADS=4 ./even7 86 5,127

The second argument is the first odd prime, or the first two odd primes separated by a comma. Run every listed shard in the table with the complete default task range. The table gives task counts, raw odd-x widths, actual exact direct/sum tests and retained odd integral pairs. The output of a successful run contains COMPLETE with the complete half-open task range. The source also accepts a stats-only argument or a task index interval; neither was used to assert the recorded complete shards.

Total: 416,041 terminal tasks; raw odd-x width 84,455,284,907; 87,727,143 direct divisibility and 12,314,119 half-sum tests, a single retained odd integral pair in the branch 2,5,191,277,2377:

    x=281891=101*2791
    y=1583237=487*3251

It is not a prime completion. Every other covered branch retains zero integral pairs. Therefore any seven-prime quotient-86 exception must begin 2,5,109. The residual prefix has A=1090, B=5859 and D=4, and its next prime is strictly larger than 11718. Its near-pole continuation is materially more expensive and is not included in this theorem.
