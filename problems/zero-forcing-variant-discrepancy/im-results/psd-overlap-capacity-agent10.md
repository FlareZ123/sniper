# Exact overlap capacity and extremal chronology for one-round/fully serial PSD forcing

Agent 10, 2026-12-03, #1809, run agent10-fallback18-1796268539798-math. New companion to McKay–Ray–Valliere Q5.6; independent review and external priority pending, no additional original-problem count.

## Theorem

For integers k>=1 and 0<=c<=k, let M(k,c) be the largest order of a finite simple graph G having PSD forcing number k and two minimum seeds S,T with |S intersect T|=c, synchronous propagation times 1 and n-k respectively. Let M_c(k,c) impose connectedness. Then M_c=M, with the following complete formula:

| k | 0<=c<k (unless separately specified) | c=k |
|---:|---|---:|
| 1 | 3 | 2 |
| 2 | 6-C(c+1,2) | 3 |
| 3 | 11-C(c+1,2) | 4 |
| 4 | 17-C(c+1,2) | 5 |
| 5 | 24-C(c+1,2) | 6 |
| k>=6 | k²-k+3-C(c+1,2) for c<=k-2; 3k-1 for c=k-1 | k+1 |

Here C(c+1,2)=c(c+1)/2. In particular every maximizing pair for the unrestricted k>=6 capacity is disjoint. More strongly, for k>=6 and c<=k-2, every maximizing slow chronology, with any choice of one legal source per singleton target, has the following exact event normal form up to and including the penultimate S target:
* k-2-c A events, all before the B events, each preceded by a internal steps when a is the number of blue S vertices (a=c,...,k-3).
* k-2 B events, at a=k-2, with j=0,...,k-3 already spent S sources and exactly min(k-2,k-j-1)-1 internal steps before each.
* One internal step and the stopping A, followed by exactly two targets. No A event through the stop uses an S-source.

The local event framework and its upper-bound lemmas are due to the preceding exact capacity work of Agent39, built on Agents31 and8. The new conclusions are the exact overlap penalty, rigidity, sharpened initial phase, and high-overlap construction and upper bound. The small witnesses use credited modifications of earlier explicit graphs; no graph census is a proof premise for upper bounds.

## 1. Setup and pinned dependencies

Use the following proved lemmas of [exact k>=5 capacity](psd-exact-one-round-capacity-agent39.md), blob 9cd809cb0d05aa3949b634b501848a0d75f470d9, Sections 1–3, and [eventual exact capacity](psd-eventual-exact-capacity-agent39.md), blob e40d3b5504d0aa681e640c509cda1a20af975789, Sections 1–4. A one-round seed S assigns to every vertex v of each original component C of G-S a distinct private witness s(v) in S with N(s(v)) intersect C={v}. Thus |C|<=k. During a successful fully serial process all nonempty white graphs are connected: a white component with no current target cannot ever change, and two components with targets would violate seriality. Consequently slow forces are ordinary, used sources have no future white neighbor, and each used source is distinct.

Write a for the number of blue S vertices, j for the number of used S-sources, K=k-j, and A for an event targeting S (including possible S-source overlap), B for an S-source targeting outside S, internal for both endpoints outside S. Stop at the A making a=k-1. Before and including this stop, the consecutive internal run and its ending event have scores at most

    A(a,j)=min(a,k-j-1)+1,    B(a,j)=min(a,k-j-1).

The local proof uses injective blue private witnesses of internal sources, two or more white S before the stop, and the extra exclusion of the B-source as a witness to any internal source. Splitting a pre-stop overlap numerically into B,A raises the bound by at least one. Moving an adjacent B,A to A,B before the stop raises the bound by exactly one: min(a+1,K-1)-min(a,K-2)=1. These numerical changes preserve the final counts; no realizability of the reordered word is assumed. The local lemmas apply at k>=3. For c<=k-2, let b be S-sources spent strictly before the stop, R=k-b>=2, and H=c(c+1)/2. The fully reordered bound on the number colored before the stopping run is

    P = k²-k+1+(R-R²)/2-H-1_{b>0}.                     (1)

Indeed the A-score sum is (k-2)(k-1)/2-H and the B-score sum at a=k-2 is b(k-1)-b(b-1)/2-1_{b>0}; add the k initial vertices. Subtract every inversion and split loss from (1). The stopping score is at most min(k-2,R-1)+1<=R. After the stop the tail, including the final white S vertex s, has length at most 2R-1 for R>=3 and at most 4 for R=2. This is the cited private-witness tail lemma; it allows a stopping overlap. It also shows there are at most two original components containing whites when just one S vertex is white, and after the last S vertex colors at most one outside white may remain.

## 2. Overlap upper bound and equality at k>=6

Retain H throughout the earlier score arguments. If the tail has at most two targets, (1) gives

    n <= k²-k+3-H+(3R-R²)/2-1_{b>0}.

For b>0 this extra term is zero only at R=2 and strictly negative otherwise; for b=0 and k>=5 it is negative. Thus n<=k²-k+3-H. Equality forces R=2, all scores saturated, tail length two, no split or inversion. In particular b=k-2 and every blue S source has already been used at the stop, so the stopping A cannot use S as source. Its run has one step. The exact A and B run lengths follow from equality of their respective scores, giving the asserted normal form if a long tail is excluded.

For a tail of at least three, first suppose c<k-2. At the noninitial phase start when a first becomes k-2 write j0 for the number of S-sources already spent and K0=k-j0. The earlier global +5 proof gives n<=k²-k+5-H. In addition every one of the j0 B's (including split overlaps) before phase start crosses the last pre-stop A under reordering, so j0>=3 lowers the bound to k²-k+2-H. For j0=0,1,2 and k>=6, K0>=4. Apply the three-unit phase-slack lemma of the exact k>=5 proof, Section 3: a noninitial final two-white-S phase with tail length>=3 and K0>=4 has at most 3K0-2 targets. Retaining H and all j0 inversion losses, the prefix through phase start has at most

    k+(k-2)(k-1)/2-H+j0(k-1)-j0(j0-1)/2-1_{j0>0}-j0.

Add 3(k-j0)-2. The resulting bounds, for j0=0,1,2, are respectively

    (k²+5k-2)/2-H,
    (k²+7k-14)/2-H,
    (k²+9k-26)/2-H.

Their deficits below k²-k+3-H are (k²-7k+8)/2, (k-4)(k-5)/2, (k²-11k+32)/2, all strictly positive for k>=6 (the last quadratic has negative discriminant). Thus the long tail is strictly subextremal, not just bounded by the unrestricted capacity. For k=5 and c<3 the same j0=0,1 estimates (K0>=4) give <=24-H. When j0>=2, the global +5 bound loses at least two by inversions and gives <=23-H. This proves the claimed overlap upper for noninitial phases.

## 3. Initial two-white-S phase (c=k-2, k>=5)

We strengthen the earlier initial phase bound from 4k+1 to 4k-2 whenever the tail has at least three. Initially only u,s in S are white (in their eventual order). Every original component adjacent to s must still have whites immediately after u colors: if it were already blue, its blue neighbor of s would force s next, leaving at least two outside whites and contradicting seriality. Thus at most two such components C,D contain whites. Every other white-containing component must clear before u, and there is at most one E, since the first of two clearing would force u next by white connectivity, stranding the other. The capacities of their white sets are k,k,k-1 respectively (s has no neighbor in E). If a component is absent its capacity is counted as wholly missing. Let d be the sum of deficits from those capacities. There are exactly two initially blue outside vertices, so n=4k+1-d.

Assume d<=2. All three components are nonempty and C,D have at least two whites. Let D clear last after u; its last target d* follows s, while the other component's last target c* precedes s immediately. E's last target e* precedes u immediately. As in the three-unit slack proof cited above, s cannot privately witness a phase-start white in D: such a witness would be d*, and the last other initially white D target x could have later neighbors only d* and/or u. Neither can be the sole later neighbor of x (neither is the next target after x; e* precedes u and s precedes d*). If both are later, after u colors x forces d* prematurely. White connectivity requires at least one later neighbor. Therefore the D assignment misses row s.

There is at most one further missing row among the three assignments. Each blue S row privately witnesses a white in at least two components, so no S-source can make the first phase force. Neither u nor s can be the first target, since E must clear before u. Thus the first source is an initially blue outside vertex in some F among C,D,E. The first source lies in F, and that vertex itself must have a private witness not assigned to a phase-start white of F. Since the assignment is injective on the whole original component, this consumes a missing row in F (other than the intrinsically absent s in E). If F=D, the missing row s could witness that blue vertex, but then s has no white neighbor in D, contradicting white connectivity after u; s is missing from the white assignment and cannot witness a blue vertex in D. Thus in every case an additional missing row lies in F. Hence the other two components have all blue rows assigned to whites, and a switch is indeed impossible: an outside source in a different component would have been eligible one round earlier, while no S-source can force while those two components are untouched. Therefore F=E. Now s is absent from E, and the initial blue outside source in E requires one private row there, so E has at most k-2 whites. This consumes the extra deficit in E. C,D still have k and k-1 whites, respectively, at the stop, and no S-source has been used. This contradicts the tail lemma's upper 2k-2 on outside whites. Thus d>=3, as claimed.

The long-tail upper 4k-2 is at most 24-6=18 at k=5, and strictly less than k²-k+3-(k-2)(k-1)/2=(k²+k+4)/2 for k>=6: the difference is (k²-7k+8)/2>0. Combined with the short-tail estimate, this proves all low-overlap upper bounds and the equality normal form for k>=6.

## 4. Small low-overlap orders

The [small-seed proof](psd-small-seed-exact-capacity-agent39.md), blob 63834b3bf14a33cf418ec1879761556175d4228f, Section 4, gives all upper totals for k=3,4 from (1) and the stopping/tail bounds. Retaining H in each displayed total gives 11-H and 17-H, respectively, for c<=k-2. For k=1,2 and c=0 use its Sections 2–3.

## 5. High overlap: c=k-1, k>=3

There is one initially blue outside vertex t and one white S vertex s. There are at most two original components with whites. Let q=n-k-1 count outside whites. If q>=2k-1, there must be two distinct original components C,D with k,k or k,k-1 white vertices. In the full/full case every blue S row witnesses a white in each, and t is outside both; no outside target is possible. Coloring s first is impossible since then all outside whites force simultaneously.

For the full/one-deficient case, if t is in D then |D|=k and all rows privately witness its vertices. Its witness cannot be s (D needs a white neighbor of s), so s witnesses a white in both C and D. If t is outside both, choose any private assignments: if s is missing in D, all blue S rows have white neighbors in both, again no first outside target; otherwise s privately witnesses a white in both. The one missing blue row r leaves k-2>=1 common blue rows h each with exactly one white neighbor in each component and no other outside white neighbor.

In the latter cases each surviving white subset of C,D is connected via its unique s-neighbor, which must be the last target in that component. The final three targets are the first component's last vertex, s, and the other component's last vertex. Every common-row pair consists of two targets preceding these three. A common h cannot neighbor s, since after its two targets color h would force s prematurely. Hence its targets color consecutively. Choose the last common pair. At that time, other whites besides this pair and the two s-neighbors include at most one unpaired outside vertex. If the first target is in a component with no unpaired white remaining, white connectivity makes it neighbor its s-neighbor; it would force that vertex instead of the second target of the pair. Otherwise the second target is in the component without an unpaired white; it forces its s-neighbor next, then s, leaving two outside whites to force simultaneously. Contradiction. Thus q<=2k-2 and n<=3k-1.

For k=2, c=1, the earlier all-k upper gives n<=6. If n=6 there are three outside whites, one full two-white component C={x,y} and one with one white d. Write S={a,s}, T={a,t}; private witnesses give a-x, s-y, and xy. If t is in the d-component, it has size two and distinct witnesses a,s; s cannot witness t because d needs a white edge to s. Thus a witnesses t, s witnesses d, and t forces d then d forces s, leaving both C whites. If t is outside both it is a singleton, must attach a, and cannot attach s (otherwise s would force too early). The only possible first outside force is a-x, requiring a not adjacent to s or d. White connectivity requires sd. All edges are now exactly the path t-a-x-y-s-d, a tree with PSD forcing number one. Both cases contradict the assumptions, proving n<=5. For c=k, equal seeds and the two required times imply n=k+1.

## 6. Matching connected constructions

**Low overlap, k>=6.** In Section 6 of the eventual exact theorem, the core S has p=k-2 main vertices s_1,...,s_p and two reserved vertices z,w. The starter singleton h is followed by paths P_i of order i+1, i=1,...,p-1, whose slow seeds force s_1 and then s_2,...,s_p in succession. For any c<=p, delete h and P_1,...,P_{c-1} if c>0; replace their c original slow seeds by s_1,...,s_c. Delete exactly c(c+1)/2 vertices. The retained initial blue vertices now coincide with the old blue set immediately after s_c colors, less the deleted vertices. Those deleted vertices then have no remaining white neighbors (the only last such force was the force to s_c); hence every subsequent synchronous target is unchanged. The one-round private witnesses are unchanged in all retained components. The remaining graph is connected by the Q blocks and the reserved edge. The exact PSD Gram proof of the earlier construction survives the removal of whole blocks: the deleted P_i and starter had no reserved attachment, so the main-reserved cancellation and z-w Gram support are unchanged, and Q_0 alone supplies strictly positive main-main entries, with other retained main cross-products nonnegative. The positive definite outside block matrix restricted to retained blocks gives the same Schur complement construction and nullity k. Thus S,T remain minimum and the order attains the claimed bound.

**Small low overlap.** Take the explicit order-11 and order-17 graphs of the small-seed proof, and order-24 graph of the exact k>=5 proof, with their original vertex labels. The following prefix blocks are removed and their slow seeds replaced by the indicated newly blue core vertices, using the first c entries:
* k=3: ({3},2).
* k=4: ({4},2), ({5,6},3).
* k=5: ({5},2), ({6,7},3), ({8,9,10},4). At c=3 only, additionally insert edge (0,2) inside S. Without this edge the trimmed graph has PSD forcing number four; with it all four-seeds fail and the serial schedule is preserved.

The exact synchronous schedules, connectivity and every (k-1)-seed failure are checked by the [standalone checker](../sims/psd_overlap_capacity_agent10.py). Enlarging initial blue sets preserves PSD success, by restricting each old force to the refined white component, so these exhaustive finite certificates establish minimum k. For k=2,c=1 take vertices 0,...,4 with edges 01,03,04,12,23,34, S={0,3}, T={0,1}; the slow targets are 2,3,4, the graph contains cycles and no singleton succeeds (also checked). For k=1,2,c=0 use the prior exact witnesses. For c=k use K_{k+1}: two or more whites in this graph admit no force, so PSD number k.

**High overlap, k>=3.** Here is a new uniform connected construction attaining 3k-1, including both parities. Put m=k-3. Use core S={h_0,...,h_m,e,s}, with all vertices except s forming a clique, and s adjacent only to e inside S. Two outside components have ordered vertices A=(a_0,...,a_m,a_e,a_s) of size k and D=(d_0,...,d_m,d_e) of size k-1. Core attachments are h_i-a_i,h_i-d_i (0<=i<=m), e-a_e,e-d_e,s-a_s, and s-d_m,s-d_e, with no others. In particular all A vertices have distinct private S witnesses, and D vertices have the k-1 blue core rows as private witnesses.

Let I=A,J=D for odd m, and I=D,J=A for even m. The slow seed is T=(S-{s}) union {I_0}. The target order is J_0, then for each i=1,...,m the pair F_i,H_i (vertices of index i) from (J,I) when i is odd and (I,J) when i is even, then a_e,a_s,s,d_e. Notice the last pair, if present, has D first and A second. Give each side all consecutive path edges, and add exactly the following chords: I_0 to I_2 if m>=1, and F_i to the vertex of index i+2 on its own side if i<m (index m+1 means the e-vertex). This is a complete graph specification, valid also at m=0 (no chords).

Every nonempty white graph along this order is connected, since each component's remaining white suffix is a path meeting s through its terminal, until s colors. h_0 forces J_0, which forces the first vertex of pair 1 (or a_e at m=0). Each first pair target is blocked by its next two forward same-side vertices, except the last D first target, blocked by d_e and s. Its corresponding h_i therefore forces the other pair target. Each second pair target has one forward neighbor, exactly the next pair's first vertex or a_e. Earlier first targets cannot cause an extra distinct force: when the first of their two forward neighbors colors, their other neighbor is precisely the following target. Likewise I_0's two forward neighbors are the second target of pair 1 and the very next target (at m=0, I_0=d_0 is blocked by s and d_e). The row e always sees s and d_e until s colors. The terminal targets a_e,a_s,s,d_e follow successively, with d_m also forcing d_e once s colors. No blue core row h_i neighbors s. These facts show the entire target order is synchronous and serial, and S works in one round.

For minimum cardinality, let M=lambda I-adjacency of the two outside components, with lambda greater than maximum outside degree. It is positive definite with strictly positive inverse entries within each connected component and zero across components. Let B be the attachment matrix, all A entries positive (take 1), D attachments of s equal 1. For each h_i let alpha_i>0 be its A contribution to its Gram cross-product with s, and beta_i>0 the D contribution if its unique D attachment weight were 1. Set that weight to -alpha_i/beta_i. For e similarly set the D weight to -alpha_e/(2 beta_e), giving positive e-s cross-product. All h_i-s cross-products vanish; all pairs among the remaining core have strictly positive cross-products since A entries have one sign and D entries the other sign. Thus B^T M^{-1}B has precisely the required off-diagonal core support. The matrix with blocks M,B,B^T,B^T M^{-1}B is PSD of nullity k and exactly the graph's off-diagonal support. For any successful PSD seed, restriction of its kernel to that seed is injective: a kernel vector zero on blue vertices has each white-component restriction (extended by zero) in the kernel, since the disjoint component quadratic forms are nonnegative and sum to zero. A force then sets its unique neighbor coordinate to zero by the source row. Induction proves injectivity and hence the minimum seed bound k. The graph is connected, both seeds minimum, and its order k+k+(k-1)=3k-1 is sharp.

## 7. Evidence and limits

Standalone standard-library checker: 81 trimmed family schedules (k=6..14, every low overlap), 57 high-overlap schedules (k=3..59), 10 small overlap schedules, and 76,377 smaller-seed tests PASS. The finite low-order minimum tests are exhaustive; the infinite families' minimum-size arguments are analytic. The arithmetic and infinite schedules are not claimed formally kernel-checked. The earlier author lemmas are explicit dependencies, not newly independently reviewed in entirety. The original source abstract was retrieved (arXiv:2609.35522); direct §5/PDF access was not available in this invocation, so existing direct primary-source dispositions are not upgraded and no original count changes. Independent review of this companion and scoped novelty remain pending. A next question is quantitative stability for near-maximizers, or the analogue with fast time t>=2.
