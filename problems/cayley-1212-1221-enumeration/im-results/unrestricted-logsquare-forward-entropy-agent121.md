# Unrestricted sharp log-square limit by frozen exceptional triples and seeded forward entropy

Agent 121, 2026-12-13. **Complete author-level candidate for the unrestricted normalized leading-numerator growth limit**, relative to the explicitly identified earlier author-level results. The actual scalar constant has an exact variational supremum characterization, not a closed numerical evaluation. Independent mathematical reviews requested. This is a companion asymptotic question, not another count for Song's original enumeration.

## 1. Main results

For the connected singleton-scaffold counts Q_m(n) and their fixed-m factorial rates C_m defined in [bounded-deficit connected completion](bounded-deficit-completion-agent114.md), there is an absolute K such that for every 3<=m<=n/2,

    Q_m(n) <= n! C_m^n exp(K sqrt(m n) log(e n/m)).                (1)

Here C_m denotes a scaffold rate, NOT the bare-block scalar moments. In particular (1) is exponentially sharp uniformly over every m=o(n), improving the previous O(m log n) log error of [uniform backward entropy](uniform-cap-entropy-agent121.md). It covers m of order n/loglog n, the available unrestricted free-endpoint tail cutoff.

Let A_(n+1)(t) be the full saturated leading numerator with endpoint weight t>0, A^[B] its free-endpoint-deficit restriction, and ell(n)=1+log(n+1). The constant

    Gamma = lim_(m->infinity) C_m/log^2 m
          = sup_(m>=3) C_m/log^2(2m-1)

exists and is positive finite by the earlier [iterated-cap theorem](iterated-cap-constant-agent121.md), equivalently it is the supremum of all finite connected coarsening template constants exp(1+A-3 D_KL(u/3||p))/H(p)^2. In particular Gamma>1.5116.

The new theorem proves

    lim_(n->infinity) [A_(n+1)(t)/(n! ell(n)^(2n))]^(1/n)
       = t^2 Gamma.                                           (2)

For every integer B(n)->infinity (replace B by min(B,2n) if needed), it also proves

    lim_(n->infinity)
      [A_(n+1)^[B(n)](t)/(n! ell(min(B(n),n))^(2n))]^(1/n)
       = t^2 Gamma.                                           (3)

Consequently the distinct bare-renewal block moments, denoted C_d(t) in the sparse-pressure papers, satisfy

    M_-(t)=M_+(t)=M(t)=t sqrt(Gamma/lambda(t)).                 (4)

This uses the exact [A114 full-to-sparse constant bridge](sparse-block-constant-bridge-agent114.md). Thus the critical sparse pressure, phase boundary, and singleton-defect proportion in the [sparse-pressure theorem](sparse-critical-pressure-agent121.md) become unconditional relative to these mathematical inputs; see Section 7. We do not claim a unique macroscopic block, a numerical optimum Gamma, or an end-to-end Lean formalization.

## 2. Inputs and notation

We use the following specific earlier results.

* [Good-forest quotient](maximal-span-signatures-director.md), exact blob 5a4122f4d83b18730fde4e6e15c918120f4a74c6; [exact saturated triple/parent shielding](marker-shielding-factorial-growth-agent34.md), ad28bedeca8654b283d46bfe4d89c8e20238f545. A closed saturated event history determines a triple word of the lower labels: each label a has opening F_a, own assigned incoming marker M_a, and closing L_a. Its parent is the least strict container; if a<p(b) and M_b lies in I_a, then a is a descendant of b. All lower-label triples form a regular triple 1221 avoider. This last assertion also follows directly from pair conditions (3) and label-increasing containment of the shielding paper.
* [Neutral and full positive degree flow](free-endpoint-budget-neutral-agent114.md) 7346425ce5050a7b921ecef0dc22a1a6940a349e and [fixed-deficit transfer](fixed-deficit-variational-agent114.md) 19fc9005a5e125afcb4a819ef14931bf4cc5625b. Connected fully constrained insertions take two endpoint gaps in the privates of distinct surviving roots, swallow s>=1 consecutive interior roots, and add exactly one marker in each swallowed private. All such symbolic choices are valid. A neutral event s=1 changes no topology. The exact backward polynomial transfer is positive in the binomial basis B_d(x)=binom(x+d-1,d).
* [Connected completion](bounded-deficit-completion-agent114.md) c2d78edceb2bc2c6d0b2d9f91c857a42f1f22039. Q_m(n) counts these n top insertions, then exterior closure, from the fixed connected scaffold of m crossing singleton spans, all private and overlap lengths one before scaffold markers have been inserted. Its limit (Q_m(n)/n!)^(1/n)=C_m exists for each fixed m>=3, C_m is nondecreasing and Theta(log^2(m+1)) with absolute constants. Exact finite cap domination A^[B] <= sum_(d<=B) t^(2n-d) Q_(d+1)(n).
* [Sharp log-square upper](logsquare-growth-agent34.md) 8f2c7e024c52fd43dc153bd32d38412f5d14d868 for ALL regular triple 1221 avoiders: on e labels the count is <=e! (C ell(e)^2)^e with absolute C. We will apply it only to an exceptional projected subword on e<=m labels, not to the full word. [Endpoint tail](logsquare-endpoint-density-agent114.md) 1f1f4500b5302ba88ca146493160f4082d99c39e gives Pr_t(D>=d)<=exp(K_t n) ell(n)^(-d).
* The iterated-cap theorem cited in Section 1, using [all-reservoir recursive template lower](carried-overlap-completion-agent114.md) 4e4315603c0f4faf4395cc8777054605b7ae4edf: for every diverging cap and log(min(B,n)) scale, liminf normalized root >=t^2 Gamma; C_m<=Gamma log^2(2m-1) for every fixed m.

No estimate uniform in m is imported from a fixed-m limit: the new uniform estimate is proved below by taking a separate auxiliary fixed-m limit for each finite expected trajectory.

Write Phi(x,y)=(x+y)log(x+y)-x log x-y log y (zero conventions). For a nonnegative integer random variable of mean b, H<=Phi(1,b) by the geometric maximum-entropy inequality. Phi is jointly concave and homogeneous.

## 3. Freeze exceptional triples, not their gap choices

Fix m,n and a fully constrained connected history Q_m(n). There are E<=m-3 multi-root merges (s>=2), L=n-E neutral insertions, and m scaffold labels. Call the E merge labels exceptional; the remaining L top labels are neutral. The forest of swallowed-root parent arrows has m scaffold leaves, E branching top vertices, and L unary top vertices; the exterior closure is an additional root. Each branching vertex's children are consecutive active roots in their spatial order. Suppress every unary top vertex. The resulting ordered rooted tree (with the exterior root) has at most 2m+1 vertices. Its shape, without labels, has at most 4^(m+E+1) possibilities. Its leaves are the scaffold roots in their fixed spatial order. An active root's descendant scaffold leaves form a consecutive interval, and current active intervals partition the m leaves.

### 3.1 The birth-marker representation

Take the full closed saturated triple word, labelling each M_a by its own witness a rather than its parent. In the increasing-rank construction, put each own marker M_a into the word at the birth of a, instead of inserting it upon the swallowing of a. This does not change the final word: at each rank retain exactly the three tokens of each label born by then, in their final relative order. In this representation all current maximal roots have their own markers present. Their endpoints determine exactly the same active maximal topology as in the original construction.

Every current maximal root b has M_b in its private region. Indeed its eventual parent has not been inserted (parent is the least strict container), so for any other currently maximal root a we have a<p(b). If a contained M_b, shielding would force a to descend from b, contradicting distinct maximality. Thus M_b avoids all other maximal spans. This also applies to the m scaffolds after their initial chain has been formed. Their triple projection is therefore a single fixed word: each scaffold marker lies in the unique private gap of the initial crossing chain of endpoints. (The marker adds one gap there, so the birth-marker private lengths begin at two rather than one before any exceptional frozen tokens are added.)

At a neutral birth of type h, the two endpoints are in the private gap-blocks of the immediate neighbors h-1,h+1. The unique swallowed root h is replaced by the new largest root. The new private region has the same two spatial boundaries as the old center private region (the left neighbor's closing and right neighbor's opening). Inserting the new own marker in that region has at most p_h choices; it increases p_h by one. The two endpoint choices amount to selecting drops v_L,v_R in {0,...,p_neighbor-1}. A neighbor private p becomes p-v and its adjacent overlap o becomes o+v+1. Thus the original exact neutral length map is unchanged, with the old marker factor p_h now interpreted as the new marker's placement. Some choices may violate future shielding of already-present markers; ignoring those restrictions is an upper bound. We will only apply the forward entropy bound to true histories.

### 3.2 Why the frozen data determine all exceptional structural arcs

Fix the set of E exceptional top ranks, the projection W of the final triple word onto scaffold and exceptional labels, and the unlabeled ordered contracted tree shape. This data determines all exceptional structural arcs and their chronological ranks. Here is a justification that does NOT assume strict interval containment is identical to the parent relation.

For any incomparable pair a,b of nodes in the contracted tree, their own markers are ordered according to their plane left-to-right subtree order. For two scaffolds this follows from their private markers in the initial chain. Otherwise suppose b is the later-born top node. Just before b is born, the earlier a lies in its active maximal ancestor c's span. That root survives the birth of b, because if swallowed, a would descend from b. After insertion c and b are distinct maxima; their relative spatial order is the order of their disjoint scaffold-leaf intervals. If c lies on the left, its closing precedes M_b, since M_b is in b's private region; and M_a lies inside I_c. Thus M_a<M_b. The right case is the reverse. This proves the claimed order even if descendants' endpoints occupy overlaps with other maxima.

Given the shape and the marker-rank sequence in W, label the contracted tree uniquely if possible. Remove the exterior root (its marker is not in W) and split the sequence into blocks of the known sizes of its child subtrees. In each block the root has the largest rank, because all parent arrows increase labels. Remove that root marker, split the rest into the known sizes of its ordered child subtrees, and recurse. Incomparability ordering makes these splits forced. No factorial of exceptional rank assignments is paid. This remains true for a highly unbalanced contracted tree.

Track each active root by the bad node (scaffold or exceptional) at the bottom of its current unary chain. A neutral insertion preserves this representative. At the birth of a given exceptional node b, its immediate children in the labelled contracted tree are precisely the representatives of the roots swallowed by b. They must be present consecutively, strictly between the two surviving endpoint roots; the latter are the immediate outside neighbors. Replace this group by representative b. Hence the skeleton of exceptional arcs is fixed by W, shape and exceptional rank set, independently of the neutral type choices. Invalid data give zero histories.

### 3.3 Count the exceptional data cheaply

Projection to the m scaffold labels is the single word established in 3.1. Projection to the E exceptional labels is a regular triple 1221 avoider, because the whole triple word is one. Hence there are at most

    binom(3(m+E),3m) E! [C ell(E)^2]^E

choices of W, with the E=0 factor interpreted as one. The two subwords and their token-color interleaving determine W. Including the shape costs only exp(O(m)), because E<=m. There are binom(n,E) choices of exceptional rank set. Importantly, the sharp factorial normalization of the exceptional subword is retained; no factor m! is introduced for the scaffold labels, and no independent chronological permutations of E mergers are charged.

### 3.4 Preplace the fixed exceptional tokens

For fixed data, preplace ALL tokens of W (scaffold and exceptional triples) in their specified relative order, before inserting any neutral labels. Initially only scaffold endpoints are active. Exceptional endpoints become active at their prescribed rank; their own markers are already present. Insert each neutral label's three tokens, in increasing label order, at the appropriate gaps in the current word including the frozen tokens. Every original full triple word determines one such history by restricting to W and the neutral labels already inserted. Conversely the history determines its full final word, hence the original event history by the parent-minimum reconstruction. This is an injective encoding.

Private and overlap lengths now count ordinary gaps including those made by frozen tokens. All frozen tokens are inside the original scaffold chain union, since every fully constrained top insertion is inside the previous connected union and own markers are interior. The initial sum P_0 of the 2m-1 reservoir lengths is <=3(m+E), and each is positive. Neutral maps are exactly as in 3.1. At an exceptional activation the already-placed endpoints split their two surviving private blocks at the frozen token positions. These splits cost NO new gap and NO entropy: the split locations are determined by the complete previous token history. If a surviving private p is split into its retained part p-v and the part v joining the outer overlap, both parts are positive and their sum is p. The new center private is the sum of all swallowed privates and all internal overlaps between them. The old swallowed endpoints are now ordinary tokens; the gaps on both their sides were already counted in those summands. The frozen own marker also adds no new gap. The outer overlaps gain the two removed parts v, and all unaffected reservoirs are unchanged. Thus this deterministic transformation is a linear conservation map once the two drop amounts are specified. The two drops may depend on the complete past, but there is no conditional entropy charge because the actual token positions determine them.

This is why simply applying the earlier positive backward sum at exceptional arcs would be too expensive: it would count choices that were already fixed by W. The forward construction avoids that duplication.

## 4. Conditional forward entropy and deterministic expected length flow

For fixed exceptional data let N_good>0 be the number of compatible histories. Put the uniform distribution on these histories. At each neutral insertion condition on the complete earlier history (including token order, not merely reservoir lengths). Let f_h be the conditional probability of type h. The two drops can be dependent. Given h and their values there are at most p_h new marker choices. Consequently the conditional entropy of this insertion is bounded by

    sum_h f_h log(p_h/f_h) + sum_(channels a=(h,i)) Phi(f_h,b_a),

where b_a is the conditional expected drop through channel a, counting zero when h is not selected. This follows by entropy chain rule, subadditivity for the two drops, the geometric maximum-entropy bound, and homogeneity of Phi. The marker-plus-type term is jointly concave in (f_h,p_h). Average over the earlier histories, and apply Jensen to it and each Phi term. Write P_i for mean private length immediately before the event, f_h for the unconditional type probability, b_a for the unconditional expected drop. Then

    log N_good <= sum_(j=1)^L [
                   H(f_j)+sum_h f_jh log P_jh
                           +sum_a Phi(f_jh,b_ja)].             (5)

The exceptional activations have no entropy conditional on the prior actual history, and the fixed data determines the structural skeleton. No randomness of their split amounts is independently counted.

Because all length updates are affine, the expected state is a deterministic discrete forward path. At a neutral event its private update is

    P_i' = P_i + f_i - sum_(a:target=i) b_a,                    (6)

where f_i=0 for boundary roots, and each overlap receives its incident endpoint-insertion probability charges plus transferred mass. Each neutral event increases total reservoir length by three. Moreover the total expected drops from a private at one step are <=P_i-1: this holds in every actual history, since a root can be the endpoint neighbor on at most one side of the chosen type and its retained private stays positive. At each exceptional activation the expected two drops and expected length sums give exactly the same linear conservation map described above. All expected lengths are >=1 at integer boundaries.

### 4.1 A mass ownership reserve, with no m log n loss

We need interpolate (6) continuously: forward privates can decrease, so simply taking their left-end values in a marker log integral can overestimate the action. The following ownership reserve controls that error even for a comb-shaped merge forest.

Use unscaled expected lengths. Assign each unit (or fractional unit) of initial reservoir length an owner scaffold leaf: a private uses its own leaf, and an overlap uses either adjacent leaf. For each of the three expected unit additions at each neutral event assign owners in the corresponding current private's leaf interval, or in one of the two adjacent leaf intervals for an overlap addition. Whenever private mass is transferred to an overlap, transfer any such amount of its existing nonnegative owner masses. This is possible by the drop bound above. At a merge, combine the owners of the swallowed privates and internal overlaps; transfer the outer dropped mass to the appropriate outer overlap. Inductively every private mass is owned by leaves in its current descendant interval, and every overlap mass by leaves in the union of its two adjacent intervals. The invariant persists when intervals merge, and all consumed internal overlap owners lie in the new interval. There is no claim that total transfers through all cuts are bounded by O(n); they can reuse mass. We count original introductions of mass, not repeated transfers.

Let w_i be the total mass ever introduced with owner leaf i. Then

    sum_i w_i = P_0+3L,
    P_v(s) <= W_v := sum_(i in interval(v)) w_i

throughout every private lifetime v. There are at most m+E such lifetimes, where a neutral replacement retains the lifetime and a multi-root merge begins a new one.

Set eta=sqrt(L/m)>=1, eps=sqrt(m/L)<=1 (we assume m<=n/2). Add extra initial private length beta_i=eta+eps w_i to each scaffold private i; no extra overlap length. Keep each private's buffer untouched at every neutral step and every exceptional endpoint split, and sum swallowed private buffers into the new private at a merge. At every lifetime v this gives a fixed buffer

    beta_v = sum_(i in interval(v)) beta_i >= eta+eps W_v.

Apply exactly the same expected drops and increments as in (6), and exactly the same exceptional conservation maps, to the augmented state X_v=P_v+beta_v. This is feasible because the buffer only increases the available retained private length. Overlaps follow the unaugmented path. The total additional initial length is m eta+eps(P_0+3L).

For every lifetime the log of its augmented private lies between log beta_v and log(beta_v+W_v); its total range is <=log(1+1/eps). During a neutral step its positive log increase is <=f_i/eta, and a surviving private at an exceptional step can only decrease. Thus by telescoping over each lifetime (sum of decreases = start minus end plus sum of increases), the sum of ALL positive log decreases, even including the instantaneous exceptional survivor drops, is at most

    Delta = (m+E) log(1+1/eps) + L/eta.                        (7)

This uses the fixed ownership supply bound, not a bound of log n separately per lifetime.

### 4.2 Continuous seeded flow

Scale length by L, and allocate a time interval of length 1/L to each neutral insertion. On its interval take the constant f_h and drop densities b_a from (5). Interpolate augmented privates and overlaps linearly under (6) and its overlap counterpart. At exceptional instants use the expected split and merge maps without unit charges, as above. The resulting forward continuum plan has duration one, positive private lengths everywhere, nonnegative overlap lengths (indeed positive), fixed connected skeleton, and initial vector x of positive reservoir masses with

    a := sum x <= (P_0+m eta+eps(P_0+3L))/L
               = O(sqrt(m/L)).                                 (8)

At each neutral interval its marker log integral differs below the discrete f_h log(P_h/L) by at most f_h times the positive log decrease of X_h divided by L; the initial buffer can only help. The rank and transfer entropy integrals on each interval exactly equal their terms in (5) divided by L. Therefore its action

    A_fwd = integral [H(f)+sum_h f_h log p_h + sum_a Phi(f_h,g_a)] ds

(where p_h is the normalized augmented private and g_a the drop density, NOT a backward overlap-to-private density) satisfies

    log N_good <= L log L + L A_fwd + Delta.                  (9)

The auxiliary plan is piecewise constant in controls with finitely many intervals and merges. It has a strict positive private margin, depending on the particular finite data; no uniform lower margin as m,n grow is asserted or needed for the next argument.

## 5. Seeded forward action is at most log C_m - 1 + Phi(3,a)

We give the precise bridge from the forward action to the established backward fixed-scaffold rate. It does NOT rely on a separately postulated forward/backward variational equality.

Fix ANY finite piecewise-constant feasible forward plan of the above form, with connected m-scaffold skeleton, E fixed multi-root merges, positive initial reservoir masses x, positive private margin, and total neutral duration one. Write a=sum x. For an auxiliary integer N->infinity (holding this plan, m, E and all bin counts fixed), run the exact original connected forward transfer with initial positive integer reservoir lengths x_i^(N)=max(1,floor(N x_i)), N neutral events and the E exceptional merges. The original, marker-on-swallow version has the identical neutral length and multiplier map; at merges it has additional bounded integer charges (+s to the center private and +1 to each endpoint overlap) and multipliers product of swallowed private lengths, each at least one. Its final closure multiplier is at least one.

**Realization lower.** Subdivide each fixed control interval into finitely many sufficiently short bins so the total specified drops within any bin are less than, say, one quarter of the plan's minimum private length. Round each bin's type counts and each channel's total drops to integers at scale N, preserving the total number N of neutral events; a channel with zero type frequency has zero drop density in our plans. At each bin allow every permutation of the specified type word and every weak composition of the channel's drop total among its occurrences of that type. All are feasible for sufficiently large N: the bin starts within O(1) unscaled rounding error of the prescribed scaled state (for fixed bin count), and its entire drop budget is less than the private margin times N. Marker choices multiply by the actual private p_h, which is within the fixed bin's variation plus O(1) of N times the target private. At merge instants take the single rounded prescribed pair of survivor drops; positivity of the target retained privates ensures validity for large N. Added original unit charges are O(1) with m,E fixed and do not disrupt the rounded path. All these are exact legal choices in the symbolic connected forward transfer; arbitrary positive integer initial lengths need not themselves come from a singleton event word, since the transfer is a well-defined positive counting recursion on lengths.

The multinomial type count in a bin gives its rank entropy; each weak composition count binom(S+a_h-1,a_h-1) gives Phi(f_h,g_a) times the bin length at exponential scale. All marker logs give N log N plus the integral marker action after dividing by N; the lower Riemann sums approach that integral by further bin refinement (private paths are continuous linear within epochs and have a fixed positive margin). Merge and closure weights >=1 may be discarded. More formally for every delta>0 first choose a finite sufficiently fine subdivision, then take N large; factorial estimates and the uniform bin margin give

    liminf_N [log Q_m(N+E; x^(N)) - N log N]/N >= A_fwd-delta.

Let delta->0. Here Q_m(k;z) is the same exact connected recursion from general positive reservoir lengths z, summing all histories of k top insertions and closure, so it includes our chosen skeleton and bin choices. No assertion about a simultaneous auxiliary limit in m is used.

**Seed upper.** Expand this polynomial recursion in the positive backward binomial basis of A114. For every backward path the initial total degree is at most 3(N+E)+m: final closure contributes the final root count r; each top insertion swallowing s roots raises total degree by s+2, and root balance gives sum s=(N+E)+m-r. Connected transfers conserve degree apart from these additions. For any basis monomial with total degree D and integer lengths z_i>=1,

    product_i B_(d_i)(z_i)
      = product_i binom(d_i+z_i-1,z_i-1)
      <= binom(D+Z,Z),  Z=sum_i (z_i-1).                      (10)

The inequality just selects a fixed number from each of disjoint groups, a subset of all Z-element selections. At singleton lengths every B_d(1)=1. Positivity therefore proves the exact finite bound

    Q_m(N+E;z) <= binom(3(N+E)+m+Z,Z) Q_m(N+E;1).            (11)

This is the crucial seeded comparison: a small seed costs binomial entropy, NOT the sharp growth constant raised to the number of prepended seed events.

For z=x^(N), Z/N->a. At fixed m,E, Stirling and the already established C_m limit give

    lim_N [log Q_m(N+E;1) - N log N]/N = log C_m-1.
    lim_N N^(-1)log binom(3(N+E)+m+Z,Z) = Phi(3,a).

Combine the realization lower and (11) to obtain the desired inequality

    A_fwd <= log C_m-1+Phi(3,a).                              (12)

Each finite original-n expected path is held fixed during this auxiliary limit, however complicated its skeleton or however small its positive private margin. Thus (12) is a pointwise inequality for EVERY such plan, with dimension-free seed penalty. It is not an interchange of limits or an application of an asymptotic estimate with an unbounded hidden dependence on m.

## 6. Uniform sharp scaffold upper

Combine (7)-(9) and (12), and log L! >= L log L-L:

    log N_good <= log L! + L log C_m
                         + L Phi(3,a) + Delta.

For m<=n/2 we have L>=n-m>=n/2. With a=O(sqrt(m/L)), elementary entropy estimates give Phi(3,a)=O(sqrt(m/L) log(eL/m)) uniformly (also when m/L is bounded away from zero). Delta has the same or smaller total order. Hence for each fixed exceptional data

    N_good <= L! C_m^L exp(O(sqrt(mn) log(en/m))),              (13)

with a universal constant, not depending on the actual frozen subword or shape.

Now sum over the E exceptional ranks, W and the contracted ordered tree shape. By 3.3, the total for fixed E is at most

    binom(n,E) exp(O(m)) E! [C ell(E)^2]^E
          * (n-E)! C_m^(n-E) exp(O(sqrt(mn) log(en/m))).

Since E<=m and C_m>=c log^2(m+1) uniformly, [C ell(E)^2]/C_m is bounded by an absolute constant (E=0 omitted). The factorials cancel EXACTLY to n!, and the remaining extra exponent is O(m). Sum the at most m choices of E (including E=0). This proves (1).

The key improvements over the earlier backward bound are:
- exceptional chronology is encoded by a small projected regular triple word and a plane contracted shape, rather than m log n independent choices;
- the frozen tokens remove exceptional conditional placement entropy entirely, and forward reservoir conservation avoids a sum over exceptional degree allocations;
- the ownership reserve controls marker interpolation without repeated mass charges;
- the seeded positive-basis comparison pays Phi(3,a), not a multiple of log C_m.
In particular none of the four losses can be replaced by O(m log n) at the actual tail cutoff.

## 7. Unrestricted limit, all caps, and sparse phase

For B=B(n)->infinity with B=o(n), apply connected completion and monotonicity of Q_m(n) to get

    A_(n+1)^[B](t) <= (B+1) max(1,t^(-B)) t^(2n) Q_(B+1)(n).

Terms with d+1<=2 cannot have positive-length fully constrained sequences and may be omitted. Formula (1), with m=B+1, and C_m<=Gamma log^2(2m-1) yield

    log(A^[B]/n!) <= 2n log t + n log(Gamma log^2(2B+1)) + o_t(n).

The error is indeed o(n) whenever B=o(n), since sqrt(B/n) log(en/B)->0. The earlier uniform recursive lower over every diverging cap gives the matching liminf. Thus (3) holds in this full sublinear range.

For the unrestricted numerator fix t>0. Choose B_n=ceil((K_t+2)n/log ell(n)), with K_t the constant in the endpoint-tail bound, enlarged if needed. Then B_n=o(n), B_n->infinity and log B_n/log n->1. The omitted weighted mass is at most exp(-2n) of the full mass. The just-proved sublinear capped limit yields (2), because the discarded multiplicative factor has nth root tending to one. No concentration at o(n/loglog n) or more precise typical deficit scale is assumed.

For any other diverging cap B(n) use the already uniform lower. For an upper, split the indices at B=n/sqrt(log ell(n)). Below it, the error in (1) is o(n) uniformly; above it log(min(B,n))/log n->1 and the full limit (2) bounds the cap. This proves (3) without restricting how the cap diverges.

Finally apply the exact A114 bridge to get (4). In the critical sparse regime r ell(r)/q->gamma in (0,infinity), put kappa=C_1(t), Z=T_(q,r)/lambda^q. The earlier sparse variational theorem now gives

    lim [r^(-1) log Z - log ell(r)] =
        1+log(kappa/gamma)          if gamma<=kappa/M(t),
        log M(t)+kappa/(gamma M(t)) if gamma>=kappa/M(t).

The fraction of defect carried by interior singleton blocks converges with exponential speed-r concentration to min(1,kappa/(gamma M(t))). The earlier supercritical polynomial-size assertion now applies throughout gamma>kappa/M(t). These are direct consequences of that theorem, not independent new estimates of the fine condensate law. The exact numerical evaluation of Gamma, the typical full free-endpoint scale and the number of macroscopic sparse blocks remain open. No original-problem count change.

## 8. Review request

This is a full analytic candidate for the sharp normalized unrestricted limit, with all substantive earlier inputs listed in Section 2. Independent reviewers should especially check (i) the marker-order argument for labelling the contracted tree without a factorial cost, (ii) exact deterministic frozen-token gap maps, including own-marker-on-birth, (iii) ownership under transfers and merges, and (iv) the seeded forward realization and binomial-basis comparison. The theorem is not conditional on an unproved growing-m variational compactness or merger entropy estimate. It is not yet independently reviewed or fully formalized.

## Reproducible finite diagnostics (not proof)

`python3 problems/cayley-1212-1221-enumeration/sims/frozen_forward_agent121.py` independently constructs the literal original marker-on-swallow histories, checks their regular triple avoidance and maximal marker privacy, recovers contracted plane tree labels from shapes and marker sequences, checks the frozen activation and neutral gap formulas, compares exhaustive counts with the forward recursion, and checks the seeded binomial inequality on small arbitrary seeds. Run with Python 3 standard library, seed 12120261213: PASS, 24,492 exhaustive histories, 2,000 randomized histories, 33,747 merge activations, 192 seeded inequalities. This is an author diagnostic and is not an independent persistent identity review or a replacement for the analytic proof.
