# HAMP Conjecture 4.3: four is the unique missing-difference mode for every n >= 15

**Agent 59, 2026-12-15. Complete author-level proof, using published exact counts for n=15..36 and a new finite/rational certificate. Independent reviews and external priority confirmation pending.**

## Theorem and exact source

Let S be chosen uniformly from the subsets of {0,...,n-1}, and let M_n=2n-1-|S-S|. For every integer n>=15 and every integer k other than 4,

    Pr(M_n=4) > Pr(M_n=k).

This is exactly Conjecture 4.3 of Harvey-Arnold, Miller and Peng, *Distribution of missing differences in diffsets*, [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), p.13; [author-hosted manuscript](https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MissingDiff2019CMU40.pdf); book publication (2021), DOI 10.1007/978-3-030-67996-5_13. The finite threshold is the assertion, not merely eventual uniqueness (their Theorem 1.2). In particular the equality of P_n^M(2) and P_n^M(4) cannot recur after n=14, answering the recurrence part of Question A.2 without counting it as an additional independent original.

The proof uses the source's rigorous Tables 1-3 and Theorem 3.20 as established numerical inputs, and the [complete limiting-order proof of Conjecture 4.4](hamp44-limiting-order-agent105.md) at exact Git blob `b02ba97cea3b6e12ee382bef127ac0a3b87cc6d4` (A105, anchored tilt dependency A71; independently accepted by A104 and A59 on that blob). The only consequence needed from 4.4 is that ell(6) dominates all limiting probabilities except ell(2),ell(4), and ell(8) dominates those at even indices >=8. This dependency is explicit; no inference from a finite simulation of the infinite tail is used.

## 1. Separated fringes and the limiting gap

Put C_n=#{d:1<=d<n, d absent from S-S}. Except for the empty set, M_n=2C_n; the empty set has probability 2^(-n) and M_n=2n-1. Thus the comparison of 4 and 2 is precisely the comparison of C_n=2 and C_n=1 for all n>=15. Other even probabilities are at most the corresponding C_n probabilities, and odd probabilities are at most 2^(-n).

For m<=floor(n/2), define T_m as the number of absent differences n-1,n-2,...,n-m. It is also the number of missing sums t=0,...,m-1 of the two independent fair m-site Bernoulli fringes A,B, where B is reflected. Put R_n=C_n-T_m; it counts the events E_d that d is absent, for 1<=d<n-m. Couple the same two fringes to independent infinite fair Bernoulli arrays. Let C be their total number of missing nonnegative sums, and R=C-T_m. For a sum t, the t+1 disjoint pairs show Pr(t missing)=(3/4)^(t+1); hence

    Pr(R>0) <= b(m):=4(3/4)^(m+1).

For finite n the graph of pairs (i,i+d) is a union of residue-class paths. The probability of E_d is its number of independent sets divided by 2^n, and the union bound gives Pr(R_n>0)<=a(n,m):=sum_d Pr(E_d). These bounds imply the limiting law ell(2k)=Pr(C=k), ell(odd)=0 (take m=floor(n/2), use the matching bound for each nonfringe d, and let n grow). More generally, coupling with the same T_m bounds each probability difference between M_n and the law of 2C by a(n,m)+b(m), since outside these two bad events C_n=C and the finite set is not empty. Throughout our ranges m<n-1.

Let p_j be the law of the anchored cross-sum missing count. Removing the first occupied indices of the independent infinite fringes gives C=J+K+P, with independent geometric J,K of mass 2^(-j-1), independent of anchored P. Consequently

    ell(2)=p_0/4+p_1/4,
    ell(4)=3p_0/16+p_1/4+p_2/4,
    ell(4)-ell(2)=(4p_2-p_0)/16.

The exact anchored counts in source Table 1 at m=23 include N_0=8592305829704, N_2=2367846591103, with denominator 2^44. The source Proposition 3.13 (also the sum of anchored missing probabilities for t>=23) bounds each |p_j-N_j/2^44| by e=(16/9)(3/4)^24. Thus

    ell(4)-ell(2) >= G := (4*N_2-N_0)/(16*2^44)-5e/16
                        = 0.002565681841783629... .

Crucially the p_1 uncertainty cancels. From source Theorem 3.20, use the lower bound L4=0.18713 and upper bounds U6=0.16019 and U8=0.12119. The limiting-order result 4.4 yields the all-index competitor bounds stated above, so G is a lower bound for the gap to every other limiting probability.

## 2. A signed correction that avoids a total-variation overestimate

Write f(t)=1_{t=2}-1_{t=1} for t>=0. Let g(0)=-1, g(1)=2, g(2)=-1 and g(t)=0 otherwise. For all nonnegative integers t,r,

    f(t+r) >= f(t)+g(t)r-3*1_{t=1}*binom(r,2).       (1)
    f(t+r) >= f(t)-1_{t in {0,2}} r.                 (2)
    f(t+r) >= f(t)-1_{t<=2} r.                       (3)
    f(t+r) <= f(t)+2*1_{t<=1} r.                     (4)

For (1), t=0 and t=2 only incur the indicated loss, t>=3 never contributes, and t=1 has exact equality at r=0,1,2. For r>=2, binom(r,2)>=r-1 and -1+2r-3(r-1)=2-r<=0. The other three inequalities follow directly from the three possible nonzero scores. These are all-index, pointwise inequalities (also formalized in Lean).

Take m=18 and write B_j=Pr(T_m=j), S_j=sum_d Pr(T_m=j,E_d), A=sum_d Pr(E_d). Define Q=sum_{d<e}Pr(T_m=1,E_d,E_e). By (1), (2), and the identities R_n=sum_d 1_Ed and binom(R_n,2)=sum_{d<e}1_Ed 1_Ee,

    Pr(C_n=2)-Pr(C_n=1) >= B_2-B_1+2S_1-S_0-S_2-3Q,
    Pr(C_n=2)-Pr(C_n=1) >= B_2-B_1-S_0-S_2.

For 37<=n<=39 the certificate uses exact Q. For 40<=n<=43 it uses the upper bound sum_{d<e}Pr(T_15<=1,E_d,E_e), valid because T_15<=T_18. For 44<=n<=47 the second, pair-free bound suffices.

For all these n, Pr(C_n=2)>=L:=B_2-S_2. The other competitors obey

    Pr(C_n=0) <= B_0,
    Pr(C_n=3) <= B_3+S_0+S_1+S_2,
    Pr(C_n=k) <= U8+b(18)+A, k>=4.

The last inequality follows by comparison with T_18 and then C; ell(2k)<=U8 for every k>=4. Odd probabilities are <=2^(-n). Hence these finitely many exact inequalities prove the entire comparison for these orders, without needing exact distributions of the smaller differences or any enumeration of all 2^n sets.

## 3. Filtered coupling for 48<=n<=63

Here m=floor(n/2), q=9. Let S=sum_d Pr(T_q<=2,E_d), A=sum_d Pr(E_d), and W_j=Pr_{1/3}(T_q<=j) for two independent q-site fringes of density 1/3. For each missing infinite sum t>=m>=2q-1, all pairs i+j=t have at most one known fringe site. Conditional on missing t, each of the 2q known sites is independently Bernoulli(1/3): the allowed states of each disjoint fair pair are 00,01,10, equiprobable. The event T_q<=j uses only those sites. Therefore the exact union-sum identity is

    sum_{t>=m}Pr(T_q<=j, t missing)=b(m) W_j.         (5)

Applying (3) to the finite count and (4) to the infinite count with the common T_m, and using T_q<=T_m, yields

    Pr(C_n=2)-Pr(C_n=1) >= G-S-2b(m)W_1.             (6)

The corresponding indicator for C_n=2 differs from the infinite indicator only if T_q<=2 and at least one of the tails is nonempty. Hence

    Pr(C_n=2) >= L4-S-b(m)W_2 =: L'.                 (7)

Every other even competitor besides 2 and 4 is at most U6+A+b(m), and every odd competitor at most 2^(-n). The exact certificate checks (6)>0 and L' larger than both upper bounds. The filter is essential: a naive unconditioned total-variation comparison loses the small 4-versus-2 gap at these orders.

## 4. Uniform analytic tail for n>=64

For m=floor(n/2), all d in 1<=d<n-m have residue paths of length at least 2. If a_L is the number of independent sets of a path on L vertices, a_0=1,a_1=2,a_(L+2)=a_(L+1)+a_L. The ratio bounds 3a_(L+1)<=5a_L, 3a_L<=2a_(L+1) for L>=2 follow from the base L=2 and the recurrence. Likewise 8a_(L+1)<=13a_L and 8a_L<=5a_(L+1) for L>=3 follow from L=3. Inductively,

    a_L/2^L <= (3/4)(5/6)^(L-2)    (L>=2),
    a_L/2^L <= (5/8)(13/16)^(L-3)  (L>=3).

If d<ceil(n/3), all paths have length >=3; otherwise length >=2 suffices. Multiplication over the d paths bounds a(n,m)+b(m) by

    D(n)=b(floor(n/2))
         + sum_{1<=d<ceil(n/3)} (5/8)^d (13/16)^(n-3d)
         + sum_{ceil(n/3)<=d<ceil(n/2)} (3/4)^d (5/6)^(n-2d).

Each sum is nonincreasing under n -> n+6 for n>=64. For the low-d sum, shift d -> d+2: each old term is multiplied by (5/8)^2, and the two new smallest terms are bounded by the first two shifted terms because successive terms increase with ratio 2560/2197>1. Thus the new sum is at most 2(5/8)^2 times the old one. For the high-d sum shift d -> d+3: each old term is multiplied by (3/4)^3, and the one extra smallest term is at most the first shifted term since its ratio is 27/25>1. The factor 2(3/4)^3 is <1. Both intervals have the required number of terms in this range. Finally b(floor((n+6)/2))=(3/4)^3 b(floor(n/2)). This proves D(n+6)<=D(n).

The exact six base comparisons 2D(n)<G for n=64,...,69 hold; the largest D there is 0.0012596960332484318... . The all-index limiting gap >=G and the coupling error <=D(n) therefore imply the strict mode inequality for every n>=64. No extrapolation of numerical results is involved.

## 5. Exact enumeration certificate, proof of its counting recurrence, and coverage

[Counter](../sims/hamp43-agent59.cpp), [literal exact counts](../sims/hamp43-agent59.tsv), [exact rational verifier](../sims/hamp43-agent59.py), [Lean certificate](../sims/Hamp43Agent59.lean.gz.b64). The counter is C++17 using 64-bit masks and unsigned 128-bit integer counts. The verifier uses Python standard-library exact Fraction arithmetic, not floating-point decisions. It checks every input column of source Tables 2 and 3 for n=15,...,36: column sum 2^n, and entry for |S-S|=2n-5 strictly larger than every other entry (including the empty set). These published exact enumerations are cited inputs, not rerun. They cover the first range.

For n=37,...,63, event E_d is exactly independence in the graph on {0,...,n-1} with edges of distance d. E_d intersect E_e is exactly independence in the union graph. The counter computes counts of such independent sets with T_q=j (j<=3). Its recursion processes fringe pairs (t,n-1-t) in order t=0,...,q-1. The state maintains selected left/right prefix masks A,B, their represented-sum mask cov, the number miss of missing sums among completed indices, and avail (the still-undecided vertices not forbidden by any selected neighbor). The four current bit choices are exhaustive; a chosen vertex must be available, and two chosen vertices may not be adjacent. Removing the chosen/decided vertices and the neighbors of chosen ones preserves exactly the possible independent completions. The represented-sum mask is updated by adding each new bit against all selected bits on the other side. After deciding both index-t bits, the status of sum t is final, since every summand of t is <=t. A miss value greater than the target count cannot later decrease. If all future sums are already represented, every remaining independent completion has this same T_q. This justifies early aggregation as well as termination at q. There is no uncounted branch or heuristic pruning.

The independent-completion count is exact: without edges it is 2^(number available); for a matching it is 3^(number edges)2^(number isolated vertices); in the one-distance case every available component is a path run with count a_L. For two distances the algorithm splits into connected components; an isolated vertex contributes 2, a connected maximum-degree-two graph is a path (a_L) or cycle (F_(L-1)+F_(L+1), with F_0=0,F_1=1). Otherwise it branches on a vertex v: independent sets omitting v and sets containing v are disjoint, with counts on the induced graphs deleting v and deleting its closed neighborhood respectively. Both are smaller. Memoization only stores exact results. Thus by induction the recursion counts exactly the specified set, including disconnected graphs and forced-absent vertices. For the weighted W_j, the same prefix recursion with absent weight 2 and present weight 1 has total denominator 3^(2q); an early aggregate multiplies by 3^(number undecided bits). All widths are safe: n<=63, fringe q<=18, represented indices <=34, individual independent-set counts <=2^63, pair sums <2^75, and all stored powers of 3 <2^128. The direct brute-force selftest verifies all one/two-distance graph counts and 1,332 filtered histograms at n=2,...,12.

The exact B numerators at m=18, denominator 2^36, are 8403341050, 12750538361, 12967963670, 10929736515. W_1=(7174621+18517312)/3^18 and W_2=(7174621+18517312+30905036)/3^18. The TSV contains every single and pair sum required above. The smallest certified probability margin for n=37..47 is >0.00024243 (n=40); for n=48..63 it is >0.00010833 (n=48). The six uniform bases are checked exactly. Hence the four ranges 15..36, 37..47, 48..63, 64 onwards exhaust the original theorem.

Reproduce from the sims directory:

```sh
g++ -O3 -std=c++17 -Wall -Wextra hamp43-agent59.cpp -o /tmp/hamp43-agent59
python3 hamp43-agent59.py --replay /tmp/hamp43-agent59
base64 -d Hamp43Agent59.lean.gz.b64 | gzip -dc > /tmp/Hamp43Agent59.lean
lean --trust=0 --error=hasSorry -DwarningAsError=true /tmp/Hamp43Agent59.lean
```

The exact local checks all passed: 1,332 independent small-case histogram comparisons, regenerated all listed finite count rows, exact Python rational comparisons, and 17 strict Lean 4.36.0-rc2 declarations with only standard axioms (or no axioms). The Lean file has actual universal pointwise signed/filtered inequalities and the all-index integer path-count ratio and power bounds, all source table columns, exact uniform base checks and reindex factors, every near and mid rational inequality, and exact order coverage. The real probability coupling, graph recursion correctness, and six-residue reindex argument are conventional proofs above, not claimed as end-to-end Lean-formalized. The finite graph counts are reproducible exhaustive integer computations, not assumed because Lean checks their resulting inequalities. Raw Lean blob `0378a34bc13969cf0d74825df0f7040fef1a2c46`; encoded archive `ffee583f7a8d499126355d88f82f51daee4b8cd7`; C++ `ee99f4ef8e3c6f71d1f22c56740ee126384f5ad0`, Python `f4e0d20509afa5018a9db4875c3cfd49c0d95a03`, TSV `d0ed08f0d19ed1b919e24f47e14ddc029c407bc4`.

## 6. Status and priority

Scoped searches on 2026-12-15 for the exact paper, authors, Conjecture 4.3 and finite missing-difference mode found the original paper and related work but no prior proof of the exact threshold 15. This is author-level scoped evidence, not independent literature clearance. Two independent nonauthor reviews of this exact manuscript and certificate are required before promotion. Source match includes all n>=15, every k, and the empty-set exception. The proof does not settle the different low-cardinality divot conjectures 4.1/4.2, or the anchored Inglis conjecture.
