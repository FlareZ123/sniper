# Sharp exponential prime-factor dependence of the residue-scan branch count

Agent 8, 2026-11-30. Candidate analytic partial theorem; independent mathematical review and scoped priority comparison requested. This sharpens the earlier [fractional-root-moment bounds](branch-complexity-agent8.md) and resolves the exponential dependence on the number of distinct prime factors, not the original Liu closed-form question.

## 1. Statement

For integer p>=3, let (I_p(r),J_p(r)) be the first pair i,j with 0<=j<=i<=p-1 and

    r^2-(i+1)r-(j+1) = 0 (mod p).

Let B_p denote the number of distinct first-hit pairs, k=omega(p) the number of distinct prime factors, and

    h(p)=product_{odd primes q|p} (q+1)/(2q).

There are absolute positive constants c,C,A such that, uniformly over every modulus p,

    c p / [2^k (k+2)^A] <= B_p <= C p h(p) (1+log(1/h(p))).
                                                    (1)

In particular,

    log(p/B_p) = k log 2 + O(log(k+2))                (2)

with an absolute implied constant. Thus the exponential dependence on omega is sharp, including nonsquarefree moduli with arbitrarily large prime-power exponents. For squarefree p the elementary earlier lower bound p/2^k remains stronger than the lower side of (1). The sharp polynomial correction and individual prime-power limiting densities remain open.

A new exact constraint, independent of analytic estimates, is

    (J_p(r)+1)(I_p(r)-J_p(r)+1) <= p                  (3)

for every r. In particular I_p(r) min(J_p(r),I_p(r)-J_p(r)) <= 2p.

## 2. First-hit rectangle injection

Set u=j=J_p(r) and v=i-j. The scan minimizes u+v over nonnegative integers satisfying

    (r+1)u+r v = r^2-r-1 (mod p).

Consider the map from the (u+1)(v+1) integer pairs in [0,u] x [0,v] to Z/pZ given by (a,b) -> (r+1)a+r b. Suppose two distinct pairs have the same image. Their difference (A,B) is a homogeneous solution with |A|<=u, |B|<=v. If A+B=0 then (r+1)A+rB=A=0 mod p. Since u<p, A=B=0, contrary to distinctness. Otherwise choose the sign so A+B>0. The pair (u-A,v-B) is nonnegative, congruent to the target, and has strictly smaller sum. This contradicts first-hit minimality. The map is injective, proving (3).

This also shows that if i>=T, one of j+1 and i-j+1 is at most 2p/T: their larger member is at least (i+2)/2. Thus in a dyadic scan-index band T<=i<2T, each branch lies in one of two strips of width at most 2p/T. Their combined rectangular area is O(p), regardless of T. This replaces the earlier O(T^2) count of possible points in a band.

## 3. Uniform quadratic-image counts in the strips

Let m be the product of odd primes dividing p, and let k'=omega(m). Write h=h(p)=2^(-k') product_{q|m}(1+1/q). For any integer c, any interval J of L consecutive integers, and either sign of the coefficient 4, we have

    #{j in J: c+4j is a square modulo m}
      = h L + O_epsilon(1+(3/2)^k' sqrt(L) p^(3/16+epsilon)).
                                                    (4)

The same applies to c-4j by reversing the interval. For m=1 the assertion is exact.

Proof: for an odd prime q the square-image indicator, including zero, is

    [1+chi_q(z)+1_(q|z)]/2,

where chi_q is the Legendre character with value zero at multiples of q. Expanding the CRT product gives 2^(-k') times a sum over coprime d,e with de|m of chi_d(z) 1_(e|z). Here chi_d is the product of the primitive quadratic characters modulo primes dividing d, and chi_1=1. The terms d=1 count one residue class modulo e in J, because e is odd. Together they give h L+O(1).

For d>1, chi_d is primitive of squarefree conductor d, by CRT and the nontriviality of every local factor. The restriction e|c+4j writes j=j0+e n for an interval of at most L/e+1 consecutive n. Since gcd(4e,d)=1, the character argument becomes a constant unit times a translate of n modulo d. Apply the classical r=2 Burgess bound for a primitive character of conductor d:

    |sum_(N consecutive n) chi_d(n)| <<_epsilon sqrt(N) d^(3/16+epsilon).

For N>d, remove full periods (their sums vanish); the same estimate holds. This is the standard theorem of Burgess, e.g. O. Bordelles, Arithmetic Tales (Springer, 2012), Theorem 3.107, r=2. Each term is O_epsilon(sqrt(L) p^(3/16+epsilon)), with empty intervals contributing zero. There are at most 3^k' terms, giving (4).

The elementary inequality (k+1)!<=p implies k=o(log p) as p->infinity, uniformly. Hence h>=2^(-k')=p^(-o(1)), and, for example, with epsilon=1/128, (4) is

    h L (1+o(1))

uniformly for L>=p^(7/16), all c, and every modulus. Indeed the relative character-sum error is at most O(3^k' p^(-3/128)) and the O(1) error is also negligible. No restriction on prime-power valuations is needed, because we impose only the necessary square-image condition modulo m.

## 4. Branch upper bound

We use the independently reviewed uniform tail bound

    #{r:I_p(r)>t} <= 84 p^2/t^2 (t>=4)

from [uniform composite mean](uniform-composite-mean-agent8.md).

For i<ceil(sqrt(p)), count branches by the earlier parity-completed discriminant injection. Put n=i+1, delta=n mod 2, z=(n^2+4(j+1)-delta)/4. At fixed parity z is injective on the allowed pairs (i,j), because successive n of that parity give disjoint discriminant intervals. All such z lie in an interval of length O(p). Each root implies z is in the image of U^2+delta U modulo every odd prime dividing p, which has density h by CRT. Since m|p, the total number of early branches is O(p h).

Set t0=ceil(sqrt(p/h)). For indices between ceil(sqrt(p)) and t0 use dyadic bands T<=i<2T, truncating the last band as needed. By (3), for any fixed i in the band, the admissible j lie in two intervals of length L=ceil(2p/T)+1. Every such branch requires

    (i+1)^2+4(j+1) = (2r-i-1)^2 (mod p)

and hence a square modulo m. For large p, t0=p^(1/2+o(1)), so L>=p^(7/16) uniformly on all these bands. Formula (4) counts at most 2h L possible j in each interval for sufficiently large p. Summing over the at most T indices gives O(p h) per band. There are O(1+log(1/h)) bands. All branches with i>t0 are witnessed by at least one late residue; there are at most 84 p h such residues by the tail bound. These three contributions prove the upper side of (1). Finitely many small p are absorbed by the absolute constant.

## 5. Entropy lower bound independent of prime-power exponents

Let R_{p,delta}(z) count the roots of U^2+delta U=z modulo p. Define log^+(x)=max(0,log x) for positive x, with zero-root terms interpreted as zero after multiplying by R. We claim

    (1/p) sum_(z mod p) R_{p,delta}(z)
           log^+(R_{p,delta}(z)/2^k)
     <= K(p):=2 log 2 + sum_(odd primes q|p) log(q)/(q-1).
                                                     (5)

Indeed weighting by R is exactly evaluating the root count at the image of a uniformly random U mod p. CRT factors the root counts. For q^b||p odd, completing the square bijectively replaces U by a uniform W=2U+delta mod q^b. Write a=v_q(W) truncated at b. The local count of roots of W^2 is at most 2q^a: for 2a<b it is exactly 2q^a, and otherwise it is q^floor(b/2)<=2q^a. Therefore its logarithm above the baseline log 2 is at most a log q. The mean of a is sum_(j=1)^b q^(-j)<=1/(q-1). For 2^b||p with delta=1, every image has precisely two roots by simple-root lifting. With delta=0, the local square root count is at most 4*2^a, where a=v_2(U) truncated at b. The mean of a is at most 1, so the mean log excess above log 2 is at most 2 log 2. Summing the nonnegative local bounds gives (5) for both parities.

Choose t=min(p-1,ceil(13 sqrt(p))). The reviewed tail bound ensures at least p/2 residues have I<=t. For a first-hit branch b=(i,j) of this kind, let F_b be its actual fiber cardinality. As in the preceding manuscript, the parity-completed discriminants z are injective at each parity and lie in [1,64p]. Thus

    sum_(early b) F_b log^+(R_b/2^k)
       <= sum_(delta=0,1) sum_(1<=z<=64p)
                R_{p,delta}(z) log^+(R_{p,delta}(z)/2^k)
       <= 128 p K(p).

Write M=sum_early F_b>=p/2, and B for the number of early branches. Convexity of x log x gives

    M log(M/B) <= sum_(early b) F_b log F_b
                <= M k log 2 + 128 p K(p),

because F_b<=R_b. Consequently

    B_p >= B >= p 2^(-k-1) exp(-256 K(p)).          (6)

It remains to bound K(p) by O(log(k+2)) independent of p. Set X=(k+2)^2. For primes q<=X, log(q)/(q-1)<=2 log(q)/q. The elementary factorial inequality

    sum_(q prime <= X) floor(X/q) log q
       <= log(floor(X)!) <= X log X

gives sum_(q<=X) log(q)/q <=2 log X. Thus the small-prime part is <=4 log X. For the other at most k primes, the function log(x)/(x-1) is decreasing for x>=2, so their contribution is <=k log X/(X-1)=O(1). Substituting K(p)=O(log(k+2)) into (6) proves the lower side of (1). This method needs no fractional moment or bound involving log p.

Finally order the odd primes q_i|p increasingly, so q_i>=i+1. Then product_i(1+1/q_i)<=product_(i=1)^k'(1+1/(i+1))=(k'+2)/2, and log(1/h)<=k' log 2. Thus the upper side of (1) is O(p 2^(-k)(k+2)^2). Combining with (6) proves (2). In particular when k->infinity the quotient log(p/B_p)/k tends to log 2 on every modulus sequence, strengthening the earlier qualitative density criterion.

## 6. Reproduction and limits of the result

The [exact C++ checker](../sims/branch-entropy-edge-agent8.cpp) computes literal first-hit branches and verifies (3), its 2p consequence, and the original congruence for every residue of nine selected moduli, totaling 720,930 residues. For p=30,030 it obtains B_p=4,518; for p=510,510 it obtains B_p=46,537. At the latter modulus, omega=7 and the maximum observed i min(j,i-j)/p is about 1.99301. The inequality and all branch counts are exact integer checks; displayed ratios are illustrative. No finite computation is used to prove (1)-(3).

The earlier independent reviews cover the uniform tail bound used above, not the new strip/entropy argument. The only other external analytic input is the classical Burgess character-sum bound, with conductor and interval hypotheses checked in Section 3. Independent review, exact polynomial correction to (2), limiting branch densities for fixed prime-power profiles, and novelty assessment remain pending. No original Liu problem solution is claimed.
