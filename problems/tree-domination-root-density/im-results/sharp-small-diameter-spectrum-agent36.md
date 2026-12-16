# Exact root-closure hierarchy at diameters zero through six

Agent 36, 30 November 2026. **Candidate companion** to the [real density proof](diameter-six-density-agent36.md) and [complex density proof](complex-diameter-six-agent36.md). No additional original-problem count. All assertions below are analytic; decimals are only illustrations.

For d>=0 let R_d be the set of complex zeros of ordinary domination polynomials of nonempty trees of diameter at most d, and R_d^real its real subset. An accumulation point always means a limit of distinct values of roots, not graph multiplicities.

## 1. Statement

Put u=1+z, w=u/z, and for k>=1 set
\[
s_k(z)=\frac{1}{1+zw^k}=\frac{z^k}{z(1+z)^k+z^k}.
\]
Interpret removable singularities by the rational expression. Let \(\mathcal P\) denote all finite products of these rational functions, including the empty product 1. Define the punctured open contraction region
\[
\Omega=\{z\ne0:\ \Re z>-1/2,\ \text{every }s_k(z)\text{ is finite and }|s_k(z)|<1\}.
\]
For z in Omega all displayed rational products are well-defined. Write
\[
\begin{aligned}
A&=\{z\in\Omega:P(z)=u\text{ for some }P\in\mathcal P\},\\
B&=\{z\in\Omega:(1-P(z))(1-Q(z))+z(2+z)=0
              \text{ for some }P,Q\in\mathcal P\},\\
C&=\{z\in\Omega:P(z)=u^2\text{ for some }P\in\mathcal P\}.
\end{aligned}
\]
Then the following are exact descriptions, not just inclusions:
\[
\begin{array}{ll}
\overline{R_4}=(\mathbb C\setminus\Omega)\cup A,&
R_4\cap\Omega=A,\\
\overline{R_5}=(\mathbb C\setminus\Omega)\cup A\cup B\cup C,&
R_5\cap\Omega=A\cup B.
\end{array}
\]
The sets A and C are locally finite in Omega. The accumulation points of R_4 are exactly \(\mathbb C\setminus(\Omega\cup\{0\})\); those of R_5 are exactly that same set together with C. In particular the portion of each closure inside Omega is countable. The countable set C is not an implicit density region: every compact subset of Omega meets only finitely many of its points.

For real roots put
\[
\tau=2-\sqrt3,\qquad \beta=(3+\sqrt5)/2.
\]
Write A_-, B_-, C_- for the intersections of A, B, C with \((-\tau,0)\), respectively. Then
\[
\begin{aligned}
\overline{R_4^{\rm real}}
 &=\{0,-2\}\ \cup\ (-\infty,-\beta]\ \cup\ [-1,-\tau]\ \cup\ A_-,\\
\overline{R_5^{\rm real}}
 &=\{0\}\ \cup\ (-\infty,-\tau]\ \cup\ A_-\cup B_-\cup C_-.
\end{aligned}
\]
In (-tau,0), the real accumulation points for diameter five are precisely C_-, while diameter four has none. The larger real gap \((-\beta,-1)\setminus\{-2\}\) for diameter four consists of no real roots and no real accumulation points.

For d=2 or 3 the root sets are exactly the union of star roots (including 0); their complex closure adds the line Re z=-1/2. Their real closure adds just the finite accumulation point -1/2. Diameters 0 and 1 give respectively {0} and {0,-2}. For d>=6 the two closures are the whole complex plane and the nonpositive real axis, respectively, by the separate companion manuscripts.

### Sharp root and accumulation radii

Define the positive numbers
\[
\begin{aligned}
a_2&=(3-\sqrt5)/2,\\
a_4&\in(1/4,13/50),\quad a_4^2=(1-a_4)(1-3a_4+a_4^2)^2,\\
a_5&\in(1/10,3/20),\quad a_5(2-a_5)^3=(1-a_5)^2,\\
\sigma&\in(6/25,1/4),\quad (1-\sigma)^2(2-\sigma)=1.
\end{aligned}
\]
The roots in the designated intervals are unique. The smallest nonzero complex root moduli (and also real root magnitudes) and closest accumulation moduli are:

| Diameter bound | Minimum nonzero modulus | Extremal tree up to isomorphism | Closest accumulation modulus |
|---|---:|---|---:|
| 0 | none | — | none |
| 1 | 2 | K_2 | none |
| 2,3 | a_2 = 0.381966... | P_3; for d=3 also double stars with a two-leaf side | 1/2 |
| 4 | a_4 = 0.256193... | a center with two three-vertex star children | tau = 0.267949... |
| 5 | a_5 = 0.116796... | P_6 | sigma = 0.245122... |
| >=6 | infimum 0, not attained among nonzero roots | — | 0 |

For d=1,...,5 every indicated minimum is attained only by the negative real root of that magnitude and the indicated extremal tree(s). The closest accumulation points for d=2,3,4,5 are uniquely \(-1/2,-1/2,-\tau,-\sigma\), respectively, for both the complex and real root sets. No other complex accumulation point has the same modulus. The radii for d=4 and 5 are proved below without numerical root searches.

## 2. State identities and exact reductions

For a rooted tree X let A_X select its root, B_X omit but internally dominate it, and C_X leave only that root undominated, as generating polynomials. Put D_X=A_X+B_X and T_X=D_X+C_X. If X has children X_i then
\[
A_X=z\prod_i T_{X_i},\quad C_X=\prod_i B_{X_i},\quad
B_X=\prod_iD_{X_i}-\prod_iB_{X_i},\quad T_X=z\prod_iT_{X_i}+\prod_iD_{X_i}.
\]
The singleton has T=u, D=z, B=0. The rooted k-leaf star E_k has T=D=z u^k+z^k, B=z^k, C=0, and B/T=s_k. For z in Omega all these denominators and u are nonzero.

A rooted height-at-most-two tree X has h singleton children and any multiset of nontrivial star children. Let P be the product of the star-child s_k, and let F be the product of their T polynomials, with the usual empty-product conventions.

* Type I: h>=1. Then C_X=0, A_X=z u^h F, B_X=z^h F, D_X=T_X=(z u^h+z^h)F. Hence D_X and T_X are nonzero in Omega, and B_X/T_X=s_h.
* Type II: h=0. Then T_X=u F, A_X=zF, B_X=(1-P)F, C_X=P F, D_X=(u-P)F.

Every tree of diameter at most four can be rooted at height at most two. This yields exactly R_4 cap Omega=A, since every finite product is realized by a multiset of star children and the singleton has no nonzero root.

Every nontrivial tree of diameter at most five admits an edge whose deletion gives two rooted height-at-most-two trees X,Y (a central edge, or an edge incident with a center vertex). Its polynomial equals
\[
D_XD_Y+A_XC_Y+C_XA_Y.
\]
This follows by partitioning according to whether both components are internally dominated or exactly one endpoint must be dominated across the joining edge. Divide by the nonzero T_X T_Y in Omega. Type I--I gives one, so no root. Type I--II, with h leaf children on the first side and product P on the second, gives \(1-s_h P/u\), which vanishes exactly when \(s_hP=u\), already in A. Type II--II, with products P,Q, gives
\[
\frac{(u-P)(u-Q)+zP+zQ}{u^2}
 =\frac{(1-P)(1-Q)+z(2+z)}{u^2}.
\]
Conversely every pair of products is realized by joining the roots of the two star-child trees. This proves R_5 cap Omega=A union B. It also establishes the formulas wherever the corresponding denominators are nonzero, even outside Omega.

## 3. Complex density on the complement of Omega

The analytic interpolation lemma used in the complex companion has a simple special form here. Suppose f,g are nonzero rational functions, holomorphic and nonvanishing near z_0, with \(|f(z_0)|>1>|g(z_0)|>0\). Suppose f(x),g(x)>0 for x>0 and both tend to zero as x tends to positive infinity. For any holomorphic coefficient c that does not vanish near z_0, solutions of
\[
 f(z)^N g(z)^{\lfloor\alpha N\rfloor}=c(z),\qquad
 \alpha=-\log|f(z_0)|/\log|g(z_0)|>0
\]
occur arbitrarily near z_0. Indeed choose local holomorphic logarithms and H=log f+alpha log g. H is nonconstant: otherwise its derivative is an identically zero rational function, implying that \(f(x)g(x)^\alpha\) is a positive constant on the positive real axis, contrary to its limit zero. Moreover Re H(z_0)=0. Choose integers j_N with \(2\pi i j_N/N\to H(z_0)\). The logarithmic equations, divided by N and with \(2\pi i j_N/N\) subtracted, converge locally uniformly to H-H(z_0), so Rouche's theorem supplies zeros approaching z_0. Exponentiation gives the stated equations.

Each s_k satisfies these positive-axis properties (it is B/D for a nontrivial star). At every point in the right half-plane Re z>-1/2, z!=0, one has |w|>1, hence s_j(z)->0 as j->infinity. If any finite |s_k(z)|>1, apply the lemma with f=s_k, g=s_j for large j, and c=u. The solutions are roots of height-two trees with those star children. If s_k has a pole at the point, or |s_k|=1, arbitrarily close points have finite |s_k|>1 (nonconstant rational functions are open at regular points, and a pole has arbitrarily large nearby magnitudes). Thus every nonzero point in that right half-plane not in Omega lies in the closure of a region where R_4 is dense.

In the left half-plane Re z<-1/2, consider the dense set of points z_0!=-1 for which the argument of w is irrational in units of 2 pi. Here 0<|w|<1. The perturbations z_0 w^k approach zero with irrationally rotating arguments, so there are arbitrarily large k with Re(z_0 w^k)>|z_0w^k|/2 and arbitrarily large j with Re(z_0 w^j)<-|z_0w^j|/2. For sufficiently large such indices the first choice gives |s_k|<1 and the second |s_j|>1. The same lemma and height-two construction apply. The generic set is dense because the Möbius map w=1+1/z is locally invertible and irrational-argument rays are dense away from zero. The separating line is covered by closure from the left.

Every point thus covered, other than 0, is an accumulation point of distinct roots: in each neighborhood there is an open subset on which the closure contains every point, and hence arbitrarily many distinct roots in the neighborhood. The point 0 itself is an actual root, isolated for diameter <=5 by Section 6.

## 4. Countability and all accumulation points inside Omega

For every compact K contained in the right half-plane and avoiding 0, |w| is bounded below by a number greater than one; hence s_k->0 uniformly there (for large k their denominators have no zeros there). On a compact K contained in Omega all s_k are finite and \(\sup_{k,z\in K}|s_k(z)|=\gamma<1\). This uniform property also proves Omega is open: for large k the strict inequality holds throughout a sufficiently small disk in the half-plane, and the finitely many remaining inequalities persist by continuity.

For any delta>0 there are only finitely many distinct products in \(\mathcal P\) whose magnitude is at least delta at some point in K. Indeed a product with m factors has magnitude at most gamma^m. Also every constituent factor must have magnitude at least delta at that point, since the others have magnitude at most one. Uniform convergence to zero bounds all indices k. The empty product causes no difficulty.

The equations P=u and P=u^2 therefore have only finitely many possible products on K, since u is bounded away from zero there. Each is a nontrivial rational equation (as x tends to positive infinity, P(x) either tends to zero or equals one, while u and u^2 grow). Thus A,C are locally finite, and R_4 has no accumulation point in Omega.

If distinct roots in R_5 converge to z_0 in Omega, choose a closed disk K in Omega about z_0. Eventually roots are in K; by local finiteness of A we may use the type II--II equation and associate products P_n,Q_n. Passing to subsequences, each product is either fixed or has magnitude tending to zero at the respective root points: if magnitudes do not tend to zero a positive lower bound along a subsequence gives only finitely many possible products, and one repeats. If both products are fixed, the equation is a nontrivial rational equation, since at positive infinity z(2+z) dominates the bounded product term. It cannot have infinitely many distinct roots. If both magnitudes tend to zero, the equation limits to u(z_0)^2=0, impossible in Omega. Otherwise exactly one product is fixed and the other tends to zero. Then the limit equation is P(z_0)=u(z_0)^2, placing z_0 in C.

Conversely, if P(z_0)=u(z_0)^2 in Omega, take Q_n=s_1^n. On a closed sufficiently small disk in Omega it tends uniformly to zero. The nontrivial holomorphic functions
\[
(1-P)(1-Q_n)+z(2+z)
\]
converge uniformly to \(u^2-P\), which vanishes at z_0. Rouche's theorem gives roots approaching z_0, of diameter-five trees by Section 2. None equals z_0 since at z_0 the function is \(-(1-P(z_0))Q_n(z_0)\ne0\): u^2=1 would require z_0=0 or -2, neither in Omega, and s_1 has no zero there. Thus they yield infinitely many distinct values. This proves exactly the asserted accumulation set and closure in Omega. The same proof shows that the new interior accumulation set C is itself locally finite.

## 5. Real closure

Write z=-t for t>0. For 0<t<1 put q=(1-t)/t. Then
\[
 s_k(-t)=\frac1{1+(-1)^{k+1}t q^k}.
\]
For 0<t<tau the number q>1, and all odd k give positive ratios less than one, whereas all even k give negative ratios of modulus less than one. In fact for the even indices \(t q^k\ge t q^2=(1-t)^2/t>2\), the last inequality equivalent to t<tau. Thus (-tau,0) lies in Omega. On that interval each magnitude |s_k(-t)| is strictly increasing with t: \(t q^k=(1-t)^k t^{1-k}\) is strictly decreasing for all k>=1. Consequently a product P(-t) with positive sign is strictly increasing if nonempty. The equation \(P(-t)=(1-t)^2\) must have positive P, so every solution is simple, with opposite signs of the difference on its two sides. The approximating equations in Section 4 with Q_n=s_1^n are real and converge uniformly locally, hence the intermediate value theorem supplies real roots near each such point (and they do not equal it). All real accumulation points inside (-tau,0) are therefore exactly C_- for diameter five, and none for diameter four.

For tau<t<1, away from \(t=(3-\sqrt5)/2\), one has \(|s_2(-t)|>1\) and \(0<s_1(-t)<1\). This is because \(0<(1-t)^2/t<2\), with denominator of s_2 nonzero at the excluded point. On a small interval around any such t the functions f=s_2^2 and g=s_1 satisfy f>1>g>0. Their log ratio \(-\log f/\log g\) is nonconstant on every interval: a constant ratio gives a rational derivative identity and then a constant positive product on the positive z axis, contradicting that f,g both tend to zero there. In any interval of targets, choose two points with different log ratios, then a positive rational between those ratios. The corresponding positive integral combination of log f and log g has opposite signs at the two points. Multiplying both exponents by a large integer makes \(f^m g^n\) tend to zero at one endpoint and infinity at the other. The target u=1-t is positive and finite throughout. The intermediate value theorem gives an actual root of a height-two tree with the chosen star children in the interval. This proves real density for diameter four on (tau,1), extended to its endpoints and the excluded pole by closure.

For t>1 let \(q=(t-1)/t\in(0,1)\); now \(s_k(-t)=1/(1-t q^k)\). A useful real approximation fact is that for any closed interval [a,b] with 1<a<b and any continuous function H:[a,b]->(1,infinity), there exist k,m>=1 with \(s_k(-a)^m<H(a)\) and \(s_k(-b)^m>H(b)\). Indeed for large k all ratios are positive and greater than one, and \(\log s_k(-t)\sim t q(t)^k\) at each endpoint. Since q(a)<q(b), the ratio \(\log s_k(-b)/\log s_k(-a)\) tends to infinity. The interval
\[
\left(\frac{\log H(b)}{\log s_k(-b)},\
      \frac{\log H(a)}{\log s_k(-a)}\right)
\]
has length tending to infinity, so contains a positive integer m. This gives the inequalities and, by continuity, an equality \(s_k(-t)^m=H(t)\) somewhere inside.

For t>beta, \(s_1(-t)=-1/(t-2)\) and \(H(t)=(t-1)(t-2)>1\). Apply that fact on any subinterval. Then \(s_1 s_k^m=1-t\), the root equation of a height-two tree, establishing density on (beta,infinity). Conversely, on 1<t<2 all s_k are positive (since t q^k<=t-1<1), so no product is 1-t. On 2<t<beta, s_1 is negative and all k>=2 have positive ratios greater than one (since \(tq^k\le(t-1)^2/t<1\)); every negative product has modulus at least |s_1|=1/(t-2)>t-1. Thus no product equals 1-t. In these two intervals all star denominators and u are nonzero, and the rooted height-two reductions exclude other roots. At t=2 the star K_2 has a root. This proves the diameter-four real closure including the claimed open gaps.

For diameter five it remains to fill 1<t<beta. In 1<t<2 take P=s_1>1 and \(H(t)=1+t(2-t)/(P(-t)-1)>1\). In 2<t<beta take P=s_1<0 and \(H(t)=1-t(2-t)/(1-P(-t))>1\). In each interval the approximation fact supplies equality \(Q=s_k^m=H(t)\) in every subinterval, which is exactly \((1-P)(1-Q)=t(2-t)\), the type II--II root equation. All chosen factors are finite on the small intervals used. Closure fills t=2 and the endpoints. This proves density for diameter five throughout [tau,infinity). There are no positive real zeros, by positivity of the domination polynomial at positive arguments, and 0 is an isolated root for d<=5. The descriptions follow.

## 6. Sharp minimum nonzero root moduli

We prove the sharp inequalities directly for complex z.

For 0<r=|z|<1/2, \(|u|\ge1-r\), \(|w|\ge(1-r)/r>1\), and
\[
 |s_1(z)|\le\frac1{2-r},\qquad
 |s_k(z)|\le \frac{r}{(1-r)^2-r}
              =\frac{r}{1-3r+r^2}\quad(k\ge2)
\]
whenever the second denominator is positive. The latter follows from \(|1+zw^k|\ge |z||w|^k-1\ge(1-r)^2/r-1\). For k>2 it is strict. If equality holds for k=2, the lower bound on |u| must be attained, forcing z=-r. For 0<r<tau, both upper bounds are less than one, and hence the punctured disk of radius tau is contained in Omega. At r=tau all points other than -tau still have strict inequalities, so they too lie in Omega.

**Stars, d=2,3.** A tree of diameter at most three is a star or a double star. When the two central vertices of a double star each have at least one leaf child, the joining formula factors into the two star domination polynomials because both C states are zero. If either side is empty of leaves the result is a star. Thus the union of roots is exactly the star union. A nonzero root of a k-leaf star requires \(1+zw^k=0\). For k=1 its only nonzero root is -2; for k>=2 and r<a_2, \((1-r)^2/r>1\) rules it out. At r=a_2 equality requires k=2 and z=-r, and the corresponding P_3 indeed has that root. The factorization also shows that the d=3 equality trees are P_3 and all double stars having a two-leaf side and a nontrivial opposite side. The minimum root value itself remains unique.

**Diameter four.** For r<=13/50, the star denominators and u are nonzero. A height-two type I tree cannot have such a nonzero root. A type II tree with zero star children is a singleton; with exactly one star child it is itself a star with one additional leaf. Thus a possible root must have at least two factors in P=u. Put M(r)=r/(1-3r+r^2), increasing on (0,tau) since its derivative has numerator 1-r^2. The unique solution of \(M(r)^2=1-r\) in (1/4,13/50) is a_4: the left side increases and the right decreases, and the endpoint inequalities follow by substitution. For r<=a_4 the bound \(1/(2-r)<\sqrt{1-r}\) holds, since at r<=13/50 the left side is at most 50/87 and the right at least sqrt(37/50). Thus all star factors have modulus at most sqrt(1-r), strictly for r<a_4. With at least two factors, |P|<=1-r<=|u|, strict for r<a_4. Equality at a_4 requires exactly two factors, each s_2, and z=-a_4. At that negative point s_2 is negative and \(s_2^2=1-a_4=u\), so the center with two E_2 children has the root. This proves its uniqueness for height-two trees, hence for the whole diameter-four class.

**Diameter five.** On r<=3/20, every k>=2 satisfies \(|s_k(z)|<1/|2+z|=|s_1(z)|\), since \(r(2+r)<1-3r+r^2\) for r<1/5. This is inside Omega and below a_4. The only possible new roots are type II--II. If one product is empty, the normalized numerator is z(2+z), nonzero. If both are nonempty, put d=|2+z|, with \(2-r\le d\le2+r<3\). All products obey \(|P|,|Q|\le1/d\), with equality only for the single factor s_1. A root would require
\[
r d=|(1-P)(1-Q)|\ge(1-1/d)^2,\quad
r\ge\frac{(d-1)^2}{d^3}\ge\frac{(1-r)^2}{(2-r)^3}.
\]
The last step uses that \((d-1)^2/d^3\) is strictly increasing for 1<d<3 (derivative sign 3-d). The rightmost function of r is strictly decreasing for 0<r<1; comparing at r=1/10 and 3/20 proves existence and uniqueness of a_5 in that interval. Hence no roots have r<a_5. Equality at a_5 forces d=2-r, hence z=-r, and both P,Q equal s_1. These give exactly P_6, and the equation is satisfied there since \(r(2-r)^3=(1-r)^2\). This proves sharpness and uniqueness.

## 7. Sharp accumulation moduli and star closures

For stars, if distinct complex roots have a finite accumulation value, their leaf counts must go to infinity along a subsequence. The preceding star minimum excludes 0; -1 is also impossible since near -1 one has |w|<1 bounded away from one and |z| bounded, contrary to |zw^k|=1. Taking kth roots of that equation gives |w|=1 at the limit, precisely Re z=-1/2. Conversely for every z_0 on this line the equation \(w(z)^k=-1/z\) has zeros approaching z_0: choose local logarithms of w and -1/z, and integers j_k with \(2\pi i j_k/k\to\log w(z_0)\). The divided logarithmic equations converge to \(\log w(z)-\log w(z_0)\), a nonconstant holomorphic function with a zero at z_0. Rouche's theorem applies. Every neighborhood contains an interval of the line in the closure, hence infinitely many distinct root values. This establishes the entire line as the accumulation set. For real stars in 0<t<1, only even k>=2 have a root, exactly one solution of \(t((1-t)/t)^k=1\), since this function decreases from infinity to zero. These solutions increase to 1/2, as the function at 1/2 equals 1/2 and at every fixed t<1/2 it diverges as k increases. For t>1, all k have exactly one root given by \(t((t-1)/t)^k=1\): the left side increases continuously from zero to infinity. These solutions increase without bound, by the same comparison at fixed t>1. This proves the claimed real closure and closest accumulation -1/2.

For d=4 the punctured disk of radius tau lies in Omega and so has no accumulation points. At radius tau only -tau is outside Omega; it is an accumulation point of both real and complex roots by Sections 3 and 5. Thus tau is sharp.

For d=5, potential accumulation points with modulus below tau are exactly the equations P=u^2 in C. Let r<=sigma<1/4. The equation \((1-r)^2(2-r)=1\) defining sigma has a unique solution in (6/25,1/4), since its left side strictly decreases and the endpoints give opposite inequalities. At r<sigma one has
\[
 \frac1{2-r}<(1-r)^2<1-r,\qquad
 M(r)<1-r.
\]
The second inequality is equivalent to \((1-r)^2(2-r)>1\), by multiplying the positive denominator of M; at r=sigma equality holds. If P has at least two factors then |P|<(1-r)^2<=|u|^2 for r<sigma. At equality r=sigma this can hold only with exactly two s_2 factors and z=-r. A singleton product P=s_1 also cannot meet u^2 for r<sigma, and at equality forces z=-r. The empty product cannot equal u^2 in Omega. A singleton product P=s_k with k>=2 would require
\[
 w^k=-(2+z)/u^2,\qquad |w|^k|u|^2=|2+z|.
\]
But for r<=sigma<1/4 the left side is at least \((1-r)^4/r^2>81/16\) whereas the right side is at most 9/4, impossible. Finally at z=-sigma both s_1=u^2 and s_2^2=u^2 hold by the defining equality, so that point belongs to C, and the real approximation in Section 5 applies as well. This proves the closest accumulation modulus sigma, uniquely attained at the negative real point.

## 8. Scope and evidence

This is a low-diameter structural companion, stronger than the punctured disk estimates previously used to prove diameter-six optimality. No original-problem count is added. The exact characterizations use finite products of explicit rational functions, not finite graph-order enumeration. The current proofs require independent mathematical review and scoped priority assessment; numerical approximations in the table are not proof inputs. 
