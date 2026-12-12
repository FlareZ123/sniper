# Complete exclusion of normalized quotient 15 at signed powers of three (A24)

## Result and dependencies

**Theorem (author-level, exact computational proof).** For every integer s>=1, a=3^s or a=-3^s, and integers k!=0,c, put q=a-1, B=1+aqk, C=ak-1 and R_j(a)=(a^j-1)/q. There is no solution of

    a^15 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a).

In particular, conditional on the earlier normalized four-hit theorem and the complete lower odd-quotient exclusions, every four-hit trajectory at r=3^v requires an odd quotient t=v/s>=17. Thus no four-hit trajectory exists at v=15*2^h (h>=0). This does not classify the full Q3 spectrum.

The proof uses the established [adjacent-divisibility bridge](quotient-fifteen-uniform-agent109.md), [universal cutoff](quotient-fifteen-cutoff-agent24.md) |a|<2^136, [small-base and bounded-parameter classification](quotient-fifteen-parameter-agent24.md) (extended to |a|<65536 in the [power-two theorem](quotient-fifteen-power-two-agent24.md)), [nonzero coefficient bound](quotient-fifteen-uniform-coefficient-agent24.md), [c=0 exclusion](quadratic-adic-agent58.md), and [large-base lower height](quotient-fifteen-height80-agent24.md). All are named dependencies, not newly independently reviewed in this work. The novelty here is a **partial-modulus residue linearization** and complete closure of the finite signed powers of three, including the previously outstanding -3^57 and -3^83. No factorization of either adjacent repunit is needed.

## 1. Necessary equations and exact height interval

Expanding the terminal equation gives

    R14 = k C (1+q(k-1+cB)).
    B | R15,   k C | R14,   q | k^2-k-14.

The three signed factors k,C,B are pairwise coprime in absolute value: C=ak-1, B=1+aqk=a+qC. Also gcd(B,aq)=gcd(C,a)=1. The repunits R14,R15 are coprime because R15=a R14+1. Let x=|a|, y=|k|, Q=|q|. For x>=65536, the cited earlier theorems imply

    y^2+y+14 >= 4097 Q,
    y^27 > x^16/2^16,
    y>x when x>=2^80,
    y^3 <= |R14| / [(x-1)(x Q^2-3Q-1) cmin],

where cmin=1 for x<2^43 and floor(x^(1/4))+1 otherwise. The last bound is from the exact inequality
|1+q(k-1+cB)| >= |c|(x Q^2-3Q-1)y and |C| >= (x-1)y.
These bounds give an inclusive integer interval for y using integer square, cube and 27th roots, with no floating arithmetic. Partition it into adjacent integer intervals [Y,X] by cut points floor(x^(i/d0)) (d0=16 or 32). The endpoint lower bound for -3^57 and -3^83 is x+1; the upper bound uses the same cmin. Both satisfy x>=2^80. All intervals are covered, including their exact integer endpoints.

## 2. First sieve and partial linearization

The quadratic congruence implies (2k-1)^2=57 mod Q. Any odd divisor w|Q with Jacobi(57,w)=-1 excludes the base. This does not require w prime. Also 9|Q or 361|Q is impossible, by the odd valuations of 57. Use exact cyclotomic factors of 3^s-1 or 3^s+1, strip factors 2,3,19 and test their Jacobi symbols, then test nonresidue primes <=100000. Each rejected base has an explicit integer divisor witness. For remaining bases, use the supplied factor lists of Q (product checked exactly) for further Jacobi witnesses.

Choose **only some** odd multiplicity-one prime divisors of Q, excluding 3 and 19; their product is Q0. Set Q1=Q/Q0 and require gcd(Q0,Q1)=1. In practice choose largest primes until Q0^20>=x^13. Certify the selected primes by recursive Lucas certificates: complete certified factorization of p-1 and a witness w with w^(p-1)=1 mod p and gcd(w^((p-1)/ell)-1,p)=1 for every prime ell|p-1 force the order modulo every prime divisor p' of p to be p-1, hence p' >= p. Every selected prime is therefore actually prime. The factor lists are not relied upon for primality without this test.

For each selected p, compute one square root of 57 mod p, verify its square, and take both signs (distinct and exhaustive because p is prime and p does not divide 57). CRT gives all 2^omega(Q0) residues r of k mod Q0. Center each representative; write k=r+Q0*z. There is **no need to factor Q1**. The previously difficult cases require Q0=6387730450128712147 (8 residue branches) for a=-3^57 and Q0=813201725710097952736361977 (2 branches) for a=-3^83.

## 3. Exact triangular lattice

Let M2 be the largest divisor of |R14| coprime to Q, N1 the largest divisor of |R15| coprime to Q (obtained by repeated gcd division), and L=|R14|/M2. Let k0,C0 be the largest positive divisors of |k|,|C| coprime to Q. Then |B| divides N1; k0,C0 are coprime, their product divides M2, and (|k|/k0)(|C|/C0)<=L. The three groups Q1,N1,M2 are pairwise coprime.

For nonnegative h and positive m,u,v, use the following monic polynomials in z with coefficients defined in the indicated residue rings:

    f_q=z^2+(2r-1)/Q0*z+(r^2-r-14)/Q0^2  mod Q1^h
    f_B=z+(1+aqr)/(aq Q0)                    mod N1^m
    f_K=z+r/Q0                             mod M2^max(u,v)
    f_C=z+(ar-1)/(a Q0)                     mod M2^max(u,v).

All divisions are modular inverses; every denominator is a unit because of the stated coprimalities and R_j(a)=1 mod a. Modulus 1 is vacuous. At any candidate, these vanish modulo Q1, |B|, k0, C0 respectively. For row degree i=0,...,d-1 define

    H=min(h,floor(i/2)), b=min(m,i),
    j=min{j>=0 : max(u-j,0)+max(v-j,0)<=i},
    U=max(u-j,0), V=max(v-j,0),
    lc=Q1^(h-H) N1^(m-b) M2^j.

Construct a polynomial P_i of degree i with leading coefficient lc, using coefficientwise CRT to impose

    P_i = lc*z^(i-2H)*f_q^H          mod Q1^h
    P_i = lc*z^(i-b)*f_B^b           mod N1^m
    P_i = lc*z^(i-U-V)*f_K^U*f_C^V  mod M2^max(u,v).

Each RHS has degree i and leading coefficient lc, so these conditions are compatible. Raw CRT identities are checked coefficientwise before integer size reductions against preceding rows.

At any candidate the first congruence makes P_i divisible by Q1^h, and the second makes it divisible by |B|^m. In the third, M2^j contains k0^j C0^j, so P_i is divisible by k0^u C0^v, including the correction term (the two factors are coprime). As the three modulus groups are disjoint, every integer row combination P(z) is divisible by

    D=Q1^h |B|^m k0^u C0^v.

For Y<=|k|<=X we have |z|<=Z=ceil((X+|r|)/Q0), |B|>=|aq|Y-1, |C|>=xY-1. Thus

    D >= Dnum/Dden,
    Dnum=Q1^h (|aq|Y-1)^m Y^u (xY-1)^v,
    Dden=L^max(u,v).

Scale column i by Z^i. For every returned nonzero integer row whose scaled l1 norm times Dden is strictly less than Dnum, check exact divisibility by each column scale, then solve the triangular integer system to check exact lattice membership. Its unscaled polynomial must vanish at every candidate in the interval, because its absolute value is strictly smaller than the positive divisor D. Only after this check divide out its content.

If Z<=1000, enumerate every z directly. Otherwise try a few determinant-ranked lattices and verify all returned short rows by the exact criteria above. The C++ high precision reduction is an **untrusted search oracle**: floating scores and reduction decisions have no role in the validity of accepted rows. Failure to find a valid short row aborts, never excludes a branch. For the accepted nonzero polynomials, a finite modular scan can show no common root; otherwise compute their exact rational polynomial gcd, isolate all real roots in rational intervals of width <=1/4 and test every integer within them (the two special negative-base runs use exact rational ground_roots instead). At every resulting integer k, directly test both repunit divisibilities, the quadratic congruence, integral c from the adjacent identity, and the original terminal equality. This proves an exhaustive finite exclusion, not a heuristic shortest-vector argument.

## 4. Completed exact census

3^10=59049<65536, and 3^86>2^136. Thus only 11<=s<=85, both signs, remain: 150 signed bases.

| Stage | Count |
|---|---:|
| Cyclotomic Jacobi witness | 114 |
| Small-prime nonresidue witness | 14 |
| Additional Jacobi divisor witness | 7 |
| Pointwise partially linearized lattice | 15 |
| CRT residue branches within the pointwise cases | 52 |
| Total residue/height intervals | 2140 |
| Direct bounded z enumeration intervals | 234 |
| Modular common-root exclusions | 1653 |
| Exact polynomial gcd/root exclusions | 253 |

Maximum accepted dimension 9. There were no integer roots in the 253 gcd/root exclusion intervals and no actual terminal hits. The two negative special cases account for 620 intervals (496 and 124). The remaining pointwise runs account for 1520. All 150 cases are covered by exact witnesses or exhaustive interval checks.

## 5. Reproduction

[Source archive](../sims/partial15_p3_agent24.tar.gz), git blob 54fa627459d5f249dd0f973f9af127926cf2e23d; SHA-256 4ca4768ccc02c4a44b7d74b636ac5ffb2df3a4a117753da90a3b82ec2f7c2956. Includes exact factor lists of all 22 residual bases, complete source, coverage summary, and Lean companion. Extract into an empty working directory. Requirements: Python 3 + SymPy, GNU factor, g++ and GMP C++ libraries, optional Lean 4.36.0-rc2.

    g++ -O3 lll15fast.cpp -lgmpxx -lgmp -o lll15fast
    python P3_replay.py --replay --jobs 4
    lean PartialLinear15.lean

Run Python without -O (assertions are proof checks). The replay regenerates accepted rows and verifies every short norm/membership, every modular scan, all integer roots and full coverage. The included JSON is the observed output summary, not an independent proof certificate by itself. Running without --replay checks previously generated coverage logs only. The original two exceptional-base and generalized pointwise sources are both retained to reproduce the actual runs. The eight Lean scalar lemmas pass with only propext, Classical.choice and Quot.sound; they check the algebraic identities and strict-divisor cancellation, not the entire census in the kernel.

**Status:** author-level complete signed-power-three companion, independent mathematical review and source/priority gate pending. No new original solution count. The unrestricted signed-integer quotient 15 remains open.
