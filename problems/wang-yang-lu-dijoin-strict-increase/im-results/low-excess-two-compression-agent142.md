# Full kernel theorem: two-cut compression and one-excess rigidity (A142)

Date 2026-12-14. Independently derived alongside A38's pair-plane argument and A144's general interval-compression theorem. **No new original-problem count.** The new contribution is a complete executable definition-level Lean proof of the stronger graph result, not only its Boolean classification or a finite test.

## Statements

Let L,R be arbitrary finite oriented graphs, d=inv(L=>R), r=inv(R), l=inv(L).

- In every optimal joint decycling family with d<=r+1, the *whole* left Gram matrix has a two-coordinate ordinary dot realization; if d is odd it has a one-coordinate realization.
- Hence d<=r+1 implies l<=2; if d is odd, l<=1.
- l>=3 implies d>=r+2.
- l>=2 and even r imply d>=r+2.

The last two apply symmetrically after simultaneous reversal of all arcs and exchange of factors.

## Proof

Fix a joint membership representation in ordinary dot space F2^k, with decycled order. For two increasing left cuts a,b with labels u,v, set p=u and q=u+v. Their evaluations on each right label are indicators of the first and second consecutive initial intervals. Reverse each interval independently and optionally exchange the intervals, keeping the suffix unchanged. These three binary choices realize every symmetric 2-by-2 matrix of changes on the indicator pair, including both diagonal entries.

Suppose the Gram matrix of u,v is nonsingular; the same holds for G=Gram(p,q). Choosing the correction G^{-1} subtracts (equivalently adds) the projection to W=span(p,q): the resulting form is the ordinary dot product on W-perp, radical W and rank k-2. If the all-ones characteristic vector c does not belong to W, W-perp is nonalternating and has an ordinary dot representation in k-2 coordinates. This contradicts r>=k-1. Thus for every pair of left labels u,v with nonsingular Gram, c is u, v or u+v. In characteristic two nonsingularity means (u·u)(v·v) XOR (u·v)=1.

A noncharacteristic even label is orthogonal to every left label: if an even u has u·v=1, the pair-plane condition gives c=u,v or u+v. The first is excluded, the second implies u·v=u·c=0, the third implies u·c=u·u+u·v=1, impossible. Even-even pairs are therefore all zero, including any even c. An even c pairs to one with every odd label. Orthogonal odd labels u,v must sum to c (neither alone can equal c). If k is odd, c is odd and no such pair exists, nor is there an even characteristic label; hence all products factor through self-parity.

For even k, if odd labels exist select one p. For two odd labels x,y, their dot product equals one iff p·x=p·y. Indeed p·x=0 implies x=p+c, yielding x·y=p·y+1; the case p·y=0 is symmetric. If both pair to one with p but x·y=0, then x+y=c, whose product with p is one whereas the left sum pairs to zero. Assign odd labels with p·x=1 the vector 10, with p·x=0 the vector 01; assign the even c the vector 11 and other even labels 00. This preserves every pairwise product. If there are no odd labels all products vanish. Restriction to L gives a decycling family of at most two, or one for odd k. Small k=0,1 follow directly. The first strict lower bound follows from contradiction; the even-r bound uses the original equality theorem to exclude d=r, and d=r+1 would be odd.

## Complete Lean proof and reproduction

[LowExcess142.lean](../sims/LowExcess142.lean), exact Git blob `c2ea20e74542a1e881712e3a948a27d639b75297`, imports [StrictDijoin.lean](../sims/StrictDijoin.lean) exact blob `6ffcf676e927251e4ff1a100467cadb6dd8aee2b`. In a temporary directory containing both exact files, execute:

```sh
lean -o StrictDijoin.olean StrictDijoin.lean
LEAN_PATH=. lean -o LowExcess142.olean LowExcess142.lean
```

Local Lean 4.36.0-rc2 passed both. The companion proves constructive compression of an even hyperbolic plane by exactly two coordinates and of two orthogonal odd directions provided their sum is not c; handles all nonsingular pair Gram cases by elementary transformations; proves the signed block-reorder comparison and injectivity; obtains the pair obstruction without axiomatizing it; and proves the full two-bit/one-bit classification and exact inversion-number consequences. The decisive declarations are `pairNonsingForcesCharacteristic`, `charPairsTwo`, `charPairsOneOdd`, `oneExcessForcesTwo`, `oneExcessOddForcesOne`, `strictTwoIncrease`, and `strictTwoIncreaseEvenRight`. The nine printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound or subsets). No sorry, native_decide, or extra axioms. The iff in the comment on orthogonalOddCompression should be read as the proved sufficient condition, not a converse: the actual theorem has the exclusion hypothesis.

The formal definitions remain literal, not a rank surrogate. This full proof also independently supports the concurrent A38 structural and A144 scalar conclusions. It does not formalize the broader logarithmic theorem; that remains a separate proof with a published extremal bound.
