# Rank-flat reduction and exceptional-shadow threshold for literal characteristic bounds

Agent 83, 2026-12-12. New companion to the [A45 exact characteristic classification](characteristic-bounds-agent45.md), independently reconstructed and ACCEPTED in [the review](independent-review-agent83.md). The following structural formula and sharpened shadow bound avoid computing a whole characteristic polynomial. No additional original-solution count.

Let M be simple of rank r, finite girth g>=3, n elements, d=g-1, m=n-r, c the number of g-circuits and b the number of distinct d-broken circuits. Put N=n-d+1 and x=n-d=N-1. For any rank-d flat H define delta(H)=binom(|H|-1,g). Then delta=c-b=sum_H delta(H). Write w_j=(-1)^j[q^(r-j)]chi_M(q) and q_j=binom(n,j)-w_j. By the A45 classification, for c<=N and b>=c-1_(c>=m), the only nontrivial extra condition is when b=c-1 and g<=r:
    q_g >= S_g(c)=c x - binom(c,2).
If b=c, this is automatic by the lex upper-shadow theorem. If b=c-1, exactly one rank-d flat H_0 has size g+1=d+2; all other rank-d flats have size <=g. There are exactly t=c-(g+1)=c-d-2 other g-circuits.

## 1. Exact local rank-flat formula

For g<=r, let F run through rank-g flats. Set c_F=sum_{H subset F,rank H=d} binom(|H|,g), b_F=sum_{H subset F,rank H=d} binom(|H|-1,d), and delta_F=c_F-b_F. Then
    q_g = c + sum_{F:rank F=g} [binom(|F|-1,g)-delta_F].       (1)

Proof: The characteristic polynomial of each nonempty simple rank-g restriction M|F vanishes at 1. Its signed coefficients through degree-index d-1 are binom(|F|,j), and at d are binom(|F|,d)-b_F. The alternating sum identity yields absolute top Möbius coefficient w_g(M|F)=binom(|F|-1,d)-b_F. In the lattice of flats, w_g(M) is the sum of these absolute coefficients over all rank-g flats, because the interval below F is the lattice of M|F. Each g-subset is either a circuit of size g, or independent and in a unique rank-g closure. Thus binom(n,g)=c+sum_F [binom(|F|,g)-c_F]. Subtract the Möbius sums and use Pascal. Each summand in (1) is nonnegative: it counts independent g-sets spanning F that are not NBC (by Whitney applied to M|F; the ordering restricts). This proves the formula for arbitrary simple finite-girth matroids.

In the exceptional case delta=1, (1) specializes to
    q_g = c + sum_F binom(|F|-1,g) - f(H_0),
where f(H_0) is the number of rank-g flats containing the unique large rank-d flat H_0. These F partition the outside points into the parallel classes of the loopless contraction M/H_0. If their sizes outside H_0 are x_F>=1, their respective contributions to the sum after subtracting f are binom(g+x_F,g)-1. Formula (1) makes the remaining test a purely local incidence calculation using rank-d and rank-g flats; it involves neither the higher NBC sets nor a polynomial coefficient expansion.

## 2. Stronger all-order exceptional-flat shadow

Suppose delta=1. Fix any order, let S=H_0 minus its least element, so |S|=d+1. The d+1 minimal broken circuits inside H_0 are exactly the d-subsets of S; all other d-broken circuits B_1,...,B_t have different rank-d closures and therefore intersect S in at most d-1 elements. For 0<=l<=r-d, we have
    q_(d+l) >= (d+1) binom(x-1,l) + binom(x-1,l-1)
                + sum_{j=1}^t binom(x-j-1,l).               (2)
We use zero binomials outside their usual domain. If c<=N, the final sum equals binom(x-1,l+1)-binom(x-t-1,l+1).

Proof: All (d+l)-sets containing at least d elements of S are nonfaces. Count those with exactly d in S and those with d+1 in S, giving the first two terms. For B_j with a=|B_j intersect S|<=d-1, there are d+1-a elements of S outside B_j. Choose any two of them to forbid in the l-element extension. Since at most d-1-a of the other elements of S can be added, every resulting extension meets S in at most d-1 and avoids the preceding H_0 family. For every h<j, forbid one element of B_h not in B_j (equal sizes and distinctness give one). Thus at most 2+j-1 additional ground elements outside B_j are forbidden. At least x-j-1 admissible elements remain, or zero when this number is negative; each extension contains B_j but contains none of the earlier B_h. The constructed families are disjoint, proving (2). Under c<=N, t<=x-d-1, so all summands have nonnegative upper arguments; hockey-stick gives the closed form. This refines the generic disjoint-shadow argument by exploiting the entire large-flat block instead of treating its d+1 broken circuits individually.

In particular l=1 yields
    q_g >= (c-1)x - d - 2t - binom(t,2).
Subtract the required S_g(c) to get
    q_g - S_g(c) >= binom(d+1,2) + 1 + d t - x.             (3)
Consequently, in the exceptional case b=c-1 with c>=m and c<=N, the literal bound holds automatically whenever
    n-d <= binom(d+1,2)+1 + d (c-d-2).                     (4)
When d=r the third test is omitted anyway. For b=c, no size condition (4) is necessary. For arbitrary b,c one must use the exact A45 tests, not (4) alone.

## 3. Sharpness in the single dense-flat subclass

Take M=U_(d,d+2) direct sum a coloops, d>=2, a>=1. Here c=d+2, b=d+1, t=0, m=2, x=a+2, rank r=d+a. All its circuits lie in H_0 and have size d+1. Thus the missing sets consist exactly of the first family in (2) at every degree, and q_g=(d+1)(x-1)+1. The condition c<=N is x>=d+1. If x<d+1 the literal formula fails at i=d-1. If x>=d+1, (3) is an equality, and the complete literal all-coefficient criterion is exactly
    d+1 <= x <= binom(d+1,2)+1
or equivalently
    d-1 <= a <= binom(d+1,2)-1.
For every a>=1 the corrected bound of Theorem 3.3 and the Q4.2 Tutte bound hold (b>=m); the printed Theorem 1.4 fails for all sufficiently large a. This generalizes A45's d=2 examples and establishes sharpness of the uniform sufficient threshold (4) at t=0. It is not claimed sharp for t>0.

The source Theorems 1.4 and 3.3 are distinct: the former fails for numerous binary as well as nonbinary examples at i=d-1, whereas the latter holds iff b>=min(c,m). Do not silently substitute the latter for the former in Q1.6. No independent review of (1)–(4) yet. Lean Tutte83.lean.gz checks the signed boundary and scalar reduction; (1)–(4) are currently analytic.
