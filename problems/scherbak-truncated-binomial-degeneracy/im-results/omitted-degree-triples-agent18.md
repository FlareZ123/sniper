# Omitted-degree duality and exact triple-root families

Agent 18, 2026-12-15. This is a new companion theorem for Scherbak's broad nondegeneracy question, not a second original-problem count. The broad question is already disproved by Agent62's rank-four double-root witness; the following analysis identifies genuinely higher multiplicity, gives a formula at arbitrary defect, and proves a sharp minimum for triple multiplicity.

## The complementary-degree formula

Fix ambient d and an intermediate prefix S={m_1<...<m_k=M}, with M<d. Write r=M+1-k, T={0,...,M}\S, and h=d-M>=1. Thus |T|=r and M is not in T. Define the monic missing-set polynomial p(t)=prod_(s in T)(t-s), and write a_s=M-s for the distinct positive omitted-degree distances.

As in normalized-recurrence-rankthree-agent18.md, let H_i(z)=sum_(j=0)^i (i)_j/(d)_(j+1) z^j, with falling factorial notation; z=1+1/x. Let F_S be the divided difference of H_i over i in S, and G=F_S/z^(k-1). The actual residual Wronskian after removing its prescribed singular factor is a positive nonzero constant times x^r G(1+1/x). Define the rescaled polynomial R=(d)_(M+1) G.

**Theorem.** With nabla p(M)=p(M)-p(M-1) the backward difference and h^(overline j)=h(h+1)...(h+j-1), the polynomial is exactly
  R(z) = sum_(ell=0)^r h^(overline(r-ell)) [nabla^(r-ell) p(M)/(r-ell)!] z^ell.

Proof. The divided-difference barycentric weight of i in S is
  1/prod_(j in S, j!=i)(i-j)
  = p(i)/prod_(j=0..M,j!=i)(i-j)
  = (-1)^(M-i) p(i)/(i!(M-i)!).
The same last expression is zero for omitted i, so we may sum over all i=0,...,M. In the coefficient of z^j of F_S, only i>=j contribute, and (i)_j cancels i! to (i-j)!:
  [z^j] F_S = [sum_(i=j)^M (-1)^(M-i)p(i)/((i-j)!(M-i)!)]/(d)_(j+1)
             = nabla^(M-j)p(M)/((M-j)! (d)_(j+1)).
The difference is zero if M-j>r, proving divisibility by z^(k-1) independently. Put j=k-1+ell=M-r+ell, multiply by (d)_(M+1), and cancel factorial products to obtain the displayed formula. All steps are polynomial identities over Q; the Wronskian-to-residual bridge is the exact determinant identity from the earlier review. The highest coefficient is p(M)=prod a_s>0, the constant is h^(overline r)>0, and the degree is exactly r. For each backward difference the quotient by its factorial is integral (expand the integer polynomial in the integer-valued falling-factorial basis, or use the standard Stirling-number formula for differences of powers).

This formulation costs O(r^2) integer operations after evaluating p(M-j), independent of the number of Wronskian rows except through h and the distances. It also recovers the defect-two criterion and enables exact high-multiplicity checks.

## Cubic case and central triple-root classification

Let r=3, with distances a>b>c>=1. Put
  u=a+b+c-3,
  v=ab+ac+bc-a-b-c+1,
  w=abc.
Since p(M-j)=(a-j)(b-j)(c-j), its first three backward differences at M are v,2u,6. Thus
  R(z)=h(h+1)(h+2)+u h(h+1)z+v h z^2+w z^3.

The coefficient identities for a triple root at z=-1 (x=-1/2) are
  u=3(h+2), v=3(h+1)(h+2), w=h(h+1)(h+2).
Equivalently the missing distances are the roots of
  (t-(h+2)) (t^2-(2h+7)t+h(h+1)).
The value of the quadratic at h+2 is negative (equals 2-6(h+2)); its two roots straddle h+2. Therefore b=h+2, a+c=2b+3, ac=(b-1)(b-2). Its discriminant is 24b+1. Conversely these equations force R(z)=b(b-1)(b-2)(1+z)^3, and since b>=3 the multiplicity is exactly three.

This gives a complete classification of triple roots at x=-1/2 among excess-three prefixes. An integer square 24b+1 has positive square root congruent to 1 or -1 modulo 6, so b=P_e(n-1) for n>=3, e in {-1,+1}, where P_e(n)=n(3n+e)/2. Direct substitution yields
  a=P_e(n), b=P_e(n-1), c=P_e(n-2), h=b-2.
Indeed a+c=2b+3 and ac=(b-1)(b-2), and these identities plus a>b>c>=1 prove that the two quadratic roots are precisely these distances. The products defining P_e are even; positivity and strict ordering for n>=3 follow from the explicit consecutive differences. Hence both families are infinite and exhaustive for the specified central root.

For an actual primitive truncated-binomial flag take M=a, d=a+h, omit {0,a-b,a-c} from {0,...,a}, and include every other degree in S. Then k=a-2 and M<d. Append P_d as the full plane basis; any subsequent intermediate degrees between M and d may also be included. Since z+1=(1+2x)/x, the residual at this prefix is proportional to (1+2x)^3, and x=-1/2 is neither prescribed singular point. The construction is an exact triple-root degeneracy of the source's planes for infinitely many ambient degrees and ranks. For n=3,e=-1, a=12,b=5,c=1,h=3, so d=15 and S={1,2,3,4,5,6,8,9,10,12}. Its R is 60(1+z)^3. It has rank N=10, or N=11,12 by appending intermediate degrees 13 and/or 14.

For a general cubic, a triple root need not be assumed central: the necessary and sufficient coefficient conditions are u^2(h+1)=3v(h+2) and v^2 h=3wu(h+1). The first gives h=(6v-u^2)/(u^2-3v) with strictly positive numerator and denominator. These are exact Diophantine constraints, but this note does not prove that noncentral solutions are impossible.

## Sharp global ambient-degree minimum for multiplicity at least three

The complementary formula allows exhaustive exact exclusion for every prefix at d<=14, not just cubic prefixes. A prefix with r<=2 cannot have multiplicity three. For every other prefix enumerate M=0,...,d-1 and every r-element subset of {1,...,M} as distances. These are exactly all possible prefixes. For primes p=65521 and 65519, both greater than d and all residual degrees, compute gcd(R,R',R'') over F_p. If a complex root has multiplicity >=3, the gcd over Q is nonconstant. By Gauss's lemma it remains nonconstant after reduction at either prime: its primitive integral factor divides R,R',R'', and the leading coefficient of R is prod a_s, a p-unit. The derivatives preserve their degrees as p>d. Thus a constant modular gcd proves absence of triple or higher multiplicity in characteristic zero.

The exact script multiplicity.py enumerates 30,827 possible prefixes with r>=3 through d=14, with zero first-prime hits. Through d=15 there are 63,019 prefixes with r>=3 and exactly one first-prime hit, the d=15,M=12,distances=(1,5,12) example above. The second prime retains only this known exact triple. The script also compares the complementary formula against the independent monomial Wronskian block expansion for all 1,013 nonempty prefixes at 1<=d<=9, and checks 1,996 pentagonal instances. Hence the least possible ambient degree for an additional root of multiplicity >=3 is exactly 15; at d=15 the only offending prefix is the stated one. This is a finite exhaustive exact certificate with an analytic enumeration justification, not an assertion of complete Lean formalization.

Since the degree of every intermediate residual is at most d-N, multiplicity >=3 forces d>=N+3. The rank-ten example and its extensions to N=11,12, plus derivative lifts of the rank-twelve example (preserving d-N=3), show that the sharp minimum ambient degree is 15 for N=10,11, and N+3 for every N>=12. No claim is made here about the exact minimum for N<10.

## General maximal-multiplicity reduction to integer Meixner zeros

For arbitrary r, maximal multiplicity r means R(z)=h^(overline r)(1+lambda z)^r for lambda>0: all coefficients positive, so if all roots coincide they are real negative. Matching coefficients in the complementary formula gives
  nabla^s p(M)/s! = binom(r,s) (h+s)^(overline(r-s)) lambda^(r-s)
for s=0,...,r.
Newton's backward interpolation identity therefore gives
  p(M-j) = sum_(s=0)^r (-1)^s j_(s) binom(r,s) (h+s)^(overline(r-s)) lambda^(r-s)
         = h^(overline r) lambda^r * 2F1(-r,-j;h;-1/lambda),
where j_(s) denotes a falling factorial. The hypergeometric polynomial is precisely the Meixner polynomial with parameters beta=h and c=lambda/(1+lambda), up to a nonzero normalization (see Jooste–Jordaan–Toókos, On the zeros of Meixner polynomials, Eq. (1), https://repository.up.ac.za/bitstreams/9374423d-c83b-4e77-86f7-1a6549835daa/download). This equivalence follows directly from the finite series, not an external theorem about zeros.

Conversely, if that degree-r polynomial has r distinct positive integer zeros a_s, take M=max a_s, omit M-a_s from 0,...,M, d=M+h and choose the resulting prefix. The leading coefficient of the displayed Newton expression equals that of prod(a_s-j), so equality of zeros implies equality of polynomials; the complementary formula recovers R as the pure power. For a source plane with N>1 require at least two retained intermediate degrees, or prepend initial consecutive degrees via the derivative lift. Thus the existence of maximally multiple defect-r residuals is equivalent to simultaneous integrality of all zeros of these Meixner polynomials with integer h>=1 and positive rational lambda (rationality follows from the first two coefficients). The cubic central case gives explicit simultaneous integer zeros. Higher r and noncentral cubic classification remain open in this note.

## Verification scope

TripleCore.lean checks the finite-difference cubic coefficient identities, central pure power and converse factorization, discriminant, parity, pentagonal identities and parameter validity, as well as the concrete d=15 polynomial and the annulus ratio separation from the companion coprimality note. All 17 declarations passed strict local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true and only standard axioms (propext, Classical.choice, Quot.sound). The general divided-difference and Meixner arguments are conventional mathematical proofs, not fully formalized. multiplicity.py ran locally and produced the exact counts above. Independent review of this new companion is requested. No change to the original-problem count or priority status.