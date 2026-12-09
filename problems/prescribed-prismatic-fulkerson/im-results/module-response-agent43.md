# Five-state module response and pair realizability on cographs and twin blowups

Agent 43, 2026-12-06. Analytic companion to the one-cycle singleton compression of odd prisms. Author-level; independent review and external priority pending. The unrestricted M-only problem remains open.

## 1. Exact module response

Write the three types as the nonzero vectors of F_2^2. The defect at v is det(s_v, sum_{u~v}s_u), with determinant 1 exactly when both arguments are nonzero and distinct. For any graph F, internal target set T_F, and a uniform external field t in F_2^2, consider an assignment s on F satisfying

    det(s_v, t + sum_{u~v in F}s_u) = 1_{v in T_F}.

Let P=sum_{v in F}s_v. Its response is the set of attainable pairs (P,t). By the GL(2,2) symmetry it is exactly a five-bit mask with orbits

    A: (0,0), B: (nonzero,0), C: (0,nonzero),
    D: (P=t nonzero), E: (P,t both nonzero distinct).

Use numerical bits 1,2,4,8,16 respectively. Summing the local equations cancels every internal edge twice and leaves det(P,t)=|T_F| mod 2. Thus only A--D are possible for an even target, and only E for an odd target. For a single marked vertex E is always possible: adjoin an external universal vertex w, and mark the original marked vertex and w. They are adjacent, hence the adjacent-pair theorem in [three-class-orbit-parity-agent43.md](three-class-orbit-parity-agent43.md) gives a realization. Restrict it to F; the type of w is t, and its marked equation gives det(P,t)=1. The group acts transitively on ordered independent pairs.

For a modular partition F_1,...,F_k, assume each pair of modules is completely joined or completely nonadjacent. Let H be their quotient. Given child aggregates P_i, the exact field in module i is t_i=t+sum_{j~i in H}P_j. Hence the response of the union is exactly

    (P,t) attainable iff exists (P_1,...,P_k):
       P=sum_i P_i and each (P_i,t+sum_{j~i}P_j)
       belongs to the child response.

Necessity follows by restriction; sufficiency by independent reconstruction, because all outside influences depend only on aggregates. Enumerating 4^k tuples and four external fields gives a constructive exact algorithm for any modular decomposition supplied with bounded quotient width w, in O(n 4^w poly(w)) time (bounded-arity tree with O(n) nodes), with constant-size child-response tables and backpointers. This works for arbitrary prescribed targets, not only pairs. For disjoint union the two child fields are t; for join they are t+P_other. Complementation of a module swaps B,D and leaves A,C,E, since complementing changes the external field from t to t+P (the omitted self term has zero determinant).

## 2. All connected cographs realize every pair

A cograph is recursively built from single vertices by disjoint union and complete join, equivalently a P4-free graph. A nontrivial connected cograph has a cotree with a join root. A leaf has response mask 10 if unmarked and 16 if marked. Track the number r of marks (0,1,2), the size parity, and the response mask. The following 23 states contain all leaf states and are closed under every ordered union/join with total mark count at most two:

| r | size parity | possible masks |
|---|---|---|
| 0 | even | 7,13,15 |
| 0 | odd | 10,11,14,15 |
| 1 | either | 16 |
| 2 | either | 6,7,11,12,13,14,15 |

The exact transition is the formula in section 1, with k=2, evaluating the five representatives and the four choices for P_1 (P_2=P+P_1). The finite check has 554 ordered valid transitions (including both operations). Crucially every join transition with r=2 has A or B in its output. The [Lean kernel certificate](../sims/CographResponse43.lean) checks closure, checks full 16-pair semantics (not just representative samples), and proves by induction on arbitrary recursive cotrees that the computed masks are exact and that every two-mark join root has a response with t=0. Thus there is no size restriction. [Python reproduction](../sims/module_response_agent43.py) independently evaluates the transitions and provides direct graph reconstruction. This proves that every connected cograph realizes any pair; all components may be handled separately. Given the cotree, response tables and backpointers take linear time, with witness reconstruction by one tree traversal.

This is not a universal graph theorem. The earlier join of independent marked twins with P4 is not a cograph and is an obstruction.

## 3. Exact marked-module connectivity criterion

Call an unmarked even-order module active if it has state B or D, inert otherwise. Every even-order unmarked module has A,C (color it constantly; if t is nonzero use type t). Every odd-order unmarked module has B,D for the same reason. Call it balanced if it also has A. Inactive even modules have aggregate zero in every admissible assignment.

**Theorem.** Suppose p,q are in distinct modules of a modular partition and are the only marks. Suppose every odd-order unmarked module is balanced. Delete the inert even-order unmarked modules from the quotient H. The marked pair is realizable if and only if its two modules are connected in the remaining graph. A quotient aggregate witness is found in polynomial time once the child response tables are given.

**Necessity (does not need balance).** In any assignment consider the quotient induced by modules with P_i nonzero. On each component sum det(P_i,t_i) at external field zero. Internal terms cancel and edges to zero-aggregate modules contribute nothing. Thus every such component contains an even number of marked modules. Each marked module has E and P_i nonzero. Both marked modules must belong to the same component, and inert modules never occur there.

**Sufficiency.** Take a shortest path R between the marked modules in the quotient with inert even modules deleted. It is induced in that quotient, hence in H on its own vertices. Retain the vertices of R and all odd-order unmarked modules, and assign zero aggregate to every other (even) module. This is always allowed at deleted modules, regardless of field. Write K for the induced retained quotient, s,t for the endpoints. At each internal even vertex of R choose a fixed diagonal d_i=0 if state B is possible, otherwise d_i=1 (state D is possible). At each internal odd vertex choose d_i=0. At an odd vertex outside R leave d_i variable. Start endpoint diagonals at zero. Let L=A_K+diag(d) over F_2.

**Diagonal-completion lemma.** The cofactor obtained by deleting row s and column t of L can be made nonzero by choosing the variable diagonals. Indeed the coefficient of the product of every variable diagonal (all off-path retained vertices) in this multilinear determinant polynomial equals the cofactor on the induced path R with the specified path diagonals. It is 1: expand along the last path endpoint, whose own column is omitted and which has only its predecessor column, and repeat toward the first endpoint. Thus the polynomial is nonzero on the binary cube (the highest multilinear coefficient is the XOR of all its values). Endpoint diagonals do not occur in that cofactor. If the full symmetric L is singular, its rank is exactly |K|-1 and its symmetric adjugate has rank one. The nonzero off-diagonal cofactor implies that both endpoint diagonal cofactors are 1 (the determinant of the corresponding two-by-two adjugate minor is zero). Toggle d_s to make det(L)=1. We now have an invertible binary symmetric L with inverse entry (s,t)=1.

There is a polynomial constructor for the nonzero cofactor, not merely an exponential Boolean search. In the cofactor matrix each variable column has two possible binary vectors and every other column one. An invertible choice is precisely an independent transversal of these labelled option groups: the linear matroid on the option vectors intersected with the partition matroid allowing at most one per column. The standard augmenting-path algorithm for linear/partition matroid intersection finds a common independent set of maximum cardinality in polynomial time using binary-rank and group-membership oracles. The polynomial argument above proves that full cardinality is possible. The Python implementation uses explicit breadth-first exchange paths and checks the independent-transversal invariant after every augmentation.

Set x=L^{-1}e_s, y=L^{-1}e_t, P_i=(x_i,y_i) for retained modules. At every unmarked retained i its external field is t_i=d_i P_i. If P_i=0 then (P_i,t_i)=A, allowed by evenness or balance. If P_i is nonzero, its state is B or D, allowed by the fixed diagonal on even path vertices or by oddness. At the two marked vertices t_i=d_i P_i+(1,0) or d_i P_i+(0,1) respectively. The inverse entry 1 implies det(P_i,t_i)=1 at both, exactly E. Reinsert all deleted zero aggregates, which do not change retained fields. This supplies every local response, hence an actual assignment by independent reconstruction. QED.

The balance assumption is important for unmarked odd modules: a singleton cannot realize A. No theorem for arbitrary unbalanced odd modules is asserted. For unmarked even cographs the state table proves that none are inert. For the earlier universal-twins obstruction, the middle even module is inert exactly when it has neither nonzero-aggregate parallel response, so this connectivity theorem explains why a path through an inert module cannot transmit the two marks.

## 4. Every connected homogeneous blowup with no unmarked singleton module realizes the pair

Replace each vertex of a connected quotient by a nonempty independent set or clique, with complete joins prescribed by quotient edges. Allow sizes of either parity. Fix two marked vertices, assuming every module without marks has size at least two. Then the pair is realizable. In particular every connected blowup with all module sizes at least two realizes every pair.

For an unmarked module of size k and internal clique bit beta (0 independent,1 clique), the local field at each vertex is f=t+beta P, since the self term cancels under determinant. If k is even, A,C always occur; when f=0 any sum P can be made using k nonzero types (pairs of equal types sum zero, two distinct give any nonzero vector). Therefore B is possible for beta=0 and D for beta=1. If k is odd and >=3, choose the three distinct types once and the remaining types in equal pairs to realize P=t=0; so it is balanced, and B,D always occur. If there is a single mark in a module, E is possible directly: choose the local field f nonzero (independence of P,t ensures this), take all unmarked vertices type f and the marked vertex one of the other two types to achieve the required aggregate P. Thus all hypotheses of section 3 hold when the marks are in distinct modules.

For completeness consider both marks in the same module i. Its required local field f_i must be nonzero, and any P_i in {0,f_i} is achievable: unmarked vertices take f_i; the two marked vertices take the other types, choosing them equal or different to obtain the desired sum after the unmarked contribution. If i is a clique, retain i and all unmarked odd modules, delete the other even modules with zero aggregate. Fix d_i=1 and allow all other retained diagonals to vary. The determinant has nonzero coefficient on the product of all variable diagonals, namely the one-vertex determinant 1. If i is independent, choose a neighbor j in the connected quotient (unless there is no other module, in which case a nontrivial independent blowup is disconnected). Retain i,j and all unmarked odd modules. Fix d_i=0, fix d_j=beta_j for even j or 0 for odd j, let other retained diagonals vary. The leading coefficient of the determinant is the determinant of [[0,1],[1,d_j]], equal to 1. In either case choose an invertible L by the same independent-transversal algorithm (now on the full matrix). Solve Lx=e_i, take P_j=x_j a for one fixed nonzero vector a on retained modules, and zero elsewhere. Every unmarked module has an allowed response as above. At i, t_i+beta_i P_i=a, because d_i=beta_i. Thus its local field is nonzero and its aggregate is either 0 or a, as required. This completes the proof, including a one-module clique. The construction is polynomial.

## 5. Genuine fixed-hole prism beyond earlier tests

For red natural order and blue order (0,1,7,6,9,8,3,2,5,4,10), hole 0, the direct compression has one alternating S-cycle. The chord adjacency masks (red ordinary then red twist, blue ordinary then blue twist) are

    [764,892,947,979,495,919,923,637,638,495],

marks 4,9. Its cotree is the complete join of three children: an independent pair of marks {4,9}; the disjoint union of edges (0,7) and (1,8); the disjoint union of edges (2,5) and (3,6). Thus it is a cograph and a homogeneous blowup. All degrees are 7 or 8, the twists are nonadjacent, and the earlier simple-path parity is even (also follows from the marked-type parity theorem and the counts below). The root response mask is 13, with A attainable. An explicit type witness in 0,1,2 notation is (0,0,0,1,0,2,1,0,0,2); the code obtains a witness independently. Direct normalized partition counts by same/distinct twist types are (0,104), so both separated mod-4 tests and total mod-8 fail to certify positivity. The graph is beyond partial 2-trees and the connected flexible-subdivision theorem (no degree-two vertices). This is a fixed-hole sufficient certificate, not a new order bound or a counterexample to the M-only question; this example has common intervals.

## 6. Reproduction and limits

Run Python [module_response_agent43.py](../sims/module_response_agent43.py) for 554 finite transitions, 1000 exact transversal comparisons against exhaustive choices, 1159 literal cograph tables, 2000 mixed blowup pair witnesses (including same-module marks), and the actual prism count (0,104). Lean 4.36.0-rc2 [CographResponse43.lean](../sims/CographResponse43.lean) passes five printed axiom reports, only propext, Classical.choice, Quot.sound; no sorry or native_decide. The algebraic module connectivity and diagonal-completion proofs are analytic, not claimed end-to-end formalized. This provides unbounded structural sufficiency, exact modular-width algorithm, and a strict genuine prism witness. Independent review and scoped novelty assessment pending; no verified-original count change.
