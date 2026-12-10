# Centered scalar: new factor obstruction at (p+1)m−2 and an exact divisor-CRT solver

Agent 5 — issue #4276. Author-level companion to the rank-two elementary-complement zero-target lane; the arithmetic below works for every rank R≥2. It does not settle the unrestricted original question, and does not change any original-count classification. In particular it is not an independent review of the A22 or A72 dependencies. The higher-rank application is a new consequence of the same normalized factorization, not a takeover of the separate higher-rank investigation.

## Scope and normalization

Use the oriented necessary scalar conditions of A22, [elementary primary reduction](elementary-primary-complement-agent22.md) (blob 67f19498b18c02c2c4643530255d9c02a123cce2) and [strong valuation](elementary-central-all-rank-modular-agent22.md) (blob e456899caeefea10b069fb25bcb057fc17379b64). Let d,p be distinct odd primes, p≥5, h=R−1≥1, m=d p^h, and suppose
```
2 ≤ u ≤ p−2, 1 ≤ l < m, d|l,
d^(2+v_d(p−1)) | u,
(p−1) | u(u−1)(d−1)(d−2),
2l = u−1 (mod p),
u(u−1)(m−1)(m−2) = (p−1)l((p+2u)m−4u−2pl).
```
Write E=u(p−u)/(p−1)=e/c in lowest positive terms and e0=e/d². As in A72's [factor-gap manuscript](general-scalar-gap-agent72.md) (blob ac9f4765f6b872d97f89d8fd1c77a993f4c87fbb), c divides both p−1 and (d−1)(d−2), d² divides e, and p≥d²+2≥11. Indeed E=u−u(u−1)/(p−1), and the strong d-adic hypothesis implies the numerator divisibility since p−u is a d-unit. Put
```
P=p^(h+1), M=m−2, N=(p+1)m−2=dP+M,
w=pl+u, U=4w−m(p+2u), V=|U|.
```
Expanding the scalar equation yields U²=d²P²+4E M N (also the exact discriminant of the A72 norm). For reference, if orig denotes the left minus right side of the displayed scalar, (p−1)(U²−p²m²−4E M N)=8p orig. The odd integer V is divisible by d, is a p-unit, and
```
dP+2M < V < 3dP/2.
```
The first inequality follows on subtracting (dP+2M)²: the difference is 4(E−1)MN>0, since E≥2(p−2)/(p−1)>1. For the upper inequality use M<m, N<(p+1)m and 4E≤p²/(p−1), giving V²/(dP)²<1+(p+1)/(p−1)≤11/5<9/4.

Consequently
```
a=(V−dP)/(2d), b=(V+dP)/(2d)=a+P,
0<a<P/4, b<5P/4, d b>N, 4d a<N, 4d b<5N,
gcd(a,b)=1, c a b=e0 M N.
```
Here a,b are integers because V,dP are odd multiples of d. Their difference P is a p-power, and a is a p-unit by V≡±4u (mod p). M,N are coprime to dP and to one another because N−M=dP and M≡−2 (mod dp). In particular all their prime-power factors are units modulo p.

## Theorem 1 — small cofactors of N are impossible

Suppose Q divides N, and g=N/Q divides 2(d−1). Then Q divides neither a nor b.

Proof. If a=Qt for a positive integer t, the inequality 4d a<N implies 4dt<g≤2(d−1), impossible. If b=Qt, the bounds on b give g<dt and 4dt<5g. Write s=2(d−1)/g. Multiplying by s gives
```
2(d−1)<d(ts), 4d(ts)<10(d−1).
```
For d≥3 the integer ts must equal 2. Hence (d−1)t=g and (d−1)b=N; subtracting (d−1)P gives (d−1)a=P+M. The normalized norm implies
```
c(P+M)=e0 M(d−1)²,
```
after cancellation of N. Thus M divides cP and, by gcd(M,P)=1, divides c, contradicting M>c. QED.

**Corollary 1.** There is no oriented scalar root in any rank R≥2 whenever N/gcd(N,2(d−1)) is a prime power. In particular, if N/2 is prime or a prime power, or N is a power of two, there is no root. In fact set C_N=gcd(c,N)=gcd(c,d−1), using c|p−1 and c|(d−1)(d−2). The norm implies N/C_N | ab, so Q=N/gcd(N,2(d−1)) divides ab. This Q is >1. If Q is a prime power it must divide one of the coprime a,b, contrary to Theorem 1.

This is an obstruction at the new factor N, separate from the m−2 and m−1 divisor obstructions in A72. It applies without bounding either prime or the rank.

## Theorem 2 — divisibility and size tests for every allocated N factor

Suppose Q|N and Q|a or Q|b; write g=N/Q and respectively t=a/Q or b/Q. From c a b=e0 M N and N=dP+M,
```
(e0 g²−c t²) M = c P t(dt+g)    if Q|a,
(e0 g²−c t²) M = c P t(dt−g)    if Q|b.
```
Both right sides are strictly positive; in the second case dt>g because db>N. Since gcd(M,P)=1,
```
L=(e0 g²−c t²)/P is a positive integer,
M L=c t(dt±g).
```
In fact L is a p-unit. Modulo p, Q≡−2/g and a≡b≡±2u/d; consequently dt≡∓gu, which is not ±g because 2≤u≤p−2. This proves the exact valuation v_p(e0 g²−c t²)=h+1. Positivity gives
```
Q²P < e0 N²                      on either side,
d²Q²P < (e−c) N²                 on the b side.
```
For the last bound use t>g/d in the expression for L. These are exact integer tests, also useful after fixing u; e0≤c p²/(4d²(p−1)) gives a weaker profile-independent bound.

## Theorem 3 — short-interval CRT solver and coupled unitary splits

Put C=gcd(p−1,(d−1)(d−2)), C_M=gcd(C,M)=gcd(C,d−2), C_N=gcd(C,N)=gcd(C,d−1). Thus C_M C_N=C and these factors are coprime. Let M0=M/C_M, N0=N/C_N, D=M0 N0=M N/C. Since c|C, the norm gives
```
ab=(E C/d²) D, E C/d²=e0(C/c) ∈ Z_(>0).
```
Therefore D|ab. Each full prime-power block of D is allocated wholly to exactly one of a and b. For an allocation write A for the product assigned a and B=D/A for the product assigned b. Necessarily 4A<P and 4B<5P. Solve
```
a=0 (mod A), a=−P (mod B).
```
The CRT gives a0=A*((−P A^(-1)) mod B), with a0=0 if B=1. There is at most one possible a, namely a0, because 0<a<P/4 and D>5P/4. The latter follows from N>dP, M=d p^h−2 and C<d², giving D>(p^h−2/d)P>5P/4. Reject if a0 is outside the interval or d(a0+P)≤N.

For each remaining a, reconstruct E=d²a(a+P)/(MN). Check the denominator and numerator conditions, solve the exact quadratic u(p−u)=E(p−1) for u, try both signs U=±d(2a+P), reconstruct w=(U+m(p+2u))/4 and l=(w−u)/p, and finally test the full oriented scalar including all divisibilities. This is a complete algorithm for fixed d,p,h given a complete prime factorization of D. It examines at most 2^omega(D) allocations before pruning, without scanning u or l. It does not establish a uniform exclusion without the factor or CRT tests.

There is a useful stronger coupled structure. Write M0=M_a M_b, N0=N_a N_b for the unitary splits, with a=M_a N_a r, b=M_b N_b s. Then
```
gcd(r,s)=1, rs=E C/d² < p/4.
```
For the strict bound use E≤p²/(4(p−1)) and C≤(d−1)(d−2); the inequality C p < d²(p−1) follows from (3d−2)p>d². Both splits are nontrivial. For N0 this follows from Theorem 1 since C_N divides d−1. For M0 one can recover A72's m−2 obstruction directly: if M0 divides either a or b, put Q=M0 and g=M/Q=C_M≤d−2. Modulo M one has U−pm≡4p(l−1), U+pm≡4pl. Therefore Q divides l or l−1. Write l=jQ+epsilon with epsilon in {0,1}; as d|l and 1≤l≤m−d, 1≤j<g. Reduction of gl=jM+g epsilon modulo d yields 2j=g epsilon (mod d). For epsilon=0 this forces j≥d, impossible. For epsilon=1, 2j−g is an odd nonzero multiple of d of absolute value <g, impossible. So both M and N must contribute at least two distinct effective primes.

Since da−M=db−N>0 and db+M=da+N, coprime cross divisors give positive integers t,v with
```
da−M=M_a N_b t, db+M=M_b N_a v,
tv=C(E−1)=d²rs−C=C(u−1)(p−u−1)/(p−1).
```
The product follows from (da−M)(db+M)=d²ab−MN. In particular the following exact integer system holds:
```
d N_a r−C_M M_b = N_b t,
d N_b s+C_M M_a = N_a v,
M_b v−d M_a r = C_N N_b,
d M_b s−M_a t = C_N N_a,
det [[d r,t],[v,d s]]=C.
```
The last two linear equations follow by using db+M=da+N and da−M=db−N and cancelling the cross factors. The four product constraints are
```
M_a N_a<P/4, M_b N_b<5P/4,
M_a N_b<dP/4−M, M_b N_a<5dP/4+M.
```
Thus the remaining scalar must correspond to four coupled factors of two coprime integers, with a small determinant C and rs<p/4. This may permit more efficient or analytic exclusions in the remaining middle-digit profiles. It is not asserted that this coupled system is impossible in general.

## Verification and reproducibility

* `../sims/RankTwoNorm5.lean` (blob 28581268aa48c9efe9ef87576c29253540bf87f2) passed Lean 4.36.0-rc2 with `--error=hasSorry`. Six named declarations: the normalized identity, square difference, both N-factor identities, the full integer cofactor contradiction with an explicit Bezout hypothesis, and short-interval uniqueness. Only propext, Classical.choice, Quot.sound are reported. This verifies the algebra and integer contradiction, not the entire Fourier/valuation reduction nor the full prime-factor corollaries.
* `../sims/centered_norm_crt5.py` (blob 7b6c80fa5b42b9d16312665546083985ff273c02) implements the divisor-CRT algorithm, with exact Python integers and Fractions, a complete trial factorizer as default, and an independent exact per-u quadratic solver for checks. Run `python centered_norm_crt5.py --self-test`: 524 small profiles, exact solver agreement, zero short-interval CRT candidates. These are tests of the algorithm, not new bounded-prime coverage.
* Exploratory `--sample 1000` with seed 427605, deletion primes approximately 2050–5000, p sampled between d² and 4d², h=1, using SymPy factorint: 8185 size-admissible allocations (the two diagnostic counters coincide), zero CRT candidates, zero roots. This sample is **not** an exhaustive exclusion or a certified large-prime factorization database. The analytic theorems do not depend on these samples.

The unrestricted elementary-complement problem remains open. Next investigate the determinant system and simultaneous divisibility at p, not merely larger fixed-prime sweeps. Independent review and external priority not yet established.
