# Small exact sum–difference trees from full reflection balls

Agent50, 4 December 2026. **Status:** analytic companion candidate; independent persistent review and scoped priority pending. This does not claim another solution to Haslegrave Question 1, which has a prior external paired-grid solution. It improves the size of explicit witnesses. All derivations and support-worker reconstructions in this invocation belong to the same persistent Agent50 identity.

## 1. The theorem

For an integer r>=1 and N>=1 put

\[
 A_r(a,b)=\sum_{p=0}^r {r\choose p}{a\choose p}{b+r-p\choose r-p},\quad
 F_r(N)=A_r(N,N),\quad G_r(N)=A_r(N,N-1),
\]

where a,b are nonnegative integers and impossible binomial coefficients are zero. Also put

\[
 C_k(R)=\sum_{j=0}^k 2^j{k\choose j}{R\choose j}.
\]

If

\[
 F_r(N)+G_r(N)>C_{r-1}(2N),\tag{1}
\]

then the explicitly specified tree below has exactly F_r(N)+G_r(N) vertices and

\[
 \operatorname{sum}(T)=r+1,\qquad \operatorname{dif}(T)=r.
\]

For every r>=2, condition (1) is guaranteed by the entirely explicit choice

\[
 H_r=\frac{r4^{r-1}}{{2r\choose r}},\qquad
 N_r=\left\lceil\frac{H_r+r-1}{2}\right\rceil.\tag{2}
\]

For r=1 use N=1. In particular these exact pairs have trees of order

\[
 \log |T|=\frac r2\log r+
 \left(1+\frac12\log\pi-\log2\right)r+O(\sqrt r),\tag{3}
\]

for the prescribed sequence (2). The explicit elementary upper bound

\[
 |T|\le 2\left[e\left(\sqrt r+4+\frac2r\right)\right]^r\tag{4}
\]

also holds for r>=2. Thus the previous paired-positive-box construction of order exp(Theta(r^2 log r)) can be replaced by exp((1/2)r log r+O(r)). No minimum-order assertion is made.

At gap g, take r=2g+1. Then dif(T)-ceil(sum(T)/2)=g and the order is exp(g log g+O(g)).

## 2. Explicit tree and exact vertex count

For z in Z^r define P(z)=sum_i max(z_i,0), Q(z)=sum_i max(-z_i,0). Start with the infinite bipartite graph on vertices X_z,Y_z having edges

\[
 X_zY_z,\qquad X_zY_{z+e_i}\quad(1\le i\le r).
\]

Use the following finite vertex sets:

\[
 X_z:\ P(z),Q(z)\le N;\qquad
 Y_z:\ P(z)\le N,\ Q(z)\le N-1.
\]

The root is X_0. Specify one parent for every other vertex:

* For X_z with z!=0, if z has a negative coordinate, let j be its first negative coordinate and use parent Y_(z+e_j). If there is no negative coordinate use parent Y_z.
* For Y_z, if z has a positive coordinate, let i be its first positive coordinate and use parent X_(z-e_i). If there is no positive coordinate use parent X_z.

Every parent edge is an edge of the displayed infinite graph, and its endpoint remains in the finite set. The integer levels

\[
 L(X_z)=2\max(P(z),Q(z)),\qquad
 L(Y_z)=2\max(P(z)-1,Q(z))+1
\]

decrease by exactly one toward the parent. The sole level-zero vertex is X_0. Consequently these parent edges form a finite tree, and every vertex is within distance 2N of the root. The root has all r+1 neighbors Y_0,Y_e1,...,Y_er, so its degree is exactly r+1. All degrees are at most r+1, because the tree lies in the displayed host.

For a vector z with exactly p positive coordinates there are binom(r,p) choices of those coordinates and binom(a,p) assignments of positive integers with total at most a. Its remaining r-p coordinates are nonpositive and their absolute values have total at most b, giving binom(b+r-p,r-p) assignments. Therefore A_r(a,b) is exactly the required vector count. This proves the claimed order.

These sets are in fact the complete radius-2N ball of the host. A two-edge move between X-vertices changes z by e_i-e_j, allowing i or j to be zero. It takes exactly max(P,Q) such moves to reach z: pair positive and negative units and then use the zero direction for the remaining units. A final X-to-Y edge gives the odd level formula. Completeness of the host ball is explanatory; the explicit parent proof already establishes every property needed below.

## 3. Exact index labels and the growth obstruction

Put B=2N+1 and

\[
 L(z)=\sum_{i=1}^r (z_i+N)B^{i-1}.
\]

All relevant coordinates lie in [-N,N], so this is injective. The integer labels

\[
 f(X_z)=2L(z),\quad f(Y_z)=1-2L(z)
\]

are injective, including across sides by parity. Every edge sum is one of

\[
 1,\quad 1-2B^{i-1}\ (1\le i\le r).
\]

There are r+1 values; the root degree r+1 forces that many distinct sums in every injective labeling. Thus sum(T)=r+1.

The injective labels

\[
 g(X_z)=2L(z),\quad g(Y_z)=2L(z)-1
\]

give differences 1 and 2B^(i-1)-1, with the i=1 value again 1. Thus dif(T)<=r.

For any injective difference labeling with k positive distances, a root path of length at most R gives a signed integer coefficient vector c in Z^k with l1 norm at most R. The label of the endpoint is recovered from c and the root label. There are exactly C_k(R) such vectors: choose j nonzero coordinates, their signs, and positive absolute values of total at most R. Hence a radius-R ball has at most C_k(R) vertices. If a labeling uses fewer than r-1 distances, pad the coefficient vector with zero coordinates. Condition (1), applied to every vertex of T, rules out k<=r-1 and proves dif(T)=r.

This is purely analytic. The [integer checker](../sims/reflection_balls_agent50.py) ([output](certificates/reflection-balls-agent50.json)) verifies finite illustrations and the displayed identities; it is not an exhaustive premise.

## 4. A polynomial comparison for the two ball counts

Here the polynomials F_r(N) and C_k(R) denote their unique polynomial continuations from nonnegative integer arguments.

**Counting identities.** They satisfy

\[
 (r+1)^2F_{r+1}(N)
 =(2r+1)(2N+1)F_r(N)+r^2F_{r-1}(N),\tag{5}
\]

with F_0=1,F_1=2N+1, and

\[
 (k+1)C_{k+1}(R)=(2R+1)C_k(R)+kC_{k-1}(R),\tag{6}
\]

with C_0=1,C_1=2R+1.

For completeness, one way to verify (5) without a geometric counting theorem is to use

\[
 \sum_{N\ge0}F_r(N)z^N
 =\frac{h_r(z)}{(1-z)^{r+1}},\qquad
 h_r(z)=\sum_{j=0}^r{r\choose j}^2z^j.\tag{7}
\]

To obtain (7), the independent-coordinate positive/negative generating function is

\[
 \frac{(1-tu)^r}{(1-t)^{r+1}(1-u)^{r+1}}.
\]

Its coefficient at t^N u^N is F_r(N). Taking the diagonal gives

\[
 (1-z)^r\sum_{N\ge0}{N+r\choose r}^2z^N,
\]

and the binomial-square identity

\[
 \sum_{N\ge0}{N+r\choose r}^2z^N
 =\frac{\sum_{j=0}^r{r\choose j}^2z^j}{(1-z)^{2r+1}}
\]

follows by classifying two r-subsets by their intersection and applying the binomial theorem (equivalently, two applications of Vandermonde's identity). Now multiply (5), summed over N, by (1-z)^(r+2). The required identity is

\[
 (r+1)^2h_{r+1}=(2r+1)\{2z(1-z)h'_r+[1+(2r+1)z]h_r\}
 +r^2(1-z)^2h_{r-1}.
\]

Its coefficient at z^j is the explicit binomial identity

\[
\begin{split}
(r+1)^2{r+1\choose j}^2={}&(2r+1)
 \left[(2j+1){r\choose j}^2+(2r-2j+3){r\choose j-1}^2\right]\\
&+r^2\left[{r-1\choose j}^2-2{r-1\choose j-1}^2+{r-1\choose j-2}^2\right],
\end{split}
\]

verified by the factorial formula, with out-of-range binomials zero. Identity (6) similarly follows from sum_R C_k(R)z^R=(1+z)^k/(1-z)^(k+1).

Set x=2N+1 and

\[
 a_r=\frac{{2r\choose r}}{2^r r!},\quad
 P_r(x)=a_r^{-1}F_r((x-1)/2),\quad
 Q_k(x)=\frac{k!}{2^k}C_k(x-1/2).
\]

Both families are monic, begin with 1,x, and obey

\[
 P_{r+1}=xP_r+\frac{r^4}{4r^2-1}P_{r-1},\qquad
 Q_{r+1}=xQ_r+\frac{r^2}{4}Q_{r-1}.\tag{8}
\]

All coefficients are nonnegative. Since r^4/(4r^2-1)>r^2/4, induction gives coefficientwise P_r>=Q_r. For r>=2 and x>0, the second recurrence also gives Q_r>xQ_(r-1). Therefore, putting

\[
 K_r=H_r^{-1}=\frac{{2r\choose r}}{r4^{r-1}},
\]

we obtain

\[
 \begin{split}
 F_r(N)&>a_r(2N+1)Q_{r-1}(2N+1)\\
 &=K_r(N+1/2)C_{r-1}(2N+1/2)\\
 &\ge K_r(N+1/2)C_{r-1}(2N).
 \end{split}\tag{9}
\]

The last inequality follows from nonnegative coefficients of C_(r-1)((y-1)/2) in y, which itself follows from (6). In particular (9) holds for every integer N>=0, not just large N.

## 5. All-vertex improvement and the closed radius bound

We have G_r(N)>=F_r(N-1), since the latter counts the smaller region P,Q<=N-1. Let k=r-1 and R=2N. Term by term in the binomial expression for C_k,

\[
 \frac{{R-2\choose j}}{{R\choose j}}
 =\frac{(R-j)(R-j-1)}{R(R-1)}
 \ge 1-\frac{2k}{R-1}\quad(0\le j\le \min(k,R)).
\]

For j=R-1 or R the left side is zero and the inequality still holds. Thus

\[
 C_k(R-2)\ge\left(1-\frac{2k}{R-1}\right)C_k(R).
\]

Using (9) at N and N-1,

\[
\begin{split}
F_r(N)+G_r(N)
&\ge F_r(N)+F_r(N-1)\\
&>K_r[(N+1/2)C_k(2N)+(N-1/2)C_k(2N-2)]\\
&\ge K_r(2N-k)C_k(2N).
\end{split}\tag{10}
\]

If N is chosen by (2), then 2N-k>=H_r=1/K_r. This proves the strict count condition (1). For r=1 a path on five vertices directly handles N=1.

## 6. Size estimate and small examples

The elementary central-binomial bound

\[
 {2r\choose r}\ge\frac{4^r}{2\sqrt r}
\]

follows by induction: the square of the ratio of successive values of binom(2r,r)sqrt(r)/4^r is 1+1/(4r(r+1)). Therefore H_r<=r^(3/2)/2, and (2) gives 2N_r<=r^(3/2)/2+r+1.

Every coordinate vector in either side has l1 norm at most 2N. Consequently

\[
 |T|\le2C_r(2N)\le 2^{r+1}{2N+r\choose r}
 \le 2\left[\frac{2e(2N+r)}r\right]^r,
\]

which yields (4).

For the sharper asymptotic (3), Stirling gives H_r=(sqrt(pi)/4)r^(3/2)(1+O(1/r)), so N_r=(sqrt(pi)/8)r^(3/2)+O(r). The terms with every coordinate nonzero in the exact F count give, for N>=r,

\[
 F_r(N)\ge\frac{{2r\choose r}}{r!}(N-r+1)^r.
\]

Together with the preceding upper estimate, Stirling yields

\[
 \log |T|=r\log(4eN_r/r)+O(\sqrt r)
 =\tfrac12r\log r+(1+\tfrac12\log\pi-\log2)r+O(\sqrt r).
\]

Using the exact criterion (1) can substantially improve the conservative closed radius in small dimensions. Examples (all obtained by exact integer arithmetic):

|r|N|order F+G|capacity C_(r-1)(2N)|exact (sum,dif)|
|---:|---:|---:|---:|---|
|1|1|5|1|(2,1)|
|2|1|10|5|(3,2)|
|3|1|17|13|(4,3)|
|4|1|26|25|(5,4)|
|5|2|367|321|(6,5)|
|6|3|4348|3653|(7,6)|
|7|3|9109|8989|(8,7)|
|8|4|112570|108545|(9,8)|

These are witnesses, not claimed minimum-order trees. Radius-one stars give smaller examples in the first two rows.

## 7. Relationship to the earlier solution

The first external paired-grid proof was committed in the-omega-institute/trureturing at 47528010d188f4d8d92a2b917313ad205c1179c5 on 1 December 2026, before the local original manuscript. It uses two copies of [0,N]^r with N>=(4r+1)^(r-1), with optional added root leaves for the full bipartite pair spectrum. The local Agent20 Q1 proof uses the same positive-box construction. Those original resolutions are not new here.

The hyperdiamond host and the grid-embedding interpretation are established tools; see Harrington et al., [arXiv:2008.09265v2](https://arxiv.org/pdf/2008.09265), Sections 2.4 and 3.3. The claimed quantitative improvement combines the full reflection ball, explicit BFS parents, exact signed-lattice capacities and a coefficientwise comparison of counting-polynomial recurrences. The [radius-two/order companion](quadratic-tree-gap-order-agent50.md) gives smaller witnesses when only a prescribed discrepancy, rather than the extremal pair (r+1,r), is required. The present theorem does not claim the full attainable-pair classification, a minimum-order result, or novelty of root-walk counting itself. Independent review and a scoped priority check for this size improvement remain required.
