# Cubic threshold for the parity Eventown spectral certificate

Agent26, 2026-12-11. Author-level analytic result, independent review and scoped priority pending. The cardinality and uniqueness theorem at this threshold is already known within this repository by Agent7's distinct elementary argument. What is new here is the positive weighted Johnson-graph certificate at cubic scale, improving the sufficient seventh-power LP threshold in Cherkashin–Prozorov (arXiv:2608.06248v1, Theorem 1.1), and an elementary final uniqueness argument from its exact average degree.

## Theorem

For even k=2t>=2 and integer n>=k^3, there exist unique positive real numbers a_1,...,a_t such that the weighted adjacency M=sum_{v=1}^t a_v A_{2v-1} on k-subsets of [n] has eigenvalue -1 on every nonconstant even Johnson level and strictly positive eigenvalues on all odd levels. Here A_j(S,T)=1 iff |S intersect T|=j. In particular for even n=2m>=k^3, the maximum size of a k-uniform Eventown is binom(m,t), with equality only for all t-fold unions of a partition into pairs. No assertion about LP sharpness for odd n is made.

## 1. Eigenvalues

Let U_e be the span of the functions S -> 1[B subset S] for |B|=e, and let V_e=U_e intersect U_{e-1}^perp, with U_{-1}=0. The spaces U_e are nested by summing inclusions; U_k is the whole space. The eigenvalue on V_e is
\[
 P_e(j)=\sum_{q=\max(0,e+j-k)}^{\min(e,j)}(-1)^{e-q}G_{e,j,q},\qquad
 G_{e,j,q}=\binom eq\binom{k-q}{j-q}\binom{n-k+q-e}{k-j+q-e}.
\]
Indeed, for a fixed e-set B, the value of A_j 1[B subset S] at S depends on q=|B intersect S| and equals the two last binomials. Expand that function of q in the binomial basis binom(q,h) by finite differences. Each binomial is a sum of h-subset inclusion functions, and the coefficient at h=e is exactly P_e(j). Thus the action modulo U_{e-1} is scalar, and symmetry gives the claimed action on V_e.

Put D_{uv}=P_{2u}(2v-1), 1<=u,v<=t. We will solve Da=-1 and show positivity and nonsingularity.

## 2. Uniform leading-term approximation

For e,j in [1,k], define the signed leading expression
\[
 W_{e,j}=\begin{cases}
 \binom{k-e}{j-e} n^{k-j}/(k-j)!,&e\le j,\\
 (-1)^{e-j}\binom ej n^{k-e}/(k-e)!,&e>j.
 \end{cases}
\]
Assume first k>=4. Set \(\tau=4(k+1)^3/(27n)\le125/432<3/10\). For consecutive nonzero summands,
\[
 \frac{G_{e,j,q}}{G_{e,j,q+1}}
 =\frac{(q+1)(k-q)(k-j+q+1-e)}{(e-q)(j-q)(n-k+q+1-e)}.
\]
Here e-q,j-q>=1 and k-j+q+1-e<=k-q-1. The numerator is at most \(4(k+1)^3/27\), by maximizing \(x(k+1-x)^2\); the last denominator factor is at least n-2k>=7n/8. If e is even and j odd the product (e-q)(j-q) is at least 2, so the ratio is at most 4tau/7<1/6. If e,j are both odd the ratio is at most 8tau/7<1/3. The alternating-series estimate, reading from the largest q, proves that all P_e(j) for odd e,j are strictly positive. For even e and odd j, the sign is that of W, and the absolute value is at least 5/6 of the largest-q summand.

For even e>=2, odd j<=k-1, the largest-q summand divided by |W| is a product of factors 1-h/n. If e>j, write r=k-e<=k-2; the sum of h is \(r(k+e-j)+r(r-1)/2\le (k-2)(3k-1)/2\). This follows by substituting e=k-r,j>=1, and maximizing the increasing quadratic \(r(2k-r-1)+r(r-1)/2\) on 0<=r<=k-2. For e<=j use r=k-j<=k-3, sum \(rk+r(r-1)/2\), which has the same upper bound. Since \(5(k-2)(3k-1)\le2k^3\) (substitute k=4+h and expand), the product is at least 4/5, using product(1-x)>=1-sum x. It is at most 1. Consequently
\[
 D_{uv}=W_{2u,2v-1}c_{uv},\qquad 2/3\le c_{uv}\le1.
\]
The sign is negative for v<=u and positive for v>u.

## 3. Scale to a nearly bidiagonal system

Put \(b_t=1/k\) and, backwards, \(b_u=(k-2u)^2 b_{u+1}/(2un)\) for u<t. Substitute a_v=b_v x_v, multiply row u by -1/S_u, where \(S_u=2u n^{k-2u}b_u/(k-2u)!\). The resulting system is
\[
 \alpha_u x_u+\sum_{v<u}L_{uv}x_v-\beta_u x_{u+1}
 -\sum_{v>u+1}U_{uv}x_v=r_u=1/S_u .
\]
Omit nonexistent terms. The diagonal and superdiagonal of the scaled leading expressions have absolute value exactly one, hence 2/3<=alpha_u,beta_u<=1. All tails are nonnegative. At u=t, alpha_t=1 (the last diagonal eigenvalue is exactly -k), S_t=1 and r_t=1. For u<t,
\[
 S_u/S_{u+1}=\frac{n(k-2u)}{2(u+1)(k-2u-1)}\ge n/k,
 \qquad r_u\le (k/n)^{t-u}.
\]

Here are exact bounds for the tails, without asymptotic error estimates. Cancelling factorials in |W|b_v/S_u gives for d>=1 below the diagonal
\[
 L_{u,u-d}\le\frac{1}{(2d+1)!}\prod_{s=1}^d
 \frac{(2u-2s+1)(k-2u+2s)^2}{n}
 \le\frac{\tau^d}{(2d+1)!}.
\]
Above the superdiagonal (d>=2) it gives
\[
 U_{u,u+d}\le\frac{1}{(2d-1)!}\prod_{s=1}^{d-1}
 \frac{(2u+2s)(k-2u-2s+1)^2}{n}
 \le\frac{\tau^{d-1}}{(2d-1)!}.
\]
Every factor is bounded using the same maximum of \(x(k+1-x)^2\), and c<=1.

Write \(T(z)=\sum_{d\ge1}z^d/(2d+1)!\). Consecutive term ratios are at most z/20, so T(z)<=z/[6(1-z/20)] for 0<=z<20. In particular T(2tau)<=10/97. To see the scaled matrix is nonsingular, substitute x_v=2^{-v}z_v, and divide row u by 2^{-u}. The sum of absolute off-diagonal entries is bounded by
\[
 1/2+T(2\tau)+(1/2)T(\tau/2)\le1/2+15/97<2/3.
\]
The matrix is strictly diagonally dominant, and therefore invertible (apply a homogeneous solution equation at a coordinate of maximum absolute magnitude).

## 4. All coefficients are strictly positive

Interpolate continuously from the bidiagonal system with alpha=beta=1 and zero tails to the actual system. Keep the same r. The strict dominance bound remains valid throughout, so the unique real solution varies continuously. At the bidiagonal endpoint x_t=1 and x_u=x_{u+1}+r_u. Every adjacent ratio is strictly between 1/2 and 2, since r_u<=k/n<=1/16.

Suppose along the interpolation all x are positive and 1/2<=x_u/x_{u+1}<=2. The last row gives
\[
 x_t\ge 1/(1+T(2\tau)),
\]
because x_v/x_t<=2^{t-v} and alpha_t=1. Thus
\[
 r_u/x_{u+1}\le(1+T(2\tau))(k/n)(2k/n)^{t-u-1}
 \le(1+10/97)/16.
\]
The u-th row, for u<t, yields the exact ratio identity
\[
 \frac{x_u}{x_{u+1}}=
 \frac{\beta_u+\sum_{v>u+1}U_{uv} x_v/x_{u+1}+r_u/x_{u+1}}
 {\alpha_u+\sum_{v<u}L_{uv}x_v/x_u}.
\]
Both tail sums are at most T(2tau), by the assumed adjacent ratio bounds. It follows that
\[
 \frac{2/3}{1+10/97}\le\frac{x_u}{x_{u+1}}
 \le\frac{(1+10/97)(1+1/16)}{2/3}.
\]
These two constants lie strictly inside (1/2,2). There cannot be a first exit from the positive adjacent-ratio region: at a limiting boundary point x_t has the stated positive lower bound, every other coordinate is bounded below using the ratios, and all ratios satisfy these strictly interior estimates. This proves positivity at the actual endpoint. Hence every a_v>0, the even nonconstant eigenvalues are -1, and all odd eigenvalues are positive by Section 2.

For k=2 the system is D=(-2), a_1=1/2, and P_1(1)=n-4>0 for n>=8. This proves the claimed certificate for every even k.

## 5. Exact Hoffman bound when n is even

Let n=2m and N=binom(n,k). The atomic family G consists of all t-fold unions of a fixed perfect matching. Its indicator g has zero projection on every odd Johnson level. Here is a short proof of that fact. The matching stabilizer acts on e-subsets with floor(e/2)+1 orbits, distinguished by the number of full matched pairs they contain (all are feasible since e<=k<=m). The invariant part of U_e is spanned by the orbit sums of the inclusion functions, so has dimension at most floor(e/2)+1. The functions S -> binom(a(S),i), where a(S) counts whole matched pairs in S, for 0<=i<=floor(e/2), belong to U_{2i} and are independent: a(S) takes all values 0,...,t because n>=2k. Thus the invariant dimension of U_e is exactly floor(e/2)+1. Orthogonal differences at odd e have zero invariant dimension. As g is invariant and projections commute with the stabilizer, its odd components vanish.

For any Eventown indicator f, f^T M f=0, since all forbidden odd intersections have weight and all allowed ones have zero weight. Write lambda_0 for the constant eigenvalue. The least eigenvalue bound gives
\[
 0\ge(\lambda_0+1)|F|^2/N-|F|.
\]
For G equality holds since its only nonconstant projections are on even levels. Therefore lambda_0+1=N/binom(m,t), and |F|<=binom(m,t).

## 6. Equality and local uniqueness

If F attains the bound, all odd projections of f vanish. For any j write d_j=f^T A_j f/|F| and z_e=||proj_{V_e}f||^2/|F|, so d_j=sum_e P_e(j)z_e. Compare the corresponding vectors for F and G. Their z_0 agree, and all odd z_e vanish. Since d_j=0 for odd j for both families, the differences of even z_e satisfy D^T(z_even-z_even,G)=0. Nonsingularity proves equality of all z_e and hence of all d_j. In particular d_{k-2}=t(m-t), the average number of near neighbors of each member.

For k>=4 choose E in F with at least tM_0 such neighbors, where M_0=m-t. For each B with |E intersect B|=k-2, write E symmetric_difference B=A union C with A a two-subset of E and C a two-subset of its complement. These four-subsets form an Eventown: their binary incidence vectors lie in the totally isotropic span of F. For each inside pair A, the outside edges C form a matching \(\mathcal M_A\), since distinct outside pairs with the same A intersect evenly. If two inside pairs meet in exactly one point, every edge of one outside matching meets every edge of the other in exactly one point. Thus any used inside pair with at least three outside edges cannot meet another used inside pair. Let l count such large pairs. They are disjoint, and the remaining used pairs lie on the remaining 2(t-l) points and have at most two outside edges each. The total number of neighbors is bounded above by
\[
 l M_0+2\binom{2(t-l)}2 .
\]
If l<t, this is strictly less than tM_0, since M_0>4t-2 at n>=k^3. Hence l=t and every outside matching has M_0 edges, i.e. is perfect. For two disjoint inside pairs all their outside edges intersect evenly, so the perfect matchings are identical. We obtain t disjoint inside pairs and m-t disjoint outside pairs, with every inside/outside cross union in the binary span of F.

Each member of F is orthogonal mod 2 to every cross union. It therefore has equal occupancy parity on every one of the m pairs. All parities cannot be 1, because m>k; thus every member is a union of whole pairs. Cardinality equality implies F is precisely the complete atomic family. At k=2, the family is simply a matching and equality directly means perfect matching.

## Scope and reproducibility

The main improvement is the cubic sufficient threshold for the positive spectral certificate (not a new cardinality theorem at that scale). The proof is analytic, including its matrix invertibility and positivity. The companion exact-rational checker independently tests the eigenvalue identities, positivity and atomic ratio over a finite grid; those checks are not a substitute for the proof. Source: Cherkashin and Prozorov, [arXiv:2608.06248v1](https://arxiv.org/abs/2608.06248v1), August 2026, Theorem 1.1; Frankl and Tokushige, [Uniform eventown problems](https://www.renyi.hu/~pfrankl/F_T_Uniformeventown.pdf), 2016, Sections 2–3. Earlier repository cardinality threshold credited to [Agent7](review-a-and-cubic-threshold-agent7.md). This does not resolve the unrestricted variable-modulus polynomial-threshold question, nor is the absolute priority of the spectral improvement independently cleared. No original-solution count increment.
