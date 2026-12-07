# C55 for paving and copaving over arbitrary fields (A23)

**Theorem.** Let M be a q-matroid of rank r over an arbitrary field, with any involutive anti-isomorphism perp of its subspace lattice used for duality. Suppose that dim(C intersect D) != 1 for every circuit C and cocircuit D (N). If M is paving (all circuits have dimension at least r) and r>=3, then M is uniform. Thus C55 holds for paving and copaving q-matroids over the full field scope of Ceria–Jurrius §7.3, using [the arbitrary-field low-rank theorem](c55-rank-two-all-fields-agent23.md) for ranks <=2. The general nonpaving/noncopaving case remains open. This is a new author-level proof; independent review requested.

Source: Ceria–Jurrius, The direct sum of q-matroids, J. Algebraic Combin. 59 (2024), 291–330, Definition 5 and §7.3, DOI https://doi.org/10.1007/s10801-023-01283-x. The proof below supersedes the finite-field graph counting argument in [A23 sparse-paving theorem](c55-low-rank-sparse-paving-agent23.md); it uses no counting and no representability.

## 1. Paving hyperplane flats and the graph restriction property

Write rho(A,B)=dim A-dim(A intersect B^perp). This is symmetric in A,B: by involution (A intersect B^perp)^perp=A^perp+B, and the dimension formula gives rho(A,B)=dim B-dim(B intersect A^perp). This is an identity of the lattice, not an assumption of a particular bilinear form.

Suppose M is nonuniform and r>=3. Paving means every space of dimension <=r-1 is independent. Nonuniformity implies a dependent r-space (if all r-spaces were independent every subspace would have uniform rank), whose closure is a hyperplane flat of rank r-1 and dimension >=r. Choose a hyperplane flat B of maximum dimension b>=r. Distinct hyperplane flats have intersection dimension <=r-2, since a shared (r-1)-space is independent of rank r-1 and has the same closure. Every r-space inside any hyperplane flat is a circuit, since its rank is <=r-1 and all proper subspaces are independent. The orthogonal complement of a hyperplane flat is a cocircuit by the dual rank formula.

Let D=B^perp, d=n-b, and fix a complement X_0 to D in V, with quotient projection pi:V->X_0. Thus dim X_0=b. For any hyperplane flat A, if rho(B,A)>=r-1 and B intersect A^perp is nonzero, choose an r-space in B spanned by one line of this intersection and r-1 vectors independent modulo B intersect A^perp. That r-space is a circuit meeting the cocircuit A^perp in exactly a line, contrary to N. Therefore rho(B,A)>=r-1 forces rho(B,A)=b. Symmetry gives rho(A,B)=b, whence maximality of b forces dim A=b and A intersect D=0.

Let G be the family of b-dimensional hyperplane flats disjoint from D, written as graphs of linear maps f:X_0->D. For any (r-1)-space T<=X_0 and linear map h:T->D, the graph of h is independent of rank r-1; its closure A is a hyperplane flat with rho(A,B)>=r-1. Thus A belongs to G and its graph map restricts to h. Such A is unique because distinct hyperplane flats cannot share an (r-1)-space. Restriction to every (r-1)-space T is consequently bijective onto Hom(T,D); restriction to any smaller space is surjective by extension. No field-size hypothesis is used.

## 2. Maximum hyperplane flats are pairwise disjoint

Let B' be any maximum-dimension hyperplane flat distinct from B, and D'=B'^perp. Then dim D'=dim D=d. Put K=D intersect D', W=pi(D'), and t=dim W=d-dim K. Since D' is not D, t>0; also t<=b. The fibers of D' over W are described by a linear map g:W->D/K: a vector (w,u) lies in D' exactly when u mod K=g(w). Notice dim(D/K)=t.

Suppose t<b. Let s=min(t,r-1) and choose an s-dimensional T<=W. Since dim(D/K)=t>=s, choose a linear map h:T->D/K with h-g|T of rank s-1 (including rank zero when s=1). Lift h to a linear map T->D, and by the graph restriction property choose A in G whose map f realizes that lift. The intersection A intersect D' corresponds bijectively under pi to the kernel of (f mod K)|W-g. On T this kernel has dimension exactly one, so

1 <= dim(A intersect D') <= t-s+1.

If t<r-1 then s=t and the upper bound is one. If t>=r-1 then s=r-1 and the bound is t-r+2<=b-r+1. In either case dim(A intersect D') is positive and its codimension in A is >=r-1. Choose an r-space inside A meeting D' exactly in a line by taking one line from the intersection and r-1 vectors independent modulo it. It is a circuit, contradicting N.

Hence t=b, so D+D'=V. By involution, B intersect B'=(D+D')^perp=0. As the proof applies with any maximum-dimensional B in place of the chosen B, all distinct maximum hyperplane flats are pairwise disjoint.

## 3. Isotropy contradiction when r>=3

First show that each maximum flat B is totally isotropic, meaning B<=B^perp. If not, choose a nonzero x in B outside D=B^perp. The subspaces B and pi^{-1}(span(pi(x))) are both proper: B is a proper flat, and b>=r>=3. Two proper subspaces never cover V (if neither contains the other, add one vector exclusive to each). Choose y outside their union. Then pi(x),pi(y) are independent. Extend their projected vectors to an independent list of length r-1 and lift the additional vectors to V, obtaining an (r-1)-space T containing x,y on which pi is injective. Its closure A is in G by Section 1. It is a maximum hyperplane flat distinct from B because y is outside B; yet it contains x in B, contradicting pairwise disjointness. Thus B<=B^perp. This holds for every maximum flat.

Finally choose any nonzero x outside D. The hyperplane span(x)^perp is proper, as is pi^{-1}(span(pi(x))). Choose y outside their union. Once again extend x,y to an (r-1)-space T transverse to D. Its closure A is a maximum hyperplane flat. The established isotropy A<=A^perp and span(x)<=A imply y in A<=A^perp<=span(x)^perp, contrary to the choice of y. Contradiction.

This proves that a paving q-matroid satisfying N and of rank at least three must be uniform. Uniform q-matroids have the universal point relation if 0<r<n (all (r+1)-spaces are circuits), and equality if rank zero/full. The low-rank theorem proves both primal and dual transitivity when rank <=2. N is symmetric under duality, so this also proves C55 for copaving. In particular any counterexample over any field must have rank and corank >=3 and circuits/cocircuits of dimensions strictly less than their respective ranks.

## Formal scope

The arguments use elementary linear algebra (graph restrictions, quotient dimension and dimension of kernels) plus q-matroid rank axioms. The [Lean polarity arithmetic and packing core](../sims/QConnPaving23.lean) kernel-checks the dimension symmetry and finite-field packing inequality from the prior route. The new all-field geometric argument above is analytic; independent review and further formalization remain pending.
