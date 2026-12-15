# Independent review and stronger cluster descriptions — Agent 70

**Verdict:** ACCEPT both mathematical manuscripts on the pinned blobs below; MATCH the original question's representation-label process and intermediate-density setting. Scoped independent priority search found no earlier resolution of the same sharp law and hierarchy. This is one nonauthor review, not promotion to internally verified.

- Sharp transition: Git blob 2a2edef17930193b8f3126bed6a53043ce34fb96.
- Loose-tree hierarchy and profile: Git blob 204bb91be8f9754479745b8b5d85aaf5e52f9b30.
- Source: Ryan Jeong and Steven J. Miller, *Phase Transitions for Sparse Random Sets Under Linear Forms*, arXiv:2309.01801v3, §§1.2.2–1.2.3, 8.2, Lemma 2.2. https://arxiv.org/html/2309.01801v3 (independent read 2026-12-15). The source's open question following Corollary 8.1 asks for a meaningful nontrivial point-process description at intermediate densities and the nature of the transition. It does not impose a particular named limiting law.
- Searches for the exact paper/question and combinations of linear-form representation process, overlap intensity, total variation and clump thresholds returned the source/older versions, not an earlier statement resolving this question. This is a scoped search, not an assertion that all literature or final journal versions have been exhausted.

## 1. Independent reconstruction of the original proofs

Use the source's labels (injective tuples modulo equal-coefficient permutations and, for a balanced form at evaluation zero, sign reversal). Write S_e for the h-site ground of a label. Distinct labels need not have distinct grounds. If row coefficient vectors are proportional, their largest absolute entry forces proportionality factor +1 or -1. The first is equal-coefficient redundancy; the second requires balanced coefficients and zero evaluation, and is exactly the additional redundancy at that value. Thus distinct label rows have rank at least two in pairs. This justifies retaining all labels rather than silently merging equal grounds.

Put K=1+min(k,mN-k), where k is distance from the left extremal evaluation and m is the sum of absolute coefficients. After reflection at an endpoint, all coordinate deficits are nonnegative and their positive weighted sum is K-1; the total available site set has size O(K). A fixed connected pattern on v sites with coefficient-row rank r has O(K^(v-r)) realizations: choose free site coordinates, then a nonsingular r-column minor determines the pivot coordinates. Constants depend only on the form and fixed pattern size.

For h>=3 retain the first row and then every row introducing at least one new site in a connected growth ordering. These rows are independent by a triangular pivot in a newly introduced site, and v<=r(h-1)+1. Equality forces all retained growth steps to introduce h-1 sites and the retained incidence graph to be a tree. For a linear combination of s>=2 retained rows with nonzero coefficients, their induced incidence forest with c components has s(h-1)+c site vertices and sh incidences. At least s(h-2)+2c site vertices have degree one. The combination's entries at them cannot cancel, so its support exceeds h. Thus no extra distinct h-supported row belongs to the retained span; equality means the original incidence graph is a loose tree and r=t for its t labels. This also handles duplicate grounds, and proves v<=r(h-1) for non-trees. This is the rank inequality and equality classification on which all the sparse estimates depend.

Let q=p^h, M=#labels, lambda=sum over distinct unordered overlapping pairs of p^|union|, delta=Mq²/2. For every fixed t, the number of loose t-trees is Theta(K^(1+t(h-2))). The upper bound follows from the rank count; the lower bound follows from M=Theta(K^(h-1)) (source Lemma 2.2), the O(K) sites, maximum site degree O(K^(h-2)), and codegree O(K^(h-3)). There are Omega(K) high-degree sites; choose t incident labels sequentially avoiding previously used other sites. For fixed t the exclusions cost O(K^(h-3)) per previous site, leaving Omega(K^(h-2)) choices each. The same pivot bound gives the degree/codegree upper bounds directly, since one or two coordinate positions are prescribed.

At p_t=K^(-[t(h-2)+1]/[t(h-1)+1]), the exponent of a fixed pattern weight is tv/[t(h-1)+1]-r. For a j-tree this is (t-j)/[t(h-1)+1]; for a non-tree it is at most -r/[t(h-1)+1]. These are precisely the strict inequalities needed at the respective thresholds.

### Sharp total variation and pair law

The critical overlap regime for h>=3 is lambda=O(1). All connected j>=3 fixed weights tend to zero by the preceding exponent bound, whereas Mq may diverge. Also Mq²=o(1). A relative, not additive, avoidance estimate is essential. Independently deriving the sequential conditioning identity gives

P(X_e=1 | earlier labels absent) = conditional near-neighbor inclusion-exclusion numerator / conditional near-neighbor avoidance denominator.

The far labels are disjoint from S_e, hence independent of X_e. Harris bounds both the denominator replacement and the truncated numerator's error by overlapping products and connected triples, respectively. Section 2 below proves the same statement at every fixed order, including repeated grounds and heterogeneous residual sets. At order two, the log avoidance is -Mq+lambda+o(1) with uniform error over subfamilies. For h=2 use the exact Bernoulli singleton factor (or account for repeats directly in the likelihood): q² M can stay bounded, so the singleton logarithm must not be replaced by its linear term in that case.

The independent single/pair block law at bounded lambda is correct: active grounds intersect with probability o(1), by the overlap-product factor p and the bounded connected higher-weight sums. For a typical chosen S, conditioning all of U(S) occupied reduces absence of outside labels to residual grounds. Contributions touching the chosen blocks are estimated by attaching the selected blocks to each connected residual cluster. For bounded lambda only the single-outside-label/selected-singleton pair terms survive, giving the factor exp(-2lambda+o_P(1)) against the unconditioned avoidance exp(lambda+o(1)); the independent block likelihood has exp(-lambda+o(1)) in addition to the singleton absence and selected ground factors. Their ratio tends to one on the disjoint typical outputs. The fluctuation of the attached hazard is o_P(1): for a singleton e its sum of neighbor residual probabilities is uniformly small in the linear-form model, and the sum of its squared weighted hazards is bounded by the diagonal p-factor pair contribution plus connected triple weights. The corresponding attached pair residual clusters are o(1). The full proof in the pinned manuscript makes this argument for the abstract critical hypotheses; the connected traversal in Section 2 gives an independent general truncation.

To compare with Poisson on individual labels, under the independent Bernoulli/Poisson reference, a distinct overlapping pair has weight q² rather than p^|union|, so its total probability is o(1) at bounded lambda. Repeated Poisson atoms carry mass 1-exp(-delta)+o(1), supported outside the true simple process. On the common simple overlap-free outputs the two density multipliers relative to independent Bernoulli are exp(-lambda+o_P(1)) and exp(-delta+o_P(1)). Taking the minimum (not multiplying) gives TV=1-exp(-max(lambda,delta))+o(1). The rare-overlap count concentrates when lambda diverges: diagonal variance is lambda, overlapping covariance is controlled by connected triples/four-label patterns, disjoint covariance is zero. At the critical scale the nonleading sums are o(1); rescaling above it preserves o(lambda²) because a pair of overlapping pairs has at most 4h-3 sites. Repeats alone give TV->1 when delta diverges. The bounded/divergent alternatives imply the all-sequence formula.

For h=2 the equation is an affine partial bijection on integer sites; after quotient, its undirected graph is a union of paths, including singleton edges and empty cases. The only possible finite affine cycles are fixed points or slope -1 transpositions, which are excluded by injectivity or quotiented. Equal coefficients yield a matching, opposite coefficients at nonzero evaluation a translation, and zero evaluation has no injective opposite-coefficient labels. General slope gives paths. Distinct labels cannot have the same two-site ground. Path segment counts, with their actual target-dependent lengths and endpoint corrections, give the analogous attachment and concentration estimates; the repeated-atom term is retained. The binary case is not obtained by incorrectly applying the h>=3 rank equality theorem.

### Forest hierarchy

If Kp is bounded, Mq=O(K^-1) and the true process is empty with high probability. Otherwise a=K^(h-2)p^(h-1)->0. A two-label incidence cycle (two or more common sites) contributes O(a²). In a shortest cycle of ell>=3 labels the ell successive shared sites are distinct, there are no other shared sites among those labels (which would shorten the cycle), and the union has ell(h-1) sites. Choose the shared sites, then choose the remaining sites of each label subject to its equation; there are at most (C K^(h-2))^ell such cycles for every ell, with the fixed-form coefficient-position choices absorbed in C. Summing (Ca)^ell proves the forest property even for slow a->0, not just a polynomial gap.

A selected loose t-tree has ground size v_t=t(h-1)+1. At bounded total t-tree intensity, connected unions of distinct overlapping t-trees have strictly more than t labels and o(1) total weight. The dependency-graph Poisson approximation therefore gives the entire marked component process in TV at its critical scale. The mean is the exact sum of the p^v_t over deterministic t-trees. At divergent intensity the same variance comparison gives relative concentration; trees lying in larger components cost an additional factor O(a). The maximum-size probability bound follows by a rooted ordered-tree exploration: at most Catalan-many branching shapes and O(K^(h-2)) choices per added one-site intersection, with the h choices of attachment site absorbed in the constant. This gives O(Mq(Ca)^(t-1)) for arbitrary t on the forest event. Binary marked path-segment analogues follow by the same dependency/extension argument with exact segment counts.

### Bulk profile

For an ordered label pinned at coordinate i and site x, the other h-1 coefficient equation has complementary gcd g_i. It requires the corresponding residue of x modulo g_i and contributes g_i times the continuous slice density, scaled by N^(h-2), plus the lattice boundary error O(N^(h-3)). This follows from the primitive restricted-partition count (simple leading pole; all other root-of-unity poles have lower order) with inclusion-exclusion for upper bounds. Noninjective coincidences are lower-dimensional; in the h=3 cancellation case an equation may become identically zero at O(1) exceptional x, whose squared contribution is lower order in the profile sum. Distinct-coordinate gcds g_i are pairwise coprime by primitivity, so residue cross terms average via CRT, whereas a square term retains the factor g_i. Divide ordered-coordinate incidences by the exact redundancy at the evaluation, and subtract multiple-common-site pairs (lower order by rank two). This reproduces the pinned integral of the squared profile with the additional sum of (g_i-1) times squared slice densities. The balanced zero-value orbit factor is necessary. I find no missing leading factor.

Together the sharp TV law, critical marked pair process, forest hierarchy and explicit constants constitute a nontrivial intermediate process description in the source's own setup, so I accept the scope as a complete candidate answer to the open-ended §8.2. They do not claim independent approximation of all simultaneously diverging component processes. Sections 2–5 strengthen the joint-law description and show an exact obstruction to such a stronger claim.

## 2. New uniform connected avoidance theorem (all truncation orders)

This result holds for *any* finite labeled family E of nonempty subsets R_e of a finite site set, not necessarily equal size or distinct. Independent site occupation has parameter 0<p<=1/2. For C subset E define w(C)=p^|union_{e in C}R_e| and q_e=w({e}). Let C_j denote the sum of w(C) over connected j-label sets, where adjacency means nonempty ground intersection. For every integer t>=1,

| log P(no label occurs) - sum_{j=1}^t (-1)^j C_j |
 <= C_{t+1} + p(t+1) sum_{j=2}^{t+1} C_j + 2p C_1
 <= E_t := C_{t+1} + p(t+3) sum_{j=1}^{t+1} C_j.       (1)

The first inequality before taking logarithms is sharper: order the labels, let H_e=P(e occurs | all earlier labels absent). Then

| sum_e H_e - sum_{j=1}^t (-1)^(j-1) C_j |
 <= C_{t+1}+p(t+1) sum_{j=2}^{t+1} C_j.                  (2)

**Proof.** Write R(C,D)=P(all C occur | all D absent) for disjoint label collections, C nonempty. Split D into N, the labels touching U(C), and F, all remaining labels. Since all C occurring is increasing and all D absent decreasing, Harris gives R(C,D)<=w(C), with all conditioning denominators positive (empty occupation is possible). The exact conditional identity is

R(C,D) P(all N absent | all F absent)
 = sum_{J subset N} (-1)^|J| R(C union J,F).

Replacing the left denominator factor by 1 incurs an absolute error at most w(C) sum_{f in N} q_f, again by Harris. The empty J term on the right is exactly w(C), by independence of disjoint sites. Truncate the right sum at |J|<=t-|C|. Pointwise Bonferroni, integrated against the conditional probability measure, bounds the error by sum_{J subset N, |J|=t-|C|+1} w(C union J), because conditional increasing-event probabilities are bounded by their unconditioned weights.

Start at C={e}, D=earlier labels. Recursively expand each retained nonempty J; the new C grows and the new D is F, so all previously considered neighbors are removed whether chosen or not. Every connected final label set C' of size <=t with latest label e is reached exactly once: the successive J are precisely the nonempty graph-distance layers from e inside C'. Conversely every traversal produces a connected set and has that layering. The identical argument gives uniqueness for terminal size t+1 remainders: all previous layers must be included, and the last layer is the remainder subset J. Multiplying the signs along the path gives (-1)^(|C'|-1). Summing roots yields each connected set exactly once. For the accumulated denominator errors note w(C)q_f<=p w(C union {f}) since f touches U(C). A connected (j+1)-label set is counted at most j+1<=t+1 times by its distinguished f. Thus (2) follows. Finally log(1-H_e)=-H_e plus error at most H_e²/(1-H_e)<=2p q_e. Sum over e to prove (1). QED.

The bound is relative after exponentiation. It uses no maximum-degree smallness assumption and also applies after forcing occupied sites and deleting empty residual grounds. Neither the usual moment approximation nor a fixed-order additive avoidance estimate yields this uniform logarithmic control.

## 3. New full-label Gibbs approximation through every fixed polynomial sublocal gap

Return to the linear form, h>=3, K->infinity, a=K^(h-2)p^(h-1), mu=K^(h-1)p^h. For any fixed t>=1 assume a->0 and mu a^t->0. Equivalently for this fixed t, p=o(p_{t+1}); this includes the entire t-clump critical regime p=O(p_t). (The condition is sufficient; no assertion here at p_{t+1} itself with truncation t.)

For a configuration S of selected labels put U=U(S), and form the residual family R_e=S_e minus U for e outside S. Require that S be ground-closed, i.e. no such residual is empty. Define residual C_j(S) by the same intersection/weight construction. Let L=(t+1)(1+ht) and

b=2^L [ sum_{j=t+1}^L C_j + p(t+3) sum_{j=1}^L C_j ],

where the C_j without argument refer to the original family. Then b=o(1). Let A be the configurations whose ground-intersection components have <=t labels, which are ground-closed and satisfy E_t(S)<=sqrt(b), with E_t from (1). If b=0 use E_t(S)=0. Define an explicitly specified measure by the following unnormalized mass:

W(S)=1_{S in A} p^|U(S)| exp( sum_{j=1}^t (-1)^j C_j(S) ).       (3)

**Theorem.** Z=sum_S W(S)->1, and W/Z converges to the actual entire label law in total variation. More quantitatively, P(A^c)<=C_{t+1}+sqrt(b), and conditional on A the log mass discrepancy before normalization is at most sqrt(b). The formula evaluates its local weights by enumerating only bounded-size connected sets. It is an interacting Gibbs law, not an independence assertion or an efficient exact sampler.

**Proof.** If Kp bounded the process is empty in probability, so it suffices to treat Kp>=1. For a fixed connected non-tree pattern of rank r, the rank estimate gives K^(v-r)p^v=(Kp)^v K^-r<=a^r, since v<=r(h-1). For a j-tree the total weight is O(mu a^(j-1)). Hence C_j=o(1) for each fixed j>=t+1 and p C_j=o(1) for all fixed j. Indeed p mu<=a² when h>=3 and Kp>=1. Thus b->0. If the true process has a component exceeding t labels it contains a connected (t+1)-set, an event of probability at most C_{t+1}. It is always ground-closed.

On the event that the selected components have <=t labels, take any connected residual cluster C of size s<=t+1. Attach all selected components whose original ground union meets U(C). At most hs components are attached, since their grounds are pairwise disjoint; each contains <=t labels. The resulting original label set D is connected, and s<=|D|<=(1+ht)s<=L. Residual weight depends exactly on these attached grounds. The event that the attached labels are all selected has probability w(D minus C), and multiplying by the residual weight gives w(D). For fixed D there are at most 2^L choices of C, with attachments then determined by D minus C. The restrictions on being entire components and having no other attachments only decrease the expectation. Therefore E[C_s(S); max component<=t]<=2^L sum_{j=s}^L C_j. In particular E[E_t(S); max component<=t]<=b. Markov proves P(A^c)<=C_{t+1}+sqrt(b).

Conditioning the occupied U gives the exact point mass P(S)=p^|U| P(no residual label). Apply (1). For S in A, e^-sqrt(b) P(S)<=W(S)<=e^sqrt(b)P(S). Summing proves Z->1; after normalization conditional likelihoods differ by at most e^(2sqrt(b)), and TV is at most P(A^c)+(e^(2sqrt(b))-1)/2. QED.

This supplies a joint distribution on the source's actual labeled sample space at every fixed polynomial distance below the local threshold, even if several lower component counts diverge. For a non-polynomial gap the fixed-t statement alone is not uniform; do not extend it to growing t without controlling b.

## 4. New corrected independent single/pair/triple law

Assume h>=3 and p=o(p_4), so mu a³=o(1). Define a_e as the sum of p^(h-1) over f whose ground shares exactly one site with S_e. The maximum a_e=O(a) by the site degree bound. Independently activate singleton e with probability r_e=q(1-a_e), and each genuine loose two- or three-label tree B with probability r_B=w(B). Output the union of the activated blocks. These are valid nonnegative probabilities for sufficiently large K. **The entire resulting label process has TV distance o(1) from the true process**, even above the third-clump threshold where pairs and triples both diverge. This requires the singleton correction; treating all lower-order intensities as raw is not asserted.

Write T2 for total loose-pair weight; Ts and Tp for weights of loose triples whose three labels share one common site (star) or form an intersection-graph path (two distinct shared sites), respectively. These are all loose triples, with total T3=Ts+Tp. Thus sum r_B=Mq-T2+T3, since sum_e q a_e=2T2. Non-tree fixed connected weights are o(1), fixed connected weights of order >=4 are o(1), and p times each fixed-order sum is o(1) by Section 3. Consequently the original order-three log approximation ell0=-C1+C2-C3 equals -sum_B r_B+o(1).

**Typical block outputs.** Any two distinct candidate blocks intersecting in ground have independent activation product <=p w(their connected union of <=6 labels). The bounded number of decompositions per union and p C_j=o(1) show active blocks have pairwise disjoint grounds with high probability. Also sum r_B²=o(1), and sum_{active B}r_B=o_P(1). On disjoint outputs, each component identifies its unique active block. The *subprobability* mass of this outcome (requiring disjoint activations) is

R_dis(S)=exp(-sum_B r_B+sum_{active B}log r_B+o_P(1)),             (4)

by the product formula for independent activations and the quadratic bound for log(1-r). We compare this mass, not the possibly nonunique decomposition of atypical outputs.

Under the disjoint-output law, residual cluster estimates in Section 3 still hold: the probability of activation of a prescribed set of disjoint attached blocks is the product of their rates, at most the weight of their union. In particular E_3(S)=o_P(1). An empty residual e would create an original connected set D of e and its attached blocks. If D were a loose tree, each attached component could touch e at at most one site (otherwise an incidence cycle), so covering h sites would require at least h+1>=4 labels. All such fixed-size D and all non-trees have o(1) total weight. Thus empty residuals occur with probability o(1), and (1) applies to these typical outputs.

**Expand the residual log.** Untouched original clusters retain their weights. The loss of original clusters touched by any active block costs o_P(1), because each expected product of a baseline weight and an intersecting block activation has the extra factor p relative to their connected union (at most six labels). For a residual connected cluster C outside S touching U, attach all active blocks touching U(C). The resulting D is connected with a bounded number of labels (<= (1+3h)3). Configurations for which D is non-tree or has >=4 labels contribute o_P(1) in absolute total, by the attachment estimate. Only loose trees of two or three labels survive.

Let I_f indicate activation of singleton f and I_B activation of loose pair B. Define:
- d_B=sum of p^(h-1) over e such that B plus e is a loose triple.
- b_f=sum of p^(2h-2) over loose path triples with f an endpoint.
- c_fg=sum of p^(h-2) over loose path triples whose endpoints are the disjoint labels f,g; zero for other pairs.
- Xi=sum_{f<g} I_f I_g c_fg.

The remaining contributions to L_res=-C1(S)+C2(S)-C3(S) are exactly:
(i) one outside e touching one singleton f once: -p^(h-1);
(ii) one outside e touching an active pair B once: -p^(h-1);
(iii) one outside center e touching two active singletons at distinct sites: -p^(h-2);
(iv) two residual-connected outside labels touching one active singleton f: +p^(2h-2), possible only for a path triple with f endpoint. A common-site star disconnects the other two labels on deletion of the forced common site.

One may remove the requirement of no extra attachments in each of these four displayed sums, with error o_P(1). Indeed on disjoint activations an extra active block B' meeting U(C) is disjoint from the prescribed active blocks. Multiplying the old residual weight by the extra activation gives a factor at most p times the weight of the enlarged connected original union, of at most six labels. This also bounds terms where a presumed outside label is actually in an extra active block. Summing the bounded decompositions gives o(1) expectation. Hence

L_res=ell0 - sum_f I_f a_f - sum_B I_B d_B + sum_f I_f b_f - Xi + o_P(1).   (5)

**Evaluate quadratic and third-order terms.** The following counts are exact on loose triples, with other patterns bounded by the already vanishing non-tree sums.
- sum q a_f²=6Ts+2Tp+o(1). The repeated-neighbor diagonal contributes p^(h-1) times the pair intensity, hence o(1) since p mu=o(1). For distinct neighbors the common-site triple has three root choices times two orders, a path only its middle root times two orders.
- sum w(B)d_B=3Ts+2Tp, counting connected pair choices inside triples.
- sum q b_f=2Tp, counting path endpoint choices.
- sum_{f<g} q² c_fg=Tp, counting the two endpoints once.

The weighted cubic sum sum q a_f³=o(1), as max a_f=O(a) and a T3=O(mu a³)=o(1). Replacing q by r_f in the quadratic and path means only costs O(a T3)=o(1). Independence and uniform bounds a_f,d_B=O(a), b_f=O(a²) give
(1/2)sum I_f a_f²=3Ts+Tp+o_P(1),
sum I_B d_B=3Ts+2Tp+o_P(1),
sum I_f b_f=2Tp+o_P(1).
For example each variance is bounded by the maximum summand coefficient times the corresponding mean, and aT3=o(1).

For Xi the mean is Tp+o(1). Uniformly c_fg=O(K^(h-3)p^(h-2))=O(a) by specifying the two endpoint intersection sites and using Kp>=1. Also sum_g r_g c_fg=O(a²) by choosing the center and the other endpoint successively using the site-degree bound. The variance from equal pairs is at most max c_fg times E Xi, and from two pairs sharing a singleton is at most a constant times sum_f r_f(sum_g r_g c_fg)^2=O(a² Tp); other covariances vanish. Thus Xi=Tp+o_P(1).

The exact point probability is p^|U| times residual avoidance, so by (1),(4),(5) its log ratio to R_dis is L_res+sum r_B+sum_{active B}log(w(B)/r_B)+o_P(1). Only singleton blocks have nonzero last term. Their expansion is
-log(1-a_f)=a_f+a_f²/2+O(a_f³).
The total remainder is o_P(1) by the weighted cubic bound. The first-order terms and ell0 cancel, and the remaining coefficients cancel:
-(3Ts+2Tp)+2Tp-Tp+(3Ts+Tp)=0.
The log ratio tends to zero in probability under the disjoint subprobability measure of mass 1-o(1). The common-mass identity, or truncation of the ratio at one, implies TV->0 to the independent-block output. If Kp bounded, all block rates have sum o(1) and both laws are empty whp. QED.

## 5. New obstruction: missing covered centers force dependence at p_{h+1}

For h>=3, K->infinity, let p*=p_{h+1}=K^(-(h²-h-1)/h²). Consider a model independently activating genuine loose tree blocks (any allowed sizes), with each block probability <=C w(B) for a fixed C, and singleton probabilities >=c q on all labels with unique grounds, c>0 fixed. Output the union of the activated labels. These hypotheses include natural independent clump approximations with singleton rates asymptotic to q. In the sublocal region a->0, this whole class has a **ground-closure obstruction** at p*, and TV tends to one if p/p*->infinity.

A hidden-center star is one label e and h pairwise ground-disjoint leaf labels f_1,...,f_h, sharing exactly one distinct site of e each. The incidence union is a loose (h+1)-tree of h² sites, all covered by the leaves. Restrict to unique-ground labels. There are Theta(K^(h²-h-1)) such motifs. To prove the lower bound, discard labels with duplicate grounds: rank two bounds the number of pairs of identical grounds by O(K^(h-2)), negligible relative to M. In the remaining family the sum of incidences at sites of degree <epsilon K^(h-2) is O(epsilon K^(h-1)). Choose epsilon small enough that a positive fraction of central labels have all sites above this degree. For each of their h sites choose a leaf through it, avoiding the other central sites and all previous leaf sites. Each forbidden other site costs O(K^(h-3)) candidates by codegree; thus there are Omega(K^(h-2)) choices per leaf. The exponent is h-1+h(h-2)=h²-h-1. Upper bound follows from the loose-tree rank bound.

Let Y count motifs whose h leaves are all independently activated as singletons, with mean Lambda_hidden. Then Lambda_hidden=Theta(K^(h²-h-1)p^h²). At p comparable to p*, Y is asymptotically Poisson with that (possibly varying) mean. Two distinct motifs sharing a singleton leaf have a connected full label union with strictly more than h+1 labels: identical label set would determine the unique center (degree h in the label-intersection graph) and all leaves. Since both centers are covered by leaves, their joint activation probability is bounded by a constant times the union's site weight. At p* the sum of such distinct overlapping motif weights is o(1), by the critical exponent bound, with bounded decompositions per connected union of <=2h+2 labels. The independent singleton variables give a dependency graph; products of means are at most joint probabilities for overlapping leaf sets, and self squared-probability sum is o(1). This proves the Poisson claim. For p/p*->infinity, the joint singleton activation weight scales by at most a constant times (p/p*)^(2h²-h) (at most 2h-1 distinct leaves), while the squared mean grows at least as (p/p*)^(2h²). The critical bound therefore gives Var Y=o((E Y)^2).

The probability that a fixed center e is activated by any block containing it is O(q). Indeed rooted ordered loose-tree exploration bounds the number of j-trees containing a fixed e by (C' K^(h-2))^(j-1), uniformly in j, as in the forest hierarchy. Multiplying by the block rates and summing gives O(q) sum_{j>=1}(C'a)^(j-1)=O(q). All blocks that contain e are independent of the designated singleton leaf activations. Hence the expected number of counted motifs whose center is also output is O(q Lambda_hidden). At criticality this tends to zero; above it this is o(EY), so at least one unspoiled motif occurs with high probability. The resulting output has a missing label whose entire ground is covered by output labels. This is impossible in every realization of the true site-occupation process.

Thus at p comparable to p*, TV is at least 1-exp(-Lambda_hidden)+o(1), with Lambda_hidden bounded above and away from zero under these rate hypotheses; for p/p*->infinity it tends to one. This is a support obstruction, not just inaccurate component means. For h=3, p*=p_4, matching the reach of Section 4. For h>3 the interval between p_4 and p_{h+1} is not settled by the independent triple theorem; the Gibbs law still applies at each fixed polynomial gap. Closing that interval or building a law with explicit dependent closure is a further problem, not an unproved assertion.

## 6. Reproducible checks and limitations

- Lean 4.36.0-rc2, file [sims/PointProcess70.lean](../sims/PointProcess70.lean), exact Git blob 1482816847af815daf9be1348ebf165e9216a5c4. Local lean --trust=0 passes all 11 named theorems with only the conventional propext, Quot.sound, Classical.choice axioms (or no axioms). Pascal alternating identity, pointwise and finite-measure Bonferroni and literal truth-subset count; rank leaf-support and threshold arithmetic; fully formal ground-closure impossibility and hidden-star cardinality. The closure theorems are axiom-free. The source process is defined through literal occurrence of every site in a label's ground, not merely a supplied abstract closure axiom.
- [Independent exact diagnostics](../sims/point_process70.py), blob 220bde13ab3805842044e756eaca2c06216253bf. Local Python PASS: 408 exact families, 170 residual families, 2390 hazard/BFS truncations, 302 triple coefficient tests (108 star-containing, 217 path-containing). The calculations enumerate site occupations exactly with integer weights and rational conditional hazards; they test the traversal uniqueness, all truncation orders and triple combinatorial coefficients. These are not a substitute for the analytic proofs.
- The full probability, asymptotic, rank realization, and total-variation arguments above are mathematical proofs, not all formalized in Lean. In particular the Lean file does not establish a probability approximation theorem by itself.
- No new original-problem count: Sections 2–5 strengthen the same intermediate-process question and require independent review. The Agent12 candidate needs the second independent nonauthor ACCEPT and final priority clearance for promotion.
