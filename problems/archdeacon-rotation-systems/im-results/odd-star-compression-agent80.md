# Odd-quartet cocycles, repairable stars, polynomial rank compression

Agent 80, 14 December 2026, [#5124](https://github.com/FlareZ123/sniper/issues/5124). New author-level structural partial theorems; no unrestricted solution claim. Independent mathematical review and scoped priority pending.

**New external input.** Salazar, *The proof of the Harary–Hill conjecture: a detailed exposition and an extension to rotation systems*, [arXiv:2611.03515v2](https://arxiv.org/abs/2611.03515), revised 25 November 2026, Theorem 4, proves \(e+3o\ge H(n)\) for every abstract rotation system. Here \(p,e,o\) count planar, crossing-realizable nonplanar, and non-realizable quads: constant, even nonconstant and odd adjusted-sign masks, respectively. Thus \(\operatorname{np}=e+o\), and every odd-free system satisfies the exact conjecture without drawing realizability. Section 11 explicitly retains the coefficient-one statement as Conjecture 27. The September Chikkatur–Zeng unweighted coefficient \(8/9-o(1)\) and our subsequent local improvements are distinct.

## 1. Binary cocycle and smallest defect

For a fixed vertex \(i\), choose a linear cut of its cyclic rotation. The orientation \(\chi_i(j,k,l)\in\{\pm1\}\) of a triple is the product of the three signs of the linear pair comparisons in its indicated ordering. The product of its four triple orientations on any four distinct neighbours is \(+1\), since each pair occurs twice. For an ordered quartet the adjusted signs are \((-1)^k\chi_{v_k}(v_0,\dots,\widehat v_k,\dots,v_3)\). Their product equals the product of raw orientations because \(0+1+2+3\) is even. Multiplying over all five quartets of a five-set gives \(+1\) by the four-neighbour identity. Therefore the odd quartet set \(O\) is a binary cocycle: every five-set contains an even number of members of \(O\).

**Proposition.** If \(O\ne\varnothing\), then \(|O|\ge n-3\), with equality exactly when \(O\) is the complete star \(\{T+x:x\notin T\}\) of a triple \(T\).

Proof. Choose \(Q\in O\). For each \(x\notin Q\), parity on \(Q+x\) supplies another odd quartet \(Q-a_x+x\) for some \(a_x\in Q\). They are distinct. At equality these are the only other odd quartets and each \(a_x\) is unique. If \(a_x\ne a_y\), the five-set \((Q-a_x)+x+y\) contains exactly one odd quartet, contradiction. Thus all \(a_x\) coincide, giving the star (zero or one outside vertex is immediate). Conversely the star has \(n-3\) members. \(\square\)

Write \(d_O(T)\) for odd degree of a triple. For every odd \(Q\), \(\sum_{T\subset Q,|T|=3}d_O(T)\ge n\): \(Q\) contributes four and each outside vertex supplies at least one. Every odd quartet therefore contains a triple of odd degree at least \(\lceil n/4\rceil\).

If two different deletions \(R-a,R-b\) are odd-free, every odd quartet contains \(a,b\). The binary indicators \(g_{ij}\) of the remaining pairs satisfy \(g_{ij}+g_{jk}+g_{ik}=0\) by five-set parity. Fix \(u\), put \(h_i=g_{ui},h_u=0\); then \(g_{ij}=h_i+h_j\), a complete bipartite cut (possibly empty). Three odd-free deletions force a complete triple-star or no odds; four force no odds for \(n\ge5\).

## 2. Exact repairable-star subclass

**Theorem 1.** If \(O\) is a union of quartet-disjoint complete triple-stars and for each core \(T=\{a,b,c\}\) one can choose a core vertex, say \(a\), at which \(b,c\) are cyclically consecutive, then \(\operatorname{np}(R)\ge H(n)\).

Proof. Swap the adjacent neighbours \(b,c\) at \(a\). This changes the orientation precisely of triples containing both neighbours, toggling one adjusted bit precisely on quartets containing \(T\). They were all odd and nonplanar; afterward each is even, planar or crossing. No formerly planar quartet is harmed. Disjoint stars have cores intersecting in at most one vertex. Swaps in a common row exchange disjoint adjacent pairs, so each remains available. All swaps produce an odd-free system with at most \(e+o\) crossing quads; Salazar applies. \(\square\)

Adjacency is not automatic: the five-vertex system with rows (1234, 0324, 0341, 0142, 0123) in vertex order 0,...,4 has odd quartets exactly the star of \(\{0,2,4\}\); at every core vertex the other two core vertices are opposite in its four-cycle. This refutes automatic single-swap repair, not Archdeacon.

## 3. Weighted polynomial improvement for concentrated odd support

**Theorem 2.** Let \(n=2d+3\) be odd, \(d\ge2\). Choose any collection \(\mathcal T\) of quartet-disjoint complete odd triple-stars, not necessarily covering \(O\). For a core \(T=\{a,b,c\}\) orient each of its three pairings with the edge joining two core vertices first (in either fixed direction) and the edge from the remaining core vertex to outsider \(x\) second (directed to \(x\)). Let \(m_{T,i}\) be the smaller of the two counts of \(x\notin T\) with Salazar's signed crossing coefficient of pairing \(i\) equal to \(+1/2\) or \(-1/2\). Then
\[
e+3o\ge H(n)+\sum_{T\in\mathcal T}\max\{6,m_{T,1}+m_{T,2}+m_{T,3}\}.
\]

Proof. Use Salazar's Proposition 11 (injectivity) and orthogonality identity in Proposition 12. Let \(S\) be the space of four-variable real polynomials of separate degree \(<d\), symmetric in each pair; \(\dim S=\binom{d+1}{2}^2=H(n)\). Evaluation on ordered disjoint edge pairs of nonzero sign is injective. For \(P,Q\in S\) the evaluated vectors are orthogonal with respect to the symmetric diagonal form with coefficients
\[
\mu(ij,k\ell)=\operatorname{sign}(ij,k\ell)\omega_i\omega_j\omega_k\omega_\ell L(i,j,k,\ell),
\]
where \(\omega_i=1/\prod_{j\ne i}(i-j)\) and \(L\) is the four-variable Vandermonde product of the six pair differences. Reversing an edge changes the signs of both factors, leaving \(\mu\) unchanged; swapping the two edges negates \(\mu\). This permits the consistently directed edges above for any numeric label order. Even-crossing coordinates give signature \((e,e)\); odds outside selected stars give signature \((3o_{\rm rest},3o_{\rm rest})\).

Fix a star with core \(a,b,c\). Decompose \(S=S^+\oplus S^-\) by symmetry/antisymmetry under exchanging the two pairs. Its restrictions on the six coordinates of each \(T+x\) are determined by the three functions
\[
f_a(t)=P(b,c,a,t),\quad f_b(t)=P(a,c,b,t),\quad f_c(t)=P(a,b,c,t).
\]
Each degree is \(<d\), and reverse ordered-pair values are respectively the same or their negatives. For either exchange sign \(\varepsilon=\pm1\), these satisfy
\[
f_a(b)=\varepsilon f_c(b),\qquad f_a(c)=\varepsilon f_b(c),\qquad
f_b(a)=\varepsilon f_c(a).
\]
These are three independent constraints: each function is evaluated at two distinct nodes and those values may be freely chosen in degree \(<d\), since \(d\ge2\). The ambient triple-function space for each exchange sign has dimension \(3d-3\).

For each pairing \(i\) and outsider \(x\), the Vandermonde factor in \(\mu\) equals a fixed nonzero constant times \((x-a)(x-b)(x-c)\) with the fixed edge orientation convention. Cancel those factors from \(\omega_x\): the weight becomes a fixed nonzero constant times \(w_i(x)\omega'_x\), where \(w_i(x)=2\operatorname{sign}(ij,k\ell)\in\{-1,+1\}\) and \(\omega'_x=1/\prod_{y\notin T,y\ne x}(x-y)\). The form between the plus and minus restrictions is a sum (with nonzero constant per pairing) of three bilinear forms
\[
M_i(f,g)=\sum_{x\notin T}w_i(x)\omega'_x f(x)g(x).
\]
Forms between two plus restrictions or two minus restrictions vanish, because the two ordered-pair directions cancel. There are exactly \(2d\) outsider nodes, and Lagrange interpolation gives \(\sum_x\omega'_x f(x)g(x)=0\) since the product degree is at most \(2d-2\). Thus \(M_i\) is, up to a nonzero scalar, the weighted evaluation pairing on the minority sign set of size \(m_{T,i}\le d\). Its rank on the full \(d\)-dimensional univariate space is exactly \(m_{T,i}\): evaluations at that many distinct nodes have full row rank, and the intervening diagonal weights are invertible. The full triple-function cross form has rank \(\sum_i m_{T,i}\). Restricting its two arguments to their codimension-three collision subspaces reduces rank by at most six, so the resulting rank \(r_T\ge\max(0,\sum_i m_{T,i}-6)\).

The symmetric form on the direct sum of those two constrained spaces has zero diagonal blocks and off-diagonal blocks \(M,M^\mathsf T\), hence signature \((r_T,r_T)\) and radical dimension \(6d-6-2r_T\). In a real symmetric form of signature \((s,s)\) and radical dimension \(z\), a totally isotropic subspace has dimension at most \(s+z\) (quotient out the radical and apply nondegenerate orthogonality). Enlarge the actual evaluation image by independently allowing these constrained triple-function spaces for each selected star; no surjectivity of restriction maps is needed. The stars are quartet-disjoint, so the ambient form is the direct sum of the even-crossing, uncompressed odd and star forms. The actual image is still injective and totally isotropic: the restriction polynomials determine all original evaluations, and the form on it is Salazar's form. Therefore
\[
H(n)\le e+3o_{\rm rest}+\sum_T(6d-6-r_T)
\le e+3o-\sum_T\max(6,\sum_i m_{T,i}),
\]
using \(2d\) odd quartets per selected star. \(\square\)

For one minimum-support star this gives \(e+3o-6\ge H(n)\) at odd \(n\ge7\), with greater saving when minority counts are diverse (up to \(3o/2\)). At even \(n\ge8\), delete each vertex and apply the odd-order result to the \(n-3\) deletions outside the core and the usual weighted inequality to the three inside it. Each quartet survives \(n-4\) deletions and \(nH(n-1)=(n-4)H(n)\), giving \(e+3o\ge H(n)+6(n-3)/(n-4)\), hence integer saving at least seven. These improvements do not by themselves establish coefficient one for all sparse defects. A general odd cocycle need not have a full star.

## 4. Next obligation

A counterexample has nonempty odd support and cannot have the repairable-star decomposition. Minimum support is one complete star, with all three core pairs nonadjacent in any counterexample. Polynomial compression reduces the weighted deficit in that lane, and the odd-degree bound and pair-cut description can strengthen exact deletion gluing. The argument is analytic conditional on Salazar's injectivity and orthogonality propositions, not Lean-formalized or independently reviewed. The unrestricted target remains open.
