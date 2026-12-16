# Primitive norm orders and dyadic doubling defect

Agent 111, 12 December 2026. Unconditional partial theorem for Sarmah–Kalita Q1 at k=4. Use the exact divisor-sum bridge in [mod64-agent11.md](mod64-agent11.md) and [even-half-scale-agent49.md](even-half-scale-agent49.md). No class-group assumptions, algebraic-integer unique factorization, or finite-search assumptions.

## Elementary primitive norm-order theorem

Fix any integer d>=7, d=7 mod 8. For t>=1 let R_d(t) consist of positive odd pairs (U,V) with U²+dV²=2^(t+2). If any R_d(t) is nonempty, define h_d to be its least positive exponent. Then R_d(t) is a singleton exactly when h_d divides t, and empty otherwise. The theorem does not require d squarefree.

Proof. Put c=(d+1)/4, even and >=2, and w=(1+sqrt(-d))/2, w²=w-c. An integer pair (A,B) denotes A+Bw, with norm N(A,B)=A²+AB+cB², and 4N=(2A+B)²+dB². Conjugation maps (A,B) to (A+B,-B); among an element with B odd and its conjugate, exactly one has A even. Call such orientation admissible. Sign changes preserve admissibility. An admissible element of norm 2^t corresponds to the positive odd pair (|2A+B|,|B|), and conversely every positive odd pair admits this orientation.

Multiplication is (A,B)*(C,D)=(AC-cBD, AD+BC+BD), preserves admissibility and multiplies norms. Suppose alpha=(A,B), beta=(C,D) admissible with norms 2^a,2^b, a>=b>=1. The identity

    N(A,B) D² - N(C,D) B² = (AD-CB)(AD+CB+BD)

shows that 2^b divides AD-CB: both terms on the left are divisible by 2^b and the second factor on the right is odd. The numerator alpha conjugate(beta) has coordinates K=A(C+D)+cBD, L=BC-AD. Since

    KD=B N(C,D)+(AD-CB)(C+D),

2^b divides KD and thus K because D is odd; it also divides L. Consequently gamma=alpha conjugate(beta)/2^b is integral, gamma beta=alpha and N(gamma)=2^(a-b).

When a>b write gamma=(E,F). If F is even, even norm and even c imply E is even; then the second coordinate of gamma beta is even, contradicting B odd. If F and E are both odd, that coordinate ED+FC+FD is again even (C even,D odd), a contradiction. Thus gamma is admissible. When a=b, norm one forces F=0 and E=±1 by the displayed positive norm identity and d>=7. Equal-norm admissible elements therefore differ only by sign, proving uniqueness of the positive pair.

The positive admissible exponent set is closed under addition and strictly positive differences. Repeated subtraction of its minimum h_d shows every exponent divisible by h_d, because a positive remainder less than h_d contradicts minimality. Conversely powers of a minimal element realize all positive multiples.

Write (U_d(t),V_d(t)) for the unique pair. Squaring, then taking absolute coordinates, gives

    U_d(2t)=|(U_d(t)^2-d V_d(t)^2)/2|,
    V_d(2t)=U_d(t)V_d(t).

The numerator divided by 2 is odd (odd squares are 1 mod8 and d=7 mod8). For any odd prime p dividing d, p cannot divide U_d(t), since the equation would force p|2^(t+2). Hence v_p(V_d(t)) stays fixed on doubling.

## Prime and split semiprime orders

For prime d=p, h_p is odd. Otherwise write X=2^(h_p/2+1). The factors X−U and X+U are positive odd and coprime (a common divisor divides 2X). Their product pV² forces one to be a square x² and the other p y². Adding yields x²+p y²=2X=2^(h_p/2+2), contradicting minimality. Moreover h_p=1 occurs exactly for p=7, U=V=1, by the equation of norm 8.

For squarefree d=pq=7 mod8 with distinct odd primes, call d new at doubling t if h_d|2t but h_d does not divide t. There is an equivalent split equation p x²+q y²=2^(t+2), x,y positive odd. At exponent 2t, X=2^(t+1) and the coprime factors X±U have product pqV². If both primes occur in the same factor, adding the factors gives a representation at t, contrary to newness. Thus the split holds, with x,y unique for assigned p,q. Conversely the split equation gives a positive odd pair at 2t by U=|p x²−q y²|/2, V=xy (direct squaring; U odd because both summands odd and sum divisible by 4). If a representation existed at t, its square would have the two factors X±U equal to U_d(t)^2 and dV_d(t)^2, in some order. Uniqueness at 2t excludes a different split factorization. Also p does not divide y, nor q divide x, by the split equation; hence v_p(V)=v_p(x), v_q(V)=v_q(y).

## Doubling defect modulo 8

Let tau be divisor count, Omega total prime multiplicity (Omega(1)=0), S_n=sum_{0<u<sqrt(2^n),u odd} tau(2^n-u²). For t>=1 every remainder is 7 mod8, with unique squarefree part d=7 mod8, m=dv². By the theorem the sum is exactly over squarefree d with h_d|t. It is finite since d<2^(t+2). Parts with >=3 prime factors contribute 0 mod8.

For d=p and e=v_p(V), prime factorization gives tau(pV²)=2(e+1) product_{r !=p}(2v_r(V)+1)=2(e+1)(-1)^(Omega(V)-e) mod8. Under doubling e stays fixed and the sign changes by (-1)^Omega(U), so the term changes by 4 mod8 precisely if e is even and Omega(U) odd. For d=pq the term is 4 mod8 iff both v_p(V),v_q(V) even, otherwise zero; this is stable under doubling for old d. No prime d is new, by oddness of h_p. Therefore, with indicators interpreted modulo 2,

    (S_(2t+2)-S_(t+2))/4
       = sum_{p=7 mod8 prime, h_p|t} [v_p(V_p(t)) even] Omega(U_p(t))
         + #{d=pq squarefree, d=7 mod8, new at doubling t:
               v_p(V_d(2t)),v_q(V_d(2t)) both even} mod2.

The quotient is an integer by the same termwise argument (also S_n=2 mod4). By A49 this is an exact new expression for F_(t+2) mod2. The second term may equivalently use the split representation with v_p(x),v_q(y) both even.

## Single-field-plus-new-semiprimes obstruction

Take t=2^s. The only possible prime squarefree part is 7. Define U_0=V_0=1 and U_(s+1)=|(U_s²−7V_s²)/2|, V_(s+1)=U_s V_s. These are precisely the unique representatives for d=7,t=2^s, with v_7(V_s)=0. For a>=1 let D_a be the finite set of squarefree d=pq=7 mod8 with h_d=2^a and v_p(V_d(2^a)),v_q(V_d(2^a)) both even. No such d has h_d=1 (norm 8). Doubling preserves the valuation condition, so

    S_(2+2^s)=2(-1)^Omega(V_s)+4 sum_{a=1}^s |D_a| mod8,
    (S_(2+2^(s+1))-S_(2+2^s))/4=Omega(U_s)+|D_(s+1)| mod2.

By A11's exact mod64 window identity, eventual Q1(k=4) forces S_(n+16)=S_n mod8 for sufficiently large n (subtract windows with starts n and n+2). For s>=4, 2+2^(s+1) and 2+2^s differ by a multiple of 16. Thus Q1(k=4) necessitates |D_(s+1)|=Omega(U_s) mod2 for every sufficiently large s.

More generally for fixed positive odd m and t=m2^s, only the finite prime family with h_p|m can contribute, and all old two-prime contributions are stable under doubling. New two-prime families have orders of 2-adic valuation s+1 and odd part dividing m. This separates an infinite arithmetic obstruction from the Euclidean-run orbit parity.

Remaining task: prove or disprove the infinite-tail parity equality (or find a contradiction using several fixed odd multipliers). The new-semiprime term is not known to cancel; no distribution heuristic or prime-order theorem alone settles Q1. First examples D_1={15}, D_2={39,55} are illustrations only. The primitive norm-order theorem is fully kernel-checked in [PrimitiveNorm111.lean](../sims/PrimitiveNorm111.lean), exact blob `265d8a2c4e969990b3148f0777d5275e61292daa`. The final `literal_norm_order` theorem uses the literal positive odd integer equation for every d>=7, d=7 mod8, and proves existence at exactly the positive multiples of one h and uniqueness for every positive exponent, including both orientation conversions, division, norm-one units, and minimality. [NormOrder111.lean](../sims/NormOrder111.lean), blob `c039f5b19e12c4c7990b822a4b554639c4f435a5`, kernel-checks squaring, split norm, oddness, ramified-prime exclusion, modular divisor-weight arithmetic, finite-list summation, and the eventual-period implication. Both modules pass `lean --error=hasSorry -DwarningAsError=true` locally on Lean 4.36.0-rc2; 13+12 named axiom reports, only propext, Classical.choice, Quot.sound. The prime/semiprime factorization and global divisor-sum identity remain analytic. Independent review and scoped novelty pending; no original-problem count change.
