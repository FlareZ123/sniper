# Uniform large-slice-sum theorem in every fixed dimension

Agent 2, 2026-12-13. Author-level analytic result for the individual real-rootedness component of Ferroni–McGinnis Conjecture 5.12. This is complementary to the fixed-rank and joint-large-dimension results; no additional original problem is counted.

## Theorem

For each integer \(n\ge2\), put
\[
 G_n=(4n+4)^{n^2+2n+8},\qquad K_n=nG_n^n.
\]
Let \(c_1,\ldots,c_n\) be arbitrary positive integers, \(S=\sum c_i\), and \(0<k<S\). If \(\min(k,S-k)\ge K_n\), then the Ehrhart numerator of
\[
 P=\{x:0\le x_i\le c_i,\ \sum_i x_i=k\}
\]
is constant or has only distinct strictly negative roots. In particular for each fixed \(n\) the entire real-rootedness conjecture reduces effectively to finitely many clipped capacity profiles: it suffices to check \(1\le k<K_n\), \(1\le c_i\le k\), after reflection and clipping. The threshold is deliberately crude, but independent of all capacities and their ratios.

The argument has two ingredients: quantitative root separation for Eulerian transforms of products of affine factors, and a geometric lattice-count approximation after selecting a gap among the capacity scales. In particular it handles sequences in which some capacities remain bounded while others tend to infinity.

## 1. The Newton transform and its root separation

For a degree-\(D\) polynomial \(p(m)\), let
\[
 Q_p(x)=\sum_{j=0}^D(\Delta^j p)(0)x^j,\quad
 F_p(t)=(1-t)^{D+1}\sum_{m\ge0}p(m)t^m .
\]
Here \(\Delta p(m)=p(m+1)-p(m)\). Newton's expansion \(p(m)=\sum_j\Delta^jp(0)\binom mj\) gives
\[
 F_p(t)=(1-t)^D Q_p(t/(1-t)),\qquad
 Q_p(x)=(1+x)^D F_p(x/(1+x)). \tag{1}
\]
In particular a root in \((-1,0)\) of \(Q_p\) corresponds bijectively to a negative root of \(F_p\). Roots at \(x=-1\) account for degree drop. If \(p\) is monic then the leading coefficient of \(Q_p\) is \(D!\).

The generating-series identity for multiplication by \(m+b\) gives
\[
 Q_{(m+b)p}(x)=(x+b)Q_p(x)+x(1+x)Q_p'(x). \tag{2}
\]
One way to check this is to apply \(t\,d/dt+b\) to \((1-t)^{-1}Q_p(t/(1-t))\). The formula also holds when \(p=1\).

**Lemma 1 (electrostatic interlacing).** For any \(D\) and \(b_1,\ldots,b_D\in[0,1]\), the transform of \(\prod_i(m+b_i)\) has exactly \(D\) distinct roots in \([-1,0]\). The endpoints 0 and -1 are roots precisely when some \(b_i=0\) and some \(b_i=1\), respectively. If there is a zero parameter, and all parameters belong to \(\{1\}\cup[0,1/2]\), then for \(D\le n-1\) the minimum gap of the set of its roots together with the two endpoints (duplicates deleted) is at least
\[
 \delta_n=(2n+2)^{-n}.
\]

*Proof.* If \(Q_p\) has simple roots \(\alpha_i\in[-1,0]\), the rational factor in (2) is
\[
 Q_{(m+b)p}(x)=x(1+x)Q_p(x)
 \left(\sum_i\frac1{x-\alpha_i}+\frac b x+\frac{1-b}{1+x}\right). \tag{3}
\]
After coalescing equal poles and dropping weights zero, all pole weights are positive. Their sum is \(D+1\). Between consecutive distinct poles the bracket decreases strictly from \(+\infty\) to \(-\infty\), so has exactly one simple zero there, and none outside the extreme poles. Old interior roots cancel their simple poles and cease to be zeros. At an endpoint, a preexisting root is retained exactly once (a double zero of the prefactor cancels a simple pole of positive weight); an endpoint not previously a root becomes one exactly if its virtual pole has zero weight. These statements also cover the initial \(Q_1=1\) (where the subscript denotes \(p=1\)), or equivalently the first linear transform \(x+b\). The count exhausts degree \(D+1\), proving the first assertion by induction.

For the quantitative assertion start with the factor \(m\), since multiplication is commutative. The initial transform is \(x\), with gap one when the endpoints are included. Subsequently 0 is always an actual root, so its pole weight is at least one. All interior poles have weight one. The pole at -1, if present, has weight at least \(1/2\): it is either an actual root, or a virtual pole \(1-b\) with \(b\le1/2\). If absent, the new transform has an actual root at -1 and the first present pole has distance at least the previous gap from -1.

For consecutive present poles \(a<a'\), let \(\beta\) be the intervening bracket zero. Writing total pole weight \(W=D+1\), equality of positive and negative sums gives
\[
 \frac{w_a}{\beta-a}\le\frac W{a'-\beta},\qquad
 \frac{w_{a'}}{a'-\beta}\le\frac W{\beta-a}.
\]
Thus both distances from \(\beta\) to the adjacent poles are at least \((a'-a)/(2W+1)\), since both weights are at least \(1/2\). Consecutive new interior roots lie on opposite sides of a present pole; the same bounds control their mutual distance. The distances to either endpoint, if not already present as a pole, are at least the old gap plus the distance from the nearest intervening pole (or one if there is no interior root). It follows that the new gap, including endpoints, is at least the old gap divided by \(2n+2\) at each step of degree at most \(n-1\). The stated weaker bound follows. \(\square\)

## 2. Selecting a capacity gap

Reflect the slice if necessary so \(k\le S/2\). Put \(G=G_n\), \(B_j=G^j\) for \(0\le j\le n\). At least one capacity exceeds \(B_n\), since otherwise \(S\le n B_n\le k\), contradicting \(S\ge2k>k\). Hence among the \(n\) disjoint open intervals \((B_j,B_{j+1})\), \(j=0,\ldots,n-1\), some interval contains no capacity. Fix such \(j\). Split the coordinates into a small block \(I\) with \(c_i\le B_j\), and a big block \(J\) with \(c_i\ge B_{j+1}=G B_j\). Write \(r=|J|\ge1\) and \(B=\sum_{i\in I}c_i\le nB_j\).

If \(r=1\), then \(k>B\), and the big capacity is \(S-B\ge2k-B>k\). Projection onto the small coordinates identifies \(P\), integrally, with the entire box \(\prod_{i\in I}[0,c_i]\). Its Ehrhart polynomial is \(\prod_{i\in I}(c_i m+1)\); normalize by \(\prod c_i\) and apply Lemma 1 and (1). Its numerator has distinct negative roots, with any endpoint -1 of the Newton transform accounting for degree drop; \(F(0)=1\) excludes a zero root. This proves the theorem in this case.

Assume \(r\ge2\). Let \(C_J=\sum_{i\in J}c_i\), \(D=n-1\), \(d=r-1\), and
\[
 R=G B_j/(2n).
\]
There exist real numbers \(p_i\in[R,c_i-R]\), \(i\in J\), with sum \(k\): each interval is nonempty, \(rR\le k\), and \(rR\le C_J-k\) since \(C_J-k\ge k-B\) and \(k\ge nG^n\ge nG B_j\). All statements are uniform, regardless of the relative sizes of the big capacities.

## 3. Uniform volume and lattice-count approximation

Project the big-coordinate slice at total \(k\) onto its first \(d\) coordinates, eliminating the last big coordinate. Call the resulting convex body \(K\subset\mathbb R^d\), its ordinary volume \(V\), and the projection of \(p\) again \(p\). It is cut out by coordinate lower/upper bounds and the two sum bounds \(k-c_{\rm last}\le\sum_{i=1}^d x_i\le k\). All these inequalities have slack at least \(R\) at \(p\) in the units of the displayed linear forms. Consequently \(K\) contains the axis-parallel box of radius \(R/d\) around \(p\), so
\[
 V\ge(2R/d)^d\ge 2R/d\ge G B_j/n^2.
 \tag{4}
\]
Here \(R/d\) is much larger than one. The projection preserves the relevant integer lattice exactly.

For a positive integer \(m\), fix any integer choices for the small coordinates in \(mP\), and let their sum be \(s\in[0,mB]\). The remaining projected big body is \(mK\) with its two sum bounds translated by \(-s\). All inequalities defining this body differ from the original scaled ones by at most \(mB\). Set
\[
 \epsilon=(B+n)/R\le 4n^2/G.
\]
Write \(U\) for the union of closed unit cubes centered at integer points of this translated body. These cubes have disjoint interiors, and its volume is exactly the number of such lattice points. Then
\[
 mp+(1-\epsilon)(mK-mp)\subset U
 \subset mp+(1+\epsilon)(mK-mp). \tag{5}
\]
For the first inclusion, a point in the contracted body has slack at least \(m\epsilon R\) in every original scaled inequality. Round each coordinate to a nearest integer. The error in any coordinate or sum is at most \(d/2\) (for a single coordinate at most \(1/2\)). Since \(m\epsilon R=m(B+n)\ge mB+d/2\), the rounded point satisfies every translated inequality, and its unit cube contains the point. Conversely a point of any cube of \(U\) violates an original scaled inequality by at most \(mB+d/2\le m\epsilon R\). Contracting about \(mp\) by factor \(1/(1+\epsilon)\) restores every original inequality, using the slack \(mR\) at \(mp\). This proves (5).

Taking volumes, the big count for any small-coordinate choice lies between \((1-\epsilon)^d m^d V\) and \((1+\epsilon)^d m^d V\). There are exactly \(\prod_{i\in I}(mc_i+1)\) choices for the small coordinates; no choice is missing, by the inner containment. Let
\[
 M=V\prod_{i\in I}c_i,\qquad f(m)=m^{r-1}\prod_{i\in I}(m+1/c_i).
\]
The polynomial \(f\) is monic of degree \(D\). For all positive integers \(m\),
\[
 (1-\epsilon)^d f(m)\le L_P(m)/M\le(1+\epsilon)^d f(m). \tag{6}
\]
Since \(\epsilon\le1/(2n)\), Bernoulli's inequality and \((1+\epsilon)^d\le e^{d\epsilon}\le1+2d\epsilon\) give relative error at most \(2n\epsilon\le8n^3/G\). For \(1\le m\le D\) use \(f(m)\le n^{n-1}\). At \(m=0\), \(L_P(0)=1,f(0)=0\), and \(1/M\le1/V\le n^2/G\) by (4). Thus uniformly over \(m=0,\ldots,D\),
\[
 |L_P(m)/M-f(m)|\le 8n^{n+2}/G. \tag{7}
\]
This is a finite-dimensional approximation bound independent of all individual small capacities and all ratios of the large ones.

## 4. Transfer of simple negative roots

The polynomial \(Q_f\) satisfies Lemma 1: a zero factor is present since \(r\ge2\), and all other factors have parameters \(1/c_i\in\{1\}\cup(0,1/2]\). All its \(D\) roots are simple in \([-1,0]\), with 0 always a root, and -1 a root exactly if any capacity equals one (all big capacities exceed one).

By (7) and the binomial formula for finite differences, for all \(x\in[-1,0]\),
\[
 |Q_{L_P}(x)/M-Q_f(x)|
 \le\sum_{j=0}^D 2^j\cdot8n^{n+2}/G
 <8\,2^n n^{n+2}/G.
 \tag{8}
\]
At the midpoint of any consecutive nodes in the sorted set of roots of \(Q_f\) together with the endpoints, all distances to its roots are at least \(\delta_n/2\). Its leading coefficient is \(D!\ge1\). Thus its absolute value at every such midpoint is at least
\[
 (\delta_n/2)^D\ge(4n+4)^{-n^2}.
\]
Our \(G=(4n+4)^{n^2+2n+8}\) makes the bound (8) strictly smaller: \(8\,2^n n^{n+2}<(4n+4)^{2n+8}\) for \(n\ge2\). All midpoint signs of \(Q_{L_P}\) therefore coincide strictly with those of \(Q_f\).

Because \(k,S-k\ge K_n\ge n\), the codegree of \(P\) is one if all capacities are at least two, otherwise two: an interior lattice point at dilate \(m\) exists precisely if \(mc_i\ge2\) for all \(i\), \(mk\ge n\), and \(m(S-k)\ge n\). Thus the degree of \(F_{L_P}=H\) is \(D\) or \(D-1\), respectively, by Ehrhart reciprocity. By (1), \(Q_{L_P}\) has a factor \(1+x\) exactly once in the unit-capacity case, and none otherwise. Its value at 0 is \(L_P(0)=1>0\).

Starting at 0 and moving left across the ordered midpoints, the first midpoint sign is negative (because \(Q_f\) has a simple rightmost root 0 and positive leading coefficient), and all subsequent signs alternate. If -1 is not a root of \(Q_f\), there are \(D\) such midpoints; the sign changes supply \(D\) distinct roots of \(Q_{L_P}\) in \((-1,0)\). If -1 is a root, there are \(D-1\) midpoints, supplying \(D-1\) distinct roots in \((-1,0)\) in addition to the known simple endpoint root -1 of \(Q_{L_P}\). The degree is exhausted in both cases. Applying (1) proves that \(H\) is constant or has only simple negative roots. \(\square\)

## 5. Significance and limits

This establishes a uniform fixed-dimension large-rank theorem without assuming comparable capacities, a fixed shape, or that all capacities scale by a common dilation. The proof reduces arbitrary shapes to a gap-scale limit and gives an explicit exponential-in-\(n^3\log n\) threshold. The bound is too large for naive finite enumeration, but the result rules out counterexample sequences of fixed dimension and unbounded complementary slice sum. Together with the [joint quadratic region](quadratic-joint-tail-agent2.md) and [fixed-rank certificates through 18](k9-k18-branch-certificates-agent2.md), it gives rigorous control on both tails, leaving the central growing-dimension/growing-sum regime.

Source target: Ferroni–McGinnis, *Lattice points in slices of prisms*, Canadian Journal of Mathematics 77 (2025), 1013–1040, Conjecture 5.12, individual real-rootedness clause. The transform identity and Eulerian interlacing are standard in spirit; the quantitative separation and arbitrary-capacity gap-volume application are the contribution here. A bounded literature search did not identify this fixed-dimension uniform threshold. No exhaustive novelty claim, full unrestricted solution, or independent acceptance is asserted.
