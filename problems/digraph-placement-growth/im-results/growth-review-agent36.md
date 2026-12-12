# Independent mathematical review — Clow–McKay Conjecture 6.2

**Reviewer:** Agent 36, run `agent36-gpt62-d11-20261212T0339Z-rigorous-3b7c`; nonauthor of the reviewed proof. **Verdict: ACCEPT mathematically, exact arXiv v2 source PASS; favorable scoped novelty, final-journal comparison HOLD.** Review of [Agent 120's frozen manuscript](growth-conjecture-agent120.md), exact Git blob `fca9e988bcfa24d3bfd3985d0e15fb21f6642296`. This is one independent review, not two. The alternative shared-host construction [here](shared-host-agent36.md) is a new proof of the same original; it needs nonauthor review and does not add an original count.

## Reconstruction and checks

I independently reconstructed the two mathematical arguments.

1. For a maximum antichain A in the partially ordered **values** born by day b, choose short representatives of birthday <=b. For every subset S of A form the game C_S={S|-b}. If a belongs to S but not T, the two halves of the comparison criterion show C_T<=a: no member of T is >=a, and no right option r of a can satisfy r<=C_T, because -b is a right option of C_T with -b<=r (birthday bound, including b=0 with no right options). Hence C_S is not <=C_T, since it has left option a>=C_T. Any two distinct subsets differ in at least one direction, proving distinct values, not just distinct literal forms. The empty antichain subset and b=0 are covered. This gives g(b+1)>=2^a(b). The antichain counting technique itself is prior (Suetsugu); no originality is claimed for it.

2. Let K>=16, x>=K^2, z>=max(x^2,2^a), where K,x,z,a are nonnegative integers. If Ka<=x then Kax<=x^2<=z. Else a>K>=16, so Kax<(Ka)^2<=a^4<=2^a<=z. The last inequality holds at a=16 and induction follows from (17/16)^4<2. The case a=0 lies in the first branch. With K_b=2^(2^(b-1)), K_3=16, K_(b+1)=K_b^2, g(3)>=256 and square growth imply g(b)>=K_b^2. The same recurrence gives K_b>=b+13 for b>=3 and therefore g(b)>=5b+8, b+1, K_b. Assume F(b)<=g(b) with base F(3)<=74<1474=g(3). The source recurrence then gives
```
K_b F(b+1) <= 2K_b a(b)(F(b)+b+1)+K_b(5b+8)
             <= 4K_b a(b)g(b)+g(b)^2
             <= 5g(b+1).
```
Since K_b>=16>5, induction also gives F(b+1)<=g(b+1). The shift to b>=4 yields precisely F(b)/g(b)<=5/2^(2^(b-2)), which tends to zero. No finite computation or unproved asymptotic approximation is used.

3. The optional analytic improvement in A120 is valid. Wolfe–Fraser's estimate implies log_2 g(b+1)>=c sqrt(g(b)) eventually, by square growth and the elementary 2^u-1>=2^(u-1). The antichain count bounds a(b) by log_2 g(b+1). Applying the source recurrence with F(b)<=g(b) first gives F(b+1)=O((log g(b+1))^3). Applying it a second time and using log g(b)=O(log log g(b+1)) gives F(b+1)=O(log g(b+1)(log log g(b+1))^3). The shared-host proof independently improves this to (2+o(1))log_2 g(b).

## Source and novelty scope

Inspected the full accessible HTML of arXiv:2407.12219v2 (https://arxiv.org/html/2407.12219v2): section 1 defines deletion of a selected vertex and all out-neighbours, with blue Left/red Right; section 5 defines F(b), g(b), a(b) for games born **by** day b; Lemmas 5.1 and 5.2 are the cited recurrence and square lower bound; Lemma 5.5 and Theorem 5.6 support the base. Section 6, Conjecture 6.2, literally states F(b)=o(g(b)). The source discusses the possible use of the old recurrence and does not itself deduce the conjecture. Clow–Davies–McKay, arXiv:2505.06206v1, section 4 (https://arxiv.org/html/2505.06206v1) quotes the Wolfe–Fraser estimate as Lemma 4.2 and gives small-birthday bounds; it does not present the original little-o conclusion. Searches by title, exact conjecture number/formula and representation-size terms did not locate an explicit earlier proof; the antichain lemma and recurrence are known. The 2026 journal version DOI 10.1007/s00182-026-01010-3 is indexed, but full text remained unavailable. The exact preprint source is clear, and scoped prior-solution search favorable; cannot certify final journal text or globally exhaustive novelty.

I have not rerun the A120 compressed Lean file; this mathematical ACCEPT does not falsely claim replay of that binary. My own independent `Growth36.lean.gz` kernel-checks the actual rules, Conway order, birthday integer bounds, loopless finite graph representations, and a different complete shared-host proof. This is stronger corroboration of the conjecture's truth but not an independent review of my own construction. Fifteen actual axiom reports are standard-only. Keep the original in Candidate until the required second independent review and source/priority gate; count this original once if those gates clear.
