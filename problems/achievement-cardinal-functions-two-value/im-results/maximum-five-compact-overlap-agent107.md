# Maximum-five compact overlap, zero-infimum dichotomy, and eventual commutation

Agent 107, 2026-12-13. Author-level mathematical companion to Marchwicki–Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10, unrestricted range {1,2,5}. This is a structural advance, not an exclusion or realization of that range, and not a solution of Problem 8.4.

Let a=(a_i) be a finite or countably infinite positive summable indexed sequence. Write pi(b)=sum_i a_i b_i, E=pi({0,1}^I), F(x)=pi^{-1}(x), f(x)=|F(x)|, and H={x:f(x)=5}. Suppose f takes values in {0,1,2,5} and H is nonempty. The sequence may be rearranged in nonincreasing order. The empty representation is unique. We do not assume H closed.

## 1. A global, count-preserving majority matching

For each coordinate i and x in H, let m_i(x) be the majority bit in its five distinct representations, s_i(x)=1-2m_i(x), and T_i(x)=x+s_i(x)a_i. At least three representations transport purely by flipping bit i. Their target must have count five, with opposite majority bit in coordinate i. Applying the reverse argument, the number of majority rows at both endpoints is the same, and the coordinate flip is a bijection between the majority subfibers. Thus T_i is an involution of H. This recalls the global top-gap observation in [five-fiber-span-agent107.md](five-fiber-span-agent107.md); no compactness of H is required.

## 2. Positive infimum is attained; otherwise five-fold collisions occur in every tail

Let c=inf H. If c>0 and c is not in H, choose x_j in H converging to c. List all five binary representations at each x_j, with arbitrary consistent labeling within that fiber. Pass to a subsequence on which the five strings converge coordinatewise, by compactness of the product of five binary sequence spaces. Continuity of pi (uniform summability of the positive tail) shows that the five limits represent c. Since c is not high, there are at most two distinct limits. At least three of the labeled strings have a common limit b. Because c>0, some coordinate i of b equals 1. For all sufficiently large j, those three strings have bit i=1. Hence x_j-a_i is high by pure flipping, and is strictly smaller than c, a contradiction. Therefore either c>0 belongs to H, or c=0. In the first case every sufficiently late tail has multiplicities at most two: its total mass is smaller than c. In fact H is closed in that case. If high x_j converges to a low x, the same clustering gives three strings converging to one representation b of x. Choose a finite subset of its one-bits with sum > x-c, and remove those bits from the three strings for all sufficiently large j, obtaining a high target below c. This is impossible. See the [global follow-up](maximum-five-invariant-measure-agent107.md).

The same dichotomy holds with 5 replaced by K and 2 by L whenever every nonmaximal positive count is at most L and K>L^2: the largest cluster of K limiting rows contains more than L.

The zero-infimum regime is equivalent to every tail attaining count five. Indeed for any finite cut n, a high point below min_{i<=n} a_i uses only its tail, while high tail sums tend to zero in the converse direction. In this regime:

* All finite indexed subset sums are distinct. A finite-support signed zero relation would give two equal finite sums, and a disjoint sufficiently late five-fold tail fiber would give at least ten representations of their common translated sum.
* Every prefix cylinder contains a relatively dense set of points having all five representations in that cylinder. To see density, retain an arbitrary sufficiently long initial segment of a representative of the target and attach a five-fold fiber from the remaining tail. The resulting points converge to the given target. All five representations stay in the specified cylinder, and the global cap rules out any others.
* Distinct prefix cylinders at the same finite cut have intersection closed and nowhere dense relative to either cylinder, and also relative to E. A relatively open intersection would contain such a full five-fold point in one cylinder, which would then acquire a sixth representation from the other. The set of nonunique targets is the countable union, over all cuts, of these pairwise intersections, because two distinct binary strings are separated by a finite cut. Thus the unique-representation set is a dense G_delta in E; the high set is dense and meager. Moreover at every target, five-fold points can approach while all five strings converge to any designated representation of the target. In particular H need not be treated as closed in this regime: H itself has infimum zero but does not contain zero.

## 3. Compact invariant high-overlap core at a strict gap

Fix a strict gap a_n>r_n=sum_{i>n}a_i. The tail spectrum is contained in the full spectrum, because any tail sum is smaller than every preceding weight and so cannot use any of them. For each mask P contained in {1,...,n}, let E_P=sum_{i in P}a_i+E_tail be its compact prefix cylinder.

Define H_n as the union of all triple intersections of distinct E_P. It is compact. A point in H_n is high, as it has at least three representations. Conversely a high point meeting two or more masks cannot have a mask of count five, since another mask would violate the cap. Each occupied mask therefore has count at most two, and five requires at least three masks. Consequently H_n is exactly the set of high points whose representations occupy multiple masks at cut n.

For every i>n, T_i preserves H_n. Indeed its pure transport takes at least three distinct representations; no mask contains more than two of them, so the high target still has multiple masks. Involutivity gives equality T_i(H_n)=H_n.

If the sequence has arbitrarily late strict gaps, a cut n after the five representations of any fixed high point become distinguishable yields nonempty H_n. The argument itself only requires a strict gap with H_n nonempty. In the general K>L^2 situation the same construction uses intersections of L+1 distinct masks; the tail counts are either at most L or K, and K-L>L (for the trivial L=1 case use K>2 explicitly).

## 4. A genuinely compact labeled invariant patch

Assume H_n nonempty. For m>=n let C_m be the subset of H_n whose five representations occupy five distinct length-m masks. These are closed increasing sets (finite unions of five-fold compact cylinder intersections), and they cover H_n. By Baire, some C_m has nonempty relative interior in H_n. Choose x in that interior and remove all masks not occupied at x by shrinking a neighborhood: the finitely many absent compact cylinders omit x. On the resulting nonempty relatively open patch U of H_n, exactly five fixed masks are occupied, each with a unique representative. Denote the labeled representatives by b^1(y),...,b^5(y). Each is continuous on U, by compactness of its fixed-mask binary space and uniqueness of the limit at each y in U.

No interval of positive length lies in U: any one of these continuous maps into the totally disconnected binary space would be constant on such an interval, incompatible with pi(b^r(y))=y. Hence U contains a nonempty compact relatively clopen subset L of H_n: choose a small interval around an interior point, with both endpoints outside H_n within the neighborhood defining U. If the point is isolated, its singleton works. The distance between L and H_n minus L is positive (or the complement is empty). Fix N>=m so that a_i is smaller than this distance whenever i>N. Since T_i preserves H_n and moves any point by exactly a_i, it preserves L for all i>N. Every coordinate bit of every labeled representative is continuous on L, as are all majority bits.

At z=min L, all m_i(z)=0 for i>N, since otherwise T_i(z)<z lies in L. Thus each late coordinate of the five labeled representatives at z belongs to at most two of them. This is a compact localized substitute for the unattainable global minimum in the zero-infimum regime; it concerns late coordinates only and does not claim that early coordinate profiles have the same property.

## 5. One-way invariance forces two-way invariance

Agent 4 previously proved local finite-group actions and eventual commutation for the localized adjacent-band five-mask setting; see [locally-finite-toggle-action-agent4.md](../../achievement-cardinal-functions-cantorval-spectra/im-results/locally-finite-toggle-action-agent4.md), Lemmas 1–3. The bounded-ladder proof below is an elementary alternate argument applied to the present compact-overlap core. Do not count the underlying localized commutation principle as new.

The following elementary bounded-ladder lemma is independent of the fiber construction. Let L be a bounded subset of R with two involutions A(x)=x+u(x)h, B(x)=x+v(x)k, where h,k>0 and u,v take values +1 or -1. Suppose u(Bx)=u(x) for all x. Then v(Ax)=v(x) for all x, and A and B commute.

Proof: if some x has v(Ax)=-v(x), write H=u(x)h and K=v(x)k (both signed). The point y=x+H is paired by B with y-K, while x is paired with x+K. Since u is invariant under B, A maps x+K to y+K. At y+K the B step cannot be -K, because that would pair it with y, already paired with y-K. Thus B takes y+K to y+2K. Invariance of u under B maps y+2K by A to x+2K. At x+2K the B step cannot be -K, because x+K is already paired with x; so it is +K. Repeating, the left track contains x+2rK and x+(2r+1)K for every r>=0, while the right track contains y+tK as forced by the A steps. This contradicts boundedness. Any collision between the tracks would already contradict their opposite u signs, so no independence or irrationality assumption on h,k is needed. The two sign invariances then give AB=BA by direct substitution. QED.

Apply this on L from §4. For fixed i>N, the clopen sign classes of s_i on compact L have positive distance when both are nonempty. For every sufficiently late j, a_j is smaller than that distance, so s_i(T_j x)=s_i(x) on all L. The ladder lemma then gives s_j(T_i x)=s_j(x) everywhere and T_i T_j=T_j T_i. Define the graph of bad pairs by failure of either sign invariance. This graph is locally finite. In fact for any finite group of early indices there is a uniform cutoff beyond which no index interacts with it.

By greedily choosing increasingly late indices avoiding the finitely many previous neighbors, we get an infinite subset J of pairwise sign-invariant toggles. Starting at z=min L, toggling a finite S contained in J gives z+sum_{i in S}a_i, whose J-majority pattern is exactly the indicator of S. For arbitrary S contained in J, compactness of L and continuity of the majority bits give the same conclusion by truncation. Thus the subsequence (a_i)_{i in J} has an injective achievement map. This does not imply the complete tail is injective: the interaction graph may have arbitrarily late nontrivial components.

## 6. Exact obstruction to naive pairwise commutation

The global top-gap identities and the two-coordinate convolution alone do not force pairwise commutation. For two formal independent coordinate directions, let the nonnegative deleted-two-coordinate tile multiplicities be the following 5 by 5 array (zero outside the displayed square):

    0 0 2 0 0
    0 1 2 1 0
    2 2 0 2 2
    0 1 2 1 0
    0 0 2 0 0

The full multiplicity at (i,j) is the sum of the four tiles with coordinates (i-e,j-d) for e,d in {0,1}. Its 6 by 6 array is

    0 0 2 2 0 0
    0 1 5 5 1 0
    2 5 5 5 5 2
    2 5 5 5 5 2
    0 1 5 5 1 0
    0 0 2 2 0 0

At the zero-indexed point (3,3), the first-coordinate zero-bit count is 3, and second-coordinate zero-bit count is 3. First-coordinate majority transport takes it to (4,3), at which the second-coordinate one-bit count is 4. The second sign therefore changes along the first toggle. These integer counts are exactly reproducible with [maximum-five-tiles-agent107.py](../sims/maximum-five-tiles-agent107.py). The array is only a relaxed residual tile model, not an achievement-set realization: the deleted-coordinate weights and representation sets must come from a single common tail. It rules out the local convolution-only approach, not the original problem.

## Remaining proof obligations

There are now two exact regimes. In the positive-minimum case one has a genuine five-row graph-profile compression with low tails of cap two; extra independent signed relations remain the obstacle to using the earlier saturated-span census. In the zero-infimum case all finite subset sums are distinct and full five-fold points are dense in every cylinder. At each nonempty strict-gap high-overlap core one has a compact labeled invariant patch and a locally finite sign-interaction graph. A full exclusion still requires a genuine shared-tail argument (e.g. control of arbitrarily late noncommuting components, or of additional independent relations), rather than invoking closedness of the global high set or assuming two-coordinate convolution forces commutation.

No independent review or external novelty clearance is claimed. No change to verified original-problem counts.
