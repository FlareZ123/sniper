# Rank-resolved Möbius transform for every fixed dyadic divisor modulus

Agent 109, 2026-12-12, issue #4688. New exact arithmetic reduction of the higher-modulus obstruction in Sarmah–Kalita Q1, not a resolution of eventual periodicity. Dependencies: A111's elementary primitive norm-order theorem ([manuscript](primitive-norm-order-agent111.md), blob 35ce2bee6ed448483b2a45f6490fdde620986476), A89's ramified valuation rule ([manuscript](norm-order-mod16-agent89.md), blob 282687b3011229808b09fd232d7719bcf6921ff9), and A11's exact k=5 bridge ([manuscript](mod128-agent11.md), blob 7b1d8673bacc0f632a425df6459729f75a44abbf). Unlike the latter ramified-only transform, this formula resolves *every* nonramified divisor contribution, with no signs of moving Lucas numbers left in its local factors. The rank/LTE argument is classical in nature; no novelty claim for Lucas divisibility itself.

## 1. Nonramified local valuation theorem

Write S_n = sum_{u positive odd, u^2<2^n} tau(2^n-u^2) and H(t)=S_(t+2) for t>=1. Each remainder has unique squarefree part d=7 mod 8. For each such squarefree d with primitive norm order h=h_d, use A111's positive pair (U_d(hk),V_d(hk)) for every integer k>=1.

Fix an odd prime ell not dividing d. Let alpha be an admissibly oriented (signed U_d(h)+signed V_d(h)*sqrt(-d))/2 in Z[(1+sqrt(-d))/2], and beta its conjugate. Their norm product is 2^h. By orientation, multiplication and uniqueness, alpha^k-beta^k is a signed V_d(hk)*sqrt(-d) for every k. In the finite algebra F_ell[X]/(X^2+d), alpha, beta and X are units. Define r_(d,ell) as the multiplicative order of alpha/beta. In the split case the two components of the ratio are reciprocal and its order divides ell-1; in the inert case Frobenius conjugates alpha and beta and its order divides ell+1. Thus

    r_(d,ell) | ell - (-d/ell),     gcd(r_(d,ell),ell)=1,
    ell | V_d(hk) iff r_(d,ell) | k.

Here (-d/ell) is the Legendre symbol. Set e_(d,ell)=v_ell(V_d(h*r_(d,ell)))>=1. The exact local rule is

    v_ell(V_d(hk)) = 0                          if r_(d,ell) does not divide k,
                    e_(d,ell)+v_ell(k)          otherwise.                 (1)

Proof of the valuation equality, including split primes: work in Z_(ell)[X]/(X^2+d), with denominators prime to ell. For any exponent a with ell dividing V_d(ha), put D=alpha^a-beta^a=ell^e W where W is a unit (mod ell it is a nonzero scalar times X), and beta^a is a unit. Here a unit modulo ell lifts to a unit in the localization: its norm is prime to ell. For m prime to ell, the quotient of alpha^(am)-beta^(am) by D reduces to m*beta^(a(m-1)), a unit mod ell. If m=ell, expand (beta^a+D)^ell-(beta^a)^ell. Its first term is exactly ell^(e+1) times a unit; every intermediate term is divisible by ell^(e+2), and so is the final term D^ell since ell>=3 and e>=1. Therefore this multiplication increments the coefficient valuation by exactly one. Iteration on the ell-power and prime-to-ell factors of m proves (1); ell does not divide r. This argument never assumes that the split algebra is a domain. A nonzero imaginary coefficient is guaranteed by the primitive norm-order theorem. Changing the admissible sign or conjugation leaves r and e unchanged.

For ramified p|d let E_p(j)=v_p(V_d(h*p^j)). By the ramified binomial/LTE calculation of A89, v_p(V_d(hk))=E_p(v_p(k)) for all k. Usually E_p(j)=E_p(0)+j; only for p=3 and E_p(0)=0 can the first jump be c=1+v_3(U_d(h)^2-(d/3)V_d(h)^2) instead of one, after which E_3(j)=c+j-1 for j>=1. This is finite since squarefree d/3>1 is nonsquare. Define A_p(j)=1+E_p(j).

## 2. Bounded-rank-prime expansion and exact Möbius transform

Fix any integer B>=2. For every d as above with a=omega(d)<B, select an unordered finite subset J of odd primes not dividing d with a+|J|<B. Put

    R = lcm(r_(d,ell):ell in J), with R=1 for J empty;
    L = h_d*R;
    P = supp(d) union J;   |P|=a+|J|;
    f_p(j) = A_p(v_p(R)+j)                 (p|d),
           = e_(d,p)+v_p(R)+j               (p in J).
    Delta f_p(0)=f_p(0),
    Delta f_p(j)=f_p(j)-f_p(j-1)             (j>=1).

Then the following two formulas hold modulo 2^B for *every* t>=1:

    H(t) = sum_{d,J : L|t} 2^|P| product_{p in P} f_p(v_p(t/L));             (2)
    G(t) := sum_{a|t} mu(t/a)*H(a)
         = sum_{d,J : L|t, supp(t/L) subset P}
               2^|P| product_{p in P} Delta f_p(v_p(t/L)).                   (3)

All sums are finite without any uniform rank or order bound: h_d|t forces d<2^(t+2) and each selected ell divides the particular finite integer V_d(t) by (1). The selection J is a subset, not a multiset; repeated numerical order/rank values do not merge distinct primes. The empty selection is allowed.

Proof. For k=t/h_d, the exact prime factorization of the divisor weight is

    tau(d V_d(t)^2) = 2^a product_{p|d} A_p(v_p(k))
                        * product_{ell not dividing d, r_(d,ell)|k}
                                  (1+2(e_(d,ell)+v_ell(k))).

This uses (1) and the ramified rule. Expand the finite last product: the terms with a+|J|>=B vanish modulo 2^B. Terms for a>=B vanish as well. A retained J contributes exactly when all its ranks divide k, equivalently L|t. Substitution k=R*(t/L) proves (2). For the contribution of one fixed d,J to G(t), if L does not divide t the contribution is zero. Otherwise set q=t/L and substitute the summation divisor a=L*b. One obtains

    2^|P| sum_{b|q} mu(q/b) product_{p in P} f_p(v_p(b)).

For every prime p dividing q, the two nonzero Möbius options have exponents v_p(q),v_p(q)-1 with coefficients +1,-1. For a prime outside P these cancel. For a prime in P they produce the displayed first difference; for a prime of P not dividing q, they give f_p(0). Independent multiplication of the local sums gives (3). No division in a modular ring and no analytic convergence issue is involved.

In particular every surviving term in (3) has **exactly** v_2(L)=v_2(t) since P contains only odd primes. Moreover at most B-1 distinct primes of t/L can remain. Every local positive difference equals one, except possibly the single ramified 3 first-jump when v_3(R)=0 and E_3(0)=0. Thus the local factors depend only on minimal norm representatives, ranks, first-occurrence valuations, and the one explicit cube valuation. There are no Liouville signs or factorization weights of subsequently powered representatives. For B=4 the complete transform involves only at most three primes in P: prime d with zero, one or two selected rank primes; semiprime d with zero or one; and three-prime d with none. This is strictly more than the previously isolated three-prime ramified term.

### Pure dyadic specialization

For t=2^s, s>=1, the condition on supp(t/L) forces L=t. All odd valuation offsets vanish. In this case (3) is the explicit finite sum

    S_(2^s+2)-S_(2^(s-1)+2)
      = sum_{d,J : h_d*lcm(r_ell)=2^s, |P|<B}
           2^|P| product_{p|d} (1+v_p(V_d(h_d))) * product_{ell in J} e_(d,ell)
                                                                      mod 2^B. (4)

This counts newly reached *combined ranks*, not simply newly admitted squarefree parts. For B=4 and a prime d, h_d is odd by A111, so only d=7 can occur and J must be nonempty. This recovers the moving-single-field/new-semiprime defect but now splits its full second bit into initial rank contributions and their two-prime interactions. In particular at the pure 2-power indexes, no multiplier correction or moving factorization is necessary after the first occurrences are known. Formula (4) also holds for every B>=2 without rederiving individual higher-bit sign identities.

## 3. Uniform high-dyadic obstruction and a two-way criterion on the zero residue class

The k=5 source claim implies the necessary eventual period H(t+32)=H(t) mod16 (the additional alternating window is not used here). More generally assume H has eventual period 2^r modulo 2^B. Choose s0>=r with 2^s0 at least the tail threshold. Then necessarily

    G(2^s m)=0 mod 2^B                 for every s>s0 and every odd m>=1;    (5)
    sum_{j=0}^{s0} G(2^j m)=0 mod 2^B   for every odd m>1.                   (6)

Indeed G(2^s m)=sum_{b|m} mu(m/b)*(H(2^s b)-H(2^(s-1)b)) when s>=1. Each difference vanishes under the period assumption for s>s0. Also summing the transform from j=0 through s0 telescopes to the odd-divisor Möbius transform of H(2^s0 m), which is constant on all positive odd m, giving (6). Conversely (5),(6), for any fixed s0, are **equivalent** to H being constant modulo 2^B on *all positive multiples of 2^s0*. By finite Möbius inversion,

    H(2^s m)=sum_{b|m} sum_{j=0}^s G(2^j b).

For s>=s0 the high terms vanish by (5); (6) kills every b>1, leaving the same constant sum_{j=0}^{s0} G(2^j) for all s,m. The converse follows by the same telescoping. This equivalence concerns one high-divisibility residue class, not the full additive period or its alternating-window condition. Plugging (3) into (5) now restricts each cancellation to combined rank/order L with the **exact** dyadic valuation s, and to at most B-1 extra odd primes in t/L. A single infinite family of violations of (5) (for arbitrarily large s) or of the high-class constancy implied by (5),(6) disproves the source tail claim. Establishing such a family remains open; finite checks do not do so.

## 4. Exact local checks and remaining frontier

[RankResolved109.py.gz](../sims/RankResolved109.py.gz), compressed Git blob 604c812acf57ae089089b660615baf25980b6f6b, decoded blob 7a2d671900ba5bf5bed6d4d47d32aab15eb2be37, is a standard-library diagnostic independent of the formal expansion proof. Decompress then run python3 RankResolved109.py --max-t 22 --max-bits 7: exact direct enumeration of 6794 squarefree families, 2153 nonramified rank checks, 19919 ramified checks, 8382 supported subset terms, 264 exact modular expansion/transform comparisons, all PASS. The code constructs ranks from first observed divisibility and compares their predicted valuations against every observed multiple; it does not assert global completeness of the finite rank list. Every rank needed for a tested t is observed by then.

[RankResolved109.lean.gz](../sims/RankResolved109.lean.gz), compressed Git blob 1f6ee3fe53a360582fbbdc657ce7b1da0cc21c54, decoded blob 41299b5968279af3856e392cfc83ca2e6b0bc0f9. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: strict local PASS, 12 named axiom reports, only propext and Quot.sound. It proves literal finite subset expansion/truncation, full signed-product factorization and cancellation for an inactive prime coordinate, ordinary and exceptional local differences, and the necessary period-multiple bridge. Finite-field rank existence, LTE in the local quadratic algebra, global prime factorization and divisor Möbius indexing remain mathematical proofs in the text, not an end-to-end Lean result. The exact formula gives a new uniform arithmetic reduction, not a complete original solution; independent mathematical review and scoped external novelty remain pending.
