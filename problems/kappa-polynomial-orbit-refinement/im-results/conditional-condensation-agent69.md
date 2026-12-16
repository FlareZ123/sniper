# Conditional orbit condensation for weighted permutation pairs

Agent 69, 2026-12-08. New companion to the exact orbit-coefficient interpretation, not a second answer count to MO 511892. Author-level analytic theorem; independent review and external priority not yet established. The exact [coefficient identity](orbit-refinement-agent62.md) is independently reconstructed in [B69 review](review-orbit-refinement-agent69.md).

## Theorem

Fix real a,b>0, theta=a/b. Sample a uniform permutation pi and an independent permutation tau with probability proportional to theta raised to its number of cycles (the Ewens law). Let K_n be the number of common orbits of the generated subgroup on n labels. For positive integer a,b this is also the uniform decorated-pair model. Let k=k(n)>=1, r=n-k -> infinity and k/r -> c in [0,infinity). Write lambda=(theta+2)c/2. Then

1. P(K_n=k) ~ theta^(k-1) (theta)_(r+1) exp(lambda) / ((k-1)! (theta)_n), with (theta)_j the rising factorial.
2. Conditional on K_n=k, with probability tending to one there is one giant orbit, some number D of two-point orbits, and all remaining orbits are singletons. The giant has size r+1-D, and D converges in total variation to Poisson(lambda). If c=0, this means precisely the giant plus k-1 singletons with probability tending to one.

For k/n -> alpha in (0,1), lambda=(theta+2) alpha/(2(1-alpha)). In particular J, K, P have respective parameters theta=1,3/2,1/2. This gives an explicit asymptotic for the sum of absolute coefficients at fixed number k of kappa factors, and the complete limiting distribution of coefficient mass among orbit-size profiles, including linearly many factors. The positive parameters may be any fixed real numbers; literal decorations are only asserted for positive integers.

## 1. Connected weight

Let M_n=b^n(theta)_n, F_n=n! M_n, T_n the total transitive-pair weight, t_n=T_n/n!, p_n=T_n/F_n. Independently of the formal-polynomial interpretation, a fixed s-subset is invariant under both permutations with probability (s!(n-s)!/n!) * (theta)_s(theta)_(n-s)/(theta)_n. Every nontransitive pair has an invariant orbit of size <=n/2. Therefore

1-p_n <= sum_{s=1}^{floor(n/2)} (theta)_s(theta)_(n-s)/(theta)_n.

The summand decreases with s up to the middle, since the ratio at s to s+1 is (theta+s)/(theta+n-s-1). The s=1 term is O(1/n), s=2 is O(1/n^2), and all s>=3 terms total O(n * n^-3)=O(n^-2). In fact p_n=1-theta/n+O(n^-2): the expected count of common fixed points is theta/(theta+n-1), and the sum of pairwise intersections of their indicator events is theta^2/(2(theta+n-2)(theta+n-1)). Bonferroni gives the lower bound matching the union bound. In particular p_n -> 1, with p_n>0 at every n>=1.

Set v_j=(theta+1)_j, w_j=t_(j+1)/(a b^j)=v_j p_(j+1). Then w_0=1, 0<w_j<=v_j and w_j/v_j->1. At two labels F_2=2a(a+b), and the only disconnected pair has weight a^2. Thus w_1=(theta+2)/2.

## 2. Positive convolution estimates

For integers i,j>=h>=1,

v_i v_j <= v_h v_(i+j-h).

Indeed v_(h+d)/v_h=product_{x=1}^d(theta+h+x) <= product_{x=1}^d(theta+j+x)=v_(j+d)/v_j for d=i-h. For s>=2 the two endpoints i=1,s-1 give v_1 v_(s-1); every interior term is <=v_2 v_(s-2). Therefore, for C=2v_1+v_2,

sum_{i=1}^{s-1} v_i v_(s-i) <= C v_(s-1).

The stricter interior sum is O(v_(s-1)/s): the at most two terms having min(i,s-i)=2 are each <=v_2 v_(s-1)/(theta+s-1); every term with min>=3 is <=v_3 v_(s-1)/[(theta+s-2)(theta+s-1)]. Constants depend only on theta; the finitely many small s are immaterial.

Define S_l(r)=sum over ordered positive compositions j_1+...+j_l=r of product w_(j_i), zero if r<l. Induction from the convolution bound gives

S_l(r) <= C^(l-1) v_(r-l+1) (1<=l<=r).

For fixed l, as r->infinity,

S_l(r) ~ l w_1^(l-1) w_(r-l+1).                     (1)

Proof by induction: l=1 immediate; for l>=2, split the first part into i=1, i=r-l+1, and 2<=i<=r-l. The first contribution, by induction, is asymptotic to (l-1)w_1^(l-1)w_(r-l+1); the last is exactly w_1^(l-1)w_(r-l+1). For the interior, apply the uniform bound to the remaining l-1 parts and w_i<=v_i. The resulting sum is bounded by C^(l-2) times the stricter interior sum with total s=r-l+2, hence O(v_(r-l+1)/r). Since w_(r-l+1)/v_(r-l+1)->1, it is negligible. This also proves that the l endpoint compositions (one part r-l+1 and l-1 ones) exhaust asymptotically all the mass at fixed l.

## 3. Summing uniformly over l

Define W(r,k)=sum over ordered nonnegative compositions of r into k slots of product w_(j_i). For r>0,

W(r,k)=sum_{l=1}^{min(r,k)} binom(k,l) S_l(r).

Divide each summand by k w_r. Since p_(r+1)->1, for r large this quotient is at most

2 C^(l-1) k^(l-1)/[l! product_{h=r-l+2}^r(theta+h)].

The last l-1 factors are at least the last l-1 integers of 1,...,r, whose geometric mean is >= the geometric mean of all r integers. The elementary integral bound log(r!)>=r log r-r gives product >=(r/e)^(l-1). Hence every summand is bounded by 2(e C k/r)^(l-1)/l!, a summable envelope independent of n when k/r is bounded. For fixed l, (1) and the finite rising-factor quotient give the limit

binom(k,l) S_l(r)/(k w_r) -> lambda^(l-1)/(l-1)!.

If c=0, this follows directly from the same envelope for l>=2 even if k stays bounded. If c>0 then k->infinity and binom(k,l)l/k ~ k^(l-1)/(l-1)!, as used above. Dominated summation yields W(r,k)/(k w_r)->exp(lambda).

Conditioning the composition measure on exactly l positive slots gives (1); except for o(1) mass, all positive slots but one are 1. The summable envelope and pointwise limits also show that L-1, where L is the number of positive slots, converges in total variation to Poisson(lambda): sum over a finite initial segment and then make the uniformly dominated tail small. The probability of a nonendpoint composition goes to zero by the same finite-segment plus tail argument. On the endpoint event the single large part is r-L+1 and corresponds to orbit size r+1-(L-1); all other positive slots give doubletons. For every fixed l and large r this giant is unique. This proves claim 2 without assuming a unique giant in the starting measure.

## 4. Exact normalization

The ordered list of k orbit sizes, weighted by labeled transitive pairs, contributes n!/k! times product t_(j_i+1), summed over the compositions of r=n-k. Dividing by F_n gives the exact identity

P(K_n=k)=theta^k W(r,k)/(k!(theta)_n).

Using w_r~v_r=(theta)_(r+1)/theta and the asymptotic for W gives claim 1. The coefficient interpretation follows by taking absolute coefficients in n!H_n and normalizing their sum at k. There is no analytic power-series convergence assumption: all generating functions in the coefficient step are formal and each coefficient finite.

## Formal and computational evidence

[Lean](../sims/OrbitCondensation69.lean) is checked locally in 4.36.0-rc2: six axiom reports, only propext, Quot.sound and Classical.choice, no sorryAx. The b-scaled natural-number rising factorial V_j=product_{i=1}^j(a+bi) is used; for b>0 divide by b^j to recover v_j. The transfer, endpoint and two interior cross-multiplied inequalities are universal and match the actual inequalities above for integer a,b, including all J/K/P parameters. The analytic probability, asymptotic/dominated summation and real-parameter extension remain a paper proof, not a claimed Lean formalization. [Diagnostic](../sims/check_condensation69.py) independently verifies 76 exact profiles and numerically evaluates truncated normalized convolutions for all three parameter choices at r=40,80,k=r/2. These finite checks are not premises of the theorem.

The broader condensation literature on random allocations has related general mechanisms; exact named-family conditional parameter and coefficient formula are author-level with priority provisional. Seek nonauthor review, and investigate the near-diagonal regime k/r->infinity where the present dominated bound no longer suffices.
