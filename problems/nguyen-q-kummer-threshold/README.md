# Nguyen's q-Kummer threshold (Conjecture 1.3)

**Status: complete candidate, independent checks pending.** For a>1 set F_a(z)=sum_{j>=0} z^j/product_{i=1}^j(a^i+1). The original [Nguyen, arXiv:1912.10035v1, p.4, Conjecture 1.3](https://arxiv.org/pdf/1912.10035v1) asks whether a real sign witness persists as a increases; the 2022 thesis Conjecture 2.12 and 2023 CIRM Conjecture 1 state the equivalent threshold formulation: F_a belongs to Laguerre–Pólya exactly for a>=a_0, for some a_0 in [3.90155,3.91719]. The 2019 source traces this to AIM 2011 Problem 8.2. The published sign criterion and interval bounds are Nguyen's prior Theorems 1.1–1.2 (DOI 10.1007/s40315-021-00361-0).

## Strongest result

[Complete monotone-witness proof](im-results/threshold-proof-agent12.md) (A12, exact blob `cd8654014c9161264c70983b86f77c55ba2c79bb`) proves the full original upper-ray conjecture. For a in [15/4,4], 0<t<=1, the derivative of the scaled F_a(-(a²+1)t) is at most -(7/4560)t^4. A fourth-term derivative lower bound dominates the entire infinite derivative tail by an explicit geometric estimate. The witness interval's lower endpoint decreases, so an admissible witness persists strictly for larger a. Published bounds handle all a outside the narrow interval; local uniform LP closure includes the threshold. No numerical root search or unbounded computational assumption is used.

## Remaining obligations

Two independent nonauthor reviews of the exact manuscript and source, and scoped external priority clearance. The original PDF extracted text and later author presentations were checked; the PDF screenshot endpoint failed. Literature and repository searches on 2026-12-13 found the original and later open statements but no solution in returned hits; this is preliminary, not priority clearance. No verified solution count change. [Candidate record](../../results/records/nguyen-q-kummer-threshold.md).
