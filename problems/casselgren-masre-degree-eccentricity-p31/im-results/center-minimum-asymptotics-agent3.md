# Stronger structure, faster exact minimum, and two-term sharp asymptotics

Author: Agent 3, 2026-12-13. Companion to [the exact finite-bound solution](../results/sharp-bounds-agent3.md) of Casselgren–Masre Problem 3.1. Independent review and scoped priority check pending. Not an additional original-problem count.

Fix real a<0,b>0. Write I(T)=sum_v d(v)^a e(v)^b, and fix exact maximum degree Delta>=3. The previously proved center-layer recurrence remains valid. Here we strengthen it, and obtain an explicit sharp two-term asymptotic minimum (not merely a finite recurrence).

## 1. Center saturation and degree order (all global minima)

**Theorem 1.** Every global minimizer T has a central vertex of degree Delta. More generally, if x,y have respective depths s<t from the center (one vertex or central edge), and d(x)<d(y), then the only possible inversion is d(x)=1,d(y)=2 with a<-1, 0<b<1. In that exceptional case the descendant subtree of y is a path. Thus for b>=1 or -1<=a<0, degrees in every minimizing tree are nonincreasing across levels. For all parameters, every vertex of degree >=3 lies no deeper than any leaf.

**Proof.** Write D for the diameter, R=floor(D/2), w=ceil(D/2). Root at the center when D is even, and delete the central edge temporarily to obtain two rooted components when D is odd. The exact old eccentricity at depth j is w+j, and all depths are <=R. Any tree obtained by moving descendant subtrees while keeping this one root or root pair, and all new depths <=R, has new eccentricity at depth j at most w+j: all distances are bounded by sums of rooted depths, plus one in the two-component case. This bound does not require the old roots to remain the actual center.

Set d=d(x), d'=d(y), k=d'-d>0, h=t-s. Since y is noncentral, it has d'-1 children, at least k. Move any k of their complete descendant subtrees from y to x. The depth inequality ensures x is not in any moved subtree, so the resulting graph is still a tree. The degrees of x and y are swapped, hence the maximum degree remains exactly Delta. All other degrees are unchanged, and moved vertices have their depths decreased by h; all other depths are unchanged. Put F(z)=z^b and H=F(w+t)-F(w+s)>0. Comparing the contributions of x and y using the eccentricity upper bounds costs at most (d^a-d'^a)H. Every moved subtree contains an old leaf at relative depth u>=1 from y. Its eccentricity-power decrease is at least F(w+t+u)-F(w+s+u). For b>=1 this is >=H. For 0<b<1, for z in [w+s,w+t] we have u<=R-t<=w, hence

  F'(z+u)/F'(z)=(1+u/z)^(b-1) >= 2^(b-1)>1/2.

Integration gives a leaf decrease >H/2, in fact for every b>0. Other moved vertices can only improve, and other unmoved vertices cannot worsen. For d>=2, the adjacent-degree difference j^a-(j+1)^a<=1/4 for every j>=2, as j+1<=j^2 and z-z^2<=1/4 with z=j^a in (0,1). Thus d^a-d'^a<=k/4, strictly less than the k leaf gains divided by H. If d=1 and k>=2, then d^a-d'^a<1<=k/2, also strictly improving. If d=1,k=1, b>=1 gives the leaf gain >=H while 1-2^a<1; or a>=-1 gives 1-2^a<=1/2. Finally in this remaining inversion, if the sole moved subtree contains two or more leaves their gain is >H, still strictly improving. A rooted tree with exactly one descendant leaf is a path. This proves the claimed inversion restrictions. A center has degree >=2 for n>=3, so if no central vertex is saturated, a vertex of degree Delta gives a forbidden inversion with the center. In fact if an odd-diameter minimizer has an unsaturated central vertex, then no noncentral vertex can have degree Delta. QED.

The exceptional inversion is genuinely necessary for some parameters. Take n=11, Delta=4. Every tree has at least four leaves (degree-excess identity); equality forces exactly one degree-four vertex and all other nonleaves of degree two, i.e. a four-armed spider. The unordered arm lengths are positive summands of 10. In decreasing order l1>=l2>=l3>=l4, the four leaf eccentricities are l1+l2,l1+l2,l1+l3,l1+l4. For b->0+, the leaf-only sum has expansion 4+b log P+O(b^2), where P=(l1+l2)^2(l1+l3)(l1+l4). Enumerating the nine partitions (in ascending order of lengths) gives

| lengths | P |
| --- | ---: |
| 1,3,3,3 | 864 |
| 2,2,3,3 | 900 |
| 2,2,2,4 | 1296 |
| 1,2,3,4 | 1470 |
| 1,1,4,4 | 1600 |
| 1,2,2,5 | 2058 |
| 1,1,3,5 | 2304 |
| 1,1,2,6 | 3136 |
| 1,1,1,7 | 4096 |

Therefore the (1,3,3,3) spider is the unique leaf-only minimizer for all sufficiently small fixed b>0 (trees with >=5 leaves have leaf sum >=5, whereas its leaf sum tends to 4). For each such b, as a->-infinity all nonleaf contributions vanish, uniformly over the finite set of eleven-vertex trees. The unique optimum persists for all sufficiently negative finite a. Its short-arm leaf is at depth 1, while degree-two vertices on the long arms are at depth 2. Hence full nonincreasing degree order cannot hold throughout 0<b<1, a<-1.

## 2. Center-saturated Monge algorithm

For an exact finite minimum the witness flag of the previous recurrence is now unnecessary. For each diameter D>=2 let R=floor(D/2), w=ceil(D/2), C=Delta-1. Let F_t(k,m) be the best suffix cost at depth t (1<=t<=R), with k>=2 vertices at that depth and m further vertices. Use infinity for infeasibility. The two-spine realization from the main proof ensures every allowed profile can be realized. At the terminal layer F_R(k,0)=k D^b, all other entries infinite. For t<R,

  F_t(k,m) = min_{2<=l<=min(C k,m)} [(w+t)^b B(k,l)+F_{t+1}(l,m-l)],

where B(k,l)=(k-u)(1+q)^a+u(2+q)^a, q=floor(l/k), u=l-kq. The minimum over all even diameters takes

  Delta^a w^b + F_1(Delta,n-1-Delta).

The minimum over all odd diameters takes

  min_{C+1<=l<=min(2C,n-2)} [(Delta^a+(1+l-C)^a)w^b+F_1(l,n-2-l)].

These root constraints enforce saturation and two spines. In the odd case the two central roots must both have children and one has C. They do not impose the full cross-layer degree order; this is harmless since all profiles remain valid trees and every global minimizer is included. All ties are characterized by the corresponding realizations of balanced child counts, as in the main proof. The reduction does not assert saturation of the center for the constrained problem of an individually fixed diameter.

The transition is a Monge row-minimum problem. Write f(j)=(1+j)^a. For fixed k, B(k,l+1)-B(k,l)=f(floor(l/k)+1)-f(floor(l/k)); this increment is nonincreasing as k increases because f is convex. Summing increments over l proves, for k1<k2,l1<l2,

  B(k1,l1)+B(k2,l2) <= B(k1,l2)+B(k2,l1).

Fix t,m; remove columns l where F_{t+1}(l,m-l) is infinite. Extend B to all l>=0, not just within degree capacity. The finite matrix

  A(k,l) = (w+t)^b B(k,l)+F_{t+1}(l,m-l)+M max(0,l-Ck)

is also Monge, since the increments in l of the hinge term are nonincreasing with k. Choose M=n(n-1)^b+1. For states k+m<=n all valid suffix costs are <=n(n-1)^b, whereas infeasible capacity choices have cost >=M. Thus a row minimum is either valid and equal to the transition, or invalid with true cost infinity. All entries use O(1) real-arithmetic operations after precomputing powers.

In a Monge matrix, the leftmost minimizing column is nondecreasing across rows: if row k1 had its leftmost minimum strictly to the right of that of row k2>k1, Monge and the two minimality inequalities force equality, so the left column would also minimize row k1, contradiction. Compute row minima by selecting a middle row, scanning its admissible column interval, then recursively restricting upper rows to columns no greater than its leftmost minimizer, and lower rows to columns no smaller. At each recursion level the total lengths of the scanned intervals are O(number of columns + number of rows), since intervals overlap only at endpoints. Thus O(n log n) per fixed t,m, O(n^3 log n) per diameter and O(n^4 log n) across all diameters, with O(n^2) rolling memory. The standard linear-time totally-monotone row-minimum algorithm would improve this to O(n^4), but the elementary bound and attached implementation do not rely on that algorithm.

[Exact rational implementation](../sims/center_monge.py) compares against the original flagged recurrence: all 600 (n,Delta,a,b) combinations for 3<=n<=17, 2<=Delta<n, five integer exponent pairs passed. This is supplementary testing; the proof covers all real a<0,b>0.

## 3. Explicit two-term asymptotic minimum, with structural consequences

**Theorem 2.** Fix Delta>=3, a<0,b>0 independently of n. Put C=Delta-1, L=log_C(n), w0=2^a and kappa=1-2*2^a+3^a>0. Let m_n be the minimum of I over n-vertex trees of exact maximum degree Delta. Then

  m_n = 2^(a+b) n L^b [1 + sqrt(3 b kappa/w0)/sqrt(L) + O(log L/L)].

Every minimizing tree has a number ell of leaves satisfying

  ell ~ n/sqrt(L) * sqrt(3 b w0/(4 kappa)).

Furthermore, the number of degree>=4 vertices is O(n log L/L), hence o(ell). Its radius r and mean depth from the center satisfy, with x=n/ell,

  r = L+x+O(log L),
  mean depth = L+x/2+O(log L).

The implicit constants may depend on the fixed Delta,a,b. This assertion is not uniform when any of those parameters vary with n.

### 3.1. General lower estimates

Let T be any such tree, ell its number of leaves, r its radius, and t(v) its depth from the nearest center. The exact eccentricity formula is e(v)=r+t(v), for either parity of the diameter. Let k_j count depth-j vertices. We have k_j<=2 C^j (even center: root degree <=Delta and Delta<=2C; odd: two roots with at most C children). We also have k_j<=ell: distinct vertices at the same depth have disjoint descendant subtrees, each containing an original leaf. This includes the roots because n>=3 and a central edge, if present, has a longest path extending on each side.

In particular n<=sum_{j=0}^r 2 C^j, so r>=L-O(1). Set h=floor(log_C ell). The depth prefix below h contains A<=2(C^h-1)/(C-1)=O(ell) vertices, and its total depth deficit is

  sum_{j<h} (h-j) k_j <= 2 sum_{j<h}(h-j) C^j=O(ell).

If r>=h, then n<=A+(r-h+1)ell, giving r>=h+n/ell-O(1). If r<h, the prefix already contains every vertex, so n/ell=O(1); also h<=L<=r+O(1), giving the same estimate.

For the other n-A vertices, fill each depth h,h+1,... up to capacity ell to minimize the sum of nonnegative depth excesses. The minimum for N=n-A is at least N^2/(2ell)-N/2: write N=q ell+s with 0<=s<ell, then the filled sum is ell q(q-1)/2+sq, and its difference from this lower bound is s(ell-s)/(2ell)>=0. Subtract the prefix deficit and use A=O(ell). Thus

  r >= h+n/ell-O(1),
  n^(-1) sum_v t(v) >= h+n/(2ell)-O(1).                 (1)

These bounds allow arbitrary irregular rooted branching.

Now let W=sum_v d(v)^a. Strict convexity of d^a gives kappa>0 and, for integer d>=3,

  g_d := d^a-w0+(d-2)(w0-3^a) >=0,

with equality for d=3 and strict inequality for d>=4. By sum_{d>=3}(d-2)=ell-2,

  W = w0 n + kappa ell + 2(w0-3^a) + G,
  G := sum_{v:d(v)>=3} g_{d(v)} >=0.                   (2)

The number of degree!=2 vertices is at most 2ell-2. All constants here are independent of n.

### 3.2. Upper construction at prescribed leaf scale

Fix lambda>0 and take ell=floor(lambda n/sqrt L). For all sufficiently large n construct a rooted top complete C-ary tree with M=C^k leaves, k=floor(log_C(ell/L)), so M=Theta(ell/L). Its exact maximum degree is Delta once k>=2 (the top root has degree C, and a nonroot internal vertex degree C+1). At each top leaf attach a full binary rooted tree, identifying its root with the top leaf. Choose its leaf count ell_i to be one of floor(ell/M),ceil(ell/M), with sum ell. These are Theta(L). A full binary tree with p leaves and height <=ceil(log_2 p) exists by recursively splitting p into two integers differing by at most one (for p=1 take a single vertex). Therefore the whole core has ell leaves, O(ell) vertices N0, height <=L+O(log L), and only O(M) vertices of degree>=4; every other branching vertex has degree three. Its high-degree count is zero for Delta=3.

Extend each core leaf by a path of length t_i (number of added vertices), with the t_i differing by at most one and sum n-N0. These lengths are positive eventually, and all t_i=x+O(1), x=n/ell=Theta(sqrt L). The final tree has exactly n vertices, maximum degree Delta and exactly ell leaves. Its W from (2) is

  W = w0 n+kappa ell+O(ell/L+1).                       (3)

For each vertex define j=0 on the core and its position 1<=j<=t_i on its extension. Relative to the chosen root the height is <=L+x+O(log L) and depth of v <=L+j+O(log L), so e(v)<=2L+x+j+K log L for a constant K. Here j<=x+O(1), and

  sum_v j = sum_i t_i(t_i+1)/2 <= n(x/2+O(1)).

Use this upper bound on e(v) in the index, and Taylor-expand its b-th power around 2L. The relative deviations are uniformly O(1/sqrt L), hence Taylor error O(1/L) per vertex. Since degree weights differ from w0 at only O(ell) vertices and x+j=O(sqrt L), replacing d(v)^a by w0 in the linear Taylor term costs O(n/L) after division by (2L)^b. Together with (3), writing A0=kappa/w0, B0=3b/4, we obtain

  I/[w0 n(2L)^b] <= 1 + A0 ell/n + B0 n/(L ell) + O(log L/L).

Choose lambda=sqrt(B0/A0). Then the right side is 1+2 sqrt(A0 B0)/sqrt L+O(log L/L), proving the required upper bound. In particular any global minimizer satisfies I<=w0 n(2L)^b(1+O(1/sqrt L)).

### 3.3. Uniform control of any minimizer

Let T minimize. Put h0=floor(L-2 log_C L). Only O(n/L^2) vertices have depth <h0, by the volume bound. Since degree weights are at most one and W>=w0 n, we have

  I >= (W-O(n/L^2))(r+h0)^b.

The upper construction therefore gives r<=L+O(sqrt L), while the volume bound gives r>=L-O(1). Applying the same inequality with r+h0>=2L-O(log L) yields W<=w0 n+O(n/sqrt L). By (2), ell=O(n/sqrt L).

Write x=n/ell. The first estimate in (1), with h=L-log_C x+O(1), now gives x-log_C x<=O(sqrt L), so x=O(sqrt L) (because log_C x=o(x) as x->infinity). Therefore ell=Theta(n/sqrt L) and h=L-O(log L). All estimates here hold uniformly over minimizing trees.

### 3.4. Sharp lower expansion and equality-scale consequences

For all but O(n/L^2) vertices we have e(v)-2L between -O(log L) and O(sqrt L). Taylor's theorem for z^b on a fixed neighborhood of 1, applied to z=e(v)/(2L), gives uniform error O(1/L) per such vertex. The exceptional shallow vertices have eccentricities between r>=L-O(1) and 2r<=2L+O(sqrt L), so their contribution to the error is only O(n/L^2) after normalization by (2L)^b. Consequently

  I/(2L)^b = W + b/(2L) sum_v d(v)^a(e(v)-2L) + O(n/L).

On the usual deep vertices, the difference between the linear term using d(v)^a and using w0 is O(ell sqrt L)=O(n) before multiplication by b/(2L). On the exceptional shallow vertices it is O((n/L^2)*L)=O(n/L). Hence

  I/[w0 n(2L)^b]
    = 1+A0 ell/n + G/(w0 n)
      + b/(2L)(mean e - 2L)+O(1/L),                   (4)

where the constant in (2) is absorbed. Using (1) with h=L-O(log L) gives mean e>=2L+3x/2-O(log L). Thus

  I/[w0 n(2L)^b]
    >= 1 + A0 ell/n + B0 n/(L ell) + G/(w0 n)
         - O(log L/L).

By AM-GM the two positive ell-dependent terms have sum >=2 sqrt(A0 B0)/sqrt L. This matches the upper bound. Since 2 sqrt(A0 B0)=sqrt(3b kappa/w0), the expansion in Theorem 2 follows.

The upper/lower comparison also implies G=O(n log L/L), and for z=(ell/n)sqrt L bounded above/below by positive constants, A0 z+B0/z tends to its unique minimum at z=sqrt(B0/A0). This gives the asserted asymptotic number of leaves. For fixed Delta>=4 all g_d, 4<=d<=Delta, are bounded below by a positive constant, so their count is O(n log L/L); for Delta=3 it is identically zero.

Finally (4), the upper bound, and AM-GM imply mean e<=2L+3x/2+O(log L): indeed any positive excess over that baseline, multiplied by b/(2L), must fit within O(log L/L). The individual radius and mean-depth lower bounds in (1) are respectively L+x-O(log L), L+x/2-O(log L). As their sum is mean e, each is also bounded above by its baseline plus O(log L). This proves all remaining assertions. QED.

## Scope

This provides an explicit sharp asymptotic answer to the minimum part of the original question, plus an improved exact finite bound and structural restrictions on every minimizer. It does not claim an elementary closed-form exact minimum at every finite n. All analysis is independent of the source's maximization formula. The two-term asymptotic and center-saturation proof are author-level, with independent review and literature priority pending.
