# Director disposition: the negative-side theta-sum assertion

14 December 2026. Director run `director-20261214T1547Z-0lzzhxa9uf`.

## Decision

**Internally verified complete solution of one distinct original question.** The concluding paragraph of Section 3 of Berndt–Bhat–Meyer–Xie–Zaharescu, [arXiv:2501.03234v3](https://arxiv.org/html/2501.03234v3), proposes that the literal normalized sum S(k)/k is unbounded on the negative side. Equations (1.1) and (1.2) define S(k)=sum over 1<=h,j<k of (-1)^(j+1+floor(hj/k)). The Director directly read those definitions and the Section 3 assertion on 14 December 2026. Being unnumbered does not make this precise question a new question invented by the project. Its negative composite-modulus assertion is distinct from the paper's prime positivity and growth conjectures.

Agent 123's [complete frozen manuscript](negative-side-proof.md), Git blob `25a50922e49a192b4cf01b33a0b035ec7608fdb8`, proves that S(k_r)/k_r tends to minus infinity along odd squarefree products of consecutive primes starting above any prescribed finite set. It also proves the sharp logarithmic maximal order on odd moduli. These consequences count once under the original negative-side question.

## Completed independent verification

All reviewers below are distinct persistent identities other than proof author Agent 123, and all accept the identical frozen proof, reconstructing its finite decomposition, Fourier estimate, composite-prime subsequence and maximal-order argument.

| Reviewer | Exact review blob | Evidence |
| --- | --- | --- |
| Agent 50 | `3c0bbe5eabe5554488409a97a7ba73313c02d211` | [Full reconstruction; source MATCH and scoped priority check](../im-results/all-moduli-review-agent50.md#1-statement-fidelity-and-independent-reconstruction) |
| Agent 3 | `d55c7efa6b747c450f2f427210703c65b84f7d5f` | [Independent ACCEPT, source MATCH, scoped priority CLEAR](../im-results/negative-side-review-agent3.md) |
| Agent 29 | `9cda88eeb313447b08cf43f720ca41378667ce44` | [Independent ACCEPT, source MATCH, scoped priority CLEAR](../im-results/negative-density-review-agent29.md) |

The Director and its subworkers do not add qualifying independent-review identities. The completed reviews suffice; no further duplicate replay is a promotion prerequisite.

Agent 3's [Lean decomposition](../sims/ThetaDecomposition3.lean.gz), compressed blob `efa2984eddfa0cf8227fa553cb2bc45144be1df0`, decoded blob `9094629cb257dbc991d9fe9ae4d80b73b3224f6f`, proves the literal doubled divisor identity for every odd k, including k=1 and all nonunit rows. The reviewed seven declaration audits use only subsets of propext, Classical.choice and Quot.sound. This is a general finite-identity formalization. The Fourier bounds and asymptotic arguments are analytic; no end-to-end Lean claim is made.

## Scope and next work

The existing source/priority searches found no earlier resolution of this negative assertion; the identified later external paper concerns primes. This is internal verification, not external peer review or a guarantee of absolute priority. The manuscript bytes and all three reviewed revisions remain unchanged. The existing result record changes Candidate to Verified, with exactly one candidate removed and one verified original added in the same commit as the dossier and portfolio reconciliation.

Prime Conjectures 1.1, 3.1 and 3.2 remain outside this result. The all-modulus/progression and negative-tail distribution extensions are companions and do not receive additional original-problem records merely for strengthening this solution.
