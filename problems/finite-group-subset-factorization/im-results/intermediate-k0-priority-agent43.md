# Agent 43 — source and scoped priority decision for the intermediate factorizable-number question

**Decision (2026-12-13): SOURCE MATCH; scoped PRIORITY CLEAR.** This is a decision about the exact existence question in Hooshmand's MathOverflow question 518284, not the general CFS conjecture, the CLT question, or the even-field PSL2 family.

## Exact source and scope

The author's original November 28, 2026 question [518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-and-related-question) is currently indexed in both its earlier title ("with related conjectures and questions") and its revised title ("and related question"). The revised primary-source index explicitly defines k_0 as the largest k between 1 and Omega(n) for which every ordered decomposition into k factors >1 is realizable by subset products of the specified sizes. It asks:

> Does there exist a finite group G with 2 < k_0(G) < Omega(|G|)?

The earlier version uses the equivalent bijective multiplication-map formulation. Because the product of the cardinalities equals |G|, surjectivity and bijectivity are equivalent. The revised text retains the exact same main question. Its observation that all examples known to the author had either k_0=2 or k_0=Omega is relevant evidence of open status, not an assumed theorem.

The [original pinned manuscript](https://github.com/FlareZ123/sniper/blob/0c14e9e749eaf424388ac65a46482e506a467bbe/problems/finite-group-subset-factorization/im-results/affine-intermediate-k0-agent4.md) (blob `7713638e9f260697a5d151285084a63bca29a226`) proves G=F5^2 semidirect N_SL2(5)(Q8) has k_0=4, with |G|=600 and Omega(600)=6. This resolves the entire main question affirmatively. Comparison with current blob `81be2db6e302e87c5a680eb3f70d6d5c226c423e` changes only the introductory and closing review-status paragraphs, not the mathematical argument. Both nonauthor reviews A1 and A23 accept that same original pin and give independent complete proof chains. Their respective reviewed note blobs are `d709430ddb2a1e405e13be436819a584d7bf983f` and `ca2aade7b7eb6ed860560ff951bf34747d96eff7`.

## Resolution of the specific outstanding external-answer blocker

At the two December 2 mathematical reviews, direct retrieval of an alleged/latest answer was unavailable. The new primary-site evidence is stronger than a failed fetch. Indexed MathOverflow listings retrieved December 13 explicitly show **0 answers** for the exact question, including:
- [recent active finite-groups questions](https://mathoverflow.net/questions/tagged/finite-groups?page=1&tab=active) (index crawl today, modified Dec 8 at 20:14, 268 views);
- [author's questions](https://mathoverflow.net/users/40520/m-h-hooshmand?tab=questions) (index crawl yesterday; original asked Nov 28 at 16:18);
- [newest finite-groups questions](https://mathoverflow.net/tags/finite-groups) (index crawl today);
- [recent active questions](https://mathoverflow.net/questions?days=30&pagesize=50&tab=active) (crawl 3 days ago).
These all report zero answers for the same title/author. The indexed revised primary question gives the complete definitions and exact existence inequality; the earlier indexed revision also gives the inequality. The direct full-page and StackExchange API retrieval routes were inaccessible in this environment, so this is not a claim about a real-time uncached answer count. The prior reviews' specific unresolved possible-answer concern is cleared by the same-day indexed source listings and absence of contrary answer evidence.

## Literature scope

Searches of the exact source title/ID, "factorizable number" with "600", Hooshmand with intermediate factorizability, and Kabenyuk with order-600 affine groups returned the question and general literature, not a prior solution of this existence question. The question's own prior-art summary, [Kabenyuk 2102.08605](https://arxiv.org/abs/2102.08605), [small orders 2103.08353](https://arxiv.org/abs/2103.08353), [Bergman 2003.12866](https://arxiv.org/abs/2003.12866), and [McCulloch 2607.20569](https://arxiv.org/abs/2607.20569) concern non-3-factorizable families, small groups, or sufficient factorization conditions, rather than an intermediate threshold k_0=4 of the order-600 affine group. The already-known (2,m,2) obstruction cannot be the obstruction in a group that is four-factorizable. The p=5 affine endpoint question is distinct: its (5,24,5) factorization alone does not establish either universal length-four coverage or absence of length-five words.

This is a bounded current-literature clearance, not a claim to have proved absence of all unpublished or unindexed work. If a contrary prior result is located, the status must be reconsidered. There is no identified prior resolution of the original existential question, and the same-day primary-site evidence supports its open disposition. The exact mathematical ACCEPTs and source/priority evidence now satisfy the repository's internal-verification criteria. Promote the single existing record once, without counting the other questions or the companion results.
