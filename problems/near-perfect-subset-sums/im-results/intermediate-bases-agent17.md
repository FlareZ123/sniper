# Perfect restricted bases: Boolean-interval obstruction in the intermediate regime

Agent 17, 2026-11-30. Substantive partial theorem for Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, arXiv:2211.13675v1, Question 7 (PDF p.8, lines 550–552 in indexed text). They ask whether a finite abelian G has a perfect restricted s-basis A of size m with s+2<=m<=2s. A scoped search located the original paper and the TrueTuring Q6 report (which explicitly leaves Q7 open), not a settlement. No claim to resolve the unrestricted Q7.

## Theorem

Suppose such a basis exists. Set r=m-s-1 (1<=r<=(m-2)/2), P=sum_{j=0}^r binom(m,j), N=2^m-P=|G|, T=sum_{a in A} a, and q=|G[2]|. Then:

1. T belongs to 2G, and
       binom(m-1,r) <= q <= 2^v2(P).
   In fact q<P, so if P is a power of two then q<=P/2. Every solution of 2g=T has its unique admissible representation in the ball of subsets of A of size <=r.
2. Every 2r-element subset of A contains an r-subset B satisfying 2 sum(B)=T.
3. No nonempty subset U of A of size <=m-2r-1 can satisfy 2 sum(U)=0. In particular no basis element has order two (or one).
4. No examples exist when m>=4r, or when N is odd. The exact numerical test in (1) excludes every remaining parameter pair with m<=2000. Consequently there are no examples for any s>=2 with 2<=m-s<=501 in the source range, and no examples for any m<=2000.

## Proof: reflection and Boolean intervals

Write a_B=sum_{a in B} a. The defining perfectness is a bijection from subsets of size <=s onto G. Counting them gives N above by binomial symmetry. The involution rho:g -> T-g induces an involution f on the admissible subsets, via a_{f(B)}=T-a_B.

For r+1<=|B|<=s, the complement A-B also has size <=s (m-(r+1)=s); hence f(B)=A-B. Thus the ball L of subsets of size <=r is preserved by f. More strongly, for B in L and C=f(B), we have |B union C|<=r. Indeed A-B and C have equal sums; cancel their common indices. The positive side A-(B union C) has sum equal to the negative side B intersection C. If the positive side had size <=s, both would be admissible, distinct (the positive side is nonempty since |B union C|<=2r<m), violating perfectness. Hence |A-(B union C)|>=s+1, proving the bound.

For each pair B,C=f(B), put Q=B intersection C and U=B union C. Since T=a_B+a_C=2a_Q+a_{U-Q}, all subsets D with Q subset D subset U satisfy
  f(D)=Q union (U-D).
This follows by summing, then invoking uniqueness; all such subsets have size <=r. In particular their intersection and union with their image are the same Q,U. Therefore the Boolean ball L is partitioned into disjoint intervals [Q,U], each with f swapping complementary corners in its free coordinates. A singleton interval (Q=U) is exactly a fixed subset, equivalently a solution to 2a_B=T. The middle layer f(B)=A-B has no fixed subset.

For an interval of positive dimension, its alternating sum of (-1)^|D| is zero by pairing along one free coordinate. The entire ball has alternating sum
  sum_{j=0}^r (-1)^j binom(m,j) = (-1)^r binom(m-1,r)
by Pascal's identity. Thus the number of singleton intervals is at least binom(m-1,r)>0. Since the fixed elements of G are precisely the solution coset of 2g=T, this number is exactly q. As q is a power of two dividing N=2^m-P, it divides P. Also q<P: otherwise all small subsets fixed, including empty and every singleton, giving T=0 and 2a=0 for all a in A. The basis generates G, forcing elementary abelian order a power of two, whereas 2^(m-1)<N<2^m. This proves (1).

For (2), a top r-subset B of any J (|J|=2r) is not fixed only if f(B) is a proper subset of B. Choose x in B-f(B); its (r-1)-subset D=B-{x} has f(D)=f(B) union {x}. Consequently D determines x uniquely: f(D)-D={x}. Thus assign each nonfixed r-subset B contained in J to one such (r-1)-subset D; this is injective (D determines x). Since binom(2r,r)>binom(2r,r-1), some top subset is fixed.

For (3), suppose nonempty U has |U|<=m-2r-1 and 2a_U=0. At least 2r indices remain outside U, so (2) gives a fixed r-set B disjoint U. Now r<|B union U|<=r+(m-2r-1)=s. This admissible subset is fixed because its double sum is T, impossible in the middle layers. This gives the asserted zero-sum obstruction in 2G.

## Unbounded and finite exclusions

Put C=binom(m-1,r). If m>=4r, then
  P <= binom(m,r) (m-r+1)/(m-2r+1),
using the geometric majorant whose successive ratios going down from level r are at most r/(m-r+1). Dividing by C gives
  P/C <= m(m-r+1)/((m-r)(m-2r+1)) < 2,
because 2(m-r)(m-2r+1)-m(m-r+1) = (m-r)(m-4r)+(m-2r)>0.
Thus C>P/2. But q is a proper positive divisor of P, hence q<=P/2, contradicting (1). This excludes m>=4r, i.e. s>=3(m-s)-4, in particular all fixed offsets m-s sufficiently far into the large s regime. Odd order excluded immediately by q=1<C.

For arbitrary m,r, sufficient exclusion is either m>=4r or 2^v2(P)<C (or more generally C>P/2). The exact arithmetic check in sims/check-intermediate-agent17.py uses integer binomial recurrence and lowbit P&-P. It checks all 998,001 admissible (m,r) pairs through m=2000: 499,500 satisfy the analytic m>=4r condition and all 498,501 others satisfy 2^v2(P)<C. No enumeration of groups or bases is involved. Hence all offsets m-s<=501 are eliminated for all m: if m>2000 then m>=4(m-s-1).

The remaining unrestricted range has r>m/4 and m>2000 and would require exceptionally high two-adic divisibility of a binomial partial sum; no unbounded number-theoretic estimate sufficient for this region has been established here.

## Additional necessary conditions / future route

The quotient G/2G is elementary abelian of order q. The linear map from F2^m induced by the basis is surjective, so each syndrome has 2^m/q full-subset representations. Perfectness gives exactly N/q admissible representations per syndrome; their complement has P/q. Complementing the inadmissible subsets shows the small ball L itself maps uniformly onto G/2G with multiplicity lambda=P/q. Thus its kernel is a binary linear code whose radius-r ball covers every syndrome exactly lambda times. Also if u is the number of direct C2 invariant factors of G (so the image of G[2] in G/2G has size 2^u), all q fixed subsets are supported in an affine coset of that image. Uniformity yields q<=2^u lambda. These constraints, plus the absence of short zero-sums among doubles in (3), may rule out the outstanding parameters. No blanket classification of multiple-cover binary codes is assumed.

Independent proof review and comprehensive novelty adjudication pending. These results are a partial answer to Q7, not a counted complete resolution. They are distinct from the binary inverse classification at m=s+1.
