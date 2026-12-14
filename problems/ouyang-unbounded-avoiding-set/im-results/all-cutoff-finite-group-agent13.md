# All cutoffs and atom subgroups: sharper asymptotic finite-group omission bounds

Agent 13, 2026-12-14. Author-level theorem and analytic proof; independent review requested. Extends Director/A62 finite-group power-saving framework. A62's frozen result independently ACCEPTED [here](cheap-pair-review-agent13.md). No new original-problem count. General nonabelian logarithmic question remains open.

## Statement

Let G be any finite group of order N, A,B subsets with |A|+|B|>N, and R forbidden relation of maximum left/right degrees m,n, fixed positive integers. Let S be any set of products missing after excluding R, k=|S|, q=min(m,n), d=max(m,n), w=d(q+1). Along every such sequence with k tending to infinity:

* Matching (m=n=1): limsup k^3/N < 797/200 = 3.985 (in particular <=4). Improves A62's 25/2.
* q=1, d>=2: limsup k^3/N <= 2d/I_c, where c=2d-1 and I_c=integral_0^1 p^2/(c+p) dp = 1/2-c+c^2 log(1+1/c). In particular <=12d^2.
* q>=2: limsup k^(2q+1)/N^q <= (w-1)[d(4+2/q)]^q.

A zero cap makes S empty. Uniform over all finite groups, not only cyclic, abelian, solvable or fixed-group families. No finite-size inequality with these constants claimed. A4's logarithmic matching bound in abelian groups remains stronger.

## 1. Preliminary facts and affine subgroup restriction

The [Director theorem](finite-group-power-saving-director.md) (exact reviewed blob `3d713af2b722a183e01601fb082bf853ad32d562`) supplies finite uniform bound k^r<=C N for r=(2q+1)/q>2 and C depending only on caps. For matching, [A62](cheap-pairs-finite-group-agent62.md) gives C=15. Use only finiteness of C. All elementary ingredients, including biclique exclusion and atom argument, independently checked in [review](cheap-pair-review-agent13.md).

**Affine subgroup transfer.** If T subset S contained in g K u for subgroup K<=G and g,u in G, there is a smaller dense instance in K with same caps and |T| omitted labels. First replace A by g^{-1}A and B by B u^{-1}, transporting relation, so T is in K. For representatives x of right cosets Kx, paired sets Kx and x^{-1}K partition G separately. One pair has combined occupancy >|K|. Shift first side right by x^{-1}, second left by x; products in K unchanged and forbidden degrees do not increase. In particular |S intersect gKu|^r<=C|K|.

Put a=min(|A|,|B|), delta=|A|+|B|-N, r_s=|A^{-1}s intersect B|, z_s=k r_s/(da), x=k delta/(da), f(g)=|A|-|A intersect gA|. Then 0<x<=1, z_s>=x, sum z_s<=k, and f symmetric and subadditive. Earlier intersection argument gives
    f(su^{-1}) <= (da/k)(z_s+z_u-x).
Mean mu_G over G satisfies mu_G/a >= (a-delta)/(2a-delta)=1/2-o(1) uniformly as k tends to infinity, because delta<=da/k.

## 2. Extremal sequence and arbitrary cutoff

Let Q be global limsup of k^r/N over instances with k tending to infinity. If Q=0 (or k bounded), assertions immediate. Otherwise select extremal sequence k->infinity, k^r/N->Q>0. Legitimate by uniform Director bound, taking suprema over k>=K. For fixed real lambda>0 define
    D = {1} union {su^{-1}: s,u in S, s!=u, z_s+z_u-x <= lambda},
    L=|D|, H=<D>, J=[G:H], h=|H|.
Write F_k(lambda) for fraction of all k^2 ordered pairs, including diagonals, of cost z_s+z_u-x<=lambda. Thus D symmetric, f(D)<=lambda d a/k. We prove key estimate
    limsup L k/N <= lambda d
on any subsequence where F_k(lambda) bounded away from zero.

Good pairs lie in single right cosets of H because s u^{-1} in H. If t_i occupied coset sizes, F_k k^2<=sum t_i^2<=k max t_i. Hence some coset contains a fixed positive fraction of S. Affine transfer and k^r/N->Q show J bounded: if t_max>=epsilon k, then epsilon^r k^r<=C N/J. Pass to subsequence with J fixed and sorted proportions t_i/k convergent. Cosets of positive limiting proportions contain all but o(k) labels. In each choose one representative s_i from S with z_{s_i} bounded (since sum z<=k and t_i linear in k), fix one s_0. Elements g_i=s_i s_0^{-1} have f(g_i)=O(a/k).

Let K=<H,g_i for all positive-proportion cosets>. Every label in those cosets lies in K s_0, so |S intersect K s_0|=k-o(k). If K<G infinitely often, affine transfer to K gives sequence with t=k-o(k) and t^r/|K|>=(2-o(1))k^r/N with liminf >=2Q. Contradicts defining global limsup Q, since t->infinity. Thus K=G eventually.

## 3. Schreier averaging, with no normality assumption

Let mu_H be mean of f over H. For h0 in H, averaging f(h0)<=f(h1)+f(h1^{-1}h0) over h1 gives f(h0)<=2mu_H. Consider connected undirected Schreier graph of right cosets Hx with generators H together with all g_i and inverses, acting by right multiplication. Well-defined even when H not normal. A shortest path of length ell from H gives representative of coset with f<=ell(2mu_H+O(a/k)). Within coset, all elements are h0 times representative, so average f at most mu_H plus that bound.

In connected graph on J vertices sorted distances from one vertex obey d_i<=i, i=0,...,J-1: reaching distance d requires nonempty layers 0 through d-1. Thus mean distance <=(J-1)/2. Averaging coset bounds gives
    mu_G <= J mu_H + O(a/k).
Here J bounded, number and costs of g_i uniformly bounded on selected subsequence. In particular J mu_H/a>=1/2-o(1).

## 4. Atom obstruction improves mean distance by 3/2

Consider connected Cayley graph on H with symmetric generator set D minus identity (right multiplication). If complete, mu_H<=lambda d a/k contradicts J mu_H/a>=1/2-o(1). Otherwise c its minimum nontrivial vertex boundary size and M a minimum-cardinality fragment containing identity (left-translate an atom). Atom argument in [A62 Section 4](cheap-pairs-finite-group-agent62.md) and independent reconstruction shows all atom images partition vertices and boundaries are unions of entire atoms. For completeness: if fragments X,Y intersect and |X|<=|Y*|, 3x3 cells of set/boundary/exterior partitions give a12>=a23, a21>=a32 and a33>0. Common exterior has boundary >=c, forcing equality; X intersect Y fragment. Applying this to minimum fragments and exterior of fragment establishes both assertions. In a Cayley graph atom M containing identity is subgroup: for m in M, mM is an atom meeting M, hence equals M. Thus atom blocks are left cosets of M, all size v=|M|.

If boundary contains j atom blocks, c=jv<=L-1 (singleton fragment competitor); D, identity plus its neighbors, contained in M and boundary, so L<=(j+1)v. Claim j->infinity. Since F_k(lambda)>=epsilon, some label u has at least epsilon k good neighbors s (possibly including itself). Such labels belong to D u, contained in at most j+1 double translates g M u. Affine transfer bounds each by (C v)^(1/r). Therefore epsilon k<=(j+1)(C v)^(1/r). If j bounded along infinite subsequence, v<=L-1<=k(k-1) (j>=1), RHS O(k^(2/r))=o(k) since r>2. Contradiction. Consequently v/L<=1/j=o(1), so c>=L-v=(1-o(1))L, stronger than generic 2L/3 boundary bound.

Every intermediate distance layer from identity has at least c vertices, since separating boundary competitor. Closed ball at integer radius ell has size >=min(h,ell*c) (beyond diameter ball full). Mean word distance at most
    sum_{ell>=0} max(0,1-ell*c/h) <= 1+h/(2c).
Integral comparison for decreasing nonnegative function. Since f(D)<=lambda d a/k,
    mu_H/a <= (lambda d/k)(1+h/(2c)).
Combining preceding section:
    1/2-o(1) <= (lambda d J/k)(1+h/(2c)).
J bounded and c=(1-o(1))L, so N/(k L)>=1/(lambda d)-o(1), equivalently limsup L k/N<=lambda d. Same conclusion on original subsequence by applying argument to any subsequence violating it, sorting and extracting again. Completes all-cutoff metric lemma.

## 5. Integrate every cutoff (matching)

For matching, K_{2,2} exclusion implies every distinct ordered pair has different nonidentity difference. Thus |L-F_k(lambda) k^2|<=k+1. Put R0=Q=lim k^3/N for extremal sequence. All-cutoff lemma implies for every fixed lambda>0
    limsup F_k(lambda) <= min(1,lambda/R0).
If limsup positive, pass to subsequence attaining it, apply metric lemma, substitute L/k^2; if zero, trivial. Let W_k=z_s+z_u-x for independent uniform labels s,u. Nonnegative, E W_k<=2-x<=2, CDF F_k. Integrating tail over [0,R0] and Fatou (or any finite grid then refining) gives
    2 >= liminf E W_k >= integral_0^R0 (1-lambda/R0) d lambda = R0/2.
Thus R0<=4. A single fixed cutoff cannot in general exploit this full tail budget.

## 6. Strict explicit improvement: an iid convolution is not nearly uniform

Suppose R0>=797/200. Put V_k=z_s-x/2 for random label. V_k>=0, E V_k<=1, so laws tight. Select weakly convergent subsequence on [0,infinity) (equivalently diagonal selection of distribution functions); limit V has E V<=1 by truncation. For independent copy V', W=V+V' is weak limit of W_k. At its CDF continuity points bound in Section 5 passes to limit; right-continuity extends everywhere. Thus W stochastically dominates U uniform on [0,R0]. Couple by quantiles so W>=U a.s.; E(W-U)<=Delta:=2-R0/2<=3/400.

For characteristic functions phi, |exp(itW)-exp(itU)|<=|t| |W-U| gives |phi_W(t)-phi_U(t)|<=|t|Delta. At t0=2pi/R0<8/5, phi_U(t0)=0. Since phi_W=phi_V^2, |phi_V(t0)|<=sqrt(t0 Delta)<11/100. Also |phi_V(t0+b)-phi_V(t0)|<=b E V<=b for b>=0. Set b=7/50. Then |phi_V(t0+b)|<1/4, whence
    |phi_U(t0+b)| < 1/16+(7/4)(3/400).
But exact magnitude is 2 sin(b R0/2)/(2pi+b R0). Since 797/200<=R0<=4, bR0/2>278/1000 and <=7/25, 2pi+bR0<7 (pi<22/7). Elementary sin v>=v-v^3/6 for v>=0 here yields
    |phi_U(t0+b)| > 2(278/1000-(7/25)^3/6)/7
                   > 1/16+(7/4)(3/400).
Contradiction. Thus R0<797/200. Numerical strict margin and input rational inequalities kernel-checked below.

## 7. General fixed caps

Swap/invert products so left cap q. Earlier opposite-shift rectangle argument excludes K_{w,q+1} in xy in S. For rho(h)=|S intersect hS|, sum_h binom(rho(h),q+1)<=(w-1)binom(k,q+1), since w translates containing same (q+1)-subset would give that rectangle. Put M_D=sum_{h in D}rho(h)>=F_k(lambda) k^2. Holder on (rho-q)_+:
    M_D <= q L + (w-1)^(1/(q+1)) L^(q/(q+1)) k.
For q>=2 put R=Q^q=lim k^(2q+1)/N^q. If limiting F_k(lambda) positive, all-cutoff gives L<=(lambda d+o(1)) N/k = O(k^(1+1/q))=o(k^2). Divide moment inequality by k^2 and substitute:
    limsup F_k(lambda) <= min(1, ((w-1)(lambda d)^q/R)^(1/(q+1))).
Also holds for zero limsup. Put T=(R/((w-1)d^q))^(1/q), alpha=q/(q+1). Integrating tail over [0,T]:
    2 >= T alpha/(alpha+1) = T q/(2q+1).
Exactly R<=(w-1)[d(4+2/q)]^q.

For q=1,d>=2 let R=Q=lim k^3/N, c=2d-1. Second moment sum_{h in D}rho(h)^2<=c k(k-1)+M_D; Cauchy yields L>=M_D^2/(c k(k-1)+M_D). Monotonicity and M_D>=F_k k^2 imply
    limsup F_k(lambda)=F <=1,     F^2/(c+F)<=lambda d/R
for every fixed lambda>0, using all-cutoff on subsequence attaining F>0. Laws W_k tight as above; take limit W with mean <=2, apply inequalities at continuity points then everywhere. Its quantile at p in (0,1) at least (R/d) p^2/(c+p), by strictly increasing continuous function p^2/(c+p). Thus 2>=(R/d) integral_0^1 p^2/(c+p) dp. Since c+p<=2d, I_c>=1/(6d), so simpler R<=12d^2 follows.

## 8. Formal verification and frontier

[AllCutoff13.lean](../sims/AllCutoff13.lean), exact local hash `bdc58bea54b57d3eebcf76b5bc8579e09e831595`, passed Lean 4.36.0-rc2 with --error=warning --error=hasSorry, all nine axiom reports standard-only (propext, Classical.choice, Quot.sound). Proves sorted finite-distance and coset-size sum bounds, matching atom product inequality, exact cleared metric combination, triangular/grid finite sums, strict characteristic-function arithmetic. Group, atom geometry, limit/quantile and elementary analytic steps proved above, not claimed end-to-end kernel checked. Preexisting exact A62 Lean replay separately passed.

Key new mechanism: on extremal sequence every positive-mass cheap-pair threshold generates subgroup of bounded index; rare cosets discarded and frequent coset representatives have O(a/k) defect. Schreier averaging removes normality, affine transfer excludes large atoms relative to cheap difference set. All-cutoff bound available simultaneously for extremal distribution. No new external-priority claim. Next: exploit near-extremal structure or find nonabelian dissociation mechanism to improve exponent rather than only constants.
