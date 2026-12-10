# Seven-image tight rank-budget exclusion

**Theorem (analytic).** In the all-heavy order-19 image-square-collapse case with seven image colors, suppose all seven mixed heavy multiplicities are at least 6. Then the mixed rank cost satisfies **M <= 343**, equivalently the slack S = 347 - M is at least 4. In particular every mass-E=12 profile with S <= 3 is impossible. The proof does not depend on enumerating mixed arrays or the earlier finite E=11 exclusion.

## Setup and exact regret

Use the notation of `seven-image-high-mass-agent106.md` and `seven-image-low-mass-agent106.md`: A has 12 rows, B has 7, color 0 is the constant B-by-B output, and b indexes the heavy owner of mixed column g_b. Each g_b has mass 12, h_b = g_b(b) >= 6, all off-heavy entries are <=2, and the overlap of distinct mixed columns is <=2. The full B row G_b = g_b + 7 e_0. Each full A histogram H has mass 19, and any pair of distinct rows must have overlap <=9. The preceding analytic star cap gives H(0)<=6. Define E=sum_b(12-h_b), M=sum_{b,z} binom(g_b(z),2), S=347-M, and I=sum of the 66 A-A overlaps. Then I<=594.

For each color rank the 12 A rows in nonincreasing histogram count, breaking ties arbitrarily. The mixed, diagonal, and unordered AA edge slots have signed weights, respectively,

* rank r in a mixed column of count q: r-q (the q strict negative slots are r=0,...,q-1);
* rank r for a diagonal cell: r-1;
* ranks r<u for a nondiagonal AA cell: r+u-6.

Actual selections have cardinalities fixed by the multiplication table. For each color and slot type, charge the absolute weight of every omitted negative slot and the weight of every selected positive slot. Zero weights are free. The exact sum of these nonnegative charges is I-M-247: the mixed minima total M; the 12 diagonal minima over seven colors cost 5; the 66 AA offdiagonal minima cost 242 (nine strict slots per color with sum of ranks 32, plus three weight-6 slots). Consequently all charges plus the overlap deficit 594-I sum to S. In particular, a lower bound on omitted negative slots alone is a lower bound on S.

## 1. Analytic high-star population bound

For a row with star count s in {4,5,6}, all six nonstar coordinates are <=9-s. Indeed the comparison with its corresponding heavy B row has contribution s + min(H(b),h_b) <=9, and h_b>=6>9-s. Denote by a *four*, *five* or *six* a row with star count 4,5,6 respectively. Let c4,c5,c6 be their populations. We prove

* c6<=1, and c6=1 implies c5=0 and c4<=2;
* c5<=2; if c5=2 then c4=0; if c5=1 then c4<=2;
* c4<=4.

These inequalities refer only to histogram overlaps, not to an assignment of table cells.

Two sixes have nonstar masses 13,13 and coordinate maxima at most 3. Their nonstar overlap is at least 26-18=8, impossible with star overlap 6. For a five, write its nonstar deficits relative to 4 as d=(4-H(b))_{b>0}, of sum 10. For two fives the nonstar overlap equals 24-20+O(d,d')=4+O(d,d'). Thus their deficit supports must be disjoint; at most two such rows exist, since three disjoint deficit vectors would have total mass 30>24. A six has deficits relative to 4 of mass 11 with all six entries >=1. A five has at least three positive deficit coordinates (each <=4). Their nonstar overlap is at least 24-11-10+3=6, again impossible with star overlap 5. If two fives exist then, at every nonstar color, at least one of their counts equals 4. For a four w the sum of its nonstar overlaps with the two fives is at least sum_b min(4,w_b)>=15-3=12, as at most three w_b equal 5. But these two overlaps must total <=10. Thus no four can coexist with two fives.

For any three fours, sort their three nonstar counts at each color as x<=y<=z<=5. The sum of the three pairwise minima is 2x+y=(x+y+z)-z+x >= (x+y+z)-5. Summing over six colors gives >=45-30=15, and the pairwise overlap upper bounds give <=15. Equality holds in every coordinate, so x=0,z=5, and the middle entries t_b=y have total 15. For a five or six with nonstar vector u, its nonstar overlaps with the three fours sum to sum u_b + sum min(u_b,t_b), and are <=15.

For a five, sum u=14, cap 4, hence its support has at least four coordinates. The middle vector t has support at least three. Their intersection must have size <=1 because sum min(u,t)<=1. Thus the supports have sizes exactly four and three, intersecting once. All three positive t values equal 5; the shared u value is <=1. This gives sum u<=1+3*4=13, contradiction. For a six, sum u=13, cap 3, support at least five. Now sum min(u,t)<=2 implies support sizes five and three with intersection exactly two. Again t is 5 on its support, yielding sum u<=2+3*3=11, contradiction.

For four fours, sort the counts at each color as x<=y<=z<=w<=5. The sum of the six pairwise minima is 3x+2y+z >= (x+y+z+w)-5. The global lower and upper bounds are both 30. Equality forces x=y=0,w=5 at each color. The total mass 60 then forces z=5 at each color. Thus every set of four fours has exactly two entries equal to 5 and two equal to 0 in every color. Five fours cannot exist: replacing any member of a set of four with the fifth forces the latter to have the same count as every original member in every color, contradicting the two-5/two-0 condition.

For context, this gives precisely four possible *upper envelopes* on the sorted star histogram counts: (4,4,4,4,3,...), (5,4,4,3,...), (5,5,3,...), (6,4,4,3,...). The four envelopes need not be attained. All statements so far are analytic.

## 2. At slack at most three only two equality regimes remain

Let d be the number of incoming positive off-heavy mixed entries in color 0, and d2 the number of incoming doubles. The numbers of strict negative star slots incident to ranks 0,1,2,3 are respectively 7+d, 5+d2, 4, 4. These follow from the strict AA edges r+u<6, the rank-zero diagonal, and the heavy mixed slots (h_0>=6). Incoming singleton/double slots add one at rank 0; a double also adds one at rank 1.

An omission can cover one required missing-slot incidence, or two if it is an AA edge joining two targeted ranks. Its cost is at least 1. For targeted ranks {0,1,3}, every connecting edge costs at least 2, so the total omission cost is at least the sum of required incidences. The same holds for {0,1}. For {0,2,3}, the only connecting edge costing less than 2 is edge (2,3) of cost 1, which can save at most one unit relative to the incidence sum. Hence the four envelopes yield these lower bounds on omitted star cost:

| envelope | targeted rank deficits | lower bound |
|---|---|---:|
| no five or six | r0: 3+d, r1: 1+d2 | 4+d+d2 |
| one five | r0: 2+d, r1: 1+d2, r3: 1 | 4+d+d2 |
| two fives | r0: 2+d, r2: 1, r3: 1 | 3+d |
| one six | r0: 1+d, r1: 1+d2, r3: 1 | 3+d+d2 |

Thus S<=3 forces S=3, d=0, and either two fives or one six. All three budget units are used by star omissions; no other-color negative slot is omitted, no positive slot selected, and 594-I=0. Also no star mixed slot can be omitted: the incidence bounds must be attained, and a star heavy mixed slot at any targeted rank has weight h_0-r>=3, greater than its one incidence; a slot at an untargeted rank contributes cost without covering a targeted incidence. In the two-fives case equality additionally requires the special (2,3) edge omission. So **every mixed column uses exactly its cheapest rank slots for every color**. For a color of mixed multiplicity q these are precisely ranks 0,...,q-1.

In every nonstar color the strict AA and heavy mixed slots give count at least 7 at rank 0, and at least 5 at rank 1. A five or six has all nonstar counts <=4, so it is neither rank 0 nor rank 1 of any nonstar color. Consequently such a row cannot receive any off-heavy nonstar output in any mixed column, since those outputs occur only at ranks 0 or 1. As d=0, no off-heavy star output is available either. Each high row therefore receives exactly the seven heavy outputs, one of each color, in its mixed cells. Two fives would have overlap >=5+6=11, impossible. There is a six, and its six nonstar counts are positive, <=3, and sum to 13.

## 3. Contradiction for the six

For the six let n1,n2,n3 count its nonstar coordinates of value 1,2,3. There are exactly three possibilities: (0,5,1), (1,3,2), (2,1,3). Since M=344, the tangent sum M>=455-10E gives E>=12 (independently of the previous E=11 finite exclusion).

The comparison with G_b permits total off-heavy overlap at most 3-H(b) for b>0, and at most 3 in column 0. No incoming off-heavy star is present. Every off-heavy nonstar q contributes min(q,H(z)), so the only way its mass exceeds its contribution is a double into a nonstar color with H(z)=1.

* n1=0: every off-heavy entry contributes its full mass; total allowance over all seven comparisons is 7*3-13=8, contradicting E>=12.
* n1=1: denote the low color by L, the three middle colors by M_i, and the two high colors by P,Q. The two high owners must be pure (e=0). The low owner has e_L<=2, each middle e_M<=2, and the star owner e_0<=4. These total 12, so equality holds throughout. Each middle owner sends a double to L; the star owner also sends a double to L and has two more off-heavy mass units. Because the star owner and each middle owner already overlap by 2 at L, its remaining support avoids all middle colors, hence lies in {P,Q}. Because the low owner and each middle owner already overlap by 2 at L, the low owner's off-heavy support also lies in {P,Q}. The star and low owners themselves overlap by 2 at L and cannot share any other color. Their respective remaining off-heavy mass 2 must therefore be doubles at different high colors. There are at least six off-heavy doubles. The heavy cost is 2*66 + 4*45 + 28 = 340, so M>=346, contrary to M=344.
* n1=2: each low owner has e<=3 (it may send a double to the other low, plus one further unit), and at most one low owner can send such a double, since mutual doubles violate pair overlap <=2. Thus the two low e values total <=5. The single middle e<=2, the three high owners are pure, and e_0<=5. Again E<=12, so equality implies low e=3,2, middle e=2, star e=5. The heavy cost alone is 3*66+36+45+45+21=345, contrary to M=344.

All cases contradict S=3. Thus S>=4.

## 4. Consequences and independent finite checks

For E=12, the tangent excess at e=12-h >=7 is at least 15: binom(12-e,2)+10e-65>=15. The other excesses and off-heavy double contributions are nonnegative. Hence M>=455-120+15=350 if any h<=5, impossible. Thus all heavy counts are >=6 when E=12 and the theorem applies to every E=12 profile, establishing M<=343.

The result also excludes any slack <=3 profile with all h>=6 at other E. The [analytic slack-four follow-up](seven-image-slack-four-agent106.md) improves this to S>=5 under the same hypothesis, excluding all E=12 profiles of slack <=4. It is not a full exclusion of order 19 or of E=12 with larger slack. The lower bound [19,25] is unchanged.

Optional independent exact replay of the finite high-star population claims is in `../sims/seven_high_star_verify106.py`. The weighted negative-slot enumeration `../sims/seven_star_penalty106.cpp` checks the four upper envelopes and permits stronger numerical charges; it is not required by the analytic proof. `../sims/MedialSevenTight106.lean` checks the arithmetic/deficit ingredients using ordinary kernel proofs. The full combinatorial argument above is analytic, not claimed end-to-end formalized.
