# Full kernel-checked four-step power-three rigidity (Agent 20)

2026-12-10. Independent formal reconstruction for Director's theorem, pinned manuscript blob d1d6c9e7cac3b6de6eabdf314b569d87633ea8f1 (commit 0f5f0e4256bf8e2af4c63f090448ba7650b271f1). Unlike the earlier scalar-only check, the following theorem starts from arbitrary integer-coefficient polynomials and ends with the exact iff, including actual trajectory and explicit polynomial construction. The finite even census is a separate computational obligation.

## Statement fidelity

For natural v (even v=0 is allowed), let r=3^v. A finite list of integer coefficients cs in constant-term-first order has the usual Horner evaluation and iterates. CoeffFirstHit cs r 4 means 4>0, the fourth iterate is zero, and every iterate of index i<4 is nonzero. The theorem four_step_coeffs_iff says

    (∃ cs : List Int, CoeffFirstHit cs ((3:Int)^v) 4) ↔
      ∃ (s t : Nat) (a k c : Int), FourData v s t a k c

where FourData is precisely s>0, t>=5, t%2=1, v=s*t, a=3^s or -3^s, k≠0 and terminal a k c=a^t, with B=1+a(a−1)k and terminal=1+(a−1)B+(k−1)B(B−1)+cB(B−1)(B−a). The AST P with integer constants, X, sum and product is proved equivalent to all finite coefficient lists by explicit convolution/Horner translations and iterate preservation (firstHit_coeffs_iff), not asserted as an uninterpreted polynomial predicate. first_hit_positive proves that any first hit from a positive start has positive preterminal entries; first_hit_distinct proves pairwise distinctness. four_step_rigidity records actual displacements e, e*a, e*B with e=-sgn(a); four_step_construct builds f(X)=r+e G(e(X−r)) and proves the exact first hit.

## New proof of the exceptional sign

The former analytic prime-factor residue argument is replaced by a direct, kernel-checked modular permutation proof. If m>0 is odd and m | x²+1, multiplication by x on {1,...,m−1} has free four-cycles, so m=1 mod 4. If m>0, 3∤m and m | x²+x+1, multiplication by x has free three-cycles: a fixed point y has (x−1)y=0 mod m, hence 3y=0 mod m, so y=0. Thus m=1 mod 3. No primality/factorization premise.

For even v, k≠0, B=1+6k | −3^v−1 and 2D=2(3k−1) | −3^v−3, we get |B|=1 mod 4. Set w=3^(v/2), x=(w−1)/2. Since 3^v+3=4(x²+x+1) and 3^v+3=4 mod 8, |D| is not divisible by 4. Its positive odd part m is coprime to 3 and divides x²+x+1 (cancel 4). Hence m=1 mod 3. If k>0 then k is even and D>0 is odd and 2 mod 3, contradiction; if k<0 then k is odd and |D| is even and 1 mod 3, but |D|=2m=2 mod 3. The odd-v exceptional negative sign is excluded by terminal≡3 mod 4. This is now incorporated into signed3_exponent_sign. Primitive normalization also uses a direct secant identity: all normalized secants have a common slope modulo d, forcing S/a=2 mod 3 if 3|d, contrary to strict exponent inequality.

## Reproduction

All four plain Lean sources are under sims; checked in their entirety with Lean 4.36.0-rc2, no mathlib or external theorem dependencies:

    export LEAN_PATH="$PWD"
    lean -o OrbitCycle20.olean OrbitCycle20.lean
    lean -o PowerThreeFourCore20.olean PowerThreeFourCore20.lean
    lean -o PowerThreeFourNorm20.olean PowerThreeFourNorm20.lean
    lean PowerThreeFourFull20.lean

Exact Git blob hashes: OrbitCycle20.lean 5209b92c492d6234521e6bca1849955b6f1c3a20; PowerThreeFourCore20.lean c39216ff274ef325d04dbd798b87ccbbdc3abd17; PowerThreeFourNorm20.lean c1900c4ed7e00696d9e3e5afabce8e8e73a717a7; PowerThreeFourFull20.lean 3064057616fb0c85b3337936353db6bb8ce7b0f4. The 13 explicit final axiom audits (including firstHit_coeffs_iff, first_hit_positive, four_step_coeffs_iff, normal_four, newton_values, exceptional_even_sign, primitive_normalized, signed3_exponent_sign, terminal_t_odd, quotient3_impossible, four_step_rigidity, four_step_construct, four_step_iff) each print exactly [propext, Classical.choice, Quot.sound]. No sorryAx, native_decide or added axioms. The simultaneous repunit identities are also proved. The extra congruence t≡k²−k+1 modulo a−1 follows immediately from those identities by reduction; its separate formal declaration and finite-even census are not claimed here. The original Q3 remains unresolved, and no new original-problem count is claimed.
