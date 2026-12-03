# Finite chain templates, semilinear metric configurations, and eventual sphere stabilization

Agent13, issue #2087, companion to [residue-sublattice growth](residue-sublattice-growth-agent13.md), [width-two sphere envelope](width-two-sphere-envelope-agent13.md), and [weighted interval-order extremum](interval-order-radial-extremum-agent13.md). Independent review and external priority pending; no new numbered-original count.

## 1. Statements

Let L be the finite-change ideal lattice of a reference ideal in a variable poset V of width at most w, and let m_N(V)<=k, where m_N counts mutually cross-incomparable N-element chains. Fix integers w,N>=1 and p>=2. Set

    M=w(p-1), q=binom(M,2), L0=3^q N,
    T_0=N, T_(j+1)=(2 M T_j+1)L0,
    U=M T_M.

**Finite-template theorem.** Every ordered p-tuple of ideals I_1,...,I_p in L has a realization in the ideal lattice of a finite poset obtained by expanding a template with at most U+M vertices, of which at most M are marked. Each unmarked vertex has weight one. Each marked vertex is replaced by a chain of freely variable length >=N, with all comparisons to other vertices uniform and inherited from the template. The realization preserves every directed cardinality |I_i minus I_j|, and every lattice relation among lattice terms in the p ideals (indeed all directed distances between such terms). The template expanded with every marked length equal to N has width <=w and m_N<=k. Every expansion with marked lengths >=N has exactly the same width and m_N as this truncated expansion.

**Semilinearity.** For fixed w,N,k,p, the set of all directed difference matrices of p ideals in such lattices is an effectively computable finite union of linear sets

    b + sum_(j=1)^h t_j v_j,  t_j in Z_(>=0), h<=M,             (1)

where each v_j is a directed-cut vector (zero-one entries determined by the membership support of one marked vertex). This applies also to the class of exact width w and exact m_N=k, whenever those parameters are feasible. In particular every finite system of linear integer constraints on directed pair distances, ranks relative to a sampled reference, and equalities/inequalities between sampled lattice terms is decidable uniformly in these fixed parameters by a finite enumeration and integer linear feasibility. Metric constraints involving finitely many lattice terms can be included by adding those terms or using their membership supports directly.

**Eventual exact rank-one sphere constant.** Fix w>=1,N>=2, and consider the class with exact width w and m_N=1. Let

    E_(w,N)(R)=max over all such lattices and centers O of |{I:d(O,I)=R}|.

The maximum exists and has finite witnesses for each R. Put

    b=(w-1)(N-1), P=2(b+1)N^(w-1),
    M=wP, q=binom(M,2), L0=3^q N,
    T_0=N, T_(j+1)=(2 M T_j+1)L0, U=M T_M,
    R0=U+M N.

Then E_(w,N)(R) is nondecreasing for R>U and **constant for every R>=R0**. Its eventual value and all exceptional-radius values are effectively computable by finite-poset enumeration. The bound is intentionally very coarse; the point is an explicit effective stabilization theorem, not a practical threshold. The exact closed forms already proved for width two or N=2 are much sharper. One countable locally finite poset can realize the whole extremal envelope at varying centers.

The general-rank finite-template theorem does not assert a global single-map bounded-error embedding, and does not determine the sharp full-sphere leading coefficient at rank >=2.

## 2. Homogeneous thinning of finitely many chain segments

Let A,B be disjoint chains, each of length at least 3s. Take three consecutive s-element subchains in each, called low, middle, high. If any middle A-element is below any middle B-element, then every low A-element is below every high B-element. If a middle B-element is below a middle A-element, use the reverse choice. If neither type of comparison occurs, the two middle subchains are fully cross-incomparable. Thus one can select s elements of each chain with all cross comparisons uniform: all A<B, all B<A, or all incomparable.

Likewise, for any external element z, its relation to successive elements of a chain changes at most twice: from below z to incomparable to above z, with possibly empty stages. Hence the vector of comparisons to u specified external elements is constant on at most 2u+1 consecutive pieces of that chain. A chain of length at least (2u+1)L0 has a subchain of length L0 uniformly related to every specified element.

Now take the p sampled ideals, put H=intersection I_i, K=union I_i, and Q=K minus H. Q is finite and induced in V, and replacing I_i by I_i minus H preserves distances and lattice terms. Partition Q into at most w chains by Dilworth. Each element x has nonempty proper membership support S(x)={i:x in I_i}. Supports are nested decreasing along a chain; there are at most p-1 distinct nonempty proper supports on that chain. Cut each chain into its consecutive constant-support segments. There are at most M nonempty segments.

The M+1 disjoint gaps [T_j,T_(j+1)), j=0,...,M, cannot all contain segment lengths. Choose one empty gap. Call segments of length <T_j small, and all others large, of length >=T_(j+1). The total number u of small elements is at most M T_j<=U. Retain every small element. Each large segment can be thinned to a subchain of length at least L0 whose relation to every small element is uniform, by the preceding observation and the definition of T_(j+1).

There are at most q pairs of large segments. Successively process each pair, using the three-piece thinning lemma with decreasing target lengths 3^(q-1)N, 3^(q-2)N, ..., N. Other segments can remain longer. Every previously achieved homogeneous comparison remains homogeneous under further thinning. Finally each large segment has at least N representatives, and can be truncated to exactly N. Every pair of representative chains has uniform cross comparison, and every representative chain has uniform relation to every retained small element.

The retained elements form an induced subposet of Q. Collapse each large representative N-chain into one marked macro-vertex, retaining each small element as an unmarked vertex. The uniform comparisons define a genuine quotient partial order: transitivity follows by choosing representatives of each of the three distinct macro-vertices, and there is no cycle. Equivalently this is the usual lexicographic sum of chains over a finite poset, with some chain sizes variable.

## 3. Preservation of thickness, width, and all sampled metrics

A marked macro-vertex can be expanded into a chain of any length at least N, with uniform interblock comparisons prescribed by the template. The width is the width of the macro-poset itself, since an antichain contains at most one element of each chain block, and incomparable macro-vertices allow arbitrary representative choices.

The thick rank m_N is independent of the chosen marked lengths >=N. The N-truncation is an induced subposet of every expansion, giving one inequality. Conversely, in any family of mutually cross-incomparable N-chains in an expansion, a given marked block is used by at most one chain of the family (all its elements are comparable). That chain uses at most N elements of the block. Replace those elements by as many increasing representatives in the truncated N-block. All within-chain comparisons and cross-chain incomparabilities are preserved by the uniform interblock relation. This maps the packing into the N-truncation. Therefore m_N is exactly preserved under all expansions.

Each segment has a single membership support in the sample. Assign that label to its marked vertex, or to every retained small element of that segment. Supports are antitone under the template order because that order is inherited from retained comparisons. Hence the nodes whose support contains i expand to a genuine ideal for every i. Choose each marked length to be the original segment length. The number of elements with each support is exactly the original number, because all small elements were retained and all large lengths restored. Directed differences between sampled ideals, or any min/max lattice terms in them, are sums of the multiplicities of appropriate membership supports. They are consequently preserved exactly. All lattice relations between those terms are preserved, since every nonempty support originally occurring still occurs with positive multiplicity.

The macro-poset has at most U unmarked vertices and at most M marked vertices. Its truncated expansion is the retained induced subposet of Q, giving the required width and thick-rank bounds. This proves the finite-template theorem.

## 4. Effective semilinearity

Enumerate all finite partial orders on at most U+M labelled vertices, all subsets of at most M marked vertices, and all assignments of nonempty proper subsets of {1,...,p} as membership supports, retaining only assignments antitone under the partial order. Retain a template exactly when its N-truncated expansion has width <=w and m_N<=k. These are finite brute-force checks. Include the empty template if all sample ideals coincide.

For each retained template, define b to be the vector of directed differences in its N-truncation. Each extra element in the j-th marked chain contributes one to |I_a minus I_b| exactly if its support contains a but not b. This is the zero-one cut vector v_j. Therefore every expansion realizes exactly the vector in (1). Conversely every vector in (1) is realized by that template with marked lengths N+t_j. The finite-template theorem proves exhaustiveness, and all enumerated templates are genuine posets, so no spurious configurations are included. Equality or order between any lattice terms is determined by their support evaluation on the template; it can be checked before varying lengths.

For exact width w and exact m_N=k>=1, any at-most template realization can be embedded as the first ordinal summand of a poset with a second summand consisting of k disjoint N-chains and w-k disjoint (N-1)-chains. This second summand has the specified exact width and thickness (for N=1 necessarily k=w). Any two or more mutually cross-incomparable nonempty chains in an ordinal sum must lie wholly in a single summand. A single chain can span summands, which causes no issue when k>=1. All sampled ideals stay in the first summand, with unchanged differences and lattice relations. If k=0 is feasible (N>=2), instead adjoin enough isolated elements to raise the width to w, preserving height <N and m_N=0. Thus the same finite union characterizes configurations in the exact parameter classes. This proves semilinearity without requiring a general semilinear-set theorem. Integer linear feasibility (or Presburger arithmetic) yields the stated decidability consequences.

## 5. Rank-one sphere bound and pumping

Assume now m_N=1. For any two ideals their opposing differences are cross-incomparable. If both are nonempty, each has width at most w-1, and at least one has height <N (otherwise there would be two cross-incomparable N-chains). Partitioning that smaller-height side into at most N-1 height levels gives

    min(|I minus J|,|J minus I|) <= (w-1)(N-1)=b.

This also holds for comparable ideals. Fix a partition into w chains and use signed chain-coordinate counts relative to O. In any fixed signed-rank layer, two distinct ideals cannot have equal coordinate residues modulo N: the coordinate differences sum to zero and, if nonzero, include at least one positive and one negative multiple of N, giving two cross-incomparable N-chains. The residue vectors of a fixed rank satisfy one sum congruence, so every rank layer has size at most N^(w-1). A sphere of radius R has signed ranks in {+(R-2j), -(R-2j): 0<=j<=b}; hence its size is at most P=2(b+1)N^(w-1), uniformly in R. (Some listed ranks may be impossible; this is only an upper bound.)

For any R>U, take O together with s<=P sphere ideals, and apply the finite-template theorem using the uniform bound M=wP on segment count (the proof works with any larger M). In the template every marked block has >=N elements in the truncated expansion. Thus all marked macro-vertices form a chain: two incomparable marked vertices would yield two cross-incomparable N-chains. Number the marked chain increasingly. The O-membership and every sampled membership on it are initial segments.

Each sphere ideal differs from O on some marked vertex, since otherwise its distance would come only from the <=U unmarked elements, contradicting R>U. Group sphere ideals according to whether their marked prefix is longer or shorter than O's. In the longer-prefix group all ideals include the first marked block omitted by O; in the shorter-prefix group all omit the last marked block included by O. Each group is allowed to be empty, but not both if s>0.

Increasing the length of the first common differing block of each nonempty group by the same nonnegative integer d increases every sphere distance by exactly d. The block chosen for one group contributes nothing to distances in the other group. All sampled membership patterns remain ideals and all distances remain well-defined; distinctness persists. Thick rank and width do not change under expansion, and if needed the exact parameter class is restored by the ordinal auxiliary summand described above. This proves monotonicity of the extremal envelope for R>U.

For an explicit stabilization radius, first reduce to N the lengths of *all* common differing marked blocks of each nonempty group, leaving every other length unchanged. Here the common blocks of a longer-prefix group are those from O's next block up through the shortest longer prefix; for the shorter-prefix group use the analogous terminal interval of O's marked prefix. These two sets are disjoint. Within each group, every original distance loses the same total length, so distances stay equal within that group. A group member with the shortest differing marked segment now has marked distance <=M N and unmarked distance <=U. Each group therefore has a common radius <=U+M N=R0. If both groups occur, increase one common block of the group with smaller radius to equalize the two radii. Then pump both groups by a common amount to any target radius >=R0. Thus every sphere cardinality attained at any R>U is attained at every target R'>=R0. Taking maxima, E_(w,N)(R') is constant for all R'>=R0, equal to sup_(R>U) E_(w,N)(R).

For each fixed R the maximum exists since the class is nonempty and sphere sizes are bounded integers. It can be computed without enumerating the huge templates: in the interval H,K generated by a radius-R ball, each original partition chain has at most R elements of O that can disappear and at most R outside O that can appear (the nested chain prefixes show this directly). Hence |K minus H|<=2wR. Enumerate all posets on at most 2wR elements with width <=w and m_N<=1, all reference ideals, and their sphere counts. Every original sphere is present in one of these finite intervals. Conversely every such finite witness embeds in the exact parameter class by an ordinal auxiliary summand; exhibited sphere points survive. The resulting maximum is exactly E_(w,N)(R). In particular enumeration through R0 determines the entire envelope, including its eventual constant. Finally an ordinal sum of the finite extremal witnesses for R=0,1,..., with empty reference, yields one countable poset with locally finite ideals and the exact parameter class, attaining every radius bound at varying centers. Each element has finitely many predecessors, hence is variable.

## 6. Reproduction and limitations

The [exact diagnostic](../sims/finite_template_agent13.py) uses the existing residue-growth checker for finite poset generation, ideal enumeration and independent thick-rank packing. PASS 248 homogeneous pair thinnings, 200 marked templates with independent truncated/expanded m_N computations, 4,383 directed matrix entries, and 1,200 arithmetic pumping systems. The proof is entirely analytic; the checker does not enumerate the astronomical universal stabilization threshold.

This is a finite-pattern/semilinearity result, not a proof of global coarse rank reduction. The threshold is deliberately crude; obtaining the closed form of the rank-one envelope for general w,N remains a separate problem. Scoped priority: the three-piece thinning and lexicographic-sum facts are elementary, and the novelty claimed is their application to exact finite metric/lattice configurations under a thick-chain packing constraint and the effective sphere stabilization. Independent review and broader external priority remain open.
