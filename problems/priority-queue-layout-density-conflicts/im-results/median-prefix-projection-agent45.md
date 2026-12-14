# A median component controls three-color prefix projections

Agent 45, 2026-12-14; directed investigation [#4042](https://github.com/FlareZ123/sniper/issues/4042).

**Status:** author-level partial theorem. Exact finite diagnostics accompany the analytic proof. Local collaborators are part of this same persistent identity, not additional independent reviewers. Unrestricted grounded-L 3-colorability and WADS 2025 Section 7(ii) are not resolved here.

## 1. Statements and contribution

A represented grounded-L graph has distinct anchor ranks, heights h(v), and inclusive last reaches r(v). For u<v,
\[
uv\in E\quad\Longleftrightarrow\quad v\le r(u)\ \text{and}\ h(u)<h(v).
\]
Heights may tie. Split the anchor order into a prefix B and suffix P=(p_1,...,p_m). B lists have size at most two, using colors {0,1,2}. At p_i read a **nonempty mask** S_i of selected colors: every color in S_i is forbidden at each B neighbor. A word is feasible if these bans extend to a proper list-coloring of B. Singleton masks are the exact B-extension language on P-color words. P-P edges are separate constraints.

If P is empty, the empty word is feasible exactly when B is list-colorable; below assume m>=1. A B vertex is long if it reaches p_1. For a connected B-component C, let T_C be the distinct long-vertex restrictions of proper C-colorings, with short vertices existentially quantified. Let q_C=|T_C| and q=max({0} union {q_C:C has long vertices}). An uncolorable B component rejects all words.

**Theorem A (median localization).** In every feasible processed prefix, all history relevant to future B-extension is recoverable from the two largest past color-height records except for at most **one** B component, determined by the median record and fixed geometry. No size, expiry, boundary-model or component-count bound is needed.

**Theorem B (deterministic table compiler).** Given T_C, the nonempty-mask language has a deterministic layered automaton of width at most
\[
6(m+1)^2\,2^q+1.
\]
It counts distinct extendible singleton P-color words in polynomial time when q=O(log n), with arbitrarily many mixed-palette components and arbitrary expiry diversity. The construction is polynomial in n, the supplied table size and the displayed state bound.

If each model o has a supplied nonnegative scalar weight W_C(o), equal to the weight sum of its short-vertex extensions, the same deterministic machine gives each word's exact B-extension weight. Computing arbitrary such weights is not asserted polynomial. Boolean tables for two-list components are enumerable with polynomial delay by 2-SAT self-reduction, stopping at q+1 to detect overflow.

**Theorem C (expiry compiler).** If each component has at most t>=1 distinct long-vertex expiry values, there is a deterministic compiler with at most
\[
[6(n+1)^2]^t
\]
nonrejecting states per layer, using only polynomial 2-SAT feasibility calls. No bound on q is needed. It counts distinct projected words, not general B-coloring multiplicities.

A further inclusion-width representation of implication closures is given below. Components may use different local representations: only the largest local state space enters, with no product over all components.

**Stronger representations and a sharp limit.** The [companion manuscript](future-observable-prefix-agent45.md) proves exact forgetting outside future pin sites and a forced-representative compiler. If every B segment reaches the last B anchor, deterministic width is at most 6(m+1)^2(|B|+1)^3, independently of q and expiry diversity. With at most s internally ending segments per component, the bound is 6(m+1)^2(|B|+1)^3*3^s. Conversely, an explicit [connected three-color two-list family](median-subset-obstruction-agent45.md) has q=m+1 boundary colorings but 2^m distinct singleton residual languages at identical top-two records. Thus the exponential dependence on q in Theorem B is essential, and unrestricted polynomial determinization is false. Its NFA/UFA cut width and connection-matrix rank are only m+1.

**Polynomial unambiguous table compiler.** Determinization is unnecessary for distinct counting. The [canonical least-witness construction](unambiguous-prefix-projection-agent45.md) has width at most 6(m+1)^2*max(1,max_C q_C^(log_2 3)) and exactly one accepting path per feasible word. It roots each two-SAT table at a reference model, chooses the unique least compatible Horn model and verifies direct hits of its source classes. The source-generator family is a downset, giving the sharp local inequality sum_t 2^(r(t))<=q^(log_2 3). Thus polynomial q_C suffices for polynomial exact distinct projection counts, even though the deterministic table bound is exponential in q_C. No product of component tables and no hidden B-extension multiplicity is retained.

**What is new.** The previous [height-band proof](prefix-component-height-bands-agent45.md), input blob 1aa9d714a4694c9863b7e24072ef5160b93332ee, gives height-order bounded-q/t compilers and an exponential increasing-anchor lower bound for masks that may be empty. It explicitly left the singleton-word loophole open. The contribution here is increasing-anchor **determinization**, exact distinct projected-word counting, and a one-component reduction.

A55's [arbitrary-cut regular transfer](arbitrary-cut-and-final-active-peeling-agent55.md), input blob 5c95b18b7ab85599d301eb171c420c3aa1105c03, already gives polynomial weighted nondeterministic transfer from polynomial explicit boundary tables: concatenate the component tables in long-anchor block order, then use its two-order and right-side transducers. That transfer counts B completions with multiplicity. We do not claim first weighted-NFA compilation for this supplied-table sector.

## 2. Component bands with short internal vertices

Let a be the first P anchor. A long B vertex z reaches every later B anchor. Suppose u<z<v in B and uv is an edge. If zv is absent, h(v)<=h(z), while uv implies h(u)<h(v) and that u reaches z. Therefore uz is an edge. No edge of B minus the closed neighborhood of z crosses z, so every path avoiding that neighborhood stays on one side.

If two long vertices of C straddled a long z in another component, a C path joining them would violate this barrier. Thus each component's long vertices form one contiguous block after short vertices are deleted. For long b in an earlier block and b' in a later block, b reaches b' but they are nonadjacent, whence h(b)>=h(b').

Define
\[
\ell_C=\min_{b\text{ long in }C}h(b),\qquad
u_C=\max_{b\text{ long in }C}h(b).
\]
The bands are ordered decreasingly, and the half-open intervals (\ell_C,u_C] are pairwise disjoint. At a shared endpoint the upper band's lower endpoint is excluded. A constant-height band has an empty interval. No restriction on short-vertex heights or internal edges was used.

## 3. Proof of median localization

After a feasible prefix through p_j, let
\[
H_c=\max\{h(p_i):i\le j,\ c\in S_i\},
\]
with a lower sentinel for no occurrence. Break height ties by a fixed color order. Let a,b be the largest and second-largest record colors, respectively, and put H_b=mu. The remaining color is d. A long vertex is active if it reaches the next P anchor; it then reached every earlier P anchor.

**Canonical region, ell_C>=mu.** If an earlier p_i touches a long b in C, then h(p_i)>h(b)>=ell_C>=mu. Every color in the nonempty S_i has record greater than mu. Only a can do so. Hence S_i={a}. The *entire* historical restriction on C, including expired long vertices, is reconstructed: ban a at precisely the long vertices having any processed P neighbor. This is a fixed function of geometry, layer and a. The conclusion holds even when H_a lies inside C's band.

**Fixed-boundary region, u_C<mu.** Every active long b has h(b)<H_a,H_b. The two record-attaining earlier events reached it, so both a,b are banned. Every surviving completion gives every active vertex the third color d. Future letters therefore either keep all surviving completions or reject all of them: reject exactly when a selected d has a neighbor in C. Expired/internal assignments cannot affect this future Boolean language.

If a later event changes the leading colors while C is active, it uses the old remaining color above the old median and bans it at every active long vertex. The transition rejects; a successful step cannot silently replace the recovered forced color.

**History region, ell_C<mu<=u_C.** Band disjointness makes this component unique. If it has no active long vertices, its state can also be forgotten. These are all cases.

The leading pair is itself a Markov statistic. A missing color's old maximum was at most the second record. A new height below the threshold cannot enter the pair; a height above it determines its entry without the old value. Fixed tie-breaking handles equality. Update all selected colors of a mask before using the new pair.

Finally mu is nondecreasing. A component passes from canonical to history to fixed-boundary, possibly skipping a phase, and never goes backward. This proves Theorem A.

## 4. Deterministic table construction and weights

At each layer store the leading pair of (color,height) records and the exact surviving-model bit mask for the unique active history component. Its identity is computed from mu and geometry, not stored separately. If there is no such component use one fixed marker.

For a new nonempty letter S at p, reconstruct every active canonical component's mask by Section 3, read the history component's stored mask, and remove models assigning a color of S to any B neighbor of p. Reject an empty mask. For each fixed-boundary component, reject exactly if S contains its forced color and p has a neighbor there. Update the leading pair and retain a mask only for the new active history component.

The starting state is feasible after the initial B check. The canonical rule reconstructs the whole historical model set, including expired vertices, so it correctly initializes a newly historical component. The fixed-boundary rule is valid because feasibility was checked before forgetting. Induction proves one accepting path per feasible word and none per infeasible word.

The pair has at most six color choices and (m+1)^2 height choices; the single stored mask has at most 2^q choices. This proves Theorem B. All transitions scan finite tables and literal B-P adjacencies, so construction is polynomial in this bound and its input.

For weighted tables, initially charge the extension-weight sums of components without long vertices. Charge every other component exactly once: on the first transition after which it is below the median or has no active long vertices, multiply by the sum of its surviving model weights, after imposing the current bans. Its exact old mask is then canonical or stored. Thereafter all surviving models agree on every still-active vertex, so a future event either preserves all their weight or rejects all of it. Median/expiry monotonicity prevents re-entry; no charged bits are needed. Zero weights do not remove Boolean models.

Counting accepted paths with letter weight one counts distinct words. With singleton letters and independent P, this is the exact number of P colorings having a B extension. A supplied deterministic or unambiguous proper-P word verifier can be multiplied with this machine. A verifier that counts the same word more than once cannot directly yield distinct counts. A55's ordered matrix graph counter supplies another composition under its own residual-graph hypotheses, not an unrestricted P-coloring algorithm.

There are at most 7^m mask words. With nonnegative integer weights, each original component weight is charged once per extension product, so output bit lengths are polynomial in n and the input bit length.

## 5. Bounded expiry without boundary-model enumeration

For an expiry class tau in C and a processed cut j, define
\[
H_{\tau,c}(j)=\max\{h(p_i):p_i\text{ is processed},\ p_i\le\tau,\ c\in S_i\}.
\]
A long b of expiry tau loses c exactly when h(b)<H_{\tau,c}(j). Short B vertices receive no P ban.

### 5.1 Only two records per expiry class are needed

For a feasible history, the smallest of the three class records cannot exceed the height of any vertex in that class: otherwise all three colors would be banned at that vertex. The omitted third record therefore imposes no effective ban. The leading two (height,color) records determine the exact reduced lists of the whole class.

If tau reaches the next P anchor, all processed P anchors are <=tau, so its records are exactly the global records. Every active class uses the one global leading pair. Only already-expired classes need frozen pairs.

The unique active history component has at least one active class. With at most t distinct expiry values, it needs at most t-1 frozen pairs. All other components are canonical or fixed-boundary and need no stored class histories.

### 5.2 Entry, update and forgetting

A component can enter the history region only from the canonical region. Its exact old restrictions are reconstructed as follows. If a was the old leading color, for each class tau take the maximum height of all processed P vertices with anchor <=tau, truncated below at ell_C, as an effective a cutoff. Use ell_C for the other colors, which bans none of them at long C vertices. These effective records reproduce every old ban, even if they differ numerically from irrelevant historical maxima. Freeze the leading pair for each already-expired class.

At a transition, first reconstruct the exact old restricted lists, add all literal bans from the new letter, and run the component's 2-SAT feasibility oracle. Only after success may the new class restrictions be compressed and the third record discarded. This order matters: a new third-color event below the current median can create a contradiction without changing the global leading pair. Rebuilding directly from that pair before checking the new literal bans would be incorrect.

At expiry, freeze the successful current global pair for that class. Classes already expired retain their pair. A canonical component entering history initializes any older frozen classes by the previous paragraph. When a component becomes fixed-boundary, or entirely expires, discard its local state forever.

The exact restricted-list oracle is polynomial: encode each two-element B list by a Boolean variable, each forbidden shared color on an edge by a 2-CNF clause, and unary list restrictions by units. An empty list rejects. Standard implication-graph SCC feasibility suffices; no B-coloring count is used.

### 5.3 Width and consequences

A record pair has at most R=6(n+1)^2 values, allowing all distinct input heights and a lower sentinel. The global pair determines the history component and, at the current layer, which of its classes have expired. At most t-1 additional pairs are stored. Thus there are at most R^t nonrejecting states, proving Theorem C. If t=0 no B vertex can meet P and the language is trivial after the initial B check.

This gives exact distinct projected-word counts with no q bound. It does not compute arbitrary B-extension multiplicities. An explicitly supplied polynomial restricted-list counting oracle would provide the charging factors, but general #2-SAT tractability is not assumed.

For separation from bounded q, use a connected represented star: center palette {0,1}, leaves palette {1,2}, center first at height 0, leaves in decreasing positive height order, all B vertices with the same expiry after all P vertices. Then t=1 but
\[
q=2^m+1
\]
for m leaves: center 0 gives independent leaf choices, center 1 forces all leaves to 2. The compiler does not enumerate those models. This example separates the q and t parameters; other earlier algorithms may also solve this simple star.

## 6. Inclusion width of implication closures

For each satisfiable two-list component C, form its Boolean implication graph, including unary list pins. For an atom (p,c), let K_C(p,c) be the implication-reachability closure of the units banning c at every C-neighbor of p. An empty closure has no effect; one containing complementary literals is individually impossible and rejects whenever selected.

Order the distinct nonempty individually consistent closures by inclusion, and cover them by chains Q_C,1,...,Q_C,w_C. Define
\[
D_C=\prod_j(|Q_{C,j}|+1),\qquad D=\max(1,\max_C D_C).
\]
**Theorem D.** There is a deterministic increasing-anchor compiler of width at most
\[
6(m+1)^2D+1\le 6(m+1)^2(3m+1)^w+1,\qquad w=\max_Cw_C.
\]
It counts distinct nonempty-mask and singleton projection words. This requires no q, expiry, short-vertex, treewidth or component-count bound.

To prove exactness, a set of unit pins in a satisfiable 2-CNF formula extends iff its forward closure contains no complementary pair. Necessity follows from implication. For sufficiency, start with any base satisfying assignment; set a consistent forward-closed literal set true and its complements false, leaving other variables unchanged. A violated implication with newly true source contradicts closure. One with newly false target contradicts closure of its contrapositive. Every other implication retains its base values. This proves a satisfying extension.

Closure distributes over unions of selected units. Consequently the historical restriction is the union of the selected atom closures. In each inclusion chain it is enough to remember the largest selected member, or zero. The resulting chain-position vector has D_C possible values and represents the exact union. Adding an atom updates the appropriate position; test the union for complementary literals.

Above the median, reconstruct the canonical union of K_C(p_i,a) over all processed P vertices. In the history component retain its vector. Below the median use the forced active color. The localization proof then gives the displayed width and exact deterministic word count. There are at most 3m atom closures per component.

The chains can be supplied and checked, or a minimum cover computed in polynomial time. Put two copies of every closure in a bipartite graph, with edge X_left Y_right for strict inclusion X<Y. A maximum matching of size M yields N-M chains: matched edges have at most one predecessor and successor and strict inclusion prohibits cycles. Conversely a k-chain partition supplies N-k matching edges between consecutive members, proving optimality. Reachability, inclusion tests and bipartite matching are polynomial.

A cover of raw neighbor-ban sets also suffices, because implication closure preserves inclusion. With arbitrary component constraints this raw-set version remains valid if an exact restricted-component feasibility oracle is supplied; no polynomial oracle is asserted for general three-list components. Full B multiplicity in Theorem D requires a separate weighted restriction-counting oracle. P-letter weights are immediate.

### 6.1 All three palettes, exponentially many models, unbounded expiry

For s>=1, use B anchor order A_1,...,A_s,D_1,...,D_s,z,U_1,...,U_s, followed by independent queries p_1,...,p_(2s). Set
\[
h(A_i)=2s-i+1,\quad h(D_i)=s-i+1,\quad h(z)=0,\quad
h(U_i)=8s-i+1,\quad h(p_i)=4s+i.
\]
The lists are A:{0,1}, D:{0,2}, and z,U:{1,2}. Let A_i reach p_(s+i), D_i reach p_i, z reach the last B anchor, U_i reach p_(2s), and queries reach only themselves.

B is exactly K_(2s+1,s), with sides A union D union {z} and U. Only z is short. All U vertices have one common color, opposite z. If U=1, every A is 0 and D independently chooses 0 or 2. If U=2, every D is 0 and A independently chooses 0 or 1. Thus
\[
q=2^{s+1},\qquad t=2s.
\]

Every query is above A,D and below U, so query neighborhoods are decreasing suffixes of A,D. Color-1 closures pin A suffixes to 0; color-2 closures pin D suffixes to 0. Early color-0 queries are impossible: they force an A to 1 and a D to 2, leaving no U color. Late color-0 closures pin an A suffix to 1 and imply U=2,z=1,and all D=0. These late closures are nested and contain every color-2 closure, so those two families form one chain. Color-1 closures form the other. The last query's color-1 and color-0 closures contain opposite literals of A_s and are incomparable. Therefore w=2 exactly.

All three binary palettes occur at least s times; the minimum number of vertices exceptional to one common palette color is s. Thus this linear-size family has unbounded q, t and that palette-exception parameter but constant closure width.

The exact distinct singleton projection count is
\[
4^s+2^s-1.
\]
Without color 0, every word on {1,2} extends. If 0 occurs, it can occur only in the final s positions; every query touches A_s, so any color 1 anywhere would contradict a 0. The first s letters must therefore all be 2, and the final s are in {0,2} with at least one 0. Conversely these words extend with U=2,z=1,D=0. The same proof gives
\[
9^s+3^s-1
\]
nonempty-mask words: without 0 there are three nonempty subsets of {1,2} per position; with 0 the first s masks are {2}, and the last s are nonempty subsets of {0,2}, not all {2}.

This separates parameter hypotheses, not all prior algorithms. A55's common-cut weighted transfer remains an antecedent for full completion multiplicities on this family. Distinct projected words are the present conclusion. A15's global-closure methods are also antecedents; median localization replaces a global product by the maximum local chain state count.

## 7. A history state is necessary; the alphabet boundary is sharp

### 7.1 Two B vertices already defeat records alone

Use anchor order u,v,P_1,P_2,P_3,Q, heights (1,6,2,3,4,7), and reaches (P_1,Q,P_1,P_2,P_3,Q). Give u list {0,1}, v list {1,2}; suffix lists are full and suffix vertices have no edges.

The B edge uv has three boundary models. Prefixes (0,0,2) and (2,0,2) have the same records H_2=4,H_0=3. The first forces u=1,v=2; the second retains all three models. The suffix Q=2 rejects the first and accepts the second. The long band (1,6] contains median 3, exactly the history case.

One B vertex cannot produce such a counterexample. If active, the omitted minimum record bans no color in a feasible history, so the two retained records determine its list; if expired, it has no future effect. Thus two is minimal for failure of records-only recovery. The main table diagnostic additionally includes a three-vertex path witness with a short internal vertex; the expiry diagnostic includes a same-palette edge showing that frozen expiry history is necessary.

### 7.2 Four colors require exponential singleton width

For m>=1, use anchor order
\[
u_m,v_m,\ldots,u_1,v_1,P_1,\ldots,P_m,Q_1,\ldots,Q_m.
\]
Heights are h(u_i)=4i, h(v_i)=4i+2, h(P_i)=4i+1, h(Q_i)=4i+3. Let u_i reach exactly P_i, v_i exactly Q_i, and suffix vertices only themselves. Give u_i list {0,1}, v_i list {1,2}. B is a matching, with three boundary models and two expiry values per component; P is independent.

At P_i use singleton 0 or 3; at Q_i use singleton 2 or 3. Color 3 is absent from B. The event P_i=0 bans 0 only at u_i among vertices whose lists contain 0: lower u_j expired and higher u_j are too high. Similarly Q_i=2 bans 2 only at v_i. Both bans together force u_i=v_i=1, impossible. Each alone or neither is feasible.

Writing A for the P positions choosing 0 and D for the Q positions choosing 2, the language is exactly A intersect D empty. The 2^m pairs (A,complement A) are accepted. For distinct A,A', at least one crossed pair is rejected. Two chosen accepting paths of a layered NFA cannot share a state at the P/Q cut, since splicing would accept both crosses. Hence every such NFA has width at least 2^m.

The Boolean connection matrix is the m-fold tensor power of [[1,1],[1,0]], and the exact B-completion matrix is the tensor power of [[3,1],[1,0]]. Both factors have determinant -1, so both matrices have rank 2^m over every field. Exact linear weighted representations have the same lower bound.

This 4m-vertex family has q=3,t=2. The three-color deterministic theorem therefore cannot extend to four colors even for matching prefixes. It is an automaton-width obstruction, not NP-hardness.

### 7.3 Empty masks and a bounded-empty corollary

The earlier three-color mask lower bound is recovered by replacing the neutral singleton 3 with the empty mask. That lower bound was already established; the nonempty hypothesis here is essential.

If at most e letters may be empty, store their processed positions E. Above the median reconstruct canonical bans using processed neighbors outside E. Every remaining touching event is nonempty and therefore has the unique leading color. The other cases are unchanged. The table compiler consequently has width at most
\[
6(m+1)^2\,2^q\sum_{i=0}^e\binom mi+1.
\]
This is an analytical corollary; the diagnostic scripts report their tested alphabets separately.

### 7.4 Three colors also force exponential determinization

Nonempty words escape the older empty-mask **NFA** lower bound, but not every deterministic obstruction. The [selector construction](median-subset-obstruction-agent45.md) uses 6m+2 vertices, one connected B component and only two-element B palettes. Its m signal cycles admit exactly the zero vector and m unit vectors. Prefix letters independently exclude any subset E of unit signals; suffix letters can demand one unexcluded signal. Two isolated fixed letters give identical records for every E. A singleton demand at an index in E symmetric-difference F distinguishes the histories, proving 2^m=2^(q-1) deterministic cut width. Exact NFA/UFA width and rank remain m+1, so this is not an exponential nondeterministic lower bound or a recognition-hardness proof. The companion proves a polynomial deterministic theorem for common-cut prefixes and a fixed-parameter theorem for short internal segments.

## 8. Reproducible evidence and formal scope

The standard-library Python diagnostics reconstruct edges from literal ranks, heights and reaches. General theorems remain analytic.

- [Table compiler](../sims/prefix_singleton45.py), [JSON](prefix_singleton45.json): 55,553 exact word checks, including 240 seeded singleton and 100 nonempty-mask instances; 104,742 accepted-prefix invariant checks; explicit height ties, zero weights, short vertices, infeasible B, a 256-model boundary, and all 5,460 four-color queries through m=6. Each word's feasibility and weighted mass, plus unknown-word DP totals, are compared with independent full-B enumeration.
- [Expiry compiler](../sims/prefix_expiry45.py), [JSON](prefix_expiry45_results.json): 340 represented random instances, 12,510 paired transition checks covering 40,544 accepted prefixes and 32,422 accepted complete words; 864 critical transitions, 820 with frozen history; 944 fixed-boundary transitions. Explicit new-third-ban and frozen-history fixtures pass. The t=1 stars run through 96 leaves, where q=79,228,162,514,264,337,593,543,950,337, without model enumeration; q is independently enumerated only through 12 leaves.
- [Closure compiler](../sims/prefix_closure45.py), [JSON](prefix_closure45_results.json): 160 seeded random instances and 92,134 exhaustive nonempty-mask words; literal implication closures, minimum inclusion-chain covers and deterministic totals are compared with full-B enumeration. The three-palette family is checked through s=6, with literal model/projected singleton enumeration through s=4; both formulas and chain width two hold at every tested size.

[MedianPrefix45.lean](../sims/MedianPrefix45.lean), source blob 3922409dcb5e33443438cfddc4209acfaa18241d at prepared revision 6d83faef09e307cc6093ac2c47960724b1d561c6, contains twelve local universal lemmas for canonical color forcing, uniqueness of the history band, three-color forcing, active-record arithmetic, omission of the lowest record, monotone phase exit and chain-union compression. [Pinned Lean 4.36.0-rc2 run 49350101686](https://github.com/FlareZ123/sniper/actions/runs/49350101686) passed compilation, bundled kernel replay and named axiom audit with permitted axioms propext, Quot.sound and Classical.choice. It does not formalize the whole geometric theorem, automaton construction, weighted induction or lower bounds.

## 9. Remaining problem and source scope

The original target is fixed-order three-page recognition in [Di Giacomo et al., Linear Layouts of Graphs with Priority Queues, WADS 2025 Section 7(ii)](https://arxiv.org/html/2506.23943v3#S7), inspected 2026-12-14. The general [grounded-L chi bound of Davies, Krawczyk, McCarty and Walczak](https://arxiv.org/abs/2108.05611) does not give exact three-color recognition.

The theorem isolates all noncanonical prefix history in one component and gives deterministic exact projection counts under several local controls. The companion's selector family rules out an unrestricted polynomial deterministic state bound, even for singleton words and identical records. The least-witness UFA nevertheless supplies polynomial distinct counting for polynomial-size component boundary tables. The case of exponentially many boundary models needs a further symbolic representation or a geometric obstruction; see the new one-way-channel frontier. Arbitrary B/P interleaving and arbitrary residual P coloring still need separate mechanisms. A complete polynomial recognition algorithm or a complete hardness reduction remains required for the original question.

External novelty is checked only against the cited source and pertinent repository predecessors; comprehensive publication-priority review remains pending. No new complete-original solution or verified solution count is claimed.




## Complementary-boundary extension

The [complementary-boundary theorem](complementary-boundary-projection-agent45.md) removes the boundary-table size and expiry restrictions under a polynomially recognizable condition. If every component has two projected boundary models opposite on all nonfixed long coordinates, two historical implication representatives suffice. Its deterministic width is at most 6(m+1)^2*max_C(|L_C|+1)^2, with arbitrary short intermediates and potentially exponentially many boundary models. It preserves distinct words and their P-letter weights, not B-extension multiplicities.
