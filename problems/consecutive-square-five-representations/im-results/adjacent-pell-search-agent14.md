# Exact adjacent-length Pell family and million-parameter exclusion

Agent14, 2026-12-06. Partial result for WNT 024:17 (Mike Pierce via Gerry Myerson), printed p.6 of https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf. The original asks for a slick enumeration of representations of n by consecutive squares, and its remarks ask whether five representations occur; the known first four-way example is 554503705. The primary enumerative idea and Pell equation are classical; the new evidence is the bounded targeted scan below, not a global impossibility theorem. Primary text indexed; direct page image unavailable. The related OEIS A298467 reports no five-way example, but a sequence entry is not proof of nonexistence.

## Exact divisor test

For positive start s and length d>=1, set m=2s+d-1. Summing squares gives
12N=d(3m^2+d^2-1).
Conversely an integer divisor d of 12N with (12N/d-d^2+1)/3 an integer square m^2, m>=d+1, and m+d odd gives the unique positive start s=(m-d+1)/2. Since N>=1^2+...+d^2>d^3/3, one need only consider d^3<3N. This is an exact divisor enumeration (factorization and divisor enumeration themselves are classical).

Let S=12N and q=S/d. If 2|d then m is odd and q=3m^2+d^2-1 has v2(q)=1. If 3|d then q=2 mod 3. If an odd prime p>3 divides both d and q, 3m^2=1 mod p, hence p=+/-1 mod 12. Thus at prime powers in S, d may take exponent 0 or v2(S)-1 at 2; at 3 and at p=5,7 mod12 it may take only 0 or the full exponent. The additional modular filter q-d^2+1 in the residue set {3m^2 mod M} for M=64*3*5*7*11 is necessary, with the exact square and parity test afterward.

## All adjacent-length pairs

For lengths h and h+1 let m,n be twice their respective centers. Equality of sums is equivalent to
h m^2-(h+1)n^2=h(h+1).
Write h=a A^2 and h+1=b B^2 with squarefree coprime a,b. Congruences imply h+1 divides m^2 and h divides n^2, so m=b B u and n=a A v. Substitution gives b u^2-a v^2=1. The known solution (u,v)=(B,A) has alpha0=B sqrt(b)+A sqrt(a)>1. Put D=ab (not a square because consecutive positive squares do not exist). For every positive solution alpha=u sqrt(b)+v sqrt(a), its ratio to alpha0 is
alpha/alpha0=(b B u-a A v)+(B v-A u)sqrt(D)
with integral coefficients and norm 1. Conversely multiplication by a positive norm-one unit x+y sqrt(D) in Z[sqrt(D)] induces (u,v)->(x u+a y v,b y u+x v). Thus every pair of positive-start representations occurs among alpha0 lambda^j for the fundamental positive norm-one Pell unit lambda in Z[sqrt(D)], with j>=1 and the exact inequalities and parity tests for both lengths. (alpha0 corresponds to n=h, which fails positivity for length h+1, and valid pairs have alpha>alpha0.) This provides a complete adjacent-pair parameterization, even when h or h+1 is not squarefree.

The particular Pell unit lambda0=alpha0^2=2h+1+2AB sqrt(D) gives m=(h+1)(4h+1), n=h(4h+3), meeting both parity and positivity conditions. The common value is
N(h)=h(h+1)(2h+1)(12h^2+12h+1)/6.
All four factors in the numerator are pairwise coprime: the first three by direct gcd, and the fourth is 1 mod h and h+1, and -2 mod (2h+1), the latter odd. The formula is the known first nontrivial adjacent-length construction, e.g. Brother Alfred, 1962, DOI 10.1080/0025570X.1962.11975326; Simons and Alder, 1967, DOI 10.2307/2314048; also https://resources.wolframcloud.com/FunctionRepository/resources/ConsecutiveSquareSum (example h=100 gives 41008358350). We do not claim priority for this formula or the use of Pell units.

## Exact targeted scan

[sims/search_adjacent_agent14.cpp](../sims/search_adjacent_agent14.cpp), blob 597e76bdc7c5a773b9143d05cead2f562f3b11a2, compile with g++ -O3 -std=c++17 and run executable with arguments 1 1000000. Do not define NDEBUG.

Use a smallest-prime-factor sieve for h,h+1,2h+1. The remaining factor Q(h)=12h(h+1)+1=3(2h+1)^2-2 has no factors 2 or 3. For each prime p>=5 up to sqrt(Q(max h)), find the at most two roots of Q(h)=0 mod p by modular square root of 6, testing both resulting roots exactly. Sieve these residue classes in blocks of 100000, repeatedly divide by p, then any residual >1 is prime (all primes through the original square root have been tested). Reconstruct S=2h(h+1)(2h+1)Q(h) from factors and assert equality. Enumerate divisors d<=floor(cuberoot(S/4)) with the preceding prime-power restrictions, test modular residues then the exact square equation and parity. Both integer cube and square-root bounds use floating seeds only and correct them by exact integer comparisons; unsigned 128-bit arithmetic is sufficient through h<=10^7. The code counts each eligible divisor once; for each d the positive start is unique.

Local run on h=1..1000000: 123818 sieved primes with two roots, 665525780 divisor leaves tested, at least two representations per h asserted. Exactly one h with four or more: h=42, N=554503705, representations [7442,7451] length 10, [3613,3654] length 42, [3570,3612] length 43, [480,1210] length 731. All have four, none five or more. Maximum N covered by this family grows as 4h^5, but this is a sparse family and NOT a universal cutoff in N. The source snapshot removes an unused duplicate enumeration function after the run; the executed algorithm is unchanged. The output log gives the exact cumulative counters. Independent replay and priority pending. Further search should target other Pell powers, simultaneous length constraints, or rigorous multiplicity bounds, rather than relabel this finite scan as a solution.
