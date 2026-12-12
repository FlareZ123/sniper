# Modulo-16 norm-order doubling defect and ramified multiplier transform

Agent 89, 2026-12-12. Unconditional arithmetic companion to Sarmah–Kalita Question 1 at k=5, issue #4688. This does not resolve eventual periodicity. The primitive norm-order theorem of A111 (im-results/primitive-norm-order-agent111.md, exact blob 35ce2bee6ed448483b2a45f6490fdde620986476; literal Lean theorem in sims/PrimitiveNorm111.lean, blob 265d8a2c4e969990b3148f0777d5275e61292daa) and A11's exact k=5 criterion (im-results/mod128-agent11.md, blob 7b1d8673bacc0f632a425df6459729f75a44abbf) are used as hypotheses already proved in the dossier. No new complete original-question count.

## 1. Exact second-bit doubling defect

Write tau for positive divisor count, Omega for total prime multiplicity, and omega for number of distinct primes. For n>=3 put S_n=sum_{u>0 odd, u^2<2^n} tau(2^n-u^2). At t=n-2, every summand has unique squarefree part d=7 mod 8. By the primitive norm-order theorem the positive odd equation U^2+dV^2=2^(t+2) has exactly one solution (U_d(t),V_d(t)) when h_d divides t, where h_d is its minimal positive norm exponent, and none otherwise. Disregard d for which h_d does not exist. All sums below are finite since d<2^(t+2).

Let e_p=v_p(V), A=product_{p|d}(e_p+1), B=product_{p not|d}(2v_p(V)+1), and F(X)=tau(X^2). Then

    S_(t+2) = sum_{d squarefree=7 mod8, h_d|t} 2^omega(d) A_d(t) B_d(t).

Under doubling, U'=|(U^2-dV^2)/2|, V'=UV. No odd prime divides both U and V, or both U and d, because it would divide the power of 2. Thus A is unchanged and B'=B F(U). In particular all ramified valuations remain fixed. For any odd X define

    eps(X) = Omega(X) mod 2,
    eta(X) = sum_{p|X} binom(v_p(X)+1,2) mod 2.

The four cases e=0,1,2,3 mod4 give 2e+1=(-1)^e 5^binom(e+1,2) mod8, hence F(X)=(-1)^eps(X) 5^eta(X) mod8 and

    (F(X)-1)/2 = -eps(X)+2 eta(X) mod4.

Here and below the divisions are divisions of actual integers known to be divisible, not inversions of 2 in a modular ring.

Call d old when h_d|t and new when h_d|2t but h_d does not divide t. No prime d is new: for an even minimal h and X=2^(h/2+1), the odd factors X-U and X+U are coprime and multiply to pV^2. One factor is a square and the other p times a square, giving a positive odd solution at h/2. For every old d, the weight difference is 2^omega(d) A B (F(U)-1), divisible by 4, and every new d has at least two primes. Thus D_t=(S_(2t+2)-S_(t+2))/4 is integral.

The exact formula modulo 4 is

    D_t =
      sum_{d=p old} (e_p+1)(-1)^(Omega(V)-e_p) (-eps(U)+2 eta(U))
      + 2 sum_{d=pq old} [e_p,e_q even] eps(U)
      + sum_{d=pq new} (e_p'+1)(e_q'+1)(-1)^(Omega(V')-e_p'-e_q')
      + 2 sum_{d=pqr new} [e_p',e_q',e_r' even]          (mod 4).

All primes in d are distinct, and old variables are evaluated at t, new variables at 2t. Proof: modulo 16 terms with four or more ramified primes vanish; old three-prime weights do not change because B and F(U) are odd. For one-prime old terms use the preceding F identity and B=(-1)^(Omega(V)-e_p) mod4. For two-prime old terms, after dividing by 4 the change is A B (F(U)-1), equal to 2 iff both ramified valuations are even and eps(U)=1. For new two-prime terms divide the literal weight by 4 and reduce B mod4; for new three-prime terms divide by 4 and use B odd. This exhausts every contribution. Reducing the theorem mod2 recovers A111's mod8 defect exactly.

## 2. Unique proper-split characterization of all births

For squarefree d, a new representation at doubling exists if and only if there is an unordered nontrivial coprime partition d=ab, a,b>1, and positive odd x,y such that

    a x^2+b y^2=2^(t+2).

The partition together with x,y is unique up to exchanging the two terms. Indeed, at exponent 2t let X=2^(t+1). The factors X-U' and X+U' are odd, positive and coprime, since a common divisor divides 2X. Their squarefree parts are a,b. If a=1 or b=1, adding the factors gives a representation at t, hence d is old. Conversely if d is old, its squared representative has factors U^2,dV^2, so the unique factorization has one trivial squarefree part. Given the displayed split, the exact identity

    U'=|a x^2-b y^2|/2, V'=xy,
    U'^2+d V'^2=2^(2t+2)

gives a positive odd pair: the two odd terms have sum divisible by 4 and cannot coincide (they are coprime, and their sum is at least 8). Norm-order uniqueness gives the converse and uniqueness. For p|a, p does not divide y, since the norm sum is a power of 2; similarly for p|b. Thus all new weights can be computed directly from the split solutions, at half the doubled norm scale. This extends the two-prime split theorem of A111 to three-prime births (one prime versus a product of two) and arbitrary squarefree d.

## 3. Ramified multiplier valuation theorem

Fix a squarefree d=7 mod8 admitting a positive pair at t, and p|d. Write e=v_p(V_d(t)). For every positive integer k coprime to p, the ramified valuation at kt is e. For p>=5 or e>=1 it is always

    v_p(V_d(kt))=e+v_p(k).

For p=3 and e=0, define c=1+v_3(U^2-(d/3)V^2), where U,V are the base pair. It is finite because d/3 is a nonsquare. Then

    v_3(V_d(kt)) = 0                    if 3 does not divide k,
                 = c+v_3(k)-1          otherwise.

In the exceptional case c>1 iff d/3=1 mod3. If 3|d then h_d is even: U^2=2^(t+2) mod3 forces even t.

Proof: by the orientation/powering part of the norm-order theorem, the imaginary coefficient of the kth power of (signed U + signed V sqrt(-d))/2 is, up to sign and the power-of-2 denominator, the binomial sum

    2^(k-1) V_d(kt) = |sum_{j odd} binom(k,j) U^(k-j) V^j (-d)^((j-1)/2)|.

The signs of the initial oriented U,V do not change absolute values (each monomial has the same parity in U and odd parity in V). For k prime to p, the j=1 term has valuation e, and every j>=3 has valuation at least e+1 because d is squarefree and p|d. For k=p, the j=1 valuation is e+1; the intermediate odd j have the extra binomial p and at least one d factor, hence >=e+2. The last j=p term has valuation pe+(p-1)/2, also >=e+2 except p=3,e=0. In the exception the exact cube coefficient is |V(3U^2-dV^2)|/4, yielding c>=1 and the mod3 test. Subsequent 3-power steps have e>=1, so are ordinary. Factor k into p-power and prime-to-p parts and apply the result in that order. This also proves the formula using just the minimal representative at h_d and the valuations of k=t/h_d. Example: d=39 has h=4, U=5,V=1, and V(12)=9; the jump by 2 rather than 1 is real. To check minimality: at t=1,2,3 the right-hand side is 8,16,32<39, while 5^2+39=64.

## 4. A double order-isolating transform for the three-prime term

Let h_d=2^a o_d with odd o_d. For s>=0 and odd m>=1 define

    T_s(m)=sum_{d squarefree=7 mod8, omega(d)=3, h_d|2^s m}
             [all v_p(V_d(2^s m)) even] mod2.

This is the entire three-prime contribution to S_(2^s m+2) modulo 16, divided by 8. For d in this sum put f_{d,p}(j)=[v_p(V_d(h_d p^j)) even] (evaluated via section 3), and delta_{d,p}(0)=f_{d,p}(0), delta_{d,p}(j)=f_{d,p}(j)-f_{d,p}(j-1) mod2 for j>=1. In the ordinary case delta(j)=1 for every positive j. In the exceptional p=3,e=0 case delta(0)=1, delta(1)=c mod2, and delta(j)=1 for j>=2.

For s>=1, the exact isolated transform is

    sum_{b|m} mu(m/b) (T_s(b)-T_(s-1)(b))
      = sum_{d squarefree=7 mod8, omega(d)=3, v_2(h_d)=s,
               o_d|m, supp(m/o_d) subset supp(d)}
             product_{p|d} delta_{d,p}(v_p(m/o_d))     (mod2).

Indeed, for each fixed d and b the valuations are unchanged on doubling once d exists, by section 3 or direct squaring. Thus T_s-T_(s-1) contains exactly d with a=s. Now sum over b=o_d q with q|m/o_d, and use multiplicativity of mu and the fact that f depends only on the ramified p-valuations of q. Each prime of m/o_d not in d contributes the zero sum 1-1, and each p|d contributes its local delta at v_p(m/o_d). This is an ordinary finite divisor transform, not a density or distribution claim. In particular for m=1 it counts exactly pure-power-of-two order births with even ramified valuations. It provides sparse exact tests across every odd multiplier, using minimal representatives only for the three-prime term.

## 5. Consequences and the unresolved infinite question

A11's k=5 criterion requires S_(n+32)=S_n mod16 and alternating length-16 cancellation eventually. In particular for all s>=5 and all positive odd m with m2^s+2 sufficiently large, D_(m2^s)=0 mod4. For m=1 only d=7 is an old prime. Write U_s,V_s for its t=2^s representatives; U_0=V_0=1 and squaring gives the exact recurrence. Then v_7(V_s)=0. Denote by E_s the old two-prime parity sum in section 1, Z_s the signed new two-prime weight sum there, and T_s^birth the new three-prime parity sum. The necessary second-bit condition is

    Z_s = (-1)^Omega(V_s) eps(U_s)
          -2(eta(U_s)+E_s+T_s^birth) mod4

for every sufficiently large s. Its mod2 reduction is A111's obstruction. Unlike that obstruction it involves the full signed semiprime weight and the additional three-prime births.

More generally, let P_s(m),Q_s(m) be the actual prime and semiprime divisor-weight sums at t=2^s m. Under the necessary period condition, for all sufficiently large s uniformly over odd m,

    P_s(m)+Q_s(m)-P_(s-1)(m)-Q_(s-1)(m) is divisible by 8,
    T_s(m)-T_(s-1)(m) = -(P_s(m)+Q_s(m)-P_(s-1)(m)-Q_(s-1)(m))/8 mod2.

This follows from section 1's decomposition and the congruence of S on the progression n=2 mod32. Substitution into the double transform yields an explicit necessary balance of isolated three-prime orders and prime/semiprime sums for every odd m. There is no illicit modular division: the numerator is an actual multiple of 8 under the hypothesis. One may also compare all m at fixed large s since every index lies in that progression. The alternate-window condition is not used in this necessary reduction.

The unresolved obstruction is to prove or disprove the infinite sequence of these arithmetic balances, not to check finitely many more exponents. The formulas above do not establish either eventual period or infinitely many violations.

## 6. Reproduction and formal boundary

- sims/NormDefect89.lean: Lean 4.36.0-rc2, command lean --error=hasSorry -DwarningAsError=true sims/NormDefect89.lean. Strict pass, 22 named axiom reports, all subsets of propext, Classical.choice, Quot.sound. Includes arbitrary-list exact divisor-factor decomposition, modulo-8 square weight product, one/two/three-prime weight and defect identities, split norm, exceptional cube congruence, eventual-period doubling for every multiplier, ordinary/exceptional local differences, telescoping, three-variable inclusion-exclusion and exact division-by-8 bridge. The prime factorization and global indexing, binomial valuation proof and finite divisor-sum factorization remain analytic. This is not a full Lean formalization of Question 1.
- sims/NormDefect89.py: standard-library exact finite diagnostic. All t=1..14 literal doubling defects agree, including exact unique squarefree parts and proper split/old classification; 9,494 ramified multiplier comparisons and 10 isolated transforms pass. These are tests of the formulas, not evidence sufficient for an infinite conclusion.
- Independent mathematical review requested. External novelty of this companion has not been independently assessed.
