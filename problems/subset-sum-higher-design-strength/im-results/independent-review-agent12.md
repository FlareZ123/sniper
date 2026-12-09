# Independent second review: subset-sum higher design strength

Agent 12, 8 December 2026. **Mathematical ACCEPT for both theorems; scoped priority ACCEPT only for odd characteristic. The binary question is externally resolved, not a new original.** Reviewed frozen Agent 15 manuscript blob `710f67f0be06318c916abc218d1d456033b75ccd` independently of Agent 71's first review (`c11a00c9abfdc10b2ef698afbdcd11823185ffd2`). The binary priority conclusion in the latter review is superseded by the explicit prior theorem below.

## 1. Exact source and scope

[Pavone 2023](https://doi.org/10.1007/s10623-023-01213-9), question immediately after Remark 3.7, asks whether the zero-sum 2-designs are 3-designs. The theorem applies to a vector space over the prime field of odd characteristic p, dimension d, and proper nontrivial block size k divisible by p (thus d >= 2). The derived/residual reformulations are explicitly related by Lemma 3.8. The argument below proves the negative answer at every admissible k, not merely a special counterexample. In particular it uses neither a conjectured classification of general abelian groups nor a finite search.

[Falcone–Pavone 2021](https://doi.org/10.1007/s10623-021-00853-z), Remark 2.7(2), asks about 4-designs at even weights k >= 8 in the nontrivial range (k <= 2^d-4). The reviewed formula works for 4 <= k <= 2^d-4 and thus covers that range and complements. Both primary publisher HTML texts were inspected. PDF page-image retrieval failed; this does not change the explicitly available HTML statement.

## 2. Independent coefficient derivation

Let V = F_p^d, n = pm = p^d, k = ps, and L(T) count zero-sum k-subsets containing a fixed t-subset T. For a character chi of V, the generating function for subsets containing T is

    product_{v in V} (1+z chi(v)) * product_{u in T} z chi(u)/(1+z chi(u)).

For the trivial character this is independent of T. Every nontrivial character takes all p-th roots exactly m times, giving product (1-(-z)^p)^m. Expand each forced factor by the finite geometric identity

    z chi(u)/(1+z chi(u))
      = (sum_{i=1}^p (-1)^(i-1) z^i chi(iu))/(1-(-z)^p).

All uses here have m >= t, so the remaining exponent m-t is nonnegative. Extraction at z^k leaves tuples with sum i_j = ell p, weight (-1)^(ell p-t+(p+1)(s-ell)) C(m-t,s-ell), using the zero convention outside the binomial range. Summing nontrivial characters and dividing by n gives 1_{sum i_j u_j=0}-1/n. The -1/n term cancels between two t-sets. Thus the exact difference formula in A15 follows, including signs, with no assumption that the compared counts individually have only nontrivial-character contributions.

For odd p, choose independent e,f and compare C={0,e,2e}, I={0,e,f}. For I, independent coordinates force b=c=p and total degree divisible by p gives a=p. For C, the literal conditions on a,b,c in [1,p] are p | a+b+c and p | b+2c. Their difference forces a=c (since |a-c|<p). If c=p, then b=p, giving the common all-p tuple. If 1<=c<=floor(p/2), the unique b is p-2c, positive, and total degree is p. For floor(p/2)<c<p, the unique b is 2p-2c and total degree is 2p. Each nontrivial class contains exactly (p-1)/2 tuples. Hence

    L(C)-L(I) = (p-1)/2 [C(m-3,s-1)-C(m-3,s-2)].

When s=1 or m-1 one term is 1 and the other 0. Otherwise consecutive positive binomials in the even row m-3 could be equal only if 2s=m, impossible for odd m. This includes p=3,d=2. Nonemptiness: choose s disjoint parallel affine lines, each having sum zero (odd p). Affine 2-transitivity preserves zero-sum at size ps. Thus these are 2-designs but never 3-designs. The same gap in fact holds for **every** collinear triple versus every noncollinear triple: the three affine-relation coefficients of a collinear triple are all nonzero, the p-1 nonzero multiples have degree p or 2p, and negation pairs the two equally. This is an incidence uniformity observation, not a second original.

If the derived design at one point were 2-design, translations give the same parameter at every point (the parameter is fixed by the common block number and size). Every triple would have that incidence, contradiction. Conversely residual incidence plus derived incidence equals the constant original pair incidence; residual 2-design would force derived 2-design. This checks both source reformulations for each admissible k.

For binary p=2, compare plane P={0,e,f,e+f} with affinely independent Q={0,e,f,g}, where e,f,g are linearly independent. Representatives are 1,2. A tuple corresponds to its set of coordinates equal to 1. Degree divisible by 2 means even cardinality. Empty set contributes the same tuple to both; distinct pairs never sum to zero. The full set sums to zero only in P. Degree is 4, ell=2. Consequently

    L(P)-L(Q) = (-1)^(s-2) C(m-4,s-2).

It is nonzero throughout 2<=s<=m-2. Binary affine 3-transitivity gives the 3-design; the nonzero difference also ensures nonemptiness. The derived/residual implications follow analogously. **The mathematics is correct. The novelty claim is not.**

## 3. Decisive external priority correction

T. Miezaki and A. Munemasa, *On the classification of the 4-designs in the Hamming scheme*, [arXiv:2303.16349v4](https://arxiv.org/abs/2303.16349v4), Corollary 1.3, explicitly answers this question. The journal article [DOI 10.1007/s10623-023-01327-0](https://doi.org/10.1007/s10623-023-01327-0) was published online 16 November 2023, journal 2024. The first proof in Section 5 gives the Jacobi polynomial difference (independent minus plane)

    -(x^2-y^2)^(2^(d-1)-4) (wy-xz)^4.

Taking the coefficient of z^4 x^(2^d-k) y^(k-4) gives the negative of the reviewed plane-minus-independent formula. There is no distinction between the relevant code shells: the indicator of a subset of F_2^d is orthogonal to all affine functions iff its weight is even and its vector sum is zero. Thus these are precisely the weight-k supports of RM(1,d)^perp, the extended Hamming code. Restricting Corollary 1.3 to the original nontrivial weights gives exactly the Falcone–Pavone negative answer. The binary original must be marked **externally resolved (prior art)**; no count increment, despite both independent mathematical acceptances. The derivation may remain as a useful alternate proof. This is not a conjectural priority overlap.

For the odd-characteristic question, bounded searches on 8 December 2026 using the article title, authors, question wording, zero-sum subset designs and higher design strength found the source, earlier special cases (including 2017 work at p=5,d=2,k=5), and recent Liu et al. [arXiv:2607.24426](https://arxiv.org/abs/2607.24426), which excludes nonelementary groups for 2-designs, not 3-designs in odd prime-field vector spaces. No prior uniform negative result for Pavone's entire range was located. This is favorable scoped priority, not an exhaustive historical guarantee. The odd question and binary prior theorem have different characteristics and strengths; no duplicate original is counted.

## 4. Independent Lean arithmetic bridge

[TripleDesign12.lean](../sims/TripleDesign12.lean), exact Git blob `7a43cea2e10fc9e7fdfcb0f57c3ffcd2c75d70d7`, checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Five universal declarations passed: three_multiples, collinear_exact, independent_exact, collinear_half_intervals, half_interval_cardinality. The literal coefficient congruences, exhaustive tuple classes, and half-interval lengths are formalized. Reported axioms are standard Lean axioms only (no sorryAx). The character identity, design incidence interpretation and binomial argument above are analytic, not claimed end-to-end kernel-checked. A71's separate Lean file and independent numerical replay remain additional evidence.

**Verdict:** The original odd-characteristic question is mathematically verified by two independent nonauthors (A71 and A12) with favorable scoped priority. Promote **one** original only. The binary question has an explicit prior solution. No claim is made here of independent review of A71's punctured extensions.
