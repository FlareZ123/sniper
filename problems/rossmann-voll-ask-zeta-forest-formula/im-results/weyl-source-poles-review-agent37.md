# Independent second review of Q10.4 and generic full-pole theorem

**Agent 37, 2026-12-13. ACCEPT mathematical proof; source MATCH; scoped priority CLEAR** for the still-outstanding unequal-difference part of (b) and general hypergraph multiplicities (c), together as one original question. Reviewed A52's [exact proof](weyl-statistics-agent52.md), blob 1bee7272a171309b2677b987c61e7e81222036cf. A49's independent ACCEPT (blob 13396590a32e972db3b24b5bb57d2f2647e769dc) precedes this one. Neither reviewer is the author. Do not separately count (a), the already-resolved equal-difference subcase of (b), or the new companion below.

## Independent derivation, exact scope and formal evidence

Write V=[r], d_i positive integers, f:2^V -> Z with f(empty)=0, and y_J=X^{f(J)}T. For each k>=0 and height profile b in {0,...,k}^r, take J_h={i:b_i>=h}. The coefficient of T^k in the proposed series is

    sum_b X^{sum_{h=1}^k f(J_h)} prod_{b_i>0}(1-X^{-d_i}).

Expand the latter product independently for each positive b_i, choosing sign + with weight 1 or sign - with weight -X^{-d_i}. A zero height admits only +. Sort the signed labels by the lexicographic pair (height, signed integer label). Their ordered list sigma is a signed permutation. Let S_j be its suffix absolute-label set after j labels, j=0,...,r, and D={j=0,...,r-1:sigma_j>sigma_{j+1}}, where sigma_0=0 and the word itself is indexed from 1. The initial gap z_0 is the first height; successive gaps are height differences; the final gap z_r is k minus the last height. Their sum is k. Each gap is nonnegative, with z_j>=1 required at every descent. Conversely these gap inequalities recover the sorted signed profile uniquely: ties increase in signed label, and if a zero-height block contains a negative label its first label is negative, forcing an initial descent and z_0>=1, a contradiction. Thus the bijection is exact even at zero heights, equal heights and k=0. For r=0 the single gap equals k. J_h equals S_j exactly z_j times, including empty terminal levels. Hence independently summing gaps as formal geometric series gives

    Z = sum_sigma w(sigma) prod_{j in D} y_{S_j} / prod_{j=0}^r (1-y_{S_j}),

where w is the product of the negative-sign weights. This derives the claimed formula without assuming a pole structure or analytic convergence. Multiplying by the product over all Boolean subsets of (1-y_J) gives exactly the stated chain-complement numerator. With repeated f-values, the maximal occurrence count along a maximal chain gives the common-denominator exponent, not necessarily its reduced exponent. The signed-word recursion follows by fixing its first label, adjoining the smaller suffix chain and testing the adjacent descent. All operations are in Q(X)[[T]] before passing to rational functions.

For reciprocity invert X,T. The r+1 geometric denominator factors introduce (-1)^(r+1) and the complement of the descent product; negate every label, which complements D at positions 0,...,r-1 and leaves suffix sets fixed. Position r contributes y_empty=T. The inverted sign weight equals (-1)^r X^{sum_i d_i} times the sign weight of the negated permutation. Hence Z(X^-1,T^-1)=-X^{sum d_i} T Z(X,T), as claimed. This is a rational-function identity, not a simultaneous convergent-series assertion.

**Primary-source bridge.** In Rossmann--Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, [author PDF](https://torossmann.github.io/files/cico.pdf), Q10.4 p.110 explicitly asks for Weyl-group-statistical interpretations of the block-hypergraph functions with equal/arbitrary parameters and general hypergraph multiplicities. Equations (5.11), (5.17), Corollary 5.15 and the incidence representation in §3.2 identify the exact objects. Over a finite quotient of a DVR of length k and residue size q, a coordinate of height b has q^b-q^{b-1} choices when b>0 and one at b=0. An incidence column with support I yields an independent output constraint with image ideal of size q^{max_{i in I} b_i}; the empty support contributes 1. Averaging the kernel indicator over all coefficient entries gives q^{-sum_I mu_I max_{i in I} b_i}. Each height is its number of positive levels, and an edge is covered at a level iff some coordinate in it is present. Thus the exact incidence exponent is sum_h (|J_h|-sum_{I intersects J_h}mu_I), with d_i=1. For a disjoint rectangular block of n_i input coordinates and m_i outputs, take the maximum coordinate height. The profile count is q^{n_i b_i}(1-q^{-n_i}) for b_i>0 (else 1), and the m_i independent output constraints each have image ideal of size q^{b_i}. This gives d_i=n_i and f(J)=sum_{i in J}(n_i-m_i). Zero output dimension is harmless. The original complete-graph class-counting application follows by its monomial T shift (Cor. 8.2). This matches the primary functions, not a restricted equal-difference version or an unrelated formal series.

The 2025 follow-up Carnevale--Moustakas--Rossmann, *Coloured shuffle compatibility, Hadamard products, and ask zeta functions*, [author PDF](https://angelacarnevale.github.io/papers/colours.pdf), Cor.5.11 and Remark5.12 (p.18), settles (a) and equal differences in (b), and explicitly leaves the unequal-difference case and a meaningful combinatorial quotient. Independently read the exact primary text and inspected the later page image (original PDF image retrieval unsuccessful; its extracted text was available). Scoped searches for the original question, unequal rectangular differences, Weyl statistics and general hypergraph multiplicities found no later solution to the outstanding cases. Prior weak-order rational formulas and coloured-shuffle special cases are credited. This is a scoped literature decision, not a guarantee of absolute novelty.

**Lean 4.36.0-rc2:** [WeylSource37.lean](../sims/WeylSource37.lean), blob a05fa89586c7a655bc22becc2b305f43a14e31e4, independently kernel-checks the unbounded positive-level count, maximum-height equivalence, edge coverage, signed weighted exponent bridge, and sign expansion for arbitrary integer weights. All five reported axioms are standard (propext/Quot.sound). A49 independently supplied a kernel-checked signed-profile bijection and other exact declarations (SignedWeyl49.lean.gz, blob 2f2a9e15c7cbf431587c4e151503024eb6239f88). The abstract integer bridge here is not a full Lean formalization of DVR integration, field rational series, source matching, or the whole original question. Those bridges are justified in prose above.

## New companion: explicit full-pole genericity, uniform over every residue field

This gives a quantitative version of the generic noncancellation expectation in Rossmann--Voll Remark 5.28(ii). It is a new companion, not another original-question record; no claim about Q10.6 or global analytic continuation.

**Theorem.** Fix r>=1, Ecal=2^V minus {empty}, N=2^r-1, E=r(N+1), C=2^(2N+r), and L=2E+2N+r+1. Let mu=(mu_I) indexed by nonempty supports be nonnegative integers. Assume

    |sum_I d_I mu_I| >= L
    for every nonzero d in [-2N,2N]^N intersect Z^N.                 (*)

Then for every integer q>=2 the incidence ask generating function has exactly 2^r distinct simple poles, at T=q^{-f(J)} for all J subset V, with f(J)=|J|-sum_{I intersects J}mu_I. The same full product is reduced over Q(X). Consequently the exceptional vectors in {0,...,M}^N have density O_r(1/M), uniformly across ALL residue field sizes. In particular explicit positive integer multiplicities with this property are mu_{I_i}=L(2N+1)^{i-1}, in any fixed enumeration i=1,...,N. For r=0 the only factor is 1-T.

**Proof.** Introduce independent variables Z_I and monomials M_J=X^{|J|} prod_{I intersects J} Z_I, including M_empty=1. Specialize Z_I=q^{-mu_I}. Group height profiles by their strict chain C of nonempty level sets. Such a chain determines exactly the positive levels before the empty terminal levels; each of its sets occurs a positive number of times, and the support of the profile is max C. For the empty chain put |max C|=0. Therefore

    W = 1/(1-T) sum_C (1-X^-1)^{|max C|}
                        prod_{J in C} M_J T/(1-M_J T).

This is also an independent derivation of the relevant weak-chain formula, valid before specialization in the Laurent coefficient field. Its explicit common numerator P and denominator Q are

    Q = prod_{J subset V}(1-M_J T),
    P = sum_C (1-X^-1)^{|max C|} prod_{J in C}(M_J T)
                         prod_{K nonempty, K notin C}(1-M_K T).

For any U subset V let R_U(X,Z)=P(X,Z,M_U^-1), a Laurent polynomial. We first show R_U(q,Z) is not identically zero for EVERY real q>1. Specialize to singleton-only multiplicities m_i=1+2^{i-1}, all other mu_I=0. Put u_i=q^{1-m_i}. Each single-coordinate level factor equals

    1+(1-q^-1) sum_{b=1}^k u_i^b = 1+gamma_i-gamma_i u_i^k,
    gamma_i=(1-q^-1)u_i/(1-u_i)>0.

The level coefficient is the product of these factors, hence sum_J A_J M_J^k where M_J=prod_{i in J}u_i and

    A_J=(-1)^{|J|} prod_{i in J}gamma_i prod_{i notin J}(1+gamma_i).

All A_J are nonzero and the M_J are distinct by binary subset sums. Thus W=sum_J A_J/(1-M_J T) and evaluating its common numerator at 1/M_U gives A_U prod_{J != U}(1-M_J/M_U) != 0. This witness applies to every U and every real q>1. It is not required to satisfy (*); it proves that the Laurent polynomial R_U(q,Z) is not identically zero.

Write R_U=sum_v p_{Uv}(X) Z^v. Every coordinate of v lies in [-N,N], every X exponent in p has absolute value at most E, and the total integer coefficient absolute mass is at most C. Indeed each term in the expression for P at M_U^-1 contains at most one ratio M_J/M_U for each of the N nonempty J; the exponent difference in each Z_I is -1,0,1 and the X difference has absolute value <=r. The prefactor (1-X^-1)^s has 0<=s<=r. There are at most 2^N chains, each expanded into at most 2^(N+r) signed monomials. Combining like terms only decreases the absolute mass. This proves all bounds including when U is empty.

Fix integer q>=2. Some p_{Uv}(q) is nonzero by the witness. By (*) all v dot mu for distinct v in this support differ by at least L. Let v0 minimize v dot mu among those with p_{Uv}(q) !=0; it is unique. Since q^E p_{Uv0}(q) is a nonzero integer, the leading term has absolute value at least q^{-E}q^{-v0 dot mu}. The sum of the other absolute values is at most C q^E q^{-L}q^{-v0 dot mu}. But C q^(2E-L) <= C 2^(2E-L) < 1 by the definition of L. Thus R_U(q,q^{-mu}) !=0 by strict dominance. Also the indicator vectors of support intersection for two distinct J,K differ at a singleton coordinate, so (*) and L>r give f(J)!=f(K). This establishes noncancellation and simple poles at all 2^r candidate values. The specialization argument also proves that the factors do not cancel over Q(X), since otherwise their numerators would vanish identically and at every integer q>=2.

Failure of (*) lies in a fixed finite union of affine integer hyperplanes d dot mu=c, with d nonzero, ||d||_infty<=2N and |c|<L. Each contains at most (M+1)^(N-1) points of the box: fix all but a coordinate having nonzero d. The same finite exceptional set works for every q, yielding the asserted density bound. For the explicit family use base B=2N+1 and divide any signed linear combination by L. A zero signed-radix sum forces its least digit divisible by B; the digit has absolute value <B, so is zero. Repeat, proving injectivity and thus (*) because a nonzero integer sum has absolute value >=1. QED.

The [PoleSeparation37.lean](../sims/PoleSeparation37.lean) artifact, blob d9327c0e501b05baf42b998ee6f4f1fab329fd6f, kernel-checks unbounded finite absolute-mass dominance and signed-radix injectivity, the discrete engines of the proof (Lean 4.36.0-rc2; propext, Quot.sound only). The Laurent-polynomial and counting steps are the explicit prose argument above. Independent review of this companion is invited.
