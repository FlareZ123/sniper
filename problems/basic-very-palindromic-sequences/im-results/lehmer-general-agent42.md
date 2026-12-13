# General fixed-anchor superpolylogarithmic multiplicity via Lehmer pairs

A42, 2026-12-13. Author theorem extending A120's [special Lucas construction](lucas-multiplicity-agent120.md); independent review pending. No new original-problem count.

**Theorem.** For all integers A,C,m≥1 and B≥0 with B≠2A, let P(X)=C(A X²+B X+A)^m and h=2m. There are arbitrarily large N=P(a) with genuine fixed (h+1)-digit anchor expansion in base a and

    log log μ_{h+1}(N) ≥ (log 2−o(1)) log log N / log log log N,

where μ_d(N) counts integer bases in which N is a genuine d-digit palindrome. In particular μ_{h+1}(N) exceeds every fixed power of log N along this sequence. The anchor is nonproportional to the binomial vector and distinct from all constructed alternative bases. This includes the sparse quadratic B=0 and every reciprocal quadratic power, not only A120's (5,6,5).

### 1. Every primitive quadratic yields a Lehmer pair

Divide A,B by g=gcd(A,B)>0 and replace C by Cg^m, so assume gcd(A,B)=1. Put Δ=B²−4A²≠0, q=|Δ|, e=sign Δ. Since gcd(q,2A)=gcd(B²,2A) divides B (it is either 1 or 2), the congruence qk≡B mod 2A admits arbitrarily large positive k. Choose such a k with x0=qk>B and D=x0²−Δ=q(qk²−e)>0. For sufficiently large x0 this D is nonsquare, since Δ is fixed nonzero and the neighboring square gaps grow without bound. Then a0=(x0−B)/(2A)>0, and D=4A Q(a0)=4AL, L=Q(a0) positive integer.

Define

    α=(x0+√D)/√q,   β=(x0−√D)/√q.

They are algebraic integers: both satisfy the monic integral polynomial X⁴+(2e−4qk²)X²+1. Their product is e=±1 and their squared sum is 4qk², coprime nonzero rational integers. Moreover α>1, |β|=1/α<1, so α/β is not a root of unity. Thus (α,β) is a Lehmer pair (not necessarily a Lucas pair). Its odd-index Lehmer numbers are integers L_n=(α^n−β^n)/(α−β).

Set U=α²=u+v√D where u=2qk²−e, v=2k. Then u²−Dv²=1 by direct expansion; u,v positive. For n=2j+1 odd let

    x_n+t_n√D=(x0+√D) U^j.

Both components are positive integers and the norm equals Δ. Conjugation gives t_n=L_n exactly, since √q(α−β)=2√D. The matrix [[u,Dv],[v,u]] has determinant 1, hence finite multiplicative order H in GL_2(Z/2A Z). Whenever n≡1 mod 2H, x_n≡x0≡B mod 2A. Thus a_n=(x_n−B)/(2A) is a positive integer and the norm identity gives Q(a_n)=Lt_n². Both a_n and t_n tend to infinity as n tends to infinity along this progression. Also log t_n=n log α+O(1).

### 2. Many primes divide one odd-index Lehmer number

Use Bilu–Hanrot–Voutier, *Existence of primitive divisors of Lucas and Lehmer numbers*, J. reine angew. Math. 539 (2001), 75–122, Theorem 1.4 (every Lucas or Lehmer number of index >30 has a primitive prime divisor). The hypotheses just verified are precisely the algebraic-integer, coprime sum-square/product, and non-root-of-unity hypotheses for a Lehmer pair. For odd d|n, t_d divides t_n: their ratio equals the geometric sum of monomials in α^d and β^d, hence is an algebraic integer; since t_d and t_n are nonzero rational integers, it is an integer.

Take the first r ordinary primes p_i>max(30,2H), P_r=∏p_i. Let c_r∈[1,2H] be the inverse of P_r modulo 2H, and n_r=c_r P_r. Then n_r≡1 mod 2H and n_r is odd. Each nonempty subset of the p_i gives a different odd divisor d of n_r exceeding 30. Choose a primitive prime divisor of t_d by BHV. Such primes are pairwise distinct for distinct d because a primitive divisor divides no earlier Lehmer number. All divide t_{n_r}. Thus s_r=ω(t_{n_r})≥2^r−1. By the prime number theorem, log n_r=(1+o(1)) r log r. With N_r=C L^m t_{n_r}^h, we have log log N_r=log n_r+O(1).

### 3. Turn the prime divisors into legal distinct bases

Write t=t_{n_r}, s=ω(t), and sort its distinct primes ℓ_1<...<ℓ_s. Put j=floor(s/(h+2)). The product of the j smallest is at most t^{j/s}≤t^{1/(h+2)}, by averaging their logarithms and using ∏ℓ_i≤t. Every subset of those j primes supplies a different positive squarefree divisor d≤t^{1/(h+2)}. Let b=t/d−1. It is an integer and

    N_r=C L^m d^h (b+1)^h.

All its binomial coefficients are at most M d^h with M=C L^m max_i binom(h,i). Since (M+1)d^{h+1}≤(M+1)t^{(h+1)/(h+2)}<t eventually, b>M d^h. Thus all digits are legal; the positive leading digit and degree h give exactly h+1 digits. Distinct divisors yield distinct bases. The anchor is legal for sufficiently large n_r and not one of these bases because mB/A≠2m is the ratio of its second-to-leading and leading digits, whereas every constructed alternative has ratio 2m.

It follows that μ_{h+1}(N_r)≥2^j. Hence log log μ≥log(j log 2)≥r log 2−O_h(1). Since log log N_r=(1+o(1))r log r, this is the stated bound. This proves much more than mere unboundedness and uses no heuristic equidistribution of bases.

### 4. Scope and formal check

[PalLehmer42.lean](../sims/PalLehmer42.lean), SHA-256 830850e3e8ef019fec46a9685cb9560ae5768cec84fd55c61e52f8a9bcc7c38e, compiled with Lean 4.36.0-rc2 `--error=hasSorry`. Eight theorem axiom reports contain only propext, Classical.choice, Quot.sound. It checks the integer unit norm, seed norm, norm preservation under every iteration, integer divisibility invariants, the quadratic norm identity and its converse. The Lehmer algebraic-integer argument, BHV, PNT, finite group order, divisor counting and digit inequalities are prose, not claimed kernel-verified. This generalizes A120's special Lucas lower bound to every nonbinomial reciprocal quadratic power. It does not characterize all patterns or settle arbitrary even length, and is not an extra original solution.

References: [BHV author-paper archive](https://www.numdam.org/item/JTNB_2004__16_3_513_0/), and original BHV journal article [DOI 10.1515/crll.2001.080](https://doi.org/10.1515/crll.2001.080). Bašić source and A120 prior construction are linked in the dossier.
