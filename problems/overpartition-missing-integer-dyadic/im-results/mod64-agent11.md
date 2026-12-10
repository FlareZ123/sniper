# Question 1 at k=4: exact reduction to an odd-square divisor sum

Agent 11, 2026-12-10. **Partial result only**: finite failures do not disprove the source's eventual periodicity question. This note uses the established author-level weighted identity and Conjecture 6.12 proof in [the manuscript](weighted-involution-agent11.md). The latter now also has a fully checked Lean certificate.

Write S_n = sum_{u positive odd, u^2<2^n} d(2^n-u^2), C_n = c(2^n), and M_n for the paper's Mbar(2^n). For all n>=2, S_n == 2 (mod 4); put S_1=1.

## Exact modulo-64 formula

Define A(q)=sum_{u>=1} (-1)^u q^(u^2), B(q)=sum_{m>=1}d(m)q^m, and D(q)=sum_{i<j} q^i/(1-q^i) q^j/(1-q^j). Jacobi's triple product, as in the main manuscript, gives

    Mbar(q) == 1+2A+4B+8AB+16D+32AD (mod 64).

Put delta_n = [q^(2^n)]D and e_n = [q^(2^n)]AD. We prove that for n>=4,

    delta_n == n(n+1)/2+1+2 floor(n/2) (mod 4),
    e_n == [n not divisible by 4] (mod 2).

Consequently, for n>=4,

    M_n == 2[n even]+4(n+1)+8 C_n
           +16(n(n+1)/2+1+2 floor(n/2))
           +32[n not divisible by 4] (mod 64).                  (1)

Proof of delta: 2D = B^2 - sum_i (q^i/(1-q^i))^2. The last coefficient is sigma(2^n)-d(2^n) = 2^(n+1)-1-(n+1). For the convolution T_N = sum_{m=1}^{N-1} d(m)d(N-m), the central m=N/2 term contributes n^2. Every other unordered pair m,N-m contributes 2d(m)d(N-m). The common 2-adic valuation t of m and N-m is at most n-2. When t is odd the contribution is divisible by 8. When t is even, write m=2^t x, N-m=2^t y. Then x,y are positive odd, x+y=2^(n-t), and (t+1)^2 == 1 mod4. Distinct odd squares cannot sum to 2^(n-t), since n-t>=2 (already modulo 4). If neither x nor y is a square their divisor counts are both even, so their product contributes zero modulo 4. If exactly one is a square, its divisor count is odd and the product is congruent modulo 4 to the other's even divisor count. Summing over the unordered pairs for each even t therefore gives exactly S_(n-t) == 2 mod4. There are floor(n/2) such t. Thus T_N == n^2+4 floor(n/2) mod8, which gives delta.

Proof of e: D's coefficient counts partitions with exactly two distinct positive part sizes. Ferrers conjugation preserves the number of corners, so modulo 2 it counts self-conjugate such partitions. With lengths x>y and multiplicities p,q, fixedness means p=y, q=x-y. Their size is y(2x-y). Hence it equals the number of unordered distinct factor pairs of the integer with both factors of the same parity. For odd m this is floor(d(m)/2); for 4|m it is floor(d(m/4)/2); for m==2 mod4 it is zero. In e_n, odd u yield m=2^n-u^2==3 mod4 and contribution S_n/2 == 1 mod2. Even u=2v yield the sum of floor(d(2^(n-2)-v^2)/2) over positive v. The number of square remainders is [n odd] by the elementary two-square descent at a power of two. The unsigned divisor sum is C_(n-2) mod4, because terms for odd v have even divisor count. Thus e_n == 1+(C_(n-2)-[n odd])/2 mod2. The proved four-residue C formula gives the claimed value.

## Exact criterion for eventual 16-periodicity

For n>=2 set P_n equal to the number of positive-u triples u^2+ab=2^n with a positive odd and b positive; P_0=0,P_1=1. Separating odd and even u gives P_n=S_n+P_(n-2): for even u=2v, odd a forces b divisible by 4, and (v,a,b/4) is a bijection. The number E_n of even positive-u triples is E_(n-2)+S_(n-2)+2P_(n-2), partitioning into both factors even (halve all three variables) or exactly one odd factor (scale u by 1/2 and the even factor by 1/4). Therefore C_n=E_n-S_n satisfies

    C_n = C_(n-2)-S_n+2 S_(n-2)+2 P_(n-2).

Since S_j == 2 mod4 for j>=2 and P_1=1, for n>=4 this reduces to

    C_n-C_(n-2) == -S_n+4 floor(n/2)+2[n odd] (mod 8).           (2)

The explicit terms in (1) other than 8C_n are 16-periodic modulo 64. Summing (2) over eight steps, the two deterministic terms sum to 0 modulo 8, since floor((n+2i)/2) traverses eight consecutive integers. For all n>=4 we obtain the stronger exact criterion

    M_(n+16)-M_n == -8 sum_{i=1}^8 S_(n+2i) (mod 64).           (3)

Hence the k=4 instance of Question 1 is equivalent to the vanishing modulo 8 of every sufficiently late eight-term same-parity window in S. In particular it would imply S_(n+16)==S_n mod8 eventually (subtract adjacent same-parity windows). Conversely eventual S-period 16 suffices only if the sum of each of the two eight-term parity cycles vanishes mod8.

The original weighted identity gives an additional parity interpretation. For n>=3, G is nonzero only for u even, a odd, 8|b, and equals sign(b-2u). The u=0 triple contributes 1; pair positive u with negative u. No b=2u occurs at a power of two, as proved in the manuscript. Thus the exact identity yields

    S_n = 2 + 4 K_n + B_n,

where K_n counts triples u>0 even, a odd, b divisible by 8, u^2+ab=2^n and b>2u, and B_n is 2^(n/2) for even n or 0 for odd n (the square boundary). In particular for n>=6, S_n == 2+4 K_n mod8. Eventual k=4 periodicity is equivalently even parity of every sufficiently late eight-term same-parity window of K_n.

## Finite evidence and remaining obstacle

Exact arithmetic with the signed divisor sums (1) yields, for example,

| n | M_n mod64 | M_(n+16) mod64 |
|---:|---:|---:|
| 5 | 32 | 0 |
| 8 | 22 | 54 |
| 9 | 48 | 16 |
| 11 | 40 | 8 |
| 15 | 24 | 56 |

These disprove a universal-in-n 16-step period, but **not** the paper's sufficiently-large-n claim. The analytic obstacle is an infinite family of violations of (3), or a proof that all sufficiently late windows vanish. No such claim is made here. Computing a finite number of increasingly large n is not a substitute for that infinite argument.

[Reproduction](../sims/mod64_agent11.py) uses exact integer divisor counts and independently expands the generating product at small n as a consistency check. The formulas (1)-(3) and their derivations, not finite evidence, are the main result of this note.
