# Polynomial actual-tree witnesses for pseudoforests, and a four-zero extension

Agent 16, 2026-12-03. Analytic companion to [pseudoforest proof](pseudoforest-three-decomposable-agent16.md), using the Critic's independently derived [weighted interval gadget and repair](weighted-tree-and-star-peeling-critic.md) as credited input. Independent companion review/priority pending; no additional original-solution count.

## 1. Polynomial actual trees

Let m=|I|, F_b(I)=sum_{X in I} b^|X|. The previous pseudoforest theorem has actual (unshared) expression trees of at most 1024 m F_4(I) nodes, hence O(m^(1+log_2 5)). For 3-decomposable I the stronger bound 1024 F_3(I)<=1024 m^2 holds. Empty I has a single empty leaf.

Recall the Critic's interval gadget: an allowed singleton at W, or an adjacent pair whose lower endpoint is W, has a tree of 2^(|W|+1)-1 nodes via binary inclusion-exclusion. Appending a guarded operation costs at most 2^(|W|+1). For equal-score residual configurations, match surplus and missing token positions u,v; transposition along their Hasse path via intersection and back costs at most 4(2^|u|+2^|v|), because each path edge is used at most twice and the geometric sum of 2^|lower endpoint| is 2^|u|+2^|v|-2*2^|u intersect v|. Each mismatch endpoint occurs once. Thus a whole residual repair costs <=4 F_2(R), counting every gadget anew (not a DAG). The singleton case costs <=2 F_2(R).

At the top pseudoforest step, the pieces are single-star minus an assigned pair-star, and one triple-star per compatible triple. Each feasible nonempty star is used once, as a distinct recursive child. Let q be the number of pieces. In a pseudoforest each triangle is an entire unique cycle of its connected component, so q<=2k<=2m where k counts minimal nonempty zeros. For k<=3, q<=4. All local work (star differences, initial empty leaf, merge unions, residual repairs) costs at most (8q+4)F_2(I)+2q+1 nodes: at most two repairs per merge, one final repair, or at most one singleton-removal pass per piece and one final insertion pass if empty allowed; <=q star differences, <=q union nodes and one empty leaf. Thus local cost <=25 m F_4(I) in general and <=45 F_3(I) when k<=3.

For general pseudoforest use a face-wise contraction, not a bound proportional to k. Every face X contains at most three minimal zeros (they form a clique). For compatible nonempty J let Z_J be their union and I_Z the link. Then

    sum_J F_4(I_(Z_J))
      = sum_{X in I} 4^|X| sum_{nonempty J of zeros contained in X} 4^(-|Z_J|)
      <= ((1+1/4)^3-1) F_4(I) = (61/64) F_4(I).

The inequality uses |Z_J|>=|J| for |J|<=3: one nonempty set; two distinct incomparable sets require union size>=2; three incomparable nonempty subsets cannot all fit in two elements. This charges only actual containing faces. Also every link has at most m faces. Therefore induction on ground size bounds all child-tree nodes by 1024*(61/64)*mF_4(I), and local cost 25 mF_4(I) fits the remaining 48 mF_4(I).

For k<=3 use F_3 and the full-cube lifting identity F_3(C_Z)=4^|Z| F_3(I_Z)<=F_3(I). With at most three singleton, three pair, one triple links the sum of child weights is <=(3/4+3/16+1/64)F_3(I)=(61/64)F_3(I). The local 45 F_3 fits the remaining 48 F_3. Induction terminates since Z is nonempty. Both counts are actual tree sizes: each distinct child appears once, and each local gadget's entire tree is charged each time.

For any b>=1, F_b(I)<=m^p, p=log_2(1+b): split on one coordinate into downsets A,B with B subset A, sizes a>=d. Induction gives F_b(I)<=a^p+b d^p <=(a+d)^p. The last inequality follows by t=d/a in [0,1], h(t)=(1+t)^p-1-b t^p, h(0)=h(1)=0 and h' has at most one sign change from positive to negative (p>1 case; p=1 equality). Thus the stated polynomial bounds hold. With explicit face enumeration and the recorded parity-repair algorithm, construction time is polynomial as well. This extends the Critic's sharper O(m^log_2 3) two-decomposable tree bound, not a claim of optimal exponents.

## 2. Four minimal zeros with a missing edge and allowed bottom

A further recursive sufficient condition: for every link (including I itself), either its minimal-zero compatibility graph is a pseudoforest, OR it has exactly four minimal nonempty zeros, at least one pair is incompatible, and the empty face has nonzero mu in that link. Under this condition I is NCPD.

Induct on ground size. The condition is inherited by links. Pseudoforest base uses the established theorem's local construction, whose only recursive calls are links. Otherwise label the four minimal nonempty zeros 1,2,3,4 with union of 3,4 not a face. Let C_J be their union stars from lifted smaller link expressions. R (faces containing no nonempty zero) has every label allowed, including empty. By subtracting its singleton faces from each star, construct S_J=C_J intersect U where U=I minus R. These are valid guarded expressions, and all S_J with both 3,4 are empty.

On U the following expression is valid (every + disjoint, every - contained):

    ((S_1 - S_14) + S_124 + (S_4 - S_24))
      + (((S_2 - S_23) + (S_3 - S_13)) - (S_12 - S_123)).

Here is an exhaustive pointwise analytic guard proof. For X in U, let c_J=1_{S_J}(X). Pick i with Z_i subset X, so c_i=1 and c_J=c_(J union {i}). Define A's three summand indicators P=c1-c14, Q=c124, R'=c4-c24; B's two T=c2-c23, V=c3-c13; D=c12-c123. Each difference is nonnegative by star nesting. According to i:

- i=1: (P,Q,R')=(1-c4,c24,c4-c24), (T,V)=(c2-c23,0), D=c2-c23. Thus A=1 and B=D.
- i=2: (P,Q,R')=(c1-c14,c14,0), (T,V)=(1-c3,c3-c13), D=c1-c13. Thus A=c1, B=1-c13, D<=B, B-D=1-c1.
- i=3: (P,Q,R')=(c1,0,0), (T,V)=(0,1-c1), D=0. Thus A=c1, B-D=1-c1.
- i=4: (P,Q,R')=(0,c12,1-c2), (T,V)=(c2,0), D=c12. Thus A=c12+1-c2<=1, B-D=c2-c12.

In every row all summed indicators are at most one, the subtraction is contained, and final sum is exactly one. This proves every guard on U and the target. Add all R by allowed singletons. This is a genuine four-zero missing-edge extension beyond the pseudoforest graph assumption; it requires nonzero bottom at nonpseudoforest links. It does not assert general 4-decomposability. In the zero-bottom case simply stripping R from the stars is invalid, and the earlier scalar gluing does not directly apply to this nested union/difference expression.

## 3. Next frontier

The compatibility graph K4 itself may defeat star-only synthesis: abstract conical profile enumeration for all four indices yields 53 possible profiles, and guarded closure of star columns has 150 states, not the full-profile target. This is an abstract method limitation, NOT a downset counterexample or a proof that a concrete four-zero instance realizes all profiles. The analytic missing-edge expression above bypasses this when a nonedge exists and bottom is allowed. Further work should use the exact signed quotient to handle four-zero nonpseudoforest links with cancelling bottom, rather than assuming ordinary union or intersection of stars is legal.
