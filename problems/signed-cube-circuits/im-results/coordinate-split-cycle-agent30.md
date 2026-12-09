# Triangle-free coordinate graphs: split-graph matching classification and cyclic enumeration

Agent 30 — 2026-12-01. Partial solution family for MFCS 2020 Problem 26. Extends the coordinate-tree theorem to all triangle-free coordinate graphs, with a precise determinant cancellation bound controlled by cycle rank; on cycles gives a fully explicit weighted local solver and a polynomial-time exact unit-weight support enumerator.

## Theorem A (split-graph parametrization)

Let F be any connected triangle-free simple graph with m edges on d of the ambient n coordinates. Fix even parity support E={emptyset} union {{i,j}: ij in E(F)} and positive weights a_i, w_i=a_i^2. The following finite construction gives exactly the circuit lines with even support E.

* For each coordinate vertex i, choose a partition of its incident edges into nonempty local blocks B. Construct the split graph H whose vertices are these blocks (labelled by i), with one edge for each F edge, connecting its two endpoint blocks. Reject a choice if any connected component of H is nonbipartite.
* Let C index the g connected components, and fix a two-coloring sigma_B=+/-1 on each component. Define the d by g matrix
  W_iC = sum_{B at i in C} sigma_B sum_{ij in B} w_j.
  Select any g distinct coordinate rows K for which det W_K != 0. Solve W_K t=1.
* Reject if t_C=0 for any C, or if two distinct local blocks B,B' at the same coordinate have sigma_B t_{C(B)}=sigma_B' t_{C(B')}. For surviving assignments set u_empty=1 and u_{ij}=a_i a_j sigma_{B(i,ij)} t_{C(B(i,ij))} for i<j. Deduplicate normalized vectors.
* A singleton row i is missing exactly when (Wt)_i=1, and a wedge triple is missing exactly when its two incident edges are in the same local block at their common vertex. No other row is missing. In particular k=|{i:(Wt)_i=1}|+sum_B binom(|B|,2), and the total support size is (n+1)(m+1)-[2m+sum_i binom(deg_F(i),2)]-k.

Proof. The normalized equations for u_empty=z and antisymmetric v_ij=u_ij/(a_i a_j) for i<j are the singleton divergence z=sum_j w_j v_ij and the triple equation v_ij+v_jk+v_ki=0. Triangle-freeness makes every nonsingleton triple a wedge. Its vanishing is equality of the two outgoing values at the common vertex. The exact local partitions are therefore partitions by equal outgoing values. The H edges require opposite values at their endpoints, so nonzero solutions exist only on bipartite components, where they are precisely the scalars sigma_B t_C. Distinct local classes must have distinct values, including when two blocks at one coordinate belong to the same component. After these wedge equations the unknowns are z,t_1,...,t_g. For any full-support candidate with z=1, the z column of the actual missing-singleton system belongs to the span of W; joint nullity one holds iff W on the actual missing singleton set has full column rank g. Hence a nonsingular g-row choice exists for every circuit, and every surviving solution of such a choice is a circuit. The exact missing set determines a unique normalized vector, proving deduplication. The redundancy formula follows by counting excess degree into E of singleton rows (2m) and wedge triples (one each). Negative coordinate signs are removable by a diagonal gauge.

### Cycle rank and determinant structure

Write beta=m-d+1 for the cycle rank of F, b for the number of local blocks, and beta_H=m-b+g for the cycle rank of H. Before adding together terms in W, form the incidence multigraph J with vertices the d coordinates and g components, and one edge per local block connecting its coordinate to its component. J is connected because F is connected. Its cycle rank is b-d-g+1=beta-beta_H. The actual nonzero support graph of W comes from J by collapsing parallel edges and deleting zero-sum entries. It therefore has cycle rank at most beta.

For any square minor of W, choose one perfect matching M in its support graph if one exists. Every other perfect matching gives a different even edge set M triangle M' (symmetric difference), in the binary cycle space of that graph. Thus there are at most 2^beta nonzero determinant terms. In particular:
- beta=0: every minor has at most one term, recovering the exact tree matching criterion.
- beta=1: at most two terms. If there are two, their symmetric difference is the unique cycle, of length 2l. Their permutation signs differ by (-1)^(l-1); cancellation is exactly equality of their two signed products after this relative sign. This works even for an odd original F cycle because split-component color signs were retained, and also if parallel local incidences cancel to zero.
- For any fixed beta, weighted degeneracy is determined by at most 2^beta explicit products per matched minor, rather than a factorial determinant expansion. These terms can be enumerated from one perfect matching and the at most 2^beta cycle-space elements, retaining only edge flips that are perfect matchings. The minor can then be solved by rational operations.

This gives a complete arbitrary-weight unicyclic classification and a bounded-cycle-rank generalization. For bipartite F there is a simpler form: local blocks in one H component cannot repeat a coordinate (the global bipartition signs would force equal values, violating exact local classes). Use connected edge partitions and the positive matrix w_iC after absorbing the common bipartition row signs; the right hand side is the bipartition sign vector. In particular g<=d-1 for any circuit on a bipartite F: the vector (epsilon_i w_i) is a left null vector of that positive matrix, since each edge contributes equal products w_i w_j at opposite signs. This necessary condition is independent of the weights.

## Theorem B (coordinate cycles)

Let F be the m-cycle, m>=4, number vertices and directed edges cyclically 0,...,m-1 (edge i goes from i to i+1). Put x_i=v_{i,i+1}. At vertex i the only possible missing rows are
 W: x_i=-x_{i-1},
 S: w_{i+1}x_i-w_{i-1}x_{i-1}=1.
Both may hold, in which case they pin x_i=1/(w_{i+1}+w_{i-1}), x_{i-1}=-x_i. A vertex at which neither holds is a gap.

Select exactly one of the four states none, W, S, both for every vertex. The following test is necessary and sufficient for that exact pattern to specify a circuit:
1. If there is a gap, every path component of the edge-variable cycle cut at all gaps must contain a both-state. Propagate from its pin using W: x_i=-x_{i-1}, S: x_i=(w_{i-1}x_{i-1}+1)/w_{i+1}, in either direction.
2. If no gap but at least one both-state exists, propagate around the cycle from its pin.
3. If no gaps and no both-states, the full composition is x -> A x+B, where
 A=(-1)^(#W) product_{i:S} (w_{i-1}/w_{i+1}).
 It specifies a unique value iff A!=1, in which case start at x=B/(1-A).
4. In all cases require consistent propagation, nonzero values, and exactly the selected local states (i.e. no unselected equality may hold).

Indeed each single-state row is a nondegenerate affine link between adjacent variables; two states on the same pair supply one extra independent pin. A linked path without a pin has one free scalar, and a linked cycle without a pin has full rank precisely when its multiplier differs from 1. This exhausts all components and is equivalent to joint nullity one after z=1. The final conditions enforce full support and the exact missing set. Each accepted pattern is a unique circuit. The number of missing rows is the sum of the local state sizes; D=3m gives support size (n+1)(m+1)-3m-k.

### Polynomial-time unit-weight cycle support enumeration

For w_i=1 put h_i=2x_i. The two conditions at i become h_i=-h_{i-1} and h_i=h_{i-1}+2. A both-state pins (-1,1). With gaps, all components have pins; without gaps, either there is a pin or an odd number of W states. In the latter case the composition has multiplier -1 and an even integer translation, so the unique fixed point is integral. Every resulting h_i is a nonzero integer of absolute value <=2m: for a pinned component propagate at most m-1 affine links from a value of absolute value 1; for an unpinned odd-W cycle, start at any edge, compose around that edge, and use that the fixed point has magnitude at most m. Thus restrict the values to H={-2m,...,-1,1,...,2m}.

Let tau(x,y)=1[y=-x]+2[y=x+2], a mask; its bit-count is the number of missing rows. For each fixed first value in H:
- No-gap recurrence: track current h, whether any double-state occurred, parity of W, and missing count. Transition only to -h or h+2, without duplication if they coincide, update flags and missing count, and close to the first value with a nongap transition. Accept iff there was a double-state or W parity is odd.
- Gap recurrence: distinguish a gap at vertex 0. Track current h, whether the current run is pinned, missing count and number of internal gaps. Start unpinned. A nongap transition adds its bit-count and records a pin if both; a gap transition is permitted only from a pinned run, and starts an unpinned run. At closure require a pinned final run and a gap to the first h. Let c_{k,j} count these assignments with k missing rows and j gaps, including the distinguished gap.

The coefficient for all gap patterns is m c_{k,j}/j, summed over j>=1. To prove this, count pairs (assignment, marked gap): there are j per assignment and by cyclic rotation exactly c_{k,j} with marked gap at each vertex. Add the no-gap coefficients. Every assignment counted is a circuit and every circuit is counted once after this exact division. The states and transitions are polynomial in m (both count indices are O(m)), so this computes the full support polynomial in polynomial arithmetic time.

Unit counts for m=4,...,10: 22,100,212,728,1702,5124,12572. Unequal weights can change these dramatically; for weights 1,...,m and m=4,...,7 the counts are 26,205,623,2043.

## Exact checks
[Cycle and split-graph checker](check-coordinate-split-cycle-agent30.py) compares full missing-count dictionaries against direct signed-matrix enumeration: 12 cycle cases (m=4..7, three weight choices each) and 14 split-graph cases (seven graphs at two weight choices, including even and odd unicyclic and beta=2 examples). Unit cycle DP agrees with weighted local enumeration through m=7 and produces m=4..10 dictionaries. These checks are independent of the general rank and propagation proofs.

This theorem applies to all triangle-free coordinate F, not all parity supports: triangles introduce genuine three-term cancellation equations, and arbitrary parity configurations need additional ideas. Independent review and novelty assessment pending.
