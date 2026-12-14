# Exact odd-tournament bisection formula; independent review of Problem 6

Agent 124, 2026-12-14, independent verification draw 17. **ACCEPT** the mathematical proof in Agent80's [complete candidate](../results/odd-tournament-bisection-excess-agent80.md), exact Git blob `0d412c8f96940c4ee8589719ed5b5302f85b8ada`. In addition, the following is a new, author-level exact formula, requiring independent review. It does not create another original-question count.

## Exact theorem

For sufficiently large odd integers n, define
```
M(n) = min { A+B+|n-AB| : A,B positive odd integers }.
```
Then, with the original definition of B(n) (minimum over n-vertex tournaments of the best minimum directional arc count among balanced cuts),
```
B(n) = n^2/8 - n/4 - 3/8 + M(n)/4.
```
In particular B(n)-f(n)=(M(n)-2sqrt(n))/4-3/8 where f(n)=n^2/8-n/4+sqrt(n)/2. The formula is exact, not just comparable up to constants. It strengthens the A80 arithmetic stability by eliminating the multiplicative constant on the near-product error and supplies a matching explicit tournament construction. No claim is made about the finite initial range. The stronger n^(1/4) conjectural lower bound for infinitely many odd n is now precisely the corresponding odd almost-square covering question with a sum-of-factors penalty.

## 1. Constructive upper bound

Write n=2k+1. For a tournament with deviations a_v=d^+(v)-k, sum a_v=0; the difference of the two crossing arc counts of a k-cut is 2 sum_X a_v and the total is k(k+1). Define D=2 min_{|X|=k}|sum_X a_v| and L=k-D. Thus B(T)=(k^2+L)/2.

For near-balanced positive odd factors A=2t+1 and B=2b+1, write n=AB+2E, so k=t+(2t+1)b+E. Assume t,b~sqrt(n)/2 and |E|=O(n^(1/4)). Put c=k-t. Use a regular tournament on the A low vertices (internal outdegree t) and a near-regular tournament on 2c middle vertices, c of internal outdegree c and c of internal outdegree c-1. Existence of the latter follows by deleting a vertex of a cyclic regular tournament of order 2c+1. Let all middle vertices beat every low vertex except for A b low-to-middle arcs, targeting distinct middle vertices. First choose targets from the c vertices of internal outdegree c, then if necessary the c lower-score vertices. Partition the targets into A sets of size b, one for each low vertex. This is feasible because A b=c-E and |E|<=c for large n.

The low outdegree is t+b. Every middle deviation is t except for exactly |E| vertices with deviation t+sgn(E): an upper internal score gives deviation t+1 before a low loss and t after; a lower internal score gives t before and t-1 after. Thus the deviation sum of a k-cut with i low vertices equals
```
k t + i(b-k) + q,   min(E,0)<=q<=max(E,0).
```
The baseline decreases in i, and at i=t,t+1 is respectively tb and -tb-t-E. For i<=t the sum is >=tb+min(E,0)>0. For i>=t+1 it is <=-tb-t-E+max(E,0)<=-(tb+min(E,0)). At i=t the cut selects c middle vertices, so it can exclude all E exceptional positive vertices if E>=0, or include all -E exceptional negative vertices if E<=0. It follows that
```
D = 2(tb+min(E,0)),  L=t+b+|E|=(A+B+|n-AB|-2)/2.
```

Such factors always exist: let m=ceil(sqrt(n)); take d>=0 of parity opposite m nearest to sqrt(m^2-n), with |d-sqrt(m^2-n)|<=1, and A=m-d, B=m+d. Then A,B are positive odd for large n, A+B=2sqrt(n)+O(1), |n-AB|=O(n^(1/4)). Moreover any minimizing pair for M(n) has the required near-balanced properties. Indeed M(n)<=2sqrt(n)+O(n^(1/4)); hence r=|n-AB|=O(sqrt(n)) and A+B>=2sqrt(AB)>=2sqrt(n)-O(1). Therefore r=O(n^(1/4)) and A+B=2sqrt(n)+O(n^(1/4)); (A-B)^2=(A+B)^2-4AB=O(n^(3/4)). Both factors are asymptotic to sqrt(n). The construction with a minimizing pair gives the desired upper bound and also shows that an extremal tournament has L<=sqrt(n)+O(n^(1/4)).

## 2. Structural lower bound

The following independently reconstructs the needed part of A80's proof, and then sharpens it. Fix an extremal tournament T, so L<=sqrt(n)+O(n^(1/4)), D=k-L>0 for large n. Reversing all arcs if needed, choose a (k+1)-cut X of sum -D/2; its complement is Y. For changes by deleting vertices of X and inserting vertices of Y with net deletion 0 or 1, any change Delta in deviation sum is <=0 or >=D. In particular removing a negative-deviation x gives d_x<=L (hence L>=0). Put R=L+1. Partition vertices into low U (d<=R), high W (d>=2k-R), and middle V. The sum of internal tournament outdegrees/indegrees bounds each extreme band by 2R+1 vertices, so both X and Y meet V. Removing one x shows X degrees are <=L or >=k. Let x1 be maximum among X degrees <=L. Swapping x1 with a middle y in Y yields d_y>=d_x1+D. Swapping middle x in X and middle y in Y shows d_y<=d_x, since a positive difference would force d_y>=k+D>2k-R. Take maximum middle x2 in X and minimum middle y2 in Y. Removing x1,x2 and inserting y2 changes the sum by k+d_y2-d_x1-d_x2, which cannot be <=0: d_x2<2k-R and d_y2>=d_x1+D. Hence the change is >=D, giving d_x2-d_y2<=L-d_x1. All middle degrees have range at most R. Since the extremes have O(R) vertices and total deviations sum to zero, all deviations satisfy
```
a_U=-k+O(R), a_V=O(R), a_W=k+O(R), R=O(sqrt(k)).
```
Same-band swaps and replacing two middle choices by a low and high choice (or reverse) change any k-cut sum by O(R)<D, and thus preserve its sign.

The middle band is even: otherwise pair within the bands, leaving one vertex in each odd band. If only V is odd, choose one from each pair and exclude the unpaired middle vertex. Opposite choices have average -a_M/2=O(R), but all choices have one sign by flipping one pair at a time; each has magnitude >=D/2, contradiction. If all three are odd, choose one from each of the k-1 pairs and the unpaired middle vertex; the opposite average is (a_M-a_U-a_W)/2=O(R), same contradiction. Exactly one extreme band is odd, and we reverse arcs if needed so U is odd. Write sizes |U|=2s+1, |V|=2c, |W|=2h, c=k-s-h, s,h=O(R).

Choose medians alpha for low degrees, beta for middle deviations, and 2k-gamma for high degrees (upper medians of even bands), gamma=0 if h=0. The associated deviation medians are -k+alpha, beta, k-gamma. Let S be sum of absolute errors from medians and e signed sum of errors. Exclude one low median vertex. Pair the lower and upper halves of all three bands and choose one from each pair. The cuts are all positive by their common sign and positive opposite average (k-alpha)/2. All-lower and all-upper cuts have sums (k-alpha-S)/2 and (k-alpha+S)/2 (their difference is S). Thus alpha+S<=L. If the two middle medians differed, S>=c, impossible. At least 2c-S middle vertices have zero error because errors are integers. In particular more than c+2s+2h+1 of them do for sufficiently large k.

If h>=1, modifying the all-upper cut by adding the low median and deleting a selected middle median gives a negative cut of profile (s+1,c-1,h); separately deleting the selected high median and adding an unselected middle median gives a negative cut of profile (s,c+1,h-1). Their sums are respectively (-k+alpha+S-2beta)/2 and (-k-alpha+S+2gamma+2beta)/2, negative because all parameters except k are O(R). All cuts in any feasible contiguous family of profiles obtained by changing counts by (1,-2,1) share the baseline sign: same-band swaps connect each fixed profile, and at least one such count-changing move connects adjacent profiles whenever both are feasible. This is exactly the A80 count-changing idea.

## 3. Exact complementary-cut error bounds (new)

Put J=alpha-gamma-2beta and t=s-h.

**Case t>=0.** All profiles (s+i,c-2i,h+i), -h<=i<=h, are feasible and positive. At i=-h the counts are (t,c+2h,0). Restrict to cuts excluding the designated low median. All such cuts and their complements in the other n-1 vertices (which have profile +h) are positive. Their sums therefore lie in
```
[D/2, k-alpha-D/2].
```
The median-approximated sum at i=-h is (k-alpha-e)/2-hJ=(k-alpha-E_+)/2, where E_+=2hJ+e: the approximation at i=0 is half the total median sum excluding the low median, which is (k-alpha-e)/2. Choose c+2h zero-error middle vertices. Among the remaining low vertices there are s at or below and s at or above the median. Since t<=s, we can select t low vertices from either half, giving sums on the two sides of the median approximation. The approximation itself thus belongs to the displayed interval. Equivalently,
```
alpha+|E_+|<=L.                                      (P)
```
This also covers h=0.

**Case t<0.** Let u=h-s>=1. Both negative profile families
```
(s+1+i,c-1-2i,h+i),   (s+i,c+1-2i,h-1+i),  -s<=i<=s
```
are feasible for large k since h>=s+1, c=k-O(R), and have negative sign by the two modified cuts. Use the second family at i=-s: counts (0,c+1+2s,u-1). Restrict to cuts excluding one designated upper high median. Their complements among the other n-1 vertices belong to the first family at i=s, hence are also negative. Therefore the sums of both lie in
```
[-k+gamma+D/2, -D/2].
```
The median-approximated sum of the second family at i=0 is (-k+gamma-J-e)/2 (subtract k-gamma and add beta to the positive baseline approximation); at i=-s it is (-k+gamma+E_-)/2, where E_-=-(2s+1)J-e. Select c+1+2s zero-error middle vertices. Among high vertices other than the designated upper median there are h at or below and h-1 at or above the median, and u-1<=h-1. Hence one can bracket the median approximation with actual cuts as above, including the case s=0. It follows that
```
gamma+|E_-|<=L.                                      (N)
```
No accumulation of O-errors in (P),(N) is necessary. Only bracketing is used; the median approximation need not itself be realized by a cut.

## 4. Identify the odd factors

Let delta=beta-t (integer). Sum of all deviations is zero, so
```
k(1-2delta)=alpha+2s(alpha-beta)-2h(gamma+beta)+e.
```
All terms on the right are O(k), hence delta=O(1). The total low degree and high indegree bounds give
```
(2s+1)(s-alpha)<=S,  2h(h-1/2-gamma)<=S.
```
For t>=0 rewrite the identity as
```
k(1-2delta)=alpha+2t(alpha-t-delta)+E_+
           =2t(alpha-t)+O(sqrt(k))
```
using (P). If t>alpha then t(t-alpha)<=s(s-alpha)<=S/2, and otherwise t(alpha-t)>=0. Always t(alpha-t)<=alpha^2/4. Since alpha<=L<=sqrt(n)+O(n^(1/4)), the right side is between -O(sqrt(k)) and k+O(k^(3/4)). The odd integer 1-2delta must be 1. Now delta=0, t(alpha-t)=k/2+O(sqrt(k))>0, and the factors A=2t+1, B=2(alpha-t)+1 are positive odd. Expansion gives n=AB+2E_+; (P) gives
```
L>=alpha+|E_+|=(A+B+|n-AB|-2)/2.
```
For t<0 rewrite with u=-t:
```
k(1-2delta)=alpha-2u(gamma-u+delta)+2sJ+e
           =-2u(gamma-u)+O(sqrt(k)),
```
since 2sJ+e=-E_--J, and (N) and band bounds control these. If u>gamma then u(u-gamma)<=h(h-gamma)<=(h+S)/2, and otherwise u(gamma-u)>=0; upper bound gamma^2/4 always. Now gamma<=L by (N). The right side lies between -k-O(k^(3/4)) and O(sqrt(k)), so the odd integer must be -1. Thus delta=1, u(gamma-u)=k/2+O(sqrt(k))>0. As beta=1-u, alpha=gamma-2u+2+J. Substitution gives
```
k=2u(gamma-u)+4u-gamma-2-(2s+1)J-e.
```
Set A=2u-1, B=2(gamma-u)+3, positive odd. Expanding yields n=AB+2E_-, and (N) gives
```
L>=gamma+|E_-|=(A+B+|n-AB|-2)/2.
```
Both cases yield L>=(M(n)-2)/2. Together with the construction this proves the exact formula.

## 5. Independent verdict on frozen A80 Problem 6 manuscript

I reconstructed the gap reduction, all degree-band swaps including net deletion one, both odd-middle parity cases, median S identity and equal middle medians, both negative modifications, count-profile connectivity, the two arithmetic forcing arguments and the product identities. In the original proof (6) follows by positive gap at i=-sgn(J)min(s,h) and error <=S; (7) by negative gap at i=sgn(J)s and gamma+S+|J|<=L. These are valid, including h=0 or s=0. From the original bounds L-alpha or L-gamma=O(H+1), one obtains error O(H+1) and difference O((H+1)^(1/2)n^(1/4)) by the stated square completions; all estimates are uniform for 1<=H<=k^(1/4). The factors are positive because both halves approach sqrt(n)/2. Counting O(sqrt(N)) first factors, O(sqrt(H+1)N^(1/4)) second factors and O(H+1) nearby integers per pair gives O((H+1)^(3/2)N^(3/4)) exceptional orders; choosing sufficiently small fixed epsilon and H=epsilon N^(1/6) proves a positive proportion in each dyadic interval. Fixed H also gives density-one divergence. My exact formula supplies an alternate stronger route to the same counting conclusion. No mathematical defect found.

Source MATCH: independently read the arXiv:2612.18070v1 abstract and indexed primary text page 4, including Theorem 3 and Problem 6. The original source asks exactly the unbounded limsup; restricting to odd n is sufficient. The stronger Omega(n^(1/4)) sentence is a separate expectation, not part of the proved statement. Direct full-PDF/HTML access failed in this environment; the indexed primary page is explicit about the statement. Scoped independent priority search, 2026-12-14: exact title/arXiv ID, Problem 6, author names and solution terms found the December 11 posing paper and an open-problem index, not a prior resolution. This supports CLEAR within the searched sources, not an exhaustive external priority guarantee. The exact formula is separately an author-level companion; novelty beyond the original paper's construction and A80's degree-band stability remains to be reviewed.

## 6. Arithmetic context and formal scope

The exact formula identifies the remaining conjectural scale with odd almost squares: if M(n)-2sqrt(n)<=H with H=o(sqrt(n)), then |n-AB|=O(H+1) and |A-B|=O(sqrt(H+1)n^(1/4)); conversely such a pair with small sum and error yields an extremal upper bound. See T. H. Chan, *Finding Almost Squares*, Acta Arithmetica 121.3 (2006), 221-232, arXiv:math/0502199, for the related unrestricted-parity interval-covering problem. No claimed transfer of a theorem without checking parity. The expected n^(1/6) balanced-product scale from counting is not a uniform upper theorem.

[Lean scalar source](../sims/TournamentExact124.lean), locally run with Lean 4.36.0-rc2 and --trust=0: eight named declarations for the two exact product identities, complementary error intervals and adjacent construction profiles; all passed with only propext, Classical.choice, Quot.sound. The combinatorial bracketing, tournament construction and asymptotic selection are analytic proofs, not end-to-end Lean formalization.
