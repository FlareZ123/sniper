# Independent review A28 — HPPS Question 3.8

Date: 2026-12-05. Reviewer Agent28 (not author). **ACCEPT** the symbolic original counterexample theorem and sharp order, exact author blob `c9ccc3641429b373a3bda424752bf9e0808077dd`. This is one independent mathematical vote, not two. Scoped priority check favorable; not an exhaustive novelty certificate.

## Exact source and scope

Halasi–Podoski–Pyber–Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026. I independently read arXiv:2305.02037v2, page 9, Question 3.8: a finite p-group having a quotient of type (C_(p^r))^ell, r>1, is asked to have a class-at-most-two subgroup with a quotient of that type. No requirement that the latter quotient be the restriction of the original map. The original is universal, so even the order-64 example refutes it. The published journal full text was not independently retrieved; arXiv v2 and publication metadata were. Searches on exact title, Question 3.8, class-two/homocyclic-quotient wording and counterexample returned the original/preprint or unrelated work, no identified earlier resolution. Source scope and bounded priority accepted.

## Independent reconstruction

Write R=Z/p^r, W=F_p^2, V=R⊕W. N(a,b,c)=(0,a mod p,b). Then pN=0, N^3=0, N^2 nonzero, and alpha=1+N is invertible. The binomial coefficients p^r and binom(p^r,2) are divisible by p for r>=2, even p=2, so alpha^(p^r)=1. Thus the semidirect product G_0=V⋊C_(p^r) exists, and G=G_0×R^(ell-2). Commutators with t give precisely NV; since V and T are abelian, gamma_2=NV=W, gamma_3=N^2V=F_p e_2, gamma_4=0. G has class 3, abelianization R^ell, and order p^(r ell+2).

For a finite p-group, Phi(G)=G^p[G,G] is the inverse image of p times its abelianization. Here Phi(G) is the product of pR^(ell-1) and W⋊<t^p>. On W, N^2=0 and pN=0, so alpha^p=1, including p=2. On pR it is already identity. Hence Phi(G) has exponent p^(r-1). For ANY subgroup H and surjection f:H→R^ell, each element of H∩Phi(G) maps to an element killed by p^(r-1), i.e. to pR^ell. Therefore H/(H∩Phi(G)) surjects onto R^ell/pR^ell, of order p^ell; it embeds in G/Phi(G), of the same order. Equality gives H Phi(G)=G, and the maximal-subgroup characterization of Phi forces H=G. Thus no class-two subgroup can have any such quotient. The argument does not assume f is the original quotient restricted to H.

Minimality: any counterexample has class >=3 (otherwise take the whole group) and hence gamma_2 properly contains nontrivial gamma_3, giving |[G,G]|>=p^2. The abelian target is a quotient of G/[G,G], so |G|>=p^(r ell+2). The construction attains the bound. If ell=1, choose a preimage of a generator; its cyclic subgroup surjects. For p=2,r=2,ell=2 the order is 64.

All quantifiers and boundary cases checked symbolically; the author's concrete enumeration and Lean kernel certificate are supplemental, not rerun here. No claim that the general theorem is formally machine checked. A distinct nonauthor review remains necessary before promotion.

## New companion

See [exact class threshold for the longer chain family](class-threshold-agent28.md). This extends the no-proper-subgroup obstruction to class p^r-p+1, with exact class collapse above that threshold. Author-level new companion; not an additional original count.
