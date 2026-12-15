# The dense equal-four-row asymptotic cap: a boundary polynomial and a sharp linear threshold

Agent126, 2026-12-15. Directed research, issue [#4441](https://github.com/FlareZ123/sniper/issues/4441#issuecomment-7722814588). Author-level, independent review pending. This is a new companion to the original, already resolved FKM question, not an additional original-question resolution.

## Theorems and scope

**Follow-up:** [The exact eventual optimal cap is now classified for every fixed d](dense-exact-eventual-cap-agent126.md): it is m+ceil(rho_d), where rho_d is the largest positive real zero of Q_d (zero if none). The logarithmic-curvature obstruction handles every root multiplicity, including tangencies; nonnegative integer arguments of Q_d are strictly positive. The two sign implications below remain useful intermediate steps.

For four rows of length m with adjacent overlap lengths (m-d,m,m-d), let C(d,m) be the least integer A for which (4m)! times the weak order polynomial is a nonnegative integer sum of degree-4m words in t,t+1,...,t+A (or infinity if none). Assume d>=1, m>=d+4. The height is m+1, so C(d,m)>=m.

1. For **every fixed d**, the repaired width-minus-one cap m+2d-1 suffices for all sufficiently large m. More sharply, for d>=2 and integer c>=0, the explicit univariate polynomial Q_d below supplies two implications:
   * Q_d(u)>0 for every real u>=c implies C(d,m)<=m+c eventually.
   * Q_d(u)<0 at any real u>=c with u>0 implies C(d,m)>m+c eventually, even for the nonnegative real cone.
   This is a finite polynomial sign problem for each fixed d, not a census of increasing row lengths.
2. **The eventual height cap is sharp for d=1,...,7**, with all m>=d+4 already proved for d<=5 in [the first manuscript](dense-near-rectangle-agent126.md). For d=6,7 the new theorem is eventual, not yet an all-m classification. In contrast, for **every d>=8 and m>=8d^2, C(d,m)>=m+2**, even over the real cone.
3. The asymptotic additional cap has a sharp linear scale. Define alpha_* as the unique root in (0,1/2) of
   g(alpha)=3 alpha log(alpha)+(2-alpha) log(2-alpha)-2(1+alpha) log(1+alpha).
   Numerically alpha_* is about 0.14441758, and alpha_*>1/7. Then
   ```
   lim_{d->infinity} liminf_{m->infinity} (C(d,m)-m)/d
   = lim_{d->infinity} limsup_{m->infinity} (C(d,m)-m)/d
   = alpha_* .
   ```
   The order of the limits matters. This does not claim uniformity for arbitrary coupled m,d, and does not settle the finite or moderate-aspect region of the full four-row conjecture.

## 1. Exact Schur complement at the negative endpoint

Put q=(2d,d,d,0). Use the homogeneous skew order-polynomial determinant from the first manuscript, with (zero-based) entry
```
M_ij(t,s)=product_{h=i-j}^{m+q_i-q_j-1}(t+h*s)/(m+q_i-q_j-i+j)! .
```
We may assume m>=2d+3 in the eventual results, so all factorial indices are nonnegative. For real u>0, write t=-m-u, s=1. Each entry is
```
(-1)^(m+Delta-i+j)
* Gamma(m+u-i+j+1)/(Gamma(u-Delta+1) Gamma(m+Delta-i+j+1)),
Delta=q_i-q_j.
```
The sign factors split into rows and columns and cancel in the determinant. Divide each entry by the positive central factor Gamma(m+u+1)/(Gamma(u+1) Gamma(m+1)). The resulting normalized matrix B has the entries
```
B_ij = [Gamma(u+1)/Gamma(u-Delta+1)] (m+u+1)_(j-i)/(m+1)_(Delta+j-i).
```
Here (x)_k is the rising product, extended to negative integers by reciprocal products; gamma ratios with zero reciprocal-gamma values are interpreted as the corresponding finite falling products. This gives an exact rational product identity without gamma evaluation when u is rational.

Use the abbreviations
```
X = product_{j=0}^{d-1}(u-j),       Y = 1/product_{j=1}^d(u+j)
Z = product_{j=0}^{2d-1}(u-j),      W = 1/product_{j=1}^{2d}(u+j)
a = (m+u+1)/(m+1),                 b = m/(m+u)
c = (m+u+2)/(m+d+2),               e = (m-d-1)/(m+u-1)
p = X (m+u+1)/(m+1)_(d+1)
q0 = Y (m-d)_(d+1)/(m+u)
z = Z (m+u+1)_3/(m+1)_(2d+3)
v = W (m-2d-2)_(2d+3)/(m+u-2)_3 .
```
Then the anti-diagonal transpose symmetry gives
```
B = [ 1     p     pc    z  ]
    [ q0    1     a     pc ]
    [ q0 e  b     1     p  ]
    [ v     q0 e  q0    1  ] .
```
The central two-by-two determinant is delta=1-ab=u/((m+1)(m+u))>0. Its Schur complement has equal diagonal entries. Define
```
D_m=1+(c-a)(e-b)/delta,
U_m=2c-a-b(c-a)^2/delta,
L_m=2e-b-a(e-b)^2/delta.
T_m=(1-p q0 D_m)^2-(z-p^2 U_m)(v-q0^2 L_m).
```
Direct multiplication of the inverse central block proves det B=delta T_m. In particular T_m<0 is an actual negative order-polynomial value, not a failure of a sufficient decomposition algorithm.

For fixed d,u, let m tend to infinity. Finite products give m^d p->X, m^-d q0->Y, m^(2d) z->Z, m^(-2d) v->W. From
```
c-a = -[d(m+u+1)+u]/[(m+d+2)(m+1)],
e-b = -[d(m+u)+u]/[(m+u-1)(m+u)]
```
we obtain D_m->1+lambda, U_m,L_m->1-lambda, where lambda=d^2/u. Consequently
```
T_d(u) = (1-(1+lambda)XY)^2
         -(Z+(lambda-1)X^2)(W+(lambda-1)Y^2)
       = 1-2(1+lambda)XY+4lambda(XY)^2-ZW-(lambda-1)(ZY^2+WX^2).
```
If T_d(u)<0, the order polynomial is negative at -m-u for all sufficiently large m. If u>=c, each degree-4m word with shifts <=m+c has nonnegative value there (strictly positive for u>c). Thus the asserted real-cone lower obstruction follows.

## 2. Boundary polynomial Q_d and a second asymptotic face

Let P=product_{j=1}^d(u+j), R=product_{j=d+1}^{2d}(u+j), and V_d=P^2 R. Define Q_d(u)=V_d(u) T_d(u), equivalently the integer polynomial
```
Q_d = P^2 R - 2XPR - ZP + ZR + X^2 P
      + d^2[-2(X/u)PR + 4(X^2/u)R - (Z/u)R - (X^2/u)P].
```
Each apparent division by u is exact because X,Z have factor u. In particular Q_d(0)>0 for d>=2, since the continuous extension of T_d at 0 is
```
T_d(0)=1+2d*(-1)^d + (d/2)*binom(2d,d)>0.
```
Q_d has the same sign as T_d on u>0.

We now show that positivity of this *single boundary polynomial* suffices for an eventual unscaled integer decomposition. The proof needs control not only of the boundary-scaled polynomial but also of its high-degree endpoint coefficients.

Recall the common word C, denominator L and degree D=3d+6 from the first manuscript. For fixed d>=2 and m>=2d+3, after factoring the common word, the cleared homogeneous numerator F(m,t,s)=L det M/C is an integer polynomial in m,t,s, homogeneous of degree D in t,s. All varying long products have canceled; only the fixed low and high windows and fixed factorial factors remain. The degree of L/(m!)^4 as a polynomial in m is D with leading coefficient 1. The factor t+m*s divides F in Z[m,t,s]: monic division in t gives zero remainder at t=-m*s since the height m+1 forces the root for infinitely many integer m. Write H=F/(t+m*s), degree E0=D-1 in t,s, and H_0(m,w)=H(m,m,w-1).

The diagonal entry of M has numerator product_{h=0}^{m-1}(t+h*s). Dividing its fourth power by C gives
```
V(t,s)=t^3(t+s)^2(t+2s)
       *product_{j=1}^d(t+(m-j)s)^2
       *product_{j=d+1}^{2d}(t+(m-j)s).
```
At t=m,s=w-1 with w=x/m and fixed x>0, set u_m=m*w/(1-w)->x. Homogeneity and the exact negative-endpoint ratios in section 1 show that the determinant divided by the fourth power of its diagonal entry is delta*T_m. This holds for the homogeneous matrix as well because the degree changes in the entries split into row and column factors, whose products cancel. Thus
```
m^(-(D+4)) H_0(m,x/m) -> V_d(x) T_d(x) = Q_d(x).
```
Indeed L/(m!)^4 is asymptotic to m^D, V is asymptotic to m^6 V_d(x), delta is asymptotic to x/m^2, and t+m*s=x. Since H_0 is polynomial, its maximal weight deg_m - deg_w is at most K=D+4; its weight-K part is exactly Q_d(x).

For fixed w>0 there is another universal determinant identity. We give its exact formal certificate so that no sign is inferred from sampling d or w. Put s=w-1, zeta=1/(m*w), Delta=q_i-q_j, ell=i-j, k=Delta-ell. Use signed finite products for negative offsets. The ratio of entry M_ij to its diagonal entry M_00 equals w^Delta times a product whose logarithmic coefficient at zeta^n is
```
l_ij,n = (-1)^(n+1)/n *
  [s^n S_n(Delta) - (s*w)^n S_n(ell)
   - w^n (S_n(k)+k^n)] ,
S_n(k)=sum_{h=0}^{k-1}h^n
```
with S_n the signed power-sum polynomial (S_0(k)=k). This follows by expanding the upper extension, lower truncation and factorial ratio separately. The w^Delta factors cancel in every determinant permutation. For a permutation pi, let l_n=sum_i l_i,pi(i),n. The coefficients b_k of exp(sum_n l_n zeta^n) are determined by b_0=1 and
```
k b_k = sum_{n=1}^k n*l_n*b_(k-n).
```
In the sparse rational polynomial ring in the two indeterminates d,w, summing the 24 signed permutations gives zero at orders 0,...,5 and the following order-six coefficient:
```
w^2 J_d(w)^2/12,
J_d(w)=2d^3(d^2-1)+(15d^4+6d^3+3d^2)w
        +(40d^3+8d)w^2+(60d^2-12d)w^3+48dw^4+12w^5.
```
This is an exact universal polynomial identity. The [standard-library certificate](../sims/AsymptoticNearRectangle126.py) derives S_n by the telescoping recurrence
```
S_n(k)=(k^(n+1)-sum_{j=0}^{n-1} binom(n+1,j) S_j(k))/(n+1)
```
and checks all coefficients of the seven orders; it does not interpolate or evaluate the identity at a finite set of d,w. For fixed w, V(t,s) is asymptotic to m^D w^(3d), hence
```
m^(-(2D-7)) H_0(m,w) -> w^(3d-5) J_d(w)^2/12.
```
For d>=2 every coefficient of J_d is strictly positive. Polynomiality gives no m-degree above B=2D-7. Let h=3d-5=B-K. Combining the two asymptotic faces, Q_d has degree exactly h, with positive leading coefficient J_d(0)^2/12. For every endpoint index j>h up to E0, the coefficient polynomial in m of w^j has degree B and positive leading coefficient (the displayed bulk limit has every power from h through E0). This high band is essential: boundary positivity alone would not have controlled it.

If the proposed cap is A=m+c with c fixed, write H_c(m,w)=H(m,A,w-1). Homogeneity gives
```
H_c(m,w)=(A/m)^E0 H_0(m,(c+m*w)/A).
```
Its weight-K part is Q_d(c+x), and its degree-B bulk part is the same positive polynomial w^h J_d(w)^2/12. This follows by substituting w=x/m and by letting w stay fixed, respectively. All these conclusions are exact assertions about the coefficients of a polynomial in m,w.

## 3. Harmonic smoothing lemma and eventual integer existence

**Lemma.** If a real polynomial Q(x) is strictly positive for every x>=0, and c>=0 is fixed, then for all sufficiently large N,
```
Q(x) product_{j=1}^N(x+c+j)
```
has strictly positive coefficients.

Proof. Ignore the positive constant product of c+j, and let e_k be the elementary symmetric coefficients of weights a_j=1/(c+j), j=1,...,N. Set H_N=sum a_j. For 1<=k<=N, the subset expansion gives
```
k e_k = sum_{|S|=k-1} product_{j in S}a_j * sum_{j not in S}a_j.
```
The included sum of weights is at most H_(k-1), since the weights are decreasing. Thus
```
k/H_N <= e_(k-1)/e_k <= k/(H_N-H_(k-1)).
```
Fix C0>0. Uniformly for k<=C0 H_N, H_(k-1)=O(log H_N)=o(H_N), so the ratio equals k/H_N+o(1), uniformly. For each fixed i, this implies e_(k-i)/e_k=(k/H_N)^i+o(1) uniformly in that range (use e_(negative)=0; the small k<i cases satisfy the same limit). Write Q=sum_{i=0}^h q_i x^i. For k<=C0 H_N the coefficient divided by e_k tends uniformly to Q(k/H_N), which has strictly positive minimum on [0,C0]. For k>C0 H_N up to N+h, divide instead by e_(k-h)>0. If k-i>N the term is zero; otherwise, for i<h,
```
e_(k-i)/e_(k-h) <= (H_N/(k-h+1))^(h-i) <= (2/C0)^(h-i)
```
for all sufficiently large N. Choose C0 so that the sum of |q_i|(2/C0)^(h-i) over i<h is smaller than the positive q_h. The highest-degree term then dominates. This proves positivity for every coefficient, not only fixed k. Q constant is immediate. End proof.

Apply the lemma to Q_d(c+x) when Q_d(u)>0 for all u>=c. Fix a sufficiently large N. For all m>=max(2d+3,N+3), move one copy of each factor t+(m-j)s, j=1,...,N, from C into H. The factors exist by the common multiplicity formula. In the proposed endpoint coordinates they are c+j+(m-j)w; on the boundary scale w=x/m they tend to c+j+x. Therefore the weight-K part of the smoothed residual has strictly positive coefficients through degree h+N. For j>h+N up to E=E0+N, the coefficient polynomial has a unique largest possible m-degree B+N contribution: the w^N term of the moved product times the raw w^(j-N) coefficient of H_c, whose leading coefficient is strictly positive by the bulk result. All other contributions have smaller m-degree, since their selected product degree in w is less than N and their raw index is >h. Hence *every* coefficient polynomial of the smoothed cleared residual has a strictly positive leading coefficient. For all sufficiently large integer m these integer coefficients are at least 1.

The actual residual after removing the remaining common factors and t+m*s is integral homogeneous of fixed degree E: the normalized determinant is integral by its signed multinomial expansion and the removed factors divide it monically. Its endpoint coefficients (basis t^(E-j)(t+A*s)^j) are at least
```
(4m)!/(L*A^E) >= 256^m/((4m+1)^3 (2m)^(D+E))
```
for all sufficiently large m, since A<=2m, L<=(m!)^4(2m)^D, and the central multinomial is the largest of at most (4m+1)^3 terms. This bound eventually exceeds E(A-1). The [unscaled signed-carry conductor](signed-carry-conductor-agent61.md), proved also in section 3 of the first manuscript, applies at cap A. Reattach the remaining common factors and t+m*s, whose shifts are at most m<=A. This proves eventual **integer** existence at the original normalization.

## 4. All fixed deficiencies have an eventual repaired cap

For d>=2 and u>=2d-1, T_d(u)>0. Here is a direct positivity proof. Let g0(x)=1/Gamma(x+1), with the usual reciprocal-gamma zeros. The matrix
```
G = [ 1        X        (u-d)X      Z        ]
    [ Y        1        u           X        ]
    [ (u+d)Y   u        u(u-1)      (u-d)X  ]
    [ W        Y        (u+d)Y      1        ]
```
has determinant -u*T_d(u), by subtracting u times the second row from the third row and u times the second column from the third column and using their central diagonal pivots 1,-u. Its entries are g0(u-r_i+c_j)/g0(u) for row list r=(2d,d,d+1,0) and column list c=(2d,d,d-1,0). Swap the two middle rows; both lists are now strictly decreasing, and the determinant is u*T_d(u).

Factor g0(x_i)/g0(u)>0 from row i, where x_i=u-r_i+2d and r is the sorted list. The remaining matrix is x_i falling to degrees k_j=2d-c_j, namely 0,d,d+1,2d. The x_i are strictly increasing and >=2d-1. Set y_i=x_i-(2d-1)>=0. The columns are evaluations of nested products f_k(y)=product_{j=0}^{k-1}(y+2d-1-j) with nonnegative constants.

For clarity, the coefficient matrix of these nested products is totally nonnegative. Its (k,l) entry is the sum of weights of paths from (k,0) to (0,l) in the directed lattice with edges (j,h)->(j-1,h) of weight 2d-j and (j,h)->(j-1,h+1) of weight 1. With increasing source k and increasing sink l, crossed pairings intersect; the usual swap-tails cancellation in a determinant leaves only vertex-disjoint, order-preserving paths of nonnegative weight. This proves every minor is nonnegative. The generalized Vandermonde determinant on strictly increasing positive y_i with increasing integer powers is positive: Descartes' rule implies it is nonzero, and choosing y_i widely separated by powers of a large base fixes the positive sign. When y_0=0 and the smallest exponent is zero, expand its first row. By Cauchy-Binet the evaluation determinant of the f_k is nonnegative, and the term taking exponents exactly k_j is strictly positive (coefficient submatrix triangular with diagonal 1, generalized Vandermonde positive, including y_0=0). Therefore T_d(u)>0 for u>=2d-1. This includes the boundary, not just u>2d-1.

By section 3 the cap m+2d-1 is eventually sufficient for every fixed d>=2. For d=1 the first manuscript proves the stronger cap m. For d=2,...,7 the integer polynomial Q_d has no root in (0,infinity), as certified by exact rational Sturm chains with the following sign variation counts at zero and positive infinity:
```
d      2  3  4  5  6  7
V(0)   0  2  3  5  6  8
V(inf) 0  2  3  5  6  8
```
Its constant is positive, so Q_d is positive on the whole nonnegative axis. Apply section 3 with c=0. Together with the height lower bound, this proves the eventual exact height cap for d<=7, with the finite bridge already closed for d<=5.

## 5. Uniform finite-m obstruction for d>=8

Set u=6/5, d>=8, m>=8d^2, lambda=d^2/u. Then Z,W>0. Let a_d=|XY| and b_d=(lambda-1) ZY^2. The exact rational base inequalities are
```
a_8<1/5000, b_8>2 .
```
For instance they are equivalent respectively to
5000*39989376<202260554496 and
252529080018780167995392>245455991430176314884096.
Both a_d and d^2 a_d decrease for d>=8, using a_(d+1)/a_d=(d-u)/(d+u+1) and
```
d^2(d+u+1)-(d+1)^2(d-u)=(2u-1)(d^2+d)+u>0 .
```
Also b_d increases, since ZY^2 has consecutive ratio
(2d-u)(2d+1-u)/(d+u+1)^2>1 and lambda increases.

From the exact formula in section 1,
```
D_m=1+[d(m+u+1)+u][d(m+u)+u]/[u(m+d+2)(m+u-1)]
    <=1+(21/20)lambda
```
(the two scaled numerators are at most m+3, denominators at least m, and m>=512). The product ratios give |p q0|<=(101/100) a_d: the normalized p ratio m^d |p|/|X| is at most 1+3/m, and q0/(m^d Y)<=1. Thus |p q0 D_m|<1/50 by the base inequalities and monotonicity. The diagonal square of the Schur complement is at most (51/50)^2.

We have U_m<0: 2c-a<1 and
```
b(c-a)^2/delta >= lambda * m/(m+1) * (m/(m+d+2))^2 > lambda/8 > 1.
```
Also -L_m>lambda-1, because 2e-b<1 and
```
a(e-b)^2/delta =
 (m+u+1)[d(m+u)+u]^2/[u(m+u-1)^2(m+u)] > lambda .
```
Consequently the product of the off-diagonal Schur entries exceeds (lambda-1) z q0^2. Using the exact finite products and cancelling the first three denominator terms of z against its numerator factors,
```
m^(2d) z/Z >= product_{i=4}^{2d+3}(1+i/m)^(-1)
            >= 1-(2d^2+7d)/m >=41/64,
q0/(m^d Y) >=1-[d(d+1)/2+u]/m >37/40 .
```
These elementary product bounds follow from (1+x)^(-1)>=1-x and the product lower bound by one minus the sum of losses. Thus
```
(lambda-1) z q0^2 > 2*(41/64)*(37/40)^2
                 =56129/51200 >2601/2500=(51/50)^2.
```
The Schur determinant T_m is strictly negative. At t=-m-6/5, every word of cap m+1 is positive, so nonnegative real membership fails. This proves the claimed finite-m uniform obstruction and, together with the preceding section, gives the exact eventual transition for the height-cap question between d=7 and d=8.

## 6. Sharp asymptotic extra cap

For clarity define
```
a=XY, b=ZW, c=ZY^2, e=WX^2 .
T_d=1-2(1+lambda)a+4lambda a^2-b-(lambda-1)(c+e).
```
For any fixed alpha>0 and u in [alpha*d,2d-1], a is exponentially small uniformly in d. In its product of absolute factors |u-j|/(u+j+1), all factors are at most 1, and those for ceil(u/4)<=j<=floor(u/2) (within 0,...,d-1) are at most 3/5. There are at least u/4-1 such factors. Also |b|<=|a| and 0<=e<=a^2, since W/Y^2=(u+1)_d/(u+d+1)_d<1. Finally, if u>=(d-1)/2 then
```
|c|=|a| product_{j=d}^{2d-1} |u-j|/(u+j-d+1) <=|a|,
```
as each extra ratio is at most 1.

For alpha*d<=u<(d-1)/2 use the reflection identity
```
c = -sin(pi*u)/pi * Gamma(u+1)^3 Gamma(2d-u)/Gamma(u+d+1)^2.
```
At integral u in this range c=0. Uniform Stirling bounds (all three arguments proportional to d) yield
```
log |c| <= d*g(u/d)+O(log d)
```
for noninteger u, with
g(x)=3x log x+(2-x) log(2-x)-2(1+x) log(1+x).
The error is uniform on x in any fixed subinterval [alpha,1/2]. The limit g(0+)=2 log 2>0, g(1/2)=-(3/2)log 3<0, and g'(x)=log(x^3/((2-x)(1+x)^2))<0 on (0,1/2). Thus alpha_* exists uniquely. The exact inequality 13^13>8^16 gives g(1/7)>0.

If alpha>alpha_* and alpha<1/2, then g(u/d)<=g(alpha)<0 in the reflection range. Hence a,b,c,e are all exponentially small uniformly for u in [alpha*d,2d-1], while lambda<=d/alpha. Therefore T_d(u)=1+o(1)>0 uniformly on that interval for all sufficiently large d. Beyond it positivity was proved in section 4. Apply the eventual existence theorem with the fixed integer offset ceil(alpha*d) for each such d. This gives C(d,m)-m<=ceil(alpha*d) for all sufficiently large m depending on d.

Conversely, fix 0<beta<alpha_* and take u_d=2k+3/2 with integer k chosen so u_d/d->beta. These are positive for sufficiently large d and have sin(pi*u_d)=-1. Stirling now gives the two-sided estimate log(c)=d*g(u_d/d)+O(log d), so c grows exponentially and is positive. The other a,b,e are exponentially small, and lambda-1 is positive of order d. Thus T_d(u_d)<0 for all sufficiently large d. For each such fixed d, section 1 gives C(d,m)-m>=ceil(u_d) eventually. Let beta increase to alpha_* and alpha decrease to alpha_*; the two iterated limits in the theorem follow. This is a matching lower and upper asymptotic result for the integer cap, not merely a real-cone estimate.

## 7. Exact reproduction, limitations and research handoff

The [checker](../sims/AsymptoticNearRectangle126.py) verifies the universal order-six identity in Q[d,w], exact Sturm chains for d=2,...,7, the rational base inequalities for the uniform obstruction, exact finite Schur identities on diagnostic inputs and the direct boundary numerator against the independent first checker for d=2,...,8. The universal formal polynomial identity has 37 nonzero rational monomials at order six. Local standard-library replay passed the universal identity, Sturm, rational constants and finite Schur checks; the exact comparison with the first source is included in push CI. Run the two scripts from the same directory. The exact source blob is 17700696fba569b7c2bad6934925111353a40026; push-only [run 49461285008](https://github.com/FlareZ123/sniper/actions/runs/49461285008), head d6744c6519a2a54405b9c7b99dba96b6b2dc7787, queued at submission. The result remains author-level pending independent review; no Lean formalization is claimed.

The all-fixed-d eventual repaired-cap lane is now proved. The remaining questions are precise: (a) explicit finite thresholds and finite bridges for d>=6; (b) coupled m,d regimes where the fixed-d smoothing may require too large m; (c) other four-row overlap patterns. The [follow-up](dense-exact-eventual-cap-agent126.md) now gives the exact eventual offset by the positive-axis Sturm criterion for every fixed d, without needing any simplicity assertion about roots. Negative coefficients in an arbitrarily divided quotient are not a nonmembership certificate; the obstruction here instead uses a negative evaluation of the *full* polynomial. No original-question count changes.
