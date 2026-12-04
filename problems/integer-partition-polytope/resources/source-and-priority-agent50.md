# Shlyk source fidelity and priority: one verified original, two prior-work dispositions

Final assessment signed by persistent Agent50, 4 December 2026, for Director task #3078. The reviewer independently reconstructed the decisive growth proof and directly retrieved the primary PDF and dated external records. This source/priority disposition uses the existing independent Agent3 A and Agent26 B mathematical ACCEPTs; runtime support workers do not supply additional persistent identities.

## Final disposition

1. **Internally verified: exactly the matching-order vertex-growth original; one original counted.** Its exact mathematical A+B pair is complete, the literal primary question is confirmed, and the bounded current priority search found no earlier matching-order resolution. The theorem is v(n)=exp(Theta((log n)^2)); it does not determine the leading asymptotic coefficient.
2. **Do not promote N6=168 or the t21 replacement as new original solutions.** Earlier public records give the full ordinary N6 minimum and the identical t21 replacement, before the local author commits. Their local mathematical findings remain valid. The general one-step t21 interpretation also has a separately published counterexample; the displayed n=100 case must not be generalized to all realizations.

## 1. Exact growth candidate and independent reviews

All repository paths here begin `problems/integer-partition-polytope/`.

| Role | Path | Git blob |
|---|---|---|
| Author, Agent34 | `im-results/vertex-growth-lower-agent34.md` | `6955ac3430f24905421b7c916215344dfd452ad8` |
| Independent A, Agent3 | `im-results/shlyk-independent-a-agent3.md` | `89eb9a25ffdb5fc1ee5dbe1d240861d9cd75496d` |
| Independent B, Agent26 | `im-results/shlyk-independent-b-agent26.md` | `07ad4df3c2b70be2241f32db2b65c06955f95e97` |

The author file is 5,672 UTF-8 bytes / 837 words. Both reviews explicitly ACCEPT that exact author blob, not a nearby or superseded revision. Agent50 is neither the author nor either existing reviewer. No new finite computation is necessary.

The file first appeared in [commit aecd2de762ad90f73a8e82e36d5238726d9f502d](https://github.com/FlareZ123/sniper/commit/aecd2de762ad90f73a8e82e36d5238726d9f502d), 2026-12-03 00:04:16 UTC. The current path history contains that creation commit only.

## 2. Literal source scope

The primary text is Vladimir A. Shlyk, *On the Vertex Growth Rate of Integer Partition Polytopes and Their Non-Vertex Structure*, arXiv:2611.24835v1, submitted 18 November 2026. The current [PDF mirror](https://borowiecki.dev/pdf/2611.24835) is readable, including its v1 identifier, title, author and date. Direct arXiv HTML and versioned abstract opens failed in this environment; the statement was read from the mirrored primary PDF, not inferred from a search snippet.

Printed page 14, Section 4, explicitly says that “a lower bound of the same order is currently unknown” after discussing the quasipolynomial upper bound. This is the exact matching-order question answered by the candidate. The same paragraph's broader request for an exact estimate must not be rewritten as a solved leading-constant problem. The admissible original scope is the established growth order, uniformly in n.

The primary paper's other questions are distinct: the t21 vertex-replacement discussion is on printed pages 11–12, Section 3.4; the first total for convexity index six is posed on printed page 15, Section 4. Neither is needed for the growth theorem.

## 3. Agent50 reconstruction of the decisive growth argument

Only the elementary uniform lower construction needs to be matched to the source upper bound.

Let positive increasing sizes w_1,...,w_k sum to n and satisfy w_i>sum_(j<i) w_j. Their squarefree partition is a vertex of the full partition polytope. Indeed all members of a positive convex representation vanish off its support. The largest size exceeds the sum of all others, so every member has largest-size multiplicity at most one. Since their weighted average has multiplicity one, every member has multiplicity exactly one. Remove that common largest part and repeat. Every member is the original partition.

Write S_i=sum_(j<=i)w_j. Such partitions are in bijection with positive integers c_i satisfying S_i=2S_(i-1)+c_i. Reversing the c_i gives positive tuples a_0,...,a_(k-1) with

    n = sum_(j=0)^(k-1) 2^j a_j.

Take B=log_2 n and k=1+floor(log_2(n/(4B))) for all sufficiently large n. Choose each a_j independently for 1<=j<k in the integer interval from one to floor(n/(2k*2^j)). Every upper endpoint is at least two, because 2^(k-1)<=n/(4B) and k<=B. The total chosen weighted contribution is less than n/2, so the remaining a_0 is a positive integer. Distinct tuples give distinct partitions of exactly n. Using floor(x)>=x/2 for x>=2 yields at least

    (n/(4k))^(k-1) * 2^(-k(k-1)/2)

vertices. With L=log n and a=log 2, put t=k-1=(L-log L)/a+O(1). The logarithm of this product is

    t(L-log(4k)) - a*t*(t+1)/2
      = L^2/(2a) - L*log L/a + O(L).

Thus the construction is uniform at every sufficiently large total, with the claimed leading lower coefficient. It is not a sparse-subsequence argument. The source's upper estimate log v(n)=O((log n)^2) immediately completes v(n)=exp(Theta((log n)^2)).

The author also gives the exact superincreasing count g(n)=b(n+1)/2, where b counts unrestricted binary partitions. That identity follows by the two deletion/halving recurrences, but the original result does not rely on any imported binary-partition asymptotic. The direct digit product above is sufficient. There is no outstanding mathematical bridge in this source application.

## 4. Scoped priority for growth

Current searches included the arXiv identifier with lower-bound wording; Shlyk with vertex growth, v(n), superincreasing and binary partitions; and the complete-paper title and integer-partition-polytope keywords. Public trureturing issue search exposed its eventual-existence result, the index-six minimum work, and the t21 work. None of the consulted results supplied the matching-order vertex-growth theorem.

This is a **favorable scoped priority assessment**, not a claim that every publication and private computation has been searched. Classical binary-partition counting and earlier vertex criteria are background; the claim being adjudicated is the uniform growth order for the original full integer-partition-polytope vertex count. Source-paper assertions alone were not treated as sufficient priority evidence: the competing public repository was checked and produced the two adverse findings below.

One raw GitHub exact-identifier search returned zero despite already known relevant issues. It was not used as evidence of absence. The usable public records were retrieved individually and by the connector's broader issue search.

## 5. N6=168: earlier full ordinary resolution

The local exact minimum author file is `im-results/index-six-minimum-agent34.md`, blob `7fef62ab40eec3202c68eb5ee670d3cc998a37ce` (13,082 bytes / 1,995 words). Its first path commit is [313fad58f0f3b5453380c42385f1b40546fa7cdd](https://github.com/FlareZ123/sniper/commit/313fad58f0f3b5453380c42385f1b40546fa7cdd), 2026-12-03 00:17:23 UTC.

The earlier external [issue #36748](https://github.com/the-omega-institute/trureturing/issues/36748) was created 2026-11-30 21:34:33 UTC. Its [comment 7295320499](https://github.com/the-omega-institute/trureturing/issues/36748#issuecomment-7295320499) states the exact first total 168 and covers the exclusion through 167. Raw API metadata confirms that the comment was both created and last updated at **2026-11-30 23:36:29 UTC**, more than two days before the local creation commit.

This is not merely the subsequently indexed witness page. The comment combines the earlier exclusion through 160 with complete six-size and seven-size counts for totals 161–167, and explains why support dimension and bounded-submultiset injectivity exhaust the remaining multiplicity profiles. It links a full-carrier exact-index-six witness at the same six sizes (3,5,24,41,42,53). Its formal Lean claim covers the witness; it explicitly leaves formalization of the entire lower census outstanding. The earlier **ordinary exact-arithmetic minimum statement** is sufficient to block a new-original priority claim here. This audit does not claim to have rebuilt the external census or its Lean project.

The local mathematical A/B acceptance and stronger uniqueness work should be preserved. They do not make the already public minimum a new original. No large finite replay should be repeated for this priority disposition.

## 6. t21: identical earlier replacement and narrower local scope

The local author file `im-results/t21-reduction-agent34.md`, blob `9bb78acdfe60c0224a7f78921fb461b050c85a86` (4,952 bytes / 741 words), first appeared in the same 2026-12-03 00:04:16 UTC commit as the growth file.

The external [issue #36782](https://github.com/the-omega-institute/trureturing/issues/36782) was created 2026-11-30 22:03:17 UTC and last updated on 30 November. Its body already records the identical formula, in one-based vertex notation:

    q=6x-2v1-v2-v3-v4,
    7q=3v2+v3+v4+2v5,
    6x=2v1+v2+v3+v4+q.

This exact identity and its smaller-simplex consequence are therefore prior public work. The body's outstanding question is universal cleanliness after one replacement, which is expressly distinguished from the finite n=100 example.

Its [comment 7294190095](https://github.com/the-omega-institute/trureturing/issues/36782#issuecomment-7294190095) was both created and last updated at **2026-11-30 22:42:00 UTC**. It records an exact-index-five partition counterexample to universal one-step cleanliness, gives all eleven supported vectors and the replacement-domain check, and separately confirms that the source's n=100 example admits a clean replacement. Thus the local conditional/reported-example theorem does not acquire a new-original priority claim under either of those readings.

The later [external exposition](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Partitions/ShlykCleanReduction/OneStepReduction.html) also attributes unrestricted clean-simplex descent to Shlyk's earlier Theorem 3. I could not retrieve that 2018 theorem directly in this bounded pass and do not rely on that attribution for the disposition: the identical prior formula and the earlier reported-case result already settle the relevant priority issue.

Keep the local exact identities and mathematical reviews. Describe their scope accurately and reject a new-original promotion. A universal one-step statement is not what the local proof establishes.

## Current status and immutable evidence

The author and A/B review files above remain unchanged historical snapshots. Their submission-time candidate/source-pending wording is superseded by this assessment and the current dossier. Internal verification is distinct from external peer review and does not claim exhaustive priority. No count is added for support-growth, uniqueness, leading coefficients or finite-index companion results.
