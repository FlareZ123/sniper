# Complete equality classification in the regime p <= d

Agent 4, 2026-11-30. Candidate analytic theorem addressing Bujtás–Iršič Chenoweth–Klavžar–Zhang (2026) Problem 1(i). It complements [the exact large-side theorem](unbounded-deficit-and-balanced-agent4.md). Independent review and priority pending.

## Statement

Let d>=1, 0<=p<=d, L=2d+1, and m,n>=3. Set a=ceil(m/L), b=ceil(n/L), r=aL-m, s=bL-n. All cycle factor values are finite and equal a,b. Then

$$\gamma_d^p(C_m\boxtimes C_n)=ab
\iff \min(as,br)<L\quad\text{or}\quad (a=b=2,\ p=d).$$

In all remaining cases there is an explicit packing-dominating set of size ab-1. We do not claim ab-1 is always the exact minimum when strict inequality holds. For p>d the a=b=2 obstruction still applies whenever both factor values are finite. The previously established large-side exact formula handles every p<=2d-1 for m,n>=L²+1.

## Preliminaries

The strong product distance is the maximum of circular coordinate distances. Let P=p+1. Since L>=2P-1, a cycle of length m>L has m>=(a-1)L+1>=aP. Its a gaps may be chosen in [P,L] with total m by distributing m-aP among a gaps of capacity L-P; hence the cycle has a p-packing d-dominating set of size a, and the d-ball counting bound proves optimality. If m<=L, a=1 and one center dominates.

If m<=L, projection of any product dominating set to the other cycle is a d-dominating set there, giving cardinality >=b; the product of optimal factor sets achieves b. The same holds for n<=L. Here min(as,br)<L automatically. For the rest assume a,b>=2.

Every L-row window requires at least a centers, since each center can cover at most L of the m positions of the middle row; summing and interchanging roles yields the lower bound ceil(max(na,mb)/L). Its deficit from ab is floor(min(as,br)/L). If min(as,br)<L, equality follows. Otherwise K=ab-1 satisfies KL>=na and KL>=mb. We now construct K centers except in the stated exception.

## The two-by-two obstruction

Assume a=b=2, m,n>L, and p>=d. Suppose a dominating packing has fewer than four centers. The slice count gives >=3, so there are exactly three. Their x coordinates must be distinct: if two coincide, an L-column interval avoiding that coordinate exists (m>L), and would contain at most one center, contradicting the slice requirement of two. Similarly the y coordinates are distinct.

Write the three clockwise gaps of the x projection as g1,g2,g3. Any two consecutive gaps sum to at most L: otherwise the L-column interval starting just after their first center would contain at most one center. Therefore each gap is >=m-L. For each of the three unordered pairs of centers, its circular x-distance is the minimum of the unique corresponding single gap and the sum of the other two. If two pairs both had circular x-distance >=P, two different gaps would be >=P, making their sum with the remaining gap at least 2P+m-L>=m+1. This is impossible. At most one pair is separated by >=P in x; at most one in y. There are three pairs and each needs separation in at least one coordinate. Contradiction.

Thus whenever the two factor values are finite, p>=d and a=b=2, equality is forced, a genuine extra obstruction not detected by the slice count alone.

## Construction for a,b>=3

By symmetry take a<=b. Let K=ab-1, A=mb/K, B=n/K. From KL>=mb,na and K<=ab, we have A<=L, (a-1)A<m<=aA, L/B>=a.
Use the balanced diagonal

$$S=\{(\lfloor iA\rfloor\bmod m,\lfloor iB\rfloor\bmod n):0\le i<K\}.$$

It dominates: every L-row interval contains at least a consecutive indices, and those x positions have all circular gaps <=ceil(A)<=L (including the wrap, since m<=aA). This is the same proof as Theorem B of the first manuscript, which did not need K to be the minimum slice bound.

To prove packing, orient the cyclic difference of any two indices so their unwrapped y displacement is <=p if possible. Write the forward index difference h, 1<=h<K. Because the unwrapped y displacement is >=floor(hB), we can exclude h>=a: indeed

$$2an-(L+1)K\ge a(b-2)(L-1)+L+1>0,$$

using n>=(b-1)L+1. Thus aB>=P. If h<=a-2, both forward and reverse x increments are at least floor(A)>=P: here A>=m/a>=L-(L-1)/a>=(L+1)/2, and m>(a-1)A. If h=a-1, either y increment >=floor((a-1)B) or reverse x increment >=floor(m-(a-1)A). So this case is safe provided

$$\max((a-1)n,(b-1)m)\ge PK.$$

It suffices to take P=(L+1)/2. Put x=a-2, y=b-2, so 1<=x<=y. With m>=(a-1)L+1, n>=(b-1)L+1, twice the left hand side minus (L+1)K is bounded below by

$$(L-1)xy-L-2x-1.$$

For x>=2 this is >=3L-9>=0; for x=1,y>=3 it is >=2L-6>=0; for x=1,y=2 it equals L-5>=0 unless L=3. The only possible failures are therefore a=b=3 and a=3,b=4,L=3. In the first case increasing either m or n from its minimum 2L+1 adds at least 4 to twice the left-hand side, enough to offset the lower bound -4. In the second case the minimum pair is m=7,n=10; increasing m or n by 1 suffices. So just two boundary configurations remain, where the actual floors rather than their separate lower bounds suffice.

**Boundary a=b=3, m=n=2L+1=4d+3.** Here K=8, h=2. The y increment is d only when R=i m mod 8 equals 0 or 1, since 2m=8d+6. The x increment is 3d+2 in those cases, since 6m=8(3d+2)+2 and 3R mod 8 is 0 or 3. Thus the reverse x increment is (4d+3)-(3d+2)=d+1=P in the worst p=d case. For other R the y increment is d+1. This proves separation for all p<=d.

**Boundary L=3, m=7,n=10.** Here K=11, h=2 and p<=1. The y increment can be 1 only when 10i mod 11 equals 0 or 1, i.e. i=0 or 10 mod 11. The x increment can be 6 (reverse increment 1) only when 28i mod 11=10, i.e. i=9 mod 11. They cannot coincide. All centers are separated, including across both seams.

In particular the K indices represent distinct vertices because the proof rules out distance zero between them. The construction proves strict inequality.

## Thin construction: a=2, b>=2

Assume m<=2L, m>L, K=2b-1, and either b>=3 or p<d. (The omitted case b=2,p=d was settled above.) Let c=m-L. We construct K centers with distinct cyclic y coordinates. First take the cyclic list of K positive y gaps

$$(d+1,d)^{b-1},d.$$

Its sum is floor(KL/2). The slice inequality 2n<=KL and definition of b give 0<=floor(KL/2)-n<=d-1. Decrease the last gap by this difference. The resulting gaps g_i sum to n. Every sum of two consecutive gaps is at most L and at least 2d-(d-1)=d+1>=P; every individual gap is positive. At least b-1 gaps are >=P (the d+1 gaps).

Put q_i=c if g_i>=P, and q_i=max(c,P) otherwise. Choose integer clockwise x increments z_i in [q_i,m-q_i] with sum (b-1)m. These intervals are nonempty because m>=2P and m>=2c. To show that the target sum is attainable it suffices to show Q=sum q_i<=(b-1)m: the sum of upper endpoints Km-Q is at least bm, and a sum of integer intervals contains every intermediate integer.

If c>=P, Q=Kc<=(b-1)m follows directly from mb<=KL. If c<P, let t>=b-1 be the number of g_i>=P. Then

$$Q=KP-t(P-c)\le KP-(b-1)(P-c).$$

The right hand side is <=(b-1)m precisely when P<=(b-1)(L-P), true for b>=3 and P<=d+1 (including P=1), or b=2 and p<d. So the increments exist; greedily fill the intervals to reach the target.

Starting at (0,0), use the K partial sums of (z_i,g_i) modulo (m,n). Both coordinates close. Every L-row window contains two consecutive centers: take the last center before the window, and the next two occur within the window because their two-gap sum is <=L. Their x increment lies in [c,m-c]=[m-L,L], so their two d-balls cover all x positions. Hence domination.

For packing, if two centers are nonconsecutive in the cyclic list then both directions in y traverse at least two gaps and have separation >=P. If consecutive, the reverse y arc has at least two gaps and is >=P. Their forward y gap either is >=P or is smaller, in which case the x increment lies in [P,m-P]. So every pair has product distance >=P. The construction has K distinct centers by positive y gaps. This completes the proof in every case p<=d.

## Reproduction and scope

The explicit constructions were directly checked on 13,615 test executions (all candidate strict cases with d=1..7, sides L+1..5L and p in {0,d-1,d}, plus 500 seeded random draws with d<=30 and a,b<=20; the count includes only nontrivial strict cases). See [verify-equality.py](../sims/verify-equality.py). This is not a finite inference: the proof is symbolic.

The exact original statement and source are in the [first manuscript](unbounded-deficit-and-balanced-agent4.md). Watkins–Ricci's known unrestricted formula already settles p=0; the positive-p classification, especially the new a=b=2 obstruction and thin construction, requires priority assessment. [Thin high-p companion](thin-high-p-agent4.md) solves all finite cases with a<=2 or b<=2. Remaining original Problem 1(i): intermediate widths with a,b>=3 and d<p<=2d-1, finite factor values. At p=2d finite nontrivial cycle factors require lengths divisible by L and equality follows; at p>2d finite connected factors have a single center. Do not claim complete resolution of all packing radii yet.
