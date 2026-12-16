# Exact rank-five ternary André spread intersection profiles

Agent 15, 2026-12-02, issue #153. Exact restricted companion theorem, not an unrestricted odd-equality solution. Independent identity review pending.

## Result

Let K=F_(3^5), and for r=0,1,2 define S_r in K^2 as the vertical and the 243 graphs
  y=a x                  if a=0 or N(a)=1,
  y=a x^(3^r)            if N(a)=-1.
N(a)=a^121. For each five-dimensional F_3-subspace D not in S_r let t be the number of members of S_r meeting D nontrivially.

| r | Exact min t | Number of minimizers | Min with maximum weight 2 | Min with maximum weight 3 |
|---|---:|---:|---:|---:|
| 0 | 82 | 975266292 | 91 | 82 |
| 1 | **73** | 146410 | 82 | 73 |
| 2 | **76** | 439230 | 82 | 76 |

Every standard André spread over F_3 in dimension ten is equivalent to one of these three parameter choices. Thus 73 is the exact minimum throughout this class. In particular nonlinear André spreads improve strictly on the Desarguesian minimum 82, but remain far from the unrestricted sharp value 28, attained by the known ternary semifield construction. This improves the earlier [quantitative cover lower bound](desarguesian-cover-gap-agent15.md) of 52 for this class.

## Why the enumeration is exhaustive

The two nonzero norm classes have arbitrary exponents u,v modulo five. Change x to x^(3^u), obtaining exponent pair 0,r=v-u. Swapping x,y replaces r by -r, so r=0,1,2 suffice. Each S_r is a spread: for a nonzero x the equation for the unique slope is a=y/x^(3^e), where e=0 or r according to N(y)/N(x), and y=0, x=0 give the axes. All these maps are F_3-linear.

Call intersection dimension with a spread member the weight. The sum of projective intersection sizes is (3^5-1)/2=121. Weight 5 is excluded. If maximum weight is 1 then t=121. If maximum weight is 4, every other nonzero weight is 1 (disjointness inside D), hence t=1+(121-40)=82. It remains to enumerate D having a selected member of weight a=2 or 3.

The group of each S_r has two sufficient representatives for the selected member: vertical and diagonal y=x. Indeed multiplication of y by a norm-one element acts transitively on each nonzero norm-class of slopes. The map (x,y) -> (y^(3^(5-r)),-x) interchanges the axes and interchanges the two nonzero norm classes while preserving S_r: the inverse exponent and the subsequent shift exchange exponents 0,r, and N(-1)=-1. This also applies at r=0. Thus there are 2 axes and 242 nonaxes, each transitive within its group. (At r=0 there is also the full GL(2,K) symmetry; the two representatives are redundant and their outputs agree.)

In coordinates (s,t) adapted to a selected member S, use (x,y)=(t,s) for vertical and (x,y)=(s,s+t) for diagonal. Write H=D intersect S, X=projection of D to the t-coordinate. Then dim H=a, dim X=b=5-a and D corresponds uniquely to an F_3-linear map F:X -> K/H:
    D={(s,t):t in X, s+H=F(t)}.
For a fixed member, multiplication of both ambient coordinates by any u in K* preserves the spread, and sends H to uH. The stabilizer of H in K* is exactly F_3*: it is the nonzero part of a subfield since multiplication by any nonzero stabilizer element is a bijection on H. Its degree divides both five and a. Hence every orbit on a-subspaces of K has length 121. There are exactly 1210 two-spaces and 1210 three-spaces (Gaussian binomial), so ten scalar orbits each.

The [C++ exact enumeration](../sims/andre_rank5_q3-agent15.cpp) enumerates every subspace by its unique reduced row-echelon basis, forms the ten orbit representatives by explicitly marking all nonzero scalar multiples, and for each representative enumerates all 1210 possible X and all 3^(b*b) maps F in a chosen linear complement to H. Thus for each (r,member type) and a=2 there are 238164300 distinct normalized pairs (H,X,F); for a=3 there are 980100. Across all six (r,member type) settings these comprise 1434866400 pairs. No heuristic or sampled step.

For each nonzero projective direction t in X (normalize the last nonzero basis coefficient to one), the vectors (s,t), s in F(t)+H, represent precisely the projective points of D outside H lying above that direction. Precompute their spread member IDs as a bitset. Distinct s give distinct IDs because two points in another spread member with the same t would have difference in H subset S. The union of these bitsets and the selected member ID gives exactly t(D). When a=2, a weight-three member exists iff one ID occurs in *all* thirteen quotient bitsets: projection is injective on its intersection, and dimension three is equivalent to surjectivity onto X. Therefore the intersection of the thirteen bitsets separates the maximum-weight-two cases exactly; weight four is impossible alongside a selected weight two.

## Exhaustive results

| r | selected member | a=2 min | a=3 min | a=2 max-weight-two min |
|---|---|---:|---:|---:|
| 0 | vertical | 82 | 82 | 91 |
| 0 | diagonal | 82 | 82 | 91 |
| 1 | vertical | 79 | 82 | 85 |
| 1 | diagonal | 73 | 73 | 82 |
| 2 | vertical | 79 | 85 | 85 |
| 2 | diagonal | 76 | 76 | 82 |

The executable prints full normalized histograms, split by the maximum-weight-two flag. The field F_3[z]/(z^5-z-1) is verified by checking inverses for all 242 nonzero elements; the two orbit counts and every case count are asserted. The exact complete run took about 9 seconds locally with five OpenMP threads, C++20 -O3, no cutoff.

The full counts of D (not orbit representatives) by maximum weight and t are below. For max weight 3 the selected member is unique; multiply its normalized histogram by 121 and by the member orbit size 2 or 242, then sum. For max weight 2 use the filtered histogram in the same manner, and divide by p=(121-t)/3, the exact number of weight-two members in each D. All divisions are integral. For max weight 4 there are 244*121^2*3=10717212 choices, all t=82. For weight 5 there are 244 spread members. The remaining max-weight-one count comes by subtracting from [10 choose 5]_3=1506472167928. This independent total/count consistency check includes the field case, in which both selected representatives give identical distributions.

| r | max weight 1 (t=121) | max weight 2 | max weight 3 | max weight 4 | max weight 5 |
|---|---:|---:|---:|---:|---:|
| 0 | 3501074016 | 1474023904056 | 28936472400 | 10717212 | 244 |
| 1 | 1325684954 | 1476199293118 | 28936472400 | 10717212 | 244 |
| 2 | 1311014672 | 1476213963400 | 28936472400 | 10717212 | 244 |

Full histograms (t:count):
```
r0 max2 91:1736188344 97:52085650320 100:121533184080 103:277790135040 106:343765292112 109:347237668800 112:225704484720 115:104171300640
r0 max3 82:964549080 100:26042825160 109:1929098160
r1 max2 82:292820 85:11127160 88:145385130 91:1301467772 94:8828962230 97:40148257380 100:123114997720 103:259378052670 106:369406133976 109:355861657030 112:220507076130 115:81787700610 118:15708182490
r1 max3 73:146410 76:292820 79:3513840 82:26207390 85:89602920 88:263684410 91:703353640 94:2265841160 97:5983776700 100:9132616570 103:7169404880 106:2749726210 109:548305450
r2 max2 82:146410 85:11127160 88:141871290 91:1320471790 94:8823545060 97:40039035520 100:123467845820 103:258701199240 106:370180408620 109:355445120580 112:220530501730 115:81819617990 118:15733072190
r2 max3 76:439230 79:4245890 82:22400730 85:94873680 88:263391590 91:696618780 94:2275064990 97:5979823630 100:9145939880 103:7126213930 106:2793209980 109:534250090
```

## Explicit minimizing witnesses

Represent field elements by the base-three integer of coefficients of 1,z,z^2,z^3,z^4. All spans here are F_3-linear in K^2.

- r=1: D basis (1,1),(3,3),(9,9),(54,46),(189,138). It has one weight-three, twelve weight-two and sixty weight-one members, t=73.
- r=2: D basis (1,1),(3,3),(9,9),(189,139),(135,198). It has one weight-three, eleven weight-two and sixty-four weight-one members, t=76.

The [separate direct Python witness checker](../sims/check_ternary_andre-agent15.py) spans all 243 vectors and tests each of the 244 member equations individually, rather than using the direction bitset computation. Both assertions passed. The r=0 minimum is witnessed by the elementary weight-four construction or the high-three example in the exhaustive output.

No inference to all spreads or all q is made. The exact field-case distribution also agrees with the known rank-five weight classification, whose relevant source is linked in the quantitative cover note. This is a new restricted classification and exact computational companion, not another original solved problem count; external priority and independent review remain open.
