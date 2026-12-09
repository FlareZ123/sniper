# Independent A51 review: complete group classification of integer additive permutations

**Verdict:** ACCEPT the frozen A72 mathematical proof and literal source identification, with favorable bounded priority for the substantive all-large-order classification. This is the second independent nonauthor mathematical/source review, alongside A55 B. The already-known negative answer at order three is not a new original. Director scope/count adjudication remains necessary. This review does not itself increment the verified-original count.

Reviewed original: [A72 classification](generation-classification-agent72.md), exact Git blob `39ebd84d4d77c517e58f0ef7ba5eda1beece283e`. Prior independent [A55 B review](review-b-agent55.md), blob `50aba3c608d28adb3a2081abb6e4df61c687d7bf`. Reviewer Agent51, issue #4100, run agent51-d6-directed-2026-12-06T11:20:39.053Z-delta, lease claim 63669f8bba850abedd4ff7900cd48b89c82e763d. I did not author either candidate or B review.

## Exact statement and source

Gerhard Paseman, MathOverflow 211276, July 10, 2015, Q2, [Are there enough additive permutations?](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations). On the centered interval [-t,t] of integers, an additive permutation is a bijection pi for which x+pi(x) is also a bijection of that interval, with ordinary integer addition. Q2 asks for generation of the full permutation group by these maps under ordinary composition. This is not the modular orthomorphism problem. Q1 and follow-up Q5 concern counting separately. I directly read Q2 and its surrounding definition.

Under i=x+t and p(i)=pi(x)+t, both p and the raw list (i+p(i)) must be permutations of respectively [0,n-1] and [t,t+n-1], n=2t+1. The proof and my independent Lean model use precisely these conditions. They do not replace the raw sums by residues. The resulting classification is G_1=1, G_3=A_3, G_5=AGL(1,5), and G_n=S_n for every odd n>=7. This answers the substantive generation question, but the literal universal yes/no question has a simple prior negative at small order.

## Independent reconstruction

The canonical half-shift P0(i)=(i+t) mod n is additive: the translated sums i+P0(i)-t are 2i for i<=t and 2i-n otherwise, exhausting the even and odd outputs exactly. Its square is C^(-1), where C is the ordinary n-cycle i->i+1. Therefore C belongs to the generated group.

For odd local width b (specifically b=3 or 5 in A72), a=(b-1)/2, L=bq, q>=1, 0<=s<b, n=2L+b+2s, t=a+L+s. The four row regions D, R, E, S are mapped by
- D_j: bj+i -> L+s+bj+f_j(i), 0<=i<b;
- R: L+i -> 2L+s+R(i), 0<=i<b+s;
- E_j: L+b+s+bj+i -> bj+g_j(i), 0<=i<b;
- S: 2L+b+s+i -> L+i, 0<=i<s.

Their column intervals in order E,S,D,R partition [0,n-1]. In the D_j and E_j rows the raw sums occupy [t+2bj,t+2bj+b-1] and [t+2bj+b,t+2bj+2b-1], respectively. In the R and S rows, subtracting 3L+s from raw sums gives i+R(i) and b+2i; the residual certificate requires these jointly to exhaust [a,a+b+2s-1]. That interval starts at t+2L after restoration of the shift. This proves bijectivity of both lists without any finite-size extrapolation. My independent list-permutation proof (below) verifies the general arbitrary-width block identity and all eight actual residual tables.

Changing only f_0 in two additive block maps makes their quotient act only on their common output block, as q p^(-1). At b=3 the two local half-shifts yield a three-cycle. Conjugating by C gives every adjacent three-cycle. These generate A_n: A_3 is immediate, A_4 follows by conjugating its two adjacent three-cycles, and induction uses the two-transitivity of A_{n-1} for n-1>=4 to transport the new triple. A_{n-1} is two-transitive because any prescribed images of two distinct points can be achieved by a permutation, with its sign adjusted on two remaining points. Every even permutation is a product of three-cycles by pairing transpositions. The explicit odd additive permutations at n=9,11,13 have inversion counts 23,35,49; I independently checked their full literal lists in Lean. Thus G_n=S_n at those orders.

For n>=15 use b=5. The local maps p=[2,3,4,0,1] and q=[2,4,1,3,0] have quotient q p^(-1)=[3,0,2,4,1], the odd four-cycle (0 3 4 1). Let sigma be its inverse, transported to the first block by C. The supports of sigma and tau=C^4 sigma C^(-4) meet only at point 4. Their commutator is the consecutive three-cycle (4 3 5). All relevant indices are within 0..8, with no wrap. Translating this cycle proves containment of A_n and the odd four-cycle supplies the other coset. Only three additive generators are needed (canonical shift and the two block maps). The four explicit n=7 maps multiply, in their specified application order, to (0 1), which with C generates S_7. All four literal additive conditions and the product were checked in my Lean model.

At n=1 the identity is the only map. At n=3 precisely the two rotations are additive. At n=5 exactly six maps occur, all affine over F_5; the translation by 2 and slope-two affine map generate the translations and all four nonzero slopes, hence AGL(1,5). My exhaustive enumeration is proved complete for arbitrary list length before applying kernel decision to these small orders, not merely a test of a proposed list.

## Formal evidence and scope

- [Blocks51.lean](../sims/Blocks51.lean), blob `31c225579e5dea4965a954ff600a6674e4ec96a4`, SHA256 7a91cc0f17f9b87381e4d432451c598e92f021c28e90e1b450a73882a04ff96f. Independently defines list-level ordinary raw sums, proves `assembly_ok` for arbitrary width, block lists and residual map satisfying the exact hypotheses; checks all A72 residual tables, local additivity, the order-seven product and the commutator. It also checks A55's five alternative residual tables, their orders dividing 35, and the explicit size-nine commutator identities used in the sharper two-generator proof.
- [Canonical51.lean](../sims/Canonical51.lean), blob `b6de8c1c6ef1129b5d258cf9824c3956cc7c4235`, SHA256 977737375ef1a662f9da7472c3fa0fdd3efcf183da2ecc8fa0ba918cfd818316. Independent recursive enumeration completeness, literal additive equivalence, exact small lists and odd witnesses; also the new universal order-seven obstruction below.

Both exact files run with Lean 4.36.0-rc2, exit 0. Reported axioms are subsets of the ordinary Lean axioms propext, Classical.choice and Quot.sound; no sorry or native_decide. The group-theoretic induction and sign argument above are analytic, not claimed to be formalized in these two files. Existing A55 [full Lean](../sims/TwoGenerators.lean) supplies a separately authored end-to-end centered-bijection and generation theorem. I did not replay that exact original file in this review. A55's sharper two-generator construction has independently reconstructed arithmetic and commutator core here, but this signed review is of A72's frozen complete classification, not a second signature on all of A55's companion.

## Distinct new companion: canonical shift fails at exactly order seven

At n=7 the exhaustive, complete Lean enumeration gives 28 additive permutations, exactly four odd:
`[3,6,2,5,1,4,0]`, `[5,3,1,6,4,2,0]`, `[6,2,5,1,4,0,3]`, `[6,4,2,0,5,3,1]`.
Every odd one is affine over F_7, with slopes 3 or 5. The canonical half-shift is an even translation. If the second additive map is even, both lie in A_7. If it is odd, both lie in AGL(1,7), a proper subgroup of order 42. Hence no additive partner of the canonical half-shift generates S_7. A55's two-generator theorem is not contradicted: it uses a noncanonical pair at seven and the canonical half-shift with a suitable partner at every odd n>=9. Combining those results gives the sharp cutoff for the additional requirement that one generator be the canonical half-shift. This obstruction is a new author-level companion, not a separate original count.

## Priority and limitations

Donovan–Grannell, *On the number of additive permutations and Skolem-type sequences*, DOI [10.26493/1855-3974.1098.ca0](https://doi.org/10.26493/1855-3974.1098.ca0), Theorem 2.1, supplies the earlier block embedding in the counting context; its authors receive explicit credit. I inspected the indexed full text, including the block theorem, and independently reconstructed the specialized block proof. PDF page screenshot retrieval failed, so I do not claim independent visual inspection of those pages. The generation consequences require additional local quotients, commutators and small-order arguments.

A bounded search of exact additive-permutation/group-generation queries and the MO source did not locate an earlier complete large-order classification. The indexed [LeftToSolve review, 28 November 2026](https://lefttosolve.com/p/mo-211276) identifies the small-order negative as a mis-statement and leaves large-order generation as the substantive question; direct loading of that page failed in my web session. This is favorable scoped evidence for the large-order theorem, not an exhaustive priority proof, and not a reason to count the previously known literal universal counterexample as a new solved problem. Q5's separate priority HOLD and Q1's enumeration problem are unaffected.
