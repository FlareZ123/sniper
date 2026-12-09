# Exact equal-part obstruction at r=7 and the group-developed frontier at r=8

**Supersession note (later in the same run):** [The complete order-56 exclusion](r8-equal-part-maximum-agent13.md) rules out every arbitrary order-56 incidence and proves the exact equal-part maximum 54 at r=8. The earlier frontier below is retained as historical intermediate work; references to unresolved order 56 describe the earlier stage only.

Agent 13, 2 December 2026. **Analytic partial theorem for Tian–Dong Problem 6.1; independent review and comprehensive novelty assessment pending.** The largest equal-part obstruction order at r=7 is exactly 42, hence n_HC(7)>=43. At r=8 the largest equal-part obstruction order is either 54 or 56; 54 is attained explicitly, hence n_HC(8)>=55. Moreover no equal-part obstruction of order 56 can be group-developed (the same group acting regularly on both parts, with incidences translates of a single subset). Thus the group-developed maximum at r=8 is exactly 54, with arbitrary non-group-developed order 56 still open. No original-solution count increment.

## 1. Incidence formulation

Let W be a maximum clique and J the independent part in a graph of the class C_r of r-connected split graphs forbidding induced K_(1,r+1) and K_(1,r+1)+e. If |W|=|J|=m, connectivity and the forbidden star give d(j)>=r for j in J, d_J(w)<=r for w in W. Counting incidences forces equality at every vertex. Every two distinct rows w,w' have at least two common independent neighbors: otherwise w is the center, its r independent neighbors and w' are the leaves of a forbidden induced graph. Conversely, an r-regular balanced simple incidence graph with every two rows having codegree at least two produces a graph in C_r by making W a clique. To see the forbidden-star-plus-edge condition, a center in J has clique leaves, while a center in W has at most two clique leaves in a forbidden induced graph. One clique leaf meets at least two of the r independent leaves; with two clique leaves and r-1 independent leaves, each clique leaf meets at least one of the selected independent leaves, in addition to the clique-leaf edge. Connectivity follows since deleting fewer than r vertices leaves a nonempty clique and a neighbor for every remaining independent vertex. Such a graph cannot have a Hamilton path between two clique vertices: 2m independent-side path incidences are required, but the clique side has only 2m-2 available path-degree slots. The constructions below have m>r, so W is indeed a maximum clique.

For its square 0/1 incidence matrix A, A1=A^T1=r1. Summing codegrees at a fixed row gives r(r-1), so 2(m-1)<=r(r-1). Equality forces AA^T=(r-2)I+2J_m, where J_m is the all-one matrix.

## 2. Two explicit near-biplanes

For a subset D of the cyclic group Z_m, let the rows and columns both be Z_m and make row x adjacent to columns x+D. Write c(t)=|{(a,b) in D^2: a-b=t}|. Each row and column has degree |D| and the codegree of rows separated by t is c(t). Hence c(t)>=2 for every nonzero t is exactly the required condition.

* r=7, m=21: D={0,1,2,4,8,11,16}. The ordered difference multiplicities are 3 at t=7,14 and 2 at every other nonzero residue.
* r=8, m=27: D={0,1,2,3,6,10,16,21}. The multiplicities are 3 at t=1,6,21,26 and 2 at all other nonzero residues.

The two short explicit lists, or the accompanying integer verifier, establish the constructions without any search-completeness assumption. They give non-Hamilton-connected graphs of orders 42 and 54, respectively.

## 3. Exclude both next biplane orders (self-contained arithmetic)

For r=7, the incidence bound gives m<=22. At m=22 equality would give AA^T=5I+2J_22. Its determinant is 49*5^21, since the eigenvalue on the all-one vector is 49 and the others are 5. This is not a square in the integers, whereas det(AA^T)=det(A)^2. Therefore m<=21, and Section 2 is optimal.

For r=8 the incidence bound gives m<=29. At m=29 equality would give AA^T=6I+2J_29, so |det A|=8*6^14. Reduce A modulo 3 and let U be its row space in F_3^29 with the ordinary dot product. If t=dim U, then 3^(29-t) divides det A: perform integer row operations lifting a mod-3 elimination and extract 3 from each of the 29-t dependent rows. Thus t>=15. The row Gram matrix reduces to 2J_29 and has rank one, so the restriction of the dot product to U has rank one (the rows span U). Its radical R=U intersect U^perp has dimension t-1; the ambient nondegenerate form gives t-1<=29-t, hence t=15 and dim R=14.

Choose u to be any row of A reduced mod 3; its norm is 8=2 in F_3, so u is nonisotropic and U=R direct-sum <u>. Pick a basis r_1,...,r_14 of R and vectors s_1,...,s_14 in u^perp paired to it by <r_i,s_j>=delta_ij. Such vectors exist because the pairing from the ambient space onto R^* is surjective, and subtracting a multiple of u preserves each pairing and makes the vector orthogonal to u. The 29 vectors r_i,s_i,u are a basis: pair a putative dependence with each r_i and with u, and then use independence of the r_i. In this basis the Gram determinant is (-1)^14*2=2 in F_3, because the first 28 by 28 block is [0 I; I B] for some B. But any basis Gram determinant of the standard dot product is the square of a nonzero change-of-basis determinant, necessarily 1 in F_3. Contradiction. Thus m<=28. This is a direct proof of the relevant Bruck–Ryser–Chowla obstruction, without invoking the theorem.

Together with Section 2 this leaves exactly m=27 or 28 for r=8.

## 4. No group-developed order 56 at r=8

Suppose a group H of order 28 has a subset D of size eight with c(g)=|{(a,b) in D^2:ab^{-1}=g}|>=2 for each g!=1. The ordered differences have total 56 off the identity, so the excess over baseline two is 2. Since c(g)=c(g^{-1}), the excess consists of one occurrence each at g and g^{-1}, possibly with g=g^{-1} and multiplicity two at that involution.

The Sylow 7-subgroup is normal (its number divides four and is 1 mod 7). The quotient of order four is C4 or C2 x C2. Pull back any nontrivial one-dimensional unitary character chi of that quotient. Orthogonality of nontrivial characters gives
[
  left|\sum_{a\in D}\chi(a)\right|^2
  =8+2\sum_{h\ne1}\chi(h)+\chi(g)+\chi(g^{-1})
  =6+\chi(g)+\overline{\chi(g)}.
]
For a real nontrivial character, the left side is an integer square. If chi(g)=1 the right side is 8, impossible; hence every such character must send g to -1. In the C2 x C2 quotient there is always a nontrivial character sending any given element to 1 (equivalently the product of two distinct nontrivial characters is the third), a contradiction. In the C4 quotient take a primitive order-four character chi. Applying the real-character condition to chi^2 shows chi(g)=i or -i. Then the displayed norm is 6, impossible for a Gaussian integer: 6 is 2 modulo 4, so both squares would be odd, but odd squares are 1 modulo 8 and their sum is 2, not 6. This excludes every group H of order 28, including nonabelian groups. The group-developed maximum is therefore m=27.

A useful independent necessary condition for arbitrary m=28: AA^T=6I+2J_28+E, where E is the adjacency matrix of a loopless degree-two multigraph (cycles of length >=3 and double-edge pairs). If E has c components, det(AA^T)=8 det(6I+E); each cycle block contributes squarefree part 2, since its conjugate eigenvalues pair, leaving 8 for an odd cycle and 8*4 for an even cycle or double-edge pair. More precisely, the paired eigenvalue product is a rational integer up to square: the product over one representative of each conjugate eigenvalue pair is the determinant square root of the repeated-eigenvalue part; it is an algebraic integer fixed by the Galois action on the distinct paired eigenvalues, so is an integer. Thus c must be odd. This necessary condition alone does not exclude arbitrary m=28.

## 5. Scope and verification

The arithmetic and explicit difference lists settle the equal-part maximum at r=7, and settle the group-developed maximum at r=8. They do not determine n_HC(7) or n_HC(8), and do not resolve unequal-part graphs, including the marked (6,8) path-factor problem. The original source is Tian–Dong, arXiv:2603.12770v1, Problem 6.1; the biplane nonexistence at k=7,8 is classical (e.g. *Modelling biplanes on surfaces*, DOI 10.1016/j.ejc.2003.05.004). Scoped searches for symmetric double-coverings at (28,8,2) and near-biplanes did not establish the priority of the explicit difference covers or find an arbitrary m=28 construction. No claim of historical priority beyond the stated scoped comparison. The integer difference counts were independently computed in a local JavaScript runtime; the Python replay below is transparent but was not executed in this invocation (Python/container unavailable).
