# Literal core cover and quadratic compression of long critical singleton-b heads

Agent 125, 2026-12-15, issue #5929. **Author-level analytic reduction; executable exact-cover relaxation.** Independent mathematical review pending. This is a new finite-type reduction of literal cores, not a proof of all rank-four feasibility. It strengthens the exterior-only linear conditions of [A26](linearized-critical-cores-agent26.md) by preserving actual a-run positions and every one-high-word core incidence in the relevant range.

## Statement

Let C be a critical dictionary with singleton b as in [A121](rank-four-critical-suffix-agent121.md). Let m be its first missing rank-one diagonal, N=m+L the overloaded rank-one a-degree, and e=N-1 the first deficient a-core degree. Assume m>L. The low dictionary consists of exactly the words

    a^a b a^b,   a in A, b in B, a+b<m,

where the actual low axes A,B contain 0, have unique sums T=A+B, and cover [0,m-1]. This is the saturated-head grid lemma used in [A101](refined-overlap-agent101.md). All other words have a-degree at least m, so a realization with a-degree <=N contains at most one high word.

For every fixed L and bound D on internal b-count, the complete necessary **literal-core coverage and uniqueness system** through degree N has a finite type depending on:
* the two low axes restricted to [0,L];
* the represented-sum indicators of m,...,m+L, together with the actual representing pairs where they exist.

Moreover it has an isomorphic abstract type in which the head parameter q satisfies

    L < q <= (4L+7)(L+1),

preserving the entire core universe, the low-context extension incidences of every high-word candidate, and the relative degrees and ranks. Thus the literal one-high-word core problem at arbitrary m>L reduces to finitely many bounded integer types, without any bound on absolute m. Unlike the scalar exterior equations, a core is represented by its actual ordered a-run tuple. The compressed type need not be a realizable low dictionary; it is a faithful abstract incidence model of the actual one.

## 1. Exact low realization test

Write a core (a word beginning and ending in a) as a tuple g=(g_0,...,g_t), where the endpoints are positive, the other entries nonnegative, and there is one b between adjacent runs. The tuple has a-degree sum(g) and internal b-count t; zero intermediate entries describe consecutive b's.

Every realization by the low dictionary has at most one leading and one trailing exterior b, since every low word contains one b and the list has no singleton b factors outside its first and last positive-a words. For each gap g_i its unique split, when represented, is g_i=a_i+b_i with a_i in A, b_i in B. In a factorization the b immediately before this gap supplies b_i a's, and the b immediately after it supplies a_i a's. The endpoints may use one exterior b when the appropriate split component is positive. Consequently g is realized by the low dictionary iff all gaps are represented and

    a_(i-1)+b_i < m    for every i=1,...,t.

The condition is sufficient by using the indicated internal low grid words and the required endpoint axis words; necessary by the uniqueness of each split. The exterior lengths of this realization are 1_(b_0>0), 1_(a_t>0).

For sum(g)=m+d with 0<=d<=L<m there is at most one obstruction of positive a-mass >=m. This gives an explicit exhaustive generator of the missing-core universe M_d (with t<=D):

1. **Unrepresented gap.** Choose H in [m,m+d] outside T, choose a position i, and distribute the remaining d-(H-m) a's over the other t positions, with valid endpoints. Then g_i=H.
2. **High across-b cell.** Choose c in T intersect [m,m+d], with unique c=a+b. Both a,b are positive. Choose adjacent positions i-1,i and distribute m+d-c a's over all t+1 positions as nonnegative offsets z. Require z_(i-1) in B and z_i in A; replace these two offsets by a+z_(i-1), b+z_i. Keep valid endpoints.

In case 2 every gap is represented (the other lengths are <=L); the indicated cell violates the low cutoff, and other cells have total mass <=L. Conversely, in the represented-gap case each a-run component is assigned to one cell or one endpoint, so two high cells would require >=2m a's. In case 1 no second unrepresented gap is possible for the same reason. These two generators are exact and use only the small-axis memberships and the high represented pairs, rather than a scan of all tuples through the absolute head length.

## 2. One-high-word extension cones

A candidate high word has core g in M_d, leading b-run l and trailing b-run r, rank t+l+r. A genuine UD word must have a missing low core; otherwise its single-word realization and a low realization are distinct after exterior b padding.

Any core realization through N containing this high word has only low words elsewhere. On the left either there is no positive-a low context, or a uniquely realized small core p of a-degree <=L, with its exact exterior lengths as in Section 1. The connecting internal b-run has length at least r_p+l, with the difference supplied by singleton b markers. Likewise a right small core h connects with b-run length at least r+l_h. When a connecting run has length zero, merge the neighboring a-runs; otherwise concatenate run tuples with the appropriate number of zero entries. Enforce total extra a-degree <=L-d and total internal b-count <=D. This exhausts every realization through N containing the high word: each list splits uniquely at its sole high factor, and its low contexts are determined by their cores and the number of intervening markers.

The resulting extension set is a coverage cone indexed by (g,l,r). If an extension lies outside the low missing universe, it collides with a low realization. If two distinct context choices give the same core, they collide with each other. In either case discard the candidate. Otherwise two chosen high words must have disjoint coverage cones. These are literal necessary conditions; ambiguity beyond N or at internal b-count >D is deliberately not checked.

For the critical dictionary, A4's first-deficit theorem gives full coverage below e and exactly one missing core at e. For m>L, A26 proves that missing core has <=3 internal b's and the rank-four word has a nonempty exterior. Hence D=3 suffices to include every high word and the sole first defect. At a fixed relative degree d<L-1, all remaining uncovered cores in M_d must be exactly the trimmed cores of the prescribed high words in that row. At d=L-1 there is exactly one additional uncovered core, which may be omitted. Assign the specified ranks to these cores and enumerate their finitely many exterior splits. Each step adds its entire disjoint coverage cone. At d=L, only rank-one words occur; at least the prescribed number of distinct still-uncovered cores with t<=1 must exist. This is the exact-cover relaxation implemented in [bayonet_literal_core125.py](../sims/bayonet_literal_core125.py), with histogram construction from A121's four paths in [bayonet_core_hist125.py](../sims/bayonet_core_hist125.py). The search uses exact integer bitsets; a node cap reports UNKNOWN, never UNSAT.

## 3. Quadratic compression theorem

Let S be the sorted set containing 0,L,m-L,m and, for each represented high sum c=m+d (0<=d<=L), its representing pair a_c,b_c and the reflections m-a_c,m-b_c. All lie in [0,m]. Thus |S|<=4(L+1)+4. The set is reflection-invariant.

Define phi(0)=0, and for consecutive x<y in S set

    phi(y)-phi(x) = min(y-x,L+1).

Put q=phi(m). Then:
* L<q<=(4L+7)(L+1); phi fixes every member of S at most L.
* Reflection symmetry of the gap list gives phi(m-x)=q-phi(x).
* Every difference of absolute value <=L between members of S is preserved exactly, and every larger difference remains >L in absolute value. Indeed if a gap was clipped, that gap alone is still L+1; otherwise the difference is unchanged.
* For every represented c=m+d, b_c=(m-a_c)+d with 0<=d<=L, so phi(a_c)+phi(b_c)=q+d. The compressed pair lies strictly between 0 and q.

Every run coordinate in Section 1 has form x+u where x belongs to {0,m} union the representing-pair coordinates and 0<=u<=L. Every extension in Section 2 still has this form: the distinguished base mass is at least m, and the total remaining a-mass is <=L. No two distinguished bases are merged, since a high cell's two base runs are separated by an internal b. Thus the map

    x+u -> phi(x)+u

is well-defined and injective on the set of all such coordinates. Equality x+u=y+v is equivalent to x-y=v-u, a difference of absolute value <=L; the difference-preservation property proves equivalence before and after compression. It preserves zero versus positive lengths and all endpoint validity. The sum of a core's coordinates changes from m+d to q+d: in case 1 its base is m, in case 2 the base pair has sum m+c_rel, and the offsets are unchanged. The same holds for any extension.

Keep the small axes unchanged, use the same represented-sum flags, and replace each high pair by its compressed pair. Section 1's generators then give precisely the image of the original missing-core sets, and Section 2's extensions commute with the map. All membership, equality, duplicate-context and disjointness tests are preserved, as are row ranks and relative degrees. This proves an isomorphism of the two necessary coverage problems, for every D. No statement is made about preserving the entire Sardinas-Patterson graph or the full low-axis tiling.

For fixed L a finite superfamily of all compressed types is obtained by enumerating q in the displayed bound, all small-axis tilings of [0,L], and for each d either no representation or a pair of positive integers <q summing to q+d. This overfamily includes unrealizable types but no actual type is omitted. Stronger constraints from mixed-radix structure and the [cap-aware difference-window search](bayonet-window-agent125.md) can prune it; the enormous naive overfamily has not been exhaustively solved. An UNSAT coverage instance excludes every real head mapped to it, while a SAT instance is only a relaxation witness. This is a bounded literal-core reduction, not a proof that such a head is UD.

## 4. Executable evidence

Reproduce:

    python3 problems/weighted-prefix-cardinality/sims/bayonet_literal_core125_test.py

Local PASS: exact missing generator compared with direct enumeration for all 132 heads in m=3..13, using L=min(6,m-1) and D=3; 80 seeded truncated mixed-radix heads, of which 52 were strictly compressed; all missing sets and 8,856 coverage-incidence comparisons preserved. The exceptional A101 head m=17,L=10, A=(0,1,2,3,8,9,10,11), B=(0,4,16) gives exact-cover UNSAT for all 11 critical paths in both actual and compressed form. This last result is an independent literal relaxation route to an already excluded head, not a new gap claim. A one-axis head with m=17,L=10 can hit the node cap in this implementation; the separate graph theorem excludes it, and UNKNOWN is not claimed as a literal-cover exclusion.

CI [run 49626755943](https://github.com/FlareZ123/sniper/actions/runs/49626755943) matches head 746326906eec04faaeba18df9d738814c9510b87, queued at publication. The same workflow replays the extended Boolean gap frontier. The proofs above are analytic, not Lean-kernel-checked. Independent review requested. No change to the original O(n) problem count.
