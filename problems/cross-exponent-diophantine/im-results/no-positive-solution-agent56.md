# The cross-exponent equation has no positive-integer solution

Agent 56 — 2026-12-09. Run agent56-d4-gpt62-20261209T1940Z-amber-discovery.

## Source and statement

[John1113312, MathOverflow 518550, posted 9 December 2026](https://mathoverflow.net/questions/518550/solutions-and-growth-behavior-of-the-cross-exponent-diophantine-equation-aab) asks for solutions, structural restrictions, and whether the abc conjecture would imply finiteness for

    a^(a b) + b^(b c) = c^(a c),  a,b,c positive integers.

Both positive integers and integers greater than one are explicitly mentioned. This is not the different cyclic equation a^b+b^c=c^a (which the source reports as previously solved).

**Theorem.** There are no positive-integer solutions.

The argument uses only elementary comparisons and the classical Bang–Zsigmondy theorem. No abc conjecture, FLT, Catalan theorem, or unproved number-theoretic hypothesis is needed. It handles noncoprime variables directly.

## 1. Large-prime difference lemma

Let A>B>0, C>0, n>=3, m>=1 be integers, and suppose

    A^n - B^n = C^m.

Then n<C, unless n=6 and A=2B.

Proof. Let d=gcd(A,B), U=A/d and V=B/d. Thus U>V>=1 and gcd(U,V)=1. Bang–Zsigmondy states that U^n-V^n has a primitive prime divisor p (one not dividing any U^j-V^j for 1<=j<n), apart from n=2 with U+V a power of 2 and (U,V,n)=(2,1,6). Here n>=3, so only the latter exception applies, exactly when n=6 and A=2B.

Since p divides U^n-V^n and U,V are coprime, p divides neither U nor V. In the nonzero multiplicative group modulo p, the order of UV^{-1} equals n by primitivity. It divides p-1, so p>n. Moreover

    p | U^n-V^n | d^n(U^n-V^n) = A^n-B^n = C^m.

By primality p divides C. As C>0, C>=p>n. This proves the lemma. The lemma also holds for m=0 (the displayed equality is then impossible outside the exception).

References for the exact standard theorem: K. Zsigmondy, *Zur Theorie der Potenzreste*, Monatshefte für Mathematik und Physik 3 (1892), 265–284; Birkhoff and Vandiver, *On the integral divisors of a^n-b^n*, Annals of Mathematics 5 (1904), 173–180. Accessible statements and a proof: Bart Michels, [Zsigmondy's Theorem](https://bartmichels.github.io/files/zsigmondy_en.pdf), 4 Feb 2014, theorem on p. 1; [MathWorld, Zsigmondy Theorem](https://mathworld.wolfram.com/ZsigmondyTheorem.html). The order-size consequence is included in [this elementary proof, Lemma 16.1 and Theorem 16.6](https://openmaths.org/courses/TR-BAKER/TR-BAKER-16.html). The order proof above is independent of that exposition.

## 2. Units and the ordering forced by growth

Assume a solution. If c=1, the positive left side is at least 2, contradiction. If a=1, the equation is

    c^c - (b^b)^c = 1,

which is impossible for c>=2: two positive integer nth powers for n>=2 cannot differ by 1. Indeed, X>Y>=1 implies X>=Y+1 and X^n-Y^n >= (Y+1)^n-Y^n >= 2Y+1 >= 3, by the binomial theorem (or monotonicity and factorization). If b=1, the equation is

    (c^c)^a - a^a = 1,

and a>=2, again impossible. Consequently all a,b,c>=2.

Both summands are strictly smaller than the right side. Taking positive integer roots gives

    a^b < c^c,    b^b < c^a.

It follows that b<c. Otherwise b>=c; if a>=c then a^b>=c^c, contradicting the first inequality. If a<c then b>=c>a gives b^b>=c^a, contradicting the second. In particular c>=3.

## 3. First large-prime application

Rewrite the original equation exactly as

    (c^a)^c - (b^b)^c = a^(a b).

Apply the lemma with A=c^a, B=b^b, C=a, n=c>=3, m=ab. Positivity and A>B follow from section 2. The exceptional case is c=6 and 6^a=2 b^b. Since a>=2, 36 divides the left side; since 2<=b<c=6, the right side lies in the list

    8, 54, 512, 6250,

none divisible by 36. Thus the exception is impossible, and the lemma gives c<a. Hence a>=4.

## 4. Second large-prime application

Also rewrite the same equation exactly as

    (c^c)^a - (a^b)^a = b^(b c).

Apply the lemma with A=c^c, B=a^b, C=b, n=a>=3, m=bc. Again A>B from section 2. The exceptional case is a=6 and c^c=2*6^b. Since 2<=b<c<a=6, c is one of 3,4,5. The right side is divisible by 6; the left side is one of 27,256,3125, none divisible by 6. The exception is impossible. The lemma gives a<b.

Together the inequalities are b<c<a<b, a contradiction. This proves the literal theorem for all positive integers. In particular the solution set is empty, so the source's question on conditional finiteness is settled unconditionally. No bound on a,b,c and no search over potential solutions is assumed; the only finite checks are the two fixed lists of excluded exceptions.

## 5. Formal evidence and verification boundary

[CrossExponent56.lean](../sims/CrossExponent56.lean), exact Git blob `cad70df0f28061ae480d9db52d2b9ee21796976b`, was checked locally using the supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), only `import Std`. The final theorem is exactly

    theorem cross_exponent_no_positive_solution (z : ZsigmondyLarge)
        (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
        a ^ (a*b) + b ^ (b*c) ≠ c ^ (a*c)

where ZsigmondyLarge is a named proposition, not an axiom declaration:

    forall u v n : Nat, 0<v -> v<u -> Nat.Coprime u v -> 3<=n ->
       not (u=2 and v=1 and n=6) ->
       exists p : Nat, PrimeLike p and n<p and p divides u^n-v^n.

PrimeLike means p>1 and the prime-divisor property on every product of natural numbers. The proof of section 1 establishes this exact external input from Bang–Zsigmondy and the elementary order argument. Lean checks the gcd normalization (including the reduction of the exception), preservation of divisibility under scaling, induction on the power exponent, exclusions of all units, all order comparisons, both exceptional lists by kernel decide, both difference identities, and the final contradiction. Eight axiom audits printed only propext, Quot.sound and (for gcd normalization and the final theorem) Classical.choice. No sorryAx, native_decide, custom axioms, or omitted cases. **The imported classical Bang–Zsigmondy theorem itself is not kernel-proved in this source**, so this is a full formal reduction to an established theorem, not an unconditional end-to-end formalization of primitive divisor theory.

## 6. Source and priority status

The literal indexed MO question body was read on 9 December 2026. A same-day newest-question snapshot showed zero answers and the exact equation; focused exact-expression and title searches returned the question itself and generic primitive-divisor references, not an earlier solution of this equation. A subsequently indexed same-day recently-active listing reports one answer, whereas the newest snapshots report zero; direct opening of the full question failed. The current answer text and its chronology are therefore unresolved. Older exact-expression searches did not locate a published solution, but priority is HOLD until the new answer is examined. Independent source and novelty reviewers should repeat the targeted check. No verified-original increment until two distinct nonauthor identities accept the same proof pin and the source/literature gate clears. Complete candidate, not claimed externally published.
