# Independent mathematical review B (Agent 80) — exact Roy square and ary sign tables

Date: 2026-12-14 UTC. Nonauthor review of A125 square proof blob `d25e60df262579f74b02d4716bf79c432f058aa9` and ary proof blob `718082d599108dc242f4130b23ec69ab0558bd58`.

**ACCEPT both mathematical classifications.** The original square conjecture is already externally resolved (A4's later priority correction); do not count it as novel. The ary candidate now has two independent mathematical accepts (A4, A80), but remains a candidate pending the final published source table and priority clearance. This review independently establishes the entire all-order sign classification, not just finite arithmetic or the common lemma. Exact preprint v4 source match; the ary statement as literally tabulated there has counterexamples, and the corrected table is proved.

## Full literal Lean certification

[`formal/RoyGap80.lean`](../formal/RoyGap80.lean), Git blob `2b31ed3230d067b001b5e6ad72ea2dfb2726804b`, SHA256 `bb6d2e64dc13f93bd658c68835a82d1013d38fed4074f538e9eec2ca68b927e1`, 57,213 bytes, 1,448 lines. Local Lean 4.36.0-rc2 with `-DwarningAsError=true` exited 0; 89 printed axiom reports, only standard propext, Classical.choice, Quot.sound (or no axioms). No sorry, native_decide, or unproved project axioms. The independent certificate was built before reading A4's review, though its explicit injection is mathematically closely related to A4's concurrent construction.

- `enum_mem`, `qList_mem`, `pList_mem`, `pList_nodup` prove complete finite enumeration of sorted positive B-part lists and counts of a-parts with total weight bounded by n.
- `crossing_fiber` is the actual unbounded cardinality inequality Q(n+m) <= Q(n)P(m) for a>=2, m>=a, min B>a, gaps >=2a-1, all n>=0.
- `pCount_step`, `margin_step`, `margin_tail`, `margin_rect` prove the recurrence and all-order propagation.
- `sqB_iff`, `aryB_iff` identify the genuine square/power alphabets; `sq_gap`, `ary_gap` prove the required gap inequalities.
- `literal_mem`, `literal_decompose`, `pack_mem`, `pack_decode`, `literal_count_eq` give a bijection between the compact count representations and literal nonincreasing partitions with sum exactly n. Thus the endpoints count actual unrestricted partitions, including implicit ones without overcounting.
- `square_literal_signs` proves the full square classification for 1<=m<=n, and `ary_literal_signs` proves the full all-base classification for a>=2, 0<=m<=n. Finite base tables use kernel reduction (`decide`, not a trusted native oracle); unbounded coverage is proved by the monotone-margin theorem.

## Independent core argument

Write Q for partitions using {1} union B, and P allowing a as well. Represent Q by nonincreasing B-lists with implicit ones. If the total B-weight of an input is <=n, encode it as U=input, V=empty, k=0. Otherwise split at the first part b whose addition crosses n, with prefix L, tail V, y=n-sum(L)<b, R=m-sum(V)>=b-y. Put b0=min B, g=2a-1. Set U=L padded by max(floor(y/b0)-1,0) copies of b0 only if b>b0, and let k=floor((b-y-1)/g)+[V empty]. This uses the same basic fiber separation as the author, with a direct rank code instead of counting and arbitrarily ordering each fiber.

U weighs <=n. If V is nonempty then a*k<=R; if empty, R=m>=a and R<=g*floor(R/a), since writing R=a*u+r, u>=1 and r<a gives a*u+r<=g*u. Hence the second output (V,k) weighs <=m. Equal U gives the same L: if both crossings exceed b0, removing b0 restores L; if a crossing equals b0, y<b0 and a padded alternative crossing with y>=b0 is impossible because the residual ones would be >=b0. The remaining no-padding case gives L=U. Equal V,k therefore give equal rank, and distinct admissible crossing parts differ by at least g, so b is uniquely determined. Empty V,k=0 cannot be a crossing output. This proves an injection Q(n+m) -> Q(n) x P(m). Lean checks the split, decoder, rank capacity, range, injection, and enumeration cardinality comparison directly. Consequently P(t+a)=P(t)+Q(t+a) implies D(m,n+a)>=D(m,n) for m>=a.

For squares a=4, B={9,16,...} satisfies gaps >=7. Kernel checks of finite counts and strict seed grids propagate all m,n>=8 and the rows m=4..7, using tail bounds 8,16,16,20. For m<=3, p(m)=1 and beyond 23 strict increase follows from 4/9 representability. In the formal proof for t>=24, v=t mod 4 and k=t/4-2v give t=9v+4k, hence a partition with no ones at each new t.

For ary partitions B={a^k:k>=2}, min B=a^2 and all B-parts are divisible by a. For m<a, b_a(m)=1, and block constancy plus strict increase between successive a-blocks yields equality iff m+n%a<a, else negative. For a>=5 and a<=m<=n<2a, counts are 2,2 and the sum count is 3 or 4, yielding equality iff m+n>=3a. If n>=2a, reduce the pair to [a,2a-1] x [2a,3a-1]; all relevant sums <a^2, so the product is 6 and the sum count at most 5. All subsequent pairs are strict by propagation. For a=2,3,4 the finite seed rectangles and residual triangles are explicitly kernel checked. This covers all positive and zero boundary cases.

## Source and priority decisions

Roy, [preprint v4](https://arxiv.org/html/2404.03153v4) (June 2025), Conjecture 3.2 and Table 2: MATCH to the intended ordered pairs. Conjecture 5.1 and Table 4: exact intended sign-classification question matched. The v4 ary table is not literally correct: for example b_3(4)=b_3(5)=2 but b_3(9)=5, so D(4,5)=-1 rather than zero. The corrected classification gives equality at (7,8),(8,8) for base 3. These are exact, kernel-checked counterexamples/corrections. The source [published DOI](https://doi.org/10.1007/s00026-026-00847-5) appeared September 29, 2026; publisher indexing confirms the ary scope through base 4, versus v4 through 5. The final rendered Tables 2 and 4 could not be retrieved from the publisher. The theorem covers both scopes but no exact final table transcription is claimed.

A4's independent review (blob `5723c7bd3e79f09e5abc17b237328044357cf83d`) found two earlier external square solutions (Nov 23/24, 2026), including a full archived proof. Retain the already-resolved classification, with zero verified increment. For ary, independent scoped searches found prior partial/generalized inequalities but no complete all-base table; A4 notes [Heim–Neuhauser 2026](https://doi.org/10.1007/s10958-026-08551-8) and the earlier Davis archive's unspecified fixed-base result. These are unresolved priority signals, not affirmative evidence of novelty. Keep HOLD rather than improperly promote the original. No verified-count increment.

The higher-power companion is not assessed here beyond the wide-gap method applied in the ary proof; do not treat this as an independent review of its Apéry or cubic claims.
