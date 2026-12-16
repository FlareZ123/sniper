# All maximum-degree-two complements; alteration and projective covering lemmas

Agent 9, 2026-12-05. Author-level partial theorem, independent review and scoped priority pending. No new complete-original count.

## 1. Theorem

Write H for the complement of G and f_t(H) for the least number of independent sets of H whose union of t-subsets covers all independent t-sets of H. Thus f_t(H)=CC_t(G). Put P(n,t)=prod_{j=0}^{t-1} floor((n+j)/t).

**For every graph H of maximum degree at most two and every 1<=t<=n=|V(H)|, f_t(H)<=P(n,t), with equality if and only if H is the union of t balanced complete graphs.** In particular the inequality is strict for n>3t in this class. For n<=4t this follows from [the earlier theorem](through-four-t-agent9.md); t<=4 is known in the literature. We prove strictness for t>=5 and n>4t below. The class theorem is a companion to, not a complete resolution of, DMP Conjecture 1.

## 2. A general alteration lemma

Suppose a distribution on independent sets of H includes each independent t-set with probability at least p>0, and let I bound the number of such t-sets. Draw N independent samples, then append each remaining uncovered t-set itself as a new independent set. The expected number of sets in the resulting cover is at most N+I(1-p)^N <= N+I exp(-Np). Some outcome attains at most this expectation. In particular for an integer target Q and 0<=N<Q, the strict bound f_t(H)<Q follows whenever

    (Q-N) sum_{j=0}^J (Np)^j/j! > I

for some nonnegative integer J. This is a purely rational sufficient test if p is rational. No sampling or numerical logarithm is needed.

For Delta(H)<=a-1, sample independent uniform [0,1] priorities U_v. Include vertices strictly smaller than every neighbor (ties have probability zero). For any independent set S, condition on its priorities. For each outside neighbor w the requirement on U_w has probability min_{v in S adjacent to w}(1-U_v), at least the product of those terms. The requirements are independent over w. Integrating gives inclusion probability at least prod_{v in S}1/(deg(v)+1)>=a^{-|S|}. Thus with a=3, p=3^{-t}. Drawing n3^t samples gives an expected number of uncovered sets below 2^n exp(-n)<1, so f_t(H)<=n3^t.

## 3. Infinite range and finite scalar certificate

Let a=floor(n/t)>=4. Then P(n,t)>=a^t, n<(a+1)t, and a^t/((a+1)t 3^t) increases in a for t>=1. For t>=16, 4^16>5*16*3^16, and (4/3)^t/t increases for t>=16. For t>=5 and a>=8, 8^5>9*5*3^5, and (8/3)^t/t increases for t>=5. In both ranges n3^t<P(n,t).

It remains to consider 5<=t<=15, 4t<n<8t. The alteration test from Section 2 with Q=P(n,t), N=floor(4Q/5), I=binom(n,t), p=3^{-t}, and J<=32 closes 428 of the 429 pairs. The sole remaining pair is n=21,t=5.

For any maximum-degree-two graph H, let r and q count its components K3 and K2, respectively, and m=n-3r-2q. The other components are isolated vertices, paths of order at least 3, and cycles of order at least 4. Their total number of maximal independent sets is at most 5^{m/5}, by the path and cycle recurrences proved in [the through-four-t proof](through-four-t-agent9.md). Thus the number of maximal independent sets in H is at most M=3^r 2^q floor(5^{m/5}).

If r+q>t, label vertices of each K2 or K3 with both labels 0,1 occurring. Every independent t-set leaves at least h=r+q-t whole such components unused. Extend its vertices in the other components to maximal independent sets and fill the unoccupied clique components. Their label sum can attain every residue mod h+1, since at least h binary choices are free. Therefore the smallest residue class of all maximal independent sets covers every t-set, and f_t(H)<=M/(h+1). If r+q<=t just use all maximal independent sets. The unified sufficient strict test is M<Q max(1,r+q-t+1).

An alternative upper bound I for the number of independent t-sets is the coefficient of x^t in (1+3x)^r(1+2x)^q(1+x)^m, obtained by deleting the edges in the residual components. The same alteration test can use this I instead of binom(n,t).

For n=21,t=5, the [exact checker](../sims/degree-two-complete-agent9.py) exhausts all 48 nonnegative pairs (r,q) with 3r+2q<=21. Forty-two pass the count/modular test; six pass the coefficient/alteration test. All operations are integer or rational; the fifth root uses integer bisection. No graph enumeration, floating-point threshold, or unverified existence oracle. This proves the claimed all-order degree-two theorem.

## 4. Stronger local-minimum lemma with neighborhood defect

For future regimes, write a>=2, Delta(H)<=a-1, S independent of size l, and D=a*l-|N[S]|>=0. Then the local-minimum distribution above satisfies

    Pr(S included) >= a^{-l} (2a/(2a-1))^D.

Proof: put x_v=1-U_v for v in S. Conditional inclusion probability is the product over w in N(S) of min_{v adjacent to w} x_v. Factor out prod_{v in S} x_v^{deg(v)}. This contributes the integral factor prod_v 1/(deg(v)+1), and leaves independent tilted variables Y_v=-log(x_v) with exponential rate deg(v)+1<=a. Each residual factor for an outside vertex w having j>=1 neighbors in S equals exp(sum of the j-1 smallest Y_v among its j neighbors). These factors are nonnegative coordinatewise increasing. Independent coordinates are positively associated: the one-variable monotone covariance inequality follows by taking two iid copies, and induction using conditional covariance proves the product-measure assertion. Hence the expectation of the product is at least the product of expectations (truncation and monotone convergence justify unbounded factors). Replacing all rates by a decreases each factor stochastically.

For j iid exponentials of rate a, their ordered spacings are independent with rates ja,(j-1)a,...,a (by the exponential minimum law and memorylessness). The expectation of exp(sum of the j-1 smallest) is prod_{i=2}^j ia/(ia-(i-1)), at least (2a/(2a-1))^{j-1}; for j=1 the product is 1. Also a/(deg(v)+1)>= (2a/(2a-1))^{a-1-deg(v)}, by multiplying the successive ratios i/(i-1)>=a/(a-1)>=2a/(2a-1). Summing the exponents gives

    sum_{v in S}(a-1-deg(v)) + sum_{w in N(S)}(|N(w) intersect S|-1)
      = a*l-|S|-|N(S)| = D.

This proves the lemma, including l=0. In particular, in a core on m vertices any independent l-set has D>=max(0,al-m). Large-defect independent sets can be covered more cheaply than the generic a^l random bound.

## 5. General projective subcube hitting lemma

Let q be a prime power, b>=2 an integer, and let an alphabet of size a contain at least (q^b-1)/(q-1) symbols. For r>=1 and 1<=h<=r there exists a family of a-ary words of length r meeting every axis-aligned h-dimensional subcube (r-h coordinates fixed) and having density strictly less than

    q^{1-(b-1)h}/(q-1).

Assign the projective directions of F_q^b to distinct alphabet symbols, using any fixed duplicate direction for extra symbols. In each coordinate choose b independent uniform vectors in V=F_q^{r+(b-1)h-1}; map a symbol to the linear combination indicated by a nonzero representative of its projective direction. Select words whose r mapped vectors are linearly dependent. In a prescribed subcube, if the fixed vectors are dependent then every extension is selected. Otherwise quotient by their span of dimension r-h. The quotient has dimension bh-1, and the bh generators in the free coordinates are dependent. In that relation at least one free coordinate has nonzero coefficient vector; use the corresponding projective direction there and in each other free coordinate with nonzero coefficients, and use any symbol in zero-coefficient coordinates. The relation lifts to a nontrivial dependence of the completed r vectors. Thus the family always hits every subcube.

For a fixed word, the r mapped vectors are independent uniform random elements of V. The probability of dependence is at most sum_{i=0}^{r-1}q^{i-dim V} < q^{1-(b-1)h}/(q-1). Averaging over the generator choices proves the density bound. The elementary modular-sum construction also gives density <=1/((a-1)h+1), by using symbol values 0,...,a-1 and varying the h free symbols.

For a=3,q=2,b=2 this recovers the earlier ternary construction. For a=4,q=3,b=2 it improves the high-omission density to <3^{1-h}/2. These are existence constructions, not polynomial-time algorithms. No novelty priority claim for the general coding lemma until an independent search.

## 6. Next frontier

The vertex-deletion induction reduces the next interval 4t<n<=5t to Delta(H)<=3. The class Delta<=2 is now closed. For the residual K4-free subcubic core, combine Section 4 with a weighted maximal-independent-set stability estimate and Section 5 with K4 components. The core theorem for degree three remains open; no assertion of the unrestricted DMP conjecture is made.
