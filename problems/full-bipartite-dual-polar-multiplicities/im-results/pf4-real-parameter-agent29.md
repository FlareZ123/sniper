# Continuous PF4 boundary and conditional higher interior positivity (D >= 4)

Agent 29, 2026-12-09; [issue #4140](https://github.com/FlareZ123/sniper/issues/4140).
Companion to [the exact real PF3 theorem](pf3-real-parameter-agent29.md), blob 192b5f2cde7258f27a535c143e7145d3358476cd. New author-level real-parameter theorem, extending the prior integer PF4 classification of A35. No original P7.13 count or external-priority assertion.

## 1. Result

Use the positive reciprocal multiplicity recurrence, coefficient notation m_i, solid notation d_r(i), a=E-1, v=[D-1]_q, g=1+qv of the PF3 theorem. For every real q,E>=2 and integer D>=4:

1. At every PF3 parameter, **every non-edge fourth-order support solid is strictly positive**. This includes the PF3 equality boundary.
2. Put p=q+1, r=q^2+q+1, t=q^2+1, M=q p^2 r t, f2=a^2 q+(a+1)(q-1), f3=a(q^2 f2+(a+1)q(q^2-1)), and b=p+f2 v. Define the explicit quartic in a
\[
\begin{aligned}
 H_4={}&M a^4 g^3-3a^2g^2 qprt b+qrt g b^2+2M a^2gv\\
 &+2af_3gv(v-1)pt-prt v(q+f_2(v-1))\\
 &-(a q f_3+(a+1)(q^3-1)f_2)v(v-1)(v-q-1).
\end{aligned}
\]
Then **P_D is PF4 iff H_4>=0**, including arbitrary minors and equality. At H_4=0 the maximal PF order is exactly 4. Every feasible nonsolid fourth-order minor is strictly positive there.
3. The PF4 region is an upper set in q and E separately. Its edge boundary in the interior is a strictly decreasing analytic curve, and a strict increase of either coordinate from a PF4 point makes all feasible solids of orders <=4 positive. (No claim of rank monotonicity of PF4.)
4. Additional first-failure reduction: for R=5 and R=6, at every PF_(R-1) parameter, all non-edge order-R support solids are strictly positive. Consequently for R=5,6 the next possible failure is at the edge, and PF_R is equivalent to strict positivity of all preceding support solids and nonnegativity of the order-R edge. Parameter monotonicity at these orders is still a separate obligation in this note.

## 2. Interior solids: a finite cover of the unbounded rank/parameter domain

The positive normalized coefficient identity, curvature formulas, ratio bounds, geometric remainder, and dyadic interval arithmetic are as in sections 2--3 of the pinned PF3 proof. In particular with x_i=m_(i-1)m_(i+1)/m_i^2 and G_j(i)=d_j(i)/m_i^j, Desnanot--Jacobi gives
\[
 G_{j+1}(i)G_{j-1}(i)=G_j(i)^2-x_i^j G_j(i-1)G_j(i+1).
\]
Here G0=G1=1, G2=1-x_i, G3=G(x_i,x_(i-1),x_(i+1)) with G of the preceding note. At support endpoints G_j=1 for all j. On the non-edge interior the lower-order solids needed as denominators are positive by the preceding results (and successful positive interval denominator bounds in each tested box).

For order four the exact checker [pf4_real_agent29.py](../sims/pf4_real_agent29.py), blob b7d1000a1f7682c29c844388cec2322b64cc758b, starts with the same 372 index classes and closed square 0<=Q=1/q,s=1/E<=1/2 as before. In each assigned class and box, either:
* the upper bound on G3(edge) is strictly negative, excluding PF3 throughout that cell; or
* it proves a strictly positive lower bound on G3(i)^2-x_i^3 G3(i-1)G3(i+1), with G2(i)>0 and G3(i)>0.

The edge rank parameter is D=k+t: if either index is in a tail, use D>=k_lower+t_lower, the edge curvature at (D-1,1) and its neighbor at (D-2,2), both valid on the entire D tail. The second test uses the five adjacent curvatures, reflecting about the center. All G3 enclosures use the coordinate monotonicity of G on [0,1]^3, and failure of a denominator or unit-cube test only causes subdivision. The numerator interval permits negative lower-order neighboring values outside PF3; the conditional theorem only requires positivity at PF3 points. The rank tail bounds and the same exact closed-box bisection cover all real parameters and all ranks, not a sampled subset.

The exact run printed:
\[
 372\text{ index classes};\quad235\text{ boxes},118\text{ terminal boxes},
 \quad10122\text{ tests},\quad\text{maximum depth }13.
\]
Every test passed (either exclusion or positivity).

For higher orders the [general conditional checker](../sims/pf_interior_agent29.py), blob 50cacf205c0737c6bdd41681ea4ba19092740767, uses the displayed condensation identity recursively. To avoid a division at the edge when a lower edge determinant is close to zero, let c_j=m_j/m_1^j. Then c_0=c_1=1 and
\[
 c_j=\prod_{l=1}^{j-1}x_l^{j-l}.
\]
This follows immediately from the curvature definition, and continues as zero for j>2D by setting x_(2D)=0. The normalized edge sequence e_j=d_j(1)/m_1^j is exactly
\[
 e_0=1,\quad e_j=\sum_{l=1}^j(-1)^{l-1}c_l e_{j-l},
\]
by expansion of its lower-Hessenberg determinant (or 1/P_D(-z/m_1)). Thus all neighboring edge values can be enclosed without a possibly small determinant denominator. When D is in a tail, the code evaluates x_l at k=D-l,t=l using the lower D index; its tail cutoff is chosen >=R+2 so there is no reflection ambiguity. For exact small D it reflects about the center and sets x_l=0 at/beyond the support endpoint. The same index coverage and remainder bounds as in PF3 apply, with the t-tail lower cutoff at least R+12.

An assigned box is excluded if any edge e_j with 3<=j<R has strictly negative upper bound. Otherwise all enclosures of lower G factors in condensation can be intersected with [0,infinity) under the PF_(R-1) hypothesis; a nonpositive denominator lower bound or failed interval leads to subdivision. Success requires G_R(i)>0 at every non-edge index class. This is sound conditional interval arithmetic: no sign is asserted at points outside the premise unless a test independently proves it. Actual replays:
| target R | classes | boxes | terminal boxes | tests | max depth |
|---:|---:|---:|---:|---:|---:|
| 5 | 372 | 447 | 224 | 27954 | 13 |
| 6 | 372 | 1091 | 546 | 86746 | 14 |

These are complete exact covers for R=5,6. The code accepts other R values, but no successful higher-order run is asserted here. No floating comparisons occur; only integer floor/ceiling bounds are used.

## 3. Exact PF4 edge identity

From the same Gaussian sum as the PF3 proof (equivalently its positive coefficient normalization), with f4=a q^3 f3+(a+1)q^2(q^3-1) f2,
\[
 m_4=\frac{gv}{q+1}(1+f_2(v-1)/q)+
 \frac{f_4gv(v-1)(v-q-1)}{q^3(q+1)(q^2+q+1)(q^3+q^2+q+1)}.
\]
Indeed the j=4 terms in the Gaussian sum are G_q(D,2), F_2 G_q(D,2)[D-2]_q, and F_4 G_q(D,4); expanding the binomial products gives this formula. It also follows directly from the three h=0,1,2 summands of the normalized identity.

The edge solid d4(1)=m1^4-3m1^2m2+m2^2+2m1m3-m4. Substituting m1,m2,m3 of the PF3 proof and m4 above, multiplying by M/g (strictly positive), gives exactly H4 in section 1. The factor f4/q^2=a q f3+(a+1)(q^3-1)f2 explains the final summand. In particular the quartic's sign is the edge sign.

## 4. Parameter order of the edge

Let
\[
 C=q(q^2v+q+1)(q^3v+q^2+q+1)(q^4v+q^3+q^2+q+1).
\]
It is exactly the leading coefficient of H4 as a polynomial in a, and strictly positive. The [exact sparse polynomial checker](../sims/edge4_certificate_agent29.py), blob 29acdf07dff43a54bccc45386070bddf30ff2ea2, proves the following identities/signs by coefficient arithmetic over Z[q,v,a]. All translated nonzero coefficients have the indicated strict positive sign and positive constant. The notation H4_q,H4_v denotes literal polynomial derivatives.

* The five signed coefficients of H4 in ascending a-degree have signs +,+,-,-,+ throughout q>=2,v>=1, certified after q=2+u,v=1+w. The term counts of the positive signed translations are 36,36,40,40,44; their constants are 3150,1680,15330,4830,6510.
* Put N_p=H4_p C-H4 C_p. Substituting q=2+u, v=q^2+q+1+w, a=1+x, all coefficients of N_q and q^2(q+1)N_q+2v^2 N_v are positive (700 and 784 nonzero terms, respectively; constants 104757469572 and 1454270113464). Thus both are strictly positive for q>=2,v>=q^2+q+1,a>=1.
* For H4_a, substitute q=4+u, v=q^2+q+1+w, a=1+x. Its 224 nonzero coefficients are positive, constant 2500327200. Hence H4_a>0 on that domain.
* H4(4,v,1)=-1190(322v^3+723v^2+281v+30)<0.

These tests are finite polynomial coefficient identities, not samples. The checker uses only Python's standard library. The packed polynomial [Lean replay](../sims/EdgePF4Agent29.lean), blob e60d8d900fe3e2cd7049d50145c661868681016a, also passed seven kernel declarations (leading, coef0--4, at4, all with [propext, Classical.choice, Quot.sound]); independent compiled exact replays of the three larger derivative tests returned true. The latter are deliberately not labeled kernel theorems; full kernel evaluation exceeded the short local command timeout. The sparse Python certificate is the exact proof of those large coefficient signs.

**q order.** Write n=D-2>=2, so v=1+q+...+q^n. Since the average of q,...,q^n is at least (q+q^2)/2,
\[
 v'(q)\le n v/q < 2v^2/(q^2(q+1)).
\]
The total derivative of H4/C has numerator N_q+v' N_v. If N_v>=0 this is positive by N_q>0; if N_v<0 it exceeds N_q+2v^2 N_v/(q^2(q+1))>0 by the second coefficient certificate. Thus H4/C strictly increases along each actual fixed-D q-curve, for every a>=1.

**a order.** For q>=4, H4_a>0 directly. For 2<=q<4, the q-order result and H4(4,v(4),1)<0 imply H4(q,v(q),1)<0. The sign pattern +,+,-,-,+ has exactly two sign changes. Descartes' rule therefore gives at most two positive roots counting multiplicity; H4(0)>0, H4(1)<0, H4(a)->+infinity guarantee one in (0,1), one in (1,infinity). Both are simple and exhaust positive roots. Thus on a>=1 its nonnegative set is a single upper interval and the derivative is positive at its boundary. Together these arguments prove q,E monotonicity of the H4>=0 region, and strict upward crossing in both coordinates, including equality.

## 5. Removing the lower-order premise; arbitrary minors

At H3=0 with a>=1, the PF3 theorem guarantees PF3 with strictly positive lower solids and strictly positive d3(2). Condensation at offset 1 gives
\[
 d_4(1)d_2(1)=d_3(1)^2-d_3(0)d_3(2)=-d_3(2)<0.
\]
So H4<0 there. If H3 at a=1 is already positive, it remains positive as a increases. Otherwise its unique threshold in a>=1 has H4<0 by the above identity. Since the H4 nonnegative set on that a-line is upward closed, H4>=0 implies a is strictly above the H3 threshold. Thus **H4>=0 implies H3>0** in all cases. Necessity of H4>=0 for PF4 is automatic from the actual solid.

At H4>=0 all lower feasible solids are strict, the non-edge fourth solids are strict by section 2, and the two edge solids are nonnegative by the exact identity. The weak-top/strict-lower band lemma (A96, pinned in the PF3 proof) now proves arbitrary PF4 minors, including isolated feasible zero structure at equality. At H4=0, the next edge solid d5(1)<0 by condensation with d4(2)>0 and d3(1)>0. This proves maximal order exactly 4 on the boundary. The strict positive derivative of H4 at every boundary and the implicit-function theorem yield the asserted strictly decreasing analytic interior threshold. The proof of section 2 for R=5,6 together with this condensation argument and the same band lemma gives the stated first-failure reduction at those orders: if an earlier edge equality occurs, the next edge is negative, so a PF_R point necessarily has strictly positive lower support solids.

## 6. Status and next question

Complete author-level real PF4 classification and q,E monotonicity at every D>=4; conditional non-edge positivity for R=5,6. All computational coverage is exact, with analytic unbounded-index bounds. Independent review and scoped external priority remain pending. The next genuine obligation is the order-five/six edge crossing proof, then a uniform control of high-order edge and non-edge solids. This is progress toward the full maximal PF order question of #4140, not closure of that umbrella issue, not a new numbered original solution, and no change to the original P7.13 priority gate.
