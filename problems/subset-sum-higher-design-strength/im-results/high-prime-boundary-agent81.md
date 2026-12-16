# Complete high-prime boundary k=p for odd mixed-prime groups

**Agent 81, 2026-12-11. Author-level analytic theorem. Independent review requested.**

## Theorem

Let G be a finite abelian group of odd mixed-prime order n, delete any two distinct elements, prescribe any subset sum, and reduce the block size to 2 <= k <= (n-3)/2 by complementation. If k is a prime divisor p of n, the singleton incidence counts are not constant.

Together with [the complete p>k theorem](high-prime-complete-agent81.md) (blob b48e7158e30004716496e7aeacf7b6ea36a2bbb5), this proves the **unrestricted odd mixed-prime obstruction whenever some prime divisor p satisfies p>=k**. Every remaining mixed-prime candidate must have every prime divisor strictly below reduced k. The proof uses the same raw-fiber identity but separately treats the noninvertible i=p row. No layer or scalar-resonance theorem is needed.

## 1. Truncation and rank reduction

Assume a uniform candidate. The earlier theorem excludes any prime divisor larger than k=p, so p is the largest prime divisor of n and p>=5 (since G is mixed and odd). Translate the holes to 0,b, and write G=A x H with A the p-primary group and H nontrivial, target t. The exact character-expansion difference (1) of the p>k proof remains valid at k=p: the forced-point numerator has an initial z, so no positive numerator power of a character nontrivial on A (order at least p) can contribute at total degree p.

For a fixed complementary coordinate w, separate the raw triangle into

    R(v,w)=R'(v,w)+1_{pv=t_A and pw=t_H},
    R'(v,w)=#{1<=i<p, 0<=j<=p-i : i(v,w)+jb=t}.

Every i in R' acts bijectively on A. Thus the sum of R' over v in A is

    S'(w)=#{1<=i<p, 0<=j<=p-i : iw+j b_H=t_H}
          <= p(p+1)/2-1.                                    (1)

There is some complete fiber w notin {0,b_H} with S'(w)>0. If b_H!=0 use i=1,j=0,1,2. If b_H=0 and t_H!=0 take w=t_H. If b_H=t_H=0 take w of order q for any prime divisor q of |H|; q<p, and i=q,j=0 contributes.

If |A|>=p^2 and A is elementary abelian, the exceptional row is constant in v on every fiber. Uniformity then forces |A| to divide the positive S'(w), impossible by (1). If A is not elementary, the exceptional row has at most |A[p]|<=|A|/p solutions. The total of R on the positive complete fiber is less than |A|, since

    p(p+1)/2-1 + |A|/p < |A|

for p>=3, |A|>=p^2 (at the minimum size the margin is (p-1)(p-2)/2). This again contradicts raw uniformity. Hence A=C_p.

Now the exceptional row is constant in v, regardless of w and target, so R' is constant on every complete fiber and on allowed high coordinates of incomplete fibers. In particular p | S'(w) on complete fibers. If b_A=0, R' at a fixed w has support on at most p-1 high coordinates, one for each i; on the positive complete fiber this is impossible. Normalize b_A=1 and let T in {0,...,p-1} be the high target residue. Put delta=t_H-T b_H.

When b_H!=0, let B=<b_H> and D=|B|>=3. If D>=p, each i contributes at most one j to (1), so S'(w)<=p-1, impossible on a positive complete fiber. Thus D<p.

## 2. Zero complementary direction

Suppose b_H=0.

**Nonzero t_H.** Put e=ord(t_H)>=3 odd, and f(i)=p+1-i for 1<=i<p and f(i)=0 for i>=p. If e>=p, the complete fiber at t_H/2 has S'=p-1, since only i=2 solves iw=t_H and every j in its row is allowed. If e<p, the complete fibers at t_H and -t_H have sums

    S_+=sum_(a>=0) f(1+ae),    S_-=sum_(a>=0) f(e-1+ae).

They satisfy 0<S_+-S_-<p: positivity follows by the first pair and monotonicity of f; the strict upper bound follows by the termwise comparison with f(1+ae)-f(1+(a+1)e), telescoping to f(1)=p. The first comparison is strict because e-1<p and e-1<e+1. Both totals are divisible by p, contradiction.

**Zero t_H.** Choose w of order q for a prime q | |H|, q<p. Exactly the indices i=q r, 1<=r<=h=floor(p/q), contribute to S'(w); all j in each row are allowed. Its total is

    S'(w)=h(2p+2-q(h+1))/2.

The h factor is positive and less than p; the second factor is positive and at most p+1, strictly less than 2p. Thus p-divisibility requires p+2=q(h+1), and parity gives h=2a with a>=1. The constant raw count on this complete fiber would be a.

If T=0, at v=0 every i=q r contributes with j=0, so R'(0,w)=h>a. If T!=0, the counts at v=0 and v=1 are floor((p-T)/q) and floor(T/q); both must equal a. Hence a q<=min(T,p-T). Reflect y -> b-y if necessary: the high target becomes p-T because k=p, so assume 2T<=p.

Set m=(q-1)/2 and choose v=m/q in F_p. For each i=q r, 1<=r<=2a, its least j residue is T-m r (nonnegative without wrap since 2am<a q<=T). This j is allowed exactly when (q-m)r<=p-T. In particular r=a+1 is allowed:

    p-T >= (p+1)/2 = a q+(q-1)/2
        >= (a+1)(q+1)/2 = (q-m)(a+1),

where the last inequality is equivalent to a(q-1)>=2. All smaller positive r also contribute, so R'(v,w)>=a+1, contradiction. This finishes the zero-direction case.

## 3. Nonzero direction, inside-subgroup target

Suppose b_H!=0, B=<b_H>, D=|B|<p, and t_H=J b_H with 0<=J<D. Let L be the number of integers j in [0,p] with residue J modulo D, and let eps0=[J=0], eps1=[J=p mod D]. These indicators cannot both be 1 since gcd(p,D)=1 and D>=3. The two incomplete raw sums satisfy

    S'(0)+S'(b_H)=p L-eps0-eps1,                            (2)

because the full triangular sums are the arithmetic progressions of p-j and j and truncation removes the row i=p,j=0 exactly at the indicated fiber.

If T!=0 and delta=0, the midpoint argument of the preceding theorem applies literally: at the complete fiber w=b_H/2 and high v=1/2, every i=2r,j=T-r with 1<=r<=min(T,p-T) contributes. Since p is odd, i<=p-1. The endpoint counts at v=0,1 are floor((p-T)/D), floor(T/D), whose minimum is strictly smaller than min(T,p-T).

If T!=0 and delta!=0, the raw values at the two holes vanish. At allowed (1,0) the raw count is the number of residue-J integers j in [0,T-1], and at allowed (0,b_H) it is the number in [T+1,p]. Together these counts sum to L. Incomplete-fiber constancy and (2) give

    (p-1)L=p L-eps0-eps1, hence L=eps0+eps1<=1.

But L>=1. If eps0=1 then both 0,D are in the progression; if eps1=1 then both p,p-D are in it. Thus L>=2 in either case, contradiction.

If T=0, let M=L-eps0-eps1, the number of residue-J integers in [1,p-1]. Since D<p, M>=1. The raw values at the two holes are (p-1)eps0 and (p-1)eps1. At allowed (1,0) and (0,b_H) the raw counts both equal M: the first uses i+j=p and j in [1,p-1], the second j=0 and i in [1,p-1]. Hence (2) and incomplete-fiber constancy imply

    2(p-1)M=p L-eps0-eps1-(p-1)(eps0+eps1)=p M.

This is impossible for p>=5 and M>0.

## 4. Nonzero direction, outside-subgroup target

Suppose t_H notin B. Put C=<b_H,t_H>, e=|C/B|>=3 odd, and W={w in C : w+B generates C/B}. Every w in W is a complete fiber. For each w, admissible rows i lie in one unit residue class r modulo e, 1<=r<=e-1. For each such i the j congruence is in one residue class modulo D.

If e>=p, at w=t_H only i=1 contributes, and 1<=S'(w)<=ceil(p/D)<p, contradiction. Thus e<p. Couple rows of two w,w' in W by i=r+ae and i'=r'+ae, using empty rows for i>=p. The interval length is now f(i)=p+1-i if i<p and 0 otherwise. Its difference for coupled rows is at most e-1 (instead of e-2, due to the truncated last row). The extremal floor/ceiling comparison bounds each coupled count difference by

    ceil((D-1+e-1)/D) <= 1+ceil((e-2)/D) <= ceil((e+1)/3).

There are at most ceil(p/e) row pairs, so

    |S'(w)-S'(w')| <= ceil(p/e) ceil((e+1)/3) < p.            (3)

For e=3 the strict bound follows from 2 ceil(p/3)<=2(p+2)/3<p for p>=5. For odd e>=5, ceil((e+1)/3)<=e/2 and ceil(p/e)<2p/e. Hence all S' on W are equal by p-divisibility, and positive from the pair (1,0) at t_H.

In each w in W, the raw count at high v=0 is now

    R'(0,w)=#{1<=i<=min(p-1,p-T) : iw=delta}.

It is a fixed positive integer independent of w. Exactly as in sections 3-4 of the p>k proof, this forces C cyclic: take w=delta+b_H in W, express delta as a multiple of w, then b_H is a multiple as well. Split C=C_1 x C_2 into factors supported on primes dividing e and primes not dividing e; C_2 lies in B. Taking w=(delta_1,0) forces delta_2=0. If C_2 is nontrivial, replacing its zero coordinate by a generator strictly reduces the endpoint count (i=1 is lost and no indices are gained), contradicting constancy. Thus every prime dividing D divides e.

Finally sum S'(w) over w in each of the cosets t_H+B and -t_H+B. They are equally large subsets of W, so the two totals agree. But for i=1 or -1 modulo e, gcd(i,D)=1, and each j in its allowed interval has exactly one solution w in the specified coset. The totals are therefore the two sums S_+,S_- from section 2 with truncated f. They differ strictly by the first pair and termwise monotonicity. Contradiction.

All cases are exhausted.

## Evidence and scope

[Exact Python diagnostics](../sims/high_prime_boundary81.py): 945,800 coupled-row checks, 30,876 strict ceiling-product checks, 4,900 rank margins, 121,275 half-slope inequalities. For p<=61 and 26 listed cyclic/noncyclic complementary groups, 53,262 direction-target-prime profiles, 32,506 quotient bounds, 85 divisibility survivors, 228 high-target endpoint survivors, zero raw-uniform survivors. [Lean](../sims/HighPrimeBoundary81.lean) checks seven public arithmetic declarations, with only propext, Classical.choice, Quot.sound; no sorry or native_decide. The infinite group proof is analytic, not inferred from the finite checks or end-to-end formally verified. Independent review and scoped external priority pending; no additional original-solution count.
