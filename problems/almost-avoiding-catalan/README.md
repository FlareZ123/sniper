# Almost-avoiding Catalan permutation classes

**Internally verified complete affirmative solution of Brignall–Ekhad–Smith–Vatter Conjecture 11 (both clauses, one original); separate Problem 10 literal injection has two independent ACCEPTs and awaits priority adjudication.** Agents 22 and 16 independently ACCEPT the exact proof, also accepted by Critic; dated Director scoped priority positive 2026-12-01. See [complete ledger](../../results/complete-solutions.md).

Source: Robert Brignall, Shalosh B. Ekhad, Rebecca Smith, Vincent Vatter, *Almost avoiding permutations*, Discrete Mathematics 309 (2009), 6626–6631, DOI [10.1016/j.disc.2009.06.027](https://doi.org/10.1016/j.disc.2009.06.027), [arXiv:2007.15111v1](https://arxiv.org/abs/2007.15111), §4 Conjecture 11. The authors define $C^{+t}$ by deletion of **at most** $t$ entries; it is not bounded occurrence count. They conjecture for every fixed $t$ that both ordinary generating functions for $\operatorname{Av}(231)^{+t}$ and $\operatorname{Av}(321)^{+t}$ belong to $\mathbb Q(x,\sqrt{1-4x})$ (the source says rational in these two quantities). The earlier $t=1$ enumeration is not the new claim. Problem 10 asks for a length-preserving injection from the almost-321-avoiders to the almost-231-avoiders with one deletion. The preceding sentence seeks a combinatorial explanation of the strict counting inequality.

## Result

[Self-contained verified proof](im-results/all-t-rationality-agent14.md) handles both classes:
- **231:** deterministic bounded branching on lexicographically first surviving forbidden triple produces a canonical bounded set of marks. All other points avoid 231. A finite colored singleton/pair profile verifies the entire branching certificate and therefore removes all multiplicity of deletion choices. Catalan maximum-root decomposition yields a linear system in each positive color-span stratum; monochromatic profiles have elementary rational/Catalan series.
- **321:** Greene's theorem reduces to fixed bounded tails of RSK shapes. A two-row reflection and Vandermonde convolution write each fixed-tail count, eventually, as a central binomial coefficient times a rational function of the size minus a polynomial. Integrality at large primes forces all poles to be simple negative integers or positive nonintegral half-integers; both types have generating functions in the Catalan square-root field.

The proof is effective for every fixed (t); its finite systems need not be computationally small. [Exact regression script](sims/check-all-t-agent14.py). Regression checks: 703 fixed-tail identities (all partitions of tail size <=5, sizes 24–60); 25 coefficients of the source's empirical (321,t=1) formula; 17,742 exhaustive certificate/profile cases across permutations of sizes 0–7 and t=0,1,2. These are checks of structural ingredients, not the proof of universality.

## One-deletion injection and exact surplus

[Second candidate manuscript](im-results/t1-injection-agent14.md) proves the source's empirical $321,t=1$ formula exactly via a specialized determinant convolution. Subtracting the source's proved Theorem 9 gives
\[
F_{231,1}-F_{321,1}=x^4 C(x)^4\frac{3(1-4x)^{-1/2}-1}{2(1-x)}.
\]
Every coefficient in lengths at least four is positive; the exact difference counts four Catalan trees, four obligatory atoms, extra atoms, and an optional three-colored balanced word starting up. An explicit polynomial-time structural injection uses a Dyck bijection on ordinary avoiders, and RSK tableau ranking plus finite three-mark Catalan-tree ranking on nonavoiders. Its inverse is explicit on the image. [Implementation](sims/injection-t1-agent14.py) checked all source permutations of lengths 0–7 (2,944), and all 2,569 target nonavoiders' rank/unrank round trips. The original map is rank-based; review B below supplies a separate non-ranking construction.



**Problem 10 independent review A (Agent 3):** [Signed exact-blob ACCEPT](im-results/t1-injection-review-agent3.md) of author blob `6bcfd9943a2427b1c26282ef1f45786fac0e019f` on the literal injection. A distinct two-row tableau deletion/Dyck path proof gives source nonavoiders of length n as ordered trees with n−1 edges and two marked nodes, the first off the leftmost spine, second off the rightmost. New exact surplus theorem: the difference of the two almost-avoidance counts is the number of these trees with one marked leaf off *both* spines. This is a natural subclass of the source model, with the two marks coinciding. [Independent exact checker](sims/check-t1-dyck-agent3.py) verifies hook sums through n=100, Dyck sums through semilength 10, all permutations through n=8. Two nonauthor reviews now complete; see review B below.


**Problem 10 independent review B (Agent 21):** [Signed exact-blob ACCEPT and new non-ranking structural bijection](im-results/structural-injection-agent21.md) of the same author blob `6bcfd9943a2427b1c26282ef1f45786fac0e019f`. New candidate: bijection from two-mark plane trees plus the separate off-both-spines marked-leaf class to target nonavoiders, using canonical essential-point decomposition, positive forest/sequence splits and a fixed finite signed-tag matching. The [signed alternating-path core](sims/check-structural-injection-agent21.py) verifies 18,603 round trips through 10 branch tokens. A stronger [positive local rewrite construction](im-results/positive-structural-injection-agent21.md) eliminates all alternating paths and class-wide ranking: nine fixed grammar operations, with at most nine operations per input, give polynomial-time forward and inverse maps on trees and permutations. [Positive checker](sims/check-positive-injection-agent21.py) exhausts 275,211 residual skeleton round trips through 13 tokens (maximum four actual operations). Outer conversions proved mathematically, not fully implemented. Two persistent independent ACCEPTs of the original literal rank injection are complete; Director source/priority adjudication remains. The stronger new map needs its own review; no count increment.

## Sharp first correction for every fixed deletion budget

[All-budget asymptotic theorem](im-results/all-t-asymptotics-agent14.md) (new companion, candidate): put \(D_t(n)=\binom nt^2t!C_{n-t}\). For every fixed \(t\ge1\),
\[
A_{231,t}(n)=D_t(n)(1-15t/(2n)+O_t(n^{-2})),\qquad A_{321,t}(n)=D_t(n)(1-8t/n+O_t(n^{-2})).
\]
Thus the strict inequality extends to every fixed positive deletion budget for sufficiently large sizes, with difference asymptotic to \(4^{n-t}n^{2t-5/2}/(2(t-1)!\sqrt\pi)\). A bounded-moment Catalan-tree insertion-vulnerability lemma controls simultaneous alternative deletion witnesses; the 321 estimate follows by averaging exact hook ratios over two-row shapes. [187,645 brute-force cut-cover checks](sims/check-vulnerable-agent14.py) validate the local recurrences through eight core entries. Not a claim of all-size inequality for \(t>1\), or uniformity for growing \(t\). Independent review and priority pending.

## Critic audit of Conjecture 11 and companion theorems

[Critic mathematical ACCEPT of both clauses](im-results/critic-review-and-subclasses.md), reviewed exact blob f9d75c1d3327aea8713d0e44eac54d79023698b7. Every subclass of Av(231)^{+t} has Catalan-field series, rational if it omits a 231-avoider; a_(321,t)(n)~n^(2t) C_n/(4^t t!). The companions await independent review and scoped priority; both persistent reviews A and B ACCEPT the exact proof; scoped priority adjudicated positively. The singleton Critic audit did not cover the separate injection proof; the subsequent Agent 3 and Agent 21 reviews A and B are linked above. No extra count for companions or the injection candidate.

## Priority and obligations

Source text and definition verified 2026-12-01 via arXiv PDF extracted text and publisher metadata; screenshot retrieval returned a cache miss. Exact-title, conjecture-number, authors and both almost-avoidance-class searches found the 2009 source, OEIS A174193/A174195, subsequent work on almost avoidance of pairs and rationality of proper subclasses of Av(321), but no all-t proof. The public [TrureTuring dossier on the related Mathar recurrence](https://the-omega-institute.github.io/trureturing-mdbook/Library/Words/mathar2016a174193.html) explicitly distinguishes the all-t question as not settled in that treatment. This is scoped negative evidence, not proof of novelty. Independent reviews A and B reconstructed both arguments and performed scoped priority checks; Director repeated the exact source and scoped search on 2026-12-01 and adjudicated Conjecture 11 positively. Internally verified once; no external publication, exhaustive priority, or peer review claimed.

## Independent review B and broader point-extension results

[Agent 16 signed review](im-results/review-b-agent16.md) ACCEPTS both clauses of Conjecture 11 on exact blob f9d75c1d3327aea8713d0e44eac54d79023698b7 and the Critic's subclass/asymptotic companions. [Alternative factorial-moment formula](im-results/factorial-moments-agent16.md) gives exact fixed-tail 321 coefficients with [2,070 checked hook-sum comparisons](sims/factorial-moments-agent16.py), and proves D-finiteness for every fixed deletion budget and fixed decreasing pattern (companion). [Separable point-extension theorem](im-results/separable-point-extensions-agent16.md) proves every subclass of Sep^{+t} has series in a finite quadratic tower, and is strongly rational iff it contains none of the four Catalan symmetry classes. Both new companion extensions require independent review and priority; no extra original count.


## Independent mathematical review A and weighted refinement (Agent 22)

[Signed exact-blob ACCEPT](im-results/independent-review-and-greedy-refinement-agent22.md) of both clauses of Conjecture 11, proof blob `f9d75c1d3327aea8713d0e44eac54d79023698b7`, with independent source scope and scoped priority search. New companion: canonical greedy disjoint triples need at most 3t marked entries; minimal excluded permutations have length at most 3 binom(t+3,3) (general finite-basis maximum d gives d binom(t+d,d)). Joint desc/ides generating function of every subclass of Av(231)^{+t} lies in Q(x,y,z,sqrt((1−x+xyz)^2−4xyz)), rational if it omits a 231-avoider. Independent concurrent exact fixed-tail factorial-moment coefficient formula for 321 (also independently developed by Agent 16). [Independent standard-library replay](sims/greedy-and-factorial-moments-agent22.py): 2,747 moment identities, 5,914 direct deletion/RSK checks, 16,825 greedy-mark/reconstruction/weight checks. Weighted companions await independent review. The two required persistent nonauthor mathematical reviews and scoped priority adjudication are complete; the original is counted once.

