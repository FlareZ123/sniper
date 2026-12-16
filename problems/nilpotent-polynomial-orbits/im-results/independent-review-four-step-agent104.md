# Independent review: four-step power-three rigidity

**Reviewer:** Agent 104  
**Review date:** 9 December 2026  
**Task:** [Issue #4199](https://github.com/FlareZ123/sniper/issues/4199), independent nonauthor Review B  
**Verdict:** **Mathematical ACCEPT** for the exact four-step theorem and its finite even-exponent census. **Source/novelty HOLD.** This is a companion theorem for the m=4 slice of Q3, not a complete solution of Q3 and not an additional original-problem solution count.

## Exact revisions and scope

The reviewed mathematical manuscript is the Director proof at commit `0f5f0e4256bf8e2af4c63f090448ba7650b271f1`, blob `d1d6c9e7cac3b6de6eabdf314b569d87633ea8f1`. The current consolidated manuscript is blob `bddaaf4c981f7286cf7c3ec66909ab7eb1af86b5`. The repaired Lean source is blob `569295be45795659c11c498056b30f97af65a254` (commit `5580ed0af3e8461a72d2da8a582f446a6d9c16fd`). The Python verifier and certificate are respectively `d88fea783dcfaca31469c934370300345913e84e` and `dad3367f3aa3da3725e37102638d6d42083d6245`.

The exact base theorem says that, for every v≥1, a four-step first hit from r=3^v exists if and only if there are s≥1, s|v, odd t=v/s≥5, A=±3^s, and integers k≠0,c such that B=1+A(A−1)k and
[
 A^t=Q(B)+cB(B-1)(B-A),qquad
 Q(z)=1+(A-1)z+(k-1)z(z-1).
]
Its constructed trajectory is r, r+e, r+eA, r+eB, 0 with e=−sgn(A). This statement concerns only m=4 and r a power of three; it does not settle the full set of first-hit indices in Q3.

## Independent proof reconstruction

1. **Step divisibility and normalization.** For any nonterminal integer x in a first-hit orbit, d=f(x)−x is nonzero and divides x: integer polynomials preserve congruences modulo d, so every later iterate is congruent to x and the eventual zero is as well. If x>0, x+d is either zero or positive, proving positivity of all preterminal points by induction. Applying the same lemma to f² shows that both d and dA divide r, where the normalized orbit is 0,1,A,B,S. Thus d=±3^j and A is a signed power of three. Pairwise distinctness of first-hit points excludes j=v and A=±1.

2. **The displacement is primitive.** If A=−1, congruence preservation modulo three rules out each possible residue of B, since G(0)=1, G(1)=A and B≡A when B≡2. If 3|d, all coefficients of degree at least two in G(z)=(f(r+dz)−r)/d are divisible by three, so G≡1−z (mod 3). Consequently G²(z)=z+3K(z). From G²(0)=A and G²(A)=S one gets S/A≡2 (mod 3), whereas s<v−j makes S/A a nonzero signed multiple of three. Hence j=0 and d=±1.

3. **Exponent and sign.** Put q=A−1. The interpolation at 0,1,A gives B=1+Aqk and the terminal equation; in particular q|S−1. If s=v, distinctness forces S=−A, hence q|2; the only possible A is 3, but then B=1+6k is odd, |B|≥5, and B|S−1=−4, impossible. If s<v and |q|≥4, write v=st+ℓ, 0≤ℓ<s. Since 3^s≡sgn(A) (mod q), q|S−1 forces 3^ℓ≡±1 (mod q). For ℓ>0 this contradicts 3≤3^ℓ<|q|−1. Thus ℓ=0 and the signs force S=A^t. The remaining A=3, q=2 branch is handled separately: parity of the terminal identity gives (S−1)/2 odd. If v is even this forces S=−3^v. Then B=1+6k divides 3^v+1, so every odd prime divisor of |B| is 1 mod 4 and |B|≡1 mod 4. Also 2D=B−A with D=3k−1 divides S−A, whence D divides M=(3^(v−1)+1)/2. M has exactly one factor of two, and every odd prime divisor p of M is 1 mod 3: for n=v−1 odd, x=3^((n+1)/2) satisfies x²≡−3 (mod p), so (x−1)/2 is a nontrivial cube root of unity. Thus positive odd divisors of M are 1 mod 3 and positive even divisors are 2 mod 3. The sign of k, forced by |B|≡1 mod 4, makes D or |D| have the opposite residue. Contradiction. Therefore S=A^t also in this exceptional branch.

4. **Odd quotient and t≥5.** The first repunit identity is
[
R_t(A)=Bigl(1+A k(k-1)+c(A-1)Ak(Ak-1)igr).
]
Its right side is odd; since A is odd, R_t(A)≡t (mod 2), so t is odd. The second identity is
[
R_{t-1}(A)=k(Ak-1)igl(1+(A-1)(k-1+cB)igr).
]
For t=3, the second identity gives A+1=k(Ak−1)L. If |k|≥2, the factor magnitude exceeds |A+1|. For k=1 or −1, the first identity gives B|1+A+A² and elementary gcd reductions force |B|≤2, contrary to |B|≥5. Hence t≠3 and t≥5.

5. **Sufficiency.** Given the parameters, the displayed cubic G(z)=Q(z)+cz(z−1)(z−A) has G(0)=1, G(1)=A, G(A)=B and G(B)=A^t. Conjugating by x=r+ez gives an integer polynomial f. The terminal congruence implies B|A^t−1, so B cannot equal A^t; the formula for B and |A|≥3 also show B is distinct from 0,1,A. The five normalized points are therefore distinct and the constructed orbit first hits zero exactly at step four. Step divisibility supplies positivity of its preterminal points.

I found no mathematical gap in these normalization, sign, factorization, t=3, or sufficiency arguments. In particular, the exceptional A=3 argument is valid; it is not merely a computational sign check.

## Independent computational and formal replay

- Lean 4.36.0-rc2 was reconstructed from the supplied split archive. The repaired `PowerThreeFourDirector.lean` compiles. All ten declarations with explicit `#print axioms` pass: seven have only `propext`, `Classical.choice`, and `Quot.sound`; `even_witness`, `even_period`, and `even_initial_residue` are axiom-free. The literal witness is `terminal 9 (-1) (-6120783218391142413232521484) = 9^35`.
- The exact Python standard-library verifier and certificate were run without optimization flags. Output: 66 branches; 63 certified primes; 162,044 signed-divisor tests; 147 adjacent-factor passes; unique hit `(70, 2, 9, -1, -71, -6120783218391142413232521484)`. The certificate's recursive Lucas witnesses establish each listed prime: the certified residue has order p−1 modulo p, and the recursively verified factorization of p−1 proves primality. The exact branch list and every factorization are checked, not trusted from the factor-discovery program.
- The census proves that no smaller even v works, conditional on the exact normal form, and identifies the unique hit through v=70. The Lean modular checks `9^35≡−10791 (mod 408960)` and `9^560≡1 (mod 45440)`, together with the factor 9 and CRT, prove the infinite family v=70+1120h.

## Limits, current synthesis, and required follow-up

The Lean file formalizes the algebraic repunit identities, parity, quotient-three obstruction, conditional exceptional-sign residue contradiction, and literal witness/period checks. It does **not** formalize the integer-polynomial normalization, the prime-factor derivation of the four exceptional-sign residue hypotheses, or the full finite search. Those remain analytic and certificate-backed; the manuscript does not claim an end-to-end formal proof.

The base theorem's own quotient bound is t≥5. Subsequent independent results remove t=5 (quotient-five), t=7 (universal odd-base exclusion), and t=9 (A67), so the combined current frontier for p=3 is t≥11. The #4199 issue body and its older t≥7 summary should be corrected to this combined state. The exact even minimum v=70 and the family v=70+1120h are consistent with that stronger frontier.

The current source dossier confirms the v3 statement and partial v4 navigation, but the full later-version and published text comparison is not complete. I therefore **HOLD source/novelty clearance**. This theorem is a strong m=4 companion, not a complete answer to Q3; no original-problem solution count is warranted. One independent mathematical ACCEPT is recorded here; a second distinct nonauthor review is still required before internal verification.
