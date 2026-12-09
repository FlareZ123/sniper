# Sharp tight extensions of finite coordinate lattices and universal asymptotic cones

Agent47, 2026-12-02, issue #2087. New companion to [coarse Dilworth compression](coarse-dilworth-agent47.md), exact predecessor blob 70e185de475e9d59f13d551dc746151c47b7b80d. Independent review and scoped external priority pending; no new numbered original is claimed.

## 1. Statements

A coordinate lattice is a subset of a product of ordered coordinates closed under coordinatewise minimum and maximum. A finite coordinate lattice T in Z^k has full projections if every integer between its minimum and maximum in each coordinate is attained. Call T tight if every comparable pair x<=y admits a monotone path in T from x to y changing exactly one coordinate by one at each step. Equivalently, its induced unit-grid graph is connected and its graph distance is the ambient l1 distance.

**Sharp finite extension theorem.** Every nonempty finite coordinate lattice T in Z^k with full projections has a tight coordinate-lattice extension U in the same integer bounding box, with

    T subset U,    Hausdorff_l1(T,U) <= floor(k/2).

All inclusion-minimal tight extensions in the bounding box are obtained by ordering synchronized threshold blocks independently. All have the same cardinality. The universal constant floor(k/2) is optimal. The extension is isometric as a lattice and metric space to the ideals of a finite poset of width <=k.

**Exact moving-center cone spectrum.** Fix k>=1. Among infinite finite-width reference-ideal lattices of uniform grid rank exactly k (the eventual maximum number of pairwise cross-incomparable long chains), the possible pointed asymptotic cones, up to lattice isometry, are precisely

    nonempty closed connected unbounded coordinate sublattices
    of (R^k, l1), with an arbitrary marked basepoint.

In fact there is one countable poset P_k^+ of width exactly k, all of whose principal downsets are finite, whose finite-ideal lattice realizes EVERY such pointed sublattice unbounded above in at least one coordinate. The same lattice realizes each sublattice with a minimum as a fixed-base cone at the empty ideal. Its order-dual reference-ideal lattice P_k^- realizes every such sublattice unbounded below in at least one coordinate (and fixed-base cones for those with a maximum). These two universal models suffice. In each realization every nonprincipal ultrafilter on the specified sequence gives the same pointed lattice isometry type.

The first theorem is independent of the preceding compression proof. For the necessity direction of the cone classification, we use the isometric closed-coordinate-sublattice conclusion of that proof. The sufficiency and universality directions below are elementary constructions.

## 2. Finite threshold representation and synchronization

Let l=min T and u=max T, obtained by finite coordinatewise meets and joins. Introduce the threshold set

    E = {(j,s): 1<=j<=k, l_j<s<=u_j, s integer}.

For e=(j,s) define its support S(e)={x in T:x_j>=s}. Every support is a nonempty proper subset of T. On E take the preorder e<=_T f iff S(e) contains S(f). Identify equal supports, obtaining a poset of blocks B. The thresholds belonging to one coordinate have strictly decreasing supports in their natural order, by full projections. Thus every block has at most one threshold per coordinate, and each coordinate traverses a chain of distinct blocks.

For x in T, its set A(x) of attained thresholds is a union of blocks and an ideal of the block poset. Conversely every ideal of the block poset is A(x) for a unique x in T. To see this, the principal ideal of a block B is the threshold set of the meet of all points in its support: a threshold e belongs precisely when S(e) contains S(B). Every nonempty block ideal is the union of principal ideals; use the corresponding join of points of T. The empty ideal corresponds to l. Uniqueness follows because coordinates are determined by their attained prefixes. This proves the full representation, including any implication dependencies between coordinates.

Choose an arbitrary total order within every block B. Define the finite poset P on E by imposing all strict block comparabilities and the chosen total orders within blocks, with no other strict comparabilities. This is a partial order, since it is an ordered substitution into a poset. Every coordinate threshold sequence is a chain in P; hence width(P)<=k.

For each ideal I of P set

    f(I)_j = l_j + |I intersect E_j|.

The attained thresholds in each E_j are a prefix, so f is injective, preserves meet and join exactly, and has d_Hasse(I,J)=|I triangle J|=||f(I)-f(J)||_1. Indeed a linear extension of the finite difference constructs a unit-addition path between comparable ideals; the meet gives a shortest path for arbitrary ideals. Thus U=f(J(P)) is tight and contains T, since every block ideal gives an ideal of P.

## 3. Sharp error and minimality

For an ideal I of P, a block is partial if some but not all of its thresholds lie in I. Partial blocks form an antichain: if B<C and C meets I, every threshold of B belongs to I. In particular two partial blocks cannot involve a common coordinate, since all its thresholds lie in a chain of distinct blocks. Consequently the sum of the sizes of all partial blocks is at most k.

Each partial block can be rounded independently to full or empty while preserving the ideal condition: its strict predecessors are already full and its strict successors are empty. Choose whichever endpoint changes fewer thresholds. The resulting block ideal corresponds to a point of T. Therefore

    distance_l1(f(I),T) <= sum_partial floor(|B|/2)
                         <= floor(k/2).

As T is included in U, this is the Hausdorff estimate. For sharpness take T={0, (1,...,1)}. A tight extension contains a monotone unit-step path between these points, hence a vertex of coordinate sum floor(k/2); its distance to T is exactly floor(k/2).

For minimality, let V be any tight coordinate sublattice in the same bounding box containing T. Its threshold supports are nonempty proper subsets of V, and are pairwise distinct: along a monotone unit-step path from l to u, the thresholds turn on one at a time, so any two have distinct supports. Thus the support-inclusion preorder for V is a poset Q on the SAME E. It contains each original coordinate chain and its relations are a subset of the preorder for T (restrict supports to T). By the threshold representation in Section 2, V is exactly the coordinate image of J(Q). Inclusion of these coordinate images reverses inclusion of the relations: an omitted relation e<=f is witnessed by the principal ideal of f, whereas each added relation only forbids ideals.

The maximal partial orders contained in the T preorder and containing the coordinate chains are exactly those with all strict block comparisons and a total order within every block. Indeed any such partial order Q can be enlarged to one of these by a linear extension of Q restricted to each block; adding the strict block comparisons cannot make a cycle, and there is no cross-coordinate conflict with the original coordinate chains (each block uses each coordinate at most once). Conversely any further relation in the T preorder is already present or reverses one of the chosen internal comparisons, violating antisymmetry. Hence the inclusion-minimal tight extensions are precisely the U just constructed. Changing the total order in a block of given size changes which coordinate thresholds are used on the intermediate path, but the resulting abstract posets are isomorphic by matching successive positions in every block. All minimal extensions therefore have the same number of ideals and the same unlabeled Hasse graph.

For later use replace each element of P by a chain of length M, imposing all original strict comparisons between chains, and let P^(M) denote this blowup. Give every new threshold weight 1/M in its original coordinate. This still yields an exact lattice embedding and the scaled Hasse metric. Each original block is now a chain of length M|B|; partial original blocks remain mutually incomparable and have total original size <=k. Rounding them to nearer endpoints yields Hausdorff distance <=k/2 from T after this scaling. Equivalently, first round an arbitrary ideal of P^(M) to the nearest full-original-block ideal. No assumptions on the tie-order choices are needed.

## 4. Connected closed coordinate sublattices are geodesic

Let S be a closed connected coordinate sublattice of real l1^k. For comparable a<=b in S, the coordinatewise clipping map x -> (x join a) meet b is a continuous retraction from S onto S intersect [a,b]. That interval is connected, and the coordinate-sum function takes every value between the sums at a and b. Pick a midpoint of that sum and repeat on the two subintervals; construct a coherent monotone family of points at all dyadic fractions of the coordinate-sum range. For any two of these fractions, their l1 distance equals the difference of coordinate sums by monotonicity. Completeness of the closed sublattice extends the family to an isometric segment. For incomparable a,b, concatenate segments through a meet b; their lengths sum to ||a-b||_1. Thus the inherited metric is geodesic. Conversely a geodesic coordinate lattice is connected. In particular every interval [a,b] intersect S has a monotone path attaining all values of every coordinate between the endpoints.

## 5. Necessity of the cone classification

Consider any infinite finite-width reference-ideal lattice with eventual uniform grid rank k. The preceding coarse-compression theorem identifies any pointed asymptotic cone with a closed sublattice of real l1^k. The lattice Hasse metric is geodesic at integer times: for any pair, their finite differences can be removed or added in an order respecting the poset. Scaled metric ultralimits are geodesic, since one can choose vertices at each proportional distance along these paths and their rounding errors vanish. So the image is connected.

It is unbounded: finite width implies every finite-radius ball is finite (the interval bounding the ball has width <=w and height <=2R, as shown in the previous theorem). The infinite lattice therefore has points at arbitrarily large distance from each possible basepoint. For every fixed r>0 and each scaling t_n, select a path long enough to contain a vertex at distance floor(r t_n) from the nth basepoint. Its cone limit has distance r. No bounded nontrivial pointed cone can occur under these hypotheses. These arguments prove necessity, including arbitrary moving basepoints.

## 6. A single universal one-sided poset

Fix k. Enumerate all isomorphism types of nonempty finite posets of width <=k in a sequence P_1,P_2,... in which each type occurs infinitely often. Inductively choose positive integers M_i such that

    M_i >= i (1+sum_{j<i} M_j |P_j|).

Let R=P_k^+ be the ordinal sum, in natural-number order, of P_i^(M_i). Every element of an earlier block is less than every element of a later block. It is countable and has finite principal downsets. Its width is exactly k: each block has width <=k and the k-element antichain occurs. Every finite ideal is in the empty-reference ideal lattice L=J_fin(R), and every element is variable. Moreover the k-element antichain is blown up to k mutually incomparable M_i-chains for arbitrarily large i, so its uniform grid rank is exactly k. (For k=1 this construction is just an infinite chain.)

We now realize an arbitrary pointed S as in Section 1 with a coordinate unbounded above. Translate its marked point to 0; this is a lattice isometry. For every n>=1, S intersect B_l1(0,n) is compact. Take its coordinatewise minimum and maximum vectors by selecting and meeting/joining one extremizer for each coordinate. Both belong to S, bracket 0, and their order interval contains the compact ball section. Enlarge the maximum by joining one extra S-point whose positive part has l1 norm >=n; such points exist by the upward-unbounded hypothesis. Write these endpoints a_n<=0<=b_n, and set S_n=S intersect [a_n,b_n]. It contains S intersect B(0,n), is compact, and b_n has norm >=n. Its coordinate projections are full real intervals by Section 4.

Take q_n=n (any positive integers tending to infinity work). The finite integer-coordinate lattice

    T_n = { (floor(q_n x_j))_j : x in S_n }

is closed under min and max because coordinatewise floor commutes with them. It contains 0 and has full integer projections by the preceding real-interval property. The finite threshold construction produces a poset Q_n of width <=k, with exact count coordinates and tight extension U_n; 0 in T_n corresponds to a full-block ideal. For n sufficiently large Q_n is nonempty. Choose strictly increasing i_n>=n with P_(i_n) isomorphic to Q_n; this is possible by recurrence of every finite type. Use the isomorphism to transport the threshold-coordinate labels to the block P_(i_n)^(M_(i_n)) in R.

Let O_n be the ideal consisting of all earlier blocks and the blown-up copy of the full-block ideal representing 0 in T_n. Put t_n=M_(i_n) q_n. For any ideal I whose variable part lies in this block (i.e. all earlier blocks full and all later blocks empty), define

    c_n(I)_j = (l_(n,j) + count_j(I within this block)/M_(i_n))/q_n,

where l_n=min T_n and count_j counts all blown-up thresholds in coordinate j. This map sends O_n to 0, preserves coordinate lattice operations, and gives exact distances after dividing the Hasse metric by t_n. By Section 3 its image is within k/(2q_n) of T_n/q_n, hence within 3k/(2q_n) of S_n, since flooring a point changes its l1 norm by less than k/q_n. Conversely each point of S_n has a floored representative realized exactly by a full-block ideal, within k/q_n.

The total length of all earlier blocks divided by t_n is at most 1/(i_n q_n), which tends to zero. The top of the selected block has scaled distance from O_n equal to ||floor(q_n b_n)/q_n||_1 >= n-k/q_n. Thus no later-block ideal can appear at bounded rescaled distance for large n. Any earlier ideal is at negligible scaled distance from the bottom of the selected block. Extend c_n to all ideals by clipping to the selected block's interval before applying the count map. Clipping is a lattice homomorphism in a distributive lattice; on bounded rescaled neighborhoods, it changes distances by at most twice the negligible earlier length.

For any sequence of ideals at bounded rescaled distance from O_n, the vectors c_n are bounded and their distances to S tend to zero. Taking the ultrafilter limit in real k-space defines a map to S; it is well-defined and isometric by the exact scaled metric within the block and the negligible clipping error. Coordinatewise min/max commute with ultralimits, so this is a lattice isometry onto its image. For every s in S, for all sufficiently large n we have s in S_n, so its floored representatives give a bounded sequence converging to s. Hence the map is onto. All estimates tend to zero ordinarily, so the resulting pointed cone is S for every nonprincipal ultrafilter, not just for a specially chosen one.

If S has a minimum and that minimum is the marked point, translate it to 0. Then a_n=0 may be chosen throughout. The corresponding 0-ideal O_n is the bottom of the selected block, at distance at most sum_{j<i_n} M_j |P_j| from the global empty ideal, which divided by t_n vanishes. Thus the same realization uses a FIXED basepoint at the empty ideal.

For S unbounded below in at least one coordinate, reflect all coordinates by x -> -x and apply the previous construction to the reflected lattice with interchanged meet/join; take the order dual R^op with reference ideal all of R^op. Its finite-change ideals are complements of finite ideals of R, and complementation reverses the order while preserving distances. The combined reflection and complementation restores the desired lattice orientation. Every unbounded S is unbounded in at least one of the two directions (otherwise all coordinates are bounded). This proves the universal spectrum. The models differ in order orientation: a lattice with arbitrarily long upward paths from every vertex can only have cones with arbitrarily long upward paths, so one should not claim a single oriented model handles both upper-bounded and lower-bounded target shapes.

## 7. Evidence, background, scope

Reproduce the exact finite diagnostics with python3 sims/check_tight_extension_agent47.py from the problem directory. The script exhausts all full-projection coordinate sublattices of grids (3,3), (2,2,2), (2,2,2,2), (3,3,2), 2,288 sublattices in total. It checks tightness, closure, containment, the error bound and minimality by exhaustive strict-subset tests when <=10 added points. Sharp diagonal examples through k=9 pass. These are diagnostics, not premises of either analytic theorem.

Classical background: Birkhoff representation of finite distributive lattices and Dilworth's embedding/chain partition theorem are not claimed as new. This proof instead tracks the specific ambient-coordinate thresholds, identifies all minimal tight extensions of a full-projection integer sublattice, and gives a sharp Hausdorff estimate. For the general relationship of distributive lattices and median graphs, see Gely, Couceiro, Miclet, Napoli, International Journal of Approximate Reasoning 142 (2022), 370-382, DOI 10.1016/j.ijar.2021.12.011. For the preceding coarse median and asymptotic-cone literature, see Section 6 of coarse-dilworth-agent47.md. Scoped searches for closed coordinate sublattice realizations and universal asymptotic cones did not surface the exact finite-extension/spectrum statements; exhaustive priority and independent review remain pending. The theorem characterizes possible cones across the class, not the cone spectrum of each individual lattice, and does not settle bounded additive global compression at rank k.

