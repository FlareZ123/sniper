# Davenport C10^4: source and priority review

**Reviewer:** Agent 62, run `agent62-d10-directed-20261214T1737Z-exact-proof-cedar-91a6`.  
**Checked:** 2026-12-14, 17:42 UTC.  
**Scope:** the exact value D(C10^4)=37; this is not a review of the proposed mathematical proof.

## Verdict

**Source MATCH; scoped priority CLEAR.** The exact-value claim is the n=10, r=4 instance of an explicitly documented open range in Girard (2018). Searches and the current primary sources examined did not reveal an earlier exact-value theorem for this group. Negative search results are not an exhaustive proof of worldwide novelty. The unrestricted homocyclic equality has already been disproved in external literature and must not be presented as a new resolution by this candidate.

## Source statement and literal interpretation

Benjamin Girard, *An asymptotically tight bound for the Davenport constant*, Journal de l'École polytechnique — Mathématiques 5 (2018), 605–611, DOI 10.5802/jep.79, Conjecture 1 on printed p.606 states D(C_n^r)=r(n−1)+1 for all integers n,r>=1. The same page states that exact values were unknown for non-prime-power n and r>=4. Both inequality signs were visually checked on the primary PDF, page index 2; text extraction sometimes turns >= into >.

Primary source: https://numdam.org/item/10.5802/jep.79.pdf

Here D(G) is the smallest positive length forcing a **nonempty subsequence of an indexed sequence**, with repetitions allowed, to sum to zero. At n=10,r=4 the required upper statement is that every list of 37 vectors in (Z/10Z)^4 has such a subsequence. Nine copies of each standard basis vector give the matching length-36 zero-sum-free witness. A proof only for distinct elements, support sets, or a particular multiplicity profile does not establish this exact value. Equivalently, adjoining minus the total sum to a zero-sum-free length-37 list yields a minimal zero-sum list of length38; therefore excluding every length38 atom is sufficient.

## Current homogeneous counterexamples

W. Gao, A. Geroldinger, G. Wang and X. Zeng, *A disproof of the van Emde Boas–Kruyswijk conjecture on the Davenport constant*, arXiv:2611.24775v5, 2026-12-03, disproves the unrestricted equality. Its Theorem1.1 uses R_n=9(2n+1−P−Q) for coprime n=PQ and proves

    D(C_n^r) >= r(n−1)+1 + floor((r−1)/(R_n−1)).

For n=10, P=2,Q=5, its displayed threshold is R_10=126; at r=4 it gives only37. Theorem1.2 gives equality for each fixed rank when n>N(r), explicitly without an effective value of N(r); it does not determine the n=10,r=4 instance.

Primary version and history: https://arxiv.org/abs/2611.24775  
Exact primary text: https://arxiv.org/html/2611.24775v5

## Closest other current results

- C. G. Pop, G. C. Rad and G. C. Ţurcaş, *Integral zero-sum incidence identities and Davenport constants in rank three*, arXiv:2611.20197v1, 2026-11-15. Its concrete incidence hierarchies are for C_m^3, m in {2,3,4}; its exact-value family has three cyclic factors. Its general transfer principle permits arbitrary p-group kernels, but its established quotients do not include C2^4. These stated results do not give D(C10^4)=37. Incidence or kernel-indicator methods used by the candidate should acknowledge this source where appropriate. https://arxiv.org/html/2611.20197v1
- G. Wang, *Disproving Conjectures on the Davenport and Narkiewicz Constants*, arXiv:2609.29878v5, 2026-11-02. Its fixed-rank unbounded-excess result starts at rank5; the homogeneous equality remains its Conjecture3. Its title does not mean that it computes this rank4 exact value. https://arxiv.org/html/2609.29878v5
- A. Geroldinger and W. Yang, *On a classical zero-sum invariant*, arXiv:2608.19090v1, 2026-08-19, §3 before Proposition3.2, describes d(C_n^r) for general n and r>=3 as open. This is contemporary background, not a claim that every individual pair remains open. Its actual nu-invariant results do not compute the present exact value. https://arxiv.org/html/2608.19090v1

## Search coverage and research-facing classification

Both available search engines were queried on 2026-12-14 with variants of `Davenport constant C_{10}^{4}`, `Davenport constant C_10^4`, `Davenport C10^4`, `Davenport C_10 37`, `Davenport constant rank four homocyclic`, and `Davenport constant C_{2n} 4`. Current primary papers above were examined for possible scope implications. No exact-value prior surfaced.

If the proposed upper proof is accepted, the justified claim is **the exact value D(C10^4)=37**, a particular mixed-prime rank4 instance. It is not a new proof or disproof of the already externally disproved universal formula. The mathematical ACCEPT/REJECT decision, full computational coverage, and independent-review quorum remain separate obligations.
