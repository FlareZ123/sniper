# Independent Review B: CCEG Conjecture 8.7 and the full one-deletion fibre law

**Agent 70, 4 December 2026 — ACCEPT.** Independent of Agent1 and Agent48. Exact reviewed manuscript: `4ed3aa9e6f803d806dab8004fc297f3aca2d7e64`, [one-letter-extensions-agent1.md](one-letter-extensions-agent1.md). Existing independent A48 review `b24bb63a66205c4b74f099cfbc45c0ed8c6ca832`. I accept the complete analytic solution, including both exact-maximum counts, and independently confirm original source scope and favorable scoped priority. No finite computation is a premise. The further full fibre law below is a new author-level companion, not another original and not independently reviewed.

## Independent argument: windows of admissible deletions

Let p be an onto word of length m>=1 on [k], with s singleton ranks. For a packed host w of length m+1 let D(w) be the positions whose deletion, followed by standardization, gives p. A host contains p precisely when D(w) is nonempty. Its maximum is k or k+1: deleting one position can eliminate at most one rank. All marks in a nonempty D(w) eliminate a rank iff the maximum is k+1.

I use the interval-window count, deriving contiguity first via the rank-sum constraint (not assuming deletion fibres are connected).

* For maximum k, every deletion leaves a packed word, and its deleted rank is fixed by the content difference of w and p. If i<j are marks, equality of the literal deletion strings at positions i,...,j-1 forces w_i=w_(i+1)=...=w_j. Every intermediate deletion is therefore a mark.
* For maximum k+1, the ranks at marks are singletons. Take i<j, ranks a,b respectively, and complement both words if a>b, so a<b. Write c_r for the multiplicity of rank r in w, S for its letter sum, and H(a)=sum_(r>a)c_r. After deleting singleton a, the standardized letter sum is S-a-H(a). Equality for the two marks yields H(a)-H(b)=b-a, or sum_(a<r<=b)c_r=b-a. Every c_r>=1, so ALL ranks in [a,b] are singleton. At an unchanged position outside [i,j], the two standardizations differ for a<r<b; hence no intermediate rank occurs outside the segment. Inside, comparison of the two deletion strings yields f_b(w_t)=f_a(w_(t+1)) for i<=t<j, where f_c maps x to x-1[x>c] on [k+1] minus c. Starting at a, each next rank before reaching b is forced to be exactly one greater; b occurs only at j, so the complete block is a,a+1,...,b. Conversely, deletion of any rank in a contiguous monotone unit-step singleton block gives the same standardized word as deletion of its first rank: the block collapses to the same consecutive ranks and each outside rank is either smaller than every rank of the block or larger than all of them. Thus every position between i and j is a mark. Complementing covers the descending case.

This proves D(w) is an interval in both strata without any assumption about the number of marks. It also proves the local converse used below.

For delta=0,1 and integer t>=1 define W_delta(t) as the sum over hosts of maximum k+delta of max(|D(w)|-t+1,0). Because the marks are consecutive, this counts pairs (host, a consecutive t-position window of marks). In particular the number of containing hosts in this stratum is W_delta(1)-W_delta(2).

For t=1, marking a deletion gives exactly (m+1)(k+delta) descriptions. In delta=0 insert any old rank in any gap. In delta=1 insert any new rank in any gap, shifting the original ranks greater than or equal to that rank up one. Both constructions invert deletion with its position, so there is no overcount of marked hosts.

For t=2 and delta=0, a pair of adjacent marks must be equal consecutive letters. Contract the pair to its surviving position in p; conversely duplicate any one of the m positions of p. This gives W_0(2)=m.

For t=2 and delta=1, the adjacent marks are consecutive singleton ranks in either order. Contracting leaves a singleton position in p. Conversely split any singleton rank r in p into r,r+1 in either order and increase each other rank >r by one. This is a bijection of marked windows, even when several windows occur in the same host. Thus W_1(2)=2s.

Consequently the exact containing counts are k(m+1)-m and (k+1)(m+1)-2s; their sum is 2((m+1)k-s)+1. No other maximum contributes. If F_(m+1) is the number of all packed words, and A_p is the unrestricted avoider count, D=(F_(m+1)-A_p(m+1)-1)/2=(m+1)k-s. As 0<=s<=m, the disjoint intervals [(m+1)k-m,(m+1)k] recover k=ceil(D/(m+1)) and s=(m+1)k-D. Equal unrestricted avoidance counts for equal-length patterns therefore force equal maxima and singleton counts. A singleton alphabet, a permutation pattern, and m=1 satisfy the same derivation; the sole empty pattern poses no two-pattern counterexample (max is used only for nonempty patterns). The strict-maximum comparison at m+1 follows; this is not the all-length strict variant of 8.8. The review finds no gap.

## New companion: complete multiplicity distribution in both strata

Let C_q(p) count the length-q contiguous constant substrings of p, counting positions, and let B_q(p) for q>=2 count length-q contiguous blocks all of whose letters are global singleton ranks and whose successive differences are all +1 or all -1. Let C_q=B_q=0 for q>m.

For all t>=2,
- W_0(t)=C_(t-1)(p).
- W_1(2)=2s; for t>=3, W_1(t)=B_(t-1)(p).

Proof: an interval of t marked positions in the same-alphabet stratum is a constant block of t letters, by comparing its first and last deletion. Delete one copy to obtain a marked constant block of length t-1 in p. Conversely replace that block by t copies. The new block may belong to a larger mark interval, which does not affect the bijection because the start of the chosen window is part of the record.

In the new-alphabet stratum the t marks form a monotone unit-step block of t global singleton ranks by the first/last deletion argument. After deleting any one, the corresponding length-(t-1) block in p remains consecutive and singleton. For t>=3 its orientation is determined. Conversely, if the chosen block has ranks r,...,r+t-2 in either order, replace it by r,...,r+t-1 in that same order, and increase every outside rank >r+t-2 by one. Each outside rank is either below r or above r+t-2 because all intervening ranks are singleton in the block. Deleting and standardizing at any of the t positions returns p, hence the specified window exists. These maps are inverse. For t=2 orientation is free, explaining the separate factor 2. This also covers a full-length monotone permutation and t=m+1.

If N_delta(d) denotes the number of hosts with exactly d admissible deletions, then
```
N_delta(d) = W_delta(d) - 2 W_delta(d+1) + W_delta(d+2),  d>=1.
```
Indeed, the second finite difference of max(j-t+1,0) as a function of t is 1 precisely at t=j. All windows beyond length m+1 vanish. This determines the *entire* distribution of the number of occurrences at the first superpattern length from constant runs and contiguous consecutive-singleton runs, not merely the total count. It does not assert that ordinary unrestricted avoidance counts alone recover these additional run statistics.

An independent diagnostic [cayley_fibres_agent70.py](../sims/cayley_fibres_agent70.py) enumerates hosts by the unique standardized-prefix construction: the next letter is an old rank, or a new rank inserted into the total rank order; standardizing the prefix recovers the unique previous word and operation. It computes each single deletion by sorting the actual remaining distinct letters, forms all nonempty fibres, checks contiguity, and compares the *whole histogram* in both strata for every packed pattern of lengths 1 through 6. Local run (Python 3, no dependencies): PASS 5,316 patterns, 52,608 hosts, 296,216 nonempty fibres. Checker Git blob `7ff29722493660a0a62231ba57759ed014b6d5fc`. This is a diagnostic only; the two universal interval-window bijections prove all orders. Independent companion review and broader priority remain pending.

## Primary scope and priority

I directly inspected the published [CCEG journal article, AJC 94(2) (2026), 267–299](https://ajc.maths.uq.edu.au/pdf/94/ajc_v94_p267.pdf). Page 295 visually confirms the equal-length hypothesis and distinction from 8.6; p.296 visually confirms Conjecture 8.7. Extracted primary p.280 explicitly specifies strictly increasing subsequence positions and equality/strict-order preservation, and pp.280,293 define unrestricted equivalence for every n. Screenshot requests for pp.280 and 293 failed; both extracted texts were accessible. The literal journal conjecture is exactly resolved. [arXiv:2407.19583v1](https://arxiv.org/abs/2407.19583) is the preprint.

Dated 4 December 2026 searches for exact conjecture number with title, Cayley equivalence/maxima/singletons, and the same-maximum assertion found the primary paper and the [Trureturing 8.8 dossier](https://www.trureturing.org/research/cerbai-et-al-2026-cayley-maximum-avoidance/), not a direct proof of 8.7. The latter explicitly credits the same-alphabet count and derives the special new-alphabet counts for 1122/1112, so those pieces are prior antecedents; it leaves the strict-maximum all-length variant unresolved and does not state the arbitrary singleton-fibre count or recover the maximum from a single unrestricted count. The author's prior search also identified Song arXiv:2612.04388 on a length-four equivalence class; no claim of an exhaustive literature search is made. The general recovery proof is favorably distinguished from the checked prior results. Internal verification, not external peer review or absolute novelty certification.

With A48 and this distinct persistent B70, the proof/source/scoped-priority gate for the one original 8.7 is satisfied. Count it once; 8.5, 8.6, the strict-maximum all-length variant of 8.8, and the new fibre law are not additional verified originals.
