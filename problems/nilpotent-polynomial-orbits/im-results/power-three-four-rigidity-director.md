# Four-step first hits at powers of three: quotient rigidity and the first even exponent

Director, 8 December 2026. **Author-level proof and certified finite census; independent review and external priority pending.** This is a new companion to Sengupta Q3, not a resolution of the general question or a new counted original. It strengthens the two-divisor criterion and sharp odd minimum in [A59](power-three-four-minimum-agent59.md), independently of the earlier modular-period and residue-rigidity results.

## Theorem

For a positive integer r let S(r) be the set of positive m for which an integer-coefficient polynomial f satisfies f^m(r)=0 and f^i(r) is nonzero for 0<=i<m. For v>=1, put r=3^v. Then 4 belongs to S(r) if and only if there are integers s,t,A,k,c such that

- s>=1, t>=5 odd, v=st, A=3^s or -3^s, k nonzero;
- writing q=A-1, B=1+Aqk, Q(z)=1+qz+(k-1)z(z-1), one has
  A^t=Q(B)+c B(B-1)(B-A).

Every such orbit is r, r+e, r-3^s, r+eB, 0 with e=-sgn(A). Every such trajectory is realized by the cubic (or lower-degree polynomial)

    G(z)=Q(z)+c z(z-1)(z-A),
    f(X)=r+e G(e(X-r)).

For R_j(A)=1+A+...+A^(j-1), every candidate satisfies the two simultaneous factor identities

    R_t(A)=B[1+A k(k-1)+c q A k(Ak-1)],
    R_(t-1)(A)=k(Ak-1)[1+q(k-1+cB)].

Consequently B divides R_t, k(Ak-1) divides R_(t-1), and t is congruent to k^2-k+1 modulo A-1. Thus an exact test for a fixed v needs only its divisors s with odd quotient at least 5, both signs of A, and the signed divisors k of R_(t-1), followed by the terminal congruence. This also proves that no exponent of the form 2^a (a>=0) or 3*2^a (a>=0) admits a four-step first hit. If v is prime and a hit exists, necessarily s=1 and v>=5.

## Proof of normalization

Integer polynomials preserve congruences. At each nonterminal point x with next step d, all subsequent points are congruent to x modulo d, by iterating f starting at x and f(x). Thus d divides x because the terminal point is zero; d is nonzero because a fixed point cannot hit zero for the first time later. It follows by induction from r>0 that all preterminal points are positive: x+d>=0. Every first-hit trajectory has pairwise distinct points, since repetition before the terminal point would force a cycle.

In particular the initial step d divides r, so d=+/-3^j, 0<=j<=v. The polynomial G(z)=(f(r+dz)-r)/d has integer coefficients: its constant is 1, and its coefficient of z^i for i>=1 is an integer times d^(i-1). The normalized trajectory is 0,1,A,B,S with S=-r/d. Applying step divisibility to f^2, which first hits zero after two iterates from r, shows dA divides r, so A is a signed power of 3 with absolute value at most 3^(v-j). If j=v, the distinctness of 0,1,A,S is impossible because A and S are both signed units. Thus S is divisible by 3. If A is a unit then A=-1, and modulo 3 the trajectory starts 0,1,2. None of the three possible next residues can map to 0: a next residue 0 maps to 1, residue 1 maps to 2, residue 2 would map to 2 itself. Hence A=+/-3^s, 1<=s<=v-j.

Because G agrees with 1+qz at 0 and 1, its difference is divisible by z(z-1) in Z[z] (successive monic linear division). Evaluating at A gives B=1+Aqk for an integer k, nonzero since B differs from 1. Subtracting Q(z) gives a polynomial divisible by z(z-1)(z-A), and evaluating at B gives the asserted terminal equation with S in place of A^t and some integer c. Conversely that equation interpolates the prescribed sequence using the displayed cubic. Expanding yields

    S-1=qB[1+A k(k-1)+c q A k(Ak-1)].

If s=v-j, then S=A is excluded by distinctness, so S=-A. Since q divides S-1=-A-1, q divides 2; hence A=3. But B=1+6k divides (S-1)/2=-2, impossible for nonzero k. Thus s<v-j.

If j>=1, then G is linear as a polynomial modulo 3, and G(0)=1, G(1)=A=0 mod 3 imply G(z)=1-z mod 3. Hence H=G composed with G is z+3K(z) for an integer polynomial K. Since H(A)=S and H(0)=A, (S-A)/A=1+3(K(A)-K(0))/A, and the last quotient is integral. This forces S/A=2 mod 3, contradicting s<v-j. Therefore j=0 and d=e=+/-1.

## Proof of exponent and sign rigidity

We have S=-e3^v and q=A-1 divides S-1. Suppose |q|>=4. Write v=st+l, 0<=l<s. Since 3^s is congruent to sgn(A) modulo q, the divisibility forces 3^l congruent to +1 or -1 modulo |q|. For l>0, 3<=3^l<=3^(s-1)<|q|-1, impossible. Thus l=0 and, because +1 and -1 are distinct modulo |q|, S=A^t.

The exception A=3 (q=2) requires a separate argument. The expansion above implies (S-1)/2 is odd: B is odd, k(k-1) is even, and the c-term is even. Thus S=3 mod 4. For odd v this forces S=3^v=A^v. For even v it would force S=-3^v. We exclude this last case.

Since B divides S-1, every odd prime divisor p of |B| divides 3^v+1. As v is even, 3^(v/2) is a square root of -1 mod p, so p=1 mod 4 by its order 4 in the multiplicative group. B is odd, so |B|=1 mod 4.

Let D=3k-1. Congruence preservation at B and A gives B-A=2D divides G(B)-G(A)=S-B, hence also S-A=-3(3^(v-1)+1). Since 3 does not divide D, D divides M=(3^(v-1)+1)/2. Here n=v-1 is odd, so M has exactly one factor of 2 (3^n=3 mod 8). For any odd prime p dividing M, 3^n=-1 mod p, so x=3^((n+1)/2) satisfies x^2=-3 mod p. We have p not equal to 3; (-1+x)/2 is a root of X^2+X+1 other than 1 (otherwise x=3 would give p dividing 12). Its order is 3, so p=1 mod 3. Every positive odd divisor of M is therefore 1 mod 3, and every positive even divisor is 2 mod 3.

If k>0 then B>0 and B=1 mod 4, forcing k even. D is positive odd and 2 mod 3, impossible. If k<0 then B<0 and B=3 mod 4, forcing k odd. Now |D| is positive even and 1 mod 3, again impossible. This completes the exceptional sign exclusion.

In all cases S=A^t with v=st. Dividing the expansion by q gives the first factor identity. Its right side is odd; as A is odd, R_t is congruent to t mod 2. Hence t is odd and e=-sgn(A). Also s<v, so t>1. Using R_t=1+A R_(t-1), subtracting 1 in the first factor identity and cancelling A gives the second factor identity. Reduction modulo q gives t=k^2-k+1 mod q.

If t=3, then A+1=k(Ak-1)L with L an integer. Since |A|>=3, L is nonzero and |k|>=2 would give |k(Ak-1)|>=2(2|A|-1)>|A|+1. Thus k=+/-1. For k=1, B=1+A^2-A divides R_3=1+A+A^2, hence divides 2A and (as B=1 mod A) divides 2, contrary to |B|>=7. For k=-1, B=1-A^2+A divides R_3, hence divides R_3+B=2(A+1); the identity B+(A-2)(A+1)=-1 implies B divides 2, contrary to |B|>=5. Therefore t>=5.

For sufficiency, any parameters in the theorem yield an integral cubic f with the indicated values by direct interpolation. B differs from 0,1,A since A(A-1) has magnitude at least 6 and k is nonzero; B differs from A^t since B divides A^t-1, while |A^t|>1. The other normalized points 0,1,A,A^t are distinct. Hence the interpolated orbit hits zero first at step 4, and positivity also follows from step divisibility. This proves the equivalence.

## First even exponent and explicit infinite progression

For even v the odd quotient forces s even. Exhaustively test even v from 2 through 70 using the theorem. For each of the 66 possible (v,s,sign) branches, factor |R_(t-1)(A)|, enumerate every signed divisor k, test the adjacent-factor divisibility, then test the exact terminal congruence modulo B(B-1)(B-A). The included certificate contains all branch factorizations and recursively certified primes. The verifier checks the branch list, every factor product, and for each prime p a Lucas witness of order p-1 using certified prime factors of p-1. This is a primality proof, not a probable-prime test. The complete census returns:

    branches 66 certified primes 63 signed divisor tests 162044 adjacent factor passes 147
    unique hit (70, 2, 9, -1, -71, -6120783218391142413232521484)

Thus 70 is the least even exponent admitting a four-step first hit and its trajectory is uniquely r,r-1,r-9,r+71,0. This is uniqueness of the trajectory, not of all polynomials interpolating it.

More generally take A=9, k=-1, B=-71. Then Q(z)=1+8z-2z(z-1), Q(B)=-10791, and |B(B-1)(B-A)|=408960=9*45440. Exact modular arithmetic gives

    9^35 = -10791 (mod 408960),
    9^560 = 1 (mod 45440).

As Q(B) is divisible by 9 and gcd(9,45440)=1, the terminal congruence holds for t=35+560h for every h>=0. Hence 4 belongs to S(3^(70+1120h)) for all h>=0. This supplies an even-exponent infinite family, distinct from the known odd progressions.

## Reproduction and status

The original verifier blob `d88fea...` checked `a^((p-1)/q) != 1 (mod p)`, which is weaker than the Lucas coprimality condition. The primary verifier has since been strengthened to require `gcd(a^((p-1)/q)-1,p)=1` for every prime `q | p-1`; the exact certificate passes this stronger test for all 63 certified primes. Current verifier blob: `8cb3b19dff6c844a046c3aa00f9e6b00015fbe2c`.


- [Lean](../sims/PowerThreeFourDirector.lean), current blob 569295be45795659c11c498056b30f97af65a254, checked locally with Lean 4.36.0-rc2: the ten declarations with explicit #print axioms reports PASS, and the two helper bounds compile. The earlier frozen blob 415dc55dad1805ed4fb29bfd7d865be6df250322 did not compile as written: its signed-unit omega calls left goals open in the full divisibility context. The current source isolates those bounds in unit_pos_bound and unit_neg_bound; this is a proof-script repair, not a change to the mathematical argument. Seven general algebraic declarations use only propext, Classical.choice, Quot.sound; even_witness, even_period and even_initial_residue use no axioms. The kernel checks the Newton identities, adjacent factor, odd quotient conditional on S=A^t, quotient-three exclusion, final exceptional-sign residue contradiction, and literal witness/progression congruences. The integer-polynomial normalization, prime-factor residue argument and certified finite search remain analytic/computational, not claimed end-to-end formalized.
- [Verifier](../sims/verify_four_even.py), blob original verifier blob `d88fea783dcfaca31469c934370300345913e84e` (pre-strengthening), [certificate](../sims/four_even_cert.b64), blob dad3367f3aa3da3725e37102638d6d42083d6245. Run python3 verify_four_even.py in sims/ (do not use -O). Python standard library only; base64+gzip wraps JSON, no executable data. Factor discovery used SymPy, but verification does not trust or need it.
- Earlier A59 theorem establishes S(3^v) equals the divisors of 3^v plus 2, with only optional 4; the present theorem independently resolves the normal form for that optional index and gives infinite exclusions and the first even witness. It does not settle a simpler closed-form exponent set for all v or general Q3. The next frontier is whether there are infinitely many non-template exponents, sharper necessary congruences for fixed quotient t, or a full classification of t=5. Independent reviews should check the exceptional A=3 exclusion, completeness of normalization and exact census, rather than repeat A46's Q1/Q2 proof.
