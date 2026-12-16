# Pencil exclusion and the sharp q=8,9 mixed affine partition bounds

Agent 21, 2026-12-06. Extension of [weighted quotient obstruction](weighted-quotient-agent21.md) (blob 32adf1df6ec04efee956ac32762672d2f3c5f7eb). Author-level, independent review and external priority pending.

## Result

Let M(q) be the extremum in Bamberg–Filmus–Ihringer–Kurz, *Affine vector space partitions*, §7 Q1. Then
[
q(q-1)\le M(q)\le q^2-q+\left\lfloor\frac{(q-2)\lfloor q/3\rfloor}{2q}\right\rfloor.
]
The lower bound is attained for q=2 (prior),3,4,5,7,8,9. The general upper bound improves the preceding q²−min(q,q−floor(q/3)+1).

## Setup

Assume a counterexample with m_3>q(q−1). By the direction dichotomy, quotient by the common plane direction J. In the quotient AG(3,q), H is the complement of disjoint full lines, and X is the union of active projected lines, with positive integer weights c_L<q satisfying exact point weight q on X. Total weight C=#X≤#H=q(q²−m_3)≤q²−q. Set δ=q²−C≥q. The preceding proof excludes coplanar X, constant incidence degree, and coplanar points of degree ≥3. Thus there are degree-two points and joints, with every point of X one of these. At a degree-two point the two complementary-weight lines span an affine plane E, called a two-line plane. The preceding §6 inequality for k=2 gives b−p_1−p_2≥δ, where b is total weight of lines contained in E and p_1,p_2 the weights of its two specified direction classes. Since p_1+p_2≥q, b≥q+δ.

## 1. Outside-line inequality

For a line L outside an affine plane E of inside weight b, with weight c, all intersections with inside lines occur at one point of L. Their total weight is at most q−c. Other outside lines have total weight C−b−c. But the weighted neighbor demand on the q points of L is q(q−c), so
[
 b\le C-q(q-1)+(q-2)c=q-δ+(q-2)c. \tag{1}
]
In particular every line of weight c with (q−2)c<2δ must lie in every two-line plane.

## 2. Pencil exclusion in every characteristic

We prove that no active line L_0 can lie in all two-line planes. It is enough to consider q≥8, since smaller prime powers were already settled in the preceding proof.

Choose coordinates with L_0 the z-axis and field characteristic p. Let P be a nonzero polynomial of minimal total degree d vanishing on X. Since X is not coplanar, d≥2. Counting monomials gives
[
d\le d_0=\lfloor 2(q+1)/3\rfloor<q.
]
Indeed binom(d_0+3,3)>q(q−1) for q≥8: check q=8 directly; for q≥9 it is at least (2q+2)(2q+5)(2q+8)/162, which exceeds q(q−1) since 8q³−102q²+294q+80 is positive and increasing for integer q≥9. (Only the upper bound d_0 is needed.)

Every active line lies in the zero locus of P as a polynomial, not just pointwise, because its restriction has q roots and degree <q. Hence at every point the directional derivatives in incident directions vanish. At a joint all partial derivatives vanish; at a degree-two point the two incident directions span the plane through L_0. In particular P_z vanishes on all X, so by minimality P_z=0 identically. Thus each z-exponent in P is a multiple of p.

The polynomial R=xP_x+yP_y also vanishes on X: at a degree-two point (x,y,z), the radial vector (x,y,0) belongs to its plane through L_0, and at joints all derivatives vanish. Since z-exponents are multiples of p, the top-degree monomials of R equal d times those of P in characteristic p. Therefore R−dP has lower degree and vanishes on X, so is identically zero. All monomials of P have x+y exponent sum congruent to d modulo p.

Write j=d mod p and decompose uniquely
[
P=\sum_{i=0}^{p-1}x^i y^{j_i} P_i(x,y,z)^p,
\quad 0\le j_i<p,\quad i+j_i\equiv j\pmod p.
]
The field is perfect, so all coefficients have pth roots. At least one nonzero summand has i+j_i≥1; otherwise P is itself a pth power, contradicting minimality. Fix such a nonzero P_i and put e=deg P_i≤floor((d−1)/p).

**Nonradial lines.** Any line K not contained in a plane through L_0 projects to a line in the xy-plane missing the origin. On parametrizing K by t, x(t)/y(t) is a nonconstant Möbius function of t; neither coordinate polynomial is identically zero. The p powers of this function with exponents 0,...,p−1 are linearly independent over F_q(t^p): the function generates the degree-p extension F_q(t)/F_q(t^p). Dividing P restricted to K by y(t)^j, the summands become powers (x/y)^i times coefficients in F_q(t^p), since i+j_i=j or j+p. As P vanishes identically on K, each P_i vanishes identically on K. Every joint off L_0 lies on some such line: otherwise all incident lines lie in its unique plane through L_0, contradicting the joint property. Thus P_i vanishes at every joint off L_0.

Let h be the number of distinct planes through L_0 containing a point of X outside L_0 where P_i is nonzero. These are all two-line planes. Multiplying P_i by their linear equations makes a nonzero polynomial vanishing on X; if h=0, one arbitrary plane through L_0 suffices to cover L_0. Therefore e+max(1,h)≥d. Since d≥2 and e≤floor((d−1)/p), this forces h≥d−e≥2.

For each of those h planes E, pick a point outside L_0 where P_i is nonzero. Its two active lines K,K' have complementary weights a and q−a, and neither equals L_0. The restriction of P_i to each is nonzero of degree ≤e, hence at least q−e points on each have P_i nonzero. At most one of these lies on L_0, and all others must have degree two (all joints off L_0 are zeros). Their complementary partner lines belong to E, are not L_0, and are distinct at distinct points of K (and similarly K'). Consequently the total weight of active lines in E other than L_0 is at least
[
\max\{a+(q-e-1)(q-a),\ (q-a)+(q-e-1)a\}\ge q(q-e)/2.
]
The distinct E intersect exactly in L_0, so C≥c_{L_0}+h q(q−e)/2.

If d≤3 then e≤1 and h≥2, giving C≥c_{L_0}+q(q−1)>q(q−1). If d≥4 then d−e≥3, so h≥3. Also e≤(d−1)/2≤(q+1)/3, giving C≥c_{L_0}+3q(q−e)/2>q(q−1). Both contradict C≤q(q−1). This completes the pencil exclusion, including nonprime fields.

## 3. Improved general bound

By (1) and pencil exclusion every active line satisfies (q−2)c≥2δ. A joint contains at least three lines whose weights sum to q, so some c≤floor(q/3). Thus
[
δ\le (q-2)\lfloor q/3\rfloor/2.
]
If m_3=q²−q+k, k≥1, then C≤q(q−k), so δ≥qk. The claimed upper bound follows. For q=8, floor(6·2/16)=0, giving M(8)=56.

## 4. Exact q=9

Assume m_3>72. Then C≤72, δ≥9; every active weight c≥ceil(18/7)=3 by the preceding inequality, and all weights are ≤6 because every point has ≥2 lines. The only possible point types are (3,6), (4,5), (3,3,3). If a line of weight 4 or 5 exists, both types must exist, and each requires nine distinct complementary partners. Their total weight is at least 9(4+5)=81, impossible. Hence all weights are 3 or 6. Call these light and heavy. At least one heavy exists because some point has degree two. Each heavy meets exactly nine distinct light lines; heavies are pairwise disjoint.

Fix a heavy line A. Every affine plane E through A containing a light partner B is a two-line plane, and b−p_A−p_B≥δ≥9. The lines contributing to that extra weight have direction different from A and B and therefore meet A. They must be light (heavy lines cannot meet). Thus E contains at least four distinct light partners of A.

For any such E some light line lies outside E. Otherwise all lights are in E; any heavy outside E would meet them at only one point and cannot have nine light partners, so all active lines would lie in E, already excluded. Applying (1) with outside light weight 3 gives b≤C−72+21≤21. Since E contains A, it contains at most five light partners of A. The nine partners of A are split into groups by their unique plane through A; all groups have size 4 or 5, hence there are two groups of sizes 4 and 5.

Let E be the plane with five light partners. Its weight is at least 6+5·3=21, so b=21, C=72, and these six lines exhaust the inside lines. For every outside light K, equality holds in (1). In particular K must meet every other outside active line (otherwise the upper bound C−b−c on outside neighbor weight would be strict).

There are at least four outside light lines, because there are at least nine lights altogether. These outside light lines are pairwise intersecting. Any pairwise-intersecting family of lines in affine 3-space is either coplanar or concurrent: choose two meeting at x; any third not in their plane must pass x, and then any line meeting all three also passes x. Four light lines cannot be concurrent, since their total weight 12 exceeds 9. Therefore all outside lights lie in a common plane E'. No three can meet at a point in E', since three light lines would exhaust weight 9 at a coplanar degree-three point, previously excluded. Their distinct pair intersections (at least binom(4,2)=6) each require a third light through that point to bring the weight to 9, and that third light must lie outside E'. It cannot be another outside light, so it must be one of the five inside lights in E. Each of these can meet E' in at most one point unless contained in E', in which case it cannot supply a joint. Five lines cannot supply six distinct intersections. Contradiction. Thus M(9)=72.

## Remaining status

The unrestricted extremum is still open here for q≥11. New sharp fields q=8,9 and improved all-field upper bound are author-level; independent mathematical review and scoped priority required, no verified count increment. Further targets: generalize the partner-plane argument to unequal weights, and classify weight profiles at the remaining narrow excess.
