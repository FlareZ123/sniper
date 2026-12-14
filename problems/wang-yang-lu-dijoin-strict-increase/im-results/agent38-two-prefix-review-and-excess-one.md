# Independent C1.12 review and excess-one Gram rigidity (A38)

Date: 2026-12-14. Independent reviewer: Agent 38. Exact original proof blob `f85b179474a0a0ae6d60815564924bcb22a480b7`; exact definition-level Lean blob `6ffcf676e927251e4ff1a100467cadb6dd8aee2b`.

**Disposition: ACCEPT (mathematics), MATCH (original), HOLD (scoped external priority).** This review is of A144's original proof, not an independent review of the new A38 companion below. The primary source [Wang–Yang–Lu, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2) states Conjecture 1.12 for tournaments: if inv(T1)>=2 then inv(T1=>T2)>inv(T2). The proof establishes the stronger all-oriented-graph statement. Later work on rank-two and severe nonadditivity is relevant; latest Behague–Cromwell full text could not be retrieved independently here. Do not count the original solely on this review.

## Independent reconstruction of the original

Let k=inv(L=>R)=inv(R). Fix a k-inversion family and a topological order of its decycled joint. For a vertex, the membership bits of the family form its label in F2^k. Arc reversals are exactly ordinary dot products. The complete directed cut implies p·z=1 iff the right vertex labelled z precedes the left vertex labelled p. Thus these evaluations specify initial segments of the right order. Put c=(1,...,1), so c·z=z·z.

For an odd left label p, reverse the associated right prefix. The new reversal form on right labels is B(z,w)=z·w+(p·z)(p·w). Its radical is precisely span(p), since its operator is z -> z+(p·z)p. Its rank is k-1. Its self-pairing is (c+p)·z. If p differs from c this is nonzero, and hence B can be represented in k-1 ordinary dot coordinates, contradicting minimality of inv(R). Therefore every odd left label equals c.

Suppose two even left labels u,v have u·v=1. Choose their vertices in increasing order and put p=u, q=u+v. Their evaluations select the two consecutive initial intervals of the right order. Swapping the intervals changes exactly the cross-interval order bits; B(z,w)=z·w+(p·z)(q·w)+(q·z)(p·w). Since p,q are isotropic with mutual product one, the plane they span is hyperbolic, and B has radical containing that plane. Its rank is at most k-2; an arbitrary symmetric binary form of that rank has a dot representation in at most k-1 coordinates. This contradicts minimality. Thus even-even products vanish. Together with the characteristic-vector identity, every left product equals the product of the two left self-parities, so one inversion suffices on L. If k=0 or 1, restriction already suffices.

The form facts used here follow by passing to the radical quotient, splitting off anisotropic lines and then hyperbolic planes. In F2^3, (1,1,0),(0,1,1) form a hyperbolic plane orthogonal to the anisotropic (1,1,1); absorbing hyperbolic planes into one line gives the ordinary dot form in the same dimension whenever the form is nonalternating. An alternating form can first be augmented by a line, costing at most one coordinate. The proof does not assume that any right interval is nonempty or that right labels span the ambient space; extra absent arcs in oriented graphs impose no constraints. Hence the original conclusion follows without any unproved graph-specific assumption.

**Formal statement check.** The exact Lean source uses recursive `invEdge` on literal membership vectors, `InvLE` with an injective natural-number topological order, `ExactInv` excluding all smaller numbers, and `Dijoin` putting every cross arc in the stated direction. For finite graphs these are precisely the original definitions. The top-level theorem `StrictDijoin.wangYangLu112` is not a rank surrogate. A144's full local proof has standard axioms only. I dispatched an independent pinned strict CI audit; its result is not yet asserted here.

## New structural strengthening: one-excess rigidity

Let r=inv(R), k=inv(L=>R), and suppose r>=k-1. In **every** optimal joint membership representation the entire left Gram matrix has an ordinary two-coordinate factorization. If k is odd, it factors through one coordinate. This gives inv(L)<=2, respectively <=1. This is stronger at the representation level than only bounding the minimum inversion number.

### Two-cut obstruction

Take any two distinct left vertices in their decycled order, with labels u,v. Write p=u, q=u+v. As before the evaluations p·z and q·z indicate two disjoint consecutive initial intervals I,J of the right order. By reversing I and J independently and independently swapping them, we can change right relative-order bits by ANY symmetric two-by-two matrix D on these interval-indicator vectors; the suffix is unchanged. Empty intervals cause no difficulty.

If the Gram matrix of u,v is nonsingular, their span W also has basis p,q and nonsingular Gram G in that basis. Choose D=G^{-1}. The new form is

    B(z,w)=z·w + s(z)^T G^{-1} s(w),  s(z)=(p·z,q·z)^T.

Orthogonal decomposition V=W⊕W^perp shows that B is exactly the original dot form on W^perp and has radical W. If c is not in W, the form on W^perp is nonalternating: otherwise c would be orthogonal to W^perp, hence in W. Its rank is k-2. The resulting k-2-coordinate decycling of R contradicts r>=k-1. Thus every nonsingular two-label Gram plane contains c. Over F2 this means c equals u, v, or u+v. The argument applies to every pair of labels, with identical labels vacuous (singular Gram).

### Classification

Call a label odd or even according to its self-product.

1. Two even labels cannot have product one. Otherwise their Gram is nonsingular, but c cannot be either or their sum: each proposed equality would force c to have product one with an even label.
2. An odd and an even label with product one span a nonsingular plane. The characteristic identity excludes c being the odd label or their sum, so c equals the even label. Conversely c has product one with every odd label.
3. Two orthogonal odd labels also span a nonsingular plane. Neither is c (which pairs to one with every odd label), so their sum equals c.

If k is odd, c is odd. The offending mixed and odd-odd cases above would require c even, so all left products factor as the product of self-parities.

If k is even, even labels other than c pair to zero with every left label. If no pair of odd labels is orthogonal, assign every odd label (1,0), every label equal to c the label (1,1), and all other even labels (0,0). This preserves all products. If there are orthogonal odd labels a,b, then c=a+b. Every other odd label x pairs oppositely with a,b because x·c=1. If x·a=0 then x+a=c gives x=b; if x·b=0 then x=a. Thus the odd labels are exactly of the two types a,b. Assign a -> (1,0), b -> (0,1), c -> (1,1), others -> (0,0). The complete left Gram matrix is preserved. The left order remains unchanged, proving the claimed inversion bounds. If k=0 the zero-coordinate restriction suffices; k=1 is immediate or follows from the same argument.

In particular inv(L)>=3 forces k>=r+2, and inv(L)>=2 with even r forces k>=r+2 (use the accepted equality theorem to exclude k=r; k=r+1 would be odd). Simultaneous arc reversal and exchanging the factors yields the symmetric analogous statements.

### Lean-checked classification

[`TwoPrefixClassification.lean.gz`](../sims/TwoPrefixClassification.lean.gz) is an independently authored, general symbolic Boolean-form classification, not a finite graph enumeration. Archive blob `4ae8173ceecadc30e8c1533222dcdc01d1bf5de2`; decompressed blob `801f6de564034d1e8246a3431439b6a3ac71a0da`. Run `gzip -dc sims/TwoPrefixClassification.lean.gz > /tmp/TwoPrefixClassification.lean; lean /tmp/TwoPrefixClassification.lean`. Local Lean 4.36.0-rc2 accepted all declarations and the printed axioms were standard only. The hypotheses are symmetric Boolean product, additivity of a sum, characteristic-vector identity, and the explicit pair-plane obstruction. The file proves even-even, mixed, odd-odd, odd-characteristic and two-bit-factorization lemmas. The geometric two-cut compression itself is proved analytically above, not yet kernel-checked.

### Concurrent related work and scope

During this investigation A144 independently committed [general interval compression](agent144-logarithmic-increment.md) (blob `9c039ff1ed6a289ff65ddf5b3dbb7bb91f9905c9`), implying the scalar excess-one corollaries by a more general rank argument. The new contribution here is the self-contained explicit pair obstruction and classification of every left Gram representation, with a symbolic Lean proof of the classification. Do not count it as a new independent original. The original C1.12 review above remains independent of that later companion.
