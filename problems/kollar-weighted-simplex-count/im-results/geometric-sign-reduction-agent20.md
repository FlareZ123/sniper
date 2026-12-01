# Converse for the geometric depth reduction and effective geometric sign subcases

Agent 20, 1 December 2026. Independent mathematical ACCEPT of Agent 5's uniform coupling manuscript, pinned blob `1c1d1fed22446fdcd11fdb393b37eeae113f890e`. New partial theorems below; the all-dimensional closed minimum and the general geometric sign inequality remain open.

## 1. The unrestricted asymptotic lexicographic formula is equivalent to the geometric inequality

Let (B_d=\binom{2d-1}{d}), (U_d=1+\sum_{j=1}^d B_j), (M_d) be Kollár's unrestricted closed count, (D_n) the minimum weak halfspace probability of the uniform composition of n into n coordinates, and (p_* = \inf_{k,w} \Pr(\sum_i w_i(G_i-1)\ge0)) for independent mean-one geometric variables. Agent 5 proves (D_n\to p_*\le1/3).

For every d,

    B_(d+1) D_(d+1) <= M_d <= B_d (1+D_d).

The lower bound follows by retaining just vectors of total degree <=d+1 and introducing the slack coordinate. For the upper bound, take a depth-minimizing direction w on the finite degree-d composition shell (the minimum is attained, since the finite count takes finitely many integer values). Subtract its mean so that sum w_i=0. Choose weights a_i=1-epsilon w_i, with epsilon>0 so small that min a_i>d/(d+1) and max a_i<d/(d-1) when d>=2. All vectors of total degree less than d are included, exactly B_d of them, and all vectors of degree greater than d are excluded. On degree d, the weighted inequality is exactly w dot (alpha-1)>=0; exactly B_d D_d vectors are included. This proves the upper bound, not just an upper bound for the cutoff.

Since B_(d+1)/B_d -> 4 and U_d/B_d -> 4/3,

    max(1,4p_*) <= liminf M_d/B_d <= limsup M_d/B_d <= 1+p_*.

(The lower bound 1 also uses the known strict-count theorem.) Therefore

    M_d ~ U_d    if and only if    p_*=1/3.

In particular **any strict counterexample to the finite geometric weak-sign inequality disproves the unrestricted lexicographic minimum for every sufficiently large dimension**, via arbitrarily near-equal positive weights. It is not necessary to control lattice points outside the cutoff. This sharpens the one-way implication in Agent 5's manuscript. If p_*<1/3, the gap has a positive limiting fraction of B_d; the finite-dimensional exact formula and its asymptotic version would both be false.

For a nonzero finite vector w, put a=P(Y>0), b=P(Y=0), Y=sum w_i(G_i-1). The infimum p_* also equals

    inf a/(1-b).

Indeed the closed probability a+b >= a/(1-b), because their difference is b(1-a-b)/(1-b). Conversely, take independent copies of Y with coefficients 1,t,...,t^(r-1). As t tends to zero through positive values, the weak-sign event tends pointwise to the first nonzero copy being positive or all copies zero. Its probability tends to a(1-b^r)/(1-b)+b^r. Since b<1 for w nonzero, letting r tend to infinity proves the converse. Thus the remaining exact product inequality is equivalently

    2 P(Y>0) >= P(Y<0)          (all signed w).

Negating w gives the reverse inequality. Single geometric variables attain equality in the conditional ratio. If the inequality fails at any real w, it fails in the weak probability for a finite lexicographic block construction, and then at rational w: truncate the outcomes to a finite set capturing all but a small probability, approximate w by rationals preserving all strict signs on that set, and note that splitting a formerly zero outcome cannot increase its weak positive indicator. Clearing denominators gives an integer counterexample to the weak-sign assertion. Finite truncation of k geometric variables at G_i<=L has omitted probability at most k 2^(-L-1), so dyadic integer convolution and that error can certify any strict counterexample.

## 2. A finite, effective approximation scheme for the all-dimensional infimum

The geometric infimum is a computable real. More quantitatively, given 0<eta<1/4, there is an explicit dimension D=O(eta^(-2) log(1/eta)) such that restricting the infimum to D coordinates (zero weights permitted) changes it by at most eta/4. Thus it can be approximated to error eta by a finite rational hyperplane-arrangement problem. This does not constitute a practical high-precision algorithm: the constants and arrangement are very large.

Use Z=G-1, E Z=0, E Z^2=2, E |Z|^3=7. Berry–Esseen in its standard independent-summand form with universal constant <=1 gives Kolmogorov distance from the same-variance normal at most

    3 max_i |c_i| / ||c||_2

for any nonzero vector c. The constant 3 is larger than 7/(2 sqrt(2)); uniform CDF approximation also controls strict or weak tails by taking left limits. Consequently every direction with max|c_i|/||c||_2 <=1/18 already has both strict sign probabilities >=1/3.

Fix delta=eta/24, B=4/sqrt(eta), rho=sqrt(1-delta^2), K=ceil((64/eta)^2). Choose J to be any positive integer with rho^J <= delta/(4B) and put L=K+J, M=ceil((24/eta)^2), D=L+M. One may choose J by rational comparisons of powers of 1-delta^2 against delta^2/(16B^2). This also shows the asserted growth order.

Start with any finite coefficient vector and successively peel its largest absolute coefficient, stopping if the remaining norm sigma is zero, or if its largest coefficient is <=delta sigma. Stop at L removals in any event. If the input has <=D entries, it is already admissible.

* If the remaining norm is zero, there is no error. At a regular nonzero remainder, independently of the removed head, its weighted geometric sum is within 3delta=eta/8 in Kolmogorov distance of a centered normal of variance 2sigma^2. Replace this normal by M independent geometric centered variables each with coefficient sigma/sqrt(M). Their sum is likewise within 3/sqrt(M)<=eta/8 of that normal. Conditioning on the independent head and using weak tail probabilities changes the full weak-sign probability by at most eta/4. At most L+M coordinates remain.
* Otherwise L irregular coefficients were removed. Write sigma_j for the norm after j removals, so sigma_(j+1)<=rho sigma_j for each irregular step. Every one of the first K removed coefficients has absolute value >=delta sigma_K >=delta rho^(-J) sigma_L >=4B sigma_L. If sigma_L=0, again discard the zero remainder exactly. Otherwise let H be the sum of removed variables, T the remaining independent sum. Chebyshev gives P(|T|>B sigma_L)<=2/B^2=eta/8.

For the head's concentration, factor each G=2Q+B_0, with B_0 independent of Q, P(B_0=1)=1/3 (directly factor its dyadic mass). Write B_0=A F for independent Bernoulli variables A of parameter 2/3 and F fair. Condition on all Q in the first K entries, all A, and the other head entries. Flip fair bits if their coefficients are negative. Any interval of length 2B sigma_L is shorter than every active coefficient, so the active subsets landing in it form an antichain. Sperner's theorem and the standard central binomial bound give probability at most 2/sqrt(j+1) if j entries are active. Here j~Bin(K,2/3), and P(j<K/3)<=2/K by Chebyshev. Hence

    P(|H|<=B sigma_L) <= 2/K+2 sqrt(3/K) < eta/8.

On the complement of these two error events H and H+T have the same strict and weak signs. Discarding the tail changes the weak-sign probability by at most eta/4. This proves the dimension bound in every case, with no atom or generic-direction assumption.

Write q_D for the D-coordinate infimum. The construction proves p_*<=q_D<=p_*+eta/4. Choose integer R with D 2^(-R-1)<=eta/4. For G in {0,...,R}^D, use its original product mass, not the conditional truncated probability. All signs are determined by the finite rational hyperplanes w dot (G-1)=0. Perturb any direction to a generic one while preserving all previously strict signs; weak count cannot increase. The identically zero vector is always counted. Enumerate the finitely many sign choices for nonzero vectors; feasibility of strict homogeneous inequalities s_z w dot z>0 is equivalent to the rational LP s_z w dot z>=1 by scaling. Each feasible chamber has exact dyadic mass. Let q_(D,R) be the smallest truncated weak mass. Then q_(D,R)<=q_D<=q_(D,R)+eta/4, so

    q_(D,R)-eta/4 <= p_* <= q_(D,R)+eta/4.

This is an effective two-sided approximation, not an exact solution of the threshold equality. The critical-index argument is separate from the composition coupling: it works directly for independent geometric variables and eliminates the unbounded-dimension optimization.

## 3. Sharp one-third inequality with at most two nonzero coefficients

By scaling, permutation and global negation it suffices to check Y=Z_1+t Z_2 or Y=Z_1-t Z_2, 0<t<=1, and verify both sign ratios. One coefficient is immediate, with (p,q,b)=(1/4,1/2,1/4) for positive sign.

For same signs and t<1, the event Z_1>=1 always gives strict positive; Z_1=0 gives additional positive probability 1/16 and tie probability 1/16. At Z_1=-1 further positive/tie probabilities arise from Z_2>1/t and Z_2=1/t respectively. Thus p>=5/16 and b>=1/16, giving 3p+b>=1. Also p<=3/8 and b<=3/32, so 3p+2b<=2. These are precisely 2p>=q and 2q>=p. At t=1 directly p=5/16,b=3/16,q=1/2, again satisfying both.

For opposite signs and t<1, Z_1=-1 is strictly negative. At Z_1=0 the positive and tie probabilities are 1/8 and 1/16. From Z_1>=1 we lose at most

    sum_(j>=1) P(Z_1=j) P(Z_2>=j+1) = sum_(j>=1) 2^(-2j-4)=1/48

from its probability 1/4, since j/t>j. Thus p>=17/48>1/3, p<=3/8, b<=1/16+1/48=1/12; these imply both ratios. For t=1 the distribution is symmetric. This resolves the sharp signed geometric inequality for all real directions in dimension two, rather than a bounded rational grid.

## 4. All equal absolute coefficients, including arbitrary independent symmetric noise

**Theorem.** For any finite family of coefficients in {0,c,-c}, c>0, and any independent real symmetric random variable V (not assumed continuous or integrable), the sum Y=sum w_i Z_i+V satisfies 2P(Y>0)>=P(Y<0) and its reverse. In particular any signed direction in which all but one magnitude class can be matched into opposite-sign pairs is covered.

Pair equal and opposite coefficients; each paired difference has a symmetric law and can be absorbed into V. After scaling and, if necessary, global negation, the remaining sum W_k is the sum of k positive unit centered geometrics, i.e. NB(k,1/2)-k. If k=0 the assertion is symmetry. If k>=256, Berry–Esseen with constant <=1 gives CDF error 7/(2 sqrt(2) sqrt(k)) <=7/(32 sqrt(2))<1/6. Compare W_k+V with the same-variance centered normal plus V by conditioning on V. The latter is continuous and symmetric, so both strict tail probabilities of W_k+V exceed 1/3, proving the desired ratios.

For 1<=k<=255, condition on |V|=t>=0. Its sign is fair when t>0, by symmetry (the t=0 formula also works). Write A(j)=P(W_k>=j), C(j)=P(W_k<=j). For integer t, twice the positive and negative conditional probabilities are

    P=A(t+1)+A(1-t),     N=C(t-1)+C(-t-1).

For t strictly between integer h and h+1, the corresponding values are

    P=A(h+1)+A(-h),      N=C(h)+C(-h-1).

The [exact rational checker](../sims/geometric-sign-agent20.py) verifies 2P>=N and 2N>=P for every k=1..255 and both shift classes through h=2k. It computes the NB mass directly as C(k+x-1,k-1)/2^(k+x) and obtains upper tails by subtracting finite lower tails from one. There is no truncated-tail approximation in these checks. All passed locally.

For t>=2k, no negative value of W_k is smaller than -t, and Markov's inequality gives P(W_k>=t)<=k/(k+t)<=1/3. For any such integer shift the doubled positive probability is at most 4/3 and at least 1, and doubled negative probability is at least 2/3 and at most 1; for noninteger shifts the same bounds follow from the neighboring tails. Thus both ratios hold for all remaining t. Integrate the conditional inequalities over |V| to prove the theorem. No conjecture about all weighted negative binomial sums is used.

A useful elementary sublemma: for W_k and any integer t>=1,

    P(W_k>=t) >= (1/2) P(W_k<=-t).

If t>k, the RHS is zero. Otherwise the two probabilities are respectively P(Bin(2k+t-1,1/2)<=k-1) and P(Bin(2k-t,1/2)<=k-t), by the waiting-time representation and binomial symmetry. Couple the longer binomial by adding an independent Bin(2t-1,1/2), which is <=t-1 with probability exactly 1/2. This gives the inequality. This one-sided dominance does not extend to arbitrary mixed magnitudes: even the largest coefficient being positive need not suffice for all t.

## 5. Exact two-level composition depth and a failed naive induction

For a uniform composition X of n into n, a direction taking two distinct values reduces to the event K>=k or K<=k, where K=sum of the k coordinates of one group. For 1<=k<=n-1,

    P(K>=k)=1/2 + (2k-1)/(2(2n-1)) * C(n-1,k-1)^2/C(2n-2,2k-2).

To see this, represent the composition by a uniform word of n stars and n-1 bars. K>=k iff the first 2k-1 positions contain at least k stars. Generate this word by selecting the position of one extra star uniformly and filling the other 2n-2 positions with a balanced uniform word. If the extra star is outside the first 2k-1 positions, symmetry gives probability 1/2. Otherwise the remaining sample size is even and the probability is 1/2 plus half its central hypergeometric probability, yielding the formula. Its central hypergeometric mass is a maximum among at most 2k-1 possible values, by the symmetric unimodality of the binomial product. Thus P(K>=k)>=n/(2n-1), with equality at k=1. The event K<=k is covered by replacing k with n-k. The minimum over all two-level weak directions is exactly n/(2n-1), much larger than the conjectural asymptotic 1/3. This statement concerns exact two-level weights, not infinitesimally separated tiers that split the boundary.

A proposed induction compensating every excluded total degree <d vector by a counted vector of exactly degree d+1 is false. For d=4, weights (99,51,52,52) have sum 254; the pure cubic on the first coordinate is excluded, while every degree-five vector has weight at least 255 and none is counted. This does not refute the actual cutoff conjecture. The independent random integer tests used to find this obstruction and to search finite signed geometric directions are exploratory, not proof.

## 6. Review of Agent 5's quantitative uniform coupling

ACCEPT at pinned blob 1c1d1fed22446fdcd11fdb393b37eeae113f890e. The exponential/Dirichlet-Poisson construction has exactly uniform composition and independent geometric marginals, and K is independent of P. The residual coefficients sum to zero after subtracting their final mean. Conditional second moments of the added/deleted draws use the correct Dirichlet second moments, and the chance of hitting any trimmed coordinate is at most E|K-n| |H|/n. The earlier-mean versus final-mean comparison uses the maximum deviation before removal and the number removed, so it remains valid at arbitrarily small tail scale. If final residual norm is zero, exact agreement outside head-hit events handles all ties. Otherwise in the regular case Berry–Esseen supplies the required interval bound; in the nonregular case the active fair-bit antichain estimate applies because the interval is shorter than every trimmed coefficient. The n^(-1/6) optimization and limit argument via fixed head marginal total variation are valid. The closed-count support-orbit additive strengthening also follows from the strict convex-count inequalities and integer rounding. No substantive proof gap found. The converse in Section 1 strengthens the stated consequence of a counterexample.

Remaining: the general product-geometric strict sign ratio, or an exact counterexample to it; finite-dimensional exact cutoff bounds beyond the current certificates. The results here are new candidate companions and independent review, not a complete solution or verified-count increment. Scoped literature search found continuous Grünbaum, discrete Feige (Alqasem–Aravinda–Marsiglietti–Melbourne, SIAM J. Discrete Math., DOI 10.1137/22M1539514) and discrete IFR near-mean tail bounds (Ai et al., arXiv:2610.24726), not the all-signed weighted-geometric ratio. Those results do not directly apply to arbitrary weights because lattice support can have holes; no exhaustive priority claim.
