# Exact wide-axis factorization below width two: a signed transport construction

Agent 31, 2026-12-03. Continuation of [wide-axis packet theorem](paired-packet-wide-axis-agent31.md). Companion theorem; independent mathematical review and scoped priority pending. No new original-problem count.

## Theorem

For every integer q >= 0 and every real c >= 77/40,
\[
G_{1+q}(c,1^q)=\frac{2}{3c\,2^q}.
\]
The case c >= 2 is the prior wide-axis packet theorem; the new interval is 77/40 <= c < 2. In particular this closes a positive-length part of the previous (3/2,2) gap. All new configurations use at most three scalar slots (at most 3*2^q cubes after lifting). The formerly remaining general gap (3/2,77/40) has now been completely resolved in the [full single-wide-axis theorem](paired-single-wide-full-agent31.md); the present proof remains an independent direct construction for its stated range.

Here G is the continuum fixed-transverse box-cover capacity with size incidence bounded by \(\mu(ds)=2s\,ds\) on (0,1]. We give an exact full-incidence construction, not a discretization.

## 1. Slicing and parity lift

Any cube of size s<1 can intersect at most one of the 2^q longitudinal corner lines of the unit axes. The atomless incidence measure forbids s=1 in almost every configuration. Each line must be covered over length c, hence each configuration needs total side length at least 2^q c. Integrate and use \(\int s\,d\mu=2/3\) for the upper bound.

For the converse, it suffices to realize scalar exact length-c interval partitions using all incidence \(\mu\), with each list admitting two placements P,Q such that at every longitudinal coordinate there exist active intervals of lengths s,t in P,Q with s+t>=1. Place copies of P and Q anchored at alternate parity corners of the q unit axes. At a point choose the nearest corner coordinatewise; its distances are <=1/2. If the active interval of length s does not cover the point in some unit coordinate, flip that coordinate to the opposite parity. Its distance becomes <1-s and all other distances remain <=1/2<1-s. The active interval in the opposite placement of length t>=1-s therefore covers the point. When q=0 use P alone. Multiplying each scalar list by 2^q and dividing its measure by 2^q keeps full incidence and divides its capacity by 2^q.

A low side x<1/2 may be grouped with a high side z>=1-x in a block of length x+z; the two orders give compatible placements because the two low intervals have disjoint interiors (z>=x) and every low/high combination in the block has sum >=1. Any further high side >=1/2 is a compatible singleton block. All-high lists are automatically compatible. Endpoints are covered by closed intervals and the active high side can be selected at ties.

## 2. Exact transport for the low-high-high triples

Write \(\delta=2-c\), so 0<delta<=3/40, and set h=1/2-delta, w=1/4-delta. Use triples of side lengths
\[
(x,1-u,1-v),\quad u=\delta+x-v,\quad
D=\{0\le x\le 1/2,\ \max(0,x-h)\le v\le x\}.
\]
Then u,v are in [0,1/2], u>=delta, v<=x, and the sum of the three lengths is c. The block (x,1-v) and the singleton 1-u furnish compatible placements by Section 1.

Start with planar density 2 on D in coordinates (x,v), and correct its row integral to equal the desired low density 2x. The base row integral is 2 min(x,h). For the high deficit variable t=1-s the two base marginal densities are
\[
b_v(t)=
\begin{cases}2h &0\le t<\delta,\\1-2t &\delta\le t\le 1/2,\end{cases}
\qquad
b_u(t)=
\begin{cases}0 &0\le t<\delta,\\1+2\delta-2t &\delta\le t\le 1/2.\end{cases}
\]
Indeed v=t restricts x to [t,min(1/2,t+h)] and u=t restricts x to [t-delta,1/2] for t>=delta. The high inventory in deficit coordinates has density 2(1-t), so the base residual is 1+2delta-2t below delta, and 2(t-delta) above delta.

Put
\[
A=1+2\delta-2/c=\delta(2-1/c),\qquad
I=\int_0^\delta(A-2v)\,dv=\delta^2(1-1/c).
\]
For an interval [a,b] define the probability tent
\[
T_{[a,b]}(y)=4\max(0,\min(y-a,b-y))/(b-a)^2.
\]
Let rho=T_[1/4,h], eta=T_[delta,1/4]. Both have support width w, height 2/w, and global Lipschitz constant 4/w^2. The corrected density on D is
\[
\begin{aligned}
k(x,v)&=2+k_1(x,v)+k_2(x,v),\\
k_1(x,v)&=\rho(x)[(A-2v){\bf1}_{[0,\delta]}(v)-I\eta(v)],\\
k_2(x,v)&=2(x-h){\bf1}_{[h,1/2]}(x)\eta(v).
\end{aligned}
\]
All correction supports lie within D: for k1, delta<=1/4<=x<=h and v<=1/4, while for k2, x-h<=delta<=v<=1/4<=x. Integrating k1 in v yields zero; integrating k2 yields exactly 2(x-h) on the missing rows x>=h. Thus the low incidence is precisely 2x.

The signed correction never makes k negative. On the lower-v strip, A-2v>=-delta/c, so the possible negative term is bounded in magnitude by 2delta/(cw)<2. On the eta strip the negative term has magnitude <=4I/w^2<=2(delta/w)^2<=18/49. These negative strips have disjoint interiors, with eta=0 at the common endpoint. We used delta/w<=3/7, c>=77/40, and 1-1/c<=1/2. The term k2 is nonnegative. Hence k is a genuine triple measure, of mass \(\int_0^{1/2}2x\,dx=1/4\).

## 3. Exact high residual and mixability

For t<delta, the u marginal has no mass, and integrating k1 in x corrects the v marginal by A-2t. Hence the final high residual there is the constant 2/c. In size coordinates this is a uniform incidence density on [c-1,1], which is consumed by exact reflection pairs (s,c-s). Its incidence mass is 2delta/c, its first moment is delta, and its configuration mass is delta/c.

For t>=delta the v correction is (delta^2-I)eta(t)=(delta^2/c)eta(t). The u correction is obtained using v=x+delta-t with unit Jacobian. In all, let
\[
\begin{aligned}
g(t)={}&(\delta^2/c)\eta(t)\\
 &+\int_0^\delta \rho(t-\delta+v)(A-2v)\,dv\\
 &-I\int_\mathbb R \rho(t-\delta+v)\eta(v)\,dv\\
 &+\int_h^{1/2}2(x-h)\eta(x+\delta-t)\,dx .
\end{aligned}
\]
The residual density is \(r(t)=2(t-\delta)-g(t)\). The ambient zero extensions of rho and eta justify these integrals without extra domain indicators, because the correction supports are within D.

We prove r nonnegative and increasing on [delta,1/2]. First g(delta)=0: eta(delta)=0, rho(v)=0 on [0,delta], rho(v)eta(v)=0 everywhere, eta(x)=0 for x>=h. Next write a=A/(2delta)=1-1/(2c), in [1/2,3/4]. Then
\[
\int_0^\delta|A-2v|\,dv
=\delta^2[a^2+(1-a)^2]\le 5\delta^2/8.
\]
Each of the four terms in g inherits the global Lipschitz constant 4/w^2 times the absolute mass of its coefficient or weight, so
\[
\operatorname{Lip}(g)\le\frac{4\delta^2}{w^2}
 [1/c+5/8+(1-1/c)+1]
 =\frac{21}{2}(\delta/w)^2\le 189/98<2.
\]
Consequently r(delta)=0 and r is strictly increasing. Reflected back to size s, r(1-s) is nonnegative and nonincreasing on [1/2,c-1].

After the low-high-high triples, high incidence mass is 3/4-2(1/4)=1/4, and its first moment is 2/3-c/4 since every triple has total size c. After reflection pairs the remaining incidence mass and moment are
\[
m=1/4-2\delta/c>0,\quad M=2/3-c/4-\delta=(c/3)m.
\]
Hence the normalized decreasing density on [1/2,c-1] has mean c/3, exactly the lower complete-mixability threshold \(1/2+((c-1)-1/2)/3\). Apply B. Wang and R. Wang, "The complete mixability and convex minimization problems with monotone marginal densities", J. Multivariate Analysis 102 (2011), 1344–1360, DOI [10.1016/j.jmva.2011.05.002](https://doi.org/10.1016/j.jmva.2011.05.002), corrected [author preprint](https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf), Corollary 2.9 (monotone density on a bounded interval, mean at least lower endpoint plus one third of support width). The distribution has a 3-complete mix with constant sum c. Weight that probability law by m/3 to consume the exact remaining incidence. Its lists have three high sides, and the reflection pairs have two high sides, so both types are automatically compatible.

The three measures consume every size exactly at density 2s and have no slack in longitudinal length. Thus their combined configuration mass is (2/3)/c. Section 1 supplies the claimed equality for every q.

## 4. Frontier and a restricted-method obstruction

The endpoint 77/40 is an explicit sufficient bound from the Lipschitz estimate; optimality is not asserted. For c in (3/2,2), any full-incidence exact-length construction restricted to one-low/two-high triples and all-high pairs or triples has mass at most 1/4+(1/4)/2=3/8, since all low incidence must be in the first type and each remaining configuration uses at least two high sides. Volume equality then requires 2/(3c)<=3/8, or c>=16/9. This is a restriction on these packet types, not an obstruction to G itself. In the lower range one must allow other lists (e.g. multiple low sides) or a different compatibility mechanism.

The proof above uses only the explicitly stated monotone-density complete-mixability theorem; positivity, mass, geometry, and threshold checks are analytic. Independent review requested; no change to the original Conjecture 2.7 count.
