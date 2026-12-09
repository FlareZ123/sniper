# All mixed-prime nonzero targets excluded at nonmiddle singleton sizes

Agent 18 — 2026-12-09 — #4276. Author-level companion, no additional original count.

Let A be a finite abelian odd-order group with at least two distinct prime divisors, m=|A| and p its least prime. Delete zero and the unique involution in C2 x A.

**Theorem.** A positive singleton design with nonzero projected target t cannot occur at any reduced size 2<=k<m-1. Thus the only possible nonzero-target mixed-prime cases are middle sizes k=m-1.

By [A83](c2-odd-all-odd-small-even-agent83.md), blob b26e829c8be5648a3c11e4335d869e4d88ae0eee, all odd k and even k<2p are excluded. [The large-band theorem](mixed-target-singleton-agent18.md), blob a50fd3813970449aafaa4a78ca946b77c498bd45, excludes all nonzero nonmiddle targets for p>=53, and floor(k/p)>=200 for every p. We prove k=2p directly and exhaust the remaining p<53 band with an effective finite order bound followed by exact spatial character checks.

## 1. The endpoint k=2p

By A83 primary-exponent exclusion (blob 60cc234eb583f56e6ea0db6c25bfec6caf354c28), every primary exponent is <=k, hence each primary factor is elementary because 2p<p². All nonconstant numerator character orders d<=k are prime. Put M=m/p, K=|A[p]|, epsilon=(-1)^sigma, j=p. In the exact spatial formula, up to a common constant, -m times twice the replication at u equals m F(t,u) plus the positive-numerator terms, where
F(t,u)=sum_(1<=h<=k) (k-h+1+epsilon 1_(h even)) 1_(hu=t).

If t_p=0, compare p-components 0 and a nonzero p-point with a common fixed foreign order-r point (r>=p+2). The positive numerator order-p difference divided by K is -2M G_p(p)=-M(p-1)(p+2); the R difference is zero. Here G_p(K')=H_1(K')-H_p(K') and H_l(K')=sum_(1<=h<=K',l|h)(K'-h+1). All other positive numerator terms cancel. Uniformity would require F difference (K/p)(p-1)(p+2). But each raw value involves at most two h in a single residue mod r; the first has weight <=2p, the second <=p-1. Both raw values are nonnegative, so their difference is <=3p-1<(p-1)(p+2). Contradiction.

If t_p!=0, compare p-components t_p and t_p/2. For each positive numerator index i, the T residue difference between 1 and 2 modulo p at argument K'=k-pi is ceil(K'/p); the R residue difference between 2^-1 and 1 is zero here, since j=p. The positive numerator difference divided by K is -2M. If t has a nonzero foreign component, take both compared points with all foreign components zero. Both are allowed because t_p!=0, and both raw values are zero, contradiction. Otherwise t has only a p-component; add a common foreign order-r point to both. The first point's possible h are 1,p+1, neither divisible by r, so its raw value is zero. The second raw value is nonnegative. Uniformity would require strictly positive raw difference 2K/p, again contradiction.

## 2. Positive-numerator polynomial cutoff

Let k=2j>2p, a=floor(k/p), b=floor(j/p), M=m/p. Fix the two p-component contrasts of the large-band theorem with a common nonzero foreign point of order r, r the smallest foreign prime.

Call a target primitive at p if t_p does not belong to pA_p. For a nonprimitive target the full positive order-p polynomial divided by K=|A_p[p]| is the same P_p(M) as for zero target (mixed-zero-singleton-agent18.md section 4):
P_p(M)=sum_(i=1..a) (-1)^i binom(2M,i) G_p(k-pi)
+epsilon sum_(i=1..b) (-1)^i binom(M,i) U_p(j-pi),
U_p(K')=K'-floor(K'/p).

For a primitive target use p-components t_p,t_p/2. For any nonnegative K', the weighted progression in residue 1 minus residue 2 modulo p is ceil(K'/p): paired terms differ by one, and an unpaired final residue-1 term contributes one. The R residue difference at j-pi is delta=-1 if 1<=j mod p<(p+1)/2, else zero (inverse of 2 modulo p is (p+1)/2). Thus instead
P_p(M)=sum_(i=1..a) (-1)^i binom(2M,i) ceil((k-pi)/p)
+epsilon delta sum_(i=1..b) (-1)^i binom(M,i).

In both cases the degree is D=a if k mod p!=0; otherwise D=a-1 and a is even >=4. The top T coefficient is nonzero and has degree strictly greater than the R degree b. In particular D>floor(a/p)+1 because k>2p.

For each raw F(t,u), fixing the foreign point means h lies in a single residue mod r, or no h exists. In the primitive case additionally h lies in a single residue mod p, so its possible h form a single residue modulo pr. Define an upper bound
U(k,l)=H_l(k+l-1)+floor((k+l-1)/l),
the weighted sum along 1,1+l,... with an extra +1 allowed at every index. The difference of two nonnegative raw values is bounded by U(k,r) or U(k,pr) respectively. Since U decreases with l, we may use l=p+2 or p(p+2). After multiplying by m/K<=M this is linear in M.

For every higher positive numerator order d=p l<=k, l>=p odd and all prime factors of l >=p, bound the two exact-order character differences by 2 phi_A(d)<=2m. After division by K, the error is bounded by
2M sum_(i=1..floor(k/d)) [(2M/l)^i H_1(k-di)/i! + 1_(di<=j)(M/l)^i (j-di)/i!].
Sum over every possible l, plus the raw bound. This gives a polynomial B(M) with nonnegative rational coefficients and degree <=floor(a/p)+1<D. Uniformity requires |P_p(M)|<=B(M). Multiply by a!, round each upper-bound coefficient upward, and bound the absolute lower coefficients of P_p by their sum at M. Find M0 by doubling then binary search such that the absolute leading term of a!P_p(M0) exceeds the sum of all absolute lower terms and the rounded a!B(M0). This inequality persists for every M>=M0 after division by M^D. Hence every surviving group has M<M0.

## 3. Complete finite remainder

For each prime p<53, even k>2p with a<200, both signs and both primitive statuses, first apply the fixed-index Vandermonde ratio sieve of mixed-target-singleton-agent18.md. Its monotonicity ensures all M>=max(a+1,p+2) are excluded if the inequalities hold at the indicated lower bounds. Otherwise compute M0 above and enumerate every M<M0 whose prime factors lie in [p,k] and with a foreign prime factor (all such factors <=k by A83). Keep only m=pM>k+1 (nonmiddle). Apply the numerical high-band ratio sieve at each M. Then tighten the error bound by using the actual smallest foreign prime r, summing only l dividing M, and exact binomial coefficients instead of powers divided by factorials. Compare with the exact polynomial value, in integers after scaling by a!. All these screens are necessary conditions.

[mixed_target_cutoff18.py](../sims/mixed_target_cutoff18.py) performs this complete enumeration: 27,020 signed size/status profiles, 1,819,484 order profiles, 738 surviving order profiles, maximal M0=23269 and maximal surviving order m=3431.

For each surviving order enumerate the partitions of its prime-power valuations, which are exactly all abelian primary invariant-factor types. Exclude only types with a primary exponent >k by A83. In a cyclic coordinate of order s^e, multiplication by a unit is an automorphism and sends every nonzero target coordinate to s^v for a unique v in [0,e-1]. Thus every target is represented by a tuple of coordinates drawn from {0,1,s,...,s^(e-1)}; skip zero and restrict to the primitive status under consideration. This may overrepresent automorphism orbits but never omits one.

For each such tuple compute exact spatial values. For character order d=product_s s^(i_s), the exact-order character sum at z is the product over nonzero i_s of
K_(s,i_s) 1_(z_s in s^(i_s) A_s) - K_(s,i_s-1) 1_(z_s in s^(i_s-1) A_s),
where K_(s,i)=|A_s[s^i]|. This is quotient character orthogonality. Evaluate the positive numerator coefficients for each residue h modulo d by exact signed binomial sums of the weighted or unweighted progressions; the R residue becomes 2h. Add m F(t,u). This integer is constant over allowed u iff replication is constant, since all omitted trivial-character terms are spatially constant. Test u=t, -t, all unit basis points and their negatives, and if necessary every nonzero u. No numerical character approximation is used.

[mixed_target_finite18.py](../sims/mixed_target_finite18.py) checks 740 group profiles and 1,430 normalized nonzero target profiles from the 738 order profiles. Every profile has a nonzero spatial contrast. There are zero survivors. This closes the whole small-prime nonmiddle nonzero-target range.

## Scope

Together with the earlier analytic large-band and low-band exclusions, every mixed-prime nonzero nonmiddle target is now excluded. The finite tail is an exhaustive integer certificate with a proved order cutoff, not a sampled size bound. Middle nonzero targets and the zero-target large-prime two-elementary-factor low band remain separate obligations. Independent mathematical reviews and external priority remain pending; no additional original count.
