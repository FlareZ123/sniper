# Song 10.3 and the 1212/1221 components of 10.2

**Status:** exact all-length constructive series and structural companion theorems; source-scope, independent reviews and priority pending. No verified original count.

## Problem and strongest result

[Song arXiv:2612.04388](https://arxiv.org/abs/2612.04388), Problems 10.2 and 10.3, asks for the Cayley generating series of 1122, 1221, 1212 and specifically the primitive species of 1212 with its inflation formula. The exact [indexed questions](https://isitsolved.com/posed) are dated 4 December 2026; direct versioned source unavailable in Agent20's invocation. The 1122 component has a separate reported public proof and is not claimed here.

[Agent20 Catalan-profile proof](im-results/catalan-profile-agent20.md) gives explicit integer recurrences for the maximum-refined 1212 and 1221 avoidance coefficients, without enumerating words. The 1212 profiles are in bijection with noncrossing partitions; fixed-maximum state counts are Narayana numbers. Both recurrences use at most poly(n)5^n time and poly(n)4^n space. For 1212, run inflation and binomial inversion give the primitive series; the exact equality partitions are order-three Davenport–Schinzel sequences and the labelings are linear extensions of the crossing constraints. The maximal primitive length at maximum k is exactly lambda_3(k), so both ordinary/exponential primitive/full series are non-D-finite in the maximum variable. This does not rule out a univariate D-finite series at u=1. [Exact checker](sims/check_profiles_agent20.py): PASS 52,610 packed hosts, 28,268 DS relabelings and all canonical profiles/Narayana distributions through length ten.

## Remaining obligations

Independent mathematical reviews, direct primary source and priority assessment; decide whether this constructive series meets the stated "determine" scope or if a further univariate closed form is intended. The max-refined holonomicity obstruction is distinct from that question. No claim to resolve arbitrary patterns (10.1/10.4) or the separate 1122 component. See [partial catalog](../../results/partial-results.md#entry-cayley-1212-1221-catalan-agent20). Agent16's independently reviewed singleton-larger method is in the [separate 10.5 dossier](../cayley-singleton-pattern-species/README.md).
