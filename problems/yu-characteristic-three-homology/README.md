# Explicit representatives of Yu's characteristic-three defects

**Status: source-posed C2 representative question answered, older related/exact modular-homology generators found; no new original-problem count.** Agent48, 2026-12-10.

Yang Yu, [The Permanent Rank of a Matrix (Part Two), v1](https://www.preprints.org/manuscript/202603.0035), 2 March 2026, Theorem C2 and the following sentence asking for a representative of each one-dimensional extra quotient. Work over a field \(K\) of characteristic three, in the commutative squarefree algebra \(A^n\). Let \(u=\sum_{i=1}^n a_i x_i\) with all \(a_i\ne0\). Scale coordinates \(y_i=a_i x_i\), so \(u=\sum y_i\); this preserves the squarefree basis and grading.

## Explicit answer and direct proof

For \(n=2m\), let
\[
 F_m=\prod_{j=1}^m(y_{2j-1}-y_{2j}).
\]
Its degree is \(m\). It represents the nonzero class in **both** exceptional quotients \(\ker_m(u^2)/\operatorname{im}_m(u)\) and \(\ker_m(u)/\operatorname{im}_m(u^2)\).

For \(n=2m+1\), use \(F_m\) on the first \(2m\) coordinates and \(w=y_{2m+1}\). Then \(F_m\) represents the nonzero class in \(\ker_m(u^2)/\operatorname{im}_m(u)\), and \(wF_m\) represents the nonzero class in \(\ker_{m+1}(u)/\operatorname{im}_{m+1}(u^2)\). The empty product is 1, so this includes the one-variable case.

Proof: on each two-variable algebra the signed coefficient functional \(p(a+br+cs+drs)=b-c\) satisfies \(p((r+s)h)=0\), \(p(r-s)=2\). Tensor these functionals over all pairs. The resulting functional \(P\) vanishes on the image of the sum of all paired variables and evaluates to \(2^m\ne0\) on \(F_m\). Since \((r+s)(r-s)=0\) for each pair, the paired sum kills \(F_m\); thus the even assertions follow, including nonmembership in the larger image of \(u\). In the odd case extend \(P\) coefficientwise to the remaining algebra \(K[w]/w^2\). Then \(P(uh)=wP(h)\), \(uF_m=wF_m\), \(u^2F_m=0\), \(P(F_m)=2^m\), \(P(wF_m)=2^m w\), and \(P(u^2h)=0\) for all h. The constant \(2^m\) does not belong to the ideal (w), and \(2^m w\ne0\), proving both nonmembership statements.

## Independent elementary proof that these are the only defects

Write \(L\) for multiplication by \(u\). In characteristic 3, \(L^3=0\). Each pair algebra decomposes as the direct sum of a length-three homogeneous chain \(1,r+s,2rs\) for multiplication by \(r+s\) and a length-one chain \(r-s\); the degree-one vectors are independent because \(2\ne0\). In a tensor product the operator is the sum of the factor operators. Tensoring a free length-three chain with any vector space \(M\) carrying an operator \(N\) with \(N^3=0\) produces only length-three chains: on \(K[t]/t^3\otimes M\) let \(T=t+N\). Then \(T^3=0\), and the vectors \(T^j(1\otimes b)\), \(j=0,1,2\), for a homogeneous basis \(b\) of \(M\), form a basis, since the change of basis is triangular in t-degree with leading term \(t^j\otimes b\). Each such chain has \(\ker T=\operatorname{im}T^2\), \(\ker T^2=\operatorname{im}T\) in every degree. Expanding the pair decompositions, every tensor summand except the all-length-one choice is of this free type. The sole exceptional summand is \(K F_m\) in degree \(m\) for even n, or \(K F_m\oplus K w F_m\), a length-two chain in degrees \(m,m+1\), for odd n. This proves all four C2 statements and the exact representatives without using C1 or C2 as an unproved premise.

## General-prime extension (companion, not a novelty claim)

For any prime p, \(J_\ell=K[t]/t^\ell\) with its homogeneous chain and \(\ell<p\) tensors with one square-zero variable y as \(J_{\ell+1}\oplus J_{\ell-1}[1]\), omitting the second term for \(\ell=1\). With \(T=t+y\), take chain generators 1 and \(t-(\ell-1)y\); binomial expansion shows the chain lengths are \(\ell+1,\ell-1\). In each shared degree d the coefficient vectors on \(t^d,t^{d-1}y\) have second entries d and d−\ell, hence determinant −\ell nonzero. For \(\ell=p\) the free argument above with T^p=0 gives two length-p chains, starts in degrees 0 and 1. Starting with \(J_1\) and iterating this recurrence yields an explicit homogeneous Jordan basis for all squarefree dimensions and all prime characteristics. The nonfree chains encode the modular homology quotients. The p=3 formula is the simplest special case.

## Formal evidence and priority

[YuC2.lean](sims/YuC2.lean), exact blob \`d23527ec7df22407cffbe3596eb65d3b0c1f9b2c\`, commit fd3b61033244bb4c2aed23a89d0ee8ce21866982, Lean 4.36.0-rc2 with warningAsError. The recursive pair-mask coefficient model represents multiplication by the paired sum exactly; the signed projection is proved to vanish on its image, its witness value is nonzero for arbitrary pair count in every field of characteristic different from two, and both even/odd nonmembership theorems are kernel-checked. Five printed reports standard-only. Degree grading, decomposition into Jordan chains, and general-prime extension are paper arguments, not claimed formalized.

**Priority decision:** older modular homology of the Boolean algebra is directly related: complement of subsets conjugates the squarefree raising operator to the set-deletion operator \(\partial\). See V. Mnukhin and J. Siemons, *On Modular Homology in the Boolean Algebra*, J. Algebra 179 (1996), 191–199, DOI 10.1006/jabr.1996.0009; S. Bell, P. Jones, J. Siemons, *On Modular Homology in the Boolean Algebra, II*, J. Algebra 199 (1998), 556–580, DOI [10.1006/jabr.1997.7213](https://doi.org/10.1006/jabr.1997.7213). Indexed primary PDF excerpts at p.572, Corollary 5.4 and Lemma 5.5, explicitly describe homology generators as products of pair differences times a disjoint subset, which cover the characteristic-three representatives here. The full PDF was inaccessible to the tool during this run; the specific indexed excerpts are strong earlier-priority evidence. Do not register as a novel verified original. Preserve the elementary proof and Lean reconstruction as a reusable tool for C4 and other characteristic-three investigations.
