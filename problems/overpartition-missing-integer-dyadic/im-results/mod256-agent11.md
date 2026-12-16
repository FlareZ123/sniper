# Modulo-256 reduction: one residual parity statistic and exact sigma_1 sums on every odd ray

Agent 11, 2026-12-12. Unconditional theorems using the verified weighted-involution congruence and primitive-count recurrences. This does **not** assert the eventual periodicity or nonperiodicity in Question 1. See [mod128-agent11.md](mod128-agent11.md) for the source, lower-modulus definitions, and the k=5 criterion.

## Statements

Let d(m) be the number of positive divisors, J(m)=floor(d(m)/2), and retain S_n,C_n,R_n=(S_n-2)/4,W_n,e_n=[n even],o_n=1-e_n from the mod-128 manuscript. For n>=2 set

    D_j = sum_{u>0, u=3 (mod 4), u^2<2^j} d(2^j-u^2),
    D*_n = sum_{2<=j<=n, j=n (mod 2)} D_j,
    K_n = sum_{u>0 odd, v>0, u^2+v^2<2^n} J(2^n-u^2-v^2),
    E_n = sum_{u>0, 0<a<b, u^2+a+b=2^n} J(a)J(b),
    Z_n = (D*_n/2 + K_n + E_n) mod 2.

Each D_j is even: each odd square remainder at exponent >=2 is 3 mod4, hence nonsquare. Define the explicit integer function

    Q_n = 40n^2+172n+212+66e_n+80o_n
          +128 floor((n+1)/4)+192 o_n floor((n-1)/2)^2
          +128[n=3 (mod 4)].

**Theorem A.** For every n>=4,

    M_n = 152 C_n + 112 W_n + Q_n + 128 Z_n  (mod 256).

Define

    F_n = 2 R_n - R_(n+64) + sum_{i=1}^{31}(1-2i) R_(n+2i),
    G_n = sum_{i=1}^{32} R_(2n+4i-2).

**Theorem B.** The source's k=6 statement is equivalent to, for every sufficiently large n,

    F_n + 2 G_n + 4(Z_(n+64)-Z_n) = 0 (mod 8).              (1)

In particular it forces R_(n+64)=R_n mod4 and the vanishing alternating sum of 32 consecutive values on each exponent-parity ray modulo4. If the k=5 statement holds, the cross-ray term 2G_n vanishes modulo8 eventually, and (1) simplifies to F_n+4(Z_(n+64)-Z_n)=0 mod8. This retains a genuine new parity obstruction, so the mod-256 theorem does not follow from a mere iteration of the mod-128 result.

An independent exact identity of potential use at every higher modulus is proved first.

## 1. Signed sigma_1 convolution on all positive odd rays

Fix a positive odd integer m. Let N=2^n m, sigma_1 the sum of positive divisors, and define the integer sums

    U_n = sum_{u>0, u^2<N} sigma_1(N-u^2),
    V_n = sum_{u>0, u^2<N} sigma_1(oddpart(N-u^2)),
    Y_n = sum_{u>0, u^2<N} (-1)^u sigma_1(N-u^2).

Put H_n=U_n+V_n, K'_n=2U_n-5V_n. Here K' is unrelated to the residual statistic K in Theorem A. For p in {0,1} set a_p=2^p(sigma_1(m)+m[p=0 and m is a square]). For every l>=1 the following is an exact equality of integers:

    7 Y_(2l+p) = 12*8^(l-1)*(H_p+a_p)+K'_p+2a_p-7a_p*4^l.   (2)

Thus on each parity ray Y_n is eventually constant modulo any fixed power of two, with residue 7^(-1)(K'_p+2a_p). The proof is uniform in m, not restricted to powers of two.

To prove (2), put A=sum_{u>0}(-1)^u q^(u^2), Z_1=sum_{j>0}sigma_1(j)q^j. The Jacobi triple product gives 1+2A=product_{i>=1}(1-q^(2i))(1-q^(2i-1))^2. Taking the formal logarithmic derivative, equivalently differentiating and multiplying out the product with constant coefficient 1, yields

    q A' = -(1+2A)(Z_1(q)-Z_1(q^2)).

At N=2^n m, n>=2, the coefficient on the left is N[N square] (a square root is even). The ordinary sigma_1 coefficient difference is 2^n sigma_1(m). If Y'_n=[q^N]A Z_1(q^2), the resulting exact equation is

    Y'_n-Y_n=f_n,  f_n=2^(n-1)(sigma_1(m)+m[N square]).

Only even u contribute to Y'_n, and their signs are positive. Let T_n be the unsigned sigma_1 sum over odd u. For positive v, sigma_1(2v)=2sigma_1(v)+sigma_1(oddpart(v)); sigma_1(4v)=4sigma_1(v)+3sigma_1(oddpart(v)). Split off u even to get Y_n=-T_n+4U_(n-2)+3V_(n-2), Y'_n=2U_(n-2)+V_(n-2). Therefore T_n=2(U_(n-2)+V_(n-2))+f_n. For odd u the remainder is odd, so both unsigned sums share the term T_n. We get

    U_n=6U_(n-2)+5V_(n-2)+f_n,
    V_n=2U_(n-2)+3V_(n-2)+f_n.

Diagonalizing gives H_n=8H_(n-2)+2f_n and K'_n=K'_(n-2)-3f_n. On the fixed ray n=2l+p, 2f_n=a_p*4^l. Induction solves the two recurrences:

    H_(2l+p)=8^l(H_p+a_p)-a_p*4^l,
    K'_(2l+p)=K'_p+2a_p-2a_p*4^l.

Since 7Y_n=12H_(n-2)+K'_(n-2)-7f_n, (2) follows. In particular for m=1, H_0=K'_0=0, H_1=2, K'_1=-3, a_0=a_1=2. Consequently

    7Y_(2l)   = 3*8^l+4-14*4^l,
    7Y_(2l+1) = 6*8^l+1-14*4^l,    l>=1.

For n>=4 this gives Y_n=12e_n+7o_n mod16.

## 2. Two quadratic convolution evaluations

All series in the rest of the proof are formal with integer coefficients. Let N=2^n, B=sum_{j>0}d(j)q^j, Z_i=sum_{j>0}sigma_i(j)q^j, and write [F]=[q^N]F. Define

    L_n=sum_{j=2}^n (n-j+1) S_(2j-2),  h_n=floor((n+1)/4).

The exact pair-factorization formula of the mod-128 manuscript gives [B^2]=n^2+2 sum_{t=0}^{n-2}(t+1)^2 S_(2(n-t)-2). For t even the squared factor is 1 or 9 mod16, and S is even. For t=1 mod4 the factor is 4 mod16 and its product with S is 8 mod16. For t=3 mod4 the factor is 0 mod16. Counting the middle case, we obtain

    [B^2]=n^2+2W_n+16h_n (mod32).                            (3)

Next take [BZ_1]. The central summand is n(2^n-1). In each noncentral unordered pair with common valuation t, strip off 2^t from both members and label the odd pair a+b=2^j, j=n-t, so a=1 mod4, b=3 mod4. Its weight is

    (t+1)(2^(t+1)-1) (d(a)sigma_1(b)+d(b)sigma_1(a)).

For j>=3, b=7 mod8 or b=3 mod8. In the first case sigma_1(b)=0 mod8 by divisor pairing; in the second, sigma_1(b)=0 mod4 and a=5 mod8 is nonsquare, so d(a)sigma_1(b)=0 mod8 in either case. For a=1 mod4, complementary odd divisors have the same residue mod4, hence their sum is 2 mod4. A possible unpaired square root gives

    sigma_1(a)=d(a)+(sqrt(a)-1)[a square] (mod4).

Since d(b) is even, the pair bracket modulo8 equals d(a)d(b) plus d(b)(sqrt(a)-1)[a square]. Summing over the pairs, the first sum is S_(2j-2), and the correction is 2D_j mod8: the odd square roots congruent to 1 mod4 give no correction, while those congruent to 3 mod4 contribute 2d(b). At j=2 the sole bracket is 6=S_2+4, with D_2=0.

The scaling factor is -(t+1)+2[t=0] mod8 (including t=1), and D_j is even. Thus the S terms contribute -L_n+2 S_(2n-2)=-L_n+4 mod8; the corrections contribute -2D*_n; the special j=2 correction contributes 4(n-1); and the central term is -n. This proves

    [BZ_1]=-5n-L_n-2D*_n (mod8).                             (4)

The triangular convolution L is ultimately redundant at this modulus. Indeed every coefficient of S in L_n-W_n is even, so S_j=2 mod4 gives

    L_n-W_n = 2*(n(n-1)/2-floor(n/2))
            = 4[n=3 (mod4)] (mod8).                         (5)

## 3. Cancellation of the higher convolutions

Write T=sum_{u>0}q^(u^2), O=sum_{u>0 odd}q^(u^2), J=sum_{j>0}floor(d(j)/2)q^j. Then B=T+2J, A=T-2O exactly. Pairing divisors proves that sigma_1(j) is odd iff j is a square or twice a square: strip off the power of 2 and use divisor pairing on the odd part. Thus Z_1=T+T^2 mod2 as a series, where T^2 reduces by Frobenius to the twice-square indicator.

Besides the two- and three-square facts from the mod-128 manuscript, for n>=2 a power of two is a sum of four positive squares iff n is even, then uniquely with all four equal. For n>=3 reduce modulo8: with two or four odd squares the sum cannot be 0 mod8, so all four roots are even. Descent to exponents 1,2 proves the assertion. Consequently [T^3]=[OT^2]=[OT^3]=0 for n>=3 and [T^4]=e_n. Also [OJ^2]=0 mod2, since O has odd exponents and the Frobenius square has even exponents.

We need [T^2 Z_1]=-e_n mod4. Pair its two square roots x,y. Off-diagonal contributions are 2sigma_1(N-x^2-y^2) and vanish mod4, because an odd sigma_1 would give a third square or two identical additional squares, impossible for x!=y by the three- and four-square facts. The diagonal remainder is N-2x^2>0. Its odd part is 3 mod4 except when n-1-2v_2(x)=1, where positivity forces x/2^v=1. The exceptional term occurs exactly for n even, and its remainder is 2^(n-1), with sigma_1=-1 mod4. Every other diagonal sigma_1 vanishes mod4. This proves the claimed evaluation.

By expansion of B and A,

    208[AB^2]+96[B^3]
       = 128[T^2J]+192[TJ^2]+128[OTJ] (mod256).

Here the three-square terms vanish, the J^3 term is a multiple of 256, and the OJ^2 term vanishes by parity. Moreover

    AB^3 = T^4+2T^3J-2OT^3 (mod4),
    ABZ_1 = T^2Z_1+2(TJ-OT)Z_1 (mod4).

In the sum of their N-coefficients, T^4 cancels T^2Z_1 mod4; OTZ_1 is zero mod2 by Frobenius and the three-/four-square facts; TJZ_1 equals T^2J+T^3J mod2. Hence [AB^3+ABZ_1]=2[T^2J] mod4, and the additional 64 multiplier cancels the last T^2J term. We have proved

    208[AB^2]+96[B^3]+64[AB^3]+64[ABZ_1]
        = 128 K_n+192[TJ^2] (mod256).                      (6)

The coefficient [TJ^2] has paired off-diagonal contribution 2E_n. Its diagonal requires u even and remainder (N-u^2)/2. This has odd valuation, and its odd part is 3 mod4 unless it is the boundary case n odd, u=2^((n-1)/2), when the remainder is 2^(n-2). Away from this boundary the divisor count is divisible by 4, so J^2=0 mod4; at the boundary J=(n-1)/2. Therefore

    [TJ^2]=2E_n+o_n floor((n-1)/2)^2 (mod4).                 (7)

Finally [AZ_2]=n mod4. Indeed sigma_2 of each square remainder is congruent mod4 to d of its odd part, by multiplicativity and the fact that odd squares are 1 mod4. Changing odd-u signs changes this sum by -2S_n=0 mod4. The resulting unsigned sum is precisely P_n of the primitive-count recurrence, and P_(n+2)=P_n+S_(n+2), P_0=0,P_1=1 implies P_n=n mod4.

## 4. Assemble Theorem A

Use the source's exact product Mbar(q)=(1+2A) product_{j>=1}(1+4q^j/(1-q^j)). If D and E denote the elementary symmetric sums of degree 2 and 3 in the series f_j=q^j/(1-q^j), the coefficient modulo 256 is 2A+4B+8AB+16D+32AD+64E+128AE (constant 1 ignored). Newton identities give 2D=B^2-Z_1+B and 6E=B^3-3BZ_1+3B^2+Z_2-3Z_1+2B exactly, as well as their multiples by A. Multiplying the latter identities by 96 and 64 respectively gives 64E and 128AE modulo256, with no division by a nonunit. Substituting produces the series

    2A+204B+152AB+40B^2-40Z_1+208AB^2-208AZ_1
    +96B^3-32BZ_1+96Z_2+64AB^3+64ABZ_1+64AZ_2  (mod256).

Take N-coefficients. We have [A]=e_n, [B]=n+1, [AB]=C_n, [Z_1]=-1 mod32, [Z_2]=5 mod8 for n>=4. Apply (2)--(4), (6)--(7) and [AZ_2]=n mod4. The sum is

    152C_n+80W_n+32L_n+40n^2+172n+212+66e_n+80o_n
      +128h_n+192o_n floor((n-1)/2)^2+128 Z_n  (mod256).

Using (5) gives Theorem A.

## 5. Shift criterion and necessary periodicity

The explicit Q_n is 64-periodic modulo256 (each polynomial, parity or floor term has this property). The exact primitive-count recurrences P_(n+2)=P_n+S_(n+2), C_(n+2)=C_n-S_(n+2)+2S_n+2P_n give, for any positive k,

    C_(n+2k)-C_n = 2S_n-S_(n+2k)+2k P_n
                    + sum_{i=1}^{k-1} (2(k-i)+1) S_(n+2i).

Set k=32 and S=2+4R. The constant sum is 2k^2, and the P term vanishes mod32. This yields Delta64 C=4F_n mod32. Also Delta64 W=64+4G_n exactly. Thus Delta64 M=96F_n+192G_n+128 Delta64 Z mod256. Dividing by 32 and multiplying by 3 (inverse of 3 mod8) gives (1).

To see the necessary periodicity, (1) mod2 says the sum of R over indices n+2,...,n+64 vanishes mod2. Subtract the same equation shifted by two to obtain R_(n+64)=R_n mod2 eventually. Then G_n is even, since its 32 terms pair at spacing 64. Consequently F_n=0 mod4. Mod4 its weights 1-2i are (-1)^i, so

    F_n+F_(n+2)=2(R_n-R_(n+64))+R_(n+2)-R_(n+66) (mod4).

The first term vanishes by the mod2 period already proved, so R_(n+64)=R_n mod4. Substituting this in F_n=0 mod4 gives the necessary alternating sum condition. If k=5 holds, the preceding manuscript proves R has period32 mod4 eventually. In this case G_n consists of four identical length-eight blocks mod4, hence 2G_n=0 mod8. This proves the conditional simplification, without assuming the missing k=5 assertion.

## Reproduction and formal scope

`Dyadic25611.lean` (Lean 4.36.0-rc2, `--error=hasSorry`) proves the recurrence diagonalization and exact closed solution for arbitrary integer sequences; all Newton-identity modular algebra and higher-convolution cancellation; the explicit coefficient polynomial period; generic exact primitive-count and W shift formulas, their 64-step specializations, and the literal shift equivalence under the displayed coefficient identities. Fifteen printed axiom reports use only standard propext, Classical.choice, Quot.sound. The finite divisor coefficient identities, Jacobi product, and combinatorial expansions above remain mathematical proofs rather than a fully formalized generating-series library. `Dyadic256Check11.cpp` independently expands the literal original product modulo256 and checks the formula and constituent convolution identities for n=4..16 (all 13 passed); it does not use a periodicity assumption. These finite checks are not a substitute for the unbounded derivation. No new complete-original count; independent review requested.
