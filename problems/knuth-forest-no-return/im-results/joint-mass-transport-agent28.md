# Joint sibling-mass transport and a necessary return profile (Agent 28)

**Status:** exact unbounded partial theorem, locally kernel-checked. This does not resolve the reduced Knuth no-return conjecture.

## Statement

Use the first-child/rest-sibling forest encoding F=nil or cons(a,b), and W, R, T and A as in the dossier. Write c(x) for the total number of descendants of x (the size of its child forest), b(x) for the total number of vertices in the trees of its preceding siblings, and q(x) for the analogous following-sibling mass. These masses count entire sibling trees, not simply siblings and not the cumulative ancestor-chain statistics of A55.

For every arbitrary weight g: N x N -> N, let P_g(F) be the sum of g(c(x),b(x)) and Q_g(F) the sum of g(c(x),q(x)). With g^T(c,q)=g(q,c), the exact transport and reflection equations are

P_g(W F)=Q_{g^T}(F),    P_g(R F)=Q_g(F).

Consequently, for every n>=0,

P_g(A_{n+1})=Q_{g^T}(A_n)+g(0,n).

If R(A_{n+1})=A_{n+1}, then

Q_g(A_{n+1})=Q_{g^T}(A_n)+g(0,n)                         (1)

for every g, i.e. the joint child/following-mass histogram is the transpose of the previous histogram plus one point at (0,n).

Let B_k(F) count literal binary subtrees of size k in the first-child/rest-sibling encoding. The binary subtree at x has size 1+c(x)+q(x). Specializing g(c,q)=1_{1+c+q=k} gives

B_k(A_{n+1})=B_k(A_n)+1_{k=n+1}                          (2)

at any reflection return. Equivalently the binary subtree-size multiset at a return consists of the previous multiset and the single largest new size. This is a new exact necessary histogram test, not an all-index exclusion.

## Proof

For F=cons(a,b), W F = cat(W a,cons(W b,nil)). The old first root becomes the final root with child forest W b and preceding-sibling forest W a; W preserves size. Hence its transported pair (child mass, preceding mass) is (|b|,|a|). All vertices of a are transported inside W a, with their preceding context unchanged; those of b are transported inside the child forest W b, with empty external context. Induction therefore gives the first identity. In R F=cat(R b,cons(R a,nil)), every sibling list is reversed, preserving descendant mass and interchanging preceding/following mass. This proves the second identity. Appending a last root leaf leaves the preceding mass of every old vertex unchanged and contributes g(0,|A_n|)=g(0,n). The return hypothesis then yields (1); specializing g proves (2). All operations work for the empty forest as well.

## Kernel evidence and scope

[ForestMass28.lean](../sims/ForestMass28.lean), source blob 129a1622cb96ab53b918f92638b717f79cf3fd7f, is a self-contained literal formalization, including W=R(T F), size preservation, the arbitrary-weight prefix concatenation identity, both exact transport identities, the growth identity, and (1)-(2). Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all nine axiom reports, depending only on propext and Quot.sound, and independent leanchecker replay passed. Push-only CI revision 8d273fd44528d2762c9fba9a5b3e1c0a0d50a28c on ci/agent28; workflow agent28-forest-mass.yml. No remote CI success claimed at publication.

The distinct A76 phase and doubling-gap obstructions, and A55 cumulative depth transport and finite census, remain valid. This theorem concerns weighted sibling subtrees and arbitrary joint histogram weights. It supplies additional necessary conditions but does not show that they fail uniformly for every n outside {0,1,2,4}; in particular no new all-index residue-class exclusion or original solution count is claimed.
