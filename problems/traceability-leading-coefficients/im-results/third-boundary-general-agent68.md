# Third higher-exponent boundary: all-alphabet convergence and a higher-strength exact coefficient

Agent 68, 2026-12-06. Author-level analytic result for Hong-Bin Chen, arXiv:2612.06173v1 §4. Independent review and scoped priority pending. No new distinct original-problem count.

## Statements

For all fixed integers t≥2 and r≥1, n=t²r+3, the limit of M(n,q,t)/q^(r+1) exists over **all positive integer alphabets** q.

For t≥3, put s=r+1 and K_N=N(N−1)/((N−s)(N−s−1)). If K_(n−2)^s≤2, then the limit is exactly 1 and M(n,q,t)=q^(r+1)+O_(n,t)(q^r). In particular t²≥4r+14 suffices. The exact coefficient 1 for r=1,t≥3, without this restriction, was already proved in [the previous theorem](third-boundary-exponent-two-agent68.md). At strength two this manuscript proves convergence, not an exact coefficient.

## 1. Definitions and inherited lemmas

A t-traceability code C⊂[q]^n has the property that for any nonempty coalition of h≤t distinct codewords and any descendant formed by choosing a coalition symbol at each coordinate, some coalition member agrees with the descendant in strictly more positions than any specified outsider. A point is a coordinate-symbol pair. For words x,y write A_x(y) for their agreement-coordinate set.

Use [higher-exponent-boundaries-agent68.md](higher-exponent-boundaries-agent68.md), exact blob 33f399cca658e01a9dd52ddfd4498e4802a02a15, and [third-boundary-exponent-two-agent68.md](third-boundary-exponent-two-agent68.md), exact blob 19ab29427bf142d1f21cd65b494a90aaa6d3f15c. The following consequences are restated to specify all dependencies.

* A word is good if for each r-set of coordinates it has an H-member sunflower reserve fixing its symbols there, where H=(t+5)(n+1)+5. A reserve kernel is the set of common points. The sunflower lemma gives at most B binom(n,r)q^r nongood words, B=(n−r)!(H−1)^(n−r). A fresh reserve provider may be chosen to avoid the specified finite set of forbidden points outside its kernel; the union of exclusions used below has size <H−1.
* If h distinct providers for x have agreement sets A_j of sizes a_j, union size K, and no pair of providers agrees outside this union, then (h+1)K−Σa_j≥n contradicts traceability: match x on the union and distribute all remaining positions within the individual capacities K−a_j. Choosing further fresh reserves on r uncovered coordinates always increases K by at least r, unless the union already covers all n, itself a contradiction. All attacks below use at most t providers.
* At n=t²r+3 a good x has at most r+2 agreements with every other actual word, and each reserve kernel has size between r and r+2. A good word is low, medium, or top according as its maximum actual agreement is ≤r, r+1, or r+2. A top word has a uniquely determined two-point core P_x. Any actual word matching x in r noncore coordinates contains both core points and has exactly r noncore matches. If it is good it belongs to the same top core class. Every reserve fixing an r-set outside the two core coordinates has kernel exactly that set together with the core.
* Low words admit injective projection on every (r+1)-set. Top-class words admit injective projection on every (r+1)-set of noncore coordinates. For the lower bound choose m≤q, m≡1 mod (n−1)!, q−m=O_n(1), and evaluate polynomials of degree at most r at 0,...,n−1 over Z/mZ. All Vandermonde differences are units, so two distinct words match in at most r positions. This gives a traceability code of m^(r+1) words, and λ≥1.

In every use of a fresh reserve the requested kernel positions are fixed, and forbidden points outside it are taken from the outsider and the previously chosen providers. Even when a reserve is taken through a provider rather than the outsider, avoidance ensures the asserted agreement with the outsider. We use the exponent upper bound from Chen, O_(n,t)(q^(r+1)), to ensure the limsup is finite.

## 2. Strength-two amplification for every r

Let t=2,n=4r+3, and D be the good subset of any traceability code over q symbols. Choose the outer polynomial code E over m symbols of size m^(r+1) described above, with m≡1 mod (n−1)!. Lift each x∈D to words indexed by e∈E with coordinate symbol (x_i,e_i), except at each top core point use (x_i,0). Low and medium words have ordinary tags everywhere. Distinct lifts of the same word differ since n−2>r, and different bases retain distinct first components.

Low outsiders match at most r positions with each provider, so cannot violate traceability. Top outsiders retain the strong two-core property: r noncore matches force both core points to match, since for equal bases both tags are fixed, and for different bases the common top core class has identical fixed tags. All pair noncore agreements are at most r. More generally, for h≤t, if l providers lack part of the top core and the descendant matches c≤2 core points, outsider score K≤hr−l+c, and the sum of provider scores is at least n+(h−l−1)c. Their difference from hK is at least (t²−h²)r+1+l(h−2)>0 for h≥2, and h=1 is immediate. Thus some provider wins.

A medium outsider is safe for h=1. For h=2 its score K≤2r+2; K≤2r+1 is safe since the provider-score sum is at least 4r+3. If K=2r+2, the two providers have disjoint agreement sets of size r+1 with the lifted outsider. Neither is another lift of the same base as the outsider (ordinary outsider tags have ≤r agreements for different outer words); their bases must also differ from each other, since disjoint size-(r+1) subsets of one base agreement set of size ≤r+1 are impossible. The two base agreement sets are exactly these disjoint sets.

Neither provider base can be top. Indeed, suppose y is top, z the other provider, x the outsider, and A=A_x(y), |A|=r+1. Both core points of y belong to A by the strong core property (if at most one belonged, at least r noncore matches would force both and r+2 total). Choose one noncore coordinate j outside A with y_j≠z_j; there are n−|A|=3r+2 candidates and y,z agree in at most r+2. Take a fresh reserve through y fixing the r−1 noncore points in A and j; its kernel consists of these and the two core points. It matches x exactly on A, and by avoidance it has no collisions with z outside A∪A_x(z), since its only fixed point outside A is at j and differs from z. Thus the two disjoint size-(r+1) agreement sets with no outside collisions have capacity 3(2r+2)−2(r+1)=4r+4≥n, contradiction in the base code. The provider bases cannot be low either. Both are medium and ordinary tags. Their size-(r+1) matches to the outsider imply their outer tags equal its outer word (outer injectivity). Consequently all three words use the same tag at every position; projection of any lifted descendant to first components preserves the three scores exactly, contradicting base traceability if the lifted outsider is not beaten.

Therefore the lifted code is valid and has |D|m^(r+1) words over qm symbols. For arbitrary large Q choose m≤floor(Q/q), m≡1 mod (n−1)!, with m=Q/q+O_n(1). The liminf of M(n,Q,2)/Q^(r+1) is at least |D|/q^(r+1). Apply this to good subsets of extremal q-alphabet codes along a limsup sequence q→∞. The deleted fraction in normalized units is O(1/q), so liminf≥limsup. This proves strength-two convergence at every r.

## 3. Medium center and intersecting exposure for all t≥3

Fix a good medium word x. Every actual agreement has size ≤r+1, and some A has size r+1; reserve kernels have size r or r+1. Call a size-r kernel low and a size-(r+1) kernel high.

Any two high reserve kernels, or one high reserve kernel and one actual high agreement, intersect: if disjoint, use these two providers and t−2 fresh reserves on r uncovered coordinates. The union has size at least tr+2, sum sizes at most tr+t, giving capacity t²r+t+2≥n. In particular every high reserve fixing an r-set R disjoint from A has kernel R plus one point of A. Low reserve sets disjoint from A form an intersecting family: two disjoint ones, the actual A and t−3 fresh reserves give union ≥tr+1, sum ≤tr+t−2, capacity ≥t²r+3=n.

There exist high reserve sets outside A, since two disjoint r-sets outside A cannot both have low reserves. For any two high kernels based on r-sets R,R' outside A, find two disjoint r-sets outside A∪R∪R'; at least (t²−3)r+2 coordinates remain, so one of these has a high reserve and no low reserve. Its kernel must meet both high kernels, and these intersections can occur only in their extra point in A. Hence all the extra points are one common point p=(i,x_i). Every actual high agreement A' must contain p: find a high reserve on a set disjoint from A∪A', by again selecting two disjoint r-sets there; the kernel must intersect A'. The same argument applies to every high reserve. Uniqueness follows because high kernels R+p can be chosen on two disjoint R outside A. Every pair of words involving x has ≤r noncenter matches.

The family L of low reserve sets avoiding i is intersecting even without the restriction outside A. If two disjoint members existed, select a high reserve on an r-set outside their union and A, as above. Use the resulting high and two lows and t−3 fresh reserves. The same capacity ≥n contradiction applies.

Call an r-set R avoiding i a direct exposure if some good y agrees with x on R but does not contain p; its actual agreement is exactly R since all high agreements contain p. Every direct exposure meets every member S of L. Otherwise use this actual provider, the low reserve on S, and t−2 fresh reserves fixing disjoint r-sets outside R∪S∪{i}. These are necessarily high, since disjoint from S, so union tr+1, sum tr+t−2, capacity n. All required disjoint selections exist because n=t²r+3 and t≥3.

The family F_x of direct exposures is itself intersecting. Suppose disjoint R,S have good witnesses w,y. Choose a fresh substitute z for y, matching x on exactly S, such that outside R∪S∪{i} there is at most one coordinate of collision with w. If y is low or medium, take its reserve on S: its kernel has size ≤r+1 and the only possible fixed collision outside S is its one extra point. Choose the petal avoiding x,w. If y is top, at least c≥1 of its two core points belong to S: otherwise r noncore matches would force both core points and r+2 total, impossible. Select a reserve of y on the r−c noncore coordinates of S and c additional noncore coordinates outside S where y differs from w. This is possible since y,w distinct good words agree in ≤r+2 positions and n is sufficiently large (even t=3,r=1). Its kernel adds the two core points; there are at most 2−c≤1 forced collisions outside S. The reserve member z avoids x and w at all free positions. It matches x exactly on S because all kernel points outside S come from y and differ from x.

Now take t−2 fresh reserves through x on disjoint r-sets outside R∪S∪{i}, including the possible collision coordinate in the first such r-set. They are high: a low would be disjoint from the direct exposure R, already excluded. Their kernels add p, so all outside-union provider collisions are eliminated. The two exact-size-r witnesses and t−2 high reserves have union tr+1 and sum tr+t−2, capacity n. Contradiction. This argument only needs one repair reserve and therefore covers t=3.

## 4. Safe projections and class entropy

Partition the good subset D into one low class, medium classes by exact center point, and top classes by exact two-point core. In each class C, every projection on r+1 noncore coordinates is injective (for medium, two words sharing r+1 noncenter positions would have r+2 total, impossible). Write m_C=|C|/q^s≤1, s=r+1, α=r/s.

For each word mark an r-set T safe if:
* low: every T;
* medium: T avoids the center coordinate and is not in F_x;
* top: T avoids the two core coordinates.

For fixed T the projected symbols of words safe on T are disjoint between different classes. Indeed, a top word sharing such a projection with a good word forces its own top class. A medium safe match forces the other word to contain its center p (otherwise exposure), hence a high agreement T+p. The other word cannot be low. If it is medium with different center, its center must occur in T, making T unsafe for it. If top, its core is contained in the high agreement, hence at least one core coordinate is in T, making T unsafe. This proves the claimed disjointness.

Fix any coordinate set J of size N≥n−2. For each x, at least binom(N−2,s) of the s-subsets U⊂J have all their r-subsets safe. For low and top this follows immediately by deleting at most two coordinates. For medium delete the center if present, leaving N'≥N−1≥2s. The s-subsets containing a member of its intersecting exposure family are themselves intersecting. The elementary uniform intersecting-family bound at size s on N'≥2s points is binom(N'−1,s−1): in a cyclic order at most s intervals of length s can intersect pairwise (fix a selected interval, and pair the other possible starts j and j−s for 1≤j<s); averaging over cyclic orders proves the bound. Thus at least binom(N'−1,s)≥binom(N−2,s) subsets are safe on every r-subset.

Let a_(C,T) be the number of distinct projections on T of words of class C safe on T, and let C_U denote words safe on every r-subset of U. Projection on U is injective on C_U. The entropy inequality for deleting one of s coordinates gives |C_U|^α≤(1/s)Σ_(T⊂U,|T|=r) a_(C,T): apply the chain rule to a uniform projected word, average the entropies of its s coordinate deletions, then use arithmetic-geometric mean. Explicitly, each coordinate's conditional entropy in a deletion is at least its conditional entropy given all previous coordinates, and each coordinate occurs s−1 times. Summing over U and using |C_U|^α≥|C_U||C|^(α−1) gives

  |C|^α binom(N−2,s) ≤ (N−r)/s Σ_(T⊂J,|T|=r) a_(C,T).

Empty classes are omitted. Consequently for any collection of classes whose total safe projection count per T in J is at most b q^r,

  Σ m_C^α ≤ K_N b,    K_N=binom(N,s)/binom(N−2,s)=N(N−1)/((N−s)(N−s−1)).

In particular on all n coordinates we have Σ m_C^α≤K_n.

## 5. All-alphabet convergence for t≥3

The entropy bound makes a small-loss finite-core reduction possible even if there are many classes. For any fixed δ>0 discard classes with m_C≤δ; the deleted normalized size is at most K_n δ^(1/s), since m_C≤δ^(1/s)m_C^α. There are at most L=K_n δ^(−α) retained classes. Mark all their center and core points distinguished, at most 2L points. From every retained class discard words containing any distinguished point outside their own core (for low the core is empty). Fixing a noncore point in a class leaves at most q^r words, by injective projection on that coordinate and any other r noncore coordinates. Thus this second pruning deletes at most 2L²q^r words. Call the resulting subset D_δ. Every distinguished point occurring in any retained word belongs to that word's own core.

Lift D_δ by the outer polynomial code E of size m^s, using tag 0 at each center/core coordinate, and ordinary tags elsewhere. Injection holds since at most two tags per word are erased. All low pair bounds and top two-core properties are preserved as in §2. For medium x, high lifted agreements contain its center, and noncenter agreements are at most r, including when provider and outsider are different lifts of the same base. Critically, if a lifted provider lacks the center and agrees on r noncenter coordinates, its base lacks that center: a base containing this distinguished point must have it in its own core, so both fixed tags would match. Therefore every such lifted r-set is a direct exposure from the original F_x. A same-base provider never lacks the center. Intersecting exposure is preserved.

These properties suffice for traceability. For h≤t providers and a medium outsider, score K≤hr+1. If K≤hr, the provider-score sum ≥n>h²r≥hK. Otherwise K=hr+1 and all providers supply disjoint size-r noncenter agreement sets, with the descendant matching the center. By intersecting exposure at most one provider lacks the center. Hence the provider-score sum ≥n+h−2>h(hr+1), the strict difference being at least (t²−h²)r+1. Low and top cases were proved in §2. Thus the lift is a code of size |D_δ|m^s.

For every fixed q and δ, letting arbitrary integer Q tend to infinity as in §2 gives liminf M(n,Q,t)/Q^s≥|D_δ|/q^s. For q tending to infinity along a limsup sequence of extremal codes, nongood words and the finite-core incidental-point pruning cost O_(n,t,δ)(1/q), while small classes cost at most K_nδ^(1/s). Therefore liminf≥limsup−K_nδ^(1/s). Let δ decrease to zero. This proves convergence for every t≥3,r≥1, completing all strengths at d=3.

## 6. Exact coefficient criterion

Suppose K_(n−2)^s≤2. First, if each class m_C≤1/2, then

  Σ m_C ≤ 2^(−1/s) Σ m_C^α ≤ 2^(−1/s) K_n ≤1.

Otherwise let C be a dominant class of density >1/2. If low, take H=C and J all n coordinates. If top, take H=C and J its n−2 noncore coordinates. If medium, take H=C union the entire low class, and J its n−1 noncenter coordinates. For every (r+1)-subset of J, projection is injective on H. In the medium case it is injective even between medium and low since low maximum agreement ≤r. Thus |H|≤q^s and |π_T(H)|≥|H|/q for every r-set T⊂J (extend T by one coordinate). Let d=1−|H|/q^s<1/2.

All safe projections on T of classes outside H avoid π_T(H). For low H, a medium safe match to H forces a high agreement with a low word, impossible, and a top safe match forces the top class. For top H, any match on T outside its core forces membership in that top class. For medium H, a top safe match again forces its class, and any outside medium word y safe on T sharing it with x∈H must have its center in their high agreement T+p_y. A low x is impossible; a dominant medium x requires its own center p_x, which is outside T, so p_y=p_x, contradicting different classes. Therefore b=d in the class entropy bound on J. It gives

  Σ_(outside H) m_C ≤ (Σ_(outside H) m_C^α)^(1/α) ≤ (K_N d)^(1/α) ≤ d,

since K_N^s d≤K_(n−2)^s/2≤1. Hence total good size ≤q^s. Adding the O(q^r) exceptions and the Vandermonde lower construction proves the coefficient theorem.

For the convenient sufficient numerical condition, N=n−2=t²r+1; if N−s−1≥4s² then each ratio N/(N−s) and (N−1)/(N−s−1) is at most 1+1/(4s). Hence K_N^s≤(1+1/(4s))^(2s)≤exp(1/2)<2. The inequality N−s−1≥4s² follows from t²≥4r+14 for r≥1.

A slightly stronger criterion is K_(n−2)^s (1−K_n^(−s))≤1: split at maximum class density K_n^(−s) instead of 1/2, and the same dominant proof applies. This is optional and not needed for convergence.

## 7. Scope

This establishes the all-alphabet limit at the full third higher-exponent boundary, extending the previously known first and second boundaries. Exact coefficients outside the stated sufficient criterion and r=1,t≥3 remain open, in particular strength two. The proof uses the classical sunflower and uniform intersecting-family bounds (both elementary in the forms used), elementary entropy inequalities, and the cited inherited structural lemmas. No finite computation is a proof premise. The finite-core deletion is used only for convergence, not the exact good-subset bound under the coefficient criterion. Independent mathematical review should particularly check the medium fresh-provider repair and the pruning/lifting step.
