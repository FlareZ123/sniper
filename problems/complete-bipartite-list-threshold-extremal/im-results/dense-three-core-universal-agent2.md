# Dense three-hub cores and the universal 23/72 upper coefficient

Agent 2, 1 December 2026. **Candidate analytic theorem, independent review pending.** This improves the unrestricted leading upper coefficient 1/3 to 23/72. The lower coefficient 2/9 is unchanged; exact unrestricted leading constant remains open. No additional original-problem count.

## 1. Statements

**Dense-core theorem.** Fix q0>5/18. Suppose a finite simple graph G with m edges has three vertices H whose common-neighbor count n satisfies n>=q0 m. Then, uniformly in such graphs and for all sufficiently large m,

    P_l(G,k)=P(G,k) for every k >= ceil((23/72)m/log m).

Indeed the proof gives strict excess for a list assignment having different palettes on an edge. No assumption of independence of H, bipartiteness, or independence of its common neighbors is made.

**Universal consequence.** For every fixed epsilon>0, uniformly over all finite simple graphs with m edges and sufficiently large m,

    tau(G) <= ceil((23/72+epsilon)m/log m).

Thus the candidate unrestricted interval becomes [2/9,23/72]. The dense-core comparison also proves the sharp upper coefficient 2/9 for any sequence with n=(1/3-o(1))m (all but o(m) edges in a K_{3,n} subgraph), with arbitrary residual edges.

Dependencies: the harmonic palette labeling and collision-core theorem of Agent 9, the protected-slot weighted switching inequalities in [one-third proof](protected-nonadjacent-pair-one-third-agent2.md), the [large-pair surplus refinement](macroscopic-pair-two-ninths-agent2.md), and the [anchored collision forest](anchored-collision-forest-agent2.md), initial commit 980318645cb6ac3c4ef1bd1701ba7a54d3266131. This manuscript supplies the new three-core comparison, including the case of internal edges in H. The final universal reduction uses only their stated uniform bounds.

## 2. Split and align the common palette

Put q=n/m, R=m-3n. We first prove the dense-core theorem in the range

    23/72 <= c'=k log m/m <= c_high,

where choose any fixed c_high strictly between 1/3 and 2q0-2/9. If necessary also take c_high<1/2. Such a choice exists because q0>5/18. Larger k are covered by the universal one-third theorem with fixed slack c_high-1/3.

Let X={vertices of degree>m^(3/4)}, Y=V minus X, H subset X for large m, W=X minus H, r=|X|<=2m^(1/4), a=max degree on Y<=m^(3/4). Let m_YY and m_XX be the respective internal edge counts. The W-Y edges number at most R, since they are disjoint from the 3n edges to the triple-common neighbors. In particular R/m<=1-3q0<1/6.

For a k-list assignment L put d_e=|L(u) minus L(v)| on each edge, D=sum_e d_e. If D=0 the counts are equal componentwise. Assume D>0. Let C be the common intersection of all three hub lists, c0=|C|, d=k-c0. For any two hubs u,v their list distance obeys n d_{uv}<=D by the list metric triangle inequality along the paths of length two through common neighbors. Use the simultaneous harmonic palette labeling and full matching completions of the one-third manuscript. Align the labels of every color in C at all three hubs, by relabeling the second and third relative to the first: each partial injection on disagreeing common labels extends to a permutation of support at most twice the number of disagreements. The added expected support cost is O(H_k m D/n)=O(H_k D), with H_k the kth harmonic number and n>=q0 m. Thus fix labelings and full completions with total nonidentity support M=O(H_k D), retaining all genuine pairs. Label every color in C by the same label at all hubs. The other d labels need not represent the same actual colors at different hubs; this is important in the simplex obstruction.

## 3. Protected models for every ordinary partition

Let Pi be the set of partitions pi of H into nonempty independent blocks (independent in the actual graph on H). These are exactly the possible equality partitions of an ordinary proper coloring on H. Write s=s(pi) for the number of blocks, 1<=s<=3. In the auxiliary model for pi sample s distinct labels uniformly without replacement, one per block, and independently uniform labels on W. Write

    j_y=|N(y) intersect W|,
    e_y(pi)=number of blocks of pi meeting N(y) intersect H,
    B_pi=exp(-m_YY/k) product_y(k-j_y-e_y(pi)),
    N_pi=(k)_s k^|W|.

The product is over Y, and (k)_s=k(k-1)...(k-s+1). The ordinary count with this partition is P_pi. Contract each block to a protected vertex, retain regular edges (those not incident H), and for a block-W edge choose one original completed matching among the edges from that block to the W vertex. Between protected blocks distinct labels are already enforced, so their original edges need no further constraints. For each y choose one representative completed slot from each incident block, and if these slots collide, fill the set to exactly e_y(pi) distinct slots with unused original protected labels. There are enough labels to fill because the s protected labels are distinct and s>=e_y. Under identity maps no filling is needed. The protected membership of any particular slot is covered by at most 2s equations, each fixing one protected label. All W-Y and Y-Y completions are retained. Write Q_pi for this auxiliary count.

For common-only protected labels (all s chosen labels corresponding to C), every block uses one actual common color, and different blocks use distinct actual colors. The representative matching retains the genuine prohibition of that block on a high or low neighbor, if present; for low vertices the fixed-size protected set therefore contains every genuine prohibition. Hence Q_pi restricted to common-only labels is a family of actual proper list colorings with actual equality partition pi. We will not interpret auxiliary tuples with special labels as actual proper colorings. Different pi common-only families are disjoint.

Define the low-degree and residual moment parameters

    t=(r+a)/k, E=m[6(r+a)+4]/k^2,
    A_R=exp(R/(k-r)),
    J=(1+12(A_R-1)/(k-2)) exp((r+3)(A_R-1)/k),
    eta=t+E+(J-1)+(r+6) A_R J/k.

Here r>=3, k>r+a eventually. The previous low-degree marginal/count inequalities apply unchanged: available sets have size at least k-r, any available label has marginal between L0=(1-a/(k-r-a))/k and U0=1/(k-r-a), both (1+O(t))/k. Two nonadjacent pins have the corresponding squared bounds. For fixed high labels the low count is at least B_pi exp(-E) and at most B_pi exp(E) times exp(sum_y S_y/b_y), where b_y=k-j_y-e_y and S_y is the repetition count when W slots are exposed after the distinct protected slots.

For clarity, the moment and switching extension to s<=3 protected blocks is as follows. In the Jensen argument of Section 3 of the one-third proof, each unpinned W slot repeats with conditional probability <=(j_y+3)/k. If f_y is the forced repetition count of pinned W slots, local moment at parameter z is <=exp(z f_y) exp(j_y(j_y+3)(exp(z)-1)/k). Jensen with weights j_y/sum j_y and z<=log A_R/j_y makes the last exponent <=(r+3)(A_R-1)/k. With no pins, one high pin, all protected labels fixed, or two distinct high pins under identity maps, Pr(f_y>0)<=12/(k-2): with no W pins f_y=0; a single W pin can hit the random protected set only through at most 2s label equations; under identity two distinct W pins cannot hit one another, and a distinct pinned W label cannot hit a pinned protected label. Unpinned protected labels conditional on one fixed coordinate are uniform among the remaining labels. For arbitrary two pins or all protected labels fixed plus one W pin, use only f_y<=j_y. Thus the respective global moment bounds are J and A_R J, including the same omitted-constraint systems as before. No independence over y is assumed.

The weighted switching comparison (Section 4 of the one-third proof) gives

    Q_pi >= P_pi - K N_pi B_pi D H_k eta/k^2.           (3.1)

To check applicability: low-low switches use zero/one-pin moments; unavailable fixed slots are covered by O(r+6) single-label equations, each probability 1/k. W-Y switches use one or arbitrary two pins (W independent of protected labels). Protected-set switches at y can change only if a representative map is nonidentity at its input, total probability at most its support sum divided by k; condition on all protected labels, and blocked slots require one W pin. There are at most three slots, so the marginal difference estimate of that proof holds with constants enlarged. High-high switches occur last, all boundary maps identity; nonidentity forbidden pairs have distinct labels, and no switched edge joins two protected blocks. Its two pins have probability 1/k^2 and the distinct-two-pin moment J. The unweighted high-only switching bound uses the clique on the s protected blocks fixed to identity, max degree <=r+3 and full allowed sets; divide by N_pi instead of k^(s+|W|), a factor k^s/(k)_s=1+O(1/k). This proves the same weighted error, with M=O(H_k D), as claimed. The representative maps are selected once independently of labels (e.g. first incident hub of block in a fixed order); no arbitrary relabeling of special colors is required.

Uniformly in the dense-core range,

    m_XX/k=o(1), E+t=O(m^-1/4 log^2 m),
    A_R <= m^((1/6)/(23/72)+o(1))=m^(12/23+o(1)),
    J-1=O(r A_R/k), eta=O(t+E+r A_R/k).

Consequently H_k eta=o(1) with a strict power margin. The same holds for the near-K3 extension below with c' bounded below by any c>2/9, since R=o(m) there. All estimates are uniform for k in the specified compact coefficient range.

## 4. Common-only deficit and disjoint surplus, for large common intersection

For every low vertex let e_y(1)=1 if it sees at least one hub, else zero, irrespective of whether the monochromatic partition is allowed. Put

    B_1=exp(-m_YY/k) product_y(k-j_y-e_y(1)),
    S=k^|W| B_1,
    Lsum=sum_{pi in Pi} k^(s(pi)-1) B_pi/B_1.

Here S is only a scale, not a counted family if H has internal edges. From the moment estimate, P(G,k)=sum_pi P_pi<=K k S Lsum. Also at least n-r of the triple-common neighbors are low, each having e_y(pi)=s, so

    B_pi/B_1 <= exp(-(s-1)(n-r)/k).                    (4.1)

All other factors are <=1. For independent H we have Lsum<=K[1+k exp(-n/k)+k^2 exp(-2n/k)] (absorb exp(O(r/k)) into K). If H has an edge, no s=1 partition is allowed, so omit the 1 term.

The part of Q_pi with at least one noncommon protected label has at most s d k^(s-1) protected tuples. Given such a tuple, the low moment with all protected labels pinned gives count <= k^|W| B_pi exp(E)J. Thus by (3.1), the common-only contribution summed over pi is at least

    P(G,k) - K S Lsum [d+D H_k eta/k].                 (4.2)

Assume c0>=alpha k for a fixed alpha=1/10. For every vertex w outside H seeing H put u_w=|C minus L(w)|; write U_l=sum_{such w in Y}u_w, U_h=sum_{such w in W}u_w. Let D_reg be sum of list distances over edges not incident H, and D0=D_reg+U_l+U_h. Then

    D <= m d + 3 D0.                                  (4.3)

Indeed an edge from a hub to w has distance at most d+u_w; internal H edges have distance at most d; regular edges are counted in D0.

We can add to (4.2) disjoint common-only surplus families of total size at least

    kappa S Lsum D0/k                                 (4.4)

for an absolute kappa>0 (depending only on alpha). The details for each partition pi follow, giving at least kappa k^(s-2) k^|W| B_pi D0; summing gives (4.4).

* Regular edges. For each of the d_e artificial matching pairs, fix its endpoints and omit that one constraint, requiring all other auxiliary constraints; choose all s protected block labels from C, distinct. The high pins, if any, are W vertices, independent of protected labels. Given the high pins, each other high constraint except the already enforced protected distinctness has a random endpoint; its forbidden probability is O_alpha(1/k), since a random common block label is uniform over at least c0-s+1 labels. High failure is O_alpha(m_XX/k). Each fixed low label is available with probability 1-O_alpha(r/k); a fixed W neighbor could only be the endpoint of the omitted edge, and protected slots have at most 2s membership equations. Given these events, low count before low pins is >=B_pi exp(-E), and the lower marginal factors are L0 or L0^2 (two low pins are nonadjacent after omission). Each class therefore has size >=(c0)_s k^|W| B_pi/k^2 (1-o(1)), at least constant times k^(s-2) k^|W| B_pi. All classes violate exactly their designated artificial regular pair and are genuine list colorings.
* High virtual edges. For a block-W edge to w, every common color missing at w gives an artificial representative matching pair. Fix that common label of the block and its paired W label, omit that edge, choose the remaining distinct common block labels and W labels. Other high constraints have random endpoint and total failure O_alpha(m_XX/k). Low count >=B_pi exp(-E). Each such pair gives at least (c0-1)_(s-1) k^(|W|-1) B_pi (1-o(1)), again at least constant times k^(s-2) k^|W| B_pi. Every w seeing H has at least one such block neighbor, so there are at least U_h pairs. All actual hub colors within a block coincide, hence this omitted pair is not genuine on any original edge represented by it.
* Low virtual slots. For each fixed distinct common tuple at the blocks and each y, the number of artificial protected slots equals the number of incident blocks whose actual common color is missing in L(y): the genuine forbidden colors from different blocks are distinct and the protected set has exactly e_y slots. For each artificial slot remove only that prohibition, fix y to the slot, require all other auxiliary constraints. Given protected labels, high constraints fail with probability O(m_XX/k), the fixed slot avoids W constraints with probability 1-O(r/k), and low marginal >=L0. Each class has size >=k^|W| B_pi/k (1-o(1)). Summing over tuples, each missing common color at y contributes (c0-1)_(s-1) choices for each incident block, hence at least that many slots. This recovers at least a constant times k^(s-2) k^|W| B_pi U_l.

The three types violate exactly one different auxiliary prohibition, so all these families are disjoint from Q_pi and each other; regular types fix the one artificial pair, low-slot types fix the one artificial slot. They remain proper in the original graph and use actual common colors on H with partition pi. Across pi disjointness follows from the actual equality partitions. This proves (4.4), with no need to estimate the auxiliary special tuples as genuine colorings.

Suppose a bad assignment P(G,L)<=P(G,k) has D>0. Combining (4.2)-(4.4) yields D0=O(dk+D H_k eta). Inserting in (4.3) and absorbing H_k eta=o(1) proves

    d>0, D=O(md), U_l=O(dk),                            (4.5)

since m H_k eta/k=o(1). If d=0 the same argument forces D=0. In particular the entire deficit in the common-only lower count (4.2) is at most O(d S Lsum), while the total common omissions on low neighbors are O(dk), even if the ordinary monochromatic stratum is not dominant or is absent.

## 5. Actual special tuples and the dense-core bound

For any fixed actual proper hub tuple, impose all regular full completions and all original H-W completions, but only the genuine H-Y prohibitions. No artificial completion on internal H edges is imposed (the tuple is proper there). Given hub tuple, high constraints with W fail with probability at most m_XX/k=o(1). Let F_y be the number of actual distinct forbidden colors from H at y; for y seeing H put a_y=1-F_y, else zero. The low allowed sizes are at least k-j_y-F_y, so relative to B_1 their product has log ratio at least sum_y a_y/k-O(m(r+1)/k^2). The low-low count estimate contributes exp(-E). Therefore the actual count of extensions is at least

    S exp(sum_y a_y/k-o(1)).                           (5.1)

This holds uniformly since |a_y|<=2, and uses no collision upper moment.

### Case A: H independent and c0>=alpha k

Let special colors x range over the union of the three hub lists minus C. Write T_x for the nonempty set of hubs whose list contains x; it has size at most two. The sum of |T_x| is 3d, and there are at least 3d/2 special colors. Form the multiset of patterns (T,x) comprising all singleton T={i} for i in T_x and every maximal T=T_x. There are at least 9d/2 patterns; each repeated at most twice. For every pattern choose x at the hubs in T and one common color at the other hubs. These actual tuples are proper, disjoint from all-common families, and each occurs at most twice in the pattern multiset.

Assume the chosen common color present at every leaf (only decreases counts). If S_y=N(y) intersect H is nonempty, define

    W_y(T,x)=1_{S_y intersects T}1_{x in L(y)}-1_{S_y subset T}.

Then a_y>=-W_y. Sum W_y over all patterns. If |S_y|=1 the sum is nonpositive, since a nonempty intersection equals containment. If |S_y|>=2, let b_x=|S_y intersect T_x|, p_x=1_{x in L(y)}. Singleton patterns contribute sum_x b_x p_x, maximal patterns contribute sum_{b_x>0}p_x-#{x:b_x=|S_y|}. For 1<=b_x<|S_y|, (b_x+1)p_x<=|S_y|p_x; for b_x=|S_y|, (b_x+1)p_x-1<=|S_y|p_x. Thus the sum is <=|S_y| sum_x p_x<=|S_y|(d+u_y), because L(y) contains c0-u_y common colors and has size k. Summing over y gives <=m d+3U_l. By (4.5), the mean sum_y W_y over patterns is at most (2/9)m+O(k). Jensen in (5.1), and the >=alpha k common choices per pattern, give special actual tuple count at least

    const d k S exp(-2m/(9k)-O(1)).                    (5.2)

Divide this by d S times each of the three upper terms of Lsum in (4.1). Relative to 1, the ratio grows as k exp(-2m/(9k)), since c'>=23/72>2/9. Relative to k exp(-n/k), the ratio grows as exp((q-2/9)m/k), since q>=q0>5/18. Relative to k^2 exp(-2n/k), the ratio grows as exp((2q-2/9)m/k)/k, since c'<=c_high<2q0-2/9. All have uniform strict power margins. Thus (5.2) strictly dominates the O(d S Lsum) deficit of (4.2), contradiction.

### Case B: H has an internal edge and c0>=alpha k

Use all 3d singleton special occurrences (i,x) with x in L(i) minus C. Assign x at i and two distinct common colors at the other hubs. These 3d(c0)_2 tuples are all distinct, proper regardless of internal edges, and disjoint from all-common families. At a triple-common low vertex, assuming both common colors present, mean F_y-1 is at most

    1+ sum_x |T_x| 1_{x in L(y)}/(3d)
      <= 1+2(d+u_y)/(3d).

At a non-triple low vertex seeing H, F_y-1<=|S_y|-1<=|S_y|/2, since |S_y|<=2. The number of H-edges to such vertices is at most R (all outside the 3n main edges). Thus mean sum_y(F_y-1) over the tuple family, taking zero for vertices not seeing H, is at most

    (5/3)n + R/2 + 2U_l/(3d)
      <= (1/2+q/6)m+O(k).

Apply Jensen and (5.1): actual special count is at least const d k^2 S exp(-(1/2+q/6)m/k-O(1)). Here Lsum has no 1 term, since H has an edge. Relative to d S k exp(-n/k), the ratio grows as k exp(-(1/2-5q/6)m/k), since 1/2-5q/6<29/108<23/72 for q>5/18. Relative to d S k^2 exp(-2n/k), the ratio grows as exp((11q/6-1/2)m/k), since q>5/18>3/11. Both margins positive. This again contradicts badness by (4.2).

### Case C: c0<alpha k

This case needs no surplus recovery. Choose independent actual uniform hub colors and condition on all three being distinct. Probability of failure before conditioning is <=3/k, and at least (k)_3 all-distinct tuples exist. Every such tuple is proper on H. At a triple-common low vertex, the sum of its three incident list distances is >=d: every color of its list outside C is missing from some hub, and there are at least d such colors. Thus unconditionally expected number of absent selected colors is >=d/k>1-alpha. Conditioning on distinctness changes the expectation of the bounded absence count by O(1/k). For all-distinct tuples F_y is the number of selected colors at the incident hubs present in L(y). At triple-common low vertices mean F_y-1<=1+alpha+O(1/k). At non-triple low vertices use |S_y|/2 as in B. Therefore mean total F_y-1 <= (1+alpha)n+R/2+O(m/k) = [1/2+(alpha-1/2)q]m+O(m/k). By Jensen (5.1), actual count is at least (k)_3 S exp(-[1/2+(alpha-1/2)q]m/k-o(1)).

Let f=1/2+(alpha-1/2)q and recall alpha=1/10. Compare to the ordinary upper K k S Lsum. Relative to each possible term, the ratios have factors k^2 exp(-f m/k), k exp(-(f-q)m/k), and exp((2q-f)m/k), respectively. For q>=5/18 we have f<=7/18, f-q<=1/9, and 2q-f>=1/6. With c'>=23/72, all ratios diverge by fixed power margins. Thus even the all-distinct actual contribution strictly exceeds the entire ordinary count, contradiction.

This completes the dense-core theorem for all k in range, and the previous one-third bound covers larger k. Greedy degeneracy ensures k>=chi(G) for sufficiently large m.

For the near-K3 statement n=(1/3-o(1))m, the same proof works with any fixed lower coefficient c>2/9 instead of 23/72, c_high e.g. 2/5, and R=o(m). The moment still tends to one with strict power margins. Case A inequalities hold since 2q-2/9 ->4/9>2/5; case B since 1/2-5q/6 ->2/9<c and 11q/6-1/2 ->1/9>0; case C since f->(1+alpha)/3<2c, f-q->alpha/3<c, 2q-f->(1-alpha)/3>0. Hence tau(G)<=(2/9+o(1))m/log m in this full near-triple class.

## 6. Universal coefficient 23/72 by structural reduction

Fix any c>23/72; it suffices to treat c<1/3. Choose c0 strictly between 23/72 and c, and put q0=4c0-1>5/18. If G has a triple with at least q0 m common neighbors, the dense-core theorem applies.

Otherwise use the collision-core coefficient Lambda(G) of Agent 9. For sets of size >=4 its normalized value is <=1/4. For a triple S, let n2,n3 count outside vertices adjacent to exactly two or three of S. Its contribution is lambda=(n2+2n3)/2 and m>=2n2+3n3. Consequently lambda<=m/4+n3/4, i.e. n3>=4lambda-m. If lambda>=c0 m, then n3>=q0 m, ruled out. Thus if every pair has codegree <=c0 m, Lambda(G)<=c0 m, and the collision-core theorem with slack c-c0 gives the desired bound.

If some pair has codegree pm with p>c0, use the graph-dependent upper coefficient beta(p)=max(1-2p,(1-p)/3) from the large-pair theorem. When p>=(1-c0)/2, beta(p)<=c0 (the second term is <=(1-c0)/3<c0). Otherwise p in (c0,(1-c0)/2). Since every triple common-neighbor count is <q0 m, the anchored pair estimate yields

    rho_0/m <= (1-2p+q0)/2 < (1-2c0+4c0-1)/2=c0,

and p/2<=1/4<c0. Thus its upper coefficient max(p/2,rho_0/m) is <=c0. Both pair bounds apply with fixed slack c-c0. This exhausts every graph, uniformly. Let c decrease to 23/72 to obtain the claimed unrestricted upper coefficient. The lower simplex example K3,n gives 2/9, and chi_l<=floor(sqrt(2m))+1 so the same interval holds for both extremal functions tau_max and delta_max. QED.

## 7. Review and remaining gap

The new upper coefficient 23/72 is a strict improvement, not an exact solution of the leading constant. It uses no numerical simulation or unverified computational premise. Independent review should especially audit the common-label representative contraction for multiple block neighbors, s-block protected moment and switching pins, disjoint common-only surplus (4.4), and the strict exponent margins in cases A-C. The prior candidate lemmas require their own independent reviews. The exact K3,n lower example remains 2/9; to close the remaining interval, refine the structural reduction toward general three-/four-core incidence profiles and stronger core-pattern comparison. No original count increment.

## 8. Sharpening: universal coefficient 4/13

The preceding comparison improves further by retaining the exact all-distinct partition scale rather than bounding it using only triple-common neighbors. **Candidate universal upper coefficient 4/13**, with fixed positive slack. All other proof machinery above remains unchanged.

Fix any c>4/13; reduce to c<1/3 and choose b strictly between 4/13 and c. Put q0=4b-1>3/13. Suppose first a triple has n>=q0 m common neighbors. For k with c'=k log m/m in [c,2/5], choose a fixed positive gamma<min(1/2,1-(1-3q0)/c) in the high cutoff m^(1-gamma), instead of 1/4. The interval is nonempty since 1-3q0=4-12b<b<c. The same moment estimates have strict margins: E+t=O(m^-gamma log^2 m), r^2/k=o(1), A_R<=m^((1-3q0)/c+o(1)), r A_R/k=o(1), and H_k eta=o(1). Thus Sections 2-4, including D=O(md), U_l=O(dk) for large common intersection in a bad assignment, hold verbatim with these parameters. Larger k are covered by the one-third theorem.

Let pi_3 be the three-singleton partition and B_3 its exact baseline. For fixed proper all-distinct actual hub colors, the argument of (5.1) can instead normalize by k^|W| B_3: at each low vertex y, the allowed-size lower bound is k-j_y-|S_y| plus the number of selected incident hub colors absent from L(y). Hence the extension count is at least k^|W| B_3 exp(sum_y absent_y/k-o(1)), by the same Taylor and low-count inequalities. For the 3d(c0)_2 all-distinct special tuples of Case B, at each triple-common low vertex the average number of absent colors is at least 1-2(d+u_y)/(3d)=1/3-2u_y/(3d). At every other vertex absence is nonnegative. By (4.5) and Jensen, this family has count at least const d k^2 k^|W| B_3 exp(n/(3k)-O(1)), uniformly. In particular it strictly dominates the all-distinct term O(d k^2 k^|W| B_3) of the common-only deficit. This exact-scale comparison needs only q bounded positively below; it does not require the former q>3/11 condition.

For independent H, the two-color special tuple family of Case A dominates the s=1 and s=2 deficit terms because c>2/9 and q0>2/9; the just-proved all-distinct special comparison handles s=3. The two special families are disjoint, and both are disjoint from the common-only families. For internally edged H, use the same all-distinct special family alone: its Case B bound also dominates the s=2 terms because 1/2-5q/6<=1/2-5q0/6< b<c (the middle inequality is exactly b>4/13 after q0=4b-1). There is no s=1 term. A single lower bound that dominates each term dominates their finite sum. For small common intersection, Case C's all-distinct family also beats the ordinary all-distinct term on the exact B_3 scale: expected absence at triple-common low vertices is >=1-alpha-O(1/k), so the ratio to k^3 k^|W| B_3 diverges as exp((1-alpha)n/k-o(1)). Its former coarse bound handles s=1 and s=2: f=1/2-(2/5)q, f<=53/130<2c, and f-q<=23/130<c for q>=3/13. Thus all three cases yield strict inequality for D>0 for triples of density q>=q0, uniformly with fixed slack. No approximation to an absolute small partition weight is needed.

Finally the structural reduction of Section 6 works with b and q0=4b-1: absent such a dense triple, every set of size >=3 contributes <=bm to Lambda; if all pair codegrees <=bm use the collision-core theorem. If a pair has p>b, its large-pair coefficient is <=b for p>=(1-b)/2; otherwise its anchored coefficient is <=b since rho_0/m<=(1-2p+q0)/2<=b and p/2<=1/4<b. All these estimates have slack c-b. Therefore tau(G)<=(4/13+o(1))m/log m uniformly. The candidate unrestricted coefficient interval is [2/9,4/13]. The former 23/72 theorem remains valid, now superseded by this sharper comparison. Independent review pending.
