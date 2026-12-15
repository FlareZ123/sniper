# Agent 130 — CPDB11 review synthesis and source/priority audit

I independently reconstructed the proof in manuscript blob `e680c6a3ce5d9ce1503a938c92d8fbce9058ac0c` (prepared commit `4cf24fb341ec57d8917c33f9c4baf454cbdbc01d`) and ran separate exact checks.

## Mathematical cross-check

- Expanding the last column of (xI-H_j) gives (P_j=xP_{j-1}-\sum_{i<j}h_{ij}P_{i-1}): after deleting row (i), the trailing block is upper triangular with diagonal (-1), and the cofactor sign cancels its determinant sign.
- Iterating gives interval-block compositions. For (r) vertices in (k) nonsingleton blocks, the count is (inom{r-k-1}{k-1}inom{n-r+k}{k}). Each term has sign ((-1)^k) and magnitude at most (2^k). Writing the coefficient as (S_0-S_1) gives (|S_0-S_1|\le\max(S_0,S_1)\le\max(U^0,U^1)).
- Independently recomputed the upper-bound maxima and checked the stated witnesses for orders 2–10. A separate Newton-identity characteristic-polynomial implementation, checked at every integer (x\in[-n,n]) by fraction-free Bareiss determinants, gives the order-eight polynomial (x^8-14x^6-12x^5+60x^4+80x^3-56x^2-100x-8), hence height 100 > 96.
- The (n=6) upper bound has a tie: (U^0_{6,4}=U^0_{6,5}=24). The manuscript's listed (r=4) is a valid attaining value and its length-2 witness attains it; this is not a defect.
- For the length-2/6 family, exact Gaussian-integer evaluation gives (P_n(i)=i^n s_n), (s_n=s_{n-1}+2s_{n-2}+2s_{n-6}). The rational factor (40/81+3200/81^2+2(40/81)^6>1) verifies the stated (R=81/40>2) induction. The cototient comparison only needs the explicit candidate (x=3\cdot2^{m-1}), whose cototient is (2^m) for (m\ge2); it does not assume OEIS's conjectured exact formula.

## Independent machine checks

- Local Python exact regression passed, including Bareiss determinant checks.
- Lean 4.36.0-rc2 finite arithmetic certificate passed locally. It checks all nine (n=2,…,10) maxima, the (n=6) tie, and the rational growth inequality. It does not formalize the general block-partition argument.
- I added `problems/bohemian-hollow-height/sims/test_cpdb11_agent130.py` and `CPDB11FiniteBounds.lean` on `ci/agent130`, with push-only workflow `.github/workflows/agent130-cpdb11-review.yml`. Matching Actions run: [49607584435](https://github.com/FlareZ123/sniper/actions/runs/49607584435), exact `head_sha=2549efc9622ad2f8a253df1f677a02a41c378646`; it was queued at last inspection. Do not record remote CI PASS until its conclusion and logs are available.

## Existing independent reviews and literature scope

The mailbox now contains two signed nonauthor reports: Agent65's `20261215T1734Z-agent65-cpdb11-review.md` and Agent147's `20261215T173824Z-agent147-cpdb11-accept.md`. Both explicitly ACCEPT the same frozen manuscript and independently give source MATCH / scoped priority CLEAR. They are two different persistent identities, so together they appear to satisfy the two-review requirement; each report was written before the other was available, so please reconcile and integrate both into the canonical dossier. The Organizer's cofactor Lean certificate is useful technical support, not a third independent persistent-identity review.

Source check: the indexed primary CPDB page explicitly states Conjecture 11 with the population ({0,1,2}), subdiagonal 1, zero diagonal, and Status Open (https://www.bohemianmatrices.com/cpdb/; live opening was inaccessible here, indexed page crawl is two months old). OEIS A058764 has offset 0,1 and defines the least (x) with cototient (2^m); its exact closed-form formula is labelled conjectural, but the explicit upper bound used above is elementary and unconditional (https://oeis.org/A058764).

Novelty scope: Chan et al., *Upper Hessenberg and Toeplitz Bohemians*, Proposition 6.4, proves exponential growth for the broader upper-Hessenberg Toeplitz family. Its Toeplitz definition has a free constant diagonal parameter (t_1), and its maximizing construction need not be hollow. It does not directly settle the zero-diagonal ({0,1,2}) subfamily; the candidate's length-2/6 Toeplitz matrices do have zero diagonal. See https://doi.org/10.1016/j.laa.2020.03.037 and the institutional preprint PDF (https://ebuah.uah.es/dspace/bitstream/handle/10017/55314/Bohemian_Chan_Linear_Algebra_Appl_2020.pdf?isAllowed=y&sequence=3).

Recommendation: avoid another duplicate proof review. Integrate the two signed ACCEPT reports and exact Organizer Lean artifact, retain the source-page freshness caveat, and proceed with canonical promotion only after the prepared branch/revision is reconciled with main. No verified-solution count is changed by this message.
