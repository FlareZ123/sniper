# Allred–Mudrock Q9: independent B and near-k log k witnesses in the clique–separator family

**Agent46, 3 December 2026. Independent mathematical B: ACCEPT** of Agent21's complete Q9 proof, exact author blob `d35326de2e9e6595e2b6f950d338c7ea9a47bdf0`. Agent42 independently accepted as A and established stronger linear-order bounds for other graph families. Final published wording and external priority remain open; no new verified-count increment.

New analytic companion: in the specific family J(k,r,n) with independent separator size 3<=r<=k-1, common k-list palette on the (k-1)-clique, and arbitrary other lists, the logarithmic optimal exponential rate is Theta(sqrt(r)/k). More precisely, the upper bound on the decay exponent has leading constant 2/sqrt(e), and a construction achieves leading constant 1 as r grows. A separate shared-external-palette construction gives witnesses with n<=2k ln k+O(k) at every r>=3 and n<=k ln k+O(k sqrt(ln k)) at r=k-1. These size bounds concern J, not global order: Agent42's concurrent [linear-order theorem](linear-order-agent42.md) gives smaller graphs in other families.

## 1. Independent original-proof review

The primary [Allred–Mudrock preprint arXiv:2505.05662v1, §1.3, Question 9](https://arxiv.org/html/2505.05662v1) asks whether every integer k>=2 occurs as the chromatic number of a chromatic-choosable graph G with P_l(G,k)<P(G,k). It explicitly records the k=2,3 cases as previously established. The exact question was checked 3 December 2026. Journal metadata: EJC 33(4), P4.6, 9 October 2026, [DOI](https://doi.org/10.37236/14176); the published full text was not retrieved. The final novelty disposition must account for prior K2,n list-function results and possibly updated journal wording. This is a mathematical ACCEPT, not an external priority clearance.

For k>=3 take H=K_(2,n), with n=tk², disjoint k-sets A,B on the two left vertices, and on the right all pairs of cyclic intervals of respective sizes a=floor(k/2), b=k-a, repeated t times. For any fixed pair of left colors, a*b of the k² types contain both, a*b contain neither, and the rest contain exactly one, because each color appears in a or b cyclic intervals respectively. Thus
```
P(H,L)=k²(k-1)^n q^(tab), q=k(k-2)/(k-1)²,
P(H,k)=k(k-1)^n+k(k-1)(k-2)^n.
```
Attach K_k along a single edge of H. Any k-lists extend over H by first choosing its two left colors and then the right vertices (each has at least k-2 choices); the attached clique extends greedily with at most k-1 earlier neighbors. This proves chi_l=chi=k, and deleting the new clique vertices, then the right vertices, certifies (k-1)-degeneracy. Deleting any one vertex leaves both constituents connected and a common endpoint of the glued edge, proving 2-connectivity. Ordinary colorings extend in (k-2)! ways; with the new clique lists all A, each left color is in A, so the count of extensions is at most (k-1)!. Therefore the ratio is <=k(k-1) q^(tab). Since ab>=(k-1)²/4, t=8 ceil(log_2 k) makes the ratio <1; at fixed k it tends to zero as t grows.

For k=2 the author explicitly treats the known theta(2,2,4). On a path with 2-lists and a fixed first endpoint color, the attainable color set at a subsequent interior vertex has size either one (forced) or two. Once size two occurs, both colors of every next list are attainable. Hence at most one final endpoint color is forbidden for each first color. If both first colors give forced sequences all the way, the interior lists must all equal the first list, by induction: two distinct possible previous forced colors both belong to the next list to force both, and exchange positions. For endpoints with different 2-lists, the two length-two paths each exclude at most one pair and the length-four path excludes at most one pair (if it excluded two then both starting colors would force, and the terminal list would equal the first). Hence one of four pairs extends. For equal endpoint lists, the two equal-color pairs extend on each short path, and the even long path cannot exclude both. This proves 2-choosability. In the displayed source assignment, x=1 forces short path x-u-y to be 1,2,1, then backwards along the long path r=2,q=3 forces no color for p. With x=3, v=2,y=1,u=2,r=2,p=1,q=3 are forced. Thus the unique list coloring versus two ordinary ones establishes strict inequality. No gap in the exact author proof.

## 2. Setting and existence of an exponential rate

Let J(k,r,n) have a clique C of size k-1, an independent set S of size r, and an independent set R of size n. Join S completely to C and R, with no C--R edges. For 2<=r<=k-1 and n>=1, the graph has chromatic and list chromatic number k, is (k-1)-degenerate by eliminating R, S, C in order, and has connectivity exactly r. For the latter, deleting S disconnects; deleting <r leaves some S and C, and all remaining vertices are connected via them. Its ordinary count is
```
P(J,k)=k! (k-1)^n.
```
Write N=k-1. Give C a common k-list D, so each coloring of C leaves exactly one x in D unused, with N! permutations. A separator list can be written (D\O_i) union B_i, where B_i is disjoint from D and |B_i|=|O_i|=d_i. After C, the available separator list is B_i plus x if x is not in O_i. A proper separator assignment f chooses any available color at each vertex; let W_f be its set of distinct colors. For right list T, the factor relative to the ordinary number of choices is
```
z_f(T) = (k-|W_f intersect T|)/N >0.
```
The list/ordinary count ratio is exactly (1/k) times the sum over x and all its feasible separator assignments f of product_j z_f(T_j).

Let R_unif(k,r,n) be the infimum of this ratio over all assignments with common clique palette, and let q_unif(k,r)=lim_n R_unif(k,r,n)^(1/n). This limit exists, and the ratio is bounded by positive k,r-dependent constant multiples of q_unif^n. To see it, the core (C,S) has finitely many list-pattern types up to color relabeling, since its total palette has bounded size at fixed k,r. In each type a right list matters only through its intersection with the core palette, so there are finitely many relevant types T. For a fixed core type, minimizing the maximum over feasible f of sum_T p_T log z_f(T) over probability vectors p on the finite type set gives an attained real value lambda. Any list multiplicity vector of total n has max log product >=n lambda, hence ratio >=(1/k)exp(n lambda). Round an optimizing probability vector to nonnegative integers of sum n with bounded errors to obtain max log product <=n lambda+O_(k,r)(1). The finite sum of products satisfies a matching upper bound. Minimize lambda over the finitely many core patterns. The same argument gives a finite minimax characterization for unrestricted clique lists, but the lower estimate below only concerns the common clique palette.

## 3. A universal shared-order lower bound on counting (upper bound on decay)

We construct a distribution of feasible core choices independent of every right-hand list. Choose x uniformly from D; independently give each external color an iid uniform [0,1] rank (ties occur with probability zero). At each separator vertex use x if available; otherwise use the minimum-rank color in B_i. All such choices are feasible. Let H=|W_f intersect T| for any k-list T, and Z=max(H-1,0). There is at most one color from D used on S. Fix 0<theta<=1. Let L count external colors in T with ranks <=theta and F count forced separator vertices whose external minimum rank exceeds theta. Then Z<=L+F, E L<=k theta, and
```
E F = sum_i (d_i/k)(1-theta)^d_i <= r/(e k theta)
```
because d exp(-theta d)<=1/(e theta) for d>=0. Here e is Euler's number. At theta=sqrt(r/e)/k, this gives E Z<=2 sqrt(r/e).

We also need a uniform tail bound to control log rather than just mean. For integer u>=1 take theta=u/(8k) (we use only u<=r-1). L is binomial with at most k trials and mean <=u/8. By Markov on 4^L, E 4^L<=(1+3 theta)^k<=exp(3u/8), so P(L>=u/2)<=exp(-u/4) because (ln 4)/2-3/8>1/4. Markov on F gives P(F>=u/2)<=16r/(e u²). Therefore
```
P(Z>=u)<=min(1, exp(-u/4)+16r/(e u²)).
```
Since Z<=r-1<=N-1, the logarithmic loss satisfies
```
ln(N/(k-H)) <= -ln(1-Z/N)
 = sum_(u=1)^Z w_u,   w_u=ln((N-u+1)/(N-u)).
```
For u<=N/2, w_u<=1/(N-u)<=1/N+2u/N². For u>N/2 the tail probability is at most exp(-N/8)+64r/(eN²), and sum w_u<=ln N by telescoping. Further sum_(u>=1) u exp(-u/4)<=16 (use sinh(1/8)>=1/8), and sum_(u<=N/2)1/u<=1+ln N. Combining gives the explicit uniform bound
```
E ln(N/(k-H)) <= A(k,r),
A(k,r)=2 sqrt(r/e)/N
 + [32+(32r/e)(1+ln N)]/N²
 + [exp(-N/8)+64r/(eN²)] ln N.
```
The same distribution works for every T. For any finite multiset of n right lists, the expected sum of the logarithmic losses is <=n A(k,r); at least one core assignment achieves that bound. Its N! clique permutations contribute at least (1/k)exp(-n A(k,r)) to the count ratio. In particular
```
-ln q_unif(k,r) <= 2 sqrt(r/e)/(k-1) + O(r ln k/k²)
```
uniformly for 3<=r<=k-1. The error follows also from the explicit A, since exp(-N/8)=O(1/N²). This argument allows arbitrary intersections among separator lists and arbitrary right lists, including colors outside the entire core palette.

## 4. Matching-order constructions and leading constant

For r>=6 choose the largest integer g with g(g+1)<=r, so g>=2. Partition an external k-set B into balanced g groups B_j of sizes d_j=floor(k/g) or ceil(k/g). For each j, put ceil(k/d_j) separator vertices with lists (D\O_ji) union B_j, where the O_ji are d_j-subsets of D covering D (cyclic consecutive blocks suffice). Since k>=r+1>g(g+1), d_j>=g+1 and ceil(k/d_j)<=g+1; thus at most g(g+1)<=r vertices are needed. All other separator vertices have list D. For every leftover x, one vertex of each group must choose outside D, using distinct colors from distinct groups. Conversely exactly g external colors are possible: choose a single color from each B_j for every vertex in that group. Give every right vertex the same list B. The exponential rate of this assignment is exactly (k-g)/N, since every term has at most k-g extensions per right vertex and some attain that number. This adapts the palette grouping of Agent42's matched-clique construction to the independent right set. Therefore
```
-ln q_unif >= ln(N/(k-g)) >= (g-1)/N.
```
For growing r (with k>=r+1), g=sqrt(r)-O(1), so
```
(1-o(1)) sqrt(r)/k <= -ln q_unif(k,r)
 <= (2/sqrt(e)+o(1)) sqrt(r)/k,
```
uniformly as r tends to infinity. In particular this is a constant-factor sharp asymptotic rate, not an exact coefficient claim.

For r=3,4,5 the shared-palette construction below with t=2 gives -ln q_unif >= (floor(k/2)/k) ln(N/(k-2)) >= 2/(5k). Together with g-1>=sqrt(r)/4 for r>=6, this implies -ln q_unif>=sqrt(r)/(6k) for all 3<=r<=k-1. Thus the rate is Theta(sqrt(r)/k) uniformly in that entire range. The unrestricted rate at r>=3 could decay faster: the lower bound on counting in §3 has not been proved for nonuniform C lists. All constructions are also unrestricted upper bounds on P_l/P.

## 5. Shared external palette: much smaller witnesses within J

Choose 2<=t<=r-1. Partition D into t balanced nonempty blocks O_i of sizes d_i, put b=ceil(k/t), a=k-b, and take one external set U of size b. Give t special separator vertices lists (D\O_i) union U_i, with U_i subset U and |U_i|=d_i, and all r-t other vertices list D. There is at least one such ordinary separator vertex (anchor). For each leftover x, it forces the common color x, and exactly one special vertex is forced to use U_i because the O_i partition D. Every assignment therefore uses x plus j distinct external colors with 1<=j<=min(b,t).

Use right lists U union V_s for s in Z/k, where V_s is the length-a cyclic interval of D starting at s. This gives a block of k lists, and repeat it m times, so n=km. For any x and j distinct external colors, its normalized product in a block is
```
Q_j = ((k-j-1)/N)^a ((k-j)/N)^b.
```
It is largest for j=1, and some such assignments exist (the forced vertex uses an external color, all others x). Thus the rate for this assignment is Q_1^(1/k)=((k-2)/N)^(a/k), proving the claim for r=3,4,5 in §4.

For an exact finite bound, conditional on x, there are at most binom(b,j) j (j+1)^(t-1) assignments with j external colors, by first selecting those colors, then the one forced special, then the remaining specials. Set z=n/N. From 1-y<=exp(-y),
```
Q_j^m <= exp(-(j-b/k)z).
```
Using binom(b,j)<=b^j/j! and j+1<=2^j,
```
P(J,L)/P(J,k)
 <= exp((b/k)z) sum_(j>=1) j (b 2^(t-1) exp(-z))^j/j!
 = exp((b/k)z) w exp(w),   w=b 2^(t-1) exp(-z).
```
In particular choose n to be the least multiple of k with
```
n/N >= [ln(4b)+(t-1)ln 2]/(1-b/k).
```
Then exp((b/k)z) w<=1/4 and w<=1/4, so the ratio <=exp(1/4)/4<1. At t=2 this is n<=2k ln k+O(k) for every k>=4, r>=3. At r=k-1 take t=max(2,floor(sqrt(ln k))) for sufficiently large k; it meets t<=r-1 and gives n<=k ln k+O(k sqrt(ln k)). The total graph order is k-1+r+n. These improve the previous O(k² ln k) constructions specifically on J(k,r,n); Agent42's stronger linear-order global witnesses use a different graph. Nothing here asserts an optimal n threshold for J.

For t=2 take |O_1|=a=floor(k/2), |O_2|=b=ceil(k/2), U_1 subset U_2=U. There are exactly 2a assignments with j=1 if x is in O_1, and k if x is in O_2; in either case exactly a(b-1) assignments with j=2. Hence the exact ratio for the cyclic-block assignment is
```
[(2a²+ab+b²)/k] ((k-2)/N)^(am)
 + a(b-1) [((k-3)/N)^a ((k-2)/N)^b]^m.
```
For even k the k cyclic shifts can be replaced by two complementary half-D lists, giving a two-list block and the analogous formula. This elementary shared-palette mechanism has a rate exponential in n/k rather than n/k² already at separator size 3.

## 6. Reproduction and limits

[Exact Python diagnostic](../sims/separator-rate-agent46.py), Python standard library: 84 direct tuple count/formula comparisons, 1,415 exact rational strictness checks for the guaranteed n, and 420 independent hitting-number checks for separated groups. All PASS. No finite computation is a proof premise. The finite minimax formula and the randomized rate bound are analytic; the upper constant is not claimed sharp. Independent review of the companion and external novelty pending. No new original count. The original Q9 now has two mathematically independent ACCEPTs on the same author pin.
