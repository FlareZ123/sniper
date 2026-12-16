# Exclusion of nine rank-one saturated flags by common-point triple gluing (A83, #4353)

**Theorem.** An irreducible normalized four-dimensional binary nonsingular bottom pencil on an eight-space has at most **eight** rank-one saturated flags. This strengthens the preceding [nine-bound and two residual label-set orbits](global-rankone-saturation-agent83.md). It is not asserted sharp; the bottom-only sharp six-example remains the lower bound. No claim is made of full AU nonexistence.

## 1. Point coordinates and local state

Retain K_i, H_i, L_i, a_i, h_p from the preceding proof. At nine flags the input-defect labels a_i are distinct and form one of the two residual nine-subsets. In each H_i, every one of the eight eligible off-heavy points must be used. For j!=i denote by v_ij the unique nonzero point H_i intersect L_j, and by u_ij the unique nonzero point L_i intersect H_j; thus u_ij=v_ji as vectors in the ambient space. For each p!=0, W_pK_i is the hyperplane of H_i annihilated by h_p.

Represent local active input points by the 15-bit-subset mask A_i={p:a_i(p)=1} (using bit p). For v_ij off-heavy define S_ij={p in A_i:h_p(v_ij)=0}. For nonzero u in L_i define M_i(u)={p in A_i:h_p(u)=0}. The prior label condition S_ij subset A_j is imposed. All actual local row codes come from the complete 65 prior classes. Exactly ten can have eight distinct-label off-heavy points. For a fixed label set, enumerate each of these ten classes, normalize its defect to 1, all 1,344 relative dual GL4 relabelings to each actual label, and all injective assignments of the eight eligible points to the other eight labels. Keep the tuple of outgoing S_ij and the sorted set of 15 heavy masks. This is safe because the following constraints depend only on those masks. In every retained state the 15 heavy masks are distinct: consequently M_i is injective on the nonzero heavy points, and the difference of two distinct off-heavy points is identified exactly by

    M_i(v_ij+v_ik) = A_i xor S_ij xor S_ik.

The generator [nine_states83.py](../sims/nine_states83.py) constructs all states. For label orbit {1,2,3,4,5,6,8,9,10} the state counts are (15,15,15,2,2,2,2,2,2); for orbit {1,3,4,6,7,8,9,10,12} they are (9,9,9,9,9,9,9,9,9).

## 2. Exact pair compatibility on the common two-space

For each pair i,j, H_i intersect H_j has three nonzero points u_ij, v_ij, u_ij+v_ij. For every p!=0, W_pK_i and W_pK_j each meet this two-space in exactly one nonzero point, and the two points differ. This follows from each image being a hyperplane of its own H and the two images being disjoint. On inputs with a_i(p)=a_j(p)=1, write
    C=A_i intersect A_j,
    S=S_ij union S_ji,
    X=M_i(u_ij), Y=M_j(u_ji).
Then the exact condition for distinct line choices is

    X intersect S = Y intersect S = empty,
    (X union Y) intersect C = C minus S.

Indeed if p lies in S_ij, i picks v_ij; j cannot pick its own heavy u_ji (the same point), and i cannot contain both points. Likewise for S_ji. When neither image picks the other heavy, at least one must pick its own heavy to prevent both picking the third point. If one input label is inactive the prior S_ij subset A_j condition already guarantees distinct line choices. Enumerate the 15x15 possibilities for (X,Y) for each pair of local states, keeping just those meeting these equations. Every real representation must choose one such pair on every edge.

## 3. New common-heavy-point triple identity

For distinct i,j,k,
    u_ij = u_ik
    iff u_jk = v_ji + v_jk
    iff u_kj = v_ki + v_kj.

Proof: if the same nonzero point of L_i belongs to both H_j and H_k, then it is in their common two-space and outside both disjoint L_j,L_k. It must be the third point of that two-space, giving both sum identities. Conversely either sum identity puts v_ji or v_ki in the other five-space, so the two intersections with L_i coincide. The same holds with each of i,j,k in the first position. Furthermore if u_ij=u_ik, the incoming incidence sets S_ji and S_ki must be disjoint; otherwise W_pK_j and W_pK_k meet at that point. All these are necessary for the same actual geometry, unlike independent pairwise point choices.

Using the injective heavy masks, all three equivalence identities are literal mask equalities. E.g.
    M_i(u_ij)=M_i(u_ik)
    iff M_j(u_jk)=A_j xor S_ji xor S_jk
    iff M_k(u_kj)=A_k xor S_ki xor S_kj.
The checker [nine_triples83.cpp](../sims/nine_triples83.cpp) tests, for every triple of local states, all combinations of their three pair-compatible edge values; it retains a triple iff at least one satisfies all three equivalences and the incoming collision tests. It deliberately relaxes global shared edge assignment across different triples, so impossibility of this relaxation is a rigorous exclusion.

## 4. Exhaustive result

For each of the two label orbits, precompute all pair edges and triple-state feasibility. Search one local state per label, with exact domain propagation: upon assigning a state, eliminate incompatible states on every other vertex, and for every now-assigned pair filter every unassigned vertex by the precomputed triple relation. Branch on a smallest remaining domain. Every triple is checked when its second state is assigned, so no complete assignment can be lost by this search.

| orbit mask | local state sizes | ordered edge-value choices | tested state triples | feasible state triples | search nodes | full assignments |
|---:|---|---:|---:|---:|---:|---:|
|1918|15,15,15,2,2,2,2,2,2|5,634|14,335|2,439|9|0|
|6106|9,9,9,9,9,9,9,9,9|14,328|61,236|19,476|32|0|

Both orbits are excluded. This proves at most eight rank-one saturated flags. The six sharp same-label example does not contradict the theorem.

Reproduction in the work directory of the preceding row census (with rank1reps.txt):
    python /path/to/sims/nine_states83.py
    g++ -O3 -std=c++17 /path/to/sims/nine_triples83.cpp -o nine_triples
    ./nine_triples < nine_states_2.txt
    ./nine_triples < nine_states_3.txt
The literal computations were run locally, and both searches give zero leaves. The earlier label-set normalization and complete row-class classification are required dependencies. Formal kernel verification, independent review, and external priority remain pending. The unrestricted width-eight matrix companion and original literal AU problem remain open; no original verified-count increment.
