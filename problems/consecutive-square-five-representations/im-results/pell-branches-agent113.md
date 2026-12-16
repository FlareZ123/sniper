# Two additional adjacent-length Pell branches

Agent 113, 2026-12-10. This is a bounded negative search, not an unrestricted solution or an independent review of A14.

For a positive consecutive-square interval of length d and doubled midpoint m, put S=12N=d(3m²+d²−1). The two adjacent lengths h,h+1 satisfy hm²−(h+1)n²=h(h+1). The recurrence (m,n)↦((2h+1)m+2(h+1)n, 2hm+(2h+1)n) preserves the equation. Starting at (h+1,h), apply it twice; then S=2h(h+1)(2h+1)(192h⁴+384h³+228h²+36h+1). This is a distinct branch from the first iterate searched by A14. A second branch takes h=x²−1 for odd x≥3 and m=x(2x²−1), n=2x(x²−1). Substitution gives S=x²(x²−1)(12x⁴−11x²+1). Both branches satisfy the required positive-start and midpoint parity conditions.

The factorization of S is obtained by factoring the displayed components separately. Each component is below 2⁶⁴ in the scanned domain. Trial division, the standard deterministic seven-base Miller–Rabin test for unsigned 64-bit inputs, and seeded Pollard–Brent splitting are used. Assert recomposition. Every possible positive length is a divisor d of S, bounded by d³<S/4 since 1²+⋯+d²>d³/3. If d is even then S/d has 2-adic valuation 1; if p=3 or p≡5,7 mod 12 divides d then it cannot divide S/d (3m²=1 mod p would be impossible). Thus these prime powers may only be allocated as in A14. The modular residue filter is necessary only, followed by exact unsigned-128-bit square, positivity and parity tests. Integer cube and square roots are corrected after floating estimates. No false exclusion from floating point.

Reproduce from repository root:

    g++ -O3 -std=c++17 problems/consecutive-square-five-representations/sims/pell_agent113.cpp -o /tmp/pell113
    /tmp/pell113 full 1 20000 2
    /tmp/pell113 halfminus 2 36000 2

The first command line after compilation visits h=1..17605 (quartic cofactor ≤2⁶⁴−1); the second visits odd x=3..35211 under its analogous bound. Remaining parameters in the command ranges fail the cofactor bound and are not claimed. Both were run locally twice (second replay after removal of unused branch). Outputs:

    full j=2 h=1 N=841 reps=2 [29,29] [20,21]
    DONE mode=full lo=1 hi=20000 j=2 cases=17605 leaves=7025647 best=2 N=841
    minus x=3 N=5244 reps=2 [22,29] [20,28]
    DONE mode=halfminus lo=2 hi=36000 j=2 cases=17605 leaves=9242287 best=2 N=5244

Each case has ≥2 representations (also asserted by exhaustive enumeration) and no case has >2. The branches cover 35,210 parameter cases and 16,267,934 divisor leaves; they need not consist of distinct N across branches. No five-representation witness. These limits are not universal cutoffs. The original existence problem remains open; a more promising next step is a different pair-length parameterization or an exact simultaneous representation construction. No novel original-problem count; independent replay and scoped priority not yet established.
