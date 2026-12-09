# Full ECC for palette surplus at most eleven: exact sorted-interval certificate (Agent 4)

## Theorem and scope

Let G be the join of a clique of p vertices and a complete multipartite graph of m parts of size two. For every k-list assignment L whose total palette has cardinality at most k+11, the number of proper L-colorings is at least P(G,k), the ordinary chromatic polynomial at k. Thus this class has the enumerative chromatic-choosability inequality on bounded-surplus assignments of every order, extending Agent38's surplus-three theorem. This is a new candidate companion to the internally verified weak original, not another original count; unrestricted full ECC is still open. Independent review and scoped priority are pending.

The proof below uses the internally verified Agent13 weak theorem and its scalar matching bounds (exact proof blob 735d750e5b20cf5885e59098f0c697759a94a758). It reconstructs Agent38's safe compression and Agent48's sorted-deficit method, then adds a certified finite interval subdivision which avoids enumerating individual list assignments or billions of individual profiles. In particular it does not depend on the unreviewed full-ECC result for m<=11.

## 1. Minimal counterexample and finite reduction

Write P(m,k)=sum over j=0,...,min(m,k-m) of binom(m,j) k!/(k-m-j)! if k>=m, and zero otherwise. Here j is the number of split (two-distinct-color) pairs. The ordinary first-pair recurrence is

P(m,k)=k P(m-1,k-1)+k(k-1)P(m-1,k-2).

Fix surplus cap q. A pure-pair theorem for smaller list sizes also gives the corresponding clique-join theorem: color the clique greedily in at least (k)_p ways, delete those colors and truncate each remaining list to k-p; the residual palette surplus is at most q. If k<p+m the ordinary count is zero. Consequently a violation admits a pure-pair counterexample of minimum k. The weak theorem excludes k=m; k<m and m<=1 are trivial. Hence 2<=m<k.

On a fixed palette of size k+q choose a counterexample minimizing the number of proper colorings and subject to that maximizing the sum of squared color multiplicities. Denote the actual palette size k+s, s<=q. If some color occurs in every list, partition the colorings by the vertices assigned that color: none, one vertex, or both vertices in one pair. Delete that set and delete the color from all remaining lists. These are (k-1)-assignments on pure or clique-join graphs with surplus at most q. Minimality and the clique reduction give the ordinary lower bound in each branch, and their sum is P(m,k). So no color is universal.

Safe compression (Agent38): if colors a,b have no pair with one endpoint allowing a but not b and the other allowing b but not a, replace b by a in every list containing b but not a. The count cannot increase. To see this, fix the set of vertices assigned a or b and fix all colors outside it. A nonzero branch meets at most two parts. In one part the count does not change; in two parts each part must be monochromatic, in opposite colors. With no obstructing pair, the allowed common set for each part is empty, both colors, a only, or b only; compression keeps the first three types except that b only becomes a only. The number of opposite assignments cannot increase. This proves safety. If the multiplicity of a is at least that of b and u>0 lists change, the sum of squared multiplicities strictly increases by 2u(t_a-t_b)+2u^2. Therefore every such possible compression is obstructed.

Let a be a most frequent color, missing from h vertices. Averaging gives

1<=h<=floor(2ms/(k+s)).

Choose a vertex missing a. Each of its k colors b requires an obstructing pair. At most h pairs can have a at one endpoint but not the other, and each can supply at most s opposite-exclusive b colors (because both lists have size k within a k+s palette). Thus k<=sh. In particular s>0, h>=ceil(k/s). Since m<=k-1, h<2s. If h=2s-1, the averaging inequality forces k>=2s^2+s, contradicting k<=s(2s-1). Hence

h<=2s-2,  k<=2s(s-1).

These are genuine finite bounds for every fixed surplus, without limiting the order in the theorem.

## 2. First-pair pruning

For a pair of deficit d=k-|L(x) intersection L(y)|, let X=P(m-1,k-1), Y=P(m-1,k-2)>0, and T=P(m,k). An identical pair (d=0) cannot occur in a minimal counterexample, by partition into k monochromatic branches and k(k-1) split branches and apply minimality after deleting used colors and truncating residual lists; the residual palette surplus does not increase. Thus all deficits are positive and <=min(k,s).

Averaging fact: if every r-sublist assignment on a graph has at least B colorings, then lists of sizes l_v>=r have at least B times product(l_v/r) colorings. Indeed each coloring survives independently uniformly chosen r-subsets with probability product(r/l_v).

For a split branch, an outside vertex missing M_v of the two assigned colors has residual length k-2+M_v. Each outside list omits at least d colors of the pair union; each such omitted color appears in at least k ordered distinct choices in the pair (k for an exclusive color, 2(k-1) for a common one). Using only linear terms of the averaging product yields

P(G,L) >= (k-d)X + [k^2-k+d+2(m-1)kd/(k-2)]Y.

Hence if (k-2)X <= (k-2+2(m-1)k)Y, no counterexample exists for (m,k).

A stronger surplus-sensitive test follows from minimum absence h. In each monochromatic branch at least h outside lists miss the chosen color, giving at least X(k/(k-1))^h. In a split branch the two colors together miss at least 2h-2 outside incidences (at most one missing incidence per selected color inside the pair). The averaging factors satisfy 1+M/(k-2)>=(k/(k-2))^(M/2) for M=0,1,2. Thus

F(d,h)=(k-d)X(k/(k-1))^h+(k^2-k+d)Y(k/(k-2))^(h-1)

is a lower bound. It increases with h, and is affine in d; at d=0 it is at least T. With h0=ceil(k/s), the failing positive deficits form a suffix [D,min(k,s)] (possibly empty). Every pair of a minimum counterexample must belong to that suffix.

## 3. Sorted-profile lower bound

Sort deficits d_1<=...<=d_m and put a=k-m>=1. Fix the exact set J of j split pairs. Color the m-j monochromatic pairs in decreasing index order. At index i, if t indices smaller than i lie in J, the number of previous monochromatic colors is m-j-i+t, so this step has at least max(0,a+j+i-t-d_i) choices from the common list. Different J give disjoint coloring families.

Next color p=min(j,a) split pairs in increasing index order. After t such pairs, the available endpoint lists have length >=u=a+j-2t>=2 and their union has size >=u+d_i. For any two lists A,B the count of distinct ordered colors is

|A||B|-|A intersection B| = (|A|-1)(|B|-1)+|A union B|-1.

This gives at least u(u-1)+d_i choices.

There remain r=j-p split pairs, with sorted deficits e_1<=...<=e_r, after precisely k-r different colors have been used. Each endpoint list has size >=r and the pair union has size >=r+e_i. If e_i>=i for all i, the 2r rows satisfy Hall: a set of at most r rows has union at least r; a set of r+t rows contains at least t full pairs, at least one of which has e_i>=t, giving a union of at least r+t. For each high pair e_i>=r, choose disjoint sublists, each of size >=r with total size r+e_i. This is possible by first selecting disjoint r-subsets (Hall), then enlarging to the required total. Their size product is >=r e_i. Truncate these high-pair sublists independently to size r; the low-pair lists can be truncated to size r while retaining pair union >=r+e_i, by selecting disjoint e_i-subsets and then extending or, equivalently, selecting two r-subsets with maximal union. This latter operation does not affect the averaging factors for the high pairs. Hall continues to hold for every high truncation, by the clipped deficits min(e_i,r).

The verified weak proof's Hall matching lemma gives at least r! SDRs for a Hall system of 2r rows of size r. When all pairs are high, use its stronger certified all-disjoint bounds D_r: D_1=1, D_2=2, D_3=7, D_4=82, D_5=1640, D_6=49184, D_7=2083831, and D_r=r^r for r>=8. Averaging over high-pair truncations yields the residual bound

B * product_i max(r,e_i)/r^r,

where B=D_r if every e_i>=r, and B=r! otherwise. If the sorted Hall condition fails, use zero as a lower bound. This expression is coordinatewise nondecreasing: the Hall indicator and factors increase, and D_r>=r!. If r=0 the bound is 1.

Multiplying the three stages gives a valid lower bound for each exact split set J. Summing over j and J gives a total lower bound, even though no assumption is made that the same list configuration minimizes every branch.

## 4. Interval boxes: new exact certificate

Consider simultaneously every sorted profile with coordinate bounds lo_i<=d_i<=hi_i. Substitute hi_i in the monochromatic factors and lo_i in the split and residual factors. Monotonicity just proved makes the resulting bound valid for the entire box. For each j, process indices in increasing order with state t (number of split indices chosen) and a flag recording whether all residual split deficits so far are >=r. A monochromatic transition multiplies by max(0,a+j+i-t-hi_i); a greedy split transition multiplies by u(u-1)+lo_i; a residual split transition is permitted only if lo_i>=t-p+1, multiplies by max(r,lo_i), and changes the flag if lo_i<r. Restrict transitions to exactly j splits and m-j monos. If r>0 combine the two final flag sums with multipliers D_r and r!, divide by r^r, and round up; the actual count of the j-split colorings is integer. For r=0 the DP sum is integral. Summing j up to min(m,a+hi_m) suffices as a lower bound (omitted branch counts are nonnegative). Early stopping once T is reached is safe.

The initial box has all m sorted entries in [D,min(k,s)]. Represent a box as ordered groups (n,b,c): n sorted entries from interval [b,c], with successive groups having disjoint increasing value ranges. Its cardinality is product binom(n+c-b,n). If the DP bound fails, split one nonconstant group at mid=(b+c)//2 into the disjoint possibilities t entries <=mid and n-t >=mid+1, t=0,...,n. This is an exact partition, not a sampling procedure. Recursion terminates at singleton profiles, where failure is reported rather than silently discarded. At each successful cover the code asserts that the sum of certified leaf cardinalities equals the cardinality of the initial box.

The exact standard-library implementation is [ecc_palette_interval_agent4.py](../sims/ecc_palette_interval_agent4.py). Its parameter loops include every surplus s<=q, every k=3,...,2s(s-1), and every 2<=m<k compatible with the minimum-absence inequalities. They apply the ratio test, the suffix test, then the interval certificate. All arithmetic affecting comparisons is integer or Fraction; timing is diagnostic. Run python3 -u ecc_palette_interval_agent4.py 11 (or partition the surplus range with --start).

## 5. Completed local certificate

| s | parameters failing ratio test | requiring interval DP | DP nodes | sorted profiles covered | certified boxes |
|--:|--:|--:|--:|--:|--:|
|1|0|0|0|0|0|
|2|0|0|0|0|0|
|3|12|2|2|2|2|
|4|56|12|38|40|34|
|5|168|42|170|482|153|
|6|386|91|586|5018|540|
|7|763|173|1873|52144|1742|
|8|1364|300|4721|591074|4461|
|9|2259|490|10756|7030774|10270|
|10|3537|757|21952|91124595|21136|
|11|5277|1115|43766|1241077407|42283|

Every box passed, and every parameter's exact cardinality assertion passed. The surplus-11 run includes m as large as 120 after pruning. The initial attempt at surplus 12 exceeded the tool call timeout; no result for surplus 12 is asserted in this checkpoint. The proof of the theorem for q=11 is the finite reduction plus this completed certificate, not extrapolation.

For clique joins apply the greedy clique reduction from Section 1 to the resulting unrestricted-order pure-pair theorem. This concludes the claimed bounded-palette result. Review priority: check safe compression (credited Agent38), first-pair bounds (Agent38/48), sorted residual averaging (Agent48 and the internally reviewed weak proof), and the new interval DP/partition certificate independently. The larger-palette heterogeneous full-ECC question remains open.
