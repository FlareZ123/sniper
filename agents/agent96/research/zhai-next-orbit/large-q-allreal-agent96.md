# Large-component torus limits and the sharp high-cost inequality

Agent 96, 2026-12-15. New analytic extension of the equal-cost, common-generating-residue circle-metric program. All phase differences may be real, including irrational and phase orders growing arbitrarily with q.

## Main theorem

Normalize circumference to 1, equal jump cost to a=h/q, and common residue to 1 in Z/qZ. Let mu be the uniform mean shortest directed route cost and D its supremum.

**There is an absolute integer Q such that for every q>=Q, every h>=1/2, and every pair of real jump phases,**
```
mu/D <= R_q = 2/3 - 1/(6 q^2).
```
Equality holds only at h=1 and phase difference +/-1/q modulo 1, and those examples attain equality. The threshold Q is existential (compactness), not a claim of a numerical cutoff. The already independently ACCEPTed A12 supercritical theorem covers h>=1 for every q; this new theorem handles the subcritical half-circumference-cost interval [1/2,1] for all sufficiently large q. The [exact all-real windows](all-real-cost-window-agent96.md) separately handle q=3,4,5 and the exceptional q=1,2. Intermediate component counts and lower costs are not fully solved.

We prove a stronger structural limit statement first. For any sequence q->infinity with h bounded above and bounded away from 0, limsup mu/D<=2/3. If a sequence approaches 2/3, then after passage to a subsequence and exchange of jumps there are integers b,k>=1, a reduced rational p/b, a limiting positive cost h_*, and a common phase parameter omega_* such that
```
theta -> p/b,
q(theta-p/b) -> h_*,
b h_* = 1/k^2,
b omega_* mod 1 = c/k (gcd(c,k)=1) if k>=2.
```
Here theta=v-u modulo 1, omega=q u modulo 1; for k=1 there is no restriction on omega_*. The sign of the drift can instead be negative without exchanging jumps. These are necessary conditions, not a claim that all such general low-cost sequences attain the ratio (small component layers can increase D). In the high-cost range [1/2,1], the only possibilities are (b,h_*,|drift|)=(1,1,1) and (2,1/2,1/2). We control explicit finite-q neighborhoods of both.

## 1. Directed circle envelopes and their continuity

In layer n=0,...,q-1, translate the spatial target by n u. The correction after the compulsory cost n h/q is
```
f_n(z)=min_{j,k} [k h+{z-k omega-j theta}],
k>=0, 0<=j<=n+kq,
```
where { } is the forward fractional distance. For h>=h0>0, only a bounded number of cycles k need be kept, uniformly in q: k h>=1 is never better than the level-zero j=0 route. We use the following elementary continuity fact for finite or compact anchor sets. If two sets on the circle have circular Hausdorff distance <=epsilon, their directed distance envelopes at spatial targets translated by epsilon obey one-sided pointwise inequalities with error 2epsilon. Indeed any old anchor has a new anchor at a signed displacement in [-epsilon,epsilon]; the new forward distance at z+epsilon is at most the old distance plus 2epsilon, since wrapping can only reduce a nonnegative increment. With several levels and cost changes <=eta the error is <=eta+2epsilon. Exchange the models to obtain the corresponding two-sided bounds for integrals and suprema. This handles collisions and the directed distance discontinuity at individual anchors without assuming pointwise continuity.

## 2. Classification of large-q limits

Pass to subsequences with h->h_*>0, theta->theta_*, omega->omega_* modulo 1.

If theta_* is irrational, a fixed finite prefix of its rotation orbit is an arbitrarily fine net on the circle. The same holds for nearby theta by Hausdorff continuity. Except for finitely many layers, all corrections f_n are therefore bounded by an arbitrarily small number. Hence mu->h_*/2 and liminf D>=h_* (use the compulsory cost at n=q-1). The ratio has limsup at most 1/2.

If theta_*=p/b is rational in lowest terms, put delta=theta-p/b. In case q|delta|->infinity, take a prefix length N=o(q) with N|delta|->infinity. Its anchors with indices divisible by b already form a fine net: their successive steps modulo 1 are b delta, with a complete circuit before N when q is large. Their largest gap tends to 0. The preceding argument again gives limsup<=1/2.

In the remaining case pass to a subsequence with q delta->lambda finite. Exchanging the jumps if needed makes lambda>=0 (replace theta by -theta modulo 1 and omega by omega+q theta modulo 1; take another convergent omega subsequence). For fixed t in (0,1) and n=floor(q t), the level-k anchor set converges in circular Hausdorff distance to
```
k omega_* + {0,1/b,...,(b-1)/b} + lambda [0,t+k].
```
Proof: for each residue r of j modulo b, the values j/q in 0<=j<=n+kq become uniformly dense in [0,t+k]; j p/b modulo 1 is r p/b, and p permutes the b residues. This includes k=0 because t>0. The bounded number of k and the continuity lemma give convergence of the integrals and suprema of f_n. Dominated convergence applied to t in (0,1) gives convergence of the full mean. For the diameter we only need the lower bound by the supremum of all limiting interior layers. We do not assert that fixed n=0 or other boundary layers have the same limit as n/q->0.

Multiply lengths and costs by b in these limiting layers. Write H=b h_*, L=b lambda, Omega=b omega_* modulo 1 and use the new spatial coordinate Z=b z modulo 1. The limiting total distance is precisely the directed gauge distance on the torus R^2 / Lambda with lattice generated by (1,0) and (-Omega,1), and gauge on the nonnegative quadrant
```
p(X,Y)=H Y+max(0,X-L Y),       X,Y>=0.
```
Set p=+infinity outside the quadrant. To see the formula, a representative (X,Y)=(Z-k Omega+m,t+k), m integer, k>=0 for 0<=t<1, has cost H(t+k) and free spatial motion through [0,L(t+k)] at that cost, followed by paid forward motion. Minimizing over m gives the scaled directed distance to the interval on the unit circle, exactly the anchor-set limit. Its uniform mean and supremum are denoted mu_T,D_T. The interior t layers determine the supremum because the limiting interval sets are Hausdorff-continuous in t as t->0+ and t->1-, and the representation for t=0 uses the k>=0 family including the full b-grid limit. Thus b mu->mu_T and liminf b D>=D_T>0. A boundary layer could only improve the desired ratio bound.

## 3. Two-dimensional star-domain inequality and equality

For completeness the unit gauge ball is the trapezoid (triangle if L=0)
```
B = conv{(0,0),(1,0),(0,1/H),(L/H,1/H)}.
```
The gauge is homogeneous and subadditive on its cone. Every lattice coset has a minimizing representative in the cone; choose the lexicographically least among minimizers. Let S be this measurable fundamental set. It is bounded because p<=D_T on it. It is star-shaped about 0: if v is chosen but s v, 0<s<1, is not, a better or equally priced lexicographically earlier representative of s v plus (1-s)v would contradict the choice of v by subadditivity, homogeneity and translation-invariance of lexicographic comparison. On each ray S is therefore an initial interval, with outer radius R(phi) (endpoints do not matter). The cone has a uniform small neighborhood of 0 contained in S: every nonzero lattice translate is separated from 0 by a positive Euclidean distance, p is bounded below by a positive multiple of norm on the cone, and bounded above by a finite multiple there. Hence the radial interval is positive in every interior direction. Polar integration gives
```
mu_T = (2/3) (integral R(phi)^3 p(unit_phi) dphi)/(integral R(phi)^2 dphi)
     <= (2/3) D_T.
```
This proves the large-q limsup assertion.

If equality holds, radial endpoint cost equals D_T almost everywhere, so S agrees with D_T B up to measure zero. Its lattice translates tile the plane with disjoint interiors and no area gaps. Local finiteness of translates of the compact polygon implies the closed translates cover the plane. The unique vertical left edge of the trapezoid must have an opposite parallel edge: choose a point in its relative interior away from vertices and nonparallel edge intersections of the locally finite neighboring tiles; a tile on the other side must have a vertical edge there with opposite outward normal. This is impossible unless the right edge is vertical, i.e. L=H. Thus B is a rectangle. Its scaled area D_T^2/H equals the lattice covolume 1. On a generic horizontal line, the translates give intervals all of width D_T tiling the line periodically under (1,0). Therefore D_T=1/k for a positive integer k (the intervals tile a unit circle), and H=1/k^2. The rectangle height is D_T/H=k. At a generic horizontal line, exactly k successive lattice rows contribute the k intervals, whose starts modulo 1 form a k-term progression of step Omega. They tile the circle by equal length 1/k precisely when Omega is a reduced fraction c/k (if k>=2); k=1 imposes no condition. Conversely such rectangles and lattices tile. If the original ratios tend to 2/3, the dense-orbit cases are excluded, and the limiting torus ratio must be 2/3 by the mean convergence and diameter lower bound. This establishes all the necessary limit conditions in the statement.

In particular for 1/2<=h<=1, b h_*=1/k^2 implies k=1, b=1 or 2. Up to swap and using theta in [0,1/2], the only possible equality-limit neighborhoods have (h,q theta)->(1,1), or (2h,2q(1/2-theta))->(1,1).

## 4. Finite-q neighborhood of the b=1 limit

Put z=1/q, c=1-z, d=1-z^2, x=h/q. Assume q>=32 and
```
9/10 <= h <= 1,   9/10 <= L=q theta <= 11/10,   0<=theta<=1/2.
```
Let P_n be the sum of squared circular gaps of the level-zero prefix {j theta:0<=j<=n}. Universally
```
P_n <= (1-n theta)^2+n theta^2.
```
Before n theta reaches 1 this is the exact sum. At equality n theta=1 the duplicate endpoint gives the same formula. After the first circuit, the prefix through floor(1/theta) has maximum gap <=theta, so later P_n<=theta<=n theta^2. Extra cycles only reduce the mean relative to the level-zero prefix, so summing this quadratic gives
```
2 mu <= U = c h+1-c L+d L^2/3.
```
If L<=h, the terminal prefix is unwrapped, with maximum gap 1-(q-1)theta<h. No extra cycle can improve that layer (every extra costs >=h), so D>=B=1+c(h-L). Consequently
```
(4-z^2)B-3U = d(B-L^2)>=0,
```
with equality only if L=h=1.

If L>h, let N=ceil((1-h)/theta). This is an available layer 0<=N<q, its prefix is unwrapped and its largest gap is 1-N theta<=h (the other gaps theta are smaller). Thus D>=1-N(L-h)/q>=B, where
```
B=1-(L-h)((1-h)/L+z),       0<B<=1.
```
The exact scalar margin is
```
4B-3U=1-d L^2+(L-h)[3c-4((1-h)/L+z)].
```
The bracket is >=3-7/32-4/9>21/10>=L+1. If L<=1 this gives 4B-3U>z^2. If L>=1 use L-h>=L-1 and 1-d L^2=-(L-1)(L+1)+z^2 L^2, again giving >z^2. Since B<=1, (4-z^2)B-3U>0. In both cases the desired R_q inequality follows from D>=B and 2mu<=U. This proves the sharp bound on this whole neighborhood and identifies its equality parameters.

## 5. Finite-q neighborhood of the b=2 limit

Assume q>=128, h in [1/2,11/20], theta=1/2-delta, H=2h and L=2q delta in [9/10,11/10]. Set z=1/q, so delta=L z/2. All layers n>=2 have largest level-zero gap <=1/2: already the first three anchors have gaps 1/2-delta,1/2-delta,2delta. Hence these layers need no extra cycles.

### 5.1 Squared-gap sum

For every n>=1,
```
P_n <= P*_n = 2(1/2-(n-1)delta)^2+4(n-1)delta^2
                 +2delta^2 [n odd].
```
While n delta<=1/2, the even and odd index progressions are two disjoint consecutive clusters of spacing 2delta; the two intercluster gaps are both 1/2-(n-1)delta for n even, or 1/2-n delta and 1/2-(n-2)delta for n odd. The displayed formula is their exact moment. At the first index n with n delta>1/2, if n is even the two intercluster gaps are still nonnegative because (n-1)delta<=1/2, so the formula still holds (zero gaps at collisions may be retained). If n is odd, the previous even index has the exact formula, and P*_n-P*_(n-1)=4delta(n delta-1/2)>0, while insertion never increases P_n. At this boundary the largest gap is <=2delta: for even n use its two nonnegative intercluster gaps <=delta; for odd n the previous even layer has intercluster gaps <=2delta. At every later n, (n-1)delta>1/2 and P_n<=2delta<4(n-1)delta^2<=P*_n. This proves the bound at every prefix, not merely before wrap.

Let D'=2D, mu'=2mu. In layer zero, actual correction <=min(s,D) at every spatial s in [0,1). Relative to the forward-only mean 1/2 this saves at least (1-D)_+^2/2. Summing the polynomial upper bound, using P_0=1 and number of odd n in 1,...,q-1 <=q/2, gives
```
2 mu' <= U(H,L,D',z)
 = (1-z)H+1-L+L^2/3
   +z(1+3L-L^2/2-2(1-D'/2)_+^2)
   -z^2(2L+L^2/3)+z^3 L^2.
```
For fixed H,L,z, (4-z^2)D'-3U is strictly increasing in D': its derivative is at least 4-z^2-6z>0 (the cap term is differentiable at D'=2).

### 5.2 A uniform extra-cycle diameter lower bound

In layer zero the level-one anchors j=0,...,q, shifted by omega, split into the even and odd progressions with spacing 2delta. Each is contained in its closed cluster arc, of length l_e=2 floor(q/2)delta and l_o=2 floor((q-1)/2)delta respectively. The top endpoints are omega and omega+1/2-delta, and both lengths are in [(q-2)delta,q delta]. Relative to the two complementary semicircles ending at omega and omega+1/2, their symmetric differences have total measure at most 1/10+6delta: each length differs from 1/2 by <=1/20+2delta, and shifting the second endpoint by delta costs at most 2delta in symmetric difference. Thus outside a set of measure <=1/10+6delta, exactly one cluster arc contains the spatial point. Remove neighborhoods of radius 2delta around all four cluster endpoints, an additional measure <=16delta. The interval [h+2delta,1-2delta] has length >=9/20-4delta >1/10+22delta, since delta<=11/(20*128). Choose a nonanchor point in that interval outside the removed set. It lies inside exactly one cluster and at distance >2delta from all endpoints. Its enclosing consecutive same-cluster anchors have gap exactly 2delta, with no anchor of the other cluster inside. This gap lies in [h,1]. Approaching its right endpoint from below, the level-one correction tends to h+2delta, while the level-zero forward correction is at least h+2delta in the limit. Cycles >=2 are redundant since 2h>=1. Therefore D>=h+2delta, uniformly in omega. This uses actual second-cycle geometry rather than a relaxed pointwise cap, which alone is insufficient near the limiting equality.

For L>=1 take the scaled lower bound B=H+2L z. For L<=1 choose any odd n in [4q/5,9q/10] (exists for q>=128). Its clusters are disjoint, and the gap 1/2-(n-2)delta gives D'>=1+2Lz+(n/q)(H-L)>=B=1+2Lz+(4/5)(H-L), since H>=1>=L. These are valid lower bounds B<6/5 on the two subdomains.

### 5.3 Exact scalar margin

For B in the specified range write F=4B-3U(H,L,B,z); here B<2 so the positive-part cap is just 1-B/2. Its partial derivatives obey
```
4-6z <= F_B <= 4,
F_H=-3(1-z),
1/2 < F_L < 3/2.
```
The last estimate follows from
```
U_L=-1+2L/3+z(3-L)-z^2(2+2L/3)+2z^3L,
```
using 9/10<=L<=11/10, 0<z<=1/128. For L>=1, inserting B=H+2Lz makes F increasing in H (derivative >=1-3z) and in L (2z F_B+F_L>0). For L<=1, inserting B=1+2Lz+(4/5)(H-L) makes F increasing in H (derivative >=1/5-(9/5)z>0). With w=1-L its derivative is (4/5-2z)F_B-F_L>0, by the displayed bounds. Thus on both subdomains the minimum is attained at H=L=1,B=1+2z. Direct substitution yields
```
F(1,1,1+2z,z)=z(2+z+3z^2).
```
Consequently F-B z^2>=2z-(6/5)z^2>0. Monotonicity in the actual D' gives (4-z^2)D'-6mu'>0, proving strict mu/D<R_q in the whole b=2 neighborhood.

## 6. Compactness closes the high-cost theorem

Assume for contradiction that there are infinitely many q->infinity and h in [1/2,1] with mu/D>R_q (or equality away from the stated critical parameters). The large-q limit theorem gives limsup<=2/3, whereas R_q->2/3. On a subsequence the ratios approach 2/3. Choose theta in [0,1/2] by swapping jumps. The equality-limit classification forces this subsequence into one of the explicit neighborhoods of Sections 4 and 5 for all sufficiently large q. Section 4 excludes a violation and permits equality only at h=L=1; Section 5 excludes both violation and equality. This contradiction proves the existence of an absolute Q, and the equality statement. At h>=1 the independent A12 theorem already applies. The critical h=1,theta=1/q family attains R_q by the elementary exact gap sum.

The argument proves a genuine all-real, unbounded-q theorem for the high-cost range; no computation or assumption about a finite phase order is needed. It gives no effective Q because the compactness exclusion of the complementary parameter region is qualitative. A quantitative orbit-net or torus-deficit estimate would be useful to bound Q and close the remaining finite component counts. Costs h->0, unequal jump costs, and different component residues remain separate. This does not claim a solution of original Zhai alpha_4. Independent mathematical review and scoped external priority remain pending.
