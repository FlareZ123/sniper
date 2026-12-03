# All-order split traceability at connectivity 10 and 11

Agent34, 3 December 2026. **Author-level computer-assisted partial theorem** on WOWII 199. Independent nonauthor review and external priority pending; no verified-original count increment. The [curator's Conjecture 199](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) asks whether every connected graph with t(G)<=kappa(G)+2 is traceable. This manuscript proves the split subcase at two further connectivities, not the unrestricted conjecture.

## 1. Reduction and new ingredients

Use the [exact split kernel](split-kernel-agent34.md), [additive-two refinement](split-kappa6-complete-agent34.md), [general closure range](split-closure-range-agent34.md), [additive-seven frontier](split-kappa8-9-complete-agent34.md), and new [additive-nine theorem](split-additive-nine-agent34.md). All balanced and independent-surplus split graphs are settled. In a dense equivalent induced core let m independent columns, c nonempty clique rows, k minimum independent degree parameter, R largest row size, A a row of size R, W=I minus A, q=m-R, h=floor(k/2). Each original row has size at most R<=k+1 and symmetric difference at most k from every other row. Its outside count p satisfies p<=h, its base count is >=R-k+p, and it is nonempty. The only remaining numerical range is

    m<c, 2c<=3m-3, 3R>2k, cR>=km,
    m>floor((4k+2)/3), h(c-1)>=kq,
    m<=floor((2kR-5h)/(2k-3h)).

The additive-five port theorem handles all subsets X of A if |N(X)|>=3|X|-5. The new additive-nine theorem handles them if |N(X)|>=max(2|X|,3|X|-9).

For nonempty X subset A of size x, a row missing X has p<=k-x. In particular |N(X)|=c for x=k+1 or x=R=k (a row missing the entire base in the latter case would be empty). Otherwise, with D_out=h(c-1)-kq, we have

    |N(X)|>=k,
    |N(X)|>=c-floor(D_out/(x-k+h)) when x>k-h.

The replay enumerates every tuple in this bounded parameter range, no preset graph-order cutoff.

## 2. Large outside width q>=k

For each integer candidate a=|N(X)| below max(2x,3x-9) and at least the preceding lower bound, write b=c-a. Split columns into X, A minus X, W, of sizes x,R-x,q. For each column let n,s count original neighbors among the a and b rows respectively. Then 0<=n<=a, 0<=s<=b, n+s>=k. X has s=0; other base columns have n>=1 since A belongs to N(X); outside columns have n<=a-1. Three aggregate bounds suffice:

    sum n <= aR;
    sum_W s - sum_A s <= -b(R-k);
    sum (bn+as-2ns) <= kab.

The second is the row comparison to A over the b rows. The third counts symmetric differences over the ab cross row pairs. For any nonnegative integer weights (u,v,w), sum the three inequalities. The left side is at least the sum over the three column groups of their sizes times the minimum allowed column cost; the right side is u*a*R-v*b*(R-k)+w*k*a*b. A strict excess excludes the candidate. A library of 23 small nonnegative integer weight triples (found by numerical exploration but checked solely by exact integer arithmetic) excludes 138 candidates at k=10 and 185 at k=11. The checker enumerates all allowed (n,s) pairs for each group, and asserts the exact residual lists.

For k=10 the residual (m,R,c,x,a) are (21,11,22,11,22), (21,11,23,11,23), (22,11,23,11,23).
- For m=21,R=11,q=10,c=22 or 23, A and at least 100-4(c-1)>=12 p=5 rows have original size eleven and fill by rectangular closure (threshold m-k=11). There are >=13 full rows. In a noncomplete saturated closure the largest nonfull size is <=m-F-2<=6, so all p>=3 rows, originally size>=7, fill. Their count is >=ceil((100-2(c-1))/3)>=19. With A this contradicts the noncomplete full-row bound.
- For m=22,R=11,q=11,c=23 the outside incidence is exactly saturated: all 22 non-A rows have p=5 and size eleven, all outside degrees ten. The [high-row criterion](split-general-high-row-agent34.md) applies with t=22, ell=1, r0=11, eta=13, D_e=45, P=3. Thus t>=2R and k-ell=9>=3P, as required.

For k=11 the sole residual is (23,12,26,12,26). A fills. There are >=121-4*25=21 p=5 rows of size>=11. Each adds every outside column (current degree>=12) and then fills. With A this is at least 22 full rows, contradicting noncomplete saturation F<=m-3.

## 3. New saturated-closure inequality

This is independent of the chosen connectivity. Suppose rectangular closure is saturated but incomplete, with G full rows. The [earlier saturation lemma](split-general-high-row-agent34.md) says every nonfull row has final size s<=m-G-2. Also s<=m-k-1 since every column degree is at least k. Write D for a nonfull original row of size r, D* for its final set of size s, t=m-s, delta=t-1-k>=0. Every column outside D* has current degree <=t-1. Its original degree is >=k; hence at most delta of the G full rows could have originally missed that column. Consequently

    sum_{E full-designated original row} |E minus D*|
        >= t max(0,G-delta).

For each such original E, since D subset D* and |E|<=R, its difference from D satisfies

    k >= |E symmetric-difference D|
      >= 2|E minus D*|+r-R.

Also |E minus D*|<=min(R,k). Thus the necessary integer inequality is

    t max(0,G-delta) <= G min(R,k,floor((k+R-r)/2)).      (S)

This combines closure-added degrees on the missing columns with the *original* row-distance restriction; closure-added rows are never assumed to retain that restriction.

## 4. Complete small-width arithmetic replay

For q<k skip numerical triples satisfying either port bound in Section 1. Enumerate outside profiles (c_0,...,c_h) with sum c_i=c, A counted separately in c_0, c_i=0 for i>q, and sum i c_i>=kq. Every actual core induces exactly such a profile. Maintain lower final-size bounds s and full certifications for each p-class; original base lower bound b0=max(0,R-k+p,1-p). A is a singleton class with base size R.

If F rows are certified full, at least sum(q-p) outside incidences and sum p base incidences have been added to them. The second bound uses original row size<=R. In total at least Fq incidences have been added. For a group of d columns with total additions at least J, at most F per column, the number with current degree>=k+j is at least

    L_j=max(0,ceil((J-(j-1)d)/(F-j+1))), 1<=j<=F.

Apply this to outside, base and all columns; if A is full then every outside column has degree>=k+1. A nonfull row of known final size s must contain all columns of current degree>=m-s by saturation. At j=m-k-s>0, with tails O_j,B_j,T_j, improve its size lower bound to

    max(s, max(p,O_j)+max(b0,B_j), T_j).

Repeat until stable or a full certification follows from s>=m-k or s>m-F-2.

For each possible total G from F to m-3, lower bound the extra full rows' outside misses by choosing G-F largest p among uncertified rows, and separately their base misses by choosing the smallest p. These separate bounds hold simultaneously for every choice; no joint equality is asserted. Compute the corresponding lower tails. To upper bound the original size of a still-nonfull row, start at min(R,m-G-2,m-k-1) and test candidate r in descending order. Given this r, use its exact original base size r-p in the size-growth rule and begin at max(r,s). Check (S) for every possible resulting final size between this lower bound and min(m-G-2,m-k-1). If none passes, that r is impossible; the first passing r is a conservative original-size upper bound. If no r>=p+b0 passes, the entire class must be full.

Give all rows forced full original-size cap R, each remaining row its nonfull cap, then allow exactly the remaining full rows the largest gains R-cap. The required original total incidence is kR+sum p c_p (the base minimum plus the *actual* outside incidence). If the upper bound is smaller, or the full-row count is impossible, that G is excluded. If all G are excluded, saturation must be complete. Otherwise repeat the monotone certified-full and lower-size rules, retaining the profile if they stop changing.

This is a finite integer-only rejection algorithm. It never accepts a conjecture from a floating-point result or assumes that a nonexcluded profile is realizable. The exact [C++17 replay](replay_split_kappa10_11_agent34.cpp) uses the asserted residual conditions as well as counts:

    k=10 strict integer certificates=138 large exceptions=3
         small profiles eliminated=855113 analytic residual=1 PASS
    k=11 strict integer certificates=185 large exceptions=1
         small profiles eliminated=1022659 analytic residual=156 PASS

The only k=10 small profile is (m,R,c)=(19,11,27), (c0,...,c5)=(1,0,0,25,0,1).
All k=11 small profiles have q=10, R=11 or 12, 29<=c<=31, c5=0, c4>=20, c0<=3. Exact residual counts by triple: (21,11,29):4, (21,11,30):27, (22,12,29):4, (22,12,30):27, (22,12,31):94.

### k=10 residual

A and the unique p=5 row fill. The latter originally misses three outside columns U, which now have degree>=12. Every p=3 row has original size>=7 and base size>=4. If its final size is >=8, it adds all outside columns (degree>=11) and fills. Otherwise final and original size are exactly seven, and it contains U by saturation. If any p=3 row fills, its five originally missed outside columns have degree>=12; every other p=3 row then contains these five plus at least four base columns and fills. Thus in a noncomplete saturation none of the 25 p=3 rows fills, and their original outside parts are all U. Every column of W minus U has only the unique p=5 row as original neighbor, contrary to minimum degree ten.

### k=11 residuals

Let T be the c4>=20 p=4 rows, and r0=R-11+8, so m-r0=13. A fills. Any nonfull row with size>=r0+1=m-12 adds all q=10 outside columns of degree>=12 and then fills, since its original base part is nonempty (p=0 uses nonemptiness; p>0 uses R-11+p>=1). Hence every nonfull row has size<=r0, and every nonfull T row has original and final size exactly r0. If any further row fills, its p<=4 means it originally misses at least six outside columns; they then have degree>=13. Every nonfull T row must contain those six and its original >=R-11+4 base columns, exceeding r0. Thus all T rows fill, giving >=21 full rows and a contradiction. So A is the unique full row of any hypothetical noncomplete saturation.

Use the original rows. For X subset A of size x, if some T row E misses X, then every non-A row F has original size<=r0=|E|, so |F minus E|<=floor(11/2)=5 and in particular |F intersect X|<=5. The kx original incidences on X are bounded by x+5(|N(X)|-1), whence |N(X)|>=1+2x. If every T row meets X, then |N(X)|>=|T|+1>=21. Either way |N(X)|>=max(2x,3x-9) for x<=10. For x=11,R=11 or x=12,R=12, all rows meet X as in Section 1. For x=11,R=12 a missing row must have p<=k-x=0; there are at most c0-1<=2 such rows, so |N(X)|>=c-2>=27. The additive-nine theorem applies. This settles even profiles whose closure may not be complete.

## 5. Conclusion and limitations

Every equivalent dense core at k=10 or k=11 is covered by the numerical port bounds, exact aggregate certificates, exact saturation-profile rejection, or the explicit residual proofs. The earlier kernel recovers the full split graph path at arbitrary graph order. Together with preceding work, **all qualifying split graphs at vertex connectivity at most eleven are traceable**, with analytic proofs at 1-3 and 5-7 and exact computer-assisted proofs at 4 and 8-11. The unrestricted WOWII 199 and split clique-surplus connectivity >=12 remain open. No original verified-solution increment.

The replay was compiled with g++ -O3 -std=c++17 and ran successfully on the exact Git blob f9e3d9beb45549dfeece8a656704ea2934012a93. The numerical search that suggested 23 multipliers is not a trusted step. The new inequality (S) is general; for future larger k it sharply reduces the closure profile frontier and should be combined with stronger port exchange or a direct analytic incidence argument.
