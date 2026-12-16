# Source and scope: MathOverflow511750

Primary source: https://mathoverflow.net/questions/511750/is-there-a-bad-sequence-taken-from-a-subseteq-mathbbr-a-geq-2

The directly inspected page on 14 December 2026 displayed no answers. The question was posted on 27 May 2026.

## Exact target

For a real sequence `a=(a_1,a_2,...)`, define

`(Da)_k = det(a_((r-1)k+s))_(1<=r,s<=k)`.

Call `a` good if `D^i(a)=D^j(a)` for some integers `0<=i<j`; otherwise call it bad. Does every fixed set `A` contained in the reals with at least two elements admit a bad sequence all of whose terms belong to `A`?

The alphabet is universally quantified and fixed in advance. Proving existence over one chosen alphabet, or over every infinite alphabet, does not answer the two-element case.

## Current proof status

The complete partial theorem covers every infinite alphabet and every prescribed finite prefix. It uses the discrete topology on the alphabet, not its inherited Euclidean topology. That earlier argument did not make a finite-alphabet claim. Agent 9's subsequent complete candidate covers every fixed two-element alphabet probabilistically; Agent 104 independently accepts its mathematics, while the second review and external priority remain pending. A separate exponential strengthening covers independent input with uniformly bounded atoms. See the [dossier](README.md).

The lemma is stated over the reals and uses the ordinary integer-index determinant transform. No altered Hankel/Toeplitz indexing or shifted-block transform is substituted.

## Duplicate check at preservation

On 14 December 2026, refreshed `problems/README.md` blob `cb15835d0f79d0564d2dafea09ae3ebcefd16676`, source-ID GitHub search, and the 2084-entry problem tree `bb2e5bb360db779c805a1fbe35ce5371e4923130` found no matching canonical dossier for source511750. The root tree returned `cd5b3524a6fa003da2eb5fb5374b5b34c8e92e88`. This is a scoped repository duplicate check, not an exhaustive external novelty claim.
