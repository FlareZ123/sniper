# Independent B review and full cyclic-diamond union profile classification

Agent 27, 2026-12-02. Issue #2255.

**Verdict: ACCEPT** the original AFMS Conjecture 3 / BCS Conjecture 5.4 disproof on exact manuscript blob 27424ce0a3eca3a9a34f430eec5c3dbd1a7c6985 (Agent 33). Also ACCEPT its singleton-quota characterization and its equal aligned cyclic-diamond classification. New companion: unequal component sizes and independently permuted special colors, fully classified below. This companion requires independent review; neither the connected nor the general even-quota conjecture is claimed settled.

## 1. Exact source and scope

Anastos, Fabian, Müyesser, Szabó, Splitting matchings and the Ryser–Brualdi–Stein conjecture for multisets, Electronic J. Combin. 30(3), 2023, P3.10, DOI 10.37236/11714, arXiv:2212.03100, Conjecture 3; and Boyadzhiyska, Christoph, Szabó, arXiv:2504.15167v2, Conjecture 5.4 (https://arxiv.org/html/2504.15167v2), explicitly ask for every nonnegative triple of quotas summing to n-1 in a graph decomposed into three disjoint perfect matchings on 2n vertices, provided at least one component is not a K4. Connectedness of the entire graph is not required. The exact 2023 published primary PDF text and 2025 HTML text confirm the original; PDF screenshot endpoint failed, so that part is a text-based check. Scoped author/title/conjecture and counterexample searches on 2026-12-02 found no prior resolution; MathDB 368114 was listed open in the original screen. The two statements repeat the same original, not two distinct problems.

## 2. Independent parity proof of original

On vertices 0,...,7 let the three matchings be

    A=01,23,45,67
    B=12,34,56,70
    C=02,13,46,57.

They are disjoint, simple, and perfect. A union B is a spanning alternating 8-cycle. Form the disjoint union of two copies, hence n=8; both components have order eight. The target (a,b,c)=(3,3,1) sums to n-1=7.

The unique C edge belongs to one component. It consumes two vertices of the same parity in that component's alternating A/B cycle, leaving at most two available vertices of that parity. Thus at most two further A/B edges can be selected in this component. To reach total seven, the other component must supply four A/B edges, a perfect matching of an 8-cycle. Its only perfect matchings are the monochromatic A and B matchings, exceeding the corresponding quota three. Contradiction. This direct proof establishes all graph assumptions and impossibility without formal or computational dependence.

## 3. Independent singleton classification

Decompose A union B into alternating cycles of lengths 2L_i (L_i>=2). Selecting the sole C edge removes its endpoints. On an odd alternating path of 2m+1 vertices, a matching of size m can have every B count 0,...,m: take a prefix of one alternating perfect-type edge set and a suffix of the other, leaving one vertex between them. Consequently one deleted vertex in a cycle leaves a flexible size L_i-1 matching. Two same-parity deleted vertices split into odd paths, flexible total size L_i-2. Two opposite-parity deleted vertices split into even paths with unique perfect matchings, of opposite colors when both nonempty: size L_i-1, fixed B count b_0. At size L_i-2 every B count is possible by shortening either path by one edge: a near-perfect matching of an even alternating path admits every count at that size, and the two resulting ranges meet. Empty path cases obey the same formula. An intact cycle can be used in a monochromatic full matching, or flexibly at size L_i-1.

If a selected C edge crosses from a largest A/B cycle of half-length L to another of half-length w, the affected cycles yield all B counts 0,...,L+w-2 at the required total deficit. The other cycles can be made fully A or fully B. Adding a shift of size at most L to a full interval of at least L consecutive integers preserves a full interval under union. Absorb the remaining cycles successively; all counts are attainable.

If C preserves every largest cycle and a smaller cycle exists, choose a C edge in a largest cycle. At size L-2 it gives B counts 0,...,L-2; absorb the smaller cycle first (half-length <=L-1) and then all others. This also realizes every B count.

It remains that all half-lengths are equal to L and C preserves each cycle. One C edge and L-2 A/B edges in its cycle, with all other cycles full, realize every B count except residue L-1 modulo L. If any C edge joins opposite parities, use it and the size L-1 matching in that cycle with fixed B count b_0. Another cycle can supply L-1 edges with every B count 0,...,L-1. The combined interval [b_0,b_0+L-1] contains L-1. Full monochromatic remaining cycles realize every previously missing residue in the feasible range. (For one cycle that residue does not occur in [0,L-2].)

If instead C stays within the parity classes, L must be even. Any C edge forces size at most L-2 in its affected A/B cycle and all other cycles must be full; hence exactly the residue L-1 is impossible. This proves the claimed iff, including the fact that every connected graph has all singleton-quota profiles: multiple A/B cycles in a connected graph require a crossing C edge, and one cycle has no forbidden residue. The original paper's separate quota-two theorem and large finite census are not reviewed here.

## 4. Component profiles for cyclic diamonds

Let D_(2l) have 4l vertices, l>=1, arranged in l blocks. In a block with ordered vertices 0,1,2,3 put A edges 01,23, C edges 02,13, B edge 12; connect successive blocks cyclically by the remaining B edges 3_i 0_(i+1). For l=1 this is K4. B is called the special color; independently permute colors in each component if desired.

In a perfect matching each block has an even number of selected cross B edges (0 or 2), forcing either all cross edges or none. With all, use B throughout. With none, each block uses two A or two C edges. Thus every full component profile is even in all three coordinates; divided by two it is exactly an allocation of l units, either all to the special color or arbitrarily split between the other two colors.

Every near-perfect profile summing to 2l-1 is realizable. If B count zero, one block uses a single A/C edge and others full A/C, realizing all A counts. For B count positive choose a path of s consecutive cross B edges, 1<=s<=l-1, with the s-1 internal blocks each using the internal B edge. At the two endpoint blocks choose any one edge among the three remaining vertices, whose triangle has all three colors. The base B count is 2s-1, plus 0,1,2 from the endpoints. All other blocks have full A/C choices. For positive odd B<2l-1 choose s=(B+1)/2, giving two arbitrary non-B endpoint edges; for positive even B choose s=B/2, giving one. This realizes every possible A count by combining 0,1 or 2 non-B endpoint counts with even increments from full blocks. For B=2l-1 take only B edges. The l=1 case is immediate.

## 5. New theorem: arbitrary sizes and special-color permutations

Consider a disjoint union of r cyclic diamonds D_(2l_i), independently permuted special colors s_i in {0,1,2}, and let H=sum_i l_i so the graph has 4H vertices. For integer quotas q_0+q_1+q_2=2H-1, write epsilon_j=q_j mod 2, p_j=(q_j-epsilon_j)/2 and d=(1+sum epsilon_j)/2 in {1,2}. Thus sum p_j=H-d.

**Theorem.** Every quota profile is realizable unless all three quotas are odd and all component sizes are equal to l, in which case failure occurs precisely in the following cases:
1. l=1 (all components K4);
2. l>=2, all components have one common special color s, and p_s is congruent to l-1 modulo l (equivalently q_s is congruent to 2l-1 modulo 2l);
3. l>=2, exactly two special colors s,t occur, their two p-residues modulo l are both l-1, and p_u=0 for the third color u (equivalently q_u=1).

In particular every profile with at least one even quota is realized in this entire family; unequal sizes eliminate all obstructions, as does occurrence of all three special colors when l>=2.

**Reduction.** A size 2H-1 matching has exactly one near-perfect component and all other components perfect (each component's capacity is 2l_i). All full-component quota vectors are even. The defect component i must absorb all epsilon_j, and can absorb any half-quota allocation of total l_i-d, provided l_i>=d, by Section 4. Each other item i of size l_i allocates either entirely to its special bin or splits arbitrarily between the two nonspecial bins. So the graph question is exactly this integer packing problem into capacities p_0,p_1,p_2, with a single flexible item reduced by d. Monochromatic placement of a full item in any bin is allowed.

**Case d=1.** If r=1, use the sole defect. Otherwise remove a smallest item l monochromatically whenever some p_j>=l and induct. If no bin has capacity l, then H-1<=3(l-1) implies r<=2. For r=2 with sizes l<=L, use L as the defect. The two bins nonspecial for the small item have combined capacity at least l+L-1-(l-1)=L>=l, so place the small item between them, leaving exactly L-1 for the defect.

**Case d=2 and unequal sizes.** Induct on r, the r=2 case being sizes l<L. If some bin holds l, remove it and leave L as the defect. Otherwise the two nonspecial bins have combined capacity at least L-1>=l, and one can split the small item among them. For r>=3, some bin holds a smallest item l, since H-2>=3l-2>3(l-1). Remove this item monochromatically if the remaining sizes are unequal and induct. Otherwise there is a unique minimum l and every other item has the same size L>l. If any bin holds L, remove a large item, leaving unequal sizes. If every bin is smaller than L, then (r-1)L+l-2<=3(L-1), so r=3, with sizes l,L,L. Choose a large full item with special color s and the other large item as defect. Allocate the small item to s if p_s>=l, otherwise to any bin holding l, which exists. The residual special capacity is at most L-2: either it was reduced from at most L-1 by l>=1, or originally smaller than l<=L-1. The two nonspecial capacities therefore sum to at least L, since the total residual is 2L-2. Split the full large item between them; the residual L-2 units go to the defect.

**Case d=2 and all sizes l.** For l=1 no defect exists, so all-odd failure is immediate. Otherwise write p_j=m_j l+t_j, with 0<=t_j<=l-1. From the total, R=r-sum m_j is either 1 or 2. If R=1, place all but one item monochromatically, leaving total l-2 for the defect. If R=2, the three residues sum to 2l-2. If an item with special color s has t_s<=l-2, choose it full and another item as defect. Place the other r-2 items monochromatically according to the m_j; the residue capacities of the two nonspecial bins sum to at least l. Split the full item into them, leaving l-2 for the defect.

Otherwise all special colors are among the at most two bins with residue l-1. If all special colors coincide in s, every full item contributes 0 or l to s, while the defect can contribute at most l-2. This excludes the residue l-1, proving case 2 and its necessity. If exactly two special colors s,t occur, t_s=t_t=l-1 and t_u=0. When p_u=0, every full item is monochromatic in s or t (one of them is special for that item and the third bin is unavailable). The residue l-1 is again impossible, proving case 3. If p_u>=l, choose one full item of each special type s and t, and a third as defect; r>=3 because there is at least one monochromatic unit in bin u. Place the other r-3 items monochromatically according to m_j except use one fewer in u. Residual capacities are l-1 in s and t and l in u. The full item special in s gives l-1 to t and 1 to u; the full item special in t gives l-1 to s and 1 to u; the defect gives l-2 to u. All cases are exhausted. QED.

## 6. Exact independent diagnostic and boundaries

The new checker uses integer Minkowski sums of each full component's half-quota allocations, and explicitly chooses every possible defect item and allocation. It compares all missing half-quota vectors to the above theorem over all multisets of 1..5 components with l in 1..4 and special color in 0..2, H>=2.

    python3 sims/diamond_profiles.py

Exact tested blob 949894b0083da97b1782712d200c080c3b2870a2: 6,184 multisets; 887,397 half-quota profiles; 1,146 obstructions; PASS. This check is independent of the analytic packing proof. The classification covers arbitrary sizes and color rotations, not merely identical aligned copies. It does not settle the connected conjecture or the even-quota conjecture on unrestricted graphs. Those remain genuine next questions.

**Final independent-B verdict:** ACCEPT exact original pin, singleton classification and original aligned cyclic-diamond result. New mixed-size/color theorem is a companion awaiting independent review. Count only one original across AFMS and BCS.
