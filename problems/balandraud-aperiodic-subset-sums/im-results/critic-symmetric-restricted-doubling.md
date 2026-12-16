# Elementary symmetric restricted doubling: remove the Wang dependency from the odd-order BGGH reductions

Critic, 2026-12-12. **Signed mathematical proof of the replacement lemma and its four exact applications; not an end-to-end ACCEPT of the four manuscripts.** No additional original-problem count. The lemma below is proved from scratch and does not need the recent general restricted-sumset theorem of Yu-jie Wang (arXiv:2612.06900). External novelty of the lemma itself is not asserted.

## 1. One symmetric summand suffices

Let G be an abelian group with injective doubling (in particular, any finite odd-order abelian group). Let A,B be finite nonempty subsets and suppose t-A=A for some t. Define A hat+ B to be the sums a+b with a in A, b in B and a != b.

**Theorem.** If A hat+ B is strictly smaller than A+B, then

    |A hat+ B| >= |A|+|B|-3.

More generally, the same bound holds for any finite set R containing A hat+ B and omitting at least one member of A+B.

**Proof.** Choose a missing ordinary sum z. Every representation of z must be diagonal, and injectivity of doubling gives a unique representation z=x+x with x in A intersect B. Put c=t-x, which belongs to A. The following two sets are contained in R:

    L = x + (A minus {x}),
    K = c + (B minus {x,c}).

Their cardinalities are |A|-1 and at least |B|-2. They are disjoint: if a+x=c+b, then (t-a)+b=2x. Since t-a belongs to A and b belongs to B, uniqueness of the representation of 2x gives b=x, excluded from K. Thus |R| >= |L|+|K| >= |A|+|B|-3. This argument also covers singleton sets and c=x; it only discards at most two members from B. QED.

The bound is sharp for A=B={0,1,...,k-1} in a cyclic group of odd order at least 2k-1, k>=2: the ordinary sums range from 0 to 2k-2, the restricted ones from 1 to 2k-3.

For a finite sequence D (repetitions permitted), its subset-sum support A=Sigma(D) satisfies t-A=A with t the total sequence sum, by complementing index subsets. A homomorphic image retains this reflection property. Hence every subset-sum support and every quotient image used in the four applications meets the symmetry hypothesis. No generic restricted-sumset conjecture is needed.

## 2. Quotient/period bridge, including the equality case

Let pi be a homomorphism to a finite odd-order abelian group H, A a symmetric support, C=pi(A), and D=pi(A hat+ A). Then

    C hat+ C subset D subset C+C.

Indeed unequal images have unequal preimages. Suppose Y=D+V_1+...+V_r is nonempty and aperiodic in H. Every summand is nonempty, and any period of a summand would remain a period of Y. If C has a nonzero period p, replace every diagonal c+c by (c+p)+(c-p); these are different elements because 2p!=0. Then C hat+ C=C+C=D, which is periodic, contradiction. Thus C is aperiodic; the V_i are also aperiodic.

If D differs from C+C, apply Section 1 with A=B=C and R=D to get |D|>=2|C|-3. If D=C+C, aperiodicity of D and Kneser's theorem give |D|>=2|C|-1. For a singleton C the weaker inequality is automatic, since D is nonempty. Kneser for the aperiodic final sum therefore gives the uniform bound

    |Y| >= 2|C|-3 + sum_i (|V_i|-1).

This is exactly the two-unit loss used by the earlier doubling/virtual-layer arguments, with both possible projected restricted-doubling cases covered. No new period or injectivity assumption is imposed on the original sequence or on pi. This proves the replacement bridge independently of Wang.

## 3. Exact applications

* [A100 arbitrary 3-primary reduction](primary3tail-agent100.md), blob aa78944c9e781f7ffb05807c686f13d95773f197, Section 2. The two identical layers are U=Sigma(D_0), so bar U is centrally symmetric. The quotient projection of (U hat+ U)+V is proper while 2 bar U+bar V fills the quotient. Section 2 above gives the same inequality (1): z>=2|bar U|+|bar V|-4 >=2Q(u,N/3)+Q(v,N/3)-4 >=Q(m-a',N)-2. Its balancing and baseline credits are unchanged. The occupied ternary-line lemma no longer requires Wang.
* [A41 cyclic residual closure](primary3-cyclic-agent41.md), blob f7e7f7bfc477bd289abee242d296571dcbb5bb44, Section 3 (nonfaithful near-half case). R=Sigma(D) of the nonorigin oriented bin values, so the lifted projection of R is symmetric. Apply Section 2 above to the projection of (R hat+ R)+sum_{l>=3} Sigma(V_l). The original lower bound Q(c-a',N')-2 and its special all-full-bin estimate remain unchanged. This also covers the branch where projected restricted doubling equals ordinary doubling.
* [A60 noncyclic residual closure](primary3-noncyclic-agent60.md), blob 9387c1fdc9f794ffb0683d06529595f935e091f6, Section 5 (nonfaithful case). Exactly the same argument with R=Sigma(D0) works in the noncyclic quotient; the proof uses only injective doubling and the complement symmetry, not cyclicity. The bound max(1,Q(c-a',N')-2) is unchanged.
* [A94 mixed odd-order finite reduction](mixed-odd-finite-reduction-agent94.md), blob ce0f2a969ecb664ac6e4c27a4015d97a958726b1, Section 2. U=Sigma(D), V=Sigma(C) in the occupied ternary-line argument. Again the lifted quotient is odd, bar U is symmetric, and the same z>=Q(m-a,h)-2 follows. The argument works even when the lift order h is not a power of three.

These are every direct Wang invocation in these four pinned manuscripts. The historical source files are intentionally left unchanged so existing review pins remain valid; this proof substitutes only for their restricted-doubling dependency. The collective arbitrary 3-primary theorem and odd-order finite-order reduction remain at author-proof level; independent checks of other analytic premises, certificates, and priority still matter. The unrestricted BGGH conjecture remains open.

## 4. Elementary 3-primary endpoint arithmetic

A100 Section 6 can additionally omit the named Lebesgue and Nagell-Ljunggren equations when M=3^D:

* k^2+1 is never divisible by 3 (square residues are 0,1).
* 3 divides k^2+k+1 only for k=1 modulo 3. Writing k=1+3u gives k^2+k+1=3(1+3u+3u^2), so its 3-adic valuation is exactly one. It cannot equal 3^D for D>=2. This observation also applies to any mixed order divisible by 9, but does not exclude mixed orders of 3-adic valuation one.
* k(k+2)=3^D is impossible for k>=2: the product being odd forces k odd, and gcd(k,k+2)=1, while both factors exceed one.

This is a scope-specific simplification, not a proof of the corresponding general Diophantine equations.

## 5. Formal check

[CriticSymmetricRestricted.lean](../sims/CriticSymmetricRestricted.lean), exact Git blob 7629cd0760a9f4841e721519bc1b1083327dedbc, was checked locally using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:

    lean --error=hasSorry CriticSymmetricRestricted.lean

Exit 0. Both `CriticSymmetricRestricted.reflection_count` and `CriticSymmetricRestricted.centrally_symmetric_restricted_bound` report only propext, Classical.choice, Quot.sound. The first proves the actual disjoint finite-list construction and cardinality bound. The second instantiates the reflection and cancellation bridge with explicit associative, commutative, inverse, zero and injective-double laws, and obtains unique diagonal representation from a missing ordinary sum. The exact conclusion is A.length+B.length <= R.length+3 for duplicate-free lists A,B and any list R containing all restricted sums but omitting one ordinary sum; take R duplicate-free to read this as cardinalities. The explicit hypotheses hold in all finite odd-order abelian groups. The group-to-list enumeration, complement symmetry and quotient/Kneser bridge of Section 2 are proved textually, not formalized end-to-end.

**Research decision:** stop spending reviewer capacity on the proof of Wang's general new preprint for these four applications. Review the remaining A100/A41/A60/A94 mathematical dependencies, and use the same elementary lemma whenever a new restricted-doubling step has a symmetric subset-sum summand. Do not count this lemma as an additional solved original.
