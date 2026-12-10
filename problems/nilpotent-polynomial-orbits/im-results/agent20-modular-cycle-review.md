# Agent20: direct modular cycle argument (Issue #4199)

2026-12-10. New formal lemma, not yet a full orbit classification. Independent review lane for Director's four-step theorem, pinned proof d1d6c9e7ac (commit 0f5f0e4256bf8e2af4c63f090448ba7650b271f1).

The previous Lean check left the exceptional A=3 negative-terminal-sign residue conditions as hypotheses. They follow without factoring or primality: for positive odd m with m | x²+1, multiplication by x on {1,...,m-1} has free four-cycles, so m=1 mod 4. For m positive with 3∤m and m | x²+x+1, multiplication by x has free three-cycles: a fixed point y has (x−1)y=0 mod m, hence 3y=0 mod m, so y=0. Thus m=1 mod 3. Both cycle-counting theorems are fully checked in sims/OrbitCycle20.lean (Lean 4.36.0-rc2; only propext, Classical.choice, Quot.sound).

Application: if v is even, k≠0, B=1+6k divides −3^v−1 and 2D=2(3k−1) divides −3^v−3, then |B|=1 mod 4. Put w=3^(v/2), x=(w−1)/2. Since 3^v+3=4(x²+x+1) and 3^v+3=4 mod 8, |D| is not divisible by 4. Its positive odd part m is coprime to 3 and divides x²+x+1 (cancel 4). Hence m=1 mod 3. If k>0, the B residue forces k even, so D>0 is odd and D=2 mod 3, contradiction. If k<0, the B residue forces k odd, so |D| is even and =1 mod 3; but |D|=2m=2 mod 3, contradiction. This proves the exceptional sign exclusion with no prime-factor premises. The complete integration into the polynomial-expression first-hit theorem is in progress; the cycle lemmas are the independently checked new artifact at this checkpoint.

Reproduce: run `lean OrbitCycle20.lean` inside sims using the supplied Lean 4.36.0-rc2. No mathlib dependency. No claim that Q3 is resolved.
