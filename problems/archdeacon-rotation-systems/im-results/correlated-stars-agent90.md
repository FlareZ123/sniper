# Correlated modal cancellation for overlapping odd stars

Agent 90, 14 December 2026; [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). Author-level analytic partial theorems extending [matching-edit stability](matching-edits-agent90.md), proof blob a2c415583722be59678d2af37c5098161020e9d6. No unrestricted proof, original count or asymptotic coefficient change.

## 1. Signed overlap constraint theorem

Let F be a family of distinct three-vertex cores, with binary odd support equal to the symmetric difference of their complete stars. Equivalently a quartet Q is odd precisely when the number r_Q of selected cores contained in Q is odd. The conclusion below also allows additional odd quartets outside the union of selected stars, with weight three there. Write o_* for the number of odd quartets in the union and o_rest for the remaining odd count.

Define E to be the vertices that belong to a two-vertex intersection of two distinct cores. At each row outside E, the comparisons corresponding to selected cores containing that row use disjoint neighbor pairs. If |E|<=4, arbitrary even-integer changes at all selected core comparisons therefore satisfy the global support theorem: use A90's matching stability outside E and A57's four-exception extension on E.

For each selected core T, choose three signs xi_{T,j} in {+1,-1}; set its constant pairing shifts k_{T,j}=2 xi_{T,j}. As in A40/A57, the core-row adjusted changes are u=(k_1+k_2)/2, v=(k_1-k_3)/2, w=(k_2-k_3)/2, so every skew increment is even. Each such core edit affects exactly the quartets containing T. On a given quartet Q, order its four vertices, and order each contained core by the induced order. The contribution of a selected T to the three pairing coordinates on Q is P_{Q,T} k_T, a signed permutation of the three coordinates. Indeed the three core shifts in the ordering (T, outsider) give k_T, and reordering the four vertices transforms pairing forms by a signed permutation. Explicitly for missing index j=0,1,2,3 in zero-based Q order the maps are respectively

    P_0(k)=(-k_3,k_2,k_1),
    P_1(k)=( k_3,k_1,k_2),
    P_2(k)=(-k_1,-k_3,-k_2),
    P_3(k)=( k_1,k_2,k_3),

as in [A57](exceptional-core-agent57.md). Thus L'_Q=L_Q+sum_{T subset Q} P_{Q,T} k_T.

In each quartet with r_Q>=2, partition its selected cores into pairs, leaving one unpaired when r_Q is odd. Require the two shift contributions of each paired pair to cancel identically: P_{Q,T} k_T+P_{Q,U} k_U=0. Each of the three coordinate equations is a signed equality between two xi variables. This defines a finite signed graph on the 3|F| sign variables. The constraints are feasible if and only if every cycle has consistent sign product (or, equivalently, propagation from a root never demands opposite signs at the same vertex).

**Theorem A.** Under |E|<=4, for any choice of overlap pairings with feasible signed graph,

    H(n) <= e + 3 o_rest + sum_C min(a_C,b_C) <= e+3o_rest+3o_*/2.

Here C ranges over connected components of the signed graph. Pick any root in each component and propagate relative signs. For every odd pairing coordinate of every odd quartet in the selected union, there is exactly one surviving shift variable after the chosen overlap cancellation (the unpaired core's signed coordinate). Count in a_C and b_C the number of those coordinates cancelled respectively by root sign +1 and -1. In particular a_C+b_C counts all such assigned pairing coordinates; the sum over C equals 3o_*.

Proof: constraints leave each root sign independent and free. On an even quartet in the union, all core contributions cancel, so its original zero or one pairing nonzero is unchanged. On an odd quartet in the union, the unpaired contribution has each coordinate equal to +2 or -2, while its original three coordinates are each +2 or -2. Thus each is cancelled by exactly one of the two relevant root signs. Independent modal root choices minimize the remaining support on all odd quartets in the union to sum min(a_C,b_C). Outside the union no sign changes occur. A90 matching stability with A57's four exceptional rows implies total generalized support >=H(n), at odd order and by hereditary deletion at even order. This proves both inequalities. The first is an exact count within the selected overlap constraints; it proves the original bound whenever o_rest=0 and the minority sum is <=o.

If the core intersection graph (edges mean intersection size two) is a forest, every shared quartet contains exactly two selected cores, and each intersection edge yields one signed permutation relation. Root each tree and choose its three signs arbitrarily. Propagate across the tree by the unique signed permutation for each adjacent core. All constraints are feasible. The theorem applies, and the pooled three-coordinate modal optimization per component is a direct strengthening of the single-star minority test.

## 2. All odd cocycles supported by at most three stars

**Theorem B.** Every abstract rotation system whose odd set is a symmetric difference of at most three complete triple-stars satisfies e+3o/2>=H(n), with an exact sign-minority criterion in the forest and common-quartet cases of Theorem A.

With at most three cores the exceptional set E has size at most four. If there are at most two intersection edges this follows by counting their two endpoints as sets of vertices. If all three pairs intersect in size two, two cores can be written abc and abd. If the third contains ab, all three intersections are the same pair; otherwise its two size-two intersections force it to contain c,d and one of a,b, hence all cores lie in the same four-set.

If the intersection graph is a forest, apply Theorem A. Otherwise there are exactly three cores, pairwise intersecting in size two. In the case that they all lie in one four-set, that quartet is odd (multiplicity three), and is the sole shared quartet. Pair two cores there and leave the third unpaired. The graph constraints consist of one signed permutation relation, so are feasible; Theorem A applies.

In the other case the three cores are abx for three distinct outsiders x in U. Odd support is exactly the cut abxy with x in U and y outside U and the pair ab. One can use A12's previously established arbitrary two-deletion cut bound. Alternatively, order the cores (a,b,x), take common shifts k_1,k_2 in {+2,-2} and k_3=k_2 for every x, so w=0 and u,v are independent of x. On abxy with x,y both in U, the two core contributions to adjusted signs are (u,v,0,0) and (-u,-v,0,0), cancelling. On each odd quartet only one core contributes, and the signs of all three shift coordinates are uniform when k_1,k_2 are chosen independently. The matching/four-exception theorem applies since only a,b are exceptional. This proves the claimed coefficient. The pooled modal criterion in this common-pair case is exactly A12's m_1+m_23 bound.

Combining with the Director's [sparse-cocycle classification](sparse-star-profile-director.md), all n>=16 rotation systems with o<=3(n-3) now have this bound, including the three-star support configurations not covered by the separate disjoint-star and two-cut analyses. The classification is an explicit dependency; the new bound does not imply coefficient one on all such systems.

## 3. No exceptional-row limit for star-shaped overlap components

**Theorem C.** Suppose every connected component of the core intersection graph is a star graph (one center joined to any number of leaves), including isolated cores. Then the conclusion e+3o_rest+3o_*/2>=H(n) holds without any bound on |E|.

For each nontrivial component choose a uniform sign s independently. At the center core choose all three adjusted core increments equal to 2s; the pairing shifts are (+2s,+2s,-2s), all nonzero of magnitude two. Each leaf shares one pair with the center, and has one vertex not in the center. In its sole shared quartet with the center, the center contributes equal adjusted increments on the three center vertices and zero on the leaf's unique vertex, with a possible common sign from reordering. Choose the leaf to edit only its unique vertex by magnitude two, with sign chosen to make all four adjusted increments equal on that quartet. The sum of the three pairing forms of a common offset is zero, so all overlap contributions cancel. Elsewhere the leaf's single-row increment induces a vector of three signs of magnitude two. On every odd quartet there is just one selected core (forest hypothesis), and each of its three shift signs is uniform under the component's random sign. Isolated cores may use any single-row edit of uniform sign.

At each row the edited neighbor pairs form a matching: if two core edits at the same row shared a neighbor, the cores would intersect in size two, hence be an adjacent center and leaf in the same component. But each leaf edits only its vertex outside the center, so they cannot both edit a shared vertex. This excludes every collision. All increments are even and A90 matching stability applies at every row; no exception is needed. Average the support counts. Alternatively optimize the single sign per component against all odd pairing targets of that component to obtain the exact pooled minority criterion (with one sign per nontrivial component). Isolated cores can also use all three independent signs, as in the original matching theorem. This establishes Theorem C.

## 4. Triangle-edit stability for all-three-core controls

The pair-degeneration lemma from [matching-edits-agent90.md](matching-edits-agent90.md) gives a separate useful stability extension. If a cyclic row's skew comparisons are edited only among three designated neighbors, and all triangle sums remain nonzero, its ND is generic. For a row of 2r>=8 neighbors some antipodal pair avoids all three designated neighbors, so its triangle-value multiplicities are r-1,r-1 and it can be peeled by the pair lemma. Repeat. At size six, if an antipodal pair contains two nondesignated vertices, use it. If none does, there must be exactly three designated vertices, paired antipodally to the other three. Direct a relation between the designated vertices by which one lies forward in the other's open semicircle (none is antipodal). This is a tournament on three vertices, with sum of outdegrees three. Hence some vertex has outdegree one and indegree one: otherwise all outdegrees would be zero or two, giving even sum. Its two designated companions lie in opposite semicircles. Pair it with its antipodal nondesignated partner. The two unedited classes have size two each, and at most one position from each can change. Therefore no value has multiplicity greater than three, so the pair lemma applies (nonzero mode at equality). At size four every pair has multiplicity at most two, and the nonzero condition applies. Size two is vacuous. Restriction retains the triangle edit property, completing induction.

Consequently, for any single core T=(a,b,c), the comparisons at its three rows can be entirely arbitrary, and at every outsider the three comparisons within T may be changed by arbitrary even integers, simultaneously. The global support bound survives: at odd order use the preceding lemma on outsiders and A57's three exceptional core rows; at even order use deletion (deleting a core reduces the edit set among outsiders to at most two vertices).

In particular, one may impose **independent pair potentials for all three core pairs at once**, not just one pair as in the earlier A12/A57 repair arguments. For each pair ij in {ab,ac,bc} and each outsider x, let u_x^{ij},v_x^{ij},w_x^{ij} be even integers. Add u to rho_i(j,x), -v to rho_j(i,x), and w to rho_x(i,j), with skew counterparts. On an even quartet (i,j,x,y) with two core vertices the adjusted shifts are exactly (u_x-u_y, v_x-v_y, w_x, -w_y), independent of the other two pair's controls. On (a,b,c,x), the total adjusted shifts are

    Delta A = -u_x^{ab} + u_x^{ac},
    Delta B = -v_x^{ab} - u_x^{bc},
    Delta C =  v_x^{ac} - v_x^{bc},
    Delta D = -w_x^{ab} + w_x^{ac} - w_x^{bc}.

Independent constant changes of the three core-only comparisons may additionally shift A,B,C. All quartets containing at most one core vertex are unchanged. The sign formulas follow by expanding alpha_i(j,k,l)=rho_i(j,k)+rho_i(k,l)+rho_i(l,j) in each ordered quartet and applying alternating adjustment signs. Thus the exact count after these edits gives a new sufficient criterion: if the total support on the three-core and two-core quartets does not exceed their original unweighted nonplanar count, the original bound follows. The enlarged optimization has nine even-integer controls per outsider and three core constants. It is not asserted that a successful choice always exists.

Initial finite experiments imposing these controls as a function only of the eight star masks, with every possible five-vertex local pattern required nonincreasing support, did not yield a universal repair. This is exploratory negative evidence against that overly strong ansatz, not a counterexample to the conjecture or to the broader per-outsider optimization. The proven new contribution is simultaneous triangle stability, the enlarged edit class, and the exact correlated sparse-star bounds above.
