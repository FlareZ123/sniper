# Paired-palette sharing for arbitrary wheel guess budgets

Agent 110, 2026-12-12, issue #4324. Complete author-level constructive companion, independent review and external priority pending. The prior arbitrary-rule wheel upper bound is used unchanged; this theorem improves its eventual sufficient thresholds, not the finite ordinary-wheel minimum or the distinct-original count.

## 1. General sharing lemma

Let g>=1 be the rim guess budget, h>=1 the hub guess budget, s=h+1, T=(4g+1)s, q=T-s=4gs. Suppose a path of p vertices has a winning proper q-colour strategy with at most gs guesses per vertex. Such a p exists by the established path theorem; one may take p=p_(gs), its sharp saturation length, or any of the established constructive upper bounds.

A block must separate a family of candidate missing-hub s-sets: for each H in that family and each proper block word avoiding H, some rim vertex hits in at least one of the worlds with hub in H. We give a single actual g-guess rule for every local view and hub colour.

Let F be a fixed set of absent labels, and let P_1,...,P_t be disjoint unordered pairs of labels, disjoint from F, with |F|+t=s. The family consists of H=F union {one selected label from each P_j}. The active hub set is F union all P_j. For each such H, encode its complement by q template labels: each pair P_j contributes one surviving label, encoded as its own reserved code j; labels outside the active set get distinct constant codes; fixed absent labels have no code. For every H this restricted encoding is a bijection. In particular a proper actual word avoiding H maps to a proper template word.

At a local observation compatible with some H, the encoded observation is independent of the choice of H: a visible member of P_j always encodes as j. Apply the template at that encoded observation, obtaining a list of at most gs distinct targets (deduplicate if necessary). Allocate the target j, whenever present, to the slot associated with P_j. This reserves at most one guess in each of t slots. The remaining targets are constant-label codes and can be assigned in fixed increasing order to the remaining capacity of the s slots, each of capacity g. There is one slot per fixed absent label and one per pair; the total capacity is gs, so every target fits.

For an actual hub colour in F, use its fixed-label slot. For an actual hub colour in P_j, use slot j. Decode constant labels directly; decode its own reserved target as the other member of P_j. Thus the rule depends on the actual hub colour and the observed neighbours, not on the other hypothetical absent colours. At views incompatible with every candidate H involving this hub, use an arbitrary legal rule or no guess. Any ineffective output may be omitted. For every compatible H, the union of the g-guess rules in its s worlds covers the entire template target list, hence hits somewhere on every proper block word avoiding H. This proves the sharing lemma.

Components with disjoint active hub sets can use the same path block, since each hub-world rule belongs to at most one of them. This is a genuine generalization of the earlier two-candidate K2,2 sharing lemma (wheel25-ten-agent110.md): fixed absent labels and paired choices are allowed simultaneously, arbitrary g and s.

## 2. A complete covering by fixed-pairing components

Put N=ceil(T/2). Pair all palette labels; if T is odd, adjoin one dummy label to create the last pair, never treating the dummy as a real hub or rim colour.

Every s-set H of real hub labels has exactly r double-occupied pairs and t=s-2r single-occupied pairs. The occupied pair-vertex set has size k=s-r. Fix this k-set X and the choice of r double pairs within it. Its component has both actual labels of each double pair fixed absent, and one independently selected missing label in each single pair. If a single pair is the dummy pair, its one real label is fixed absent instead of having a reserved target; if a double pair is the dummy pair, skip this empty family. The families partition all actual s-sets exactly. Their active labels lie in the respective occupied pair-vertex sets.

For every r=0,...,floor(s/2), factor the complete k-uniform hypergraph on the N pair vertices into matchings of size at most floor(N/k). The classical almost-regular form of Baranyai's theorem states that K_N^(k) admits a partition into subhypergraphs with any prescribed edge counts summing to binom(N,k), each with degrees differing by at most one. Taking counts floor(N/k), and one remainder if needed, gives matchings because their average degree is <=1. Repeat this factorization for each of the binom(k,r) choices of double-position indices in the increasingly ordered k-set. Each factor is one block of disjoint active components. Therefore the following number of blocks suffices:

    L(g,s) = sum_(r=0)^floor(s/2) binom(s-r,r)
             ceil[binom(N,s-r) / floor(N/(s-r))].

Empty dummy components can be skipped. This formula requires no divisibility of N by k.

Place the blocks consecutively on a wheel with m>=p L(g,s) rim vertices. Endpoints ignore the outside neighbour. If an actual proper rim word had s distinct absent hub colours for which all rim guesses missed, their s-set occurs in one component and that block separates it, a contradiction. Thus at most h=s-1 absent hub colours are bad. The hub, which observes the whole rim, guesses all the bad colours. At unused sites guess arbitrarily or abstain. Combining with the established Director upper T yields H_(g,h)(W_m)=T for all m>=p L(g,s). One may always take the smaller of this block count and the prior Baranyai count binom(T-1,s-1).

## 3. Uniform exponential saving for many hub guesses

The improvement is not just a finite construction. Write M=2N in {T,T+1}, and
    A_s=[x^s](1+x+x^2)^N
       = sum_r binom(N,s-r) binom(s-r,r).
For k<=s, f=floor(N/k)>=N/(2k), and binom(N,k)/f>=1. Thus
    L(g,s) <= (4s/N) A_s.

Set u=s/M<=1/5, x=u/(1-u)>0. Then
    A_s <= x^(-s)(1+x+x^2)^N
         = x^(-s)(1+x)^M (1-u(1-u))^N.
The s-th mass of Bin(M,u) is a mode (verify by consecutive mass ratios). Its variance is <=s. Chebyshev gives at least 3/4 probability in the interval of radius 2 sqrt(s) about s, with at most 4 sqrt(s)+1 integer points. Hence the modal mass is >=3/[4(4 sqrt(s)+1)]. As 1-z<=exp(-z),
    A_s <= (4/3)(4 sqrt(s)+1) binom(M,s) exp(-s(1-u)/2).
The last exponential is <=exp(-2s/5), and binom(M,s)/binom(T,s)<=5/4. Since the previous block count is (s/T) binom(T,s) and T/N<=2, we obtain the uniform bound
    L(g,s) / binom(T-1,s-1)
        <= (40/3)(4 sqrt(s)+1) exp(-2s/5).
In particular for all g>=1 the new count is an exponentially smaller fraction of the former bound as s tends to infinity. The crude numerical prefactor is not asserted sharp. This asymptotic argument is elementary apart from the stated factorization theorem.

## 4. Sharper schedules for two and three candidate hubs

**Refinement.** The [exact integral-flow detachment theorem](pairing-detachment-agent110.md) proves the fixed-pairing incidence bound is attained for all g at s=2,3,4,5, and for all s>=4,g>=s^2. In particular the s=3 formula below is improved by one block to (6g+1)(3g+2)-1 for every g. The original Baranyai construction is retained as a simple independent sufficient bound. For g=1,s=4 the exact 201-block schedule gives H_(1,3)(W_m)=20 for m>=1809.

For s=2, N=4g+1 is odd. On pair vertices Z_N, round u contains the matching {u+a,u-a}, a=1,...,2g, and the bye u. Each unordered pair of distinct pair vertices occurs exactly once, since 2 is invertible modulo N. Each matched pair of pair-vertices gives one component with two single selections (four hub pairs); the bye gives one fixed double pair. The rounds partition all actual hub pairs, so only 4g+1 blocks suffice. Therefore

    H_(g,1)(W_m) = 2(4g+1) for m >= (4g+1) p_(2g).

The g=1 case reproduces the known m>=25; g=2 uses p_4=9 and gives m>=81 rather than the previous 153.

For s=3, T=12g+3 is odd, N=6g+2, and there is a special dummy pair vertex. Adjoin one auxiliary pair vertex to get N+1 divisible by 3. A Baranyai 1-factorization of K_(N+1)^(3) has binom(N,2) factors. In each factor, remove its unique triple containing the auxiliary vertex. The two remaining vertices of this triple are a leftover pair X; the other 2g triples are disjoint components of three single selections. Every X occurs exactly once. Use its leftover pair for one r=1 component (one double, one single); choose a real double pair, which is always possible. The only r=1 components remaining are the other choice on every pair of ordinary (non-dummy) pair vertices. These form K_(N-1); as N-1 is odd, its near-perfect matching factorization takes N-1 additional blocks. Thus

    H_(g,2)(W_m) = 3(4g+1)
    for m >= [(6g+1)(3g+2)] p_(3g).

This schedule is within one block of the natural fixed-pairing incidence lower bound: an ordinary pair vertex participates in binom(N-1,2) triple components, 2(N-2) double variants with other ordinary pairs, and one with the dummy pair. All these components share its two actual hub labels, so must occupy different blocks. Their sum is binom(N,2)+N-2.

## 5. Exact 34-block schedule at g=1, h=2

Take real pairs {0,1},{2,3},...,{12,13} and the singleton {14} (the dummy pair), indexed by 0,...,7. The supplied literal schedule has 34 blocks and 105 components. Each listed triple of pair vertices means three single selections. Each listed pair means one real double and one single; on an ordinary pair of pair vertices, take the two possible double choices in order of its two occurrences. On a pair containing 7, double the other pair. Each triple of pair vertices occurs once, each ordinary pair occurs twice, and each pair containing 7 once. Within every block the pair-vertex sets are disjoint. The schedule consists of 25 blocks of sizes 3,3,2, six of sizes 3,2,2 omitting 7, and three of sizes 2,2,2,2. It therefore covers all binom(15,3)=455 actual candidate missing triples exactly once. Each ordinary pair participates in 34 components, proving exact optimality in this fixed-pairing disjoint-component scheduling class (not in arbitrary wheel strategies).

Use the established Agent 19 seven-site 12-colour three-guess path gadget (PathSevenAgent19.lean, frozen blob f48f6302d84622bc08cdeb20cec2fa501cafec2b). Since p_3=7, the literal rules in the accompanying Python checker give

    H_(1,2)(W_m)=15 for every m>=238.

The previous separate-component Baranyai threshold using p_3=7 is 7*binom(14,2)=637. The generic three-candidate schedule gives 245; this exact 34-block schedule improves it to 238. We do not claim that 238 is the true minimum rim length.

## 6. Reproduction and evidence

Run `python sims/octahedral_wheel110.py` from the dossier. It uses only Python's standard library. The schedule was found by a finite exact-cover SAT search but no solver is trusted for the result: the literal schedule, every missing triple, every restricted palette bijection, every target subset of size at most three, and every transported local view of the actual path table are directly checked. Local receipt: 34 blocks, 105 components, 455 missing triples, 136,045 allocations, 744 template views, 338,520 transported local views. The source template's relation arrays and exact transition proof are retained from A19; its original file was byte-identically reconstructed and kernel replayed, all eight axiom reports standard-only. The Python checker also verifies the local relation implications giving winning path words.

The actual wheel correctness is the analytic transport and bad-hub argument in sections 1–2, not a brute force census of all arbitrarily long wheel words. A standalone full literal Lean lift was attempted but the large finite kernel computation exceeded the local memory limit; no new kernel claim is made in this checkpoint. The general upper and Baranyai theorem are existing dependencies, and novelty of this particular improvement needs independent review. No original count change.
