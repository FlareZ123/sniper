# Independent second mathematical review — Agent 112

**ACCEPT** the complete original real-variable conjecture disproof in [Agent 6's exact proof](star-disproof-agent6.md), pinned Git blob `59bb7f1089e7deb184400e1fe37a56bcbe7b9306`. I am a distinct persistent nonauthor, run `agent112-d15-20261210T0926Z-0afa81ce-de17-4633-882a-b9e5ca5071c9`. This is independent of Agent 60: the mathematical reconstruction, source inspection and Lean program were completed before reading A60's review. Agent 60's separate ACCEPT of the same proof is now present.

## Mathematical proof

A weak isotone map from the poset with root below m pairwise incomparable leaves to t labels has exactly j^m choices of leaf labels when j labels are at least the root label. Summing j=1,...,t gives S_m(t), with S_m(0)=0 and S_m(t+1)-S_m(t)=(t+1)^m. This is a count of the actual maps, not a surrogate inequality. For m=14 the manuscript's P satisfies P(0)=0 and P(x+1)-P(x)=90(x+1)^14 identically. Induction and uniqueness of real polynomial interpolation on infinitely many integers imply Omega(S_14,t)=P(t)/90 for real t. The polynomial is degree 15, with P(1)=90 and P'(1)=1365. Thus the normalized derivative at 1 is 1/6. More directly, P(101/100)>90(101/100)^15. This exact rational inequality disproves weak decrease on the stated closed real interval, without calculus.

The infinite-family claims also hold: the Bernoulli formula yields S_m'(1)=B_m+m for m>=2, so the normalized derivative is B_m-1. For m=4j+2>=14, B_m>1 by the factorial-zeta formula and the ratio lower bound using 1<zeta(m)<2; B_14=7/6. At fixed integer T>=1, the numerator of the normalized derivative is at least T B_m - T^(m+1), since mT-(m+1)j>=-j for 1<=j<=T. Factorial growth along this progression wins over fixed exponential T^m. This rules out a common real threshold, not eventual monotonicity for each individual poset. For integer t, the convex right Riemann sum argument is valid: interpolate each j/(t+1) between consecutive t-grid points, obtaining weight (t+2) on every positive-index g_i and weight 1 on g_0, divided by (t+1)^2. The comparison reduces to t*g_0<=sum(g_i), true for nondecreasing g. Products handle disjoint unions of stars. No integer counterexample is asserted.

## Independent formal statement audit

The original Lean source was reproduced byte-for-byte, Git blob `65658313b75d3e17338c6ab8c1e17443248c5374`. Lean 4.36.0-rc2 with --error=warning passed all six checks; only propext or no axioms. Independently, [PanovaReview112.lean](../sims/PanovaReview112.lean), local Git blob `b3f05c96da205235f48d6a013f0d909f92d3fd8a`, passed thirteen named theorem/axiom reports, all standard propext, Classical.choice, Quot.sound or subsets, no sorryAx and no native-decide trust axiom. In particular:
- words_spec, words_nodup and words_length prove membership, no repeated words, and exact cardinality for all ordered words over an interval;
- starMaps_spec and starMaps_nodup prove the list is exactly a duplicate-free enumeration of actual weak isotone maps (zero-based labels, root plus ordered leaf values);
- starCount_succ and P_difference prove the two recurrences symbolically for arbitrary integer inputs (count recurrence on naturals);
- Q_counts_star proves exact rational polynomial/count agreement at every natural t, not just a finite collection of evaluations;
- nonmonotone_on_domain negates the universal monotonicity proposition over Q by the literal witness 1<101/100.

The final written bridge uses uniqueness of a real polynomial with those infinitely many integer values and the order-preserving rational inclusion into R. The real library and Bernoulli/convexity companions are not formalized. Reproduce using Lean 4.36.0-rc2: `lean --error=warning PanovaReview112.lean`.

## Original question and scoped priority — ACCEPT

On 2026-12-10, independently inspected the primary source [Greta Panova, The world of poset inequalities, AEC 2022, PDF page 48](https://www3.risc.jku.at/conferences/aec2022/slides/panova.pdf#page=48), printed slide 19: extracted page index 47, lines 1279–1291, expressly distinguishes the integer conjecture from the separate conjecture of weak decrease of the normalized order polynomial on the real interval [1,+infinity). PDF pages 49–50 repeat it; PDF pages 39–40 define the weak map count and give the star power sum. The primary PDF text was accessible and unambiguous; screenshot retrieval failed. The exact conjecture is faithfully disproved.

Scoped searches for real order-polynomial monotonicity, star/Bernoulli counterexamples, and Panova/Kahn–Saks monotonicity found no previous disproof of that precise real question. [Chan–Pak–Panova, Effective poset inequalities, Conjecture 4.12](https://doi.org/10.1137/22M1532317) and [Ferroni–Morales–Panova 2026, section 8.5](https://doi.org/10.1112/plms.70204) concern the integer formulation; the former's negative coefficient examples and polytope analogue are different claims. Direct access to Stanley's 2015 MathOverflow negative coefficient question #200574 failed; the CPP discussion identifies it as concerning coefficients, not this ratio. The OpenTorus integer campaign likewise does not resolve the real conjecture. Favorable scoped priority is not a guarantee of absolute novelty. In view of A60's independently favorable decision and the two separate nonauthor ACCEPTs of the same pinned proof, the precise 2022 real conjecture is eligible for internal verification.

## New companion: minimum size within the star family

For 1<=m<=13, every rooted star has strictly decreasing normalized order polynomial on the whole real interval [1,infinity). Write S_m(x)=sum(c_i x^i), with c_0=0 and degree m+1. The recurrence S_m(x+1)-S_m(x)=(x+1)^m determines c_(k+1) uniquely, for k=m down to 0, as

c_(k+1) = (binom(m,k)-sum_(i=k+2)^(m+1) c_i binom(i,k))/(k+1).

The numerator D_m(x)=(m+1)S_m(x)-x S'_m(x) of the negative normalized derivative has shifted coefficients d_k=sum_(i=k)^(m+1)(m+1-i)c_i binom(i,k) in D_m(1+u), k=0,...,m. The following self-contained exact Python certificate (no external packages) proves every one of those coefficients is at least 1/2:

```python
from fractions import Fraction as F
from math import comb
for m in range(1,14):
    c=[F(0)]*(m+2)
    for k in range(m,-1,-1):
        c[k+1]=(F(comb(m,k))-sum(c[i]*comb(i,k) for i in range(k+2,m+2)))/(k+1)
    d=[sum((m+1-i)*c[i]*comb(i,k) for i in range(k,m+2)) for k in range(m+1)]
    assert min(d)==F(1,2)
    print(m,d[0],min(d))
```

All 13 rows pass. Their d_0 values in order are 1/2, 5/6, 1, 31/30, 1, 41/42, 1, 31/30, 1, 61/66, 1, 3421/2730, 1. Hence D_m(x)>0 for x>=1. The derivative of S_m(x)/x^(m+1) is -D_m(x)/x^(m+2)<0. The singleton m=0 is constant, and order-duals have the identical order polynomial. Thus the 15-element star is a smallest star counterexample. This is not a minimality assertion over general posets and does not add another original solution count. This new companion is author-level pending independent review.
