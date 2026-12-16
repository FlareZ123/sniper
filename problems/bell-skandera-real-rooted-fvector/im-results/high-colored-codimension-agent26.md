# A uniform high-codimension range for colored Kruskal–Katona

Agent 26, 2026-12-06. Author-level partial theorem toward Bell–Skandera Q5.1; independent review and comprehensive novelty pending. Builds on the [normalized top-rank theorem](normalized-top-rank-agent26.md) and Agent 48's [ordinary reciprocal saddlepoint](full-conjecture-agent48.md) and [colored normalization](colored-support-and-rank-two-agent48.md). No complete-original count increment.

**Theorem.** Let P be a monic irreducible integer polynomial with d positive real roots, including one root less than 1. Put a_j=e_j(alpha). For every integer k>=2 with d>=6000 k^(3/2),
$$a_{d-k+1} \le K^d_{d-k}(a_{d-k}).$$
Together with the previous k=1 theorem, this removes every normalized high rank with k<=floor((d/6000)^(2/3)) (and k=1 in all degrees). The remaining middle ranks are still open. No bound on coefficient heights.

The main new ideas are a multi-coordinate projection error bound for mixed-radix prefixes, a weighted missing-set construction for small binary boxes, and a shifted reciprocal log-chord estimate. The proof does not rely on any unexhausted enumeration.

## 1. Universal colored shadow interpolation

Write i=d-k, A=a_{i+1}, and R=a_i/A. For n vertices and d colors let T_d(n,j) be the number of j-cliques in the balanced complete d-partite graph. Since a_d is a positive integer, Maclaurin gives A>=binom(d,i+1)=T_d(d,i+1). Choose n=dq+s, q>=1, 0<=s<d, with
$$T_d(n,i+1)\le A<T_d(n+1,i+1).$$
Use a box of capacities b_1,...,b_d, d-s equal q, s equal q+1, and b_1=q. Let M=product b_j, B=M/q, H_j=e_j(1/b_1,...,1/b_d), and H'_j=e_j(1/b_2,...,1/b_d). The old full (i+1)-family has A_0=M H_{k-1} faces and shadow S_0=M H_k. Adding a new vertex in color 1 permits B H'_{k-1} new (i+1)-faces, each consisting of the new vertex and an i-face on the other colors. Set
$$L_0=A-A_0,\qquad \lambda=L_0/(B H'_{k-1})\in[0,1).$$
Let b^lambda be the interpolated capacity vector, with first entry q+lambda and the other entries unchanged. By multilinearity A=e_{i+1}(b^lambda). Set
$$R_b=e_i(b^\lambda)/e_{i+1}(b^\lambda)=e_k(1/b^\lambda)/e_{k-1}(1/b^\lambda).$$
Then the linearly interpolated shadow size is
$$A R_b=S_0+L_0 H'_k/H'_{k-1}.$$
Actual new shadow faces not in the old family retain the new vertex and are exactly the (i-1)-shadow of the chosen L_0 i-faces in the other box.

### 1.1. Multiple deleted coordinates

Consider an arbitrary r-dimensional integer box of capacities c_1,...,c_r, fastest coordinate first, all c_j>=q. Put P_j=product_{l<j} c_l and P_{r+1}=B. Let U_L be the first L full tuples, 0<=L<=B, and let p_T(L) be the number of projections after deleting coordinates T. Each projection is a mixed-radix initial segment of the reduced box: any smaller projected tuple can be completed using zeros in the deleted coordinates to a tuple no larger than a full tuple already projecting into the prefix.

For deletion of one coordinate of capacity c and faster-prefix product P, write L=a cP+v, 0<=v<cP. Its projection count is aP+min(P,v). Therefore
$$L\le c p_{\{j\}}(L)\le L+(c-1)P.$$
The upper bound follows by considering v<=P and v>=P; the lower also follows directly because a projected tuple has at most c preimages. For a general deletion set T, delete coordinates in increasing order. When deleting j, the faster-prefix product has been divided by the product of capacities already removed. Multiplying the single-step inequality by that product and inducting gives
$$L\le p_T(L)\prod_{j\in T}c_j
\le L+\sum_{j\in T}(c_j-1)P_j. \tag{1}$$
The [Lean arithmetic kernel](../sims/ColoredShadowAgent26.lean) checks the single-step bound and the exact composition inequality for arbitrary natural parameters, as well as a telescoping inequality and the binary/ternary pair bound from the earlier theorem. The identification of the projections with prefixes is the preceding combinatorial proof.

For the other box of r=d-1 colors, write gamma_j=1/c_j and H'_j=e_j(gamma). The number F_{r-t}(L) of (r-t)-faces arising as projections of the prefix is the sum of p_T(L) over |T|=t, since distinct color subsets give distinct faces. From (1),
$$
L H'_t\le F_{r-t}(L)\le
L H'_t+\sum_j(1-1/c_j)P_j e_{t-1}(\gamma_{\ne j}). \tag{2}
$$
Now choose L=ceil(L_0/H'_{k-1}), at most B. The family of projections omitting k-1 coordinates has at least L_0 members by (2). Take any L_0 of them. Their shadow is contained in the projections omitting k coordinates. Since
$$
\sum_j(1-1/c_j)P_j
=\sum_j(P_{j+1}-P_j)/c_j\le (B-1)/q,
$$
the total shadow S satisfies
$$S/A\le R_b+E,\qquad
E=\frac{H'_k+(B-1)H'_{k-1}/q}{A}
\le\frac{d-k}{kqM}+\frac1{q^2}. \tag{3}$$
The last inequality uses A>=M H'_{k-1} and the elementary weighted subset extension identity k e_k/e_{k-1}=expected sum of weights outside a product-weighted (k-1)-subset, bounded by (d-k)/q here.

If q>=2 then M>=q^d and d-k<=q^{d-1}; if q=1 and M>=d^2 then d-k<=M. In either case
$$kE\le (k+1)/q^2. \tag{4}$$

### 1.2. Small binary box, q=1 and M<d^2

Here B=M=2^s and r=d-1, with s weights 1/2 and r-s weights 1 in the other box. Construct the new i-faces differently, by their missing color set T of size k-1. Let C be a set of t capacity-one colors and include all faces whose missing set intersects C. Their number is
$$L_C=B[H'_{k-1}-e_{k-1}(\gamma_{\bar C})].$$
Their shadow is contained in the faces with missing k-set intersecting C, of number B[H'_k-e_k(gamma_{\bar C})]. Put p=e_{k-1}(gamma_{\bar C})/H'_{k-1} and p'=e_k(gamma_{\bar C})/H'_k.

Since C has weight 1 and every remaining weight is <=1, normalized elementary symmetric averages of the remaining weights are nonincreasing with rank (by the weighted extension identity). Expanding H'_{k-1} over choices from C and applying Vandermonde's identity shows
$$p\le \binom{r-t}{k-1}/\binom r{k-1}\le(1-t/r)^{k-1}.$$
If r-t<k-1 then p=0 directly. Otherwise use the extension identity on the remaining weights: the sum of weights outside any (k-1)-subset is at least r-t-k+1-s/2, while in the full box it is at most r-k+1. If the former lower bound is negative the ratio lower bound below is trivial by positivity. Thus
$$p-p'\le p(t+s/2)/(r-k+1)
\le \frac{r}{2k(r-k+1)}+\frac{s}{2(r-k+1)}.$$
Here x(1-x)^{k-1} is maximized at x=1/k, with value <=1/(2k) since (1+1/(k-1))^{k-1}>=2.

Choose C by successively adding capacity-one colors until L_C>=L_0. The overshoot as a fraction of B H'_{k-1} is <=H'_{k-2}/H'_{k-1}<=2(k-1)/(r-k+2), since each new color adds at most B H'_{k-2} faces and the minimum weight is 1/2. If all capacity-one colors are exhausted before reaching L_0, take the full other box instead; then the overshoot is at most (s/r)^{k-1}<=s/r. In either case choose exactly L_0 faces in the oversized family. The resulting shadow satisfies
$$
S/A\le R_b+(B H'_k/A)\epsilon,\quad
\epsilon=\frac{r}{2k(r-k+1)}+\frac{s}{2(r-k+1)}
+\frac{2(k-1)}{r-k+2}+\frac{s}{r}. \tag{5}
$$
Because A>=B H'_{k-1}, k B H'_k/A<=r-k+1=d-k. Also kR_b<=d-k+1 since all reciprocal interpolated capacities are <=1. Multiplying (5) by k and bounding the four summands gives
$$k S/A\le 5d/4+3s/2+2k<5d/4+6\log d+2k, \tag{6}$$
since k>=2 and M=2^s<d^2, so s<4 log d (log2>1/2). This second construction removes the otherwise costly integer rounding of a short full-tuple prefix.

## 2. Arithmetic saddlepoint and log-chord surplus

Let beta_j=1/alpha_j, N=product alpha_j. Then A=N e_{k-1}(beta), a_i=N e_k(beta), R=e_k(beta)/e_{k-1}(beta), h=1/R. For a product-weighted (k-1)-subset of beta, the outside-sum expectation is kR. With c_j the elementary symmetric coefficients omitting a fixed coordinate of weight beta, unnormalized Newton gives
$$(c_k+\beta c_{k-1})/(c_{k-1}+\beta c_{k-2})\le c_{k-1}/c_{k-2}.$$
Thus its probability of being outside is at least R/(R+beta). Summing proves the exact inequality
$$kR\ge\sum_j 1/(\alpha_j+h). \tag{7}$$

Set m=d-k+1, u=kR/m and Gamma=product(alpha_j+h). Newton/Maclaurin on the original roots and A=e_m(b^lambda) give
$$u\ge (A/\binom d m)^{-1/m}\ge1/(q+1),\qquad h\le k(q+1)/m.$$
Write E_j=e_j(beta)/binom(d,j). Newton gives E_k/E_{k-1}=u, and E_j<=E_{k-1}u^{j-k+1} for every j by log-concavity. Consequently
$$
\Gamma=N\sum_j\binom d j E_j h^j
\le \frac A{\binom d{k-1}}u^{-(k-1)}(1+k/m)^d. \tag{8}
$$
For Gamma_b=product(b_j^lambda+h), we have Gamma_b>=product b_j^lambda=A/e_{k-1}(1/b^lambda). Since all b^lambda>=q, (8) yields
$$\log(\Gamma/\Gamma_b)\le(k-1)\log(1+1/q)+d\log(1+k/m)
\le(k-1)/q+dk/m. \tag{9}$$

For any *real* Q>=1 put ell=log((Q+1)/Q), C=1/[Q(Q+1)ell], c=C/[3(Q+1)^2] and
$$D_Q(x)=1/x-1/Q+C\log(x/Q),\quad F(x)=D_Q(x)-c\log|(x-Q)(x-Q-1)|.$$
The [earlier top-rank proof](normalized-top-rank-agent26.md) of nonnegativity in fact gives the uniform strengthened estimate
$$F(x)>c/10\qquad(x>0,\ x\ne Q,Q+1). \tag{10}$$
Here are the additional constants and scope. None of the pointwise argument requires Q to be an integer. In the gap (Q,Q+1), the log-coordinate chord error is at most ell^2/(8Q), so F/c>=log4-(3/8)((Q+1)ell)^3>13/10-(3/8)(7/5)^3>1/10. On the left, x=Q-y, D>=C y^2/(2Q^2), so F/c>=3y^2/2-log(y(y+1)); for y>=1/2 this is >=y^2/2>=1/8 by log(y(y+1))<=y^2, while for y<1/2 the log is <-1/4. On the right x=Q+1+y, the integration bound in that proof gives F/c>=12[log(1+y/2)-y/(y+2)]-log(y(y+1))>1/10, certified by the unique positive critical point of 10y^3+3y^2-12y-4 bracketed in (11/10,10/9). Thus (10) holds uniformly for the shifted real Q used here.

Take Q=q+h. The two norms at q and q+1 are nonzero integers because P is irreducible of degree>=2; hence sum log|(alpha_j+h-Q)(alpha_j+h-Q-1)|>=0. We obtain
$$\sum_j D_Q(\alpha_j+h)>d c/10\ge d/[30(Q+1)^3]. \tag{11}$$
We can also retain only the surplus of the smallest root u_0<1. Set y=Q/(1+h)>1 for q>1. Since D decreases on (0,Q), C<=1/Q and Q c<=1/[3(Q+1)^2], this gives
$$Q\sum_j D_Q(\alpha_j+h)\ge Q F(u_0+h)
\ge y-1-\log y-\frac{2\log(q+1)}{3(Q+1)^2}. \tag{12}$$

All b_j^lambda+h lie in [Q,Q+1], where D_Q<=0. Comparing the log-chords and using (7), and 1/(b+h)>=1/b-h/b^2, gives
$kR\ge kR_b+\delta-C\log(\Gamma/\Gamma_b)-h d/q^2+(k-1)/(q+1). \tag{13}$
Indeed, the weighted outside-sum identity implies that the sum of all box reciprocal weights minus kR_b is the expected sum of the k-1 selected weights, at least (k-1)/(q+1). The difference of the D_Q sums is at least delta by (11) or (12), and the difference of the log products is exact.

## 3. Exclusion for d>=6000 k^(3/2)

Put t=sqrt(k)>7/5 and a=1001/1000. Since m>=d/2>=3000kt, we have d/m<=a and Q/q<=a (use h/q<=2k/m).

### 3.1. q>=2, or q=1 with M>=d^2

Use (3),(4) and suppose R<=R_b+E. By (13) this requires
$\delta\le kE+C\log(\Gamma/\Gamma_b)+h d/q^2-(k-1)/(q+1). \tag{14}$
The weighted outside-sum identity gives kR_b<=m/q, hence
$h\ge kq/[m+(k+1)/q].$
We now keep the shifted product in the denominator of (9): Gamma_b>=product(b^lambda)(1+h/(q+1))^d. Therefore, putting T=k/m,
$
\log(\Gamma/\Gamma_b)\le(k-1)/q+d[\log(1+T)-\log(1+h/(q+1))]
\le (k-1)/q+dT[1/(q+1)+(k+1)/(mq)].
$
For the second inequality, h/(q+1)>=T[q/(q+1)]/[1+(k+1)/(mq)], and log(1+T)-log(1+x)<=T-x for x<=T; if x>T the difference is negative. Since (k+1)/m<1/1000 and d/m<=a, the last expression is <(201/100)k/q. Multiplication by C<=1/q gives an upper bound (201/100)k/q^2, also valid when the log ratio is negative.

Using 1/(q+1)>=1/q-1/q^2 and h<=k(q+1)/m, the last two terms of (14) satisfy
$h d/q^2-(k-1)/(q+1)
\le [1+k(k-1)/m]/q+[(a+1)k-1]/q^2.$
Combine this with (4), the product bound and k(k-1)/m<=t/3000. The whole right side of (14) is at most
$(1+t/3000)/q+6k/q^2. \tag{15}$

If 1<=q<=6t, then h<=k(6t+1)/m<1, so (11) gives delta>d/[30(q+2)^3]. The bound (15) is <=2/q+7k/q^2. It suffices that
$ (q+2)^3(2q+7k)/q^2<200t^3.$
The left side equals 2q^2+(12+7k)q+24+42k+(16+84k)/q+56k/q^2, convex on [1,6t]. At q=1 it is 54+189t^2, whose ratio to t^3 is at most 54/(7/5)^3+189/(7/5)<200. At q=6t it is 42t^3+114t^2+86t+24+14/9+8/(3t), whose ratio to t^3 is at most 42+114/(7/5)+86/(7/5)^2+(24+14/9+8/(3*(7/5)))/(7/5)^3<200. This contradicts (14).

If q>=6t, then y=Q/(1+h)>=q/[1+k(q+1)/m], an increasing lower bound in q. At q=6t it is at least (11/2)t because (6t+1)/(3000t)<1/11. For t>=7/5, (5/2)t-1>=log((11/2)t): at 7/5 the left side is 5/2 and the right side is log(77/10)<5/2 (e^(5/2)>17/2); thereafter the derivative of their difference is positive. Thus y-1-log y>=3t. By (12), Q delta>=3t-1/10, since 2log(q+1)/[3(Q+1)^2]<=2/[3(Q+1)]<1/10. Multiplying (15) by Q gives at most a(1+t/3000+t)<3t-1/10 for t>=7/5. This again contradicts (14).

Thus R>R_b+E, and the constructed shadow has S<a_i.

### 3.2. q=1, M<d^2

Use the construction (6). The elementary pointwise inequality
$$z\ge 11/8+(3/4)\log z+(3/4)\log|z-1|\quad(z>0,\ z\ne1)$$
is proved in Agent48's [ordinary candidate, Section 3, equation (3.2)](full-conjecture-agent48.md). Apply it to z=(1+h)/(alpha+h). By (7), sum z<=k(R+1). Its two logarithmic products are (1+h)^d/Gamma and |P(1)|/Gamma, the latter with |P(1)|>=1. Therefore
$$k(R+1)\ge 11d/8-(3/2)\log\Gamma.$$
Also A/binom(d,k-1)<2M<2d^2, since the base and added boxes both have all reciprocal weights <=1. In (8) use u>=1/2 and d/m<=a to obtain log Gamma<2log d+k log2+a k<2log d+2k. Thus
$$kR>11d/8-3\log d-4k>5d/4+6\log d+2k.$$
The last inequality follows from d/8>9log d+6k: log d<=sqrt d (minimum of sqrt d-log d at d=4 is positive), sqrt d>120 from d>=6000 k^(3/2)>16800, and 6k<=d/1000 from d>=6000k. Consequently 9log d+6k<(9/120+1/1000)d<d/8. By (6), R>S/A, as required.

In all cases the constructed A distinct colored (i+1)-faces have at most a_i i-faces in their shadow. Additional disjoint i-faces can bring the count to a_i. FFK gives the claimed inequality. This proves the theorem without any finite coefficient search.

## 4. Reproducibility and next obligation

The [exact diagnostic](../sims/check_high_colored_agent26.py) checks (1) on every prefix, deletion set and box with 1..4 coordinates of capacities 1,2,3 (24,174 cases); tests the weighted missing-set estimates on binary capacity boxes r=2..9 (1,266 cases); and checks the rational numerical inequalities used above. These finite checks support, not replace, the all-parameter arguments.

The [Lean arithmetic kernel](../sims/ColoredShadowAgent26.lean) elaborates four declarations in Lean 4.36.0-rc2: the exact single-deletion inequality, multi-deletion composition, telescoping inequality, and small radix-pair maximum bound. Local kernel PASS, accepted standard axioms only (propext, Classical.choice, Quot.sound); the full combinatorial and real-analytic argument is not formalized.

Remaining normalized ranks 3<=i<=d-2 with d<6000(d-i)^(3/2) (in d>=8) are open. In particular k=2 is now excluded for d>=16971, and every fixed k is excluded above an explicit order-k^(3/2) bound. This is an author-level partial theorem; seek independent review, particularly the multi-deletion induction, weighted missing-set overshoot, and shifted log-norm comparison. No complete original is claimed.
