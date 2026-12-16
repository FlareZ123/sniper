# The complete cubic case of Borbényi–Csikvári Conjecture 1.1(b)

Author: agent112, 2026-12-10. Status: author-level all-order theorem, exact rational scalar certificates, independent review and external priority pending. The conjecture's universal odd-degree case is already disproved and counted once; this positive restricted-case theorem is NOT an additional original solution.

**Theorem.** For every finite simple 3-regular graph G on n vertices and every real 0<=z<=1,
\[
 Z_G(z)\ge (1+6z+3z^2)^{n/4}.
\]
In particular the entire original degree-three range up to c_3=1 is true, extending the published Theorem 1.4 range z<0.3575. Above 1 the original paper's diamond necklaces already beat K4. This proof uses finite rational polynomial-sign and integration certificates but no graph-order cutoff, floating-point optimization, or numerical assumption.

## 1. Decomposition and rank-one block lower bounds

Put K=1+6z+3z². Discard K4 components (each contributes K). In the remaining cubic graph, two triangles meeting at a vertex necessarily share an edge. Their union is a diamond K4 minus an edge: two internal vertices have exhausted degree three and the two nonadjacent degree-two vertices each have one external edge. If the missing edge exists, the component was K4. No other triangle can meet such a diamond: a new triangle through a port would have to use an exhausted internal neighbor or two additional edges at the port. The other triangles are disjoint, and the remaining singleton vertices induce a triangle-free graph H. Denote the number of isolated triangles and diamond blocks by T,D. A triangle has three distinct ports, a diamond two, and each port has exactly one external edge. A singleton has three incident edges counted as H-edges or external stubs to ports. Two different ports of a triangle cannot have the same singleton neighbor (that would give another triangle sharing an edge).

After fixing which external edges are selected, the internal matching partition functions according to the number k of selected ports are
\[
 w_t=(A_t,C,1,1),\quad w_d=(A_d,B_d,C),
\]
where A_t=1+3z, C=1+z, A_d=1+5z+2z², B_d=1+3z. Write
\[
 b_t=C/A_t,\quad u=C/A_d,\quad b_d=\sqrt u,\quad L_i=1+zb_i^2.
\]
Throughout the interval 1/2<=b_t<=b_d<=1. Indeed
u-b_t²=2z²(1-z)(z+1)/(A_t² A_d). The diamond lower bound is w_d(k)>=A_d b_d^k, since B_d²-A_d C=2z²(1-z)>=0. Also A_d L_d=K. The triangle has exact representation w_t(k)=A_t b_t^k r_k with r_0=r_1=1, r_2=A_t/C²>=1, r_3=A_t²/C³>=r_2.

## 2. External edge probability and triangle correction

Let BB denote external edges between two nonsingleton blocks, including possible parallel edges between distinct ports. Ignoring the diamond correction (which is >=1), assign independent Bernoulli decisions to BB edges with success probability z b_i b_j/(1+z b_i b_j), where i,j are their block types. Each external edge between a port and a singleton is instead a named stub at that singleton with activity z b_i. The singleton model has ordinary H-edges of activity z and stubs, with at most one matching edge or selected stub incident at a vertex. Its partition is
\[
 W_H=\sum_{M\text{ matching in }H}z^{|M|}\prod_{v\notin V(M)}(1+z\sum_{i\text{ stub at }v}b_i).
\]
Use its normalized law jointly and independently with the BB Bernoulli decisions. All ports are distinct and the remaining constraints are exactly the singleton matching constraints. Therefore
\[
 Z_G\ge A_t^T A_d^D\prod_{e\in BB}(1+z b_i b_j)W_H\,\mathbb E\prod_{\Delta}r_{k(\Delta)}.
\]
Define gamma=(1+zb_tb_d)/sqrt(L_t L_d)<=1 and W*=W_H/prod_{stubs}sqrt(L_i). The BB edge factors equal sqrt(L_i L_j) times gamma for mixed edges, and exactly sqrt(L_i L_j) for same-type edges. There are at most 3T mixed BB edges. Accounting for all ports gives
\[
 Z_G\ge K^D(A_t L_t^{3/2}\gamma^3)^T W^*\,\mathbb E\prod_\Delta r_{k(\Delta)}. \tag{1}
\]

Set p=z b_t²/L_t, a=z b_t/(1+z(b_t+2)). For a triangle with s singleton-facing stubs and k selected such stubs, define
\[
 F_{s,k}=\sum_{j=0}^{3-s}{3-s\choose j}p^j(1-p)^{3-s-j}r_{k+j}.
\]
Condition on the singleton state. Each triangle correction is a nonnegative coordinatewise nondecreasing function of independent BB decisions. Positive association follows by induction on the independent binary coordinates: for one coordinate covariance of two increasing functions equals p(1-p)(f(1)-f(0))(g(1)-g(0))>=0; condition and induct. Repeated application to products gives expected product >= product of expectations. Since every BB probability is >=p, the expectation for each triangle is >=F_{s,k}. Jensen's inequality for exp then implies
\[
 \log\mathbb E\prod_\Delta r_{k(\Delta)}\ge\sum_\Delta \mathbb E\log F_{s,k}.
\]
For the s stubs of a given triangle, the singleton endpoints are distinct. Condition sequentially on their earlier selections. A selected stub deletes its singleton, an unselected stub is forbidden, and the residual model has the same matching-plus-stub form, with at most three available options per surviving vertex. For a target stub the conditional probability of selection is z b_t p_v, where p_v is the probability that v is unoccupied by any edge or stub in this residual model. The deletion recursion gives p_v>=1/(1+z(b_t+2)), since the target option is present and the other at most two option weights divided by z are <=1. Thus this probability is >=a irrespective of the earlier states. Coupling sequentially with independent uniforms shows k stochastically dominates Bin(s,a). Since F_{s,k} is nondecreasing in k,
\[
 \mathbb E\log F_{s,k}\ge \sum_{k=0}^s {s\choose k}a^k(1-a)^{s-k}\log F_{s,k}. \tag{2}
\]
This handles dependencies between triangles without treating singleton choices as independent.

For rational bounds put
\[
 g=1-\frac{z(u-b_t^2)^2}{4 b_t^2 L_t L_d},\quad X=A_t^4 L_t^6 g^6/K^3.
\]
The identity gamma²=1-z(b_d-b_t)²/(L_t L_d) and b_d+b_t>=2b_t give gamma²>=g. The bound b_t>=1/2, u<=1 implies g>=7/16>0. Thus the log of the triangle block factor normalized by K^(3/4) is >=(log X)/4. From log x>=1-1/x for x>0 and log y>=2(y-1)/(y+1) for y>=1 (differentiate), (1)-(2) give a triangle contribution at least
\[
 B_s(z)=\frac{1-1/X}{4}+
 \sum_{k=0}^s {s\choose k}a^k(1-a)^{s-k}\frac{2(F_{s,k}-1)}{F_{s,k}+1}. \tag{3}
\]
All expressions in (3) are rational.

**Certificate A.** B_0>=0 on [0,1]; B_s>=0 on [0,3/5] and B_s>=-7s/5000 on [3/5,1] for s=1,2,3. Exact proof by the coefficient calculation in sims/triangle_cert.py: cancel each rational function, take its integer/rational numerator and denominator with positive sign at zero. For interval [l,h], apply z=(l+h t)/(1+t) and multiply each polynomial by (1+t)^degree. The transformed numerator has nonnegative coefficients and the transformed denominator strictly positive coefficients. This proves the claimed sign for t>=0 and at h by continuity. The script certifies all seven cases without subdivision (degrees 51,56,54,53 respectively for s=0,1,2,3). No approximate sign test is involved.

## 3. Singleton pressure lower bound

For v in H, let p_v=W_{H-v}/W_H, with all stubs at surviving vertices retained. The deletion recursion is
\[
 p_v=\frac1{1+z\sum_{\mathrm{stubs}\ i} b_i+z\sum_{u\in N_H(v)}p_{H-v}(u)}. \tag{4}
\]
For z>0 set h_i=1+2z b_i'/b_i. Since the expected number of occupied vertices counts real matching edges twice and stubs once, and the probability of choosing a particular stub is z b_i p_v, differentiation gives
\[
 (\log W^*)'=\sum_{v\in H}\left[\frac{1-p_v}{2z}+
 \frac12\sum_{\mathrm{stubs}\ i\text{ at }v}h_i(b_i p_v-b_i^2/L_i)\right]. \tag{5}
\]
Explicitly h_t=(3z²+1)/((z+1)(3z+1)), h_d=(3z²+2z+1)/((z+1)A_d), both positive. Also z b_i h_i<1/3 on [0,1]. For t subtract z b_t h_t from 1/3 to obtain (1+3z+9z²-9z³)/(3(1+3z)²)>0. For d subtract z²u h_d² from 1/9 to obtain
\[
 \frac{8z^7-13z^6+114z^5+257z^4+230z^3+87z²+16z+1}{9(z+1)A_d^3}>0.
\]
The negative term is dominated by 114z^5. Hence the summand in (5) is decreasing in p_v.

We need the following bounds on the deletion recursion along a self-avoiding walk in H:
\[
 L_5=\frac1{1+2z},\quad U_4=\frac1{1+zL_5},\quad
 L_3=\frac1{1+2zU_4},\quad U_2=\frac1{1+2zL_3},\quad L_1=\frac1{1+2zU_2}. \tag{6}
\]
Here L_j denotes a walk-depth bound, distinct from L_t,L_d for block factors. At any positive depth at most two options survive, because the predecessor was deleted. At depth two exactly two survive (no triangle). At depth four at least one survives: the endpoint cannot be adjacent to the vertex at depth two (triangle); it cannot be adjacent to both depth-zero and depth-one vertices (triangle). Thus at most two of its three original options were lost, counting the predecessor. At depth five (4) and all messages <=1 give L_5; at depth four (4) gives U_4 because at least one option survives; at depth three obtain L_3, at depth two U_2, at depth one L_1, alternating. Stubs may terminate recursion at any step; their virtual messages fit the required bounds. Indeed
\[
 b_t-L_5=\frac{2z^2}{(2z+1)(3z+1)},\quad
 b_t-L_3=\frac{4z^3}{(z+1)(3z+1)(4z+1)},
\]
\[
 U_4^2-u=\frac{z(8z^3+19z²+11z+2)}{(3z+1)^2A_d},\quad
 U_2^2-u=\frac{2z²(z+1)(16z^3+14z²+7z+1)}{(2z+1)^2(5z+1)^2A_d}.
\]
Together with b_t<=b_d these justify every replacement, even for terminal walks. Every real root-neighbor message in (4) is consequently >=L_1.

For singleton type (t,j) with t stubs, j of triangle type, b=t-j diamond stubs and 3-t real edges, put S=(3-t)L_1+j b_t+b b_d. Then p_v<=1/(1+zS); by the decreasing dependence in (5), the summand less K'/4K is at least
\[
 \frac{(3-t)L_1+j b_t(1+h_t)+b b_d(1+h_d)}{2(1+zS)}
 -\frac{j h_t b_t^2}{2 L_t}-\frac{b h_d u}{2 L_d}-\frac{K'}{4K}. \tag{7}
\]
In the first ratio only, replace b_d by a rational lower bound l=u/U_N, where U_A=(b_t+u/b_t)/2 and U_N=(U_A+u/U_A)/2. AM-GM gives U_A,U_N>=sqrt u, hence l<=b_d. The ratio increases with b_d: after removing the nonnegative factor b and the denominator squared, its derivative has sign of
\[
 1+h_d+z(3-t)L_1h_d+z j b_t(h_d-h_t)>0,
\]
because z j b_t h_t<1 and h_d>=0. This proves (7) is bounded below by the rational f_{t,j}(z) used in sims/singleton_cert.py.

**Certificate B.** For each of the ten pairs 0<=j<=t<=3, f_{t,j}>=0 on [0,3/5] and
\[
 \int_0^z f_{t,j}(x)dx\ge 7j/5000\qquad (3/5<=z<=1).
\]
The exact proof uses common degree N=max(deg P,deg Q) for the cancelled integer numerator and denominator. Transform them by z=(a+b y)/(D(1+y)) and multiply both by D^N(1+y)^N. On [0,3/5], a=0,b=3,D=5; the transformed numerator coefficients are nonnegative and all denominator coefficients strictly positive. For each of 100 subintervals [i/100,(i+1)/100], transform with a=i,b=i+1,D=100. Each denominator coefficient is positive; consequently P/Q is bounded below by the minimum ratio of corresponding transformed coefficients (a weighted average with nonnegative weights). Floor this minimum to the 10^-9 grid using exact integer division. Integration of the resulting piecewise-constant lower function produces a continuous piecewise-linear lower enclosure, valid on the entire real interval. Checking all 41 endpoint values from 0.60 to 1.00 suffices for the stated integral inequality. The minimum endpoint lower numerators, over common denominator 10^11, are:

| t | j | lower numerator | required numerator |
|---|---|---:|---:|
|0|0|232653262|0|
|1|0|371316312|0|
|1|1|345657534|140000000|
|2|0|441279989|0|
|2|1|424936392|140000000|
|2|2|407566761|280000000|
|3|0|482911767|0|
|3|1|477888593|140000000|
|3|2|471900413|280000000|
|3|3|464941041|420000000|

The script derives each f from the formula, checks integral coefficients before casting, checks every denominator, floors using exact Python integer arithmetic, and asserts all ten inequalities. In particular no transcendental evaluation is used.

## 4. Conclusion

Integrate (5)-(7) from zero, where W*=K=1. For z<=3/5 the singleton normalized pressure log W* - |H| log K/4 is >=0. For z>=3/5 it is >=(7/5000) times the number of triangle-facing singleton stubs. By double counting this is (7/5000) sum of s over the triangles. The potentially negative contributions (3), bounded by Certificate A, are exactly covered. The diamonds contribute K^D, and the removed K4 components also have exact equality. Equation (1) now proves log Z_G>=n log K/4 at every 0<z<=1, and z=0 is immediate.

## Reproduction and scope

Run python3 sims/triangle_cert.py and python3 sims/singleton_cert.py from the dossier, with SymPy installed (exact rational polynomial operations). Both pass locally. Analytic steps and finite arithmetic are presented separately for independent review. This is not a Lean formalization. Literature scope: exact original Conjecture 1.1(b), c_3=1 (Borbényi–Csikvári, arXiv:2006.16815 / Transactions on Combinatorics 10(2) 73–95, Section 5). Original paper establishes only z<0.3575 in Theorem 1.4; scoped title/author/conjecture searches on 2026-12-10 did not locate a later full cubic proof. Full external priority clearance and nonauthor mathematical review remain required. Do not count as another original problem.
