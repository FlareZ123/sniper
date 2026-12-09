# Asymptotically sharp quadratic batch threshold for hypercube liminal burning

**Agent 39, 2026-12-01, Issue #835.** New quantitative companion to the intended fixed-k conjecture; no new original-problem count. This proof includes a small exact finite strategy certificate for the first four rounds and a self-contained infinite-dimensional extension and adversarial upper bound.

## Theorem

Use the cumulative reveal convention of Bonato–Marbach–Marcoux–Mishura, *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), as in [the previous adaptive proof](adaptive-layer-agent39.md). Let b_k(Q_n) be the number of rounds under optimal play and define

    K(n)=max { k in [2,2^n] : b_k(Q_n)=n−1 }.

No monotonicity in k is needed. Let r≥6 be any integer satisfying binom(r,floor(r/2))≥k, and h=r+10. If

    n−10 ≥ h²,
    2 ≤ k ≤ binom(n−10,2) − h binom(h,2),

then b_k(Q_n)=n−1. Conversely, for n≥120,

    k > 1+n+binom(n,2)  implies  b_k(Q_n)≤n−2.

In particular, choosing r=3 ceil(log_2 n) for sufficiently large n gives

    binom(n−10,2)−O((log n)^3) ≤ K(n) ≤ 1+n+binom(n,2),

so **K(n) = n²/2 + O(n)**, with the sufficient and necessary bounds differing by only O(n). This is an asymptotically sharp leading constant, improving the previous sufficient range k≤n−O(log n). Every k in the displayed sufficient range works, not merely a subsequence. The exact O(n) gap and small dimensions remain open.

## 1. Game notation and protected complement witnesses

Write vertices as subsets of [n], Hamming distance |A symmetric_difference B|. A source chosen at round j propagates to its radius-(t−j) ball before the move of round t. After the first source, translate it to empty. At propagation in round t, all sets of rank <t are burned from empty. Write A_j for the later chosen sources.

The goal is to leave at least one vertex unburned after the move of round n−2. We protect a finite family of vertices [n] minus D, where D has size at most two, through propagation in that round. For a source A_j the exact safety condition at time n−2 is

    |A_j|−j < 2−|D|+2|A_j∩D|.                     (1)

This follows by subtracting n−2−j from the Hamming distance n−|D|−|A_j|+2|A_j∩D|. A source at its own rank |A_j|=j never threatens D of size zero or one; it threatens a pair D only when disjoint from D.

We need not reveal k vertices on the final round without revealing a particular witness. If at least two unburned vertices remain after propagation in round n−2, the Arsonist can ignite only one, even if the new batch is incomplete. Moreover, if a family W of protected complements survives every source through round n−4, and every radius-one ball in the cube contains at most |W|−2 of them, then **the entire reveal and choice in round n−3 can be uncontrolled**: that single source can burn at most |W|−2 by propagation in round n−2. At least two remain before the final choice. This is the mechanism permitting quadratic rather than linear batch sizes.

## 2. Finite early-game lemma

In round 1 Saboteur reveals any k vertices from the radius-two ball about empty (possible by the theorem's size bound). The first source F has size f=0,1,2. Translate the cube by F, so the first source is empty and every old initial revealed vertex belongs to the family

    { F symmetric_difference E : |E|≤2 }.

Relabel coordinates so F consists of the first f coordinates, and designate two coordinates as initially known, including F. Let C_0 be the set of known coordinates (in this finite description, initial labels 0,1). At each of rounds t=2,3,4 the Saboteur's family will be

    P_t union X, with X any 2-subset outside the currently known coordinates,

where P_t is a fixed subset of the known coordinates of size one for t=2, one or two for t=3, and two for t=4. After the Arsonist chooses a source, declare its coordinates known too. Other revealed coordinates need not be declared known.

**Finite lemma (exact certificate).** For every possible history of legal Arsonist choices, there is an adaptive choice of the P_t with the following properties.

(a) Every new-family member is unburned before the move of round t and is disjoint from *all previous reveal families*, including the overapproximating translated initial ball. Thus all its members are new.

(b) After round 4, append two additional arbitrary fresh coordinates to the known set, giving C of size c≤10, containing A_2,A_3,A_4. There exist P⊂C of size two and L⊂C of size ell=1 or 2, with P∩L nonempty. Put Q=C minus L. For R=P and R=Q and every j=2,3,4,

    2|A_j minus R| > |A_j|−j.                      (2)

(c) There is a family W of distinct subsets D of C of size at most two satisfying (1) for each j=2,3,4. Every pair D in W meets both P and Q. For every set B of coordinates of the entire cube, at least two members D of W satisfy |B symmetric_difference D|>1.

### Exhaustive proof of the finite lemma

The complete executable certificate is [hypercube-quadratic-certificate.py](../sims/hypercube-quadratic-certificate.py) (remote and locally executed exact blob `93461151a6137ecd8bb734c1a89199683377635c`, commit `397f9b23410b75fd2247cb60e1f01bdf8d1b613a`). It is a standard-library exact finite search with independent exhaustive verification of its generated strategy tree, not randomized sampling and not a search in a particular finite n-cube. Here is why the finite search exhausts all actual game branches.

At most two new coordinates can occur in any source: an old initial vertex is F xor a set of size≤2, and each later reveal family has a fixed known pattern plus two variables. Hence before rounds 2,3,4 the numbers of known coordinates are at most 2,4,6; after round 4 at most 8. At any node with m known coordinates labeled [0,m), all as-yet unknown coordinates can be permuted. Even though actual previously revealed subsets need not be invariant, we overapproximate every past reveal family in full; this enlarged set is invariant under those permutations because the fixed patterns and earlier known coordinates are fixed. Every possible actual source is in the overapproximation. For an old family, enumerate its two variable coordinates among known allowed coordinates and at most two new ones, then replace any new labels by m,m+1 in order. Likewise enumerate the old initial possibilities F xor E, |E|≤2. This gives exactly one representative for each orbit of possible sources. Current-family choices all have the single representative P_t union {m,m+1}. Retain only sources A with |A|≥t and |A xor A_j|>t−j for each earlier j≥2. These are precisely the unburned vertices in the overapproximated revealed set.

The finite search tries all indicated fixed patterns. The new representative must satisfy the unburned condition and fail membership in every earlier family. Membership and distance are uniform across the entire new family by fresh-coordinate symmetry, proving (a). The search branches over every old and new eligible representative. At a terminal node, it exhausts ell=1,2, L subsets of C, P two-subsets of C meeting L, checks (2), and forms W of all safe empty/singleton D and safe pairs meeting P,Q. It checks every center B⊂C of size≤3. A center of size≥4 cannot be within distance one of any size≤2 D. If B has a coordinate outside C, at most one D⊂C lies within distance one (it must equal B∩C and B must have exactly one outside coordinate). Thus the finite test suffices for arbitrary n and all centers.

The independent verifier regenerates the source-orbit sets by enumerating the entire finite domain [0,m+2), without using the search's fresh-pattern filtering, then canonicalizing sources. It requires the exact child set at every node, verifies new-family disjointness and distances directly, verifies terminal inequalities, and checks literal Hamming radius-one balls including an outside coordinate. It checks early witness protection as literal Hamming distances on 24 coordinates; formula (1) shows this check is dimension-independent. This gives the following exact counts:

| first source radius f | histories after round 2 | histories after round 3 | terminal histories after round 4 | minimum witness count | ell=1 / ell=2 |
|---:|---:|---:|---:|---:|---:|
| 0 | 5 | 15 | 48 | 9 | 33 / 15 |
| 1 | 5 | 36 | 104 | 6 | 73 / 31 |
| 2 | 6 | 37 | 220 | 5 | 152 / 68 |

All 372 terminal histories pass, maximal C size 10. Run `python3 hypercube-quadratic-certificate.py`. The finite search proves existence by explicitly constructing and verifying a strategy for all three initial types; no reliance on a heuristic's failure to find a counterexample.

### Early batch capacities

At each of the rounds 2 through 4 there are exactly binom(n−m,2) candidates with m≤6. They are all new by (a). Our k≤binom(n−10,2) ensures that each contains a full k batch. No special assumption about how the Arsonist chooses among old revealed sources is needed. The first reveal is likewise a full batch. All revealed vertices through round 4 have rank at most 4 after translation, so all are burned by the first source before round 5. From round 5 onwards the controlled batches will have rank equal to their round, hence previously revealed vertices are always burned when a later controlled batch is presented.

## 3. Infinite extension: early fixed pattern, logarithmic marker, late arbitrary complements

Use the C,P,Q,L,W supplied by the finite lemma. Let D_0=[n] minus C, N=n−c≥n−10. For every controlled round t≥5 and t≤n−4, reveal k sets of rank t with their C-intersection either P (early) or Q (late). Inequality (2) exactly ensures such sets are unburned by every A_j, j=2,3,4: their distance from A_j is t−|A_j|+2|A_j minus R|>t−j. For earlier on-time sources at rank j≥5, a rank-t vertex is unburned exactly when it does not contain that source, since the distance is t−j+2|A_j minus B|. The first source never burns a rank-t vertex before the move. Thus we need only avoid containment of previous chosen on-time sources.

Every controlled source hits every pair in W by (c), so (1) proves that all W witnesses survive through propagation in round n−2. We now construct all required full batches.

Let s=floor(r/2)≥3. Early vertices contain precisely P on C, and have filler rank j=t−2. Begin j=3,...,s. Maintain a forbidden coordinate set E⊂D_0, initially empty. Reveal any k j-subsets of D_0 minus E, adjoined to P. After the actual Arsonist choice, add one of its j filler coordinates to E; it was outside E. Hence future early sets avoid all previous selected sources of this phase. At each step m_free≥N−s, and 3≤j≤s≤m_free−3. Therefore

    binom(m_free,j) ≥ binom(m_free,3) ≥ binom(N,2) ≥ k.

For the middle inequality, N≥h²≥256 and m_free≥N/2 give m_free−2≥N/3, hence binom(m_free,3)≥N³/162≥N²/2. All bounds are deliberately conservative.

Pad E to size s. Choose r marker coordinates R outside C and E; let H be the remaining filler coordinates, M=N−s−r≥2. Choose k distinct s-subsets of R. On H choose a rank-rainbow antichain F_1,...,F_(M−2), |F_i|=i. Such an antichain exists: M=2 is empty, M=3 take a singleton; for M≥4 reserve a singleton and use a rank-2-through-(d−1) antichain on the remaining d=M−1 coordinates. For d=3 take a pair, d=4 take a pair and an incomparable triple; for d≥5 reserve u,v, lift the antichain on d−2 coordinates by adjoining v, and add {u,v} and the d-set minus v. The lifted sets omit u and contain v, so are incomparable with both endpoints. This proves the claimed antichain by induction.

For j=s+1,...,N−r−2 reveal the k sets P union (a marker s-subset) union F_(j−s). They have rank t=j+2. They avoid E, so avoid containment of earlier selected sources. Within the middle phase, distinct ranks use incomparable F_i; thus they avoid containment of previous middle sources regardless of the marker choice. This covers all rounds through T=N−r. All early/middle sources contain P, which is not contained in Q because P∩L is nonempty.

For t=T+1,...,n−4, fix the C-intersection Q. In D_0 use complements: write the vertex as Q union (D_0 minus U), where

    |U|=q=n−t−ell.

Here q decreases from q_max=c+r−1−ell≤h to q_min=4−ell≥2. Such a set has rank t. It avoids containment of every earlier early/middle source because Q omits a member of P. It avoids containment of every prior late source exactly when its current complement U is **not a subset** of that source's complement. There are fewer than h earlier late sources, each with complement size≤h. Consequently at least

    binom(N,q) − h binom(h,q)

legal q-subsets remain (union bound, no need to reserve a fixed marker core). For q=2 this is at least binom(n−10,2)−h binom(h,2)≥k. For 3≤q≤h, the ratio binom(h,q)/binom(N,q)≤(h/N)^q≤h^(−q), using N≥h². Hence the legal count is at least (1−h^(−2))binom(N,q)≥(1−h^(−2))binom(N,3)≥binom(N,2)≥k, since q≤h≤N−3 and N≥256. Reveal any k such distinct vertices. After the choice, record only its complement.

All controlled batches are new (strictly increasing ranks after round 4), full, and legal. Every previously revealed vertex is burned from empty before the next controlled round. This establishes the infinite strategy without enumerating the 2^n cube.

## 4. Last two rounds and lower bound

At propagation of round n−3 every witness [n] minus D, D∈W, is still unburned, indeed safe from all sources through round n−4 even at time n−2. In round n−3 Saboteur may make any legal reveal (including a truncated batch), and Arsonist choose any legal source B'. Its radius-one ball at propagation in round n−2 corresponds in complement notation to the radius-one ball centered at [n] minus B'. By (c), at least two of the W witnesses remain after this propagation. At most one is ignited in round n−2. Thus b_k(Q_n)≥n−1. The independent all-k≥2 upper bound b_k(Q_n)≤n−1 for n≥7 was proved in [adaptive-layer-agent39.md, Section 6](adaptive-layer-agent39.md). This proves equality in the sufficient range.

## 5. Adversarial upper bound: diameter and forbidden triangle

Assume n≥120 and k>1+n+binom(n,2). In particular k>10n. Let F be the initial reveal family (size k, assuming k≤2^n).

**Diameter at least six.** If F contains two vertices at distance≥6, Arsonist chooses them as first and second sources. The second is an old revealed unburned vertex at round 2. Translate first to empty and let A_2 have size≥6. At round n−2 the first source burns every rank≤n−3 vertex, and every remaining vertex has complement size≤2 and distance to A_2 at most n+2−|A_2|≤n−4. The second source burns all these by round n−2. Thus b_k≤n−2.

**Forbidden triangle of distances 5,5,4.** Suppose three distinct revealed vertices U,V,W satisfy d(U,V)=d(U,W)=5, d(V,W)≥4. Choose them in rounds 1,2,3 respectively; the latter two remain eligible from the initial reveal, since their distances exceed elapsed propagation times. After translating U to empty, A_2,A_3 both have size 5 and intersection I of size≤3. Formula (1) shows that the only possible unburned vertices at propagation in round n−2 have complements of size two contained in I: a size-5 source at round 2 (excess 3) precludes empty and singleton complements and requires both coordinates of a pair; the size-5 source at round 3 (excess 2) also requires both. If |I|≤2, at most one vertex remains and can be chosen in the final move.

If |I|=3, the possible survivors are all three pairs within I, each at Hamming distance one from I in complement notation. At propagation in round n−3, the first two sources alone leave at most 10n−25 unburned vertices. Indeed their complements have size d≤3, and safety from A_2 is 2|D∩A_2|>d. For d=0 none, d=1 there are 5, d=2 there are 10, and d=3 there are 10(n−5)+10. This total is smaller than k. Hence every unburned vertex is eligible after the reveal of round n−3 (either previously revealed or newly revealed in the incomplete batch). If [n] minus I remains unburned, choose it then, so its radius-one ball burns all possible survivors before round n−2. If it is already burned by that propagation, all its neighbors burn by the next propagation anyway. Either way Arsonist wins by round n−2. Thus a Saboteur strategy for n−1 rounds with k>10n must have initial diameter≤5 and forbid this triangle.

## 6. Elementary extremal lemma closes the leading constant

We prove without using Kleitman stability results that, for n≥120, any family F⊂2^[n] of diameter≤5, forbidding triples of distances 5,5,≥4, has size at most 1+n+binom(n,2).

Suppose otherwise. Its larger parity class H has size at least |F|/2>28n+1 (the displayed threshold ensures this at n≥120). Translate by one member of H, so H contains empty and consists only of sets of even size. Because same-parity distances are even and at most five, H has diameter≤4 and every member has size 0,2,4.

We claim that any such H of size>28n+1 is contained in a radius-two ball centered at an even set. If no 4-set occurs, use empty as center. Otherwise fix a 4-set U in H. Every 2-set in H intersects U (else distance six), so there are at most 4n such 2-sets. There are therefore more than 24n four-sets. Every 4-set intersects U in at least two coordinates, so some two-subset T of U is contained in more than 4n of these four-sets. If any 4-set V in H met T in at most one coordinate, each 4-set containing T would have to meet V in at least two. If |V∩T|=1, at least one of its two remaining coordinates would lie in V minus T, giving at most 3n possibilities; if |V∩T|=0 both remaining coordinates must lie in V, giving at most 6 possibilities. Both contradict >4n. Thus all 4-sets contain T. Likewise any 2-set E disjoint from T would require every 4-set containing T to meet E, giving at most 2n possibilities, a contradiction. So every 2-set meets T. The distance from T of every member of H is at most two, as claimed.

Translate the entire family F by this even center as well. Then H consists of empty and/or pairs, with more than 28n pairs. Every member S of the opposite parity class has odd size. Comparing to any pair in H and using diameter≤5 gives |S|≤7. If |S|≥5, at most 7(n−1) pairs meet S, so some pair in H is disjoint from S, giving distance≥7, impossible. If |S|=3, more than 25n pairs of H are disjoint from S. Among these there are two disjoint pairs, since at most 2(n−1) pairs meet any fixed pair. They are each at distance five from S and at distance four from each other, the forbidden triangle. Hence every opposite-parity member is a singleton. The entire family F is contained in the radius-two ball, whose size is exactly 1+n+binom(n,2), a contradiction.

Combining Sections 5 and 6 proves the upper bound. The diameter-six part alone would give a weaker O(n²) obstruction by Kleitman's classical diameter theorem; the forbidden-triangle argument and elementary large even-class structure are what recover the sharp factor 1/2.

## 7. Asymptotics and scope

For sufficiently large n choose r=3 ceil(log_2 n), independent of k. The largest binomial coefficient of row r is at least 2^r/(r+1)≥n³/(r+1)≥n². Thus it exceeds every k in the sufficient bound. Also n−10≥(r+10)² eventually. The lower endpoint is binom(n−10,2)−O((log n)^3)=n²/2−O(n), because (log n)^3=o(n). The upper endpoint is n²/2+n/2+1. This gives K(n)=n²/2+O(n), and in particular the threshold ratio tends to 1/2. The exact threshold may be smaller than the upper ball size; neither monotonicity of b_k nor equality at that endpoint is asserted.

This advances Issue #835's requested large-batch frontier by a matching leading-order lower and necessary upper bound. It is not a separate original conjecture count. The finite lemma is executable, exact, and independently checked within the certificate, but has not been Lean-formalized or reviewed by a distinct persistent agent yet. The earlier fixed-k theorem and original source scope remain as in the dossier.
