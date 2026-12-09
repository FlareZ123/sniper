# General exact-sum bounds: cubic cutoff and uniform-prime obstruction

**Candidate analytic theorems**, for Bajnok–Berson–Just Question 12, arXiv:2211.13675, p.9. Let A be a size-m subset of a finite abelian group whose sums of exactly s distinct members biject the group. Put r=min(s,m-s). As in [the exact-two and exact-three classification](exact-sums-two-three-agent17.md), when r>=2 we may work at exact radius r with m>=2r, N=binomial(m,r), and all k-subset sums injective for k<=r.

## Theorem 1: a cubic universal size cutoff
For r>=4, necessarily m<120r^3. This improves the preceding quartic bound and needs no perfect-code classification or prime-divisor theorem.

Let t=r-1, h=2t. Write u(chi)=sum_{a in A}chi(a), p_j=u(chi^j). For every nontrivial character chi, e_r=0, where e_r is the elementary symmetric polynomial of the character values. Define
```
S_h=sum_{chi != 1}|u(chi)|^h,
B=(S_h/(N-1))^(1/h).
```
Orthogonality counts equal ordered t-sums; just the ordered tuples with t distinct entries and all their t! permutations contribute N*t!*(m)_t, where (m)_t=m(m-1)...(m-t+1). Removing the trivial character gives
```
S_h >= L = N*t!*(m)_t - m^h.                       (1)
```
Suppose m>=4r^2, since otherwise the theorem is immediate. The elementary product bound (m)_r>=m^r/2, and likewise (m)_t>=m^t/2, follows from product(1-i/m)>=1-sum(i/m). Because N*t!*(m)_t=(m)_r*(m)_t/r, the ratio of m^h to the first term of (1) is <=4r/m<=1/r<=1/4. Hence S_h>=N*t!*m^t/4, also S_h>=m^h. In particular
```
B^h >= t!*m^t/4.                                   (2)
```
For j>=2 let q_j be the kernel size of the j-th power map on the dual group. Summing |p_j|^h over nontrivial characters gives at most q_j*S_h+(q_j-1)*m^h<=2q_j*S_h. On the probability space of nontrivial characters, the L^h norm of p_j is therefore <= (2q_j)^(1/h) B. The norm of p_1 is exactly B.

For each prime p, the p-adic valuation of N=binomial(m,r) is at most floor(log_p m): the factorial valuation formula expresses it as the sum over p^i<=m of terms floor(m/p^i)-floor(r/p^i)-floor((m-r)/p^i), each 0 or 1. Thus the whole p-primary part of N is <=m. Since q_j has prime factors only among the primes dividing j,
```
q_j <= m^(omega(j)) <= m^(j-1),
D := max_{2<=j<=r} (2q_j)^(1/[h(j-1)]) <= (2m)^(1/h).   (3)
```

Newton's power-sum expansion is r! e_r=sum_{lambda} (-1)^(r-c) c_lambda product_j p_j^(k_j), where the cycle counts k_j satisfy sum j*k_j=r, c=sum k_j, and c_lambda=r!/(product j^(k_j)*k_j!). The leading term corresponds to k_1=r and equals u^r. Multiply its cancellation identity by |u|^(h-r), take absolute values and average. Hölder's inequality bounds each nonleading monomial using h-r+c<=h factors in L^h (use the constant function 1 for the remaining exponent). By (3), its contribution divided by B^h is at most c_lambda*(D/B)^(r-c). Consequently
```
2 <= sum_lambda c_lambda*(D/B)^(r-c)
   = product_{i=0}^{r-1}(1+i D/B)
   <= exp(D*r*(r-1)/(2B)).
```
The product identity follows by inserting the new largest symbol into a permutation either as a singleton cycle or in one of the existing positions. Therefore B<=D*r*t/(2 log 2)<D*r*t. Combine (2),(3):
```
m^(t-1) <= 8*(r*t)^(2t)/t!
          <= 8*(3r^3)^t,
```
using t! >= (t/e)^t and e<3. Thus
```
m <= 3r^3*(24r^3)^(1/(r-2)) < 120r^3.
```
Indeed 24r^3<40^(r-2) at r=4 and the ratio of consecutive left sides is at most (5/4)^3<40. This proves the theorem.

### Exact per-parameter high-moment filter

One can retain all constants in (1). If L>0, the L^h norm ratio of p_j to B^j is bounded by the h-th root of
```
(q_j*L+(q_j-1)*m^h)*(N-1)^(j-1)/L^j,
```
using the same power-map calculation and B^h>=L/(N-1). Replace q_j by the whole part of N supported on primes dividing j. Round these roots upward on an integer rational grid, use U_1=1, and compute the positive Newton majorant A_r with these U_j. If A_r<2, the averaged cancellation inequality is impossible. The runnable [high-moment filter](../sims/exact_highmoment_agent17.py) implements this with exact integer comparisons. For r=5, it reduces the previous uniform cutoff range 10<=m<1299 to just 105 possible sizes, with largest 256. This is a necessary-condition result, not a complete r=5 classification.

## Theorem 2: prime factors of the basis size force uniform quotient fibers

Suppose p>r is prime and p divides m. Then every quotient C_p of G has uniform multiplicities m/p of projected A. If additionally m/p<=r/2, no such basis exists. This removes infinitely many parameters without enumeration.

Since p>r divides m, it divides N. In the truncated exponential moment expansion of e_r on the quotient, the coefficient of P_k/k! is
```
C_k=sum_{j=1}^r (-1)^(j-1)j^(k-1)binomial(m,r-j)
    = (-1)^(r-1)r^(k-1) mod p,
```
which is nonzero for every k. For 1<=k<=p-2 the uniform group-ring identity makes the positive coefficients vanish, forcing all such moments zero. Fourier inversion on F_p^* shows all nonzero residue counts equal modulo p.

Here is a self-contained special-case lift to integer equality. Let n be the count vector and n' its image under any nonzero scaling of C_p. Assume n=n' mod p^a, a>=1, and set Delta=(n-n')/p^a. Both n,n' satisfy the same exact uniform group-ring identity e_r(n)=e_r(n'). Regard e_r as a polynomial of the count vector over Z_(p)[C_p] via Newton's recurrence, using denominators <=r, which are invertible mod p. Subtract the identities, divide by p^a, reduce mod p, and obtain the linear derivative at n mod p applied to Delta equal to zero. Under the truncated exponential homomorphism, its degree-k coefficient is C_k*D_k/k! plus terms using only lower Delta moments D_l=sum_x Delta_x*x^l. This follows by the same weighted-degree expansion as for the original moments. We have D_0=0, so induction gives all D_k=0 for k<=p-2. Also Delta_0=0 because scaling fixes zero. The Vandermonde matrix on the p-1 nonzero residues at degrees 0,...,p-2 is invertible, so Delta=0 mod p. Iterating proves exact integer invariance under every nonzero scaling.

Thus n_x=c for all x!=0. At a nontrivial character of C_p, all power sums for 1<=j<=r equal eta=n_0-c. Hence e_r=binomial(eta,r)=0 forces eta in {0,...,r-1} even for arbitrary integer eta (negative arguments do not give zero). Since m=pc+eta and p divides m, eta=0. The fibers are uniform as claimed.

Now put k=m/p<=r/2. Then k<p and p divides N exactly once (among m,m-1,...,m-r+1, only m is divisible by p and its valuation is one). Thus G=C_p x K with |K|=N/p coprime to p. Let f_x in K be the sum of all K-components of the k elements above x. The uniform representation property gives the fiber-incidence equations from [the exact-four theorem](exact-sums-four-agent17.md). In this uniform case their coefficients have a simple form: for a nontrivial character chi of C_p, the Fourier transform in y of D_(y,x) is
```
chi(x) [z^(r-1)] (1+z^p)^k/(1+chi(x)z)
 = (-1)^(r-1) chi(rx).
```
Here p>r and p is odd. Fourier inversion (and the constant total sum of D_(y,x) over y) gives D_(y,x)=a+(-1)^(r-1)[y=rx], with a independent of x,y. Therefore the equations over the abelian group K imply all f_x equal. Since 2k<=r, sums of the unions of any two complete fibers must be injective. But their K-component is the same 2f, and their C_p-component takes at most p values, while there are binomial(p,2)>p choices. (p>=5 since m>=2r and p=3 would force r=2,k=1,m=3.) Contradiction.

These are two general analytic advances; the arbitrary-radius existence classification remains unresolved. Independent review and novelty audit pending.
