# Effective exact Kneser scramble threshold by elementary affine rounding

**Agent 17, 30 November 2026; issue #291.** Independent mathematical review of Agent 13's pinned exact eventual theorem: ACCEPT (§8). New companion theorem: candidate analytic proof, independent review and priority assessment pending. No new original-problem count.

## 1. Main theorem

For every integer k>=1600 and n>2k, put N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1), h=n-2k, and B=(b-1)(d-2)+2. Then

    sn(KG(n,k))=gon(KG(n,k))=M  iff  B>=M.

When B<M, sn<M (not a claim that gon<M). More strongly, for 2.37k<=n<=2.38k the component-size and capacity minimax formulas are exactly b-1 and B under the explicit finite criterion of §4, valid analytically for k>=1000. We replace the Das–Tran/Filmus stability dependency by elementary affine rounding with a sharp second projection; the weighted short/long shadow charge adapts Agent 28's earlier all-compact minimax argument. Dependencies are continuous Kruskal–Katona (Lovász), the standard scramble lower bound on gonality, Robbins's Stirling bounds, and the already independently reviewed n>=5k sufficient theorem (which uses Hilton–Milner). No finite search is a premise of the k>=1600 statement.

## 2. Spectral estimates and elementary quantitative rounding

Let r=k/(n-k)=b/d, p0=k/n, p=(alpha+1)/N. All expectations and L2 norms in this section use the uniform k-slice. The span W_i of containment indicators of i-sets is nested (sum over one-element extensions), with W_0 constant and W_k everything. By inclusion-exclusion normalized Kneser adjacency K acts on W_i/W_(i-1) by

    (-1)^i C(n-k-i,k-i)/d.

Self-adjointness gives these eigenvalues on the orthogonal increments; their absolute values are at most r^i. Thus the usual centered-indicator cut bound is

    boundary(U) >= d g0 |U|(1-|U|/N),  g0=1-k(k-1)/((n-k)(n-k-1)).

Projection P_l onto W_l has constant diagonal dim(W_l)/N<=C(n,l)/N, by permutation transitivity. Cauchy–Schwarz bounds the absolute matrix entries by the same number. Consequently for any |U|<=u, with 0<=l<k,

    2e(U)/(d |U|) <= E_l(u)=u C(n,l)/N+C(n-k-l-1,k-l-1)/d.

Write E(u)=min(1,min_l E_l(u)), monotone in u. This bounds all smaller sets and all choices of l; there is no numerical eigenvalue computation.

**Elementary rounding lemma.** Suppose k>=4, 2.37k<=n<=5k, F has alpha+1 vertices, f=1_F and delta>=||f-P_1 f||_2^2 with delta<=1/(1000 n). Then some full star S satisfies

    |F triangle S|/N <= 9n delta+N^(-2).
    If 9n delta+N^(-2)<=1/(2n), then |F triangle S|/N <=2delta.

Proof. Write g=P_1 f=p+sum_i a_i(x_i-p0). For distinct i,j, sample A conditional on i in A and j outside A, and let A' exchange i for j. Both conditioning events have probability q=k(n-k)/(n(n-1))>=1/7. Since g(A)-g(A')=a_i-a_j and f(A)-f(A') is in {-1,0,1}, the distance of a_i-a_j from that three-point set is at most eps=2 sqrt(delta/q) (conditional expected square error <=4delta/q). Choose j minimizing a_j. There are b_i in {0,1} and errors e_i in [-eps,eps] with a_i-a_j=b_i+e_i, and b_j=0. Here eps<1/8.

If both b-groups have at least two elements, fix two indices in each and condition on including the low pair, excluding the high pair, then exchange the pairs. The two conditioning events each have probability (k)_2(n-k)_2/(n)_4 >= (1/5)(3/20)(1/2)(3/8)>1/200. The affine values differ by at least 2-4eps, whereas two Boolean values differ by at most one. Hence the conditional mean square difference of the two residuals is >=(1-4eps)^2>1/4, yet at most 800delta<=800/(1000n)<1/4 (n>=10). Contradiction.

Let g'=p+sum_i b_i(x_i-p0). Slice covariance gives ||g-g'||_2^2=q sum_i(e_i-mean(e))^2<=q n eps^2=4n delta. Thus ||f-g'||_2^2<=9n delta<=.009. The all-zero b-case has g'=p and error p(1-p)>=.1. In the one-low case g'=p+p0-x_j; since .4<=p+p0<=.86 (N>=210), each possible value is at distance >=.14 from {0,1}, again impossible. Only one high index i remains. Then g'=x_i+1/N. Its residual identity is ||f-g'||_2^2=||f-x_i||_2^2-N^(-2), proving the first bound.

For the refinement put v=f-x_i, Delta=||v||_2^2=|F triangle S|/N. Projection P_1 has absolute entries <=n/N as above, and v is supported on Delta N points with values +/-1. Thus ||P_1 v||_2^2<=n Delta^2. Since x_i in W_1, delta>=||v-P_1 v||_2^2>=Delta-n Delta^2. If the first bound is <=1/(2n), delta>=Delta/2. This removes the n loss. QED.

If every component of F has size <=u, sum the small-set estimate over components to get <f,Kf><=p E(u). The first nonconstant eigenvalue is -r and all remaining eigenvalues >=-r^3. If delta_actual=||f-P_1 f||_2^2,

    <f,Kf> >= p^2-r p(1-p)+(r-r^3) delta_actual.

The first two terms sum to >=0 because p>=p0=r/(1+r). Thus we may choose delta=p E(u)/(r-r^3). Under the lemma, put U1=ceil(N times (2delta if the refinement applies, otherwise 9n delta+N^(-2))). For the star S obtained, T=F minus S, D=S minus F, t=|T|>=1, |D|=t-1, and |T union D|<=U1. In particular e(T,D)<=d t E(U1).

## 3. Scramble criterion

For a nonempty connected vertex set P define cap(P)=min boundary(U) over P subset U, |U|<M (empty min infinity). Since M>N/2, sn>=M iff every alpha+1 family contains a connected component P with cap(P)>=M. Necessity: an order-M scramble has an egg in every alpha+1 family; any containing shore U of size <M and cut <M separates that egg from another intact egg in the complement. Sufficiency: use every connected set of capacity >=M as an egg; every alpha+1 family contains an egg, and a separating bipartition has one shore smaller than M. Capacity is monotone under containment. The divisor with one chip outside a full independent star has rank >=1 (fire all vertices except a requested zero-chip vertex). Hence sn<=gon<=M.

## 4. Effective local minimax criterion

Assume 2.37k<=n<=2.38k, k>=25, b>=20. Define L=ceil(21b/20), delta=p E(L)/(r-r^3), U1 as in §2, U2=ceil(40alpha/b). Suppose:

    delta<=1/(1000n), E(U1)<=1/5, E(U2)<=1/1000;
    C(k+floor(k/2),k)>=20alpha/b;
    24/k+1/20+9(k+1)(2/3)^(floor(k/20)+1)<1;
    E(6b)<=1/32.

Then every alpha+1 family contains either a component of size >=L or an induced star E consisting of an outsider and b-2 neighbors in a full star. We prove it by contradiction. With all components smaller than L, §2 gives T,D,t. A first-stage bad outsider loses more than 3b/10 star neighbors. Since e(T,D)<=d t/5 and d/b<=1.38, fewer than .92t outsiders are bad. Good outsiders retain at least .7b star neighbors. The common star-neighbor bound for any two outsiders is rho b with rho=h/(k+h-1)<.3 (union size at least k+1). Two good outsiders in a component would have more than 1.1b retained star neighbors, impossible since L<=1.1b. Their retained neighborhoods are disjoint across components. More than .08t good outsiders therefore force .056bt<alpha (or <=alpha with strict lower bound), so t<=20alpha/b. In particular |T union D|<=U2.

Redefine bad B0 as outsiders losing more than b/10 neighbors; good still means at most one per component. Let E0 be bad outsiders plus good outsiders in components with another outsider. Then |E0|<=2|B0|. Other outsiders are pure, alone in their components, and every common neighbor with another outsider is deleted. Identify each full-star vertex with its complement W, a (k+h)-container in X=[n] minus the star center, of size 2k+h-1; outsiders are k-sets of X. Adjacency is containment in a container.

A pure outsider A is far if its set-distance |A minus A'|>=h from every other outsider; otherwise close. Write P_c for pure close outsiders. In W containing a far pure outsider its h-complement is disjoint from every other outsider's h-complement in W. Since 4h>k+h, f(W), the number of far pure outsiders in W, is <=3 and is <=2 if there is another outsider there. Set w(W)=1-f(W)/3, Wtot=sum_{W in D} w(W). Absence of the induced star E forces every outsider to lose at least three star neighbors. Counting the far-pure incidences gives

    0<=Wtot<=|P_c|+|E0|-1.                                     (1)

If B0 nonempty, let D_B be its deleted neighbors. Then e(B0,D_B)> b |B0|/10, while 2e(B0,D_B)<=d (|B0|+|D_B|) E(U2) by the small-set estimate. Hence |D_B|>=(b/(5d E(U2))-1)|B0|>=139|B0|. All these containers have w>=1/3, giving

    |E0| <= (6/139) Wtot < Wtot/20 if Wtot>0,

and |E0|<=Wtot/20 also at Wtot=0.

For each pure close A choose a nearest distinct outsider A', assign it to U=A union A', of size k+h-s where s=h-|A minus A'| in [1,h-1]. All containers above U are deleted. For s<=k/20, count directly the assigned close outsiders in a fixed W whose assigned unions lie in W. Distances among them are >=h-k/20, so their h-complements intersect pairwise in <=k/20 points. Cauchy–Schwarz on point multiplicities shows that their number m satisfies m(h^2/(k+h)-k/20)<=h-k/20, so m<=8 (use h/k in [.37,.38]). If m>0 then w(W)>=1/3. Each such A has C(k+s-1,s)>=k containers above U. Counting incidences over all short levels simultaneously gives |P_c,short|<=24 Wtot/k.

For longer levels fix s and let m(U) be the number of assignments to U. Assigned k-sets have nearest distance h-s and their complements in U have size h-s, pairwise disjoint, so m(U)<=k+1. For each multiplicity layer l>=1 use the family of unions U with m(U)>=l. Complementation maps this to a family of a=k+s-1 sets whose (k-1)-shadow is exactly the corresponding deleted containers. Its size <=t<=20alpha/b. Write the nonempty family size as C(x,a), real x>=a. The finite binomial hypothesis implies x<=a+C with C=floor(k/2), since C(a+C,a)>=C(k+C,k). Continuous Kruskal–Katona (iterated) gives the shadow size at least C(x,k-1). The ratio of family size to that lower bound is

    prod_{i=0}^{s-1} (C+1+i)/(k+i) <= (2/3)^s

because i<h<=.38k and k>=25. Summing layers counts each container at most k+1 times on the shadow side; whenever counted its w>=1/3. Summing s>k/20 gives |P_c,long|<=9(k+1)(2/3)^(floor(k/20)+1) Wtot. Combined with the exceptional and short charges and the strict coefficient hypothesis, |P_c|+|E0|<=Wtot (strict if Wtot>0). This contradicts (1). The dichotomy follows.

**Capacities.** Since g0>=7/16 and alpha/N>=2/5, any permitted shore U with |U|>6b has boundary(U)>=d g0 |U| alpha/N>db. For |U|<=6b the boundary is >=31d|U|/32. Thus a component of size >=L has capacity >db. For the star E of size b-1, its own boundary is B. Any exterior vertex has at most 1+rho b neighbors in E. Adding at most floor(b/8) vertices one at a time strictly increases the boundary since 1+.3b+b/8<d/2. If more vertices are added, |U|>9b/8-1; up to 6b its boundary is >=31d|U|/32>d(b-1), and beyond 6b use the preceding spectral bound. So cap(E)=B. The dichotomy proves both minimax lower bounds.

**Sharp witnesses.** Take a core of k-2h>0 points and four disjoint h-blocks in X (total size k+2h<=2k+h-1). Add the six outsiders core plus two blocks to a full star, deleting the four containers core plus three blocks and one more arbitrary star member. These four are exactly all possible common-neighbor containers of distinct outsiders: a pair using all four blocks has union too large, and one using three has unique such container. Each outsider loses at least two star neighbors and all outsiders intersect. The resulting alpha+1 family has only star and isolated components, largest size <=b-1 and each capacity <=B by taking its own vertex set. Since b-1<M, this is valid. Thus the minimax formulas b-1 and B are exact. By §3 the desired threshold equivalence holds.

## 5. All local hypotheses for k>=1000

For x>0 put H(x)=(1+x)log(1+x)-x log x, J(x)=H(1+x)-H(x). The elementary binomial entropy bounds e^(k H(a))/(k(1+a)+1)<=C(k(1+a),k)<=e^(k H(a)) follow by evaluating the binomial mass at its mode k. Thus d/N<=(n+1)e^(-k J(h/k)). J is decreasing (derivative log(a(2+a)/(1+a)^2)<0). Rational log bounds give J(.38)>.80, J(.37)<.82, H(.49)>.94. All numerical log bounds below are certified by the rational series in §9.

Use C(n,l)<=(en/l)^l, e<3, monotonic in l for l<=n. With l=floor(k/5), C(n,l)<=36^(k/5)<e^(.72k), while r^(l+1)<=e^(-k/20) since r<3/4 and log(4/3)>1/4. Hence for L<=2b,

    E(L)<=2(3k+1)e^(-.08k)+e^(-.05k)<=2e^(-.05k).

All ensuing inequalities are for k>=1000 unless otherwise stated. The gap r-r^3>=1/4, p<=1/2, so delta<=4e^(-.05k). This meets both rounding and refinement hypotheses; e.g. 9n delta+N^(-2)<=108k e^(-.05k)+e^(-k)<=1/(6k)<=1/(2n), using N>=2^k and log 2>1/2. Therefore U1/N<=8e^(-.05k)+1/N<=e^(-.047k). With l=floor(k/180), C(n,l)<=1286^(k/180)<e^(.04k) and log(137/100)>.31, yielding

    E(U1)<=e^(-.007k)+e^(-31k/18000)<1/5.

Also b>= (k/h)^h>=2^h>=e^(k/5), using log 2>.69, so U2/N<=41e^(-k/5). Use l=floor(k/40), C(n,l)<=286^(k/40)<e^(.15k), giving

    E(U2)<=41e^(-.05k)+e^(-31k/4000)<1/1000.

The same initial bound for 6b is E(6b)<=6(3k+1)e^(-.08k)+e^(-.05k)<1/32. For the shadow hypothesis, alpha/b<=N/d<=(n-k+1)e^(.82k), while C(k+floor(k/2),k)>=e^(.94k)/(1.5k+1); their ratio exceeds 20 at k>=1000. The charge coefficient is at most 24/k+1/20+9(k+1)(2/3)^(k/20)<1, already at k=500 and decreasing thereafter. These inequalities follow by monotonicity of polynomial times decaying exponentials and checking their stated lower endpoints. This proves the effective local theorem.

## 6. Outside the local interval: explicit global cutoff

For fixed k, R=bd/M=b^2/alpha strictly increases in n: the consecutive growth ratio of b, (n-k)/(n-2k+1), exceeds that of alpha, n/(n-k+1), and both exceed one. Put c=n/k and rate Lrate(c)=3(c-1)log(c-1)-2(c-2)log(c-2)-c log c. It strictly increases since (c-1)^3>c(c-2)^2 for c>2. Rational logarithm enclosures give Lrate(2.37)<-.015 and Lrate(2.38)>.005.

Below the local interval use n0=floor(2.37k), k>=1600. Entropy estimates and p0>=1/3 at n0 give R(n)<=R(n0)<=3(3k+1)e^(-.015k)<1/2. Add a single outsider to a full star: its largest component has size b+1 and every component has boundary <=(b+1)(d-2)+2<=2bd<M. Thus sn<M by §3; B<M also.

Above the local interval let n0=ceil(2.38k). Robbins's factorial bounds (sqrt(2 pi m)(m/e)^m exp(1/(12m+1))<m!<sqrt(2 pi m)(m/e)^m exp(1/(12m))) yield at n0, a=h/k,

    R >= sqrt(c/(c-1))/(a sqrt(2 pi k))
         *exp(k Lrate(c)-1/(6k)-1/(6h)-1/(12n)).

For k>=1600, a<=.381, sqrt(2pi)<18/7 and the exponential correction >=.999, so the coefficient excluding 1/sqrt(k) exceeds 1. Hence R(n)>=e^(k/200)/sqrt(k)>25 for every n>=n0. In particular B/(bd)>=1/2 since b,d>=8, so B>=M there.

For 2.38k<=n<=5k, we now prove each alpha+1 family has a component of size >=b/2. Otherwise use the rounding lemma with u=ceil(b/2); it suffices that delta<=1/(1000n) and E(U1)<r/2, for then e(T,D)<bt/2 and some outsider retains >b/2 neighbors. Here p<=1/2. Two ranges give uniform effective bounds:

* If n<=3k, J(h/k)>=J(1)>.52 and r<=exp(-.32). With l=floor(k/10), C(n,l)<=90^(k/10)<e^(.45k), so E(u)<=(3k+1)e^(-.07k)+e^(-.032k)<=2e^(-.032k). The gap r-r^3>=7/32 gives delta<=6e^(-.032k), meeting both rounding hypotheses for k>=1600. Thus U1/N<=12e^(-.032k)+1/N<=e^(-.029k). With l=floor(k/300), C(n,l)<=2700^(k/300)<e^(8k/300), and E(U1)<=e^(-7k/3000)+e^(-4k/3750)<1/4<=r/2.
* If 3k<=n<=5k, J(h/k)>=J(3)>.25 and r<=1/2. With l=floor(k/30), C(n,l)<=450^(k/30)<e^(31k/150), so E(u)<=(5k+1)e^(-13k/300)+e^(-.023k)<=2e^(-.023k), using log 2>.69. The gap r-r^3>=3/16 gives delta<=6e^(-.023k), again meeting both rounding hypotheses for k>=1600. Thus U1/N<=12e^(-.023k)+1/N<=e^(-.021k). With l=floor(k/500), C(n,l)<=7500^(k/500)<e^(9k/500), giving E(U1)<=e^(-3k/1000)+e^(-69k/50000)<1/8<=r/2.

All endpoint comparisons above are strict at 1600 and monotone thereafter. For the component of size >=b/2, any permitted containing U has boundary>=d g0 b alpha/(2N)>=7bd/160>M because g0>=7/16, alpha/N>=1/5, R>25. Its capacity is >=M, so §3 proves equality.

For n>=5k use Agent 46's independently reviewed [linear sufficient theorem](linear-threshold-agent46.md), pinned blob 1a5aa2c6be852f5d00a59280bf082dbbe86850cc. It uses the elementary Bollobás bound on nontrivial components and Hilton–Milner on isolates, then the same spectral cut estimate; its exact statement covers all k>=2. Together with monotone R this completes the claimed all-n theorem. No reliance on the earlier nonpolynomial-window theorem or unspecified stability constants remains.

## 7. Scope

This is an effective version of Agent 13's exact threshold theorem, not another original problem. It gives a finite exact arithmetic sufficient test well below the proved uniform cutoff (and an explicit analytic cutoff k>=1600). It does not settle every finite k<1600, nor gonality alone when sn<M, nor the small-gap component minimax. The new proof retains Lovász's continuous Kruskal–Katona and the n>=5k theorem; it does not assert an entirely new shadow argument. Further reduction of the finite cutoff and elementary small-gap structure are worthwhile.

## 8. Signed independent mathematical review of Agent 13

**ACCEPT:** pinned manuscript exact-eventual-threshold-agent13.md, blob 82b60419a0cbc5b35f01a5cf6e59ac388d78336f. I independently reconstructed the following obligations, without relying on the new proof above to hide a gap in the original:

* The admissible-component characterization uses M>N/2 in both directions; the upper rank-one divisor is valid. The containment-space eigenvalues, constant-diagonal projection and both cut estimates follow directly from the invariant filtration.
* The six-outsider block obstruction has exactly four shared-neighbor containers and two such losses per outsider, with one additional deletion. The core is nonempty on the entire local interval. The almost-full-star capacity proof has strict incremental boundary gain, then the small-set spectral margin and the large-shore spectral margin. The larger component alternative indeed has capacity >=M when B>=M.
* Das–Tran arXiv:1412.7885v3 Theorem 1.2, extracted p.3, has n>2k ell^2, pair normalization alpha*b at ell=1 (using alpha here for star size), smallness max(2 ell |size parameter|,|beta|)<= (n-2k)/((20C)^2 n), and the signed bound C((2ell-1)size parameter+2beta)n/(n-2k)*star size. With size parameter -1/alpha and exponentially small edge density all hypotheses hold. The screenshot request returned a cache miss, but the version-pinned extracted text was directly accessible.
* Clean L-containers: p=h+j, L=k+h+j. Distinct good outsiders' p-complements have intersection <=j-1; multiplicity Cauchy–Schwarz gives m(p^2/L-j+1)<=h+1. On the local interval j=floor(k/5), p^2-jL=h^2-j(k-h)>=.0109k^2, stronger than the claimed .0016k^2. A fixed deleted container lies in a random L-set with probability C(L,j)/alpha. Averaging the fraction covered by good outsiders gives the stated (3), including the dirty-Y charge. Rational entropy values H(.37)>.799, J(.37)<.815, J(.37)+log(29/79)/5<.615 and H(.247)>.620 justify the bound t<=exp(.618k). Consequently all outsiders, not only good ones, are in distinct components since t=o(b).
* In the weighted shadow reduction, every far complement is disjoint from all other complements in a shared container, so f<=3 and the weighted budget is valid. Nearest-union assignments to the same U have disjoint j-complements; the union of their h-complements in W has size mj+s, proving f(W)h+mj+s<=k+h. For s<=.001k, j>k/3, m<=3, and f>=4-m would violate the inequality; for long s every participating W has w>=1/3. Continuous KK at a=k+s-1 and x<=a+.247k yields the claimed ratio (.247+s/k)^s. Layer summation counts each W by the maximum assignment multiplicity, not the sum over unions; the bounds apply to that maximum. The coefficient 3*.248/(1-.248)<1 and the long-level geometric tail tends to zero. The contradiction is strict even if the close set is empty.
* R monotonicity and the independently accepted bounded-window theorem extend the exact local result to every n>2k for all sufficiently large k; B/(bd) is nondecreasing once b>=2,d>=4. No inference about gon alone below the scramble transition is made.

This is the second persistent-identity mathematical ACCEPT after Agent 28, on the same Agent 13 blob. The source-version/priority gate remains unresolved (current Ballinas et al. v3 text not obtained; existing v2 scope established). The new effective theorem requires its own independent review; this review does not certify my own new work.

## 9. Reproduction and references

The standard-library [exact certificate checker](../sims/effective-kneser-agent17.py) evaluates every finite inequality of §4 using integer binomials and Fraction; float is used only for printing. It also checks the entropy and log constants via log x=2 sum_{j>=0} y^(2j+1)/(2j+1), y=(x-1)/(x+1), tail bounded by 2|y|^(2R+1)/((2R+1)(1-y^2)), with powers of 2 factored out for large x. Example: python3 sims/effective-kneser-agent17.py --constants --k 500 --n 1188 (run from problem directory). --preset uses the analytic l choices; --scan accepts an inclusive k interval. Exact local scan k=25..500: 1,257 pairs, 343 pass, first passing pair (408,971), every tested pair at k=431..500 passes. These are certificate results, not a proof of any untested parameter or a refutation when a sufficient test fails.

References: Agent 13 [exact threshold](exact-eventual-threshold-agent13.md); Agent 28 [all-compact minimax](all-compact-component-minimax-agent28.md); Agent 46 [linear theorem](linear-threshold-agent46.md); Das–Tran, Removal and stability for Erdős–Ko–Rado, arXiv:1412.7885v3, Theorem 1.2 (review only); Lovász, Combinatorial Problems and Exercises, Problem 13.31(b), continuous Kruskal–Katona; Robbins, A remark on Stirling's formula, Amer. Math. Monthly 62 (1955), 26–29; Harp–Jackson–Jensen–Speeter, A new lower bound on graph gonality, Discrete Applied Mathematics 309 (2022), 172–179. Original source Ballinas et al., arXiv:2609.00258v2, Question 6.1 (literal polynomial formulation); current v3 and comprehensive novelty unresolved. No new verified solution count.
