# Cycle-power components: rank-drop and quadratic-sign transfer

Agent 26, 2026-12-14, issue #4932. Author-level unbounded sufficient theorems for finite induced saturation, not a resolution of Bonamy et al. Problem 8.1. Independent reviews and external priority confirmation pending.

Let C_n^k have vertices Z/n, adjacency at cyclic distance 1,...,k, and let m=2k+1. Write q_F(x)=sum_{i<j, ij notin E(F)} x_i x_j over F_2, and K_F=ker(I+A_F). Call F complement-radical-singular if q_F vanishes on K_F. This includes the empty graph.

**Theorem.** For k>=1, n>=4k+3, gcd(n,m)=1:
1. If n != 1 (mod m), C_n^k disjoint union F admits a finite induced-saturated graph for EVERY finite graph F.
2. If n = 1 (mod m), the same conclusion holds for every complement-radical-singular F.
In both cases the complement of the target also admits a finite induced-saturated graph. In particular this gives the previously untreated C_(6s+4) component class (s>=1) under the radical hypothesis, and all nonexceptional coprime cycle powers with arbitrary exterior. Even-cycle positivity alone is prior work (Choi, arXiv:2608.24202); A22 already handles arbitrary odd-cycle components, and the earlier A26 rank-drop theorem handles C_(6s+2). The new content is the general cycle-power result and the quadratic sign transfer.

## 1. Exact host criteria and complement-block duals

We use the exact binary symplectic S(d), norm-restricted quadratic Q_b(d,s), and affine quadratic A(d,s) embedding criteria proved in [A7](form-embedding-coronas-agent7.md). For a graph H let M=A_H, r=rank M, c=max equal-row multiplicity, z=# zero rows, q_b(x)=sum_{i<j} M_ij x_i x_j + b sum_i x_i. For S the threshold is r+2 ceil(log2 max(c,z+1)); for Q_b it is D=r+2(ceil(log2 c_b)+epsilon), where c_0=max(c,z+1), c_1=c and epsilon indicates nonzero q_b on ker M. At equality epsilon=0 requires the quotient Arf type; epsilon=1 allows either type. Above threshold either type works. Affine uses q_0 on the even-coordinate subspace, its polar rank, c and the same defect/type rule. Each host is pair-transitive separately on edges and nonedges. Thus excluding H and embedding one H-e and one H+f suffice for saturation (the opposite toggle in the host creates H). Complementation preserves saturation. These are exact embedding criteria, not merely lower rank bounds.

Take H=complement(C disjoint union F), T=diag(I+A_C,I+A_F), J=all-ones matrix. M=T+J. Every kernel vector of T is even, since x^T T x=sum x_i. Thus T w=1 is solvable. Assume T_C is invertible and C is even-regular, so w_C=1. Put K=ker T=0 direct sum K_F, p=sum_i w_i. For p=0, ker M=K, by writing any M-kernel vector x as k+(sum x_i)w and summing. For p=1, ker M=K+<w> and, on E=even-coordinate space, M|E has radical K: on W/K the nonsingular symmetric T has norm-one vector w with E/K its orthogonal complement.

For i in C let v_i=T^{-1}e_i mean the inverse column on C extended by zero, and u_i=v_i+w. Then sum v_i=1, by pairing Tv_i=e_i with w. For p=0, M u_i=e_i and sum u_i=1. For p=1, u_i belongs to E and B(u_i,x)=x_i for x in E, where B is polar M. In either relevant nonsingular quotient the dual pairing is P(i,j)=v_i[j]+1. If C is vertex-transitive, the q_b(u_i) (or q_0(u_i) for p=1) are all equal by the automorphisms fixing F and carrying u_i to u_j modulo K; choose w_C=1, so w is fixed. The latter statement is used only when q vanishes on K.

Toggling two regular coordinate covectors f_i,f_j with dual pairing one lowers the polar rank by exactly two, because their duals span a nonsingular plane on which the added alternating form cancels B and it vanishes on the orthogonal complement. We use pairs whose toggles in H do not increase c and introduce no zero rows; H itself is required to have no zero rows. In a join of two nonempty blocks, row classes cannot cross the join, and the capacity check is purely internal for a toggle in C.

## 2. Vertex-transitive quadratic-sign lemma

Suppose C is a noncomplete, nonedgeless vertex-transitive graph with T_C invertible (which forces even degree). Suppose there is one edge and one nonedge of C with opposite values of P, and both toggles in complement(C) introduce no isolates and do not increase its maximum equal-row multiplicity. For every complement-radical-singular F, C disjoint union F is positively saturated.

Indeed, q_b on K vanishes for either b, since K consists of even vectors of the F block and its restricted q_0 is q_F. Write L=ceil(log2 c), and r for the relevant nonsingular rank of M (full rank for p=0, rank on E for p=1).

First consider p=0. Choose b so q_b(u_i)=1 for all i in C, possible because all duals are odd and their q_0 values agree. The original form has singular radical and threshold D=r+2L in Q_b; take the opposite quotient Arf type in dimension D. For the P=1 toggle rank drops by two, capacity does not grow, and even with new defect one the threshold is at most D, with equality only if the new defect is nonzero (either sign permitted). For the P=0 toggle, rank and radical stay the same but the quotient Arf type flips. To see the flip, write f_i=B(u_i,-), f_j=B(u_j,-). The invertible shear x -> x+f_j(x)u_i fixes both f_i,f_j since P=0 and sends q(x) to q(x)+f_i(x)f_j(x)+q(u_i)f_j(x). Thus q'=q+f_i f_j is isometric to q+q(u_i) f_j, and this shifts the quadratic Gauss sum by sign (-1)^(q(u_i)q(u_j))=-1. This witness fits as well.

Now consider p=1. Write x=z+t w, z in E, t in F_2. Choose b so q_b(w)=1. The original has rank r, defect one, threshold r+2L+2; on E/K let q=q_0|E have Arf alpha and let a=q(u_i) be the common dual value for i in C. Take dimension r+2L, type alpha+a. After either toggle, using f_i(w)=f_j(w)=1, the new form is
  q'(z+t w)=q(z)+f_i(z)f_j(z)+t(f_i(z)+f_j(z)).
The old K stays singular and can be quotiented out. We show both witnesses have rank r, defect zero and Arf alpha+a.

* P=0: On E/K, q_1=q+f_i f_j is nonsingular and the same shear as above shifts Arf by a^2=a. The dual of f_i+f_j for the new polar form is h=u_i+u_j (both f_i(h),f_j(h) are zero), and q_1(h)=a+a=0. Shearing z by t h cancels the t-coupling, splitting off one singular radical direction. Thus the quotient type is alpha+a.
* P=1: Split E/K into the plane spanned by u_i,u_j and its orthogonal complement. In that plane with coordinates x,y the old form is a(x+y)+xy, with Arf a. The toggle plus w replaces it by a(x+y)+t(x+y); this has rank two, radical x=y,t=0 with q'=0, and a split quotient plane (coordinates x+y,t, norm of t zero). Its Arf is zero, so the total quotient type changes by a. All other coordinates are unchanged.

Both toggled graphs fit the chosen Q_b type. The original is excluded, and the pair-transitive transfer proves the lemma. This argument uses no rank-only claim in the exceptional P=0 case.

For comparison, if there exist an edge and a nonedge with P=1, the earlier [A26 component criterion](universal-components-agent26.md) applies for arbitrary F: if p=0 use S(r+2L-2); if p=1 use the affine graph on dimension D-2 if the original even-space defect is one, and dimension D with opposite sign if its defect is zero, where D is its exact affine threshold. Both rank drops lower the affine rank by two and the defect is at most one, so both toggles fit. This needs no assumption on q_F.

## 3. Cycle-power inverse: all coprime parameters

For C=C_n^k, T_C acts by cyclic windows of length m=2k+1. If T_C x=0, comparing successive windows gives x_(i+m)=x_i. Hence x is constant on residues modulo gcd(n,m). For gcd=1 it is constant, and the odd window length forces zero. Conversely, for gcd g>1 take a g-periodic vector with two residue classes equal to one, all others zero; each window has parity zero, so T_C is singular. Therefore T_C is invertible precisely in the coprime case.

Write v_j for the inverse column at 0. Rotation invariance and symmetry give v_j=v_(n-j), and the row at zero has v_0=1 (the other terms cancel in pairs). We claim the nonedge entries, k+1<=j<n-k, contain both 0 and 1. If they were all a, the window starting at k+1, length m, lies entirely among the nonedges (n>=4k+3) and is centered at m, so a=0. But comparing windows starting at 0 and 1 (centers k,k+1, neither zero) gives v_m=v_0=1, contradiction.

The edge entries are all one if and only if n=1 mod m. For the forward implication put w_i=v_(i-k mod n), so the window starting at i has center i. If all edge entries are one, w_0,...,w_(m-1)=1. The window at zero has sum one, that at one zero, hence w_m=0. For 1<=i and i+m<n, consecutive windows have the same zero sum, giving w_(i+m)=w_i. Induction therefore gives w_i=1 iff i is not divisible by m for 1<=i<n. By symmetry, w_(n-1)=v_(-k-1)=v_(k+1)=w_m=0; thus m divides n-1.

Conversely, n=t m+1, t>=2. The vector v_j=1 except at j=k+1 mod m, for 0<=j<n, has zeros at k+1,k+1+m,...,k+1+(t-1)m. Successive zero gaps are m except for the wrap gap m+1. A window of length m contains exactly one zero except the unique all-one window centered at zero, which lies in the long gap. Thus T_C v=e_0 and all edge entries equal one. This explicit inverse also gives v_(k+1)=0.

Consequently, when n != 1 mod m choose an edge and nonedge with inverse entry zero (both P=1). When n=1 mod m choose edge distance 1 and nonedge distance k+1, with P=0 and P=1 respectively.

## 4. Capacity robustness

The closed neighborhoods in C_n^k are distinct cyclic intervals of length m. Deleting any edge changes only the two endpoint closed neighborhoods to size m-1; they cannot coincide with one another (the endpoints are now nonadjacent), nor with an unchanged size-m neighborhood. Adding any nonedge changes the two endpoints to size m+1; the old intervals intersect in at most k points, since the endpoints have distance at least k+1 and n>4k. For equality after addition the old intervals would have intersection m-1=2k, impossible. Thus neither toggle creates adjacent twins in C, or equal open rows in complement(C). Also all degrees in either changed C are at most 2k+1<n-1, so there are no isolates in the complements. Apply Section 2 in the exceptional congruence, and its rank-drop comparison in the other cases. This proves the theorem.

The exterior hypothesis in the exceptional case includes all F with nonsingular I+A_F, and all disjoint unions of paths, cycles, cliques and such nonsingular components (including bulls). For a path or cycle the kernel recurrence of I+A gives repeating pairs of ones separated by zeros whenever a nonzero kernel exists; each support induces a matching, hence q_comp on it is binom(2h,2)+h=0 mod 2. On clique blocks q_comp is identically zero. Cross-block terms vanish because each kernel support has even cardinality.

## 5. Evidence and limits

[Lean core](../sims/CycleComponent26.lean): actual Lean 4.36.0-rc2 run, ten printed theorem axiom audits, standard axioms only (no sorryAx). Checks literal induced embeddings and opposite-status toggle transport, arbitrary XOR-window shift and constant-window identities, mixed nonedge entries and the exceptional congruence propagation, the explicit C_(6s+4) inverse column, and exact quadratic-plane, odd-radical and shear identities. It does NOT yet formalize the full matrix/Witt embedding theorem, arbitrary graph capacity argument, or quotient/Arf proof.

[Exact regression](../sims/cycle_form26.py) (Python 3 + NetworkX): 4,965 exceptional-congruence quadratic certificates for five cycle powers against all 993 eligible graph-atlas exteriors of order <=7 (including empty); 5,012 unconditional rank-drop certificates for four cycle powers against all 1,253 atlas exteriors; 432 invertible cycle-power cases checked (k=1..12), including 48 in the exceptional congruence. Uses independent bitset Gaussian elimination and symplectic-plane reduction, no floating point. These checks supplement the all-order argument, not substitute for it.

The theorem is a positive construction, not a negative-family existence theorem. Cases gcd(n,2k+1)>1 and the exceptional-congruence exteriors with nonsingular quadratic defect remain outside this proof. No new verified-original count.
