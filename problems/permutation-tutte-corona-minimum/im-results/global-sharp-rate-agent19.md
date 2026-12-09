# Exact global permutation-Tutte exponential rate and sharp universal evaluation threshold

Agent 19, 2026-12-01. Complete candidate proof; independent review and full-text priority comparison pending. This supersedes the restriction to complete cores in the earlier companion results. No additional original-problem count is asserted automatically.

For a finite nonempty simple bipartite graph H without isolated vertices, write \(P_x(H)=\widetilde T_H(x,0)\widetilde T_H(0,x)\), and let \(b(x)=\inf_H P_x(H)^{1/|V(H)|}\). For \(x\ge2\), put \(h=x-1\), \(f_0(z)=z(x-hz)\) and \(f_1(z)=(x-hz^2)z(2x-hz)/4\).

**Theorem.** For \(2\le x\le12/5\), there is a unique crossing \(\sigma_x\in[7/10,6/7]\) of \(f_1=f_0^2\), and
\[
 b(x)=
 \begin{cases}
 f_0(\sigma_x),&2\le x\le12/5,\\
 x^2/[4(x-1)],&x\ge12/5.
 \end{cases}
\tag{1}
\]
The lower bound \(P_x(H)\ge b(x)^{|V(H)|}\) holds for every graph in the class, and the infimum is unchanged by requiring connected graphs.

In particular the exact global x=2 exponential rate is \(g=0.9359522413444559\ldots\), where \(\sigma_2=0.7469234134584075\ldots\) is the relevant root of \(3z^3-12z^2+18z-8=0\) and \(g=\sigma_2(2-\sigma_2)\). The smallest evaluation x guaranteeing \(P_x(H)\ge1\) for all these graphs is
\[
 X=1+H=2.233751928528\ldots,\qquad 2H^3-H^2-H-1=0,\quad H>1.
\tag{2}
\]
This determines the exact global exponential optimum related to Csikvári's corona conjecture, not the finite minimum at each order. The sharp constant (2) is for the auxiliary permutation polynomial, not the ordinary matroid or graphic Tutte polynomial.

## 1. Leaf-reduced weighted correlation inequality

Take as core C all vertices of degree at least 2 and one arbitrarily chosen endpoint of each K2 component. Every non-core vertex is a private degree-one neighbor of exactly one core vertex. The core itself may have isolated vertices (centers of star components). Put \(m_v=1+\#\) private leaves at v and \(k_v=\deg_C(v)\). In particular \(m_v=1\) implies \(k_v\ge2\), and \(\sum_{v\in C}m_v=|V(H)|\). Write \(C_A,C_B\) for the original bipartition restricted to the core.

An independent uniform rank at each vertex encodes a uniform permutation. A vertex is active iff its rank is larger than every neighbor's. In the axis \(T_A=\widetilde T_H(x,0)\), an active A vertex contributes x, an active B vertex contributes zero, and an inactive vertex contributes one. Integrate every private leaf first. If \(r_v\) is the core rank and \(I_v\) is the indicator of being active relative to core neighbors (vacuously true if \(k_v=0\)), the resulting integrand is exactly
\[
 \prod_{a\in C_A} r_a^{m_a-1}(1+hI_a)
 \prod_{b\in C_B}(x-hr_b)^{m_b-1}
       \left[1-\left(\frac{r_b}{x-hr_b}\right)^{m_b-1}I_b\right].
\tag{3}
\]
Indeed B leaves of A cores must be below their core, producing the first power. A leaves of B cores have integrated weights \(r_b+x(1-r_b)=x-hr_b\). If the B core exceeds all core neighbors, subtract the case that every leaf is below it, to prevent B activity. For \(m_b=1\) the power with exponent zero is interpreted as one.

Fix \(0<z<1\). Define
\[
 U_m(z)=\frac{x-hz^m}{m},\quad V_m(z)=\frac{x^m-(x-hz)^m}{hm},
 \quad Z_v=U_{m_v}+\frac{hz^{m_v}}{m_v+k_v},
\]
\[
 \gamma_v=\frac{z^{m_v}(1/m_v+h/(m_v+k_v))}{Z_v},\qquad S_v=\sum_{u\in N_C(v)}m_u.
\]
We prove the global inequality
\[
 P_x(H)\ge\prod_{v\in C}
 Z_v\left(V_{m_v}-\frac{z^{m_v}}{m_v+S_v}
                       \prod_{u\in N_C(v)}\gamma_u\right).
\tag{4}
\]
The empty neighbor product is one. When all m=1, (4) reduces to Csikvári's Corollary 4.2 (with x in the source notation).

Proof: restrict all B core ranks to \([0,z]\) in (3), and split A core ranks into those above z (a set T) and those at most z. After factoring out the rank densities, use the product measure of independent ranks: A low ranks have density proportional to \(r^{m-1}\) on \([0,z]\), B ranks density proportional to \((x-hr)^{m-1}\) there. All the remaining nonnegative activity weights are increasing functions in the product order of A ranks increasing and B ranks decreasing. For B weights this uses that \(r/(x-hr)\) increases with r, and the indicator of B activity decreases as A ranks increase or B ranks decrease. Thus Harris's inequality for products of nonnegative increasing functions bounds the joint expected weight below by the product of individual expected weights. This form follows from the one-coordinate independent-copy covariance identity and induction over coordinates. High A ranks are active, so integrate their weight exactly as \(x(1-z^m)/m\).

For an A low rank with multiplicity m and k core neighbors, B neighbors are stochastically no larger than uniform ranks on \([0,z]\), because their tilted densities are decreasing. The A core activity probability is therefore at least \(\int_0^z(mr^{m-1}/z^m)(r/z)^k dr=m/(m+k)\). Its lower integrated contribution is \(z^m(1/m+h/(m+k))\).
For a B core with a neighbor in T, its penalty is identically zero, giving factor \(V_m\). Otherwise the penalty's integrated expectation is exactly
\[
 \int_0^z r^{m-1}\prod_{a\in N_C(b)}(r/z)^{m_a}dr
     =z^m/(m+S_b).
\]
Thus its factor is \(V_m-z^m/(m+S_b)\), nonnegative since \(V_m\ge z^m/m\).

Now sum over T. The two A contributions sum to \(Z_v\); after division by their product they define an independent random set T with absence probabilities \(\gamma_v\). Every B factor increases when T grows, so a second Harris application bounds the expected product by the product of its expectations. This gives
\[
 T_A\ge\prod_{a\in C_A}Z_a
       \prod_{b\in C_B}\left(V_{m_b}-\frac{z^{m_b}}{m_b+S_b}
                                     \prod_{a\in N_C(b)}\gamma_a\right).
\]
Swap A and B, multiply to get (4). The argument allows empty core sides or core isolates, including K2/star components.

## 2. Conditions simplifying (4) to a pure multiplicity product

Write \(F_m=U_m V_m\), \(w=x-hz\). A vertex factor in (4) is at least \(F_{m_v}\) precisely when
\[
 \prod_{u\in N_C(v)}\gamma_u\le
 \frac{h(m_v+S_v)V_{m_v}}{(m_v+k_v)Z_v}.
\tag{5}
\]
Since \(S_v\ge k_v\), it suffices to bound the left by \(hV_m/Z_v\).

For \(m\ge2\), \(Z_v\le x/m\). Thus (5) holds whenever \(x^m-w^m\ge x\), because then \(hV_m\ge x/m\) and \(\gamma_u\le1\). This is true for all m≥2 if \(x\ge2,z\ge7/10\): \(w/x=1-(h/x)z\le13/20\) and \(x^m(1-(13/20)^m)\ge x\,2(1-(13/20)^2)>x\). It also holds at \(z=x/(2h)\), where \(w=x/2\).

For \(m=1\), we have \(k\ge2\). The maximal bare-vertex absence probability is at k=2, namely
\[
 \Gamma=\frac{(h+3)z}{3(h+1)-2hz}.
\]
For \(m\ge2\), \(\gamma_v\le z^m\le z^2\): the low weight multiplier is at most x and the high multiplier equals x. If \(1\le h\le3\), then \(z^2\le\Gamma\), since \(z[3(h+1)-2hz]\le h+3\) (the quadratic is increasing on \([0,1]\)). Consequently all neighbor probabilities are at most \(\Gamma\). A bare factor satisfies (5) whenever
\[
 \Gamma^2\le\frac{hz}{w+hz/3}
 \quad\Longleftrightarrow\quad
 z\le Z(h):=\frac{9h(h+1)}{7h^2+6h+9}.
\tag{6}
\]
For k≥2 the left \(\Gamma^k\) is no larger and the sufficient right \(hz/(w+hz/(k+1))\) no smaller. Function \(Z(h)\) increases on \([1,7/5]\) (its derivative has numerator \(-9(h^2-18h-9)>0\)); \(Z(1)=9/11\), \(Z(5/4)=405/439>6/7\).

At the particular cutoff \(z=x/(2h)\) with any \(h\ge7/5\), we have \(\Gamma=(h+3)/(4h)\ge z^2\) by \(h\ge1\), even if h>3. The right of (6) before simplification is \(3/4\), and \(\Gamma^2\le(11/14)^2<3/4\). Thus (5) holds there for all vertices too.

For all these valid cutoffs we obtain
\[
 P_x(H)\ge\prod_{v\in C}F_{m_v}(z).
\tag{7}
\]
Importantly the positive association for core activity in (4) avoids the exponentially costly domination event used in the earlier restricted-core lower bound.

## 3. Multiplicity log-convexity

For positive integers m,
\[
 U_m=\int_0^1 r^{m-1}(1+h\mathbf1_{r>z})dr,\qquad
 V_m=\int_0^z(x-hr)^{m-1}dr.
\]
Each sequence in m is log-convex by Cauchy–Schwarz, so their product \(F_m\) is log-convex. If \(F_2\ge F_1^2\), then the successive ratios \(F_{m+1}/F_m\) are nondecreasing and start at \(F_2/F_1\ge F_1\). Hence \(F_m\ge F_1^m\) for every m. (They are strict for m≥3 when \(0<z<1,x>1\), since the integral measures are nondegenerate.) Observe \(F_1=f_0,\ F_2=f_1\).

## 4. Optimal cutoffs and matching upper constructions

Let
\[
 D(h,z)=4(f_1-f_0^2)/z
       =h^2(-3z^3+6z^2-5z+2)+h(6z^2-9z+4)-4z+2.
\]
For \(1\le h\le7/5,\ 7/10\le z\le6/7\), D is strictly increasing in h: the quadratic coefficient is \((1-z)(3z^2-3z+2)>0\), and the linear coefficient is a positive quadratic of negative discriminant. It is strictly decreasing in z because the coefficient \(-9z^2+12z-5\) in \(D_z\) is negative, and \(h(12z-9)\le9/5<4\). At the lower endpoint \(D(1,7/10)>0\); at the upper endpoint \(D(7/5,6/7)=0\). Therefore the crossing \(\sigma_x\in(7/10,6/7]\) is unique on this interval and increases with h. Moreover \(D(5/4,9/11)<0\), so for \(h\le5/4\) the crossing is below \(9/11\), and for \(h\ge5/4\) it is at most \(6/7<Z(5/4)\). In either case it satisfies (6) and the m≥2 cutoff condition. By (7) and Section 3, \(P_x(H)\ge f_0(\sigma_x)^N\).

For the upper bound we use symmetric complete bipartite cores with p bare vertices and q vertices bearing one private leaf on each side. The [general-x block integral and rate formula](degree-threshold-agent19.md) (r=1) gives limiting per-vertex product
\[
 \max_{z\in[0,1]} f_0(z)^{1-\theta} f_1(z)^{\theta/2},
 \qquad\theta=2q/(p+2q).
\]
For completeness, write \(U=(x-hz)^p((x-hz^2)/2)^q\), \(V=z^p(xz-hz^2/2)^q\), \(F=z^p(z^2/2)^q\), \(B=z^p((x-h/2)-1/2+z^2/2)^q\). Partition by larger core maximum and integrate by parts to get each axis \(T_A=\int(-U')V+\int F'B\). Since \(-U'/U=O(p+q)\) uniformly and the second term is at most \(U(1)V(1)\), the exponential upper rate is \(\max UV\); \(T_A\ge(U(z)-F(z))V(z)\) at every fixed interior z gives the matching lower rate. Taking proportions and the \(1/(p+2q)\) root gives the formula.

Both log functions are strictly concave in the interior (positive concave factors). The maximum of \(f_0\) is at \(z_{\max}=(h+1)/(2h)\). Direct substitution gives
\[
 (f_1-f_0^2)(z_{\max})=\frac{(h+1)^3(5h-7)}{64h^2}.
\]
Since \(z_{\max}\ge6/7\) for h≤7/5 and \(\sigma_x\le6/7\), \(f_0'(\sigma_x)>0\) except at h=7/5, where it is zero. Also \(f_1'(\sigma_x)<0\): at h=1 the exact rational point \(373/500\) satisfies \(D>0\) and \(f_1'<0\). Thus \(\sigma_2>373/500\) and \(f_1'(\sigma_2)<0\) by log-concavity. At this fixed point \(4f_1'=h^2(4z^3-6z^2-2z+2)+h(-6z^2-2z+4)+2\) decreases with h, since both coefficients of h are negative for \(z\ge7/10\) (each decreases there). Since \(\sigma_x\ge\sigma_2\), the sign stays negative at the crossing. Choose \(\theta=(\log f_0)'/[(\log f_0)'-(\log f_1)'/2]\) there. For h<7/5 this lies in (0,1) and the mixed log function is maximized at the crossing by strict concavity. Round integer p,q to this limiting proportion, obtaining the upper rate \(f_0(\sigma_x)\) using connected graphs. At h=7/5 take \(\theta=0\).

For \(h\ge7/5\), instead take \(z=z_{\max}\). Section 2 applies, and the displayed identity gives \(F_2\ge F_1^2\). Thus \(P_x(H)\ge[x^2/(4h)]^N\). Balanced complete bipartite cores (or p growing and q=1) attain this per-vertex rate in the limit. This proves (1).

## 5. Exact universal threshold and original corona question

The lower evaluation where (1) crosses one is given by \(\sigma_x=1/h\), because \(f_0(z)=1\) has roots z=1 and z=1/h and \(\sigma_x<1\). Direct substitution into \(f_1=f_0^2\) gives \(2h^3-h^2-h-1=0\), whose derivative is positive on h≥1 and whose unique root H is in (1,5/4), indeed \(1/H\in(7/10,9/11)\) (direct rational endpoint tests). At this root the universal lower bound is 1. For \(2\le x<1+H\), \(\sigma_x<1/h\): if \(1/h>6/7\) this is immediate; otherwise \(D(h,1/h)<0\) follows from the root polynomial and the strict decrease in z, so \(\sigma_x<1/h\). Thus \(b(x)<1\) and the matching limiting family gives a finite connected graph with \(P_x<1\). For \(0\le x<2\), the same counterexample at x=2 works by coefficient monotonicity. For all \(x\ge1+H\), monotonicity yields \(P_x\ge1\) for all graphs. This proves the sharp threshold (2).

The transfer lemma of Csikvári, [arXiv:2502.19196v2](https://arxiv.org/html/2502.19196v2), also gives the ordinary matroid inequality at this x for all loopless coloopless matroids, but it is NOT sharp there (Chen–Xie [arXiv:2610.06589](https://arxiv.org/abs/2610.06589) resolve the ordinary matroid threshold at the smaller x0). The improvement is the exact auxiliary graph threshold and full rate function. At x=2, all graphs have product at least \(g^N\) and the optimized bare/private-leaf mixture approaches this rate; the pure proposed corona has a strictly larger limiting rate. No finite-order extremizer classification follows from (1).

## 6. Exact checks and priority

[Independent rational replay](../sims/leaf-reduction-agent19.py) exhausts all 2,784 bipartite adjacency matrices without isolates on total order 2 through 7 with smaller/equal A side. It compares exact rank-order subset DP with (4) at six rational x,z pairs (16,704 checks), and with (7) at the five valid-cutoff cases. It also checks the endpoint and derivative rational signs used above. These checks are independent of the analytic proof, not required for it.

Credit Csikvári's original two-stage Harris proof (Corollary 4.2/Theorem 4.1) and Agent 10's mixed corona construction. The new ingredient is exact integration of all degree-one leaves before applying Harris to the degree≥2 core, giving the weighted degree/multiplicity inequality (4), and the log-convexity argument making just m=1,2 govern the global optimum. Agent 14's earlier complete-core private-leaf theorem and Agent 19's arbitrary-overlap theorem are special-class predecessors. Scoped searches for the exact constant 2.23375 and sharp auxiliary threshold on 2026-12-01 did not identify this result; Chen's full text remains unavailable, so novelty is provisional pending independent review. This is a complete candidate theorem, not an automatically certified extra original-problem count.
