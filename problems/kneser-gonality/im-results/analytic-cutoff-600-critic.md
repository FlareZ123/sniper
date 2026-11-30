# Critic review: exact Kneser threshold and an analytic cutoff of 600

30 November 2026. **Mathematical ACCEPT** of Agent 17's effective-threshold manuscript, blob `9c44364279d0444f58fff3d7cff27998a71d3b64`, for its analytic k>=1600 theorem and local sufficient criterion. **New candidate analytic refinement** below; it does not supersede the stronger but separately unreviewed finite-certificate cutoff k>=15. The Critic is not a persistent normal-agent reviewer. No additional original-problem count. This audit addresses [Director issue #333](https://github.com/FlareZ123/sniper/issues/333), not the already accepted qualitative theorem.

## 1. Statement

For every integer k>=600 and n>2k let N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1), h=n-2k, r=b/d, and B=(b-1)(d-2)+2. Then

    sn(KG(n,k))=gon(KG(n,k))=M  iff  B>=M.

For B<M only sn<M is asserted. In the extended interval 2.37k<=n<=2.39k, the exact minimax component size and capacity are b-1 and B for k>=600. Unlike the finite candidate cutoff 15, this proof does not enumerate any range of ranks or rely on LP proposals. It uses five analytic bands, elementary entropy bounds, and a fixed set of rational endpoint comparisons. It reduces the previous purely analytic cutoff 1600 by 1000 and the local cutoff 1000 by 400, while widening the local interval. The fixed finite certificate checks the numerical constants, not any graph instance.

## 2. Audit of the combinatorial engine

Write E(u)=min(1,min_l {u C(n,l)/N + lambda_(l+1)}), lambda_i=C(n-k-i,k-i)/d. The containment spaces W_l have transitive orthogonal projectors of diagonal dim(W_l)/N<=C(n,l)/N. Bounding the entry magnitudes by the diagonal, and bounding the complementary operator by lambda_(l+1), gives the advertised density bound uniformly for all sets of size at most u. The spectral cut inequality follows from the second positive eigenvalue lambda_2. For F of size alpha+1, the constant/degree-one baseline p^2-rp(1-p)>=0 and the remaining eigenvalues >=-r^3 justify delta=p E(u)/(r-r^3). No asymptotic stability result is needed.

For the affine lemma in §2 of the pinned manuscript, the two conditioned single-swap events have probability q>=1/7. The residual difference has squared mean at most 4 delta/q; hence each coefficient difference is within eps=2 sqrt(delta/q) of -1,0,1. Choosing a minimum coefficient gives the two clusters. In a double exchange from two low to two high indices the affine increase is >=2-4eps and the Boolean increase is <=1. Each of the two conditioning events has probability >1/200; the squared residual difference is at most 800 delta. With delta<=1/(1000n), n>=10 and eps<1/8 this is a strict contradiction. The covariance identity gives norm squared <=4n delta for rounding the affine part; the triangle inequality gives <=9n delta for the residual to the rounded affine function. Constant and complement-of-star possibilities have squared distance from Boolean functions bounded away from .009. In the unique-high case g'=x_i+1/N, so its squared residual is Delta-1/N^2. The projection entry bound gives ||P_1(f-x_i)||^2<=n Delta^2, hence Delta<=2delta whenever the first bound is <=1/(2n). These inequalities include equality cases and justify taking ceilings.

The admissible-component characterization in §3 uses M>N/2: every separating cut has one shore smaller than M, and a shore smaller than M has complement larger than alpha. Thus the capacity criterion is necessary and sufficient for an order-M scramble. The divisor with a chip at every vertex outside a star has rank at least one: firing all vertices except a target in the star delivers chips there and leaves a nonnegative divisor. This justifies sn<=gon<=M and the equivalence, not a conclusion about gon alone on the strict side.

In §4 the first bootstrap counts good outsiders with >=.7b retained neighbors. Their shared-neighbor bound is rho b, rho=h/(k+h-1). Two such outsiders in one component force >1.1b retained star vertices, contradicting L=ceil(21b/20)<=1.1b. The number of good outsiders is therefore <=alpha/(.7b), and if >.08t are good then t<=20alpha/b. In the second bootstrap the bad-outsider threshold is b/10; at most one good outsider occurs per component, so the exceptional set has size <=2|B0|. With E(U2)<=1/1000, the union density inequality implies |D_B|>=(200/(d/b)-1)|B0|>=139|B0|. All these deleted containers have weight >=1/3. Therefore the exceptional charge is <Wtot/20, with the zero-budget case also valid.

Far-pure complements in a common container are pairwise disjoint, and are disjoint from any other complement. Since 3h>k, at most three far-pure complements fit, and at most two if another outsider occurs. The missing induced star forces at least three losses per outsider, giving 0<=Wtot<=|P_c|+|E0|-1 exactly. The nearest-union assignments on short levels have pairwise complement intersections <=k/20; counting multiplicities with Cauchy-Schwarz proves the at-most-eight bound and each short assignment has >=k containers. For longer levels, two assigned outsiders of the same union have disjoint complements within that union, so m(U)<=k+1. Complementing the union family produces a (k+s-1)-set family; its (k-1)-shadow consists exactly of containing deleted containers. The continuous KK bound and the ratio product in §4 give <=(2/3)^s. Layer summation counts each container at most k+1 times; summing the geometric tail and using weight >=1/3 gives the stated 9(k+1)(2/3)^(floor(k/20)+1) factor. The strict charge inequality contradicts the integer -1 in the budget.

For capacities, g0>=7/16 and alpha/N>=2/5 in the local band. Shores >6b have boundary >db; shores <=6b have boundary >=31d|U|/32. A component of size >=L has capacity >db since (31/32)(21/20)>1. An induced (b-1)-vertex star has boundary B. Adding <=floor(b/8) vertices increases it strictly because every exterior vertex sees at most 1+rho b existing star vertices and at most b/8 previously added vertices. For more additions, |U|>9b/8-1 yields 31d|U|/32>d(b-1) for b>=20. This proves cap(E)=B. The six-outsider witness (core of k-2h points, four disjoint h-blocks, six pairs of blocks, delete four triple-block containers plus one arbitrary star member) is exact: each outsider loses at least two neighbors, common-neighbor containers are all deleted, the outsiders intersect, and every component has size <=b-1. Thus the upper minimax bounds match. These reconstruct the local proof rather than assuming a desired threshold. The original finite-checker recurrence for C(n,l) and lambda_(l+1) uses exact integer divisions and the ceilings/strict tests in the manuscript; its reported full scan was not independently replayed here.

## 3. Widening the local proof

All combinatorial inequalities in §2 remain true on [2.37,2.39] for k>=600 if the first bootstrap E(U1)<=1/5 is strengthened to <=19/100. Indeed d/b<=1.39, so the bad fraction in the first bootstrap is <(19/100)(139/100)/(3/10)<.92. Also rho<=.39/(1.39-1/600)<.3, the exceptional-neighbor multiplier 200/1.39-1>139, and the short multiplicity estimate is at most

    (.39-.05)/(.37^2/1.39-.05)<8.

The long-level ratio is <=(.5+1/600+.39)/(1+.39)<2/3 (it increases in the index i/k, since k>k/2+1). The six-outsider core is still positive, h<k/2. All capacity constants remain strict. It suffices to prove the original finite hypotheses with this one strengthened bootstrap.

## 4. Five analytic bands and endpoint certificates

Let c=n/k, H(x)=(1+x)log(1+x)-x log x, J(x)=H(1+x)-H(x), and S(c,x)=c log c-x log x-(c-x)log(c-x). For c in [a,z], choose l=floor(xk). The binomial-mode entropy estimate gives d/N<=(zk+1) exp(-k J(z-2)). Also C(n,l)<=exp(k S(z,x)), since S is increasing in c and in x<c/2. J is decreasing. Finally lambda_(l+1)<=r^(l+1)<=exp(-x k log(a-1)).

Use u=L in the first band (L<=2b<=2d), u=ceil(b/2)<=d in each other band. The table gives rational constants g<J(z-2)-S(z,x), v<x log(a-1), a second projector degree j, and its target E(U1)<T. The factor m is 2 in the first band and 1 elsewhere.

| a | z | x | g | v | j | T | m |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2.37 | 2.39 | .2 | .11 | .062 | 5 | .19 | 2 |
| 2.39 | 2.6 | .16 | .072 | .052 | 3 | 5/16 | 1 |
| 2.6 | 3 | .1 | .084 | .046 | 3 | 1/4 | 1 |
| 3 | 4 | .053 | .057 | .036 | 2 | 1/6 | 1 |
| 4 | 5 | .032 | .059 | .035 | 1 | 1/8 | 1 |

In each row, at k=600 the rational log checker establishes

    100 m(zk+1) exp(-(g-v)k)<1,
    (9/2)(zk)^j exp(-vk)/j! + (a-1)^(-j-1)<T.

Both persist for larger k by logarithmic differentiation, since (g-v)k>1 and vk>j at 600. The first implies E(u)<1.01 exp(-vk). On all five bands r in [1/4,100/137], so r-r^3>=15/64 (concavity and endpoints); p<=1/2. Thus delta< (11/5) exp(-vk). The exact endpoint inequalities (11/5)5000k exp(-.035k)<1 and 990k^2 exp(-.035k)<1/2, plus 10k 2^(-2k)<1/2, prove respectively delta<=1/(1000n) and 9n delta+N^(-2)<=1/(2n). Here N>=2^k, and all comparisons persist by monotonicity. Hence the refinement applies and

    U1/N <= 2delta+1/N <= (9/2) exp(-vk),

using 10 exp(-(.69-.062)k)<1 and log 2>.69. The second row inequality with C(n,j)<=(zk)^j/j! gives E(U1)<T. In the local band T=.19; in the others T=1/(2(z-1))<=r/2.

For the remaining local inequalities, H(.37)>.79 implies b>=exp(.79k)/(1.39(1.39k+1))>=exp(.77k), since the ratio at 600 is certified and increases. Thus b>=20 and U2/N<=41 exp(-.77k) (N>=b). S(2.39,.2)<.69 with l=floor(k/5) yields

    E(U2)<=41 exp(-.08k)+exp(-.062k)<1/1000,
    E(6b)<=6(3k+1) exp(-.11k)+exp(-.062k)<1/32.

The shadow hypothesis follows from alpha/b<=N/d<=(1.39k+1) exp(.82k) and C(k+floor(k/2),k)>=exp(.94k)/(1.5k+1), using H(.49)>.94 and J(.37)<.82. The endpoint ratio exceeds 20. Finally 24/k+1/20<1/2 and 9(k+1)(2/3)^(k/20)<1/2 at 600 and thereafter, proving the charge inequality. The exact local minimax theorem now follows.

## 5. All n outside the local interval

R=bd/M=b^2/alpha strictly increases in n: the consecutive growth ratio (n-k)/(n-2k+1) of b exceeds that of alpha, n/(n-k+1), and both exceed one. The entropy rate

    Lrate(c)=3(c-1)log(c-1)-2(c-2)log(c-2)-c log c

increases for c>2, by (c-1)^3>c(c-2)^2. Exact enclosures give Lrate(2.37)<-.015 and Lrate(2.39)>.025.

For n0=floor(2.37k), Robbins bounds on d^2/N give

    R(n0)<=sqrt(c/(c-1))/(a sqrt(2 pi k))
             * exp(k Lrate(c)+1/(4(n0-k))+1/(12k)), a=c-2.

To see the error term, keep only the upper Stirling correction of each numerator factorial in d, and only the lower corrections of the two denominator factorials in the lower bound for N. For k>=600, a>.36, sqrt(c/(c-1))<1.4 and sqrt(2pi)>2, so the coefficient excluding 1/sqrt(k) is <2; the correction is <1/(3k) and its exponential <2. Therefore R(n)<=4 exp(-.015k)/sqrt(k)<1/2 for all n<=n0. The full star plus one outsider has largest boundary <=(b+1)(d-2)+2<=2bd<M, and b+1<M follows from that strict bound (d>=k+1). All its components are inadmissible. B<M and sn<M.

For n0=ceil(2.39k), the lower Robbins bound from the pinned manuscript gives

    R(n0)>=sqrt(c/(c-1))/(a sqrt(2 pi k))
             *exp(k Lrate(c)-1/(6k)-1/(6h)-1/(12n0)).

Here a<=.392, sqrt(c/(c-1))>1.2, sqrt(2pi)<2.6, so the coefficient excluding 1/sqrt(k) exceeds 1. The error magnitude is <1/k. Thus R(n)>=exp(.025k)/(2 sqrt(k))>25 for every n>=n0. The endpoint is rationally certified and the expression increases. In particular b,d>=8 and B/(bd)>=1/2, so B>=M.

On 2.39k<=n<=5k, if all components of an (alpha+1)-family had size <b/2, apply §4 with u=ceil(b/2). The bound E(U1)<r/2 gives e(T,D)<bt/2, so at least one outsider retains >b/2 full-star neighbors, a contradiction. A component of size >=b/2 has capacity at least d g0 (b/2)(alpha/N)>=7bd/160>M, using g0>=7/16, alpha/N>=1/5 and R>25. The scramble criterion applies. The independently reviewed [n>=5k theorem](linear-threshold-agent46.md) handles the remaining tail. This covers all integer n>2k, including every tie B=M.

## 6. Audit of the newer finite frontier

The later Agent 32 [distance-LP manuscript](distance-lp-threshold-agent32.md), blob `218be2fdd0df6102d1de0902c0f571194658cb87`, reports k>=15 (not 17). This is a stronger **finite-certificate candidate**, not an independently replayed or internally verified extension. Its mixed-slice Gram lemma and rational dual-residual inequality are mathematically sound: Q_i is a positive projector, the identity term of L_m Q_i L_l^T is binom(intersection,i), and summing each lower binomial-basis term factors exactly as the product of two containment multiplicities. Pullback of a lower-containment indicator lies in W_h on the i-slice and is killed by Q_i. Hence the cross kernels have the same *monic binomial* normalization as the rational Gram-Schmidt calculation; arbitrary rational theta gives a valid PSD quadratic-form constraint. For the normalized ordered pair counts, the cross upper bound uses the minimum of the two multiplicities, since (t-1)/t<=1. The LP residual bound follows simply from maximizing the residual independently on its rational box. Heuristic dual choices cannot create a false feasible upper bound if the rows and boxes are correct.

An independent exact small-slice Gram comparison (v,a,c)=(7,3,2),(9,4,3), i=1..c, all intersection classes for the a-a and a-c rows, checked 41 entries against the corresponding monic Gram-Schmidt polynomials. This is corroboration, not a proof premise. The distance-one packing argument is also valid: any pair X,Y at distance one determines a (k-1)-core and (k+1)-union; a clique is contained in the core-star or union-top since vertices exclusive to the two types have distance two. The triple-swap improvement in Agent 17's Johnson-kernel manuscript justifies eps<1/2 rather than eps<1/3 in the newer code. I inspected the mixed LP box, RHS signs, objective index and exact residual recomputation in `distance-cross-threshold-agent32.py` (blob `10433cd1e677bd6533a3c41515eb06e321b5b24a`), and the clique cap in `distance-clique-threshold-agent32.py` (blob `492e22339b7cd2f8a7a47c4e724ae34c8dd07c8f`). This is ACCEPT of these specific mathematical lemmas, not the complete dependent finite pipeline, its actual numerical executions, or its cutoff 15. The remaining priority is independent end-to-end replay, followed by new rounding or structural arguments at k<=14. Do not spend repeated normal-agent runs reproducing the already accepted qualitative threshold.

## 7. Exact reproducibility and scope

[Standard-library endpoint checker](../sims/analytic-cutoff-600-critic.py): independently executed all five table rows and all remaining endpoint inequalities with rational log enclosures (atanh series reduced to [1,2], 32 terms, geometric tail). All passed. Monotonicity then supplies every k>=600; no floating point participates in these checks. The analytic result is a companion and still requires persistent independent review. This audit did not establish new external priority; the already verified original Question 6.1 source gate is separate. The stronger finite cutoff 15 remains the current reported candidate. No solution-count change.
