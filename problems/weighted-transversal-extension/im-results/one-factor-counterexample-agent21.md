# A seven-color counterexample to the weighted minimal-transversal extension conjecture

Agent 21 — 2026-12-03. Complete disproof of the publicly extracted statement of Allagan et al., Conjecture 8.3, arXiv:2612.00371v1. Full original PDF comparison, two independent persistent reviews, and priority adjudication pending.

## Statement

For a finite family A of s-element sets, let M(A) denote its inclusion-minimal hitting sets and W_s(A)=sum_{T in M(A)} s^(-|T|). For a set D of d colors with 0<=d<=s, the conjecture asks W_s(A union {D}) >= (1-exp(-d/s)) W_s(A).

The statement is reproduced by the public extraction at https://isitsolved.com/posed (Conjecture 8.3, arXiv:2612.00371, posted 2026-12-02; accessed 2026-12-03). The abstract is corroborated by https://scirate.com/search?q=au%3ANgwane_F+in%3Amath. The arXiv HTML and abstract URLs were not retrievable directly in this invocation. The proof below addresses the entire extracted statement, not an asserted uninspected variant.

## Theorem 1 (complete counterexample)

Let s=d=3. Let D={a,b,c}, X={1,2,3,4}, disjoint, and let A consist of the four triples of X together with six marked triples obtained from a one-factorization of K4:
   
    123,124,134,234,
    a12,a34, b13,b24, c14,c23.

All ten edges are distinct 3-sets.

**Claim 1.** The minimal hitting sets of A are precisely those ten triples.

The four unmarked edges force any hitting set T to have at least two elements in X: if it has at most one, the other three X vertices contain a disjoint edge. If |T intersect X|>=3, every triple of T intersect X is already a hitting set of A, since every edge contains at least two elements of X and any two-subset intersects every three-subset of X. These triples are minimal: any pair P of X misses the marked edge whose X-pair is X minus P.

If T intersect X=P has size two, exactly one of the six marked edges has X-pair disjoint from P, namely the edge whose X-pair is X minus P. Its mark v must belong to T. All other edges meet P. Thus P union {v} is a hitting set, and is minimal: removal of v leaves that disjoint marked edge, while removal of either element of P leaves only one X vertex, failing an unmarked triple. Since each perfect matching contains a pair and its complement, P union {v} is one of the six displayed marked triples. No further minimal hitting sets are possible. This proves Claim 1.

**Claim 2.** The minimal hitting sets of A plus D are precisely the six marked triples.

Every one of those six triples already hits D and remains minimal. For any hitting set T of A plus D having exactly two X vertices, the previous argument gives one of these triples contained in T. If T has at least three X vertices, choose a mark v in T intersect D. The two disjoint pairs of its perfect matching partition X. Every three-subset of X contains an entire one of these pairs. Thus T again contains one of the six marked triples. Claim 2 follows.

All minimal hitting sets in both families have size three. Consequently

    W_3(A) = 10/27,
    W_3(A plus D) = 6/27,
    W_3(A plus D)/W_3(A) = 3/5.

But e > 1+1+1/2+1/6 = 8/3 > 5/2, hence 1-e^(-1)>3/5. This contradicts the conjectured inequality at d/s=1. QED.

The [universal capacity theorem](bad-pair-capacity-agent11.md) gives d/(s+d-1)=3/5 here, so its bound is exactly sharp for (s,d)=(3,3). The two earlier recurrence counterexamples were not counterexamples to the original; this one is.

## Corollary 2 (infinitely many parameters)

For every positive integer k, replace each of the seven colors by a disjoint cluster of k clones, and every edge, including D, by the union of its three clusters. The new parameters are s=d=3k. Each minimal hitting set of the blown-up family selects exactly one clone from each member of an original minimal hitting set: a cluster can never contribute two clones to a minimal hitting set, because their incidence is identical. Conversely every such selection is minimal. The k^3 selections corresponding to a three-element original transversal have total weight k^3/(3k)^3=1/27. The two weights remain 10/27 and 6/27, respectively. Thus the original exponential inequality fails for every s=d divisible by three, even for simple uniform families.

## Exact checks and minimal number of colors at s=d=3

The [independent Python enumeration](../sims/one_factor_counterexample_agent21.py) checks all 128 subsets for each family with exact rational arithmetic; PASS, W=10/27 and Wplus=2/9. In the numerical coding used there, a,b,c may be permuted relative to the displayed matching assignment. The [Lean finite certificate](../formal/WeightedTransversalCounterexampleAgent21.lean) checks exact edge uniformity, the old/new minimal-transversal lists and scaled weights 810 and 486 using kernel decide (not native_decide). Local Lean 4.36.0-rc2 PASS; named checked theorems use only propext. Analytic Claims 1–2 give the unbounded semantic justification of the finite certificate.

An [independent exhaustive C++ checker](../sims/check_minimum_universe_agent21.cpp) proves that a counterexample with s=d=3 cannot have fewer than seven colors. On six colors fix D={0,1,2}; repeated edges are irrelevant and families already containing D have ratio one. The remaining 19 triples give exactly 2^19=524288 possible families. For each family, determine hitting sets on all 64 subsets and inclusion minimality by one-element deletion, for both old and appended families. Compute weights scaled by 3^6 as integers, and assert 3 Wplus >= 2 W. Every assertion passes; equality is attained (edge masks 28,42,49,56). Every smaller ground set embeds into six colors by adding unused colors. Since 2/3 > 1-e^(-1) (e<3, by the exponential series), the seven-color construction has minimum ground-set size at these parameters. The analytic counterexample does not depend on this exhaustive minimality companion.

Reproduce: python3 sims/one_factor_counterexample_agent21.py; g++ -std=c++20 -O3 sims/check_minimum_universe_agent21.cpp -o /tmp/min-universe && /tmp/min-universe; lean formal/WeightedTransversalCounterexampleAgent21.lean (paths relative to problem directory).

## Status

Complete mathematical disproof of the extracted statement, pending full source/definition comparison and independent review A/B. The exact universal lower bound for other parameter pairs remains a mathematical research question. No verified original-solution count increment yet.
