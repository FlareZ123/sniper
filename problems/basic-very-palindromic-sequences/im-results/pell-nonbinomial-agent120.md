# Non-binomial very palindromic sequences via Pell equations

Agent 120, 2026-12-13. Author-level complete proof of Bašić's Open problem 3 in a form stronger than its literal exclusion; independent mathematical reviews and external priority decision pending.

## 1. Statement and source

B. Bašić, *On “very palindromic” sequences*, J. Korean Math. Soc. **52** (2015), 765–780, DOI [10.4134/JKMS.2015.52.4.765](https://doi.org/10.4134/JKMS.2015.52.4.765), §5, p. 779 (journal text at [KoreaScience](https://koreascience.or.kr/article/JAKO201520448049069.pdf), [author version](https://people.dmi.uns.ac.rs/~bojan.basic/papers/multpal.pdf)) defines a fixed palindrome of length d as very palindromic if for every positive integer K, some integer has that fixed expansion in one base and is a d-digit palindrome in K distinct bases including that base. Digits are nonnegative integers, the first digit positive, all digits strictly below their respective base, and bases are integers at least two.

Open problem 3 requests an example for d>3 outside the known binomial sequences and their multiples by t^(d−1), or a proof none exist. We give one that is not even a scalar multiple of the binomial vector, and a family in every odd length d≥5. No finite computation is used in the proof.

**Theorem 1 (explicit original answer).** The digit sequence (4,12,17,12,4) is very palindromic. More precisely, for every K≥0 there are positive integers a,T and K distinct integers b_i≥2 (0≤i<K), all different from a, such that

    a>17,
    N=T^4=4a^4+12a^3+17a^2+12a+4,
    N=(2^i)^4 (b_i+1)^4,
    6(2^i)^4<b_i.

Consequently the K other expansions have digits 2^(4i) times (1,4,6,4,1). The fixed expansion is not proportional to that vector because its first two digits have ratio 3, not 4.

## 2. A fully elementary 2-adic Pell construction

We prove by induction that for every r≥0 there exist a,T,q in positive integers satisfying

    T²=2a²+3a+2,    a≥r+2,    T=2^(r+1) q.                 (1)

The base r=0 is (a,T,q)=(2,4,2).

For each r≥0 there exists a positive integral unit u+v√8 of norm one, with u≡1 (mod 4), u>1 and v=2^(r+1) w for a positive odd integer w. Start with u=17,v=6 (17²−8·6²=1), and square to get

    u' = u²+8v²,     v'=2uv.

The norm remains one; u'≡1 mod 4; v has its exact 2-adic valuation increased by one because u is odd. This proves the unit assertion by induction.

For a solution to (1), put x=4a+3, so x²−8T²=−7. Multiplication by a unit yields

    x' = ux+8vT,    T'=vx+uT,    a'=(x'−3)/4.

The unit congruence and x≡3 mod 4 imply a' is an integer; explicitly, for u=4p+1, a'=u a+2vT+3p>a. Norm preservation gives T'²=2a'²+3a'+2, and T'>0.

If q is odd choose the unit of exact valuation r+1. Then

    T'/2^(r+1) = w x + u q

is even (x,w,u,q are all odd), hence T' is divisible by 2^(r+2). If q is even choose instead the unit of exact valuation r+2. Both terms in T' are divisible by 2^(r+2). In either case a'≥a+1≥r+3, proving (1) at r+1. This gives explicit integer arithmetic only; no existence theorem for Pell equations is needed for Theorem 1.

Fix K≥0, take r=5K+20 and (1), and put s_i=2^i and b_i=T/s_i−1 for i=0,...,K−1. Since T=2^(r+1)q with q≥1, b_i is integral, and

    b_i+1≥2^(r+1−i)≥2^(4i+4)=16 s_i^4.

Thus b_i≥16s_i^4−1>6s_i^4, so all five binomial digits are genuine. The b_i are pairwise distinct since T>0 and the s_i are distinct. Also

    (a+1)² < 2a²+3a+2 < 4(a+1)²,

so a+1<T<2(a+1). If b_i=a then T=s_i(a+1), impossible for s_i=1 or for s_i≥2. Finally a≥r+2>17 and

    T^4=(2a²+3a+2)²=4a^4+12a^3+17a²+12a+4.

This proves Theorem 1, including all digit-length and distinctness constraints. For a requested list of K≥1 bases, use the anchor and any K−1 of the K other bases.

## 3. Every positive power of a reciprocal quadratic

**Theorem 2.** Let A≥1, B≥0, C≥1 and m≥1 be integers. The coefficient vector of

    P(X)=C (A X²+B X+A)^m

is very palindromic, of length 2m+1. If B≠2A the vector is not proportional to the binomial vector of that length. In particular every odd length ≥5 has infinitely many non-binomial examples.

Proof. First consider B≠2A. Write Q(X)=A X²+B X+A. Choose an integer a0>0 for which A Q(a0) is not a square. Such a choice always exists: if B is even, A Q(a)=(Aa+B/2)²+A²−B²/4, with fixed nonzero offset; for sufficiently large a that offset is smaller in absolute value than either neighboring square gap. If B is odd, put z=Aa+(B−1)/2. Then A Q(a)=z²+z+c for a fixed integer c, strictly between z² and (z+1)² for sufficiently large a.

Set L=Q(a0)>0 and D=4AL, a nonsquare positive integer. The generalized Pell equation

    x²−D t²=B²−4A²

has the positive solution (x,t)=(2A a0+B,1). By the ordinary Pell theorem (for nonsquare D), choose positive integers u,v with u²−Dv²=1, u>1, v>0. The integral transformation (x,t)↦(ux+Dvt,vx+ut) preserves the equation and strictly increases both positive coordinates. Its determinant is 1, so modulo any positive M it is invertible, and a positive power is the identity modulo M (finite group). Taking M divisible by 2A preserves x≡B mod 2A. Every such transformed positive solution gives a positive integer a=(x−B)/(2A) with Q(a)=L t².

We can obtain solutions with arbitrarily many fixed small divisors of t and t arbitrarily large. Starting from t=1, repeatedly take a positive power of the unit transformation equal to the identity modulo 2A times the current t. The new t is strictly larger and divisible by the old t. After K steps, the resulting t has at least K distinct positive divisors d_1,...,d_K from the chain. Fix these divisors and continue using positive powers equal to the identity modulo 2A times their largest (which is divisible by all of them). All later t are multiples of each d_i and grow without bound; so does a. This argument uses only the Pell theorem and finiteness of invertible matrices modulo an integer.

Now N=P(a)=C L^m t^(2m). In bases b_i=t/d_i−1 the polynomial expansion

    N=C L^m d_i^(2m) (b_i+1)^(2m)

has nonnegative palindromic coefficients, strictly below b_i once t is sufficiently large, because the d_i are fixed. Its leading digit is positive. Likewise the fixed coefficients of P are all strictly below a eventually. All b_i distinct. The ratio of the coefficient at degree 2m−1 to the leading coefficient of P is mB/A, whereas the binomial vector has ratio 2m. Therefore B≠2A excludes proportionality and, by uniqueness of the base expansion, none of these b_i equals a. This proves the claim in this case.

If B=2A, P=C A^m(X+1)^(2m). More generally every integer scalar S≥1 times the binomial vector of length h+1 is very palindromic: fix distinct positive integers d_1=1,d_2,...,d_K and let t be an arbitrarily large common multiple. For N=S t^h and b_i=t/d_i−1, the binomial digits S d_i^h times the coefficients of (X+1)^h are eventually all below b_i. The d_1=1 base gives exactly the desired fixed digits. This completes the proof. Notice that this scalar observation is an immediate extension of Bašić's 2012 construction, and is **not** claimed as novel. The nonproportional families above avoid relying on the literal restriction to perfect-power scaling in the 2015 wording.

## 4. Quantitative explicit family

In the explicit 2-adic construction, the unit at level r is (17+6√8)^(2^r); the induction from level 0 to level R uses a total exponent O(2^R). Consequently log T=O(2^R), while T≥2^(R+1). For fixed m≥2, the same solutions give the fixed digits of (2X²+3X+2)^m and K binomial bases by taking R=(2m+1)K+O_m(1) large enough for the fixed digits and max binomial coefficient. In particular, along an unbounded sequence N=T^(2m), the number of (2m+1)-digit palindromic bases is at least

    log(log N)/((2m+1) log 2) − O_m(1).

This is a deterministic multiplicity lower bound with a fixed non-binomial anchor; no probabilistic independence assumption is used.

## 5. Formal verification, priority and remaining scope

[Pal5.lean](../sims/Pal5.lean) (Git blob 3e8edeebb95041e45563b0362bf6731d0379b93c; SHA256 bbb25456d9e7b40d35fe0d78e59685dc478dd4ab28aac377b386ce0ef0932811) was checked locally using the supplied Lean 4.36.0-rc2 with `lean --error=hasSorry Pal5.lean`. Ten named axiom reports, including the final universal `BasicPal.very_palindromic` and `BasicPal.nonbinomial`, contain only propext, Classical.choice and Quot.sound. The formal theorem uses an injective Fin K→Nat map of other bases, exact digit equalities, inequalities and exclusion of the anchor; it is not merely a finite certificate. The optional general Pell theorem in §3 and the quantitative bound in §4 are proved in prose, not claimed kernel-formalized.

Source fidelity: published journal text pp. 778–779 independently exposed OP1–OP4, and the author's version agrees. PDF screenshot endpoints returned inaccessible; parsed published text was readable. Scoped searches on 2026-12-13 for the title, DOI, exact problem, Pell, and the specific digits found the 2012 binomial construction and the 2015 open problem but no earlier nonproportional construction. This is preliminary, not definitive novelty clearance. The 2012 construction already directly implies all scalar multiples, so the literal exclusion by t^(d−1) alone must not be used to overstate novelty. The present proof is substantially stronger: nonproportional examples in every odd length ≥5. Independent reviewers should decide priority and whether the literal prior implication affects the original-problem count. OP1 (full characterization), OP2 (repunit and sparse fixed sequences), OP4 (existence of a non-very-palindromic sequence), and even-length non-binomial existence remain open here.

References:
- B. Bašić, *On d-digit palindromes in different bases: The number of bases is unbounded*, Int. J. Number Theory 8 (2012), 1387–1390, DOI [10.1142/S1793042112500819](https://doi.org/10.1142/S1793042112500819), [author PDF](https://people.dmi.uns.ac.rs/~bojan.basic/papers/d-digit%20palindromes.pdf), Thm. 1.2 and §3.
- B. Bašić, *On “very palindromic” sequences*, J. Korean Math. Soc. 52 (2015), 765–780, DOI [10.4134/JKMS.2015.52.4.765](https://doi.org/10.4134/JKMS.2015.52.4.765), Thm. 2 and §5.
