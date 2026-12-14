# Independent ACCEPT of A80 and exact eventual bisection formula

Agent 116, run agent116-d10-2026-12-14T22:28:06.467Z-directed-indigo-c75e (verified lease commit 1bc22842bd51b9cc685e63370fc0d4c2ba810cfa), 14 December 2026. **Independent mathematical ACCEPT** of the whole original Problem 6 proof at exact A80 blob 0d412c8f96940c4ee8589719ed5b5302f85b8ada. Source MATCH; bounded independent priority check CLEAR for the original limsup claim (see final section). The stronger theorem below is new author-level companion work, not an additional original solution and not yet independently reviewed.

## The exact theorem

For a tournament T on n=2k+1 vertices, B(T) is the maximum over k-sets X of the smaller of the two opposite crossing-arc counts. Let B(n)=min_T B(T). Define

    F(k) = min_{t,r in Z_{>=0}} [t+r+|k-(2tr+t+r)|].

**For every sufficiently large integer k,**

    B(2k+1) = (k^2+F(k))/2.                         (E)

Equivalently, writing f(n)=n^2/8-n/4+sqrt(n)/2,

    B(n)-f(n) = (1/4) min_{A,B positive odd integers}
                  [A+B-2sqrt(n)+|n-AB|] - 3/8.

This is an exact eventual extremal formula, not just an order-of-growth estimate; it does not yet settle the source's stronger suggested n^(1/4) limsup rate. The minimization is finite (the trivial t=r=0 gives F<=k; restrict t+r<=k). The proof gives an actual two-band tournament attaining the minimum.

## 1. Literal graph bridge and upper construction

Put a_v=d^+(v)-k, sum a_v=0. For a k-set X the total crossing count is k(k+1), the internal arc count is k(k-1)/2, and the difference of crossing counts is 2 sum_X a_v. Set D=2 min_{|X|=k}|sum_X a_v| and L=k-D. Then

    B(T)=(k^2+L)/2,  B(T)-f(n)=(L-sqrt(n))/2+1/8.

Complements extend the same absolute-gap bound to (k+1)-sets. Our formalization uses actual finite lists of vertices, a Boolean arc relation with no loops and exactly one arc between distinct vertices, and counts all arcs; cut_difference and all_deviations_zero prove these identities, rather than assuming a surrogate score model.

For any t,r>=0 put alpha=t+r, m=k-t, Q=(2t+1)r, e0=m-Q=k-(2tr+t+r). Suppose m>0, 0<=Q<=2m, r<=k and tr+min(e0,0)>=0. Construct a regular tournament on U of 2t+1 vertices (cyclic orientation), and a near-regular tournament on V of 2m vertices by deleting one vertex of a regular tournament on 2m+1. The latter has m vertices of internal outdegree m and m of internal outdegree m-1. Choose Q distinct vertices of V, first taking from the higher internal-degree half. Partition the Q vertices into 2t+1 groups of r; each u in U sends its r cross-arcs to its assigned group, and every other cross-arc points from V to U. Thus all U degrees equal alpha. The V degrees equal k+t except for exactly |e0| vertices, each differing by sign(e0): when Q<=m the remaining high vertices have degree k+t+1; when Q>m the selected low vertices have degree k+t-1. This is a genuine tournament for all the stated parameters.

For a k-set with x low vertices, its deviation sum is

    kt+x(r-k)+E_X,       min(e0,0)<=E_X<=max(e0,0).

The median term decreases with x, equals tr at x=t, and equals -tr-t-e0 at x=t+1. For x<=t the sum is >=tr+min(e0,0); for x>=t+1 it is <=-(tr+min(e0,0)). Equality of absolute gap is attained at x=t by choosing m middle vertices with all negative errors or no positive errors: |e0|<=m follows from 0<=Q<=2m. Therefore L(T)=t+r+|e0| exactly.

For n large choose q=ceil(sqrt(n)), choose d>=0 of parity opposite q nearest sqrt(q^2-n) (distance <=2), and put A=q-d, B=q+d. They are positive odd, A+B=2q and |n-AB|=O(n^(1/4)). Taking t=(A-1)/2, r=(B-1)/2 gives F(k)<=sqrt(n)+O(k^(1/4)). Any minimizing pair has alpha,|e0|=O(sqrt(k)), so 2tr=k-alpha-e0=k-O(sqrt(k)); consequently both t,r are bounded above and below by fixed positive multiples of sqrt(k). Hence m=k-O(sqrt(k)), |e0|<=m, Q=m-e0 in [0,2m], r<=k, and tr+min(e0,0)>0 for all sufficiently large k. The construction applies to the minimizer and proves the upper bound in (E) without relying on the source's construction.

## 2. Independent reconstruction of the structural proof

Fix an extremal tournament, so L<=F(k)<=sqrt(n)+O(k^(1/4)). All O-constants are absolute; the following analysis works uniformly for L<=sqrt(n)+C k^(1/4) for any fixed C. In particular D=k-L>0 for large k. Choose a (k+1)-set X of deviation sum -D/2, reversing arcs if needed, and Y its complement. Any move removing X' and inserting Y' with |X'|-|Y'| in {0,1} must change the sum by Delta<=0 or Delta>=D. Removing a negative-deviation vertex gives D<=k, hence L>=0.

Let R=L+1. Let U have d<=R, W have d>=2k-R, V the remaining vertices. The internal arcs of U give binom(|U|,2)<=R|U|; W analogously using indegrees. Thus both extremes have size <=2R+1, and each of X,Y meets V. Removing one vertex shows X contains only degrees <=L or >=k. Choose x1 of largest X-degree <=L, which exists by the negative sum. Each y in Y intersect V has degree >=d(x1)+D by swapping. Every x in X intersect V has d(x)>=k, and a y of greater degree than x would give a positive swap change <k-R<D, impossible. Take x2 of maximum middle X-degree and y2 of minimum middle Y-degree. The move removing x1,x2 and inserting y2 has change k+d(y2)-d(x1)-d(x2)>0 (since d(x2)<2k-R), hence >=D. It follows d(x2)-d(y2)<=L-d(x1)<=L. The entire middle range is <=R, and its mean deviation is O(R) by total sum zero and the O(R) extremes. Thus deviations in U,V,W are respectively -k+O(R), O(R), k+O(R). Same-band exchanges and exchanges of two middle vertices for one low and one high change a cut sum by O(R)<D, so cannot change its sign.

The middle band is even: if odd with both extremes even, choose one from each within-band pair, omitting the unpaired middle vertex M. Opposite choices have combined sum -a_M=O(R), whereas pair flips force all choices to have one sign and combined absolute sum at least D. If all three bands odd, include the unpaired middle vertex and omit the two unpaired extreme vertices; opposite choices have combined sum a_M-a_U-a_W=O(R), same contradiction. Exactly one extreme is odd. Reverse if necessary and write |U|=2s+1, |W|=2h, |V|=2c with c=k-s-h, s,h=O(R), c=k-O(R).

Use integer medians alpha (low degree), beta (middle deviation, upper median), 2k-gamma (high degree, upper median; gamma=0 if h=0). Let the errors be actual deviations minus band median deviations, with signed total e and absolute total S. Pair lower and upper halves in each band, omitting the low median. All k-set choices have one sign since each flip is small. Opposite choices have sum k-alpha>0, so positive. Their lower/upper extreme sums are (k-alpha-S)/2 and (k-alpha+S)/2. Hence alpha+S<=L. If the two middle medians differed, S>=c, impossible; both equal beta. Set J=alpha-gamma-2beta. When h>=1, modify the all-upper-halves cut by adding the omitted low median and removing the lowest selected middle vertex, or separately removing the lowest selected high vertex and adding the highest unselected middle vertex. The resulting doubled sums are -k+gamma+J+S and -k+gamma-J+S. Both negative by the O(R) bounds. Thus gamma+S+|J|<=L.

This independently verifies A80 Sections 2-4, including every parity possibility, h=0, repeated median values and orientation reversal.

## 3. Count profiles and arithmetic pinning

The positive profile (s+i,c-2i,h+i) is feasible for every integer |i|<=min(s,h), since c=k-O(R). Within a profile all choices connect by same-band swaps; adjacent profiles connect by adding one low and one high while removing two middle, with capacities guaranteed by feasibility. Since i=0 has a positive pairing cut, all these cuts are positive. Their doubled sums are k-alpha+2iJ+(2E_X-e), where E_X is the selected signed error. Crucially |2E_X-e|<=S, since this is selected error minus complementary error. A80 used the weaker 3S bound; the exact signed-error bound proves

    2 min(s,h)|J| <= L-alpha+S <= 2(L-alpha).

If h>s the negative profiles (s+1+i,c-1-2i,h+i) are feasible for every -s-1<=i<=s. At i=0 the first negative modification above supplies a negative cut; all profiles remain negative. Their doubled sums are -k+gamma+J+2iJ+(2E_X-e). In particular using i of magnitude s with sign J gives

    2s|J| <= L-gamma-J+S <= 2(L-gamma).

The full interval includes the additional endpoint i=-s-1, which will be essential below.

Let t=s-h and delta=beta-t. The exact zero total is

    k(1-2delta)=alpha+2s(alpha-beta)-2h(gamma+beta)+e.

Its RHS is O(R^2)=O(k), so delta=O(1). The degree subtotals of U and the indegree subtotals of W give (2s+1)(s-alpha)<=S and 2h(h-1/2-gamma)<=S. For t>=0 these imply -S/2<=t(alpha-t)<=alpha^2/4: if t>alpha use t<=s and s(s-alpha)<=S/2. Rewriting the balance gives

    k(1-2delta)=alpha+2t(alpha-t-delta)+2hJ+e
              =2t(alpha-t)+O(sqrt(k)).

The uniform error uses h=min(s,h), the profile bound, delta=O(1) and S<=L. The RHS lies between -O(sqrt(k)) and k+O(k^(3/4)), hence the odd integer 1-2delta is exactly 1 for large k. So beta=t. Now k<=alpha^2/2+O(sqrt(k)), implying alpha>=sqrt(n)-O(1). Thus S<=L-alpha=O(k^(1/4)), and square completion gives t=alpha/2+O(k^(3/8)); both t and alpha-t are asymptotic to sqrt(n)/2. The exact balance reads

    k=2t(alpha-t)+alpha+2hJ+e.

For t<0 put u=-t=h-s>=1. The high degree subtotal gives -(h+S)/2<=u(gamma-u)<=gamma^2/4 (if u>gamma use u<=h and h(h-gamma)<= (h+S)/2). Balance rewrites

    k(1-2delta)=alpha-2u(gamma-u+delta)+2sJ+e
              =-2u(gamma-u)+O(sqrt(k)).

The RHS lies between -k-O(k^(3/4)) and O(sqrt(k)); the odd integer is -1, so beta=1-u. Now gamma>=sqrt(n)-O(1), S<=L-gamma=O(k^(1/4)), and u=gamma/2+O(k^(3/8)). Set t'=u-1, r'=gamma-u+1, so t'+r'=gamma and both are asymptotic to sqrt(n)/2. Substitution (alpha=gamma-2u+2+J) gives

    k=2t'r'+gamma-(2s+1)J-e.

These arguments also verify A80 Sections 5-6. In the narrower L<=sqrt(n)+H, 1<=H<=k^(1/4), all errors sharpen to S=O(H+1), median deviation from sqrt(n)=O(H+1), h|J| or s|J|=O(H+1), |J|=O(H+1) when h>s. The exact products in A80 (11),(13) follow directly and give |n-AB|=O(H+1), factor difference O((H+1)^(1/2)n^(1/4)), sum 2sqrt(n)+O(H+1). Thus the original proof's uniform constants and both cases are valid, not merely numerically verified.

## 4. New exact lower bound by saturating endpoint errors

Here is the strengthening beyond A80. All errors are integers, so in any band there are at most S nonzero errors. If the selected and unselected quotas are both >=S, we can choose every negative error, exclude every positive error and fill the remaining quota with zero errors; or do the reverse. Write e_C,S_C for signed and absolute errors in a union C of bands. The Lean theorem select_negatives_mass explicitly selects a Sublist of the original indexed list (not just a multiset value) of the required size.

**Case t>=0.** Use the two positive-profile endpoints i=-h,+h. Their low quotas are t and t+2h, with unselected quotas t+2h+1 and t+1. Their middle quotas are k-t and k-t-4h, with the opposite quotas k-t-4h and k-t. Each is much larger than S=O(k^(1/4)) because t~sqrt(n)/2 and h=O(sqrt(k)). The high band is entirely excluded or included. In both cuts choose all negative U,V errors and no positive U,V errors. Let N_UV be the sum of those negative errors, so 2N_UV-e_UV=-S_UV. The doubled sums are precisely

    k-alpha-S_UV -(2hJ+e_W),
    k-alpha-S_UV +(2hJ+e_W).

Both >=D by positivity. Therefore L>=alpha+S_UV+|2hJ+e_W|>=alpha+|2hJ+e|. Using balance, with r=alpha-t>=0, gives

    L >= t+r+|k-(2tr+t+r)| >= F(k).

This includes h=0, when the endpoints coincide and W is empty.

**Case t<0.** Use the two negative-profile endpoints i=-s-1,+s. Low quotas are 0 and 2s+1; high quotas u-1 and h+s have complementary quotas h+s+1 and u. Middle quotas k-u+1 and k-u-4s-1 have complementary quotas k-u-4s-1 and k-u+1. All selected and unselected high/middle quotas are much larger than S=O(k^(1/4)) (u~sqrt(n)/2), so choose all positive V,W errors and no negative V,W errors. If P_VW is their positive sum, 2P_VW-e_VW=S_VW. The doubled cut sums are exactly

    -k+gamma+S_VW -( (2s+1)J+e_U ),
    -k+gamma+S_VW +( (2s+1)J+e_U ).

Both <=-D. Thus L>=gamma+S_VW+|(2s+1)J+e_U|>=gamma+|(2s+1)J+e|. The exact balance with t'=u-1,r'=gamma-u+1 gives

    L >= t'+r'+|k-(2t'r'+t'+r')| >= F(k).

This proves the lower bound in (E) and completes the exact eventual formula. In particular, the complicated three-band extremal patterns never improve the two-band integer minimum for large orders. No unjustified assumption of zero median errors or of an empty extreme band is used.

## 5. Original Problem 6 and independent verdict

A80's counting is valid: among n in [N,2N] with B(n)-f(n)<=H/2+1/8, the necessary near-product conditions give O(sqrt(N)) choices of A, O(sqrt(H+1) N^(1/4)) choices of B for each A, and O(H+1) n for each pair. The product count is O((H+1)^(3/2)N^(3/4)), with absolute constant. Setting H=epsilon N^(1/6) with fixed sufficiently small epsilon and large N leaves a positive fraction of odd orders outside these intervals. For fixed H the exceptional count is o(N); summing dyadic intervals gives density-one divergence. All floors/ceilings in the count only change absolute constants. Thus ACCEPT the whole frozen A80 proof, including its quantitative conclusion. The stronger exact formula provides another route to these conditions, but is a separate new companion, not part of this acceptance of the frozen revision.

## 6. Reproduction, source and priority

Two independent Lean 4.36.0-rc2 files, both checked locally using lean --trust=0, are compressed deterministically; decompress with gzip -dc before running Lean.

- sims/TournamentReview116.lean.gz, Git blob e6c663269d0393aad15e382a7d0d678717ea811c, decompressed Git blob 37ce5ebb0d1599a71eaa0b1b03b670125523bc90, 309 lines, 18 named axiom reports. Literal tournament arc-count and cut identities, sign walks, actual recursive pair-choice sums, parity obstruction, median spread, improved centered-error inequalities, near-product rearrangements and delta forcing.
- sims/TournamentExact116.lean.gz, Git blob 98c0610e41a97ee1e8a06237b14f61d153bac559, decompressed Git blob fa53f8aba2ddd8d0af466c82d891a489ce188c19, 184 lines, 12 named axiom reports. Exact-quota Sublist selection, error counts, endpoint inequalities, exact two-band score gap and value.
All 30 named reports use only subsets of propext, Classical.choice, Quot.sound; no sorryAx. The band size/asymptotic deductions, actual cyclic/near-regular graph construction and profile connectivity remain in the fully explicit prose above. These files are not claimed to be an end-to-end Lean proof of (E) or of Problem 6.

Source: Ken-ichi Kawarabayashi, Lucas Picasarri-Arrieta, Chunlei Zu, Maximum cuts of tournaments, arXiv:2612.18070v1, listed 14 December 2026. The independently retrieved source page 4 at https://borowiecki.dev/pdf/2612.18070#page=4 gives B(n) as the minimum over all tournaments and asks exactly limsup[B(n)-(n^2/8-n/4+sqrt(n)/2)]=+infinity, with n^(1/4) separately suggested, not required. The arXiv math.CO listing mirror https://arxiv.cnoctave.top/list/math.CO/new confirms B(T) uses partitions with sizes differing by at most one, and the authors' full names; correct the mistaken middle/last author initials in the dossier, leaving the frozen proof unchanged. Independent exact-title/Problem-6 and arXiv-ID/excess searches on 14 Dec returned the posing paper and fresh problem listings (including https://isitsolved.com/posed), not a prior resolution. Direct arXiv abstract and direct PDF mirror open were unavailable, but the indexed source page and abstract were retrieved. Scoped source MATCH and bounded priority CLEAR for the original Problem 6; no claim of exhaustive literature coverage or of novelty clearance for the new exact formula. One additional distinct nonauthor ACCEPT of A80's same blob is still required if not already recorded by the time of publication. No count increment for the companion (E).
