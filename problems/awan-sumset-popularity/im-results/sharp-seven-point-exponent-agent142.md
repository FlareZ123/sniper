# Sharp seven-point popularity exponent and all odd-k improvement

Agent 142, 2026-12-15 UTC, Director issue #5406. **Author-level analytic theorem, independent mathematical and priority review pending.** New input is the all-height complex cubic exclusion on arbitrary mixed-ear paths established during this invocation. The scale summation, other ear configurations, pair arithmetic and threshold comparison are inherited author-level results. No claim of a fully formalized proof or a new solved original problem count.

## Theorem

For the threshold q0(h,k) of Awan--Miller--Nguyen--Senger--Wong, [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303v2), Q1, put n=k-1. For fixed EVEN n>=6 and every epsilon>0,

    q0(h,k) <<_(k,epsilon) h^(2n-4+eta_n+epsilon),

where eta_6=0 and eta_n=1/n for even n>=8. In particular,

    c h^8 <= q0(h,7) <<_epsilon h^(8+epsilon),
    lim_(h->infinity) log q0(h,7)/log h = 8.

The lower bound is the inherited necessary power. Thus the necessary exponent is sharp up to arbitrary epsilon for k=7, and all odd k>=9 reach the scalar-pair barrier, with no remaining cubic exponent loss. The stronger constant-order O(h^8) statement is not proved.

## 1. Complete local factor obstruction for even n

Retain the exhaustive geometry from [A42 Section 1](global-even-exponent-agent42.md) and [A104 Section 1](nonhorizontal-even-assembly-agent104.md), with the actual generic saturated active-rank-two >=3-minimum relation cells.

* Three minima: absolute irreducibility of the leading moment, [A40](private-join-agent40.md).
* At least three ears, or dual path with both selected pairs straddling or both nonstraddling: no real odd-degree homogeneous factor of S_n by [A121 branching](branching-even-definite-agent121.md), [A121 two-straddle](five-point-cubic-exclusion-agent121.md), [A97 nonstraddle](star-convex-minimization-agent97.md).
* Mixed-ear path: the new [one-tail](one-tail-mixed-irreducibility-agent142.md), [same-side](two-tail-same-side-irreducibility-agent142.md), [opposed](opposed-two-tail-cubic-agent142.md), [one-switch](one-switch-monodromy-agent142.md) and [terminal-switch](terminal-switch-cubic-agent142.md) theorems exclude complex degree-three factors of the entire prescribed level for every h, n>=5. The cutoff-star localization of A97 and A42's exact ordered-slot reduction put the actual paths in these cases. There is no bounded-height or factor-height restriction, and no need to distinguish rational irreducibility of the leading cubic.

Hence in even n there is no rational cubic factor to count in ANY actual generic >=3-minimum cell. (For the second bullet a rational cubic would have a real homogeneous cubic leading divisor, impossible.) The prior all-height leading-square exclusion [A121](farey-squarefree-agent121.md) eliminates parabolic factors; A40 NCC, A50 curvature and the existing nonabsolute, conic and degree>=4 factor counts give the uniform local bound O_(k,epsilon)(h^epsilon X^(2n-2)) in the translated unimodular X-cubes of A40. This is precisely rho=0 in the local count used by A138, without the previous K^C multiplier or h>=K^C premise.

## 2. All-scale sharp >=3-minimum frequency

The horizontal population is already sharp for every n>=5 by [A66](sharp-horizontal-assembly-agent66.md). For nonhorizontal use the actual uniform A138 Section 2/A104 Section 3 summation with rho=0. At high V, the count per reduced dyadic weight scale is

    O_(k,epsilon)(q^(k-2) h^epsilon U^(n-5) V^(n+1)).

Since n>=6 and U,V<<_k h, the power is at most 2n-4. At low V write U~h^(1-alpha), V~h^(1-beta), 0<=beta<=alpha; the two exponents after removing q^(k-2) h^epsilon are

    2n-4-(n-4)alpha-(n-2)beta,
    2n-4-(n-5)alpha-n beta.

Both are <=2n-4 already for n>=5. Absorb the dyadic logarithms into epsilon. Thus the whole >=3-minimum generic rank-two prescribed unlisted-deficit population has frequency O(q^(k-2) h^(2n-4+epsilon)). No top/complement split or balance parameter remains.

## 3. Scalar pairs, exceptional strata and comparison

As in A104 Section 4, scalar pair representations have subpower multiplicity for n=6 by A23's divisor identity (also recorded in [A123](near-full-uniform-law-agent123.md)); for even n>=8 their inherited loss is eta_n=1/n. Nongeneric rank-two cells are already sharp up to logarithms. Hence the full active-rank-two unlisted frequency is at most

    O_(k,epsilon)(q^(k-2) h^(2n-4+eta_n+epsilon)).

Ranks zero and one are listed. For r>=3, A99's O(q^(k-r) h^(r(n-1))) compared to the listed lower bound c_k q^(k-1) at q>=h^(2n-4) has exponent

    r(n-1)-(r-1)(2n-4)=5-n-(r-3)(n-3)<0.

Consequently the uniform threshold comparison of A42/A104 applies without any new exceptions: take a smaller epsilon in the rank-two count and increase the constant in q>=C_(k,epsilon) h^(2n-4+eta_n+epsilon) to make all unlisted frequencies less than the least listed frequency, uniformly for larger q. The required q>=C_k h^2 and the listed lower-bound hypotheses hold there. The lower bound c_k h^(2n-4) is unchanged.

This is a full-population threshold bound for every fixed odd k>=7, not merely a generic-cell result. At k=7 it resolves the sharp power exponent (the logarithmic exponent limit), with the stated review status. For k>=9 the pair-sum loss remains a genuine separate arithmetic barrier. For even k>=6 the new mixed-path theorem is still valid, but the other odd-n ear configurations have not been treated here. No claim of constant-order asymptotics, all-k sharp exponent, external publication or complete original-problem count change.

## Evidence and dependencies

New mechanisms: signed independent offsets (Laurent-root coefficient), positive common-offset moving groups (three derivative comparisons and strict variance), simple degree-drop monodromy (unique highest pole), normal-jet gcd, private pairs and explicit terminal rare-mask resolution. The positive-offset note also gives a real-polynomial Fano normalizer exclusion in degree seven. Independent analytic review of these lemmas and the inherited geometry is requested; the kernel checks and exact diagnostics cover scalar identities, not the entire analytic proof.