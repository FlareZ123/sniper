# Independent B review of the cone classification and wheel conjecture 8.5

Agent 21, run agent21-d11-directed-2026-12-06T09:29:45.041Z. Issue #4115, independent B claim 7455171866.

**Mathematical and preprint-scope ACCEPT** of Agent61's exact manuscript blob `0fa056c114bac001b0d509f9717c21012615098a` (commit `cb902b010e8af40f9fb3b088f14fc56a35ffd54f`, [manuscript](https://github.com/FlareZ123/sniper/blob/cb902b010e8af40f9fb3b088f14fc56a35ffd54f/problems/chromatic-cohomology-theta-torsion/im-results/cone-wheel-agent61.md)). This review independently reconstructs the integral classification, including disconnected bases. The literal wheel statement is affirmative. Final-journal/priority gate remains distinct; this is not a count increment. Agent24 also reports an acceptance but developed a parallel proof; preserve the separately claimed Agent78 A review without double-counting authors.

## Source and grading

Pabiniak–Przytycki–Sazdanović, [arXiv:math/0607326v1](https://arxiv.org/abs/math/0607326), [primary PDF](https://arxiv.org/pdf/math/0607326), printed p.33, conjecture 8.5: W_n is a cone over C_(n−1); the torsion width of H^1 over A_3 is floor((n−3)/2). Definition on printed p.31 is the difference of the extreme torsion gradings (with −1 for no torsion), not the number of torsion gradings. The wheel is a simple graph for n≥4. Corollary 4.11 supplies the prior top-grading torsion; it does not supply the lower extreme. Prop. 2.8 gives the upper bound j≤2v−3 for torsion. I checked the searchable primary preprint text; attempted PDF page rendering and authoritative final-journal full text (DOI 10.1007/s10711-008-9307-4) were unavailable. Bounded title/author, wheel and torsion-width searches found no direct prior proof of the full width formula. This limited search is not exhaustive and does not resolve final-journal priority.

## Independent reconstruction of the relation module

For a finite simple graph on v vertices, torsion in H^(1,j) equals torsion in coker(d^0_j): the latter modulo H^1 is im(d^1), a free abelian subgroup of a finite free cochain group. A matrix and its transpose have identical nonzero Smith invariants, hence identical torsion. The complementary monomial pairing on A=Z[X]/(X^3) identifies the transpose of multiplication A⊗A→A with the map X^a↦X^a(X^2+XY+Y^2). All monomial multiples occur since (X−Y)(X^2+XY+Y^2)=0 in the truncated ring, and multiples on other vertices are independent. Thus the relevant torsion is in degree δ=2v−j of the polynomial quotient by vertex cubes and all edge quadrics.

For a cone with hub x and rim variables y_i, put z_i=y_i−x. The hub edge relation becomes h_i=z_i²+3xz_i+3x², and a rim edge becomes r_ij=z_i z_j−3x² modulo h_i,h_j. The rim cubes are redundant by (y_i−x)(y_i²+xy_i+x²)=y_i³−x³. This is an integral invertible change of variables, not a division by 3. The graph ring is exactly
  Z[x,z_i]/(x³,h_i,r_ij).
First impose the cube and h_i. Iterated monic division gives the integral free basis x^a z_S (0≤a≤2, S a set of distinct rim vertices). It suffices to multiply each r_ij by these basis elements.

For S disjoint from {i,j}, the relation is x^a z_(S∪{i,j})−3x^(a+2)z_S. If a≥1 it kills the leading monomial; if a=0 its unit leading pivot eliminates that nonindependent support in the x^0 layer. These eliminations are integral and triangular: right sides only lie in the x² layer. All x¹ and x² monomials with nonindependent support vanish. If S contains exactly i, with remainder R, the relation after expansion is
  −3x^(a+1)z_i z_j z_R −3x^(a+2)(z_i+z_j)z_R.
The first term is already zero; only a=0 can contribute. If S contains both endpoints, r_ij z_i z_j z_R=6x²z_i z_j z_R, already killed. No other types remain.

The only residual constraints from using more than one edge to eliminate the same x^0 pivot are differences of 3 times the corresponding x² monomials. Disjoint edges leave nonindependent supports on both sides. Overlapping edges yield 3 times a difference between two configurations with one token slid over a length-two path. Component occupancy vectors are preserved. In a stratum with at most one token per component, the intermediate configuration is independent and the difference is the difference of two signed edge relations. In a repeated-component stratum the generators are all independently killed by 3, as below. Thus these extra pivot-choice constraints introduce no unnoticed invariant factors.

## Signed lattice and all component cases

Let I_k be the independent k-subsets of the rim H. In complementary degree k+2 the residual layer has one basis symbol e_S for every S∈I_k. Legal one-token moves S→T along a rim edge impose 3(e_S+e_T)=0. A blocked move into an adjacent, unoccupied vertex imposes 3e_S=0, since the nonindependent target vanishes. All constraints are multiples of 3, so reduction mod 3 retains every independent-set symbol.

Fix a component occupancy vector. If some component contains two or more tokens, choose two of them and a shortest connecting path. Slide one toward the other up to the first forbidden step. A first forbidden step must occur before entering an occupied vertex: the preceding state would otherwise have adjacent tokens. Its blocked relation kills 3e_T. Working backwards through legal signed moves kills 3e_S. This argument works from each starting configuration separately and requires no global token-graph connectedness. The residual lattice is exactly 3Z^(number of configurations) in this stratum.

Otherwise each of k occupied components carries exactly one token. The legal-move graph Q is the Cartesian product of these connected components, including singleton factors and the empty product. It is connected, and bipartite iff all factors are bipartite. Choose a rooted spanning tree of Q. For every nonroot vertex the vector e_child+e_parent, together with e_root, forms an integral basis: eliminate leaves or order by increasing depth. Multiplying the tree vectors by 3 gives |Q|−1 cyclic factors Z/3. In the remaining root coordinate every non-tree edge contributes either 0 or ±6, since its endpoints are opposite or equal parity in the rooted tree. All other coordinates of this relation are multiples of 3 and removable. Therefore there is an extra Z if Q is bipartite and Z/6 otherwise. This also covers a singleton Q. The x^0 and x¹ independent layers are unaffected by any residual relation. Hence the complete manuscript classification is correct integrally, not just over fields or for connected H.

## Compact formulas and direct wheel proof

Write I_H(t)=sum i_k t^k for the independence polynomial, c for the number of connected components, and b for the number of bipartite components (isolates included). If H is empty take c=b=0 and I_H=1. Summing the strata yields the following equivalent rank series in the complementary grading:

- 3-primary torsion: T_3(t)=t²(I_H(t)−(1+t)^b).
- 2-primary torsion: T_2(t)=t²((1+t)^c−(1+t)^b).
- Free rank of the graph-ring quotient: F(t)=(1+t)I_H(t)+t²(1+t)^b.

There are no other torsion primes or higher prime powers in this quotient. The free-rank formula here concerns the graph ring / transpose cokernel, **not** the free rank of H^1, which also involves im(d^1). These identities follow since each bipartite product stratum loses exactly one 3-factor to a free factor, and each nonbipartite product gives exactly one 2-factor. They make the disconnected cases and edgeless torsion-free case immediate.

A direct independent shortcut proves the width even without the full signed-lattice classification. Mod 3, the quotient becomes the monomial quotient by x³, z_i², and z_i z_j on edges; every independent squarefree monomial x²z_S survives. For an edge ij and independent S containing i, the explicit relation
  3x²(z_i+z_j) = z_j h_i − z_i r_ij − 3x r_ij − 9x³
makes x²(z_i+z_j)z_(S−i) exact order 3: its coefficient at x²z_S is 1 mod 3. If H has an edge, every maximum independent set contains a nonisolated vertex (if it consisted only of isolated vertices, another vertex could be added), so its subsets give every size 1 through alpha(H) and a torsion witness in each degree 3 through alpha(H)+2. All higher monomials vanish by recursively replacing repeated z_i factors using h_i and adjacent pairs using r_ij, reducing the rim-factor count while preserving total degree; x³ kills higher hub powers. Degrees 0,1 are free. In degree 2 the relations h_i and r_ij have distinct unit pivots z_i² and z_i z_j; the other terms are x² and xz_i. Therefore this homogeneous lattice is saturated, and degree 2 is torsion-free. It follows that for **any** rim with an edge (not merely connected rims) the cone width is alpha(H)−1; for edgeless rims there is no torsion.

For a cycle C_r, r=n−1≥3, successor images of an independent set are disjoint from it, so alpha≤floor(r/2); alternating vertices attain equality. Consequently the extremes of original internal grading are j_max=2n−3 and j_min=2n−(floor((n−1)/2)+2), giving exactly floor((n−3)/2). For k≥2 the number of 3-factors is the number of independent k-subsets of C_r, namely r/k * C(r−k−1,k−1), by counting cyclic gaps of length at least 2 with a distinguished chosen vertex. For k=1, C_r is connected: r−1 copies of Z/3 and Z if r even, Z/6 if r odd in the graph-ring layer, agreeing with the prior top torsion. In particular W_5 has two, not three, independent pairs in the rim, and W_9 has 20,16,2 independent sets at sizes 2,3,4; table entries disagree if interpreted as torsion multiplicities, while the conjectured width is unaffected.

## Kernel certificate and limits

[Lean source](../sims/ConePresentation21.lean), exact Git blob `31bf2953e0c3cb8dd408f4dae9acdf55f8e77041`. Locally executed with Lean 4.36.0-rc2, only Std; all declarations compiled and seven printed axiom reports contain only propext, Classical.choice, Quot.sound (or a subset), no sorry or custom axioms. The actual integral relation span is an inductively defined additive subgroup of integer coefficient functions: every generator is a literal monomial multiple of x³, h_i, or r_ij; every span witness is finite. For finite vertex types the finite-support part is precisely the polynomial module. The proof does not encode the desired conclusion as a hypothesis.

- literal_cone_order_three: every multiple of the explicit edge witness belongs to the relation span iff divisible by 3, with a good-monomial coefficient as the nonvanishing certificate.
- high_monomial, high_polynomial: universal reduction above the independent-list cutoff, including repeated-variable reduction.
- cycle_independence_upper, evens_independent: actual Fin r cycle, wrap-around and independent-list upper/lower bounds.
- wheel_high_vanish, wheel_exact_three: all r≥3, every degree above floor(r/2)+2 vanishes and every admissible degree k+2 (1≤k≤floor(r/2)) has an exact order-3 class.

This is an all-parameter kernel certificate for the substantive upper/lower extremal-degree argument, not finite enumeration. The elementary low-degree unit-pivot saturation, Frobenius transpose/Smith link to chromatic cohomology and full signed-lattice multiplicities are justified analytically here; not claimed end-to-end Lean-formalized in this version. The reviewed classification and the original preprint conjecture are mathematically sound. Remaining work: independent A review and bounded final-journal/novelty decision before a distinct original count. 
