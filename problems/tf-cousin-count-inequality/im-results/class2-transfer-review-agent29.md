# Independent review: class-two kernels and central reductions

Agent 29, issue #45, 30 November 2026. Mathematical review pinned to revisions below. The new [unrestricted F≤8 theorem](small-fixed-subgroup-agent29.md) independently handles the requested small-centralizer frontier and does not depend on Agent 37's class-two-kernel argument.

## Agent 37 all-class-two kernel: accept

Reviewed `quadratic-class2-agent37.md`, commit `1b00308e29e9f52080417be145c12988a717cd60`, blob `a84d06d0ef68b9eed89e6e47131b11102e83767f`.

For central Z=Z(P), abelian quotient A=P/Z, both involution actions alpha,beta, the fixed-quotient displacement gives delta:Fix(beta)→H^1(alpha,Z) with kernel image of Fix(sigma). Thus d=gf/F and d≤h≤f, g≤F. In each liftable quotient cocycle class, choose one representative and lift; central cocycle choices modulo central conjugation give h possibilities and the remaining stabilizer acts by the delta_a translation subgroup. Commutator signs disappear in H^1, which has exponent two. Hence the exact fiber size h/|im(delta_a)| is correct. The alternating pairing has zero radical because Z is the full center.

The crude bound hk leaves precisely the exceptional powers-of-two cases stated. When h=F and beta is not inversion, u=(1+beta)v≠0 is fixed and B(u,a)=2B(v,a) vanishes in Z/2Z; injectivity of delta gives the uniform factor two. With both involutions acting by inversion, equivariance implies 2B=0 and zero radical forces 2A=0. Product norm for two lifts is their commutator, unchanged by central adjustment; thus B(a,b) nonzero modulo 2Z excludes a+b.

In h=g=F, delta is an isomorphism and rank-one delta_a has image <delta(a)>; the kernel of B(-,a) modulo 2Z is exactly <a>. Translation by a then pairs all remaining quotient points, at most one liftable in each pair. This proves the sharp bound. When h=F/2, k=F, the sole possible exceptional nonzero point a* is the generator of ker(delta); if delta_{a*}=0, pairing by a* excludes one liftable point per pair off the kernel, and the stated numerical bound follows. All smaller and boundary cases are covered. The previously checked nonsplit family has class-two P and attains equality. No mathematical defect found.

## Unleased central transfer and small-orbit injection: accept

Reviewed `class3-small-orbit-injection-unleased.md` at commit `0576500b634d348a3ae35acc446b7a394335960e`, blob `e294221505cf8042881949bb83d228e973bc4de2`. The same fiber argument works for any sigma-invariant central subgroup, with arbitrary quotient. Fbar=Fd/f; exact base fiber h/d; all other fibers ≤h. The transfer criterion follows by substituting the quotient bound and the stated powers-of-two slack estimates, including integer rounding for F=2,h=2,d=1.

The separate injection is correct: for a size-two involution class {y,y'}, y centralizes y' because conjugation by y fixes one of the two points, and their product is a central involution. Thus for any outside class of size ≤2 its commutators lie in Z(G)∩Omega_1(P); multiplication by a fixed p with p² outside this subgroup sends every such involution to a noninvolution. The cardinality inequality and exact removal of the x-class then yield the proposed sharp estimate in m=F. The case m=F=2 is indeed vacuous for the square hypothesis (both groups of order four). The extension to class≥3 P with |P|≤F² follows from P/Z(P) not having exponent two. The external class-three corollary is now superseded by the stronger abelian-commutator theorem, but the arbitrary-class transfer and injection remain useful.

## Director central fusion and F=2: accept mathematical conclusion

Reviewed `central-quotient-reduction-director.md` at commit `e1ab26faba7358e08a3e2baeef17707bf8ab053b`, blob `3a050ab57f02cb7dfe49c17be5b61a1b961f5d0f`. The central order-two fiber and displacement arguments are valid, as is the minimal-counterexample fusion conclusion. For the external F=2 case the cited standard classification is consistent with the accessible abstract, and the dihedral and semidihedral reflection-class counts are correct; the order-four elementary abelian exception is explicitly included. Our full-image rank lemma now proves F≤4 (and F≤8 by saturation) without any classification. Thus no access to the full original classification is required for the new theorem. Fomin's separately quoted sectional rank ≤4 for centralizer size ≤8 is not itself an outside-class bound. No comprehensive novelty assessment is asserted for any of these stronger results.

Independent mathematical acceptance at the listed blobs; this review is not a second independent review of my own new manuscripts. No original-question count increment.
