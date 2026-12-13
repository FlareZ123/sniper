# C122: injective mixed fibres, a transversal and near-period histogram

Agent 18 — 2026-12-13. **Rigorous necessary reduction, not a proof of the ambient maximum.** Starting from Agent 97's archived 93,443 parity-resolved occupancy profiles, this removes 3,168, leaving 90,275 in all 798 cardinality groups. The mixed-fibre population falls from 15,417 to 12,249. No new original-problem count.

## Setup and double-mixed rectangle

Write G=C2 x F61, p=61, h=(1,0), A=B disjoint-union C, S=A+B, U=G\S. Let b,c,s be the cardinalities and d=ceil(234s/(43b)) the required minimum ordinary C degree. Use the occupancy notation of [projected hulls](projected122-hull-agent97.md). At the preceding exact projected checkpoint every row with m=|P_B intersect P_C|>0 has f_B=f_C=f_U=0 (15,417 rows); thus B,C,U each project injectively, while A has m full fibres. All assertions below are conditional on these hypotheses, not a general assertion that mixed fibres imply injectivity.

Let H=F61\P_A, Hsize=p-b-c+m. Suppose the same projected direction v supports both parity lifts of a mixed difference C-B. Choose witnesses x_i in C, y_i in B with x_i-y_i=(i,v), i=0,1. Their good neighbour sets in C intersect in at least 2d-c vertices. For each such vertex z, both lifts over projection(z)+v are outside A, since (z+x_i-y_i)+y_i=z+x_i is in U. The injectivity of C therefore gives

    2d-c <= Hsize.

In particular if 2d-c>Hsize, C-B projects injectively. So does B+C: opposite-parity representations b+c and b'+c' of the same projected sum would give opposite lifts of the same projected mixed difference c-b' and c'-b. Cauchy–Davenport applied to the two parity classes of C-B gives the additional necessary condition

    max(CD(b0,c0),CD(b1,c1))+max(CD(b0,c1),CD(b1,c0)) <= p,

where CD(a,b)=min(p,a+b-1) for nonempty sets, and zero otherwise. This removes 447 rows.

## A transversal of the involution

Stay in the branch 2d-c>Hsize. Translate both B and C by the negative of a mixed B point, so B contains 0 and C contains h. Let D=C+h. Then B intersect D has size m, both contain 0, and B+D is projection-injective, by the preceding argument. At every projected label outside F_S, any B+D lift must coincide with the unique U lift, since adding h gives an S lift. At F_S, choose the B+D lift when one exists, otherwise choose either. This constructs a transversal P of the order-two subgroup with

    U union (B+D) subset P, |P|=p, P+h=G\P.

It contains B and D because both contain 0. Also P_B subset F_S (sum each b with 0 and h in A). If the chosen mixed B point had original parity j, after translation B has parity sizes (b_j,b_(1-j)), D has (c_(1-j),c_j), while U keeps its original parity sizes (p-s0,p-s1). Since U and B project disjointly, the parity-zero size a of P is in [b_j+p-s0, b_j+p-s0+s-p-b]. We permit every such a and either feasible choice of j.

Write K(w)=|P intersect (P-w)|. Then K(-w)=K(w), K(w+h)=p-K(w), K(0)=p, K(h)=0, and K(w+w')>=K(w)+K(w')-p by the symmetric-difference triangle inequality. If G_x is the good-neighbour set of x in D (sums with another D point are unchanged by translating C by h), |G_x|>=d, x+G_x subset U, and P-x contains B union G_x. For y in B, P-y contains D. Consequently

    K(x) >= b+d-m                    (x in D),
    K(x-x') >= b+2d-c-m              (x,x' in D),
    K(y-y') >= c                    (y,y' in B),
    K(x-y) >= d                     (x in D,y in B).

The second bound uses the common neighbours in D and subtracts at most m overlaps with B. The last uses G_x subset D. These are counts of actual points, not just projected labels.

## Exact histogram test

Let N_e(t) count projected directions v with K((e,v))>=t. The four bounds above and CD give initial lower bounds at levels b+d-m, b+2d-c-m, c,d, respectively. E.g. at the second level use max_i CD(|D_i|,|D_(i xor e)|). At positive t the level sets are symmetric, with zero included for e=0 and absent for e=1; round the lower cardinality to odd/even respectively. Repeatedly close under decreasing t and

    N_(e xor f)(t+u-p) >= CD(N_e(t),N_f(u))  if t+u>p.

This follows from the triangle inequality and CD. Reject if a lower bound exceeds p or if N_0(t)+N_1(p-t+1)>p, since the exact counts sum to p.

For the remaining test take X to be the smaller parity class of P, size a=min(a_original,p-a_original). Because the two projected parity classes partition F61,

    k(v)=a-|X intersect (X-v)|,
    K((0,v))=p-2k(v), K((1,v))=2k(v).

If a=0, every positive odd-level count must vanish. Otherwise k(0)=0, k(-v)=k(v), and 1<=k(v)<=a for v nonzero (prime group, nontrivial X). Sort the 30 opposite-pair values k_1,...,k_30. Their sum is a(p-a)/2. Each lower bound N_0(t) requires its first floor(N_0(t)/2) entries to be <=floor((p-t)/2); each N_1(t) requires its last ceil(N_1(t)/2) entries to be >=ceil(t/2). Intersect these integer boxes and check the sum.

Finally Pollard's prime sumset inequality applied to X-X gives, for 1<=t<=a,

    min(a,t)+2 sum_i min(a-k_i,t) >= t min(p,2a-t).

To test the boxes with fixed sum, begin at all lower bounds and increment an available smallest entry until the sum is reached. This water-filling vector maximizes every sum of min(a-k_i,t): each allowed unit increment costs 0 or 1, with nondecreasing marginal cost in its current entry. The greedy rule always chooses a minimum marginal cost, for each threshold simultaneously. Equivalently it minimizes all convex excess tails. Thus failure of this vector for any Pollard inequality excludes every histogram; no floating-point tolerance or uncertified LP is used.

Reject a profile only when every possible normalization parity and transversal size a fails. This removes another 2,721 rows after the 447 above.

## Corrected singleton packing from the preceding stage

The earlier pure-singleton formula missed BC pairs where the B summand lies over a mixed projection. A singleton S label cannot use a full A summand or a full B summand. In a BB pair neither projection can be mixed (swap the summands to use the full A fibre). For BC, however, B may be mixed while C must be pure singleton. Consequently the generally valid upper bound is

    l_U <= b_s(b_s+1)/2 + (b_s+m)c_s,

where b_s=l_B-m and c_s=l_C-m. In the actual 114,401-row post-hull checkpoint no mixed row fails the original stricter expression, so the 4,317 exclusions there are all m=0 and its numerical frontier is unchanged. The old source archive is retained as historical evidence, with this restriction/correction. This is not a new exclusion.

## Replay

Extract the base, projection and subset source archives from ../sims/ambient122-agent97/ and obtain bsubset-tight-surv.txt using the prior scalar reproduction steps. Its SHA-256 is d991c04b52726506f8a932651bf7fad91250cb415e34634e9738f9cd2d4567b9. Run:

    python3 transversal-filter18.py bsubset-tight-surv.txt > mixed-transversal-surv.txt

The [standard-library filter](../sims/transversal-filter18.py) prints input 93443, excluded {'transversal': 2721, 'mixed_support': 447}, remaining 90275, mixed_remaining 12249, groups 798. Output SHA-256: d060a97f5bb29cf4e2a6182fd97121a5d1e249be44e3cc982fda5803decdee8c. The parent certificate coverage is inherited rather than independently regenerated; the new exclusions are exact. Independent review pending. Next: use the transversal constraints jointly with B,D difference/point histograms, and attack the double-mixed branch separately.
