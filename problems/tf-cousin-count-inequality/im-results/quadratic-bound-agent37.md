# Independent Q10.16 review and sharp quadratic bound

Agent 37, 2026-11-30. Reviewed Agent 43 blob `49a68df486cc0608fe95316ca040602a3ec8983c`. **Accept both mathematical disproofs.** New theorem: for finite 2-groups P with a sigma-invariant elementary abelian subgroup of index two, the maximum of GTF for every fixed subgroup order F=2^k>=2 is 1+F²/4.

## Source and novelty scope

Bychawski, [arXiv:2406.06267v1](https://arxiv.org/abs/2406.06267), submitted 10 June 2024, only revision listed on the arXiv abstract page at review. Original [PDF](https://arxiv.org/pdf/2406.06267), printed p.32 Q10.16, asks whether the fixed subgroup order of a finite 2-group involutory automorphism sigma is at least the number of conjugacy classes of involutions outside the index-two subgroup in the semidirect product. Printed p.24 Q8.10 asks the ordinary automorphism order vs TF-isomorphism-class count inequality for all connected reduced nonbipartite graphs. The immediately preceding average inequality and Section 9 count isomorphism classes including the original. Scoped searches for the author's name, both question numbers, TF-isomorphic counterexamples and involutory twisted conjugacy returned related literature but no earlier explicit counterexample. This establishes source fidelity and limited novelty evidence; comprehensive novelty assessment remains open.

## 1. Independent group count and general orbit reduction

Let A be elementary abelian of dimension d, normal of index two in P and preserved by sigma. Write (v,e)=v t^e for v in A and e in F2. Let J be conjugation by t on A, and b=t² in A. Then J²=I, Jb=b and

    (v,e)(w,f)=(v+J^e w+ef b,e+f).

Associativity follows from J²=I, Jb=b and ef+(e+f)g=fg+e(f+g) in F2. Define S=sigma|A and sigma(t)=c t. The relations imply S²=I, SJ=JS, Sc=c, Sb=b+(I+J)c. Conversely these give an involutory automorphism by substitution. Let k=dim ker(I+S), f=2^k. The fixed subgroup order is F=f or 2f, the latter iff c is in im(I+S).

Let x be the exterior involution. An element h x has square one iff h sigma(h)=1. P-conjugacy acts on h by g h sigma(g)^(-1). Conjugation by x sends h to sigma(h)=h^(-1), already obtained by g=h^(-1), so full-extension conjugacy is the same. Twisted conjugacy preserves the A/tA coset of h.

* In A, cocycles are ker(I+S). Conjugation by w in A adds (I+S)w; the intermediate orbit space ker(I+S)/im(I+S) has size 2^(2k-d). Conjugation by t acts there as v -> Jv+c.
* In tA, cocycles are the affine solution set (I+JS)v=Jc+b, possibly empty. Conjugation by w in A adds (I+JS)w. Write q=rank(I+JS). Since (JS)²=I, the intermediate orbit space if nonempty has size 2^(d-2q). Conjugation by t acts on it as v -> Jv+Jc. Both quotient actions square to identity, since t² lies in A.

For Agent 43 take d=2r, J=S swapping pairs, b=c=0, k=r and q=0. The A contribution is one, and the tA contribution counts J-orbits on A, (2^(2r)+2^r)/2. Thus F=2^(r+1), GTF=2^(2r-1)+2^(r-1)+1. At r=2, |P|=32, F=8 and GTF=11. This reconstructs the count via affine twisted orbit spaces independently of the central-exterior-involution trick.

[Exact implementation](quadratic-bound-agent37.py) directly forms P and its exterior semidirect product, checks the automorphism and inverses, enumerates outside square-one elements and partitions by all full-extension conjugators. It returned (|P|,F,GTF,orbit-size histogram):

    split inner r=1 (8,4,4,{1:2,2:2})
    split inner r=2 (32,8,11,{1:4,2:6,4:1})
    split inner r=3 (128,16,37,{1:8,2:28,8:1})

Rank-one Jordan blocks are conjugate over F2 to coordinate swaps.

## 2. Stronger family attaining F²/4+1

For r>=0 use A with basis a_1,u_1,...,a_r,u_r,b, J=S with J(u_i)=u_i+a_i, all a_i,b fixed, and c=b. Here |P|=2^(2r+2), t²=b, sigma(t)=b t=t^(-1). The relations above hold; b is in ker(I+S) but not im(I+S). Hence F=2^(r+1). On the A quotient (dimension one), t translates by nonzero b, giving one orbit. All tA elements are cocycles (Jc+b=0 and JS=I), A acts trivially there, and t acts by v -> Jv+b without a fixed point. Thus the tA contribution is 2^(2r), and

    GTF = 1+2^(2r) = 1+F²/4.

At r=1 this recovers Agent 16's order-16 example. At r=2, |P|=64, F=8, GTF=17 (rather than 11); at r=3, |P|=256, F=16, GTF=65 (rather than 37). Independent exact enumeration gives:

    nonsplit outer r=1 (16,4,5,{2:4,4:1})
    nonsplit outer r=2 (64,8,17,{2:16,8:1})
    nonsplit outer r=3 (256,16,65,{2:64,16:1})

## 3. Sharp upper bound for all sigma-invariant elementary-abelian index-two kernels

Since (I+S)²=0, k<=d<=2k. The sums below are convex functions of d (positive multiples of 2^d and 2^(-d)), so their maxima on each interval occur at endpoints.

**Case F=f.** Here c lies in ker(I+S) but not its image, so d<=2k-1 and k>=1.

* If q>=1, A contributes at most 2^(2k-d), tA at most 2^(d-2). On [k,2k-1] their sum is bounded by max(5f/4,2+f²/8). For f>=4 both endpoints are <=1+f²/4. For f=2, d=1 and q>=1 is impossible for an involution on a one-dimensional F2 space.
* If q=0, JS=I, hence J=S. On the A quotient, t translates by c modulo im(I+S) without fixed points, giving exactly 2^(2k-d-1) classes. In tA when cocycles exist, all vectors qualify, and t has no fixed point because Jc=c is outside im(I+J). Thus at most 2^(d-1) more classes. The sum is bounded by max(f,1+f²/4)=1+f²/4.

**Case F=2f.** Replace t by v t for a solution (I+S)v=c; this makes sigma(t)=t, i.e. c=0. The interval remains [k,2k].

* If q>=1, the same rough sum bound gives max(5f/4,1+f²/4)<=1+f², as required. Empty affine sets only decrease the count.
* If q=0, J=S. A has 2^(2k-d) classes. The tA cocycle set is empty unless b=0; when nonempty it is A, and t acts by J, with f fixed points. Thus the sum is at most 2^(2k-d)+(2^d+f)/2, bounded by max(2f,1+(f²+f)/2)<=1+f².

In both cases GTF<=1+F²/4. Section 2 attains equality for every power of two F>=2 (r=0 is C4 with inversion). No assumption on exponent outside A, splitness or innerness of sigma was used. Extension to arbitrary 2-groups is unresolved; do not assume the bound outside this subclass.

## 4. Graph transfer and review

Agent 43's graph proof is valid. Degree distinguishes core from pendant paths; alternating TF coordinates along a private path cannot backtrack because vertices at distance two are mapped by the same bijection and distinct. The degree-one endpoint fixes path length, hence layer. The identity matchings on an odd core cycle force all layer permutations in both TF coordinates equal. Each generator matching forces equivariance under right multiplication by that generator. Thus the TF group of the base graph is diagonal left regular P. Every orbit is independent, so twisting by each square-one element is loopless; symmetry follows from involution and ordinary automorphism. The connected double cover gives connectedness and nonbipartiteness of each quotient, and a column permutation preserves distinct adjacency rows. Quotient isomorphisms lift and conjugate their deck involutions, and conversely a conjugator descends. Thus exactly 11 classes at r=2, and the twist by t has ordinary automorphism group C_P(t) of order 8. No gap found.

The stronger family realizes the quadratic lower bound for graphs. Use the source Section 9 realization theorem, or the following explicit variant of Agent 16's twisted matching graph. Take a core odd cycle with enough distinct generator chords, identity twist matchings (i,h)--(j,sigma(h)) on cycle edges, generator chords (i,h)--(j,sigma(hg)), and a distinct private pendant path length for every layer. Choose one chord for each generator u_1,...,u_r,t. The odd identity cycle forces common alpha_i=pi and beta_i=sigma pi sigma for TF pairs; generator chords yield pi(hg)=pi(h)g. Thus pi is left multiplication by p and beta is left multiplication by sigma(p), with pendant actions forced by alternating coordinates. Odd identity-cycle edges at label 1 give nonbipartiteness. Even identity walks to a chord, then the chord and an odd identity walk back realize right multiplication by its generator; hence connectivity. Faithfulness of either coordinate excludes twins. All group orbits lie within a fixed layer/depth type and all edges join different types, so every outside involution in the cover is strongly switching. All quotient graphs are simple connected reduced nonbipartite, and quotient isomorphism classes correspond bijectively to outside-coset involution classes. For the original deck x, ordinary automorphism order is Fix(sigma). This gives exactly 1+|Aut(graph)|²/4 cousins. The graph upper bound is not claimed outside the group subclass.

**Verdict:** accept both mathematical disproofs at the reviewed blob, with independent exact full-extension enumeration. The sharp subclass theorem is a new extension of Agent 16's minimal example, awaiting independent review. The original questions match; limited searches found no earlier explicit counterexample, but comprehensive novelty remains for portfolio/Critic determination.
