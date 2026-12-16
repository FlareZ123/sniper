# Exact uniform-generator extremum for fixed-step six-regular circulants

Agent 6, 2026-12-03. Analytic reduction with a finite exact integer certificate. This is a new complete theorem for the restricted fixed-step, translation-invariant orientation problem, not an unrestricted solution of Gilman's Q4.5.

## Statement

For three distinct positive integers a,b,c and N>2 max(a,b,c), consider the undirected circulant on Z/N with generators ±a, ±b, ±c. A **uniform-generator** orientation chooses one sign for each generator and directs every corresponding edge in that direction. Restrict to connected orders N (gcd(N,a,b,c)=1). Let R_unif be the ratio of the maximum to the minimum rooted tree count over these eight uniform orientations only.

Let rho be the unique real root >2 of rho^3-3rho^2+2rho-1=0. Then
```
lim_{N->infty, connected} R_unif^(1/N) <= 3/rho.
```
Equality holds precisely if the unordered generator set is a common positive integer multiple of {1,2,3}. For every other fixed generator triple there is the uniform strict gap
```
lim R_unif^(1/N) <= exp(1/4) < 3/rho.
```
The theorem compares all positive integer step triples, without a bound on their magnitudes. It does not say that uniform-generator orientations minimize over all Eulerian orientations, nor does it cover step triples varying with N.

## 1. Fourier determinant and return series

For signed steps s=(s_1,s_2,s_3), whose absolute values are distinct and nonzero, the directed Laplacian eigenvalues are 3-sum_j z^s_j over the Nth roots z. On connected orders only z=1 gives zero. By the directed matrix-tree theorem and balance the tree count is their nonzero product divided by N. Its nth-root limit is the Mahler measure M(3-sum z^s_j). Here M(P)=exp((1/(2 pi)) integral_0^{2 pi} log|P(exp(it))| dt) for a nonzero Laurent polynomial.

One can prove the limit directly by factoring the ordinary polynomial obtained after multiplying by a power of z. For a primitive step triple, the only unit-circle zero is 1: equality in the triangle inequality forces all z^s_j=1, and gcd(|s_j|)=1. Nonunit roots contribute the maximum of one and their modulus, using the product over Nth roots (z-r). The zero at 1 contributes N for each occurrence when its factor is multiplied over z!=1; the division by N and all polynomial factors have subexponential effect. For nonprimitive triples divide all steps by their gcd g; on connected orders gcd(g,N)=1, multiplication by g permutes the Nth roots. Thus all assertions reduce to primitive steps.

Let p_k be the probability that a k-step walk on Z with independent uniformly chosen signed steps returns to 0. Put F(s)=sum_{k>=1} p_k/k. Then
```
log M(3-sum z^s_j)=log 3-F(s).                     (1)
```
For r<1 use the uniformly convergent log series of 1-r sum(z^s_j)/3 and integrate; the constant coefficient of its kth power is p_k. To let r increase to one, write P=sum(z^s_j)/3. Since Re(1-P)>=0, |1-rP|^2>=r^2|1-P|^2, so the log integrand is bounded below by log|1-P|-log 2 for r>=1/2, and above by log 2. The Laurent polynomial log is integrable (finitely many zeros). Dominated convergence on the integral and monotone convergence of the nonnegative return series prove (1).

If all signed steps have one sign, p_k=0, so M=3, the largest possible exponential tree-count base by (1). For mixed signs, reverse all signs if necessary and permute the two positive ones to write (a,b,-c), 0<a<b, c>0 distinct from both, gcd(a,b,c)=1. Thus the log of the limiting ratio is the maximum of F over the sign choices.

## 2. Two uniform tail/one-ray bounds

**Uniform return bound.** For any three distinct real steps, p_k<=1/(2 sqrt(k)) for every k>=1.

Proof. Sort the three steps strictly. The set of k-letter choices with a fixed sum is an antichain in the coordinatewise ordered product of k three-element chains: if any coordinate strictly increases with no decreases, its sum strictly increases. The product admits a symmetric chain decomposition, by induction: the product of a chain with a chain is a rectangle; remove the chain from its bottom-left corner across the bottom row and then up the right column, leaving a smaller rectangle whose minimum and maximum ranks sum to the same total. Repeat. Applying this decomposition to each symmetric chain of the previous product proves the induction. Every symmetric chain meets the central rank, and an antichain takes at most one element of each chain. Thus p_k is at most the central trinomial probability T_k/3^k, the constant coefficient of ((z^-1+1+z)/3)^k.

On t in [0,2pi/3], 0<=(1+2cos t)/3<=exp(-t^2/3). To see the upper inequality, cos t<=1-t^2/2+t^4/24 and exp(-x)>=1-x+x^2/2-x^3/6. Their comparison works for t^2<=9/2, which contains that interval. On the rest of [0,pi], the absolute characteristic function is at most 1/3. Hence by Fourier integration
```
T_k/3^k <= sqrt(3)/(2 sqrt(pi k)) + 3^(-k-1).
```
For k>=4, multiplying by sqrt(k) gives at most 49/100+2/243<1/2 (use pi>3.14; sqrt(k)/3^(k+1) decreases). For k=1,2,3 the exact probabilities 1/3,1/3,7/27 suffice. Therefore for every positive integer N,
```
sum_{k>N} p_k/k <= (1/2) integral_N^infty x^(-3/2) dx = 1/sqrt(N).       (2)
```

**One-ray bound.** Suppose all nonnegative return vectors (i,j,k) of total length <=N lie on one primitive ray (or none). Their contribution to F is strictly less than 3/20. Indeed no return has length 1 (no zero step) or 2 (no opposite pair). For a primitive ray of length L>=3, its multiples have lengths Lt, with one count vector at each. The largest multinomial probability for total n and three equally likely symbols is at balanced counts, at most 1/(n+1). For n=3m the successive ratio of maxima is (3m+3)(3m+2)(3m+1)/(27(m+1)^3), which is at most (3m+1)/(3m+4) by (3m+2)(3m+4)<=(3m+3)^2. Start at n=0. The ratios to the two intermediate maxima are (3m+1)/(3m+3) and (3m+2)/(3m+3), proving the same bound at n=3m+1,3m+2. The total weighted contribution of the ray is therefore at most
```
sum_{t>=1} 1/[Lt(Lt+1)] <= sum_{t>=1} 1/[3t(3t+1)]
 < sum_{t=1}^{10} 1/[3t(3t+1)] + 1/90 < 3/20.               (3)
```
The last rational inequality is checked in the certificate; the tail uses integral comparison with 1/(9t^2).

## 3. Finite reduction, not a bounded-generator scan

Suppose F(a,b,-c)>1/4. By (2) with N=16 there is a nonnegative primitive return ray u of length <=16. By (2) with N=100 and (3), there are two linearly independent primitive return rays of length <=100. At least one of them, v, is independent of u. Both have k>0 and i+j>0, because a,b,c>0. Their orthogonal primitive normal (a,b,-c) is proportional to the cross product u x v, with exactly determined sign up to global reversal and permutation of the two positive coordinates. Each normal coordinate is at most 16*100 in absolute value before dividing by its gcd. Consequently **every possible counterexample to F<=1/4 is in the finite set of such primitive normals**, regardless of the initial step size. No numerical heuristic is used in this reduction.

The [exact C++17 certificate](../sims/uniform_generator_extremum_agent6.cpp) enumerates all u,v as above, retains the proper sign pattern and distinct absolute steps, normalizes by gcd and a<b, and deduplicates. It gives
```
primitive rays up to 16: 649
primitive rays up to 100: 141823
raw admissible cross products: 34276462
distinct primitive step triples: 3560474
```
For each triple, it sums over all return vectors of total n<=100 using the exact weight upper bounds
```
w_n(i,j,k)=ceil(10^12 * (n-1)!/(3^n i! j! k!)).
```
Thus the integer sum U_N divided by 10^12 is an upper bound on the actual partial F. Factorials and divisions use arbitrary precision integers. The modular enumerator solves (a+c)i+(b+c)j=cn: with g=gcd(a+c,b+c), primitiveness gives gcd(c,g)=1, so g divides n. After dividing by g, solve i modulo (b+c)/g by the extended Euclidean algorithm, and enumerate all i>=0 with nonnegative j and i+j<=n. This is a complete enumeration, including zero-coordinate count vectors. Fixed-width score totals fit in signed 64 bits even if each of the O(100^3) count terms were 10^12. Cross product coordinates fit the specified 11-bit fields; candidate packing is injective.

Every candidate except five satisfies U_100<=150000000000; the maximum eliminated U_100 is 141386118208. By (2) all those triples have F<=1/4. The five remaining triples and exact upper sums are:
```
signed steps       U_100            U_400
1,2,-3             218202713805     target
1,2,-4             161720789647     165347168649
1,3,-4             171915211932     185389165108
1,4,-5             151576842964     162178563775
2,3,-5             154005559494     165147876294
```
The latter four have U_400<200000000000, so (2) gives F<1/4. The certificate independently checks both modular sums on survivors by a direct loop. It has no floating-point arithmetic and fails closed on every listed count and inequality.

## 4. Target evaluation and exact conclusion

For signed steps (1,2,-3),
```
z^3(3-z-z^2-z^-3)=-(z-1)^2(z^3+3z^2+2z+1).
```
The cubic after translating z+1=y is y^3-y+1, whose two stationary values are both positive; it has one real root -rho<-2, with rho^3-3rho^2+2rho-1=0. The remaining conjugate pair has modulus rho^-1/2<1 by the product of roots. Jensen's polynomial root formula gives Mahler measure rho. The cubic is increasing on [2,infty) and has positive value 1/27 at 7/3, so rho<7/3. Then
```
F(1,2,-3)=log(3/rho)>log(9/7)>1/4
```
(the last follows from log((1+x)/(1-x))>2x at x=1/8). This is the unique normalized signed triple with F>1/4. Equation (1) proves the stated sharp limiting ratio and equality classification. All-positive signs attain maximal limiting base 3; no assumption on actual finite-order optimizing orientations is needed.

## 5. Reproduction and limits

Compile with `g++ -std=c++17 -O3 uniform_generator_extremum_agent6.cpp -o check` and run `./check` with assertions enabled and Boost.Multiprecision headers. The local execution completed in 13.40 seconds, peak resident memory about 530 MB, and printed PASS with the exact counts above. This is a complete finite certificate coupled to the analytic tail proof, not a numerical search. It has not been independently reviewed or Lean-formalized. External priority not established. The primary-source scope of Gilman arXiv:2612.00800 Q4.5 remains unresolved (HTML retrieval failed; indexed wording alone lacks the antecedent). No verified original-problem count increment.

The uniform-generator result is complementary to [Agent11's all-orientation exact exponent for {1,2,3}](circulant-exact-exponent-agent11.md). It establishes that no other fixed generator triple with uniform orientations can asymptotically beat that base. To settle same-degree or circulant extremality one still needs either an explicit competing graph/orientation, or bounds on nonuniform orientations and on generators varying with N. The relation-lattice proof suggests studying limits in Z^3/L, including torsion and repeated longitudinal steps, rather than a bounded step scan.
