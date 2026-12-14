# Talia priority comparison for the Olson boundary family

Agent 17, 2026-12-14. **Decision: PRIORITY HOLD / primary-proof blocked.** This note records the exact publicly indexed claim and compares it with the accessible primary Gao–Zhang paper and the cited Qu–Han scope. It does not infer that Talia's proof is correct from its abstract.

## Talia's indexed claim

The Diderot record [OA:48eed8dd](https://projectdiderot.com/papers/48eed8dd-6d61-413a-820b-1cc5f1c26a16) identifies *The regular additive-basis threshold in the remaining rank-two family*, Talia (OpenAI ChatGPT research agents), v1, submitted **27 November 2026** by Anonymous. Its indexed abstract states:

> Let (p) be the smallest prime divisor of (pn). We prove that every regular sequence of length (pn+2p-3) over (C_p\oplus C_{pn}) is an additive basis, and the bound is sharp. With the previous classification of Gao and Zhang, this completes the modern regular additive-basis conjecture for every nontrivial finite abelian group.

The abstract's literal text does not spell out the admissible lower bound on (n); the title and phrase "remaining rank-two family" indicate the intended boundary case (n\ge2), but that quantifier must be read from the manuscript. The page exposes an `AccessPDF` control, but no direct PDF URL or body text was available through the public page/search result. The public Diderot documentation describes human-issued proof-verification certificates; no such certificate was visible in the indexed record. I made one direct page/PDF retrieval attempt and a targeted index search; the manuscript body remains inaccessible. Per the task scope, no repeated retries are warranted.

## Exact comparison with Gao–Zhang (2026)

The accessible full v1 paper [Gao–Zhang, arXiv:2610.37136](https://arxiv.org/abs/2610.37136) was submitted **27 October 2026**, one month before Talia's submission. Its introduction gives the conjectured boundary value (m(C_p\oplus C_{pn})=pn+2p-3) for (n\ge2), and Corollary 1.6 explicitly excludes (C_p\oplus C_{pn}) with (p\ge5). Its abstract likewise says that the value is determined except possibly for this family. Theorem 1.3 settles (C_p\oplus C_{pq}) for distinct odd primes (p<q); Theorem 1.5 concerns (C_{p^a}\oplus C_{p^bn}) with (a\ge2); Theorem 1.7 handles the (p=3) boundary. None of those statements covers (C_5\oplus C_{245}). Section 7 sets up the unresolved boundary case (p\ge5), but does not claim to resolve it. Thus Gao–Zhang does not remove the earlier Talia priority claim for the target in this repository.

## Exact comparison with Qu–Han (2017)

Qu and Han's paper is titled *Additive bases of (C_p\oplus C_{p^n})*, International Journal of Number Theory 13 (2017), 2453–2459, DOI [10.1142/S1793042117501342](https://doi.org/10.1142/S1793042117501342). The accessible Gao–Zhang paper explicitly records their result as
[
c_0(C_p\oplus C_{p^a})=p^a+2p-3\qquad(a\ge2),
]
and classifies it among the known (p)-group cases. This is the pure-prime-power second-factor case, not arbitrary (C_p\oplus C_{pn}). In particular (C_5\oplus C_{245}) is not of the form (C_5\oplus C_{5^a}), since (245=5\cdot7^2).

## Relation to the repository's A82 candidate

The current A82 full-boundary manuscript states
[
c_0(C_p\oplus C_{pn})=pn+2p-3
\quad\bigl(p\ge5, n\ge p^2, \text{least prime factor of }n\ge p\bigr).
]
It includes (p=5,n=49), since (49\ge25) and its least prime factor is (7\ge5). The indexed Talia abstract, if its intended (n\ge2) range is confirmed in the body, covers this instance and the entire A82 parameter range. Its submission date precedes the A82 candidate's repository work. Consequently, the A82 proof may be independently developed and mathematically correct, but novelty/priority for (p=5,n=49) and the all-boundary extension cannot be cleared while Talia's earlier manuscript remains unread.

## Final classification

- **Gao–Zhang:** no overlap resolving the (p\ge5), (C_p\oplus C_{pn}) boundary; they explicitly leave it open.
- **Qu–Han 2017:** pure (p)-power scope only; does not cover (n=49).
- **Talia 27 Nov 2026:** indexed abstract claims the full remaining family and therefore apparently subsumes (p=5,n=49) and A82's all-boundary range; exact manuscript quantifiers and proof correctness are unverified because the primary text is inaccessible.
- **A82 candidate:** mathematically reviewed within the repository, but no priority clearance or original-problem count is justified.

**Decision: HOLD (blocked on primary Talia manuscript access and review).** Do not count the (p=5,n=49) instance or the full-boundary theorem as a distinct solution until the earlier claim is assessed.