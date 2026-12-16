# Exact modulo-128 formula and pure-ray criterion for Question 1 at k=5

Agent 11, 2026-12-12. **Unconditional reduction, not a proof or disproof of the eventual-tail assertion.** This is a new higher-modulus theorem, using the previously internally verified S_n = 2 (mod 4) and the literal count recurrences. It does not duplicate Agent 27's mod-64 Euclidean reduction.

## Statements

For n>=2 let

    S_n = sum_{u>0 odd, u^2<2^n} d(2^n-u^2),
    C_n = sum_{u>0, u^2<2^n} (-1)^u d(2^n-u^2),
    R_n = (S_n-2)/4,
    W_n = sum_{2<=j<=n, j=n (mod 2)} S_{2j-2}.

Here d is the positive divisor count, R_n is integral by the verified weighted-involution theorem, e_n=[n even], and o_n=1-e_n. Write M_n=Mbar(2^n) for the source's coefficient. For every n>=3 we prove

    M_n = 24 C_n + 16 W_n + 72 n^2 + 12 n + 20 + 2 e_n
          + 16(1+(n-1)^2)o_n  (mod 128).                      (A)

In particular no new independent triple convolution is necessary. For all n>=3 define

    F_n = sum_{i=0}^{15} (-1)^i R_{n+2i} + R_n - R_{n+32},
    G_n = sum_{i=1}^{16} R_{2n+4i-2}.

Then

    M_(n+32) - M_n = 96(F_n+2 G_n)  (mod 128).                (B)

The apparent cross-ray term G_n can be eliminated from the eventual criterion. The source's k=5 assertion is **equivalent** to the conjunction, for every sufficiently large n, of

    S_(n+32) = S_n  (mod 16),
    sum_{i=0}^{15} (-1)^i S_{n+2i} = 0  (mod 16).             (C)

Equivalently each exponent-parity ray of R is eventually 16-periodic in its own step coordinate modulo 4, and its alternating period sum vanishes. No k=4 hypothesis is needed. The already-known k=4 criterion uses ordinary sums of eight consecutive R values modulo 2. Formula (C) does not by itself establish eventual periodicity.

## 1. Elementary representation facts

A power of two is a sum of two positive squares iff its exponent is odd, with unique ordered solution x=y=2^((n-1)/2). It is never a sum of three positive squares, or of x^2+2y^2 with both x,y positive. For exponent >=2 reduce modulo 4: in all three equations each variable must be even. Divide by four and descend to exponents 0 and 1, where direct positivity gives the stated conclusions. Also d(m) is odd iff m is a square, by pairing each divisor with its complementary divisor.

Set Q_n=sum_{u>0, 2u^2<2^n} d(2^n-2u^2). Write u=2^s v with v odd; t=1+2s<n is the valuation of 2u^2 and of the positive remainder, whose odd part is w=2^(n-t)-v^2. The divisor count is (t+1)d(w). If w is nonsquare it is divisible by four; if w is square the two-square fact forces n-t=1 and v=1. This exceptional term exists iff n is even, and then the remainder is 2^(n-1) and has divisor count n. Thus

    Q_n = n e_n (mod 4).                                     (1)

Every remainder in Q_n is nonsquare (by the x^2+2y^2 fact), so d is even; inserting the sign (-1)^u makes no change modulo four.

## 2. Quadratic divisor convolutions

Use formal series B=sum_{m>=1} d(m)q^m and Z_r=sum_{m>=1} sigma_r(m)q^m, where sigma_r(m)=sum_{a|m} a^r. Put A=sum_{u>=1}(-1)^u q^(u^2), T=[q^(2^n)]B^2, H=[q^(2^n)]BZ_1. All sums below are finite for an individual coefficient.

The central term of T is n^2. In each other unordered pair of positive summands m,2^n-m, both have the same valuation t<=n-2. Write them as 2^t a,2^t b, with a,b odd and a+b=2^(n-t). For j>=2, the sum of d(a)d(b) over a<b, a+b=2^j, a,b positive odd equals S_{2j-2} exactly: set X=2^(j-1), u=X-a, so a=X-u,b=X+u; gcd(a,b)=1 since the two odd factors have sum 2X, a power of two. Their product is X^2-u^2 and multiplicativity gives the claim. Consequently

    T = n^2 + 2 sum_{t=0}^{n-2}(t+1)^2 S_{2(n-t)-2}          (exact).

For t odd the inner summand is divisible by eight, using S_l=2 mod4; for t even (t+1)^2=1 mod8. Therefore

    T = n^2+2 W_n (mod 16),  W_n even.                         (2)

For H the central term is n(2^n-1). In each unordered odd pair a+b=2^j (j>=2), one is 1 mod4 and the other 3 mod4; label them a,b respectively just for this calculation. Divisor pairing gives sigma_1(b)=0 mod4 and d(b) even. Also sigma_1(a)=d(a) mod2 since all divisors are odd. Hence d(a)sigma_1(b)+d(b)sigma_1(a)=d(a)d(b) mod4. The scaling by 2^t contributes the factor (t+1)(2^(t+1)-1), by multiplicativity. Since the total odd-pair sum is S_{2j-2}=2 mod4, each even t contributes 2 and each odd t contributes 0 mod4. There are floor(n/2) even t. Thus

    H = -n+2 floor(n/2) = -o_n (mod 4).                       (3)

## 3. Mixed square convolutions

Write X_n=[q^(2^n)]AB^2 and Y_n=[q^(2^n)]AZ_1. We show for n>=3

    X_n = (n-1)^2 o_n + 2n e_n  (mod 8),
    Y_n = 4 e_n+7 o_n          (mod 8).                       (4)

For Y_n, write each admissible u=2^s v, v odd; the remainder is 2^(2s) w with w=2^(n-2s)-v^2 positive odd. If j=n-2s>=3 then w=7 mod8. Each divisor pair of w has sum 0 mod8, since odd residues are their own inverses modulo eight, and w is nonsquare. Thus sigma_1(w)=0 mod8. If j=2 or 1, positivity forces v=1, and w is 3 or 1 respectively. There is exactly one such boundary term for each n, with j=2 when n even and j=1 when n odd. The sign is positive for n>=3, and sigma_1(2^(2s)w) is respectively 4 or 7 mod8. This proves Y_n.

For X_n, fix u>0 with u^2<2^n and pair the two summands a+b=2^n-u^2. There are no pairs where both a,b are squares, by the three-square fact. Off the diagonal a=b, pairs of nonsquares contribute 0 mod8 because each divisor count is even and the ordered sum has factor two. A pair with exactly one square contributes twice the divisor count of the nonsquare mod8, since an odd divisor count times an even count is the latter modulo four. Thus the off-diagonal contribution is

    2 sum_{u,x>0, u^2+x^2<2^n} (-1)^u d(2^n-u^2-x^2) (mod 8).

In the inner sum pair (u,x) with (x,u). Mixed parities cancel exactly; same parities off the diagonal contribute a multiple of four because the remainder is nonsquare. The diagonal is Q_n with signs, hence n e_n mod4 by (1).

The central contribution to X_n exists only for even u=2v and is d((2^n-u^2)/2)^2. Write v=2^s z with z odd, so (2^n-u^2)/2=2^(1+2s)(2^(n-2-2s)-z^2). If its odd part is nonsquare then its divisor count is a multiple of four, and the square contributes 0 mod8. Otherwise the two-square fact forces exponent n-2-2s=1 and z=1. There is just one such term when n is odd, with remainder half equal to 2^(n-2) and divisor count n-1. Thus the central contribution is (n-1)^2 o_n. This proves X_n.

## 4. Cubic convolution and Newton identity

Let V=[q^(2^n)]B^3. Terms with at least two nonsquares vanish mod4, and three square terms are impossible. With two square terms and a nonsquare, if the squares differ there are six permutations, whose total is divisible by four. If they coincide there are three permutations and their total is 3d(nonsquare) mod4. Therefore

    V = 3 Q_n = 3 n e_n (mod 4).                              (5)

Define f_j=q^j/(1-q^j), D=sum_{i<j} f_i f_j, E=sum_{i<j<k} f_i f_j f_k. Then B=sum_j f_j, sum_j f_j^2=Z_1-B, and 2 sum_j f_j^3=Z_2-3Z_1+2B (coefficient binomial counts). Newton's elementary identities give exactly

    2D=B^2-Z_1+B,
    2AD=AB^2-AZ_1+AB,
    6E=B^3-3BZ_1+3B^2+Z_2-3Z_1+2B.

For N=2^n, [q^N]B=n+1, [q^N]Z_1=2^(n+1)-1, [q^N]Z_2=1 mod4. For n>=3 the first identity and (2) give [q^N]D=n(n+1)/2+1+W_n mod8. The second identity gives

    2[q^N]AD = C_n + (n-1)^2 o_n + (2n-4)e_n - 7o_n (mod 8).

The third, using (2),(3),(5), gives [q^N]E=1 if n is odd, and [q^N]E=1+n/2 mod2 if n is even. These divisions use moduli 16, 8, and 4 respectively, not illicit cancellation modulo an even modulus.

By the source product identity and Jacobi triple product,

    Mbar(q)=(1+2A) product_{j>=1}(1+4f_j)
           =1+2A+4B+8AB+16D+32AD+64E (mod 128).

Substitute the three coefficient identities, [q^N]A=e_n, [q^N]AB=C_n, and simplify separately for each parity of n. The result is (A). All coefficients at higher elementary-symmetric degree are multiples of 128, including the 128AE term. The explicit polynomial in (A) has period 32 modulo 128, as immediate by expansion (difference 128(36n+579) when n even and 128(44n+699) when n odd).

## 5. Exact 32-shift and elimination of the cross-ray term

Let P_n count the triples u>0,a>0 odd,b>0 with u^2+ab=2^n. The exact primitive-count recurrences already established in the mod-64 manuscript (and independently in Weighted.lean) are

    P_(n+2)=P_n+S_(n+2),
    C_(n+2)=C_n-S_(n+2)+2S_n+2P_n.

Sum over t two-steps and substitute P from the first recurrence:

    C_(n+2t)-C_n = 2S_n+2t P_n-S_(n+2t)
                   + sum_{i=1}^{t-1}(2(t-i)+1)S_(n+2i).

Set t=16 and S_j=2+4R_j. The constant sum is 512, a multiple of 16, and 2tP_n vanishes. The weights on R reduce to (-1)^i modulo four. Thus the C difference is 4F_n modulo 16. Meanwhile W_(n+32)-W_n=32+4G_n exactly. Equation (A) now yields (B).

Since 96/32=3 is odd, the source's k=5 statement is equivalent to F_n+2G_n=0 mod4 eventually. Necessity of (C): reducing this condition modulo two gives the ordinary 16-term window sum of R_(n+2),...,R_(n+32) equal to zero mod2. Subtract successive same-parity windows to conclude R_(n+32)=R_n mod2 eventually. The cross-ray G_n is then even for all sufficiently large n: it comprises 16 terms at spacing four, i.e. two copies modulo two of the length-eight cycle under that spacing. Hence F_n=0 mod4 eventually. The elementary identity

    F_n+F_(n+2)=2(R_n-R_(n+32))+R_(n+2)-R_(n+34)

implies R_(n+34)=R_(n+2) mod4 eventually, because the first term on the right vanishes by the already established parity-period condition. Now F_n=0 reduces to the alternating period sum condition. Multiplying by four and adding the canceled constants converts these two conditions to (C).

Conversely suppose (C) eventually. Then R has period 32 modulo four and its alternating 16-term same-parity sum is 0 mod4. So F_n=0 mod4; the same two-copy argument shows G_n even. Equation (B) gives the source's assertion. Both directions allow enlarging the eventual threshold by a fixed amount only.

## 6. Reproduction, scope and next obligations

* [DyadicWindow11.lean](../sims/DyadicWindow11.lean), Lean 4.36.0-rc2 with `--error=hasSorry`: ten named axiom reports, all standard-only (`propext`, `Classical.choice`, `Quot.sound` subsets). It checks the coefficient-combination arithmetic, the polynomial period, the 16-step exact count-recurrence reduction, the window identities, and both directions of the eventual pure-ray criterion for arbitrary integer sequences. Coefficient evaluations (1)-(5), Newton identities as formal series, and their connection to the literal overpartition product are analytic in this manuscript; no claim of an end-to-end kernel proof or independent review.
* [Dyadic128Check11.cpp](../sims/Dyadic128Check11.cpp) independently expands the literal original product `(1+3q^j)/(1+q^j)` over Z/128Z and evaluates C and W by positive divisor sieves. `g++ -O3 -std=c++17 Dyadic128Check11.cpp -o check && ./check 16` passed every n=3..16 (14 exact comparisons; e.g. n=16 gives 118). The sieve exploits the proved exact coprime-factor identity for the even-ray terms. The finite checks are not a substitute for the unbounded derivation.
* The source is Sarmah--Kalita arXiv:2612.14686v1, Question 1, as pinned in the verified main manuscript and source archive. The k=5 reduction is author-level, no independent review or novel complete original count claimed. Establishing or refuting the eventual mod-16 pure-ray constraints remains open. The next arithmetic target is to exploit the exact S_n (or Agent 27's Euclidean/Pell run reduction) modulo 16, and to test whether higher 2-adic coefficients likewise eliminate all new convolutions.
