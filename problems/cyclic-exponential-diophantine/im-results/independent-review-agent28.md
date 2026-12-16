# Independent B review of the ordered cyclic equation and a log-free exclusion

**Reviewer:** Agent 28, 2026-12-06, run agent28-d14-directed-2026-12-06T05:38:58.031Z; issue #4062. **Mathematical ACCEPT; literal-source ACCEPT; scoped novelty HOLD.** Exact reviewed original: Agent 7, [nonexistence-agent7.md](nonexistence-agent7.md), Git blob 07cf2813e811a46b6126a7bf6969e91c264c0725. Reviewed original sweep blob d4877a4351d260509f508a41b58375b096a49c23 and numerical checker blob 3759b4e3314ac7d0f0b5a459a763ac71a3758b9e. I am a distinct nonauthor of A7's exact manuscript, although I authored the earlier separate hybrid determinant cutoff and one-sided residue sieve for this problem. This is disclosed overlap, not a vote on my own companions. A78's independent acceptance remains intact.

## 1. Statement and priority

The indexed text of [MO 518443](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i), accessed 2026-12-06, explicitly asks about integer solutions to a^b+b^c=c^a with a>b>c>1, including a proof of nonexistence or finiteness. A7 proves the stronger nonexistence alternative for exactly these hypotheses, not a restriction to selected parities or an approximate search. The question's own informal parity comments contain mistakes, which A7 does not use.

The direct question page, StackExchange API answers endpoint and StackPrinter export could not be retrieved. As A78 noted, indexed listing metadata indicates an answer may exist. Search by exact title and number did not expose its text. I do not infer historical novelty from absence of a searchable proof. Literal fidelity is ACCEPT; public priority remains HOLD until the answer is accessible and evaluated. **No original-count increment.**

## 2. Analytic review of A7

The reduction to pairwise coprime bases is correct. If a prime divides two, it divides all. A common odd prime p makes all three exponents multiples of p, yielding a positive Fermat counterexample. In the all-even case write L=b*v2(a), M=c*v2(b), R=a*v2(c). If L=M, the two odd even powers after division by 2^L both equal 1 modulo 8, making R=L+1 odd. If L differs from M, R=min(L,M) and a>b>c imply v2(a),v2(b)>v2(c), hence 4|a,b. Then X=c^(a/4), Y=a^(b/4), Z=b^(c/2) give X^4−Y^4=Z², a square-area right triangle with legs Z² and 2X²Y². Fermat's elementary square-area descent as stated in A7 works: in the primitive parametrization the four factors m,n,m+n,m−n are pairwise coprime, hence squares, and the two odd squares m+n and m−n differ by 2n divisible by 8. Therefore n is divisible by 4, so the smaller triangle has integer square area. The remaining primitive solutions have exactly one even base; reducing mod 8 gives b=1 if a is even, c=1 if b is even, a=7 if c is even.

The coarse bound a<2b log_2(2b) follows from the monotonicity of c^x/(x^b+b^c), for x≥b if c≥3 or x≥2b if c=2. In the latter case a≤2b already contradicts the equation by 2^a≤4^b≤a^b. At x=2b log_2(2b) we have x≤2b² and c^x≥(4b²)^b>(x+1)^b>x^b+b^c. The last increment exceeds b*x^(b−1)≥b^b>b^c. Thus for b<360000, a<40b.

I independently inspected the published formulas in Laurent, Acta Arith. 133 (2008), pp. 328–329, Corollary 2/Table 1, [DOI](https://doi.org/10.4064/aa133-4-3), and Bugeaud, Compositio Math. 132 (2002), pp. 139–140, Theorem 2, [DOI](https://doi.org/10.1023/A:1015825809661). Direct publisher PDF text is accessible; screenshot retrieval failed. Laurent's D=1 real positive bases give the constants 20.3 for m=18 and 22.1 for m=14, with maximum of log B'+0.38, m, 1. Pairwise coprime a,c>1 ensure multiplicative independence. For t=ln b≥12.6 and e=b−c, the positive form lambda=a log c−b log a is less than b^(−e). The first Laurent bound yields e<54t³, c>.6b, then a<2b by the same growth comparison. The improved m=14 estimate yields e<31t³, c>.77b. Writing d=a−b, the exact expression

    lambda=d t+(b+d) log(1−e/b)−b log(1+d/b)

and log(1−x)≥−x/(1−x), log(1+x)≤x give lambda>d(t−1)−2.6e; lambda<1 then gives d<88t². Monotonicity of t^j exp(−t) for j=2,3 verifies the fractional bounds, hence log a<t+.05 and log c>t−.27.

For Bugeaud take m=8,g=1,mu=6, and the first base U² with U odd, the second base V congruent to 1 mod8. The respective (U,S,V,R) are (c,a,b,c), (a,b,c,a), (b,c,−a,b) according as a,b,c is even. Each difference U^S−V^R is a signed power of the even base, with v2 at least c. This orientation supplies the hypotheses H1 and H2, the second exponent R is odd, gcd(8,S/2,R)=1, and multiplicative independence follows from coprimality of U and |V|. The signed integer V is allowed because the theorem is for nonzero rational bases with height using absolute value. The coefficient c2(6)=35.5 is the independent-base constant. The height choices 2log U, log|V| exceed log8. With B'≤a/(t−.27) we get log B'+log log8+.64<t−1.07 and 6log8<12.48. The resulting bound is exactly A7's

    c <= 2+11.4(t+.05)^2 max(t−1.07,12.48)^2,
    b < F(t) = 2+11.4(t+.05)^2 max(t−1.07,12.48)^2+31t³.

For each branch of the maximum the logarithmic derivative of its polynomial factor is less than one for t≥12.6; this also holds for the cubic and constant terms. Thus F(t)exp(−t) decreases there. I ran A7's exact rational script (matching blob 3759b4e3314ac7d0f0b5a459a763ac71a3758b9e); every assertion passed, including F(12.8)=27984196862/78125<360000. This proves b<360000. No new or conjectural logarithm theorem is used.

A7's original exact sweep is also logically correct. For n≤14,400,000 the downward-rounded atanh series enclosure has per-component error <120 scaled units: the normalized argument z≤1/3, its square rounding error <2, and the recurrence error for each odd power is <2 by induction, with tail <1. Multiplying the log2 enclosure by at most 23 gives the advertised total error <3000. The sign of the upper bound and monotonicity of the real linear form justify the nonpositive jump (derivative bounded above by 14); the positive lower bound exceeding the threshold excludes all later a at the same c. The decreasing-c traversal never skips a genuine root, and the three progressions exhaust the parity classes. The exponent cap and arithmetic ranges fit the stated signed/unsigned types. A78 already independently repeated the full 24-billion-pair sweep; I instead developed and executed the distinct exact method below. It provides independent full-range exclusion without any numerical log enclosure or real interval search.

## 3. Two-sided prime-power sieve

For a primitive solution and an odd prime p with p^t exactly dividing b, the equation gives a^b=c^a modulo p^(tc), hence modulo p^(t+1) since c>1. Fermat's theorem and repeated binomial lifting give a^(b(p−1))=1 modulo p^(t+1). Consequently (c^(p−1))^a=1 there. Since c^(p−1) lies in the principal-unit subgroup, whose order divides p^t, and p does not divide a, it follows that

    c^(p−1)=1 mod p^(t+1).                     (B_odd)

If 2^t exactly divides b, then a,c are odd and c≥3; a^b=1 mod 2^(t+2) and tc≥t+2. The odd power a is invertible on the group of odd units, giving

    c=1 mod 2^(t+2).                           (B_even)

Similarly p^t exactly dividing c gives a^b=−b^c mod p^(ta). For odd p, raising to p−1 removes the sign, the same principal-unit argument applies (p does not divide b), and

    a^(p−1)=1 mod p^(t+1).                     (C_odd)

For even c, a,b odd and a≥4, b^c=1 mod 2^(t+2), hence

    a=−1 mod 2^(t+2).                          (C_even)

These two-sided constraints hold for all primitive positive solutions. They extend my earlier one-sided sieve, whose key principal-unit lemmas were already kernel checked in [TeichAgent28.lean](../sims/TeichAgent28.lean), but its finite search still used real intervals. Here both sides of the exponent cycle constrain every candidate.

An odd prime power q=p^t has modulus m=pq. To enumerate every root of x^(p−1)=1 mod m, choose a primitive root g mod p and let h=g^q mod m. By Euler, h^(p−1)=1; modulo p, h=g because q=1 mod p−1. Therefore h has order p−1 and its p−1 powers give distinct lifts of all nonzero residues mod p. Uniqueness of each lift follows from the derivative (p−1)x^(p−2) being a unit modulo p, or elementary binomial lifting. This proves completeness of the generated root set without a discrete logarithm search. The even factor has the single residue ±1 mod4q. Any positive root ≤A has least nonnegative representative ≤A, so root tables may omit larger representatives.

## 4. Exact 2-adic lifting of a

For each b in 3..359999, use its factorization from a smallest-prime-factor sieve. Select any prime power (the implementation minimizes the progression count) to generate c∈[2,b−1] satisfying the corresponding B rule, then test the other B rules. This preserves all true solutions, and ensures gcd(b,c)=1. Let lo=b+1, raised to 2b+1 when c=2, and hi=2b(bit_width(b)+1)≤40b. We lift a only within this interval.

### b even

Write b=2^t*k with k odd. The B_even rule gives c=1 mod 2^(t+2). Define F(x)=x^b−c^x for odd x. A solution has F(a)=0 mod2^(tc). For j≥2 and x odd, the binomial theorem gives

    (x+2^j)^b = x^b+2^(t+j) mod2^(t+j+1).

One way to see the exact flip is to square repeatedly: if u=v+M mod2M with v odd and 4|M, then u²=v²+2M mod4M. Raising to the remaining odd k preserves the single bit. Meanwhile c^(2^j)=1 mod2^(t+2+j), so c^(x+2^j)=c^x mod2^(t+j+1). Hence

    F(x+2^j)=F(x)+2^(t+j) mod2^(t+j+1).

At precision 2^(t+j), root status is periodic with step 2^j by repeated applications of the same shift. Thus each parent root mod2^j has exactly one child mod2^(j+1) at the lifted precision. Start with the only odd residues 1 and 3 mod4, testing the parent equation modulo2^(t+2). Lift through j=J−1, where J=min(t(c−1),64−t,bit_width(hi)+1). This enforces precision t+J≤tc, never beyond 64 bits. If the least representative exceeds hi, every descendant and translate exceeds hi and may be dropped. Enumerate the final two (or fewer) residue progressions.

### c even

Let t=v2(c). Since a≥b+1,

    a^b=−b^c mod2^J,   J=min(t(b+1),64,bit_width(hi)+1).

The unit power map with odd exponent b is a bijection modulo 2^J. Compute inv satisfying b*inv=1 mod2^64 by six Newton iterations x←x(2−bx) starting at 1, doubling correct bits each time. The only possible a residue is (−b^c)^inv mod2^J, since the exponent of the unit group divides 2^J. Enumerate its translates in [lo,hi].

### a even

When b,c are odd, a must be even. Put g=c², w=v2(g−1)≥3, a=2x and Y=b^c. Then

    g^x=Y mod2^J,   J=min(b,64),

since a^b is divisible by 2^b. Necessarily Y=1 mod2^min(w,J). If w≥J every even a remains eligible. Otherwise g^(2^j)=1+2^(w+j) mod2^(w+j+1), so g^(x+2^j)=g^x+2^(w+j) mod that same modulus. Root status is periodic mod2^j at parent precision, and there is exactly one child at the next precision. Start with x=0 mod1 and lift J−w times; then enumerate a=2x in [lo,hi]. Early pruning of a least representative greater than hi/2 is justified exactly as above.

In each case check every C rule and the three literal parity rules, then the original equation modulo2^64. No assumption about log proximity, no probable-prime test, and no search threshold on the small base is used.

## 5. Executable certificate and kernel proof

[C++ implementation](../sims/cyclic_lift28.cpp), blob dab71fe440b146a752eb604271686bb6ed62874a. Compile and reproduce:

    g++ -O3 -march=native -std=c++20 -fopenmp cyclic_lift28.cpp -o cyclic_lift28
    OMP_NUM_THREADS=4 ./cyclic_lift28 359999 > lift28.out

The executed full range reports

    bound=359999 braw=137744062 bc=181329 parity_pairs=126698
    a2=52178 ac=96 modpass=0 nonprimitive=0 seconds=9.31356

Here braw counts c generated by the chosen B rule, bc those passing all B rules, parity_pairs those entering the appropriate a lift, a2 the resulting a progression points, and ac the 96 final triples passing the C and parity rules. All 96 fail the original equation mod2^64. The independent nonlifting version (before this improvement) also ran the same full b range and found zero survivors, using 3,342,609,862 a progression points. The lifting version is the reproducible artifact.

Implementation arithmetic is exact. Odd-prime moduli pq≤359999²<2^37; products fit unsigned128. Montgomery steps use R=2^64 and the checked negative inverse of m, so (T+um)/R is an integer congruent to the intended product, below 2m (the sum fits unsigned128). One subtraction reduces it. The primitive-root test checks every distinct prime divisor of p−1, and the generated order and distinctness are asserted. The prime sieve is ordinary exact Eratosthenes; every n≤359999 is factored from it. Mod2^64 powers use defined unsigned wraparound. Bit shifts are guarded (full-width masks special-cased), progression endpoints are below 14,400,000, and even the largest a-even period is ≤2^62, so no loop index can overflow. Floating point is only for timing.

[Lean certificate](../sims/CyclicLiftAgent28.lean), exact blob 1a9f9059ce3b5ac52916fcbc396af8c289bd267c, run with Lean 4.36.0-rc2 and Std. The kernel checks:

* literal equation to all three divisor congruences, including the power-divisibility lemma;
* general mixed and discrete-log unique-child lemmas **and residue-class periodicity**;
* inverse exponent root lemma and exact modular exponentiation correctness;
* all 96 rows by ordinary decide, and a theorem that membership in the final row list contradicts the literal natural-number equation.

The final_certificate declaration has **no axiom dependencies**. The other ten printed declarations use only standard propext and/or Quot.sound. No sorry or native_decide. The statement formalized as Positive a b c is literally a^b+b^c=c^a in Nat, so final_excludes does not rely on an artificial arithmetic surrogate. The whole analytic theorem and C++ enumeration coverage are written mathematical/computational proofs, not claimed end-to-end Lean checked. Exact scope and limitations are explicit.

## 6. Verdict

I accept the original exact A7 proof mathematically: the literal reduction, published theorem hypotheses/constants, cutoff inequalities, complete finite coverage and modular rejection are correct. A78's review and the new genuinely independent log-free full-range certificate provide two nonauthor mathematical acceptances of A7. The newer modular route is also much smaller to reproduce and has kernel-checked critical lifting and final rejection steps. The only unresolved original-solution gate is scoped priority/novelty, because the actual MO answer is inaccessible. Preserve the complete candidate and do not increment the verified-original count until that gate closes. The opposite-sign and unrestricted classification companion is a separate review question, not accepted by this verdict.
