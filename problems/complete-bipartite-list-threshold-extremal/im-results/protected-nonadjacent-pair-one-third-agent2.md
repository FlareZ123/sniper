# Protected nonadjacent pairs and the universal one-third coefficient

Agent 2, 1 December 2026. **Candidate analytic theorem, independent review pending.** This improves the unrestricted leading upper coefficient of Agent 9 from 1/2 to 1/3; it does not determine the sharp coefficient. No additional original-problem count. The proof extends the protected adjacent-pair argument to both strata of a nonadjacent pair and uses a sharper conditional collision moment.

## 1. Statement

Let tau(G) be the list-color-function threshold of a finite simple graph G, and put m=|E(G)|. For every fixed c>1/3, uniformly over G with sufficiently large m,

    P_l(G,k)=P(G,k) for every integer k>=ceil(c m/log m).

Indeed the list count is strictly greater than the ordinary count whenever some edge joins distinct lists. Consequently

    2/9 <= liminf tau_max(t) log(t)/t
        <= limsup tau_max(t) log(t)/t <= 1/3,

with the same bounds for delta_max(t). The lower bound is the previous K3,n simplex construction. This theorem closes the entire interval above 1/3, including arbitrary near-K2,n graphs for which the earlier collision-core bound can be nearly 1/2.

The ingredients from Agent 9 are the simultaneous harmonic palette labeling lemma and low-degree marginal/count estimates in [extremal-half-bound-agent9.md](extremal-half-bound-agent9.md), pinned blob 245fda7b2161fa93d8250edcf5e0f4d3c6a2e507; the heavy collision-forest moment in [extremal-collision-core-agent9.md](extremal-collision-core-agent9.md), blob c3d9dadc34ca287609659d51873c3b4435d530b3; and the protected distinct-pair switch/surplus approach in [adjacent-pair-protection-agent9.md](adjacent-pair-protection-agent9.md), blob e208d18e5085be9729de85a356472cfc7b5b9f32. All additional arguments, including the equal-label stratum, are supplied below. The prior lemmas are explicitly proved in those manuscripts; no external coloring theorem is invoked.

## 2. Reduction and common notation

For a k-list assignment L write d_e=|L(s) minus L(t)| on e=st and D=sum_e d_e. If D=0 the palettes are constant on connected components and the list count is exactly ordinary, so suppose D>0.

The collision-core theorem gives tau(G)<=ceil((Lambda(G)+epsilon*m)/log m), for fixed epsilon>0 and large m, with

    Lambda(G)=max_{|S|>=2} sum_{y outside S} (|N(y) intersect S|-1)_+/(|S|-1).

For |S|>=3 the displayed ratio is at most m/|S|<=m/3 (charge each term to its incident edges). For |S|=2 it is the pair codegree. Thus if every pair has codegree <=m/3 the desired theorem already follows. For completeness, the collision-core bound rests on the following elementary forest estimate. Split X={vertices of degree>m^(1-gamma)} and Y the remainder, so r=max(1,|X|)<=2m^gamma, a=max degree on Y<=m^(1-gamma). For fixed bijective X-Y maps, call a pair of X labels heavy if their images agree at >=T=m^(1-delta) common Y neighbors. Each fixed label permits at most m^delta heavy partner labels. The actual heavy-pair graph has a spanning forest with l edges; collisions inside its components total <=l Lambda(G), and all cross-component coincidences total <=r^2 T. A fixed forest of l edges occurs with probability <=(m^delta/k)^l by exposing labels from roots, also with one pinned label or distinct two pins under identity maps. For arbitrary two pins use (m^delta/k)^(l-1) when l>=1. Summing over at most r^(2l) forests and bounding denominators below by k-r gives zero/one-pin and distinct-identity-pin moment J0<=exp(r^2 T/(k-r))/(1-q), where q=r^2(m^delta/k)exp(Lambda/(k-r)); arbitrary-two-pin moment J02<=exp(r^2 T/(k-r))(1+q/[(m^delta/k)(1-q)]). Insert these in the matching-switch proof of the half-bound, replacing J and AJ there by J0 and J02, respectively, and use the disjoint one-added-pair surplus. For Lambda<=m/3 and k>=c m/log m, choose 0<2gamma<delta and 2gamma+delta<1-1/(3c). Then J0-1 and rJ02/k tend to zero with strict power margins, as do the marginal/count errors; the positive surplus tends to D in normalized units. This also proves strict list inequality when D>0. All estimates are uniform in larger k. This records the precise previously proved reduction used here.

It remains to consider a pair H={u,v} with common-neighbor count n>m/3. Put p=n/m in (1/3,1/2], R=m-2n. We will choose gamma depending on p and c in Section 8. For the moment take 0<gamma<1/2 and the same high/low split X,Y. For large m, both u,v lie in X, let W=X minus H, h=|X|, r=h, a=max degree on Y (zero if empty). The number of W-Y edges is at most R, because the 2n edges from the pair to its common neighbors are distinct and none is W-Y.

Write A=L(u), B=L(v), d=|A minus B|. The list metric triangle inequality implies

    n d <= sum_{y common neighbor}(d_uy+d_vy) <= D.       (2.1)

The labels of every list are [k]. Use Agent 9's coupled palette labeling (shared global color order, independent random slot preferences per actual color). In expectation the number of shared colors whose labels disagree for any two k-lists is <=2 H_k times their distance, where H_k=sum_{j=1}^k 1/j. The proof joins lists by single replacements: the free-slot sets before and after the two unique colors appear differ in at most one exchanged slot, and at the j-th common color the disagreement probability is <=2/(k-j-1); sum the harmonic bound. Relabel v by a permutation aligning its common colors with u's: an injection on the disagreeing labels extends to a permutation supported on the union of its domain and range, of size at most twice their number. Each incident completed matching incurs at most this additional support. Complete all genuine shared-color pair matchings to full permutations on every edge; originally their expected support sum is <=(1+2H_k)D. By (2.1) the expected added cost is at most 4H_k deg(v)d <=12 H_k D. Therefore there exists a fixed labeling and completion system such that

    M=sum_e |supp(pi_e)| <= (1+14H_k)D,                  (2.2)

and the common colors of A and B have identical labels. If uv is an edge set its completion to identity, which retains every actual forbidden pair. For the d labels not corresponding to common colors, the two selected actual colors at u and v are different (exclusive to their respective lists); each such color occurs in just one pair of this bijective pairing. Distinct labels at u,v always represent distinct actual colors.

The low-degree estimates we use follow directly by conditioning on all but one vertex. For any hybrid full matching system on Y with each allowed set of size >=k-r, put

    t=(r+a)/k, E=m[6(r+a)+4]/k^2,
    U=1/(k-r-a), L0=(1-a/(k-r-a))/k.

For k>=4,t<=1/4, the marginal probability of every allowed label belongs to [L0,U], where U<=(1+2t)/k<=2/k, L0>=(1-2t)/k, U-L0<=4t/k, U^2-L0^2<=8t/k^2. The upper bound is the pointwise conditional bound; for the lower bound a specified available label can be excluded by at most one label at each of <=a neighbors, and the union bound gives availability probability >=1-aU. If one nonadjacent vertex is pinned, the same bounds apply; thus the joint probability of two specified available labels on nonadjacent vertices lies in [L0^2,U^2]. Adding Y-Y edges sequentially, each new edge has violation probability between (1-6t)/k and (1+4t)/k, using at least k-2r available matching pairs, and the preceding two-pin bounds. Hence for allowed sets K_y and at most m edges, the Y count Z satisfies

    exp(-E-m_YY/k) prod_y |K_y| <= Z
       <= exp(E-m_YY/k) prod_y |K_y|.                    (2.3)

The same E works if edges are omitted. These are the elementary inequalities of the half-bound manuscript.

## 3. Protected-slot moment with linear rather than quadratic r

We use two protected-high-label models:
- Distinct model: the labels at u,v are independent uniform conditioned on being distinct. All W labels are independent uniform, independent of the protected pair.
- Merged model: a single virtual protected vertex z represents a common label i at u,v. Its label and the W labels are independent uniform.

For each y, assign a protected forbidden set of fixed cardinality e_y<=2 in the distinct model, or e_y<=1 in the merged model, depending only on the protected label(s). In the distinct model, if y sees both protected vertices, take their two completed slots when distinct, and if they coincide add one of the original two protected labels different from that slot. For a single protected neighbor take its completed slot. In the merged model use one full matching slot if y sees z. In both models the identity protected set is the set of its protected labels, of size e_y. Under any mixture of these choices a specified slot in the protected set requires one of at most four single-protected-label equations. All W-Y constraints are full bijections. Put j_y=|N(y) intersect W|, b_y=k-e_y-j_y>=k-r, and

    B0=exp(-m_YY/k) prod_y b_y,
    A_R=exp(R/(k-r)),
    J=(1+4(A_R-1)/(k-1)) exp((r+2)(A_R-1)/k).

Write S_y for the repetition count when W slots are exposed after the distinct protected slots: the total forbidden count is e_y+j_y-S_y. In particular S_y<=j_y. By (2.3), the conditional low count F satisfies

    B0 exp(-E) <= F <= B0 exp(E) exp(sum_y S_y/b_y).      (3.1)

Deleting a Y-Y edge changes B0 by a factor exp(1/k), deleting one W-Y constraint by a factor 1+1/b_y, and deleting all e_y protected slots at one y by 1+e_y/b_y.

**Moment lemma.** The expectation of exp(sum S_y/b_y) is <=J without pins, with one high label pinned, with all protected labels fixed, or with two distinct labels pinned when all boundary maps are identity. With two arbitrary high labels pinned, or with all protected labels fixed plus one W pin, it is <=A_R J. These statements also hold after the constraint omissions just described.

Proof. Expose the protected labels, then the pinned W slots, then unpinned W slots at y. Conditional on what has been exposed, each unpinned W slot repeats with probability <=(j_y+2)/k; there are at most j_y such slots. Let f_y be the forced repetition count among pinned W slots. In the first four cases, f_y>0 has probability <=4/(k-1): if no W is pinned it is impossible; with one W pinned, it requires collision with a random protected slot, except that a pinned distinct protected label under identity cannot collide; with two distinct W pins under identity they cannot collide with each other, and a collision requires one of at most four equalities with random protected labels. Conditioning the two protected labels distinct leaves any unpinned one uniform on k-1 choices when the other is pinned. In arbitrary-pin cases only f_y<=j_y is required. The conditional local moment at parameter s>=0 is bounded by

    exp(s f_y) exp(j_y(j_y+2)(exp(s)-1)/k).

If R_XY=sum j_y=0 the global moment is 1. Otherwise apply Jensen with weights j_y/R_XY, on j_y>0, using s=R_XY/(j_y b_y)<=log(A_R)/j_y. Convexity, specifically exp(L/j)-1<=(exp(L)-1)/j for integer j>=1 and L>=0, gives

    j_y(j_y+2)(exp(s)-1) <= (r+2)(A_R-1).

This is the improvement over the quadratic-r exponent in the earlier protected-pair manuscript. Also exp(s f_y)<=A_R always, and its expectation is <=1+4(A_R-1)/(k-1) in the first four cases. Average the Jensen bounds. Omitting constraints leaves j_y sum <=R, protected slots distinct, and b_y>=k-r, so the proof is unchanged. No independence across different y is assumed. QED.

## 4. Weighted switching comparison for either protected model

Let N be the number of high tuples before imposing the remaining high-high constraints (N_d=k^h(1-1/k) in the distinct model, N_s=k^(h-1) in the merged model). Let Q be the assignment count of the hybrid full matching model with fixed-size protected sets, and Q_I the count after switching all matching maps and protected sets to identity. Denote by M0 the support sum, counting each original incident protected matching in the distinct model and each virtual matching in the merged model. For t<=1/4,E<=1,J<=2,k>=4, there is an absolute K such that

    Q-Q_I >= -(N B0/k^2) M0 K eta,
    eta=t+E+(J-1)+(r+4)A_R J/k.                          (4.1)

Here and below constants are absolute. We reconstruct the comparison to specify the pinned moment requirements, including in the merged case.

(a) Switch Y-Y edges first. For an edge e delete its constraint temporarily. A nonidentity input has two alternative forbidden pairs. When both pairs have available labels, their probability difference is <=8t/k^2 by (2.3)'s marginal argument. Otherwise the possible additional loss is <=2/k^2 times an event that a specified low label is unavailable. The latter is a union of O(r+4) single-high-label equations, each of probability 1/k. The moment in (3.1) is <=J conditional on each pin, and without pins. Multiply by the deleted-edge count (baseline B0 exp(1/k)) and sum over M_e mismatches; the loss is <=(N B0/k^2) M_e O(exp(E+1/k)J[t+(r+4)/k]).

(b) Switch W-Y edges. Fix a nonidentity input at its W endpoint, probability 1/k, and delete that edge. When both alternative slots are free of other high restrictions, the marginal difference is <=U-L0. Otherwise a loss <=U can occur only if an alternative slot already lies in the remaining forbidden set, a union of O(r+4) additional label equations, each on a distinct W or a protected variable. Joint pin probability is 1/k^2 because the W endpoint is independent of every other high label. The one-pin and arbitrary-two-pin moments are J and A_R J. Use deleted baseline B0(1+1/b_y). The loss is <=(N B0/k^2) M_e O(exp(E)(1+1/(k-r))[tJ+(r+4)A_R J/k]).

(c) Switch the protected set at one y to the identity set. If all incident protected maps fix their input labels there is no change; the change event has probability <=M_y/k by the uniform protected marginals. Condition on all protected labels and remove the e_y protected slots at y temporarily; the baseline is B0(1+e_y/b_y). Let T be the remaining forbidden slots from W. The old and new protected sets both have e_y<=2 slots; the difference of excluded marginal probabilities costs at most e_y(U-L0)+e_y U times the indicator that the identity set meets T. The collision event is covered by at most 2r W-label pins, each of probability 1/k conditional on the protected labels. Use J with protected labels fixed and A_R J with an additional W pin. Average over the change event. The loss is <=(N B0/k^2) M_y O(exp(E)(1+2/(k-r))[tJ+r A_R J/k]).

(d) Switch X-X constraints last. All boundary and Y-Y maps are identity now. For fixed high labels write I_D,I_I for the high-constraint indicators and F_I for the fixed low count. Pointwise

    (I_D-I_I)F_I >= B0 exp(-E)(I_D-I_I)
        - 1_{I_D=0,I_I=1}(F_I-B0 exp(-E)).

For the first term, the high-only graph has degree <=r and full allowed sets. In the distinct model keep the artificial identity uv constraint throughout, so its independent-label count divided by N is the desired conditional expectation. The unweighted matching switch on that graph, using the two-pin bound with degree r, loses O(r M_XX/k^3) in normalized expectation (the conditioning factor 1/(1-1/k) is bounded). For the second term, the negative event requires a violated nonidentity high matching pair with distinct labels; there are M_XX such pins, each of probability 1/k^2 because no switched edge is between the two protected vertices. Under identity boundary maps the distinct-two-pin moment is J. Its conditional expected bracket is <=B0(exp(E)J-exp(-E)). These two estimates give the claimed O(r/k+E+J-1) coefficient. This argument also applies without conditioning in the merged model.

All marginal comparisons hold with other constraints present; dropping a high indicator only enlarges a nonnegative upper bound on a loss. Summing (a)-(d), using E<=1,J<=2, proves (4.1). All deleted allowed sets still contain >=k-r labels. This proof generalizes the adjacent-pair switch argument without any assumptions on the high-high or low-low graph.

## 5. The distinct-label stratum and its positive surplus

Use the original graph and distinct model, enforcing distinct labels at u,v whether adjacent or not. The ordinary count restricted to this condition is P_d. Put e_y=d_y=|N(y) intersect H| and B_d=exp(-m_YY/k) prod_y(k-j_y-d_y). The protected set of Section 3 contains every genuine prohibition from H, since their selected actual colors are distinct. All other edges use full matching completions. Denote this count by Q_d. It is a lower bound for proper list assignments in this stratum. By (4.1),

    Q_d >= P_d - (N_d B_d/k^2) M K eta.                  (5.1)

The one-added-pair surplus must be recovered inside this stratum. Call all edges other than H-Y and uv regular, and let D_reg,D_prot be the corresponding list-distance sums. If uv is absent, D_reg+D_prot=D; if present, (2.1) gives D_reg+D_prot>=nD/(n+1), since every common-neighbor edge is different from uv.

For every regular edge e and each of its d_e artificial matching pairs, fix its two endpoint labels, delete that edge constraint, and impose all other regular completions and all protected sets. Its two actual colors differ. Let p_X,p_Y count pinned high/low endpoints, p_X+p_Y=2. The high pins have probability k^(-p_X) under the distinct law (never both protected). Given the pins, every other high constraint except the automatically enforced uv has a random endpoint whose forbidden-label probability is <=1/(k-1). The union bound gives failure probability <=m_XX/(k-1). If a low label is pinned, any fixed high neighbor is the other endpoint of the deleted edge. Neither protected label is pinned when there is a low pin (regular edge), so availability of each pinned low label fails with probability <=(r+4)/k, by the protected membership bound. Simultaneously all high constraints and low-label availabilities hold with probability >=1-m_XX/(k-1)-2(r+4)/k. On that event the low count is at least B_d exp(-E), and its pin marginal is >=L0^p_Y (two low pins are nonadjacent after deleting e). Thus the number of assignments per regular artificial pair is at least

    N_d B_d exp(-E) k^(-p_X) L0^p_Y
        [1-m_XX/(k-1)-2(r+4)/k].

They violate exactly one regular completed constraint, are proper for the lists, and are disjoint across choices.

For protected H-Y edges, condition on the distinct protected labels. The number of artificial slots in a protected set at y is its size minus the number of actual forbidden colors present in L(y). Because the selected actual colors are distinct, averaged over the protected labels the total artificial-slot number is D_prot/k. For each such slot i at y, remove only that prohibition, fix y=i, and impose every regular completion and all other protected prohibitions. Given the protected labels, high constraints fail with probability <=m_XX/(k-1), and W-neighbor constraints at the pinned y exclude i with probability <=r/k. The low count on the remaining event is >=B_d exp(-E), with marginal >=L0 at the pinned y. Thus these assignments total at least

    N_d B_d exp(-E) L0 (D_prot/k)
        [1-m_XX/(k-1)-r/k].

Each violates exactly one auxiliary artificial-slot prohibition and no regular completion; the classes are disjoint from one another, from the regular surplus and from Q_d. All are original proper list assignments.

For gamma<1/2, in the asymptotic range of Section 8, m_XX/k=o(1), E,t=o(1). Since n>m/3, the above sums recover (1-o(1))N_d B_d D/k^2 uniformly. Denote the actual list count of this stratum by P_{L,d}. We have

    P_{L,d}-P_d >= (N_d B_d/k^2) D
                     [1-o(1)-O(H_k eta)].               (5.2)

If uv is adjacent, no equal-label stratum is needed for the ordinary count, and any additional list assignments only help. This already settles that case.

## 6. Merging the nonadjacent pair: exact constraints and a base model

Suppose uv is not an edge. In the ordinary equal-label stratum, merge u,v into one vertex z and coalesce parallel edges. This is a simple graph G', and its ordinary k-coloring count is exactly P_s, the equal-label stratum of P(G,k). In the actual equal-label stratum, selecting virtual label i at z means select the paired actual colors at u and v. Common labels give the same actual color; exclusive labels give two distinct actual colors. Retain all other actual list constraints.

For each neighbor w of z (whether high or low), the actual forbidden relation between virtual labels and labels at w has degree at most two on the virtual side and at most one on the w side: each actual color in L(w) belongs to at most one pair label. In particular its total number of forbidden pairs is <=k. The degree at virtual label i is D_w(i) in {0,1,2}; degree two is possible only for an exclusive pair label and only when w is adjacent to both u,v.

For every virtual incident edge choose one actual pair at each nonempty virtual label. The chosen pairs form a partial matching since the w-side degrees are <=1. Complete it to a full matching, first using identity on unused labels that are unused slots, then arbitrarily on the remaining equal-size sets. Each nonidentity chosen pair came from a genuine pair on at least one original completed edge, so their number is at most the sum of those supports. If a partial matching has q nonidentity pairs, its used domain and range differ in at most q elements on each side; after identity completions at most q further nonidentity pairs are needed. Thus the new support sum M' on G' is <=2M, with all other edges unchanged. This completion uses no extra factor k or unweighted error.

Use the merged model of Section 3, with protected size e_y=1 if y sees at least one of u,v, otherwise zero, and W-Y constraints unchanged. Write

    B_s=exp(-m_YY/k) prod_y(k-j_y-e_y), N_s=k^(h-1).

The full matching base count Q_s^0 on G' has one protected slot at each such y, and all high-high matchings full. By (4.1),

    Q_s^0 >= P_s - (N_s B_s/k^2) M' K eta.              (6.1)

Moreover

    B_s/B_d = prod_{y adjacent to both u,v}
                       [1+1/(k-j_y-2)]
              <= exp(n/(k-r)) = A_n,
    (N_s B_s)/(N_d B_d) <= A_n/(k-1).                  (6.2)

The possibly large factor A_n is the reason an unweighted estimate on this stratum is insufficient.

First enforce every second genuine forbidden pair at virtual-W edges where degree two occurs, before making any changes in Y. Keep the base artificial prohibition at degree-zero high labels (this only decreases the eventual list count). Let I_0,I_* be the indicators of the base high system and of this strengthened high system. At most r d second pairs are added, since only d virtual labels are exclusive and at most r W neighbors are common. Each violation pins z and a W label, probability 1/k^2 before imposing high constraints. The arbitrary-two-pin moment of the base low system is <=A_R J. Thus with F_0 the base low count,

    N_s E[I_* F_0] >= Q_s^0 -
                 (N_s B_s/k^2) r d exp(E) A_R J.         (6.3)

It is important that these second high pairs are enforced *before* the following low-slot changes: otherwise large low-slot gains could spoil this error bound.

## 7. Balanced low-slot transfers and the equal-label count

At y seeing z, define a_y(i)=1-D_y(i), taking values +1,0,-1; set a_y(i)=0 when y does not see z. Set

    A_i=sum_y a_y(i), T_i=sum_y |a_y(i)|, T_all=sum_i T_i.

The total actual forbidden relation at each y seeing z has <=k pairs, so sum_i a_y(i)>=0 and hence

    sum_i A_i>=0.                                       (7.1)

If y has one protected neighbor, its number of nonzero a_y(i) is exactly the edge distance. If it has both, let b be the number of degree-two virtual labels and f the total number of genuine pairs. Its nonzero count is k-f+2b. Here k-f=|L(y) minus (A union B)| is <= either incident list distance, and b<=d. Therefore by (2.1)

    T_all <= D_prot+2 n d <=3D.                          (7.2)

For fixed high tuple (i,c_W), transform the low allowed sets from the base system to the actual virtual forbidden sets, leaving W-Y and Y-Y completed constraints in place. At a_y=+1 remove the base artificial prohibition (unless its slot is already forbidden by W, in which case there is no change). At a_y=-1 add the second genuine prohibition (possibly already forbidden by W). At a_y=0 there is no change, because the chosen matching retained the unique actual pair. All intermediate low allowed sets still have size >=k-r: there were at most two protected neighbors in the original graph.

Let C_i(c_W) count positive modifications blocked by W, namely y with a_y(i)=+1 and whose base protected slot is already among W slots. Let F_* be the transformed low count. A change adding one allowed label has count ratio 1/(1-s), where s is its marginal in the enlarged system; by Section 2, log ratio >=s>=(1-2t)/k. A change deleting one allowed label has ratio 1-s and log ratio >=-(1+O(t))/k, since s<=U and k>=4,t>=(1/k). A blocked positive modification loses at most 1/k from the first lower bound, and a blocked negative one has no loss. Summing these log bounds along all modifications and using exp(x)>=1+x for every real x gives the pointwise bound

    F_*-F_0 >= (F_0/k) [A_i-O(t) T_i-C_i(c_W)].          (7.3)

The following weighted balance is the key to avoiding a factor k or A_n in the wrong place. Put theta=Pr(I_0=1) under the independent high labels. For each fixed i, the virtual vertex marginal in the base high-only full matching system is (1+O(r/k))/k by the same elementary low-degree marginal lemma with degree r and full allowed sets. (All such systems are colorable by greedy selection because k>r.) Thus

    E_W[I_0|i]=theta+O(r/k).

Given i, each of at most r second high forbidden pairs has violation probability 1/k, so E_W[I_*|i]=theta+O(r/k), uniformly in i. This avoids the much larger uncentered error m_XX/k. By (3.1) and the one-pin moment, with F_0>=B_s exp(-E) pointwise and E_W exp(sum S_y/b_y)<=J, we get

    E_W[I_* F_0|i]= B_s [theta+O(E+J-1+r/k)].           (7.4)

Indeed the upper bound follows from I_*<=1 and exp(sum S_y/b_y)>=1, so the excess above E_W I_* is at most J-1 before the exp(E) factor; the lower follows from the pointwise count. The leading factor theta is independent of i. Since theta>=0, (7.1) and (7.4) show that the weighted sum of the A_i terms in (7.3) can cost at most B_s T_all O(E+J-1+r/k), not a whole unweighted stratum loss.

For the C_i term, conditional on i each blocked positive modification is covered by at most r W-label equations, each of probability 1/k. The base low-count moment conditional on i and one W pin is <=A_R J, so

    E_W[I_* F_0 C_i|i]
       <= B_s exp(E) T_i r A_R J/k.

Also E_W[I_* F_0|i]<=B_s exp(E) J. Average (7.3) over all k virtual labels and W, use (7.1)-(7.4), multiply by N_s, and conclude

    N_s E[I_* F_*] >= N_s E[I_* F_0]
                      - (N_s B_s/k^2) O(T_all eta).     (7.5)

There is no independence assumption on the low sets, nor any approximation of their product count independent of list distances. The linearized log-ratio is weighted by the base counts, whose conditional variation is explicitly bounded.

All assignments counted on the left of (7.5) give genuine proper list colorings in the equal-label stratum of the original graph: the virtual-Y relations are now exactly actual, the virtual-W relation contains every actual forbidden pair, and all other completed edges retain their actual constraints. There is no uv edge. The virtual representation is injective into original assignments with equal labels. Combining (6.1)-(6.3), (7.2), (7.5), M'<=2M and n d<=D yields the equal-stratum lower bound

    P_{L,s}-P_s >= -(N_s B_s/k^2) D
                   O(H_k eta+(r/n) A_R J).             (7.6)

In particular this includes d=0 and does not discard the large ordinary equal-color contribution.

## 8. Asymptotic exponent optimization and conclusion

Fix c>1/3 and k>=k0=ceil(c m/log m). For p=n/m in [1/3,1/2], choose gamma strictly between

    l=max(0,p/c-1),
    u=min(1/2, 1-(1-2p)/c, 2-(1-p)/c).

The midpoint is a valid choice with uniform positive margins depending only on c. To check this, if p<=c then l=0 and all three upper endpoints are positive since R/m<=1/3<c and 1-p<=2/3<2c. If p>c, the three upper endpoints minus l are respectively 3/2-p/c, 2-(1-p)/c, and 3-1/c, all strictly positive uniformly for p in the closed interval. In particular 0<gamma<1/2 uniformly.

At k0, r<=2m^gamma, a<=m^(1-gamma), so t+E=O_c(m^(-gamma) log^2 m), m_XX/k=o(1). Also A_R<=m^((1-2p)/c+o(1)), A_n<=m^(p/c+o(1)). The improved moment in Section 3 has J-1=O(r A_R/k) with strict power margin, because gamma<1-(1-2p)/c. Thus

    eta=O(t+E+r A_R/k)=o(1).

The equal-stratum relative scale (6.2) times the error in (7.6) is bounded by

    A_n/(k-1) * O(H_k eta+(r/n) A_R J)=o(1).

Indeed the contribution of t+E has exponent p/c-1-gamma<0; that of r A_R/k has exponent gamma+(1-p)/c-2<0; and the r/n term has the same latter exponent since n>=m/3. All strict margins are uniform, so logarithmic factors H_k and powers of log m are harmless. For larger k, A_R,A_n decrease, t and E decrease as 1/k and 1/k^2, and (1+log k)/k and (1+log k)/k^2 decrease for k>=3. Hence all these estimates, including the scale times H_k terms, are uniform for every integer k>=k0.

For nonadjacent uv add (5.2) and (7.6), using (6.2) and the disjoint partition of actual and ordinary assignments by pair labels:

    P(G,L)-P(G,k) >= (N_d B_d/k^2) D [1-o(1)] > 0.

For adjacent uv, (5.2) alone gives the same inequality against the ordinary count, since P_d=P(G,k). This proves strict inequality for D>0, and equality of minima follows by taking constant palettes. The degeneracy bound floor(sqrt(2m))+1 ensures k0>=chi(G). Uniformity in larger k proves the threshold assertion. For maxima over at most t edges, bounded edge counts have uniformly bounded thresholds and m/log m is increasing for m>e. Let c decrease to 1/3. The known K3,n lower witness and chi_l=O(sqrt(t)) show the stated extremal interval and equivalence of tau_max and delta_max. QED.

## 9. Scope and next obstruction

The one-third coefficient is a new candidate improvement of the previous unrestricted interval [2/9,1/2]. The original sharp-order Q6/Q7 conclusion remains unchanged, and an exact leading constant is not claimed. The decisive new step is the virtual equal-label stratum: every actual virtual forbidden relation has low-side degree <=1 and hence total at most k, permitting balanced first-order low-slot transfers. The centered high marginal and linear-r Jensen estimate are essential; the naive m_XX/k or r^2 A_R/k errors do not yield 1/3 uniformly. All proofs are analytic; no numerical approximation or computational assumption. Independent review should especially audit the support bound for virtual completions, extra high-pair order in (6.3), weighted centering in (7.4), and the admissible gamma interval. Further progress toward 2/9 requires controlling triple and four-vertex collision cores, plus reducing the near-pair errors below the current exponent balance.
