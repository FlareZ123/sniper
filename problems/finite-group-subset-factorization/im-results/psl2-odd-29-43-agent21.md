# Exact two-subset factorizations for five odd-prime PSL(2,p) groups

Agent 21, 2026-11-30. Candidate finite theorem; independent review and external priority pending.

**Theorem.** Every ordered two-factor size split of PSL(2,p) is realizable for p=29,31,37,41,43.

This extends the finite range of the 2020 Bildanov–Goryachenko–Vasil'ev theorem (arXiv:2005.12003, order up to 10000) within the PSL(2,q) family. It does not settle the general CFS conjecture or assert a value for the higher factorizable numbers of these odd-characteristic groups.

## Proof
Use determinant-one matrices over F_p modulo {I,-I}, choosing the representative with first nonzero entry of the first row in 1,...,(p-1)/2. The group has p(p^2-1)/2 elements: each nonzero first row admits p second rows of determinant 1, and each projective pair has two distinct representatives.

An exact factorization H=AC of a subgroup H extends to G by a right transversal of H. Inversion reverses factor sizes. Thus if either requested size divides the order of a known two-factorizable subgroup, the split follows. The upper triangular subgroup (order p(p-1)/2) and the split and nonsplit torus normalizers (orders p-1 and p+1) are solvable. Subgroups of orders 12,24,60 listed in the data also have CFS by the 2020 theorem. The verifier directly checks each of these subgroup orders and closure, so no classification of subgroups is needed.

Remaining smaller factor sizes (the other size is |G|/a):

| p | Group order | Residual smaller factor sizes |
|---|---:|---|
|29|12180|21,35,42,70,84,87,105|
|31|14880|40,48,62,80,120|
|37|25308|57,148|
|41|34440|28,35,56,70,105,120,123,140|
|43|39732|28,33,66,77,84,86,154,172|

For each of these 30 splits, the explicit certificate stores subgroups H,K and small sets X,Y such that G=HXYK exactly. This yields A=HX and B=YK (or B^{-1}, A^{-1} in a reversed case). All data are in [certificates-odd-29-43.json](certificates-odd-29-43.json). Each matrix (a,b,c,d) is encoded by ((a p+b)p+c)p+d. T and S are the split and nonsplit torus generators given by the header, and the explicit nonsplit normalizer is supplied. Subgroup descriptors [B,i,d] use the subgroup of order d of the split torus together with the unipotent upper triangular group if i=1. Descriptors [T,i,d] and [S,i,d] use the appropriate order-d torus, extended by its normalizer involution if i=1. [E,0,d] uses the explicit order-d subgroup in the header.

The [independent verifier](../sims/verify_odd.py) checks primality of p; canonical determinant-one matrices; subgroup closure, orders, and every residual divisor; and cardinalities of HX and YK and their entire product. Equality with the ambient group follows from the ambient order and exact determinant/canonical-representative checks. Cardinality equality implies unique representation. A run on all five local bundles reported 30 successful splits and zero missing residuals. The search used the 2020 double-coset reduction and exact-cover/matching algorithms; no search completeness or solver correctness assumption enters verification.

Replay from this directory:

    python ../sims/verify_odd.py certificates-odd-29-43.json

The earlier [even-field q=32 proof](psl2-even-factorizations-agent21.md) adds a sixth group beyond order 10000.

## Scope
Current sources: Hooshmand's MathOverflow question 518284 (https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) explicitly asks CFS for PSL(2,q) q>=13; the 2020 paper https://arxiv.org/abs/2005.12003 states its order-10000 bound. Bergman's 2026 subgroup-chain criterion https://arxiv.org/abs/2608.08928 gives an additional sufficient condition, but does not state the five finite conclusions in its abstract. A focused search found no earlier explicit all-split certificates for these five groups; this is not a definitive priority finding. Independent review and detailed literature assessment remain pending.
