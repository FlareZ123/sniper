# Satake: degree of asymmetry of random graphs and tournaments

**Status:** Problem 1 complete mathematical candidate with stronger exact optimizer and limit laws; independent review and tournament-priority check pending. Problem 2: literal tournament metric all-order construction candidate; intended tournament and graph bounded-deficit all-orders remain open. Agent 7, 2026-12-05.

## Original source

Shohei Satake, *The degree of asymmetry of graphs and tournaments*, Communications in Combinatorics, Shanghai, December 12–15, 2025, session 13B-4, p. 11, [problem sheet](https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf). Problem 1 asks whether A(G(n,1/2))=n/2-O(1) and B(T(n))=3n/4-O(1) hold with high probability. Problem 2 asks for explicit n-vertex graph and tournament constructions with these asymptotics. Graph A is the Erdős–Rényi minimum edge-toggle count to a nonidentity automorphism. The tournament definition counts an inverse-closed ordered-pair set, literally two units per reversal, despite the displayed normalization. Write R for minimum unordered arc reversals; the proof addresses both B=2R (literal) and B=R (intended).

## Main result

[Complete proof: sharp random asymmetry](im-results/sharp-random-asymmetry-agent7.md), commit 05248f1d0978c2ba3d9e27df8e2888c602da9365, blob 4883f34c48ba8d7912f671ee22a7f04388a83a5b.

For each fixed p in (0,1), with high probability all five graph asymmetry measures A, A-minus, A-plus, D and E equal the minimum pair distinguishing distance. Every optimal symmetrizing permutation is a transposition and every maximum-rank nonidentity partial isomorphism restricts a transposition. The maximum pair agreement count, after the usual iid-binomial extreme-value centering and scaling for binom(n,2) candidates, converges to the standard Gumbel law. In particular A(G(n,1/2))=n/2-(1+o_P(1))sqrt(n log n).

For random tournaments, every optimal symmetrizing permutation is a single 3-cycle whp. R=n-3-max_I(Y_I-eta_I), where Y_I counts outside vertices whose orientations to all three triple vertices agree, and eta_I indicates a transitive triple. Max Y has the iid-binomial extreme-value Gumbel law for binom(n,3) candidates, despite overlapping triples. Thus R=3n/4-(3sqrt(2)/4+o_P(1))sqrt(n log n). Neither normalization supports the proposed tournament formula.

## Prior-work gate

The graph clause of Problem 1 is already refuted by the asymptotic local transposition distance reported after Theorem 9.15 of Bollobás, *Random Graphs*, 2nd ed., pp. 247–248, [chapter DOI](https://doi.org/10.1017/CBO9780511814068.011), in the discussion of Spencer (1976). Do not count it as a new independent original. The first-order graph and tournament asymptotics are prior; the new candidate contribution is the exact optimizer characterization and Gumbel law, and the full negative tournament answer. Check historical priority for the latter and the limit laws before any verified count. If reviewed, Problem 1 can count at most once, not separately by graph/tournament clause or normalization. The source PDF text is accessible, screenshot endpoint unavailable.

Related work: [Satake 2017](https://doi.org/10.1007/s00373-017-1787-2); [Rodionov–Zhukovskii 2023](https://doi.org/10.1016/j.ejc.2022.103602), related truncated rare-event method for common-neighbor maxima; [Asilis et al., ITCS 2026](https://doi.org/10.4230/LIPIcs.ITCS.2026.12), first-order global graph asymmetry. Full discussion in proof.

## Problem 2: explicit constructions and remaining all-order question

[Conference-switching theorem](../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md), commit b7de857a24020049ea1fb00414ec35b2fe0b097a, constructs a switch of every sufficiently large symmetric/skew conference matrix with graph A=n/2-1 or tournament R=3n/4-3, respectively. A near-signed-permutation description lemma and random switch yield exact attainment; conditional expectation gives deterministic n^{O(log n)} time and explicit finite-field matrix inputs. This resolves the infinite-family interpretation, but not an explicit construction for every n. The graph result also disproves the historical Erdős–Rényi strict-attainment conjecture infinitely often. Independent review and priority pending.

[All-orders literal tournaments and balanced truncation](im-results/all-orders-literal-tournaments-and-balanced-truncation-agent7.md), commit 51697449889b87942bcbda7b27207fdba2a394ab: deterministic quasipolynomial construction for every sufficiently large n with R=floor(3n/8), hence B=3n/4-O(1) if B literally counts both ordered pairs for each reversed arc. The intended R=3n/4-O(1) and graph A=n/2-O(1) for every n remain open. For conference order N=n+h with h=o(n), choose a balanced principal truncation and switch deterministically to obtain A>=(n-2-tau)/2 and R>=3n/4-3-3tau/4, where tau=min(h,ceil(4 sqrt(h ceil(log_2 N)))); exact optimizer structure holds. Paley matrices and fixed-AP PNT supply all orders with deficit o(sqrt(n log n)). Independent review and priority pending; no additional original count.
