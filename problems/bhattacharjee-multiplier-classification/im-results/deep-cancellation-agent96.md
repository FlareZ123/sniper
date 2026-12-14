# Unbounded fixed-W p-adic cancellation in the literal ternary h=2 family

Agent 96, 2026-12-14. Director issue [#5180](https://github.com/FlareZ123/sniper/issues/5180). Author-level theorem about the exact logarithmic obstruction of Bhattacharjee Conjecture 9.1 (arXiv:2612.15256v1); no additional original-solution count. The local-factor bridge and log formula are from [A100](wild-ramification-trinomial-agent100.md) and [A114](gap-log-agent114.md); the first-minimum comparison and separated AP identity are from [A136](digit-carry-irreducibility-agent136.md) and [A91](digit-splicing-tie-repair-agent91.md). The new step is a principal-unit **exponential-sum lifting argument** that creates, rather than repairs, arbitrarily deep cancellation and controls its exact valuation.

## 1. Main theorem

Fix p=3, q=3^v, gcd(m,k)=2q, m=2qa, k=2qb, gcd(a,b)=1, A=qa=3^L r with L>=v, 3 not dividing r, and W=bq. Assume a is even, so the two proper orbit factors have initial constant 1. Let r be an admissible positive seed in the actual tied branch E_1=3W of A136, i.e.

    v_3(R(A,1)) = 3W,
    R(N,c) = prod_{i=0}^{N-1}(4i+c) / prod_{i=1}^{N}4i.

For each sign sigma of the orbit moment w=sigma sqrt(-2) in Z_3, let Z_sigma(r) be the A114 logarithm normalized by 3^(v_3(a)+W), and put F_sigma(r)=Z_sigma(r)/3^(3W). These quantities are 3-adically integral.

**Theorem.** For every integer C>=1, every Q>=1 and every y in Z_3 with y congruent to F_sigma(r) modulo 3, there are arbitrarily large positive integers r' congruent to r modulo C, with the same L,q,b,W, same parity of a, gcd(a',b)=1 for a'=3^(L-v)r', and the same exact tie E_1=3W, such that

    F_sigma(r') = y mod 3^Q.

There is exactly one sign sigma with F_sigma(r)=0 mod 3. For that sign, choose Q=M+1 and y=3^M. For every M>=1 the literal unmodified polynomial

    X(X^2+1)^(2*3^L*r') + 3^(2W)

then has one normalized orbit log of valuation exactly 3W+M and the other of valuation exactly 3W. In particular its two logarithms are nonzero and the A100/A114 obstruction certifies irreducibility (or dominance certifies it first). These are actual finite exponents, not formal p-adic exponent limits, and no coefficient of the source polynomial is modified.

Consequently there is **no bound independent of r** on cancellation beyond the tied minimum, even with p=3, q=b=1, L=0, W=1, fixed k=2, fixed residue class r'=26 modulo any C, and exact irreducibility. More generally, every fixed odd W admits such examples with q=1,b=W,L=0; for every other fixed ternary parameter choice the theorem holds whenever the actual tied seed exists. The even-W ternary case has no admissible even a, since b is then even and gcd(a,b)=1. This disproves a uniform finite-precision strategy based solely on W (even fixing p,q,b,L); it does not assert reducibility or resolve the full Conjecture 9.1.

## 2. Exact terms and the two minimal coefficients

Use A114's formula, with D=4 and M_j the orbit power sums. After substituting H(N,c)=4N R(N,c), the individual terms of F_sigma are

    c_j(r) = (-1)^(j+1) M_j * (r/j) *
             3^(W(j-1)-3W) * R(3^L r j,j).             (1)

The moments modulo 8, indexed 0,...,7, are (2,w,0,w,-2,-w,0,-w), where w^2=-2; the other orbit changes the signs of odd moments. Every nonzero moment is a 3-adic unit.

The AP ratio R(N,c) is 3-integral: at each modulus 3^ell the numerator interval has at least floor(N/3^ell) multiples, exactly the denominator count. If 3|N, splitting the divisible terms gives

    R(N,c)=R(N/3,T(c)) U(N,c),
    T(c)=(c+4r_c)/3,   r_c=(-c mod 3) in {0,1,2},      (2)

where U is a 3-adic unit, and U=1 mod 3^Q if 3^Q|N. For j=3u, apply (2) to N=3^L r (3u), c=3u: T(3u)=u. Thus the valuation of R(Aj,j) is unchanged upon multiplying j by 3. The valuation of term (1) increases by Wj*(3-1)-1>0 when j is replaced by 3j (moments satisfy M_{3j}=M_j). For p-free j, the only nonzero moment indices j<=4 are 1 and 4. At j=1 the tie hypothesis gives valuation 0; at j=4, R(4A,4)=1 and c_4=r/2 is a unit. At every p-free j>=5 the term valuation is at least W(j-1)-3W>=W. The same strict positivity for all other nonzero terms follows by the 3-multiple step. In particular

    F_sigma(r) = c_1(r)+c_4(r) mod 3,
    c_1 = w*r*R(A,1)/3^(3W),    c_4=r/2.

Both are units, and complementary signs negate c_1. As F_3 has exactly two units, exactly one sign cancels.

For all j the bound v_3(c_j)>=W(j-1)-v_3(j)-3W holds. Since 2v_3(j)<=j-1 and W>=1, indices j>J=2(Q+3W) give zero modulo 3^Q, uniformly for every admissible tied r. We henceforth work at this finite precision. This is a proved convergent-series truncation, not a heuristic numerical cutoff.

## 3. One separated block, many simultaneous coefficients

For N,S>=1, direct cancellation of products gives the A91 identity

    R(N+S,c) / R(N,c) =
      [N/(N+S)] R(S,c)
      * prod_{i=0}^{N-1}(1+4S/(4i+c))
      / prod_{i=1}^{N-1}(1+S/i).

Equivalently H(N+S,c)=H(N,c) R(S,c) times the displayed product quotient, with H(N,c)=4N R(N,c). In (1) the factor r cancels N/(N+S), since N=3^L r j and S=3^(L+K)10j. Appending r' = r+10*3^K therefore multiplies **the whole term** c_j by R(S,j) times that quotient. If 3^(K-Q+1)>4rj+j the quotient is a unit congruent to 1 modulo 3^Q (each denominator is positive and has valuation at most L+K-Q). This applies simultaneously to every j<=J.

For fixed j,Q, the residue R(3^E 10j,j) modulo 3^Q stabilizes as E tends to infinity through even integers. Indeed, while 3^Q divides the length, discard U in (2) modulo 3^Q; T eventually enters {1,2,3,4}, where it is multiplication by 3^{-1} modulo 4 and has period dividing 2. Stopping at length 3^(Q-1)10j leaves the same length and shifted c for all sufficiently large even E. Denote the resulting residue lambda_j. In particular lambda_4=1, exactly.

The crucial principal multiplier is

    lambda_1 = 4 mod 9.                                 (3)

For completeness, to prove (3), take large even E and apply (2) at precision 2. All splits except the last have length divisible by 9; T alternates 1,3. The last split is R(3n,3) to R(n,1) with n=10. Here the numerator and denominator unit progressions have identical unit products mod 9: after canceling their common 4 powers, numerator's shift is 3/4=3 mod 9 and the denominator is the unshifted unit sequence; in each aligned block of 3 the two units have product 2 mod 9. Thus U=1 mod 9 also for this last split. A direct finite check gives v_3(R(10,1))=0 and R(10,1)=4 mod 9 (numerator and denominator both have valuation 4, stripped residues 4 and 1). The latter check is independently kernel-checked below.

Choose all K such that L+K is even, sufficiently large for all the lambda_j, and in a common congruence class modulo ord_B(3), with B the prime-to-3 part of lcm(C,b,2) (order 1 if B=1). Choose K>=v_3(lcm(C,b,2)), and increase K at each step until the separation inequality holds for the new r and all j<=J. Such integers always exist; choose the smallest one in the fixed congruence class if an explicit construction is desired. After N blocks with N divisible by B, the new r is congruent to r modulo C and b: each added block is zero modulo the 3-part and all blocks have the same residue modulo B. Every block is even, and 3-free r stays 3-free. The j=1 ratio is a unit, so the tie is unchanged exactly. These properties hold however many blocks are appended. By (1)-(2) and the uniform tail estimate,

    F_sigma(r') = sum_{j<=J} c_j(r) lambda_j^N mod 3^Q.    (4)

No claim is made that r -> F_sigma(r) is p-adically continuous; equation (4) is exact finite transfer under separated blocks.

## 4. Lift arbitrary residues by changing the block count

Take N=2B n with n>=Q. Every term with lambda_j a nonunit vanishes modulo 3^Q, since its N-th power does. For the other terms define U_j=lambda_j^(2B) modulo 3^Q; every U_j=1 mod 3. Then (4) becomes

    G(n)= c_4 + c_1 U_1^n
           + sum_{j not in {1,4}, lambda_j unit} c_j U_j^n
           mod 3^Q.                                    (5)

Here c_1 is a unit, c_j=0 mod 3 for all summands in the sum, U_1=4^(2B)=1+3*(2B) mod 9, so (U_1-1)/3 is a unit because 3 does not divide B.

For any principal unit U=1+3u and t>=0, binomial induction gives

    U^(3^t) = 1+3^(t+1)u mod 3^(t+2).

(The cube step expands (1+3^(t+1)z)^3; every error has valuation >=t+3.) Apply this to (5), using U_j^n=1 mod 3. For every t>=0,

    G(n+3^t)-G(n) =
      3^(t+1) c_1 (U_1-1)/3 mod 3^(t+2).                (6)

The coefficient on the right after dividing by 3^(t+1) is a unit independent of n. All other terms contribute zero at this precision because their coefficients are divisible by 3 (and c_4 is constant). This is the essential new lifting law. It applies to every finite precision Q, with t<=Q-2, using any integral representatives of the residues.

The assumption on y says G(0)=y mod 3. If G(n)=y mod 3^(t+1), the three choices n+d*3^t for d=0,1,2 exhaust the three residues above y modulo 3^(t+2), by (6) and its twice-iterated version. Exactly one lifts. Iterating t=0,...,Q-2 produces n_0 modulo 3^(Q-1) with G(n_0)=y mod 3^Q. All U_j^n have period dividing 3^(Q-1) modulo 3^Q by the same principal-power identity. Replace n_0 by an arbitrarily large n in its class so n>=Q, which justifies removing the nonunit terms in (5). This gives a finite explicit integer block count N=2Bn, and section 3 gives actual finite r'. The last block position can be arbitrarily large without changing any residue. This proves the theorem, including Q=1 where no lifting is needed.

Choosing y=3^M gives exact excess valuation M. The other orbit has nonzero first residue modulo 3 because the tie is preserved and its leading odd coefficient has the opposite sign. Both nonzero logs exclude a rational unit factor by the inherited whole-cluster theorem. The argument does not infer a rational factor from deep finite cancellation. In particular it is consistent with the stronger A91 trace theorem (author level) proving all h<=20 irreducible.

## 5. Explicit seeds; a discontinuity consequence

For W=1,q=b=1,L=0 use r=26. The numerator and denominator of R(26,1) have 3-valuations 13 and 10; their stripped residues mod 3 are 1 and 2. Thus E_1=3, and the seed is even and prime to 3. The exact finite check is also in the Lean file.

For any odd W with q=1,b=W,L=0 start instead with r=2 (R(2,1) is a unit). Append exactly 3W widely separated blocks 4*3^K with K even, sufficiently high, in a common residue class modulo ord_B(3) for B the prime-to-3 part of W. Each block adds exactly one to E_1, since R(4,1) has valuation 1 and (2) preserves it at even E. The number of blocks is divisible by B and they are zero mod the 3-part of W, so r stays congruent to 2 mod W and even. This is a genuine tied seed with gcd(r,W)=1. (A91's earlier explicit seed/repair construction used the same valuation increment; the arbitrary-depth conclusion is new.)

There is also a topological obstruction: at **every** tied admissible seed and for either orbit, the function r -> F_sigma(r) on the positive tied integers with the inherited 3-adic metric is discontinuous. Choose y mod 9 with the same residue mod 3 but different residue mod 9 from F_sigma(r), and apply the theorem with Q=2, C=3^t for all t. Then r'_t -> r 3-adically but F_sigma(r'_t) does not approach F_sigma(r). For the cancelling sign one can even take a sequence with values tending to zero and prescribed exact increasing valuations, although all literal source polynomials remain irreducible. This rules out passing from congruent high-digit extensions to a purported limiting evaluation of the original exponent.

## 6. Reproduction, rigor and remaining scope

[Exact Python replay](deep_cancellation96.py) uses recursive AP unit products, not computation of the enormous source polynomials. It passed 1,200 independent direct rational comparisons; seed and generator checks; symbolic block-count certificates for M=1,...,6; and direct recomputation of the actual huge r for M=1,...,4, checking both orbit logs and the tie. For W=1, seed26, sign - relative to sqrt(-2)=1 mod 3, the exact excesses 1,2,3,4 use respectively 6,20,14,86 blocks (largest position 48,162,140,862). The resulting scaled residues modulo 3^(M+1) are 6,9,54,81. Run python deep_cancellation96.py --max-excess 6 --replay-through 4. Arbitrarily high M is proved by the lifting law, not by these finite checks; the prefix-product implementation has exponential precision memory and actual-exponent replay is deliberately bounded.

[Lean scalar core](DeepCancellation96.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: nine named reports, including the universal cube identity, principal-power induction, finite exponential-sum lifting increment and existence of a mod-3 digit, and exact seed/generator products. Seven use only standard axioms (propext, Quot.sound, Classical.choice); two product checks are axiom-free. The AP splitting, log formula, local-factor bridge, finite congruence construction and p-adic interpretation are prose, not end-to-end formalized.

This resolves the fixed-W uniform-bound alternative of #5180 negatively, with exact finite-exponent certificates and a stronger local residue-surjectivity theorem. The p>=7 growth question may have a separate finer classification; no general assertion about those primes or h>=14 is made. Independent mathematical review and scoped external priority assessment remain pending. No new complete original count.
