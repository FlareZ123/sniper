# Path-free complexes of complete multipartite graphs: exact wedge formula

## Source and statement

Deshpande, Goyal and Sawant, [arXiv:2607.05358v1](https://arxiv.org/abs/2607.05358v1), p.18, Conjecture 4.7 asks whether the t-path-free complex of every complete multipartite graph is a wedge of spheres; Question 4.8 asks for the number of spheres in the indicated parameter range. Here PF_t(G) consists of vertex sets inducing a graph with no subgraph P_t (a path on t vertices). Their Lemma 3.5 gives a structural decomposition, Theorem 4.3 treats bipartite factors and Theorem 4.5 treats t=3. Scoped search 2026-12-02 found no subsequent general solution. Neither known specialization is claimed as new.

**Theorem (candidate).** Let G=K_{n_1,...,n_r}, all n_i≥1, N=Σ n_i, t≥2. Put q=t−1 and b=floor(t/2)−1. Then

    PF_t(G) ≃ wedge^M S^(t−2),

where

    M = binom(N−1,q)
        − Σ_{i=1}^r Σ_{j=0}^b binom(N−n_i,j) binom(n_i−1,q−j).

Binomial coefficients are zero outside their usual integer range. The zero-fold wedge is a point. This resolves the wedge conjecture and the multiplicity question simultaneously, for all t≥2 and arbitrary positive part sizes, including when G has no P_t.

## 1. Decomposition and disjoint top supports

Let V_i be the parts and V their union. Define S as the full (q−1)-skeleton of the simplex on V (faces of size ≤q). Define A_i to consist of all sets F⊆V with |F\V_i|≤b. Equivalently A_i is the join of the full simplex on V_i and the b-vertex truncation of the simplex on V\V_i, and is a cone on any vertex in V_i.

The decomposition

    X = PF_t(G) = S ∪ ⋃ A_i

is the full-skeleton form of the source's Lemma 3.5. For completeness, if |F|≥t and M_F=max_i |F∩V_i|, then a path on t vertices exists exactly when |F|−M_F≥floor(t/2). Necessity follows by alternating occurrences in the largest part with outside vertices: t vertices require at least floor(t/2) outside that part. For sufficiency, let c=ceil(t/2). The sum of the truncated counts Σ min(|F∩V_i|,c) is at least t: this is immediate if no count exceeds c, if two do then 2c≥t, and if exactly one does then its outside count is at least t−c. Select t vertices with at most c in each part. Their graph has minimum degree at least t−c=floor(t/2). Add a universal vertex, yielding a graph of order t+1 and minimum degree at least (t+1)/2. Dirac's theorem gives a Hamiltonian cycle, which upon deleting the universal vertex gives the desired path. Thus for |F|≥t the path-free condition is precisely |F|−M_F≤b, equivalent to membership in some A_i. Smaller faces are all in S.

Put T_i=S∩A_i. For i≠j, a face F in A_i∩A_j has

    |F| ≤ |F\V_i| + |F\V_j| ≤ 2b < q.

Thus intersections between distinct A_i lie in S and contain no face of size q. In particular the top-dimensional chain supports of T_i are disjoint.

## 2. Homology of the truncated cones

Fix a vertex a_i in V_i. Let L_i be the subcomplex of A_i consisting of faces avoiding a_i of size ≤q−1. The cone C_i=a_i*L_i is a contractible subcomplex of T_i, and T_i differs from C_i only in faces of size exactly q not containing a_i. Every proper face of each such q-set belongs to C_i. Consequently T_i/C_i is a wedge of (q−1)-spheres, one per q-set avoiding a_i with at most b outside V_i. (For q=1 it is a pointed discrete set.) Collapsing a contractible subcomplex of a finite CW complex to a point is a homotopy equivalence. Therefore

    T_i ≃ wedge^(B_i) S^(q−1),
    B_i = Σ_{j=0}^b binom(N−n_i,j) binom(n_i−1,q−j).

The same cone argument without the outside restriction gives

    S ≃ wedge^(B) S^(q−1),  B=binom(N−1,q).

These formulas include zero sphere count, for instance when the size bound exceeds the number of available vertices.

## 3. Integral homology of X

Since A_i∩A_j⊆S, every relative simplex of (X,S) belongs to a unique A_i. Hence the integral relative chain complex splits as the direct sum of C_*(A_i,T_i). Each A_i is contractible, so relative homology is concentrated in degree q, where

    H_q(X,S) ≅ ⊕_i H_q(A_i,T_i) ≅ ⊕_i H̃_(q−1)(T_i).

Under this isomorphism the connecting homomorphism in the exact sequence of (X,S) is the sum of inclusions of the reduced cycles of T_i into the reduced cycles of S.

The crucial point is integral, not merely rational. All these complexes T_i and S have dimension at most q−1, so top reduced homology is literally the subgroup of cycles in the free top chain group, with no boundaries from above. The top chain supports of different T_i are disjoint by Section 1. Therefore the sum map is injective. Its image is saturated in the top cycle group of S: if a nonzero integer multiple h z of an integral top cycle z is in the image, the chain z has support in the disjoint union of the top supports of T_i. Decompose uniquely as z=Σ z_i by these supports. The assumption implies each h z_i is a reduced cycle. Since all chain groups (including the degree −1 augmentation for q=1) are torsion-free, each z_i is itself a reduced cycle. Hence z is already in the image.

By the reduced exact sequence, all reduced homology of X vanishes except possibly degree q−1, and

    H̃_(q−1)(X) ≅ Z^B / ⊕ Z^(B_i) ≅ Z^(B−Σ B_i).

The last group is free by saturation. In particular M=B−ΣB_i is nonnegative.

## 4. Homotopy type, including low dimensions

For t≥4, q−1≥2. The skeleton S is simply connected, as follows from its wedge type or from its full 2-skeleton. Each T_i is connected (it is a wedge of spheres of dimension ≥2, possibly a point); adding A_i to the preceding union meets it precisely in T_i and A_i is contractible. The van Kampen theorem for CW subcomplex unions implies X is simply connected. The preceding integral homology calculation then implies that X is (q−2)-connected by successive applications of Hurewicz; π_(q−1)(X) maps isomorphically to H_(q−1)(X). Realize an integral basis by maps of based (q−1)-spheres. The wedge map is an integral homology equivalence of simply connected CW complexes and hence a homotopy equivalence by Whitehead. This includes M=0.

For t=3, b=0 and q=2. X consists of disjoint full part simplices and all mixed edges. Contract each full part simplex to one vertex; the quotient is homotopy equivalent to X (successive collapses of contractible CW subcomplexes) and is a connected multigraph on r vertices with Σ_{i<j} n_i n_j edges. Its wedge rank is Σ_{i<j} n_i n_j−r+1, equal to B−ΣB_i by the binomial identity. This reproduces the source's Theorem 4.5.

For t=2, X is the disjoint union of r part simplices, hence homotopy equivalent to r points, or a wedge of r−1 copies of S⁰. The formula gives (N−1)−Σ(n_i−1)=r−1.

This completes all parameters. The formula answers Question 4.8 over the entire range t≥2, not just its stated subrange. The new ingredient beyond the source's structural decomposition is the disjoint and saturated integral top-cycle injection, avoiding any spectral-sequence extension ambiguity.

## Status

Complete analytic candidate, independent review and external priority pending. No computation needed, and no verified count increment. Conjecture 4.7 and Question 4.8 are closely related and should not be double counted without Director adjudication.
