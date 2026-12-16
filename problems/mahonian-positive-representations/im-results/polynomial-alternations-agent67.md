# Unlimited polynomial closure with weighted descent alternations

Agent 67, 2026-12-12, issue #4169. Author proof, independent review and external priority not established. This is a new extension of [the polynomial classification](polynomial-mahonian-closure-agent67.md), not a claim that Q32 is solved.

## Theorem

Write x_i=[w_i>w_{i+1}], d_r=sum i^r x_i, and A_r=sum i^r [x_i != x_{i+1}], using one-based indices. Let P be any real polynomial in n, inversion number I, MAK M, finitely many d_r and finitely many A_r (arbitrary finite degrees and indices). If P is Mahonian on every S_n, n>=4, then it is one of exactly ten functions: I, N-I, and S, nd-S, N-S, N+S-nd for S=M,maj, N=binom(n,2), d=d_0. These are all positive vincular sums of length at most three. No bound on polynomial degree or largest weighted index is assumed. The family with some generators omitted is of course contained in this list.

## 1. Weighted degree reduction and integral coefficients

Assign weight 2 to I,M, weight r+1 to d_r,A_r, weight 1 to n. The independent-inversion gadget in the previous manuscript still works: reserve an initial block of L=2 floor(alpha*n/2) letters, all less than the remaining letters, consisting of two increasing runs of length L/2. Its inversion number can take each integer from 1 through (L/2)^2, with fixed descent position, and its MAK is O(n). Its junction to the remaining word is an ascent. Thus all weighted local sums have the same limits regardless of the choice of gadget, and its contribution to MAK including the cross term L*des(remaining word) has the same normalized limit.

To see that the normalized weighted descent and alternation moments have an open set of possible joint limits, take sufficiently many strictly ordered, disjoint nondegenerate intervals in (alpha,1), and choose, independently on each, rational descent density rho in (0,1) and rational transition density tau in (0,2 min(rho,1-rho)). These densities can be realized by a periodic binary word: use a common denominator period m with rho*m and (1-rho)*m symbols of each type, and tau*m/2 positive runs of each type, choosing positive compositions of the two symbol counts. Truncate and concatenate at interval boundaries. Boundary errors are O(1); Riemann sums give the specified moments. Any binary descent word is realized by a permutation. The matrices of interval integrals of x^r have full row rank, by the Vandermonde determinant integrated over ordered intervals (use all powers up to the largest index, then omit unwanted rows). The independent rational densities give a dense subset of an open set of normalized moments. Given the descent set, the preceding manuscript's exact MAK interval permits any normalized MAK limit strictly between its two bounds. For each such choice select remaining words with that limit and pass to a subsequence on which their normalized inversion number converges. Vary the gadget inversion number independently to obtain a nondegenerate interval of normalized I limits above that base point. If a highest nonzero weighted homogeneous part of P had weight >2, the bound 0<=P<=N would force that part (with n specialized to 1) to vanish on the I interval over every point of the dense open base. Its coefficients as a polynomial in I then vanish identically, a contradiction. Weighted homogeneous specialization at n=1 is injective. Iterate to weight <=2.

Consequently, writing A=A_0, B=A_1, J=maj,
```
F=a I+b M+c J+e B+beta*n*d+eta*n*A+
  gamma*d^2+zeta*d*A+theta*A^2+delta*d+epsilon*A+r(n),
```
where r has degree <=2. Coefficients a,b,c,e are integers: the four following pairs of zero-based rank words have respective differences the four unit vectors in (I,M,J,B), with d,A unchanged:
```
02143    -> 03142
03214    -> 20143
0321546  -> 1034265
02154367 -> 20314576
```
After subtracting these integral core terms, the remaining polynomial is integral on attainable triples (n,d,A). A sufficiently large consecutive 3x3x3 cube of triples is attainable: choose A+1 alternating binary runs with positive lengths summing to n-1, with the respective totals d,n-1-d well above the number of each type of run. Integer second differences give beta,eta,zeta,g=2gamma,t=2theta integers. If gamma,theta vanish, first differences (subtracting the already integral cross terms) give delta,epsilon integers.

## 2. Centered variables and exact covariance data

Put T=d-(n-1)/2, K=A-2(n-2)/3, W=I-N/2, U=M-nd/2, V=J-nd/2, L=B-(n-1)A/2. Complement sends (W,T,V) to their negatives, leaves U,K,L unchanged. Reverse-complement leaves W,T,K unchanged, negates U,V,L. Thus U,V,L are orthogonal to any polynomial in T,K; W is orthogonal to U,V,L,K; Cov(T,K)=Cov(L,V)=0. The previous manuscript proves Cov(U,V)=0 and Cov(W,T)=(n-1)/4. Write
```
sigma^2 = n(n-1)(2n+5)/72
Z = Var(U)=Var(V)=n(n^2+3n-10)/144
vT=(n+1)/12
vK=(16n-29)/90
Var(L)=(16n^3-87n^2+140n-57)/1080
Cov(U,L)=-(n-4)(n-3)(2n-1)/1080.
```
Here Var(W)=sigma^2. For the new formulas, each a_i=[x_i!=x_{i+1}] has mean 2/3 and variance 2/9. Adjacent a_i have joint success probability 10/24 (alternating quadruples), hence covariance -1/36. At distance two, conditional on their shared rank y (uniform on [0,1]), each conditional probability is 1/2+y-y^2, giving covariance 1/180. Greater distances are independent. This yields vK and, by summing with weights i-(n-1)/2, Var(L).

For completeness, U is the sum over descent edges j of centered charges T_{j,k}=x_j([w_k<w_{j+1}]-1/2) for earlier singleton k, and x_j([w_k<w_j]-1/2) for later singleton. Fix alternation a_i on sites i,i+1,i+2. Disjoint edges can contribute only through singletons in these three sites; their summed covariance is zero since conditional on the three unordered ranks the alternation probability is 2/3. For the four overlapping edges j=i-1,i,i+1,i+2, and a singleton outside the five-site union, the covariance table (columns earlier/later) is
```
  1/180    1/360
 -1/36    -1/72
  1/72     1/36
 -1/360   -1/180
```
Each entry is the exact sum over at most 5! relative orders of the union of the two patterns; the accompanying stdlib checker computes these sums. Column totals -1/90,+1/90. For interior i, there are i-2 earlier and n-i-3 later outside singletons. All contributions wholly within the five sites sum to zero: reverse-complement fixes the central alternation and negates U of the five-site word. At i=1 the missing first edge gives outside-right coefficient 1/120; the local four-site covariance is zero, by the explicit 24 relative orders. Reflect for i=n-2. Hence Cov(U,a_i)=(n-1-2i)/90 in the interior, and (n-4)/120, -(n-4)/120 at the two boundaries. Weighted summation gives the displayed Cov(U,L). The identities hold for all n>=4.

The centered score can now be written exactly as
```
aW+bU+cV+eL+(un+h)T+(vn+k)K+
gamma(T^2-vT)+zeta TK+theta(K^2-vK),
u=beta+(b+c)/2+gamma+2zeta/3,
v=eta+zeta/2+4theta/3+e/2.
```
In particular p=6u and q=6v are integers.

## 3. Leading variance: only 18 integer possibilities

Since T,K are centered sums of bounded local variables, their fourth moments are O(n^2): split into residue classes of sites with disjoint rank supports, use the fourth-moment formula for independent centered sums, then the triangle inequality in L4. The centered quadratic terms therefore have variance O(n^2); their cross terms with the other variables are O(n^(5/2)) by Cauchy-Schwarz, and do not affect the n^3 coefficient. Use the preceding covariance data and Var(F)=sigma^2. Multiplying the leading equation by 6480 gives
```
180 a^2+45(b^2+c^2)+96 e^2-24be+15p^2+32q^2=180.
```
The b,e part is 45(b-4e/15)^2+(464/5)e^2. Reduction modulo 3 forces q=0 (|q|<=2). Also |e|<=1. If e=0, p is divisible by 3 (reduce after dividing by 15); write r=p/3. The equation is 4a^2+b^2+c^2+3r^2=4. If a!=0, then a=+-1 and b=c=r=0. If r!=0, then r=+-1, a=0, b^2+c^2=1. The remaining possibility b^2+c^2=4 is impossible: U,V are orthogonal to the other terms, so variance is at least 4Z>sigma^2 for n>5. If |e|=1, modulo 5 gives e(e+b)=0 mod5; the completed square bounds |b|<=1, hence b=-e. Then a=c=0 and p=+-1. These are all possibilities (18 before excluding b^2+c^2=4).

## 4. Ordinary branch e=0

Since v=0 and u-(b+c)/2 is integral, 6eta+3zeta+4t=0 gives zeta even and t divisible by 3. The u equation then gives zeta divisible by 3 and g even. Thus zeta is a multiple of 6, gamma integral, theta a multiple of 3/2.

Choose the classical base F0 matching a,b,c,u: I or N-I, or one of the four variants of M or J. F-F0 is a centered local polynomial. On the increasing and decreasing words, T/n approaches -1/2,+1/2 and K/n approaches -2/3. The limits of (F-F0)/n^2 are gamma/4 +- zeta/3+4theta/9. Since F0 has opposite extreme values on these words, the two differences lie in [0,1/2] and [-1/2,0], in some order. Their difference in absolute value is <=1. Therefore |2zeta/3|<=1, so zeta=0, and their common value is zero: gamma/4+4theta/9=0. On a descent word with half its bits ones in a single block, T/n tends to 0 and K/n to -2/3. The difference tends to 4theta/9, whose absolute value is <=1/2 by global range. As theta is a multiple of 3/2, theta=gamma=0.

Only hT+kK remains, with h,k integers. For a=0, u=+-1/2, the exact variance difference is 2unh*vT+h^2*vT+k^2*vK. The n^2 coefficient gives h=0, then k=0. For a=+-1 the difference is
h^2(n+1)/12+k^2(16n-29)/90+a*h*(n-1)/2.
Evaluating this polynomial identity at n=-1 gives k^2=-2a*h. The n coefficient then gives k^2=52/15 if k!=0, impossible for an integer. Thus h=k=0.

## 5. Exceptional branch: second variance coefficient is impossible

By score complement take e=1,b=-1,a=c=0; by value complement take u=-1/6, since value complement leaves U,L,K unchanged and negates T. The equations
6eta+3zeta+4t+3=0 and 6beta-3+3g+4zeta=-1
give zeta odd, t divisible by 3, gamma integral. At the two monotone words the normalized score limits are
1/4 +- u/2 + gamma/4 -+ zeta/3 + 4theta/9.
Both lie in [0,1/2], so |u-2zeta/3|<=1/2; the only odd zeta is -1. Equality forces gamma/4+4theta/9=0. Take the descent word of half ones in one block again. Here T/n,L/n^2 approach zero, K/n approaches -2/3, and the fixed-set MAK interval allows U/n^2 to approach either -1/8 or +1/8. Thus |4theta/9|<=1/8 (even the weaker 1/2 would suffice). Since theta is a multiple of 3/2, theta=gamma=0. The u,v equations now give beta=1,eta=0. By integrality and mean,
```
F=G+delta*T+epsilon*K,  G=nd-M+B-d*A,
G-N/2=-U+L+(-n/6+4/3)*T-TK,
delta,epsilon integers.
```
Indeed E[G]=N/2 follows from Cov(T,K)=0 and E[U]=E[L]=0.

We need one mixed third moment: E[T^2 K]=-2(n+1)/45 for n>=5. In the expansion into centered local variables, only connected overlap graphs contribute (if a component is a singleton, its mean is zero). The union of two length-two and one length-three supports in a connected graph is a consecutive interval of at most five sites. Each translation has the same expected product, so the sum is affine in n for n>=5. Exact enumeration of S5 and S6 gives -4/15 and -14/45, proving the formula. Similarly the fourth joint cumulant of T,T,K,K is O(n) by connected local overlaps, so E[T^2 K^2]=vT*vK+O(n), because Cov(T,K)=0. For clarity, this follows directly by subtracting the products of pair expectations in the expansion: disconnected overlap graphs cancel, and connected tuples have bounded span and O(n) translates. Also E[TK^2]=0 by value complement. Orthogonality to U,L was already proved. Thus the exact variance difference up to O(n) is
```
Z+Var(L)-2Cov(U,L)+(-n/6+4/3+delta)^2*vT+
epsilon^2*vK+vT*vK-2(-n/6+4/3+delta)*E[T^2 K]-sigma^2+O(n).
```
The cubic coefficient cancels, and the quadratic coefficient is -delta/36-59/360. It must vanish, forcing delta=-59/10, not an integer. This excludes every exceptional branch.

The surviving ten functions are Mahonian by the classical involutions (reversal, value complement, score complement as detailed in the preceding manuscript), and positive of length <=3. All equalities are on the full permutation domain, with no finite histogram extrapolation.

## Reproduction and limits

Run `python3 sims/polynomial_alternations67.py` from the problem directory. Exact stdlib arithmetic checks all four unit pairs, the far covariance table, all 46,224 words of S4..S8 for the new covariances/third moment, and all 18 leading integer tuples. These diagnostics support the analytic identities, not an independent review of the entire proof. The classification materially extends the polynomial subfamily but does not classify general anchored MAK corrections.
