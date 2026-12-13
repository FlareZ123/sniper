# Direct theorem for order 13p: parity boxes, tripartitions and three-valued affine fibers (A25)

**Author-level theorem.** Every finite abelian group of order 13p, p an odd prime, obeys the literal BGGH inequality: if S is a set of nonzero elements and its subset-sum set is aperiodic, then |Sigma(S)| >= F(m)=1+floor((m+1)^2/4), m=|S|. Both order-169 types are included. No global odd-order theorem or minimum-counterexample assumption. This extends the direct 3p, 5p, 7p and 11p theorems; it is not an additional original open-problem solution. Independent review and external priority HOLD.

## 1. Scalar reduction

For p<13 use the preceding direct prime-fiber theorems. Otherwise take a prime kernel P of order p, quotient C13. The proper-projection argument in [A25 order 7p](prime-seven-fiber-agent25.md) and its density consequence in [A25 order 11p](prime-eleven-fiber-agent25.md) apply verbatim with q=13: any counterexample has full projection modulo every proper nonzero subgroup and 13p<=2F(m)-2. These deductions use the prime restricted-sum theorem, the prime subset-sum bound, Cauchy-Davenport, Kneser and the published valid-antisymmetric theorem. All proper nonzero subgroups of a group of order 13p have prime order.

Write x=(a+1,n1,...,n12), where a is the origin-bin count and nj the count in label j. Let X=sum x=m+1, H=1+sum floor(xi^2/4), D=sum_{i<j}(xi-xj)^2, r=#odd xi, eps=r mod 2. A restricted-count representation k in bin j costs floor(nj^2/4)-k(nj-k) relative to its central maximum. Let E_y be the min-plus cost to reach y in C13. Full projection means all E_y finite. Combining restricted-sum bounds with Cauchy-Davenport inside P gives each fiber at least min(p,H-E_y) points. Aperiodicity implies p>=H-max E+1 and p>=F(a)+1; also p>=max nj. With L*=sum_y max(E_y,max E-1), the cardinality is at least 13H-L*, and

    4(13H-L-F(m)) = D+48-13r+eps-4L.                  (1)

Here L may be any actual loss bound. All parity and clipping arguments below apply to the exact min-plus loss; no distributional assumption.

## 2. Zero-bin exclusion

Use parity clip C(x)=min(x,12+(x mod 2)). As proved in the order-7p manuscript, centered costs stabilize at the respective even/odd caps, so E arrays are unchanged up to rotation; clipping is 1-Lipschitz and parity-preserving. If z coordinates are zero and any coordinate expands strictly from its cap, actual D exceeds clipped D by at least 52z. We can put a zero outside coordinate at label 12 by a quotient unit (x0>=1).

For clipped coordinates, partition into parity boxes: zero fixed, positive odd [1,13] step 2, positive even [2,12] step 2 (origin not zero). In a box, centered losses are coordinatewise nonincreasing with each +2 outside increment. Thus lower-corner full projection gives upper loss L*; upper-corner proper projection implies the whole box proper. Minimize D over the box exactly by starting at the lower corner and repeatedly incrementing a smallest available coordinate by 2, recording D at each total X. The squared increment 4x+4 is smallest available when x is smallest; its increments in each coordinate form an increasing sequence, so greedy gives minimum sum of squares at each fixed X. Since D=13 sum xi^2-X^2, this finds the exact minimum D. Prune if (1) is nonnegative with this minimum and lower-corner loss. Otherwise split a longest interval, retaining both halves.

[Exact C++ checker](../sims/prime_thirteen_fiber25.cpp) visits 1,020,548 nodes, prunes 622,119 by variance, 59,940 by proper projection; the 5,362 negative leaves are all excluded by p0>pmax, where p0=max(13,H-max E+1,F(a)+1,max nj), pmax=floor((2F(m)-2)/13). Each potentially expandable negative leaf (some coordinate at cap) has clipped coarse margin +13z>=0; 74 need more than the one-zero expansion allowance. Worst clipped margin -25. Thus any actual counterexample with a zero bin is excluded, even when some actual coordinates exceed the clip.

## 3. All positive bins: exact residual shape

Let o be the number of odd outside bins. Central choices attain at least min(13,F(o)) labels; if a label is missing, varying one even bin by +/-1 from its center attains it at cost 1, since all outside bins positive. Thus max E<=1 and L*<=13-min(13,F(o)). Since D>=r(13-r) and o>=r-1, (1) closes r<=7. For r>=8 all central labels are full, H<p, and the maximum deficit F(m)-13H for r=8,...,13 is respectively 4,8,13,18,24,30.

For a bipartition of the outside bins into parts A,B (assign origin to either), the central heights sum to H+1. If their projected supports are full and losses L_A,L_B, Kneser gives 13H+12-L_A-L_B. All restricted heights are <=H<p. Increasing a positive count by 2 only decreases centered losses, hence it suffices to find the best split for each parity pattern with counts 1 odd and 2 even. The same C++ checker enumerates all masks of odd labels and all bipartitions (one representative per swap), with worst best total loss for o=7,...,12 equal to 8,4,0,0,0,0 (792,495,220,66,12,1 patterns). This closes r=8,9 and gives gain 12 for all r>=10.

Equation (1) then reduces to the following complete list of residuals (t positive odd; every coordinate positive):
- r=10: all ten odd coordinates t; three evens all t+1 or all t-1; deficit 13.
- r=11: all eleven odds t, two evens each t+/-1; deficit 18 if same side, 17 otherwise.
- r=12: all twelve odds t, one even t+/-1, deficit 24; or eleven odds t, one outlier t+/-2, even the midpoint t+/-1, deficit 13.
- r=13: all thirteen odds t, deficit 30; or twelve t, one outlier t+/-2, deficit 18.

Indeed the required D for gain 12 to fail is D<13r-eps-96. Unequal odd coordinates contribute at least 4(r-1), in addition to the odd-even variance; two or more separated minority odd values contribute at least 8(r-2), or a larger gap. Mixed nearest even values add 4 for each pair on opposite sides; an even distance at least 3 to the common odd values adds 8 each. In r=12 the single outlier incurs 44 odd-pair variance and the midpoint is the unique even location attaining only 12 cross variance; other even locations add at least 8. These inequalities give precisely the listed residuals. The t=1 cases have m<=15, so violate 13p<=2F(m)-2 for p>=13. Thus t>=3. Each residual has H>=24 (at most one odd outlier 1) and p>H, hence p>=29 and G splits as C13 x Cp. In particular p>3 max_j floor(nj^2/4): for an outlier t+2, there are at least 11 other coordinates t, and for even t+1 the other odd contributions suffice. 

## 4. Inverse rigidity and the tripartition improvement

In all residuals except uniform r=13, deficit <=24. A zero-loss bipartition gives gain 12, so the sum of the excesses of the two actual partial sumsets over their central fiber bounds is <=11. Each part therefore has at least two exact central fibers. Every part contains at least four odd labels (2^3<13). All but at most one odd bin have n>=3. Select an exact fiber and one central representation of it. Each nonsingleton summand has exactly its restricted lower bound and all their pair sums attain equality in Cauchy-Davenport; otherwise iterating that theorem gives a strict extra point in the exact fiber. Each nonsingleton summand is an AP by Vosper, with common step in its part (pair sums <=p-2 since the other part has at least three bins of weight >=2). Uniqueness of step up to sign holds for proper prime intervals of length 2 to p-2, as in the 5p proof. The two central restricted sums of an odd bin are negatives plus its total, hence both have the same step. Singleton summands impose no constraint.

If the two part steps differ, the two-extra mismatch lemma of the [11p proof](prime-eleven-fiber-agent25.md) applies, giving every full fiber at least min(p,H+2); the group is full if p-H<=2, and otherwise gain 26 contradicts deficit <=24. Thus common step.

For uniform r=13 use the three groups of labels {1,2,3,6}, {4,5,7,10}, {8,9,11,12}. Each of these four-label sets has all C13 as its central subset sums (direct 16-subset check). Assign origin to one group. Kneser gives 13H+24, so their total excess is <=5. This gives exact central fibers and common step within each part as above. If a pair of steps differs, combine just those two parts first. Their combined central height is H_pair<=H-8, so the mismatch gains 2 in each of 13 fibers without saturation. Add the third part by Kneser, yielding 13H+50, a contradiction. Thus all steps agree here as well.

The exchange-graph inverse lemma from the 5p proof (p>3k(n-k), central restricted sums AP of length k(n-k)+1) makes every actual nonzero bin an AP in that common step. It covers even bins by their unique central restricted count, odd bins by either central count, singleton bins trivially. Origin subset sums also form an AP by the exact-fiber equality (including the singleton if a=0). This gives a common interval model.

## 5. Center-fiber lemmas

Choose complement C13 in G and express each odd-bin center as (j,v_j), v_j in Cp; odd length guarantees its actual center, and division by 2 defines the center in every odd group even for even-length restricted intervals. With L the odd outside labels, o=|L| in {9,10,11,12}, define

    C_y(v)={sum_{j in L} e_j v_j : e_j in {0,1}, sum j e_j = y mod 13}.

Central intervals have length H and centers differing by these Cp values. A fiber union of their translates has size >=min(p,H+|C_y|-1) by Cauchy-Davenport. If at least six v_j=0, fix counts of every other bin (including the even bins). The six or more zero-deviation odd bins have full central projection (F(6)=13), and their restricted intervals at fixed quotient label have common center and odd length bounded by the central maximum. They are nested in a maximal interval, attained in every quotient label. Hence each fixed-count union, and consequently Sigma(S), is invariant under the complement. This contradicts aperiodicity. We call support >o-6 dense, and may restrict to dense deviations.

### Two-valued fiber lemma

For p>=29 and dense v, when any fiber has <=2 values:
- o=9,10,11: every fiber has >=2 values and sum min(2,|C_y|-1) >=13,18,24 respectively;
- o=12: there is no such dense vector.

[Exact Python certificate](../sims/prime_thirteen_two25.py): reduce label sets by unit orbits (19,6,1,1 representatives). For each representative and each y choose o+1 binary rows with leading coordinate 1 in that fiber, a square matrix B with |det B|=13. The greedy rank algorithm only proposes rows; exact Fraction elimination checks determinant and inverse. Let M=13 B^{-1}. The checker verifies every row R has integral A=RM/13 with positive and negative entry sums bounded by 13. Normalize the small fiber to {0,1} by an affine map. Its basis values b belong to {0,1}^{o+1}; normalized coefficient vector is Mb/13 over Cp. For each row, Ab modulo p is 0 or 1 iff the integer Ab is 0 or 1, since |Ab|<=13 and p>=29. All b are enumerated. Remove intercept from c=Mb, obtaining integral deviations. Dense cases have sum |c_j|<=45 and c_i L_j=c_j L_i mod 13. Thus two same-fiber integer sums differ by a multiple of 13 of absolute size <=45<13p, and cannot collide mod p unless equal. Exact integer sums give the above bounds (351 bases, 572,416 assignments, 15,922 valid, 8,616 dense). Support is unchanged by reduction modulo p for the dense certificates: even if individual nonzero c_j vanish mod p, an actual dense vector is necessarily among the integer-dense cases, and the congruence/norm bound prevents collisions within each fiber. This direction suffices.

If deficit <=24, all fibers with >=3 centers already pay at least min(p-H,2) each, or else the two-valued lemma pays the needed amount (deficit <=13 for o9, <=18 for o10, <=24 for o11 or12). If p-H=1, every fiber full. Otherwise the gain suffices.

### Three-valued uniform fiber lemma

For o=12 and dense v, if some fiber has <=3 values, the two-valued lemma eliminates <=2. The remaining case satisfies min_y |C_y|>=3 and sum min(3,|C_y|-1)>=30.

[Exact C++ certificate](../sims/prime_thirteen_three25.cpp), with [basis and inverse header](../sims/prime_thirteen_three_data25.h). Unit symmetry reduces chosen fiber to y=0 or1. Matrices B,M supplied explicitly and checked BM=13I, all rows of B binary with leading 1 and correct label. Every A=RM/13 integral with positive/negative sums <28. Normalize the at most three basis values to 0,1,lambda where lambda differs from 0,1. Enumerate canonical partitions of the 13 basis positions into <=3 classes (first occurrence order), 531,442 assignments across the two fibers. Allow two classes, since the third actual value may be absent from the chosen basis. A row evaluates to a+b lambda, with integer a,b. If all rows identically one of 0,1,lambda, the two integer coefficient supports together have size <=6 (checked maximum 1), forcing periodicity regardless of lambda. Otherwise the first nonidentity row must equal one of those three values, yielding at most three rational candidates lambda=N/D. A zero denominator and nonzero numerator cannot give equality mod p>=29; every nonzero denominator has absolute value <29, checked, hence invertible. Drop ratios 0,1. Reduce fractions by gcd.

For a candidate ratio, test every row after multiplying by D against 0,D,N as integers. If all literal, integral c=D M b1+N M b2 (without intercept) has norm <=50 in dense cases, with c_j=j c_1 mod 13, hence same-fiber reduction cannot collide for any p>=29. If a row w fails literally, any possible prime p>=29 must divide one of the three nonzero integers w,w-D,w-N. Trial divide them, and test every row modulo each resulting prime. The checker finds no valid exceptional modular case. Among 432 literal valid assignments, 168 dense; all have minimum center count >=3 and capped gain >=30, exactly. Every bound is integer and every possible field prime is covered; no sampling of p. The code also checks a stronger optional tripartition gain alternative for any candidate not meeting the center bound; no such fallback was required (minimum gain 30, minimum count 3).

If every fiber has >=4 values, the uniform deficit 30 is immediately paid by gain 39, or the whole group is filled if p-H<=3. Otherwise the three-valued lemma pays >=30 if p-H>=3, and fills the group if p-H<=2. This resolves the last residual, proving the order-13p theorem.

## 6. Reproduction and scope

Run with assertions enabled:
    g++ -std=c++17 -O3 prime_thirteen_fiber25.cpp -o /tmp/f13 && /tmp/f13
    python3 prime_thirteen_two25.py
    g++ -std=c++17 -O3 prime_thirteen_three25.cpp -o /tmp/c13 && /tmp/c13

Exact locally executed C++/Python certificates passed. Group theory is textual, and the new 13p finite certificates are not yet formalized in Lean. In the shorter odd-order proof this replaces actual order-169 enumeration by a direct uniform proof. The interval/affine classification is reusable beyond this subclass. No change to original count; historical full Review B still requires its own independent chain assessment.
