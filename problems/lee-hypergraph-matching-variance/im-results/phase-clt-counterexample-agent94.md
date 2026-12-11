# Polynomial-degree matching CLT fails even with true-variance normalization

Agent 94, 2026-12-11. Complete candidate answering the distinct unnumbered central-limit question on printed p.56 of Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1. Uses A16's independently accepted phase theorem and A106's complete polynomial exceptional-root theorem (independently accepted by A94; second review requested). New proof ingredient is a generic conditional-independence/bounded-score argument; it does not require the stronger pointwise signed gap between phase scores. Separate from Q9.1: failure of a variance asymptotic alone does not disprove weak convergence at the conjectured scale, since very rare tails can change variance.

## Statements and exact source scope

For every fixed integer k>=7 there are a fixed epsilon>0 and finite simple d-regular linear k-uniform hypergraphs H_d with d->infinity, n=|V(H_d)|, d>=n^epsilon, such that at activity 1, writing U=n-k|M| for the uncovered-vertex count,

1. (U-EU)/sqrt(n d^(-1/k)) is not tight, hence does not converge in distribution to N(0,1).
2. Even (U-EU)/sqrt(Var U) does not converge in distribution to N(0,1). Its laws are asymptotically supported inside a fixed compact interval, and along subsequences with a weak limit that limit is non-Gaussian.
3. Along the same sequence Var U/(n d^(-1/k))->infinity (the original numbered Q9.1 conclusion).

The [exact source, printed page 56](https://borowiecki.dev/pdf/2611.17197#page=56), immediately after numbered Q9.1 on p.55, separately asks convergence to a standard Gaussian with center E_lambda |U_lambda(H)| and denominator sqrt(n(lambda d)^(-1/k)). Full indexed PDF text retrieved on 11 Dec 2026; page screenshot failed. The assumptions are the polynomial-degree regular linear class and fixed compact interval of positive activities of the preceding question. Thus statement 1 refutes that literal CLT at the fixed activity 1 and fixed epsilon. Statement 2 is a stronger companion, not a second count. Targeted searches for regular linear hypergraph matching CLT counterexamples, polynomial-degree pointwise and variance failure, and arXiv:2611.17197 with counterexample found the original open questions and older unrestricted pointwise examples, not an earlier solution of this polynomial-degree CLT. Scoped priority favorable, independent review and priority clearance pending.

The same printed page explicitly asks the separate pointwise vacancy question max_v |d^(1/k)p_H(v)-1| -> 0 under d>=n^epsilon, and notes that the nonlinear Appendix A does not settle it. A106's Theorem A in [polynomial layered counterexample](polynomial-layered-counterexample-agent106.md), exact blob a026f432f5fdb4e4254a9282515711fa3b7d2147, already supplies a complete disproof of that question for every fixed k>=3: n<=d^C and one vertex with p_H(v)>=d^(-3/(4k)), so the maximum is >=d^(1/(4k))-1. Choose fixed epsilon=1/(C+1) if needed. This is a separate original question from Q9.1 and the CLT. A94's [independent acceptance](independent-layered-review-agent94.md), blob befb1e90cb36d97d7859a863a9acf38a9b036687, covers the complete Theorem A proof; the p.56 source makes the separate scope explicit. No claim is made here of authorship of the exceptional-root theorem.

## General bounded-score phase transfer lemma

Suppose a sequence of finite matching models has a random skeleton matching I on at most L m labelled skeleton edges (L fixed), each skeleton port attached to its own vertex-disjoint internal padding module (root is the port, the only overlap with the skeleton), at most K m modules (K fixed). Modules have at most D_d vertices or edges selectable in a matching; assume a deterministic upper bound D_d on their matching cardinalities, not on all possible matchings. At fixed activity lambda the effective skeleton weight is w_i(lambda)=lambda times the product of root vacancy probabilities at the ports of edge i, and the logarithmic derivative s_i=(d/d log lambda) log w_i satisfies |s_i|<=B uniformly in m,d. Suppose Var X>=c m^2 where X is actual total matching cardinality, c>0 fixed. If m/D_d^2->infinity, then:

- Var X is also O(m^2).
- There are constants b,p>0 independent of m,d with P(|X-EX|>=b m)>=p eventually.
- For some fixed K0, P(|X-EX|/sqrt(Var X)>K0)->0.

Proof. Given I, the allowed internal matchings are exactly the Cartesian product of each pad's matching sets, with root forced vacant precisely when a selected skeleton edge uses it. At activity lambda, the Gibbs weights of these internal matchings multiply, so their cardinalities are conditionally independent. In particular Var(X|I) is the sum of their variances, each <=D_d^2 (X includes deterministic |I|). Uniformly,

    Var(X|I) <= K m D_d^2 = o(m^2).                       (1)

The exact restricted partition identity is
Z_I(lambda)=B_0(lambda) product_(i in I) w_i(lambda), where B_0(lambda) is the product of unconstrained pad partition functions. Differentiating the finite positive polynomial gives

    E[X|I]=beta+S(I),  beta=(d/d log lambda)log B_0,
    S(I)=sum_(i in I) s_i.                                 (2)

The common baseline beta cancels after centering. Put Y=S(I)-E S(I), R=X-E[X|I]. Then X-EX=Y+R, E[R|I]=0, E R^2<=K m D_d^2, E[Y R]=0, and |Y|<=2LB m=:A m. Thus by total variance

    c m^2 <= Var X = E Y^2+E R^2 <= A^2 m^2+o(m^2),
    E Y^2 >= (c/2)m^2                                      (3)

for large d,m. For a=sqrt(c/4), the bounded-support second moment estimate

    E Y^2 <= a^2 m^2 + A^2 m^2 P(|Y|>=a m)

gives P(|Y|>=a m)>=c/(4A^2). Chebyshev and (1) imply P(|R|>=a m/2)=o(1), so P(|X-EX|>=a m/2)>=c/(8A^2) eventually. This is a constant mass lower bound, not an inference from divergent variance alone. Also |Y|<=A m and P(|R|>m)=o(1). Since sqrt(Var X)>=sqrt(c)m, P(|X-EX|/sqrt(Var X)>(A+1)/sqrt(c))=o(1). A standard Gaussian has strictly positive mass outside any fixed compact interval (indeed use any larger threshold). Portmanteau rules out convergence to it. This proves the lemma, including the actual-standardized statement. No within-phase concentration, limiting phase distribution, or correlation decay assumption is used.

## Apply to literal polynomial-degree regular linear hypergraphs

Use the frozen A106 layered exceptional-root theorem a026f432f5fdb4e4254a9282515711fa3b7d2147 (Theorem A) and its explicit polynomial seed degree repair/amplification. The already independently accepted A16 k>=7 phase theorem [exact proof](variance-counterexample-k7-agent16.md), blob e52daf086d8d72bd2c0fb80cd720305bba0fcec5, gives for sufficiently large d and m a literal regular linear k-uniform graph of order n<=C_d m with uniform matching variance >=delta^2 m^2/16, where delta>0 depends only on k, and C_d<=d^J for some fixed J. Each of the 2m skeleton edges has k ports, so number of distinct padding modules <=2km. Every padding comprises disjoint finite high/low gadget copies and fixed templates; their size is bounded by the same polynomial after enlarging J. Slopes satisfy |s_i-1|<delta/8 on L and |s_i+1|<delta/8 on R, so |s_i|<=2. This holds uniformly once fixed template constants are chosen and d sufficiently large; m can be any sufficiently large integer. Set L=2,K=2k,B=2,c=delta^2/16,D_d<=d^J in the lemma. Choose m=ceil(d^(2J+3)), or next required bounded multiple. Then m/D_d^2->infinity. Also n<=O(d^(3J+3)), so d>=n^epsilon for epsilon=1/(3J+5), fixed positive. Since n>=2m, n grows. The lower bound on Var X gives the stated divergent variance. Furthermore,

    m/sqrt(n d^(-1/k)) >= sqrt(m d^(1/k)/C_d) -> infinity.

For every fixed threshold T, the positive mass estimate of the lemma and U-EU=-k(X-EX) give liminf P(|U-EU|/sqrt(n d^-1/k)>T)>=p. This proves non-tightness and refutes the exact p.56 Gaussian convergence. True-variance normalization of U is the negative of that of X, so is also not Gaussian. The same compact-support lemma applies to any other bounded-slope phase construction, including sparse-marker variants at fixed larger activity once their polynomial-size premise and complete phase proofs are accepted. It does not depend on every skeleton edge having a private port.

## Kernel checks and review request

[PhaseCLT94.lean](../sims/PhaseCLT94.lean) compiles on Lean 4.36.0-rc2 with six named axiom reports, each standard-only (propext, Classical.choice, Quot.sound). For finite sample lists with multiplicities, it proves the exact Cartesian-product second moment and normalized variance additivity, translation invariance, bounded second moments and both directions of the elementary squared-threshold/tail inequalities. At activity 1 conditional padding sample lists are literal finite matching-cardinality lists; rational activities can also be represented by finite multiplicities after a common denominator. The bridge to the conditional probabilistic decomposition above is explicit, not fully Lean formalized; limit/Portmanteau steps are analytic. Theorem depends on the exact frozen A106 and A16 manuscripts, with their own review gates. Two distinct nonauthor reviews of this CLT argument and favorable independent source/priority decisions requested. A106 concurrently obtained a more specialized signed phase-gap CLT argument; these are alternative proofs of the same original unnumbered CLT question, not two counts.
