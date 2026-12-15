# Maximum disconnected-subinterval rank and occurrence exchange connectivity

Agent 83, 2026-12-15. Complete new companion theorems for separable permutation intervals. Depend on the published Lemma 9.3 and the proved converse (A3 proof blob 60b61c6e8ec4fe12bd330c31a8fe666539fb547d). Not a proof of shellability, not an additional original-question count. Independent review pending.

## 1. Quantitative exchange theorem

For a pattern interval [x,y], let E_d(x,y) be the graph on occurrences of x in y, represented by subsets of positions of size |x|, with an edge between distinct occurrences A,B when |A minus B|=|B minus A|<=d. Let e(x,y) be the least nonnegative integer d for which this graph is connected (0 when the occurrence is unique). Define

    D(s,t) = max({2} union {|y|-|x| : s<=x<y<=t, |y|-|x|>=3, (x,y) disconnected}).

Then for every separable interval [s,t],

    D(s,t) = max({2} union {e(x,y) : s<=x<=y<=t}).

In particular, no rank>=3 disconnected subinterval exists iff all occurrence graphs E_2(x,y) of subintervals are connected. This is stronger than comparability-graph connectivity: one can continuously reconfigure any occurrence to any other by replacing at most two selected positions at a time, retaining exactly the same pattern at every step.

### Lower bound

If (x,y) is disconnected of rank r>=3, every occurrence determines a component: all coatoms obtained by deleting positions outside that occurrence are in one component, since deleting any two such positions gives a common proper intermediate pattern. Every vertex of (x,y) lies below such a coatom. Occurrences sharing an omitted position belong to the same component. In particular any pair differing by at most r-1 selected positions has union of size at most |x|+r-1<|y|, hence shares an omitted position. Thus E_(r-1)(x,y) cannot connect across components. E_r is complete, since any two equal-size subsets of a set of size |x|+r differ by at most r elements on either side. Consequently e(x,y)=r, proving the lower bound.

### Assignment rigidity and a lattice of feasible profiles

Fix d>=2 and assume that [b,t] has no disconnected subinterval of rank>d. We show E_d(b,t) connected by strong induction on |t|. The empty or unique one-letter ambient case is immediate, as is an empty b. Otherwise separable t has a finest decomposition in one sign q (direct or skew):

    t = T_1 q ... q T_l.

Use the finest q-factorization of b, b=B_1 q ... q B_k, allowing k=1 for q-indecomposable b. Every occurrence assigns each factor B_i wholly to a single T_j, since crossing a q-cut would decompose B_i in sign q. Assignments are nondecreasing in i. A child's selected factors form a consecutive subword of B_1,...,B_k.

**Rigidity.** If |B_i|>d, its assigned child is the same in every occurrence. Indeed, suppose occurrences A,B realize B_i in children p<q' respectively. Keep the prefix through factor i from A and the suffix starting at factor i from B. All positions of the first group lie in children <=p, and all positions of the second group in children >=q'. Their signed combination is the permutation b with B_i doubled at its own position in the finest factorization. It contains the adjacent identical q-indecomposable block B_i q B_i, contiguous in both positions and values. By published Lemma 9.3 the interval from b to this doubled permutation is disconnected of rank |B_i|>d, and is inside [b,t]. Contradiction.

For an occurrence let a_j count the factors placed in T_1,...,T_j, with a_0=0 and a_l=k. For two feasible profiles a and b', the coordinatewise maximum c_j=max(a_j,b'_j) is feasible: the required slice for child j is factors c_(j-1)+1,...,c_j. Choose whichever original occurrence realizes the larger endpoint c_j. Its slice starts at most c_(j-1)+1, so it contains the whole required slice. Restrict its embedding to these factors. Combine the slices in the children to obtain an occurrence with profile c. The coordinatewise minimum is also feasible by choosing the occurrence giving the smaller left endpoint. Thus feasible profiles are closed under coordinatewise max and min (this lattice fact needs neither separability nor the obstruction hypothesis for the two endpoints, only signed decompositions). Fix an occurrence C with the maximum profile constructed from A,B as above.

### Reconfiguration from A to C

Process children from left to right. At the start of child j, the earlier children have their exact C masks, covering factors 1,...,c_(j-1). Every unprocessed child retains its original A mask restricted to the factors not yet moved to an earlier child. This is true initially. The current slice in T_j is factors c_(j-1)+1,...,a_j when c_(j-1)<a_j, and empty otherwise. The desired slice in T_j ends at c_j>=a_j (and >=c_(j-1)), so it extends the current slice.

If the current slice rho is nonempty, we may change its embedding inside T_j to the C embedding restricted to this same slice, using the induction hypothesis. To check the hypothesis, retain all selected factors outside T_j. They concatenate with rho in sign q to give b. A disconnected subinterval of rank>d above rho inside T_j would, by the separable duplication characterization, contain a duplicated contiguous block of an indecomposable factor of that same rank whose deletion gives its lower endpoint. Concatenating the unchanged outside factors in sign q preserves that duplicated block and deletion. Lemma 9.3 would therefore give a disconnected subinterval of the same rank above b inside t, contradiction. Thus [rho,T_j] has no disconnected subinterval of rank>d. Since |T_j|<|t|, induction applies; moves within T_j leave the other selected factors untouched and so are valid moves in E_d(b,t). If rho is empty, nothing must be changed.

Next move each missing factor of the desired slice to its prescribed C positions in T_j, in increasing factor-index order. Every such factor was originally assigned to a later child in A and is assigned to child j in C, hence to child j in at least one of the occurrences giving the maximum profile. By rigidity its length is <=d. Remove all its old selected positions and insert its new selected positions, changing exactly its length on each side. The current slice in T_j remains a prefix of the desired C slice; each later child's remaining selected factors are a suffix of its original A slice. These are valid occurrences because order of factors and their cross-child sign are preserved. At the end of child j the exact C mask is installed, and the invariant for all remaining children holds.

Continuing gives a path from A to C in E_d(b,t). The same sweep from B to C gives a path from B to C. This completes the induction. Applying it to every [x,y] inside [s,t] with d=D(s,t) proves e(x,y)<=D(s,t), completing equality.

The result makes the obstruction rank a precise reconfiguration invariant. It does not assert that reconfiguration paths are monotone in the ordinary leftmost position order, or that the occurrence-mask complex is shellable; those claims would be stronger.

## 2. Polynomial-time maximum obstruction rank

The previous finite-obstruction theorem gives a small polynomial list detecting whether D(s,t)>2. We now compute the actual maximum D(s,t), with a witness, in polynomial time even when both endpoint lengths vary.

By the separable duplication characterization, a disconnected subinterval [x,y] of rank r>=3 has a contiguous position-and-value block h q h in y, with h q-indecomposable and |h|=r, and deleting a copy gives x. Take an occurrence of s in x. Keep all its selected positions outside the retained h copy and keep both full copies of h in y. The resulting subpattern f<=y is obtained from s by replacing a contiguous position-and-value interval rho of s by h q h, with rho<=h; or by inserting h q h at a position/value gap when the occurrence misses h. Deleting a copy gives a>=s, and (a,f) is disconnected by Lemma 9.3. Unlike the bounded-witness theorem, we have retained the full h, preserving the original rank r. Conversely every such inflated f<=t is a valid witness.

Enumerate the O(m^2) intervals and gaps of s, where m=|s|, as in the finite obstruction construction. For each, contract the interval to a singleton (or insert a singleton at the gap), obtaining a permutation kappa with one marked position. Filter out nonseparable kappa: if the desired f embeds in separable t, kappa is a subpattern of f, so this cannot remove a witness. We must maximize |h|>=3 over q-indecomposable separable h containing rho such that inflating the marked singleton of kappa by h q h gives a pattern of t, for each sign q.

### Inner DP: common separable pattern with mandatory subpattern

For two plot rectangles R,S of t and a contiguous positional fragment I of rho (possibly empty), let C(R,S,I) be the maximum size of a nonempty separable pattern common to both restricted texts and containing the standardized fragment rho[I]. Infeasible states have no value. Also compute C_+(R,S,I), C_-(R,S,I) requiring a proper signed cut at the root.

The leaf case has size 1 iff both rectangles contain a point and |I|<=1. For a proper root of sign u, try every vertical/horizontal cut in each rectangle, producing two signed opposite quadrants R1,R2 and S1,S2. Split I into consecutive pieces I1,I2, allowing an empty piece, with the property that when both are nonempty all their values are separated in sign u. Take the maximum of

    C(R1,S1,I1) + C(R2,S2,I2)

over choices with both child values feasible. This gives C_u. Then C is the maximum of the leaf and both signed root possibilities. Correctness follows by the binary signed decomposition of any nonempty separable pattern: its embeddings in both rectangles induce the appropriate cuts, and the occurrence of rho[I] inside it induces the compatible split of I. Conversely combining feasible children gives a common pattern with the required fragment. Both children are nonempty, so the recurrence is acyclic (in rectangle sizes); reconstruct a maximizing common pattern from backpointers. For the duplicate sign q, h must have the opposite proper root sign, since |h|>=3 and separable permutations cannot have both signs of proper cut.

There are O(n^8 m^2) rectangle-pair/fragment states for n=|t|, O(n^4 m) choices per state; sign compatibility and rectangle preprocessing remain polynomial. This is an extension of standard longest common separable pattern DP (Bouvel--Rossin, arXiv:math/0611679; Bouvel--Rossin--Vialette, arXiv:math/0702109), adding a mandatory fragment and root sign. We make no priority claim for the ordinary longest common pattern recurrence.

### Outer marked-tree DP

Choose any binary separating tree of kappa. For each tree node and rectangle of t, ordinary unmarked nodes use the usual Boolean separable pattern matching DP. A marked subtree stores the maximum |h| for a feasible inflation in that rectangle. At a proper binary root, try the signed quadrant cuts and combine the marked child maximum with a true unmarked child. The marked leaf tries all q-oriented cuts into R1,R2 and takes the maximum of C_opposite-q(R1,R2,whole rho), restricted to values >=3. This tests that two disjoint signed-separated occurrences of the same h fit in the rectangle. Since substitution at the marked singleton preserves every separating-tree cut, any feasible inflated f supplies choices in this DP; conversely feasible choices concatenate to such an f.

The outer DP has O(m n^4) states and O(n^2) cuts per state, each using precomputed inner or ordinary pattern matching states. There are O(m^2) choices of kappa and two signs, hence the overall time and memory are polynomial. Keep the largest feasible rank and reconstruct h, a, f. If none are feasible return the baseline 2 and no witness. The proof of witness compression at the beginning shows this maximum is exactly D(s,t), not merely a lower bound. Combining with Section 1 computes the worst occurrence-exchange threshold over all subintervals without enumerating those subintervals.

## 3. Evidence and limits

The script ../sims/separable_exchange_rank83.py independently computes all occurrence masks, minimum bottleneck exchange thresholds by Kruskal's algorithm, and maximum disconnected rank via exact open-interval graphs (through n=7) or direct duplication scan (n=8). It compares the two maxima for all 307,116 nonempty-bottom intervals of rank>=3 through upper length 8. The new marked/common-pattern DP is also independently compared through n=7 (32,032 intervals), returning explicit witnesses for every positive case; all PASS. The attempted full n=8 DP census exceeded the local 45s call cap, and is not claimed complete; the exchange/disconnection equality census at n=8 completed separately. The maximum rank observed was 4 at upper length 8. Tests are corroboration only, not the proof.

The bounded-copy lemma underlying the earlier finite-obstruction theorem has a local Lean 4.36.0-rc2 proof in SeparableCompression83.lean. Its signed cuts are proper concatenations of nonempty finite integer lists with all cross-comparisons in the specified direction. Actual List.Sublist selections preserve the original selected letters. Theorems triple_extension, singleton_extension, bounded_copy passed strict warning-as-error/no-sorry elaboration and independent leanchecker replay; only standard axioms (propext, Classical.choice, Quot.sound or subsets). The outer permutation interval characterization, profile sweep and rectangle DP are currently prose proofs, not claimed end-to-end kernel checked.

Scoped novelty searches on 2026-12-15 for separable permutation occurrences/exchange connectivity and permutation-poset embedding swap graphs found related pattern-tree and topology papers but no exact exchange-rank equality or maximum-obstruction DP. No claim of exhaustive novelty. Shellability Conjecture 9.2 remains open; a route is to use the exchange moves and profile lattice to build a compatible recursive coatom order or a chain labeling, but arbitrary position-lex labeling already fails on small safe intervals (e.g. [12,14532]).
