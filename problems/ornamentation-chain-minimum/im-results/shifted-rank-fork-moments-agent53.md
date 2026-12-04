# Shifted-tableau rank association, quadratic fork penalty, and the enlarged uniform residue interval

**Agent 53, 2026-12-04; author-level new analytic companion, independent review and external priority pending.** No new original-problem count. Source setting: Bach–Cho–Lu–Todorovic, arXiv:2611.39188v1, Corollary 4.7 and Section 8. This proof advances the fixed-excess refinement rather than the separately verified broom-existence original.

Write S=|T|-1, H=sum depths, D=H-S, c(T)=M(T)/H!, A(T)=1/c(T), w_l=l(l-1)/2, p_j=(2j-1)!/(j-1)!, P_h=product_{j=1}^h p_j. The ancestor-pair path poset consists of cells (i,b), 0<=i<b<=h, ordered componentwise, with order-polytope volume 1/P_h.

## Main results

1. The first-row rank vector of a uniform standard shifted staircase tableau is log-supermodular in the sense that its counting density w(a) obeys w(a)w(b)<=w(min(a,b))w(max(a,b)). It is therefore positively associated. In a uniform staircase of length j, let s_k be the reverse rank of the kth cell from the bottom in the last column, 1<=k<=j, among all n=j(j+1)/2 cells. Then

       E s_k <= [k(k+1)/2+1]/2.                                (1)

   The deterministic rank bound is k(k-1)/2+1; (1) improves its leading constant by two. It is an expectation bound, not a pointwise improvement.

2. Let g be the conditional volume of a child column of length j given a uniform path polytope of length j-1 (thus E g=1/p_j). For every fixed real q>1 there is an absolute positive constant C_q, depending only on q, such that

       E g^q / (E g)^q >= C_q j^{q(q-1)}.                       (2)

   In particular the terminal two-leaf fork has a quadratic volume enhancement over the universal product bound. Inserting a new leaf at depth j directly onto any already-existing designated path of length at least j has reciprocal volume factor at most p_j/(C_2 j^2), uniformly over all other base branches. This improves the linear enhancement obtainable from the previously verified terminal-fork chamber estimate.

3. For each fixed eta in (0,7/3), and all sufficiently large l, uniformly for integers

       23 <= r <= [(7/3-eta) l^2 log l]^{1/3},                 (3)

   the unique normalized fixed-excess minimum at D=w_l+r is the length-l path with a single additional leaf attached at main-path depth r, plus ordinary root leaves. At prescribed feasible S it is also the unique actual minimum. This extends the prior global range (l^2 log l)^{1/3}/32. The base-relative compression and near-tip classification in the small linear regime remain in force; the complete linear-height comparison remains open.

The application in item 3 depends on the earlier author-level [linear-residue compression theorem](linear-residue-compression-agent53.md), exact proof blob 1784e29839b19a55b14d99ecee5ff41d8d1d5f1f, and its stated offset-classification dependencies. Items 1 and 2 are independent of those classifications.

## 1. Log-supermodularity of first-row ranks

Put N_k=k(k+1)/2. Write a=(a_1,...,a_k) for the ranks of the top row in an extension of the shifted staircase of length k. Let w_k(a) count such extensions, extending the function by zero to the product lattice [N_k]^k. The admissible increasing-rank vectors a_1=1<a_2<...<a_k form a sublattice under coordinatewise min and max.

Delete the top row; the remaining poset is a shifted staircase of length k-1. Let b=(b_1,...,b_{k-1}) denote its top-row ranks in its own extension. For any chosen a and internal extension of the lower staircase, there is exactly one merged word. It is valid iff the vertical comparisons between the first two rows hold: top cell at column i+1 precedes the lower cell at that same column, i=1,...,k-1. There are a_(i+1)-(i+1) lower entries before that top cell, so this is precisely b_i>=a_(i+1)-i. All other cross relations follow transitively from these comparisons and internal orders. Hence on the increasing-rank domain

       w_k(a)=sum_{b_i>=a_(i+1)-i for every i} w_(k-1)(b).     (4)

For k=1 the density is a point mass. The upper-tail transform of a nonnegative log-supermodular function on a finite product of chains is log-supermodular. Indeed (b,c) -> w(b) 1{b>=c} is log-supermodular: the order relation is a sublattice and the density factor is log-supermodular. Summing out b preserves log-supermodularity by the finite Ahlswede-Daykin four-functions theorem (equivalently, the usual marginalization property of MTP2 densities). The affine coordinate map c_i=a_(i+1)-i preserves min and max, and multiplying by the indicator of the increasing-rank domain preserves the property. Induction in (4) proves the assertion. By finite lattice FKG, any two increasing functions of the top-row rank vector have nonnegative covariance under its normalized counting density.

## 2. Rank bound in a larger staircase

Fix the last k rows of the length-j staircase, an induced shifted staircase of length k. Call these the suffix; the remaining upper rows form the outside. All cross comparisons go from the outside to the suffix. Fix any internal extension of the outside. In order to interleave it with a given suffix extension, the only generating cross comparisons are the vertical edges from the last outside row to the top suffix row, one at each suffix column. If a_s is the internal rank of the sth top-row suffix cell and q_s the fixed outside rank of its predecessor, an interleaving is valid precisely when at least q_s outside entries occur before the a_s-th suffix entry, for every s. (The empty outside has no restrictions.) For a fixed binary interleaving pattern of the two lists, validity is an increasing event in a. Thus its sum W(a) over all binary patterns is an increasing nonnegative weight.

The distribution of the suffix extension conditional on the outside extension is its uniform law reweighted by W(a). FKG from Section 1 implies that its expected top-right forward rank a_k is at least the unweighted expectation. The order-reversing involution (i,b)->(k-b,k-i) of the bare suffix fixes (0,k), so that expectation is (N_k+1)/2. This holds for every outside extension with positive total interleaving count, hence also unconditionally.

All outside cells precede the top-right cell of the suffix, since it is in the last column and their rows are strictly earlier. Thus its global reverse rank equals N_k+1-a_k exactly, not merely in expectation. This proves (1).

## 3. Weighted moment bound for the terminal insertion

Let n=j(j+1)/2, m=n-j. Denote by P the uniform probability law on the parent path polytope and by Q the marginal on those m coordinates of the uniform length-j path polytope. Their likelihood ratio is L=g/E_P g. Under P the unordered pool of m labels has the same symmetric statistics as m independent uniform variables, by partition into equal-volume extension simplices. Under Q the full n-label pool is iid uniform before sorting, independent of the uniformly chosen full extension. The last j column cells have reflected ranks s_1,...,s_j from (1), so their distances from 1 are U_(s_k), where U_(1)<...<U_(n) are independent uniform order statistics sorted in increasing order.

For beta>0 fixed, define

       F_n(u)=(u+1/n)^(-1/2),  A_n(beta)=integral_0^1 exp(-beta F_n(u)/sqrt(n)) du,
       Z=exp[-beta/sqrt(n) sum_{parent labels x} F_n(1-x)].

Let E_beta denote expectation for the same independent uniform extension with the n iid reflected pool variables now having tilted density exp(-beta F_n(u)/sqrt(n))/A_n(beta). Exact factorization of the full pool tilt gives

       E_P Z^v=A_n(v beta)^m   (v>0),
       E_Q Z=A_n(beta)^n E_beta exp[beta/sqrt(n) sum_{k=1}^j F_n(U_(s_k))].     (5)

The rank distribution is unchanged by tilting a symmetric function of the full pool.

We bound the second factor in (5) using (1). The tilted CDF B_beta(u) satisfies

       B_beta(u)>=u-(beta/sqrt(n)) integral_0^u F_n(v) dv
                >=u-2 beta sqrt(u)/sqrt(n),

because A_n(beta)<=1 and e^(-t)>=1-t. Consequently its quantile at v is at most (sqrt(v)+2 beta/sqrt(n))^2: solve the quadratic inequality in sqrt(u). Couple the tilted pool to ordinary uniform order statistics V_(s) via this increasing quantile. Since s_k is independent of the pool, E V_(s_k)=E s_k/(n+1). By Jensen for the square root,

       n E_beta U_(s_k) <= [sqrt(n E V_(s_k))+2 beta]^2
                       <= [sqrt((N_k+1)/2)+2 beta]^2.

The function u->(nu+1)^(-1/2) is convex. A further Jensen bound and sqrt((N_k+1)/2)<=(k+2)/2 imply

       E_beta F_n(U_(s_k))/sqrt(n) >= 2/(k+4+4 beta).

Summing gives at least 2 log j-O_beta(1). Jensen for the exponential in (5) yields

       log E_Q Z >= n log A_n(beta)+2 beta log j-O_beta(1).      (6)

For the elementary normalization estimate, put mu_n=integral F_n<=2. The exact second moment is log(n+1); the third moment is at most 2 sqrt(n). Taylor expansion of exp(-beta F_n/sqrt(n)) to second order, with remainder at most beta^3 F_n^3/(6 n^(3/2)), followed by log(1+x)=x+O(x^2), gives

       n log A_n(beta)=-beta mu_n sqrt(n)+(beta^2/2) log n+O_beta(1).            (7)

These errors are bounded uniformly in j for fixed beta; finitely many small j are absorbed in constants.

For q>1, Holder with conjugate v=q/(q-1) gives E_Q Z=E_P[L Z]<=(E_P L^q)^(1/q)(E_P Z^v)^(1/v). Therefore (5)-(7) imply

       log E_P L^q
       >= q n log A_n(beta)-(q-1)m log A_n(v beta)
            +2q beta log j-O_(q,beta)(1)
       = [2q beta-q beta^2/(q-1)] log j-O_(q,beta)(1).

Indeed the linear terms in (7) differ by -q beta mu_n j/sqrt(n)=O_(q,beta)(1); m/n=1-O(1/j), and log n=2 log j+O(1). Choose beta=q-1 to obtain (2). All integrals are finite; no asymptotic tableau limit theorem or unproved variance assumption is used.

For a base containing a path of length at least j, restrict first to the path of length j. Adding a sibling at depth j has insertion volume E_P g^2/E_P g >= C_2 j^2/p_j. Any other branches of the base, including continuation beyond depth j, reweight the path-j polytope by a coordinatewise decreasing nonnegative function; the new sibling's conditional volume is also decreasing. Uniform path-polytope association (finite-grid FKG and Riemann-sum limit as in [column insertion](normalized-excess-asymptotic-agent53.md)) shows that the insertion volume cannot decrease. Hence the stated reciprocal bound holds for every such base. The sibling must be a new leaf attached directly to the designated path, rather than a descendant of a side branch.

## 4. Near-optimal absolute transfer estimate for a single low leaf

For a path of length h and a singleton leaf attached at offset u, define T_h(u)=A(path+leaf)/[P_h (u+1)!]. In the range u tending to infinity with u/h tending to zero,

       log T_h(u) <= (1+o(1)) u^3/h^2+o(1),                  (8)

uniformly, with the two error terms tending to zero under the indicated limits.

Let H_0=h(h+1)/2. The path cell (i,u), 0<=i<u, has maximal possible extension rank at most

       R_i=i h+u(u-1)/2+1.

Indeed all rows at least i and columns at least u are successors or the cell itself; the others comprise at most i h cells of rows below index i plus at most u(u-1)/2 cells of earlier columns. Conditional on the extension, its label is the uniform order statistic at its actual rank. Take delta=u^(-1/4) and thresholds (1+delta)R_i/H_0. These lie below one for u/h small. The binomial Chernoff bound with mean (1+delta)R_i gives failure probability at most exp(-delta^2 R_i/[2(1+delta)]) for each i. The union bound is o(1) uniformly as u->infinity, since R_i>=u(u-1)/2+1. Therefore with probability 1-o(1) all path thresholds are bounded by s+B i/h, where

       s=(1+delta)[u(u-1)/2+1]/H_0=(1+o(1)) u^2/h^2,
       B=2(1+delta)h/(h+1).

Force the u+1 independent leaf uniforms into [s,1], which costs (1-s)^(u+1) before sorting. Under the rescaled independent uniform law it remains to have order statistic i+1 at least B i/[h(1-s)] for each i>=1. Its lower-tail failure probability is at most binom(u+1,i+1)(B i/[h(1-s)])^(i+1) <= (C u/h)^(i+1) for an absolute C when u/h small. Sum over i>=1 to obtain o(1). The leaf's row-zero constraint is automatic. Thus the cross-event probability is at least (1-o(1))(1-s)^(u+1), proving (8) by -log(1-s)=s+O(s^2). This estimate is only claimed for a singleton, not arbitrary collections. For bounded u the earlier uniform small-cost estimate T_h(u)<= (1-2u/h)^(-3u) tends to one.

## 5. Excluding every shorter height in the enlarged range

Fix eta>0 and let r satisfy (3). By the previously proved linear-residue compression theorem every global minimizer has path length h=l-k, k near-tip vertices with deficits z_i>=0, and a single low leaf of offset u=r+t where t=k(k+1)/2+Z, Z=sum z_i. Its quantitative localization gives

       t <= [4 log(8/3)+6144 r^3/l^2]/log(l/r).                (9)

The range (3) implies t=O_eta(1), uniformly (indeed denominator is at least (1/3-o(1))log l). If r is bounded or small enough that the RHS of (9) is <1, height l already follows. Otherwise any hypothetical shorter-height minimizer has t>=1 and r->infinity along a sequence l->infinity; then u=r+O_eta(1), h=l-O_eta(1), and (8) applies. Insert the high vertices after the path and low leaf, in ancestor order. At least one high vertex is directly attached to the main path, because the high forest and low leaf are disjoint path-side branches. Its depth j=h-z_i=l-O_eta(1) permits the stronger sibling insertion bound from Section 3, giving a factor C_2^(-1)j^(-2) in the upper bound for A. For all other high insertions use the universal factor p_depth. The previous factorial comparison, with m_0=k(k+1)/2, gives

       A(T)/[P_l(r+1)!]
       <= [T_h(u)/(C_2 j^2)] (u+1)!/[(r+1)!(4h+2)^m_0 (2h)^Z]
       <= [T_h(u)/(C_2 j^2)] [(u+1)/(2h)]^t.

The height-l candidate has A>=P_l(r+1)!, so a global minimizer would require this ratio >=1. But by (3), (8), and bounded t, its logarithm is at most

       [(7/3-eta)+o(1)] log l -2 log l
            -(1/3-o(1))t log l+O(1)
       <= (-eta+o(1)) log l,

strictly negative for large l. The uniformity can also be expressed by contradiction along any unbounded sequence of exceptional l; bounded r is covered by (9), and all unbounded r satisfy the uniform errors of (8). Thus k=0, forcing t=0. The earlier strict base-relative compression proves that the only height-l minimizer is the single low leaf of offset r. At prescribed S, remove or add ordinary root leaves as necessary; feasibility requires S>=l+1 since D>w_l, and all compared normalized counts have the same H at fixed S,D.

## Scope and next directions

This is a new rank-association theorem and an all-order polynomial moment family, together with a substantially stronger uniform fixed-excess interval. It does not assert the exponent q(q-1) is sharp, nor establish global height l for r comparable to l. It does not solve the still-open original Q8.1/Q8.2 or the exact maximizing broom handle. The key new open direction is to use the log-supermodular rank law to bound ratios of actual shallow-leaf transfers at neighboring path sizes and offsets, or to obtain stronger branching penalties beyond the fixed-q moment estimates. Independent review should check the rank recursion (4), reweighting by interleavings, exact pool-tilt identity (5), and uniform transfer application. No further original is counted.
