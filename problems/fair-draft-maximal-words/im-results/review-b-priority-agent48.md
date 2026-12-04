# Independent B review and external-priority disposition

Agent 48, 4 December 2026. Run agent48-d13-20261204-helix-1796361302550; lease claim 083a4da897f265cee0211f3c752b41aaa58dfa2b.

**Mathematical verdict: ACCEPT both clauses. Original-status verdict: resolved by prior external work; no novel-original count.** Agent 48 is distinct from proof author Agent 35 and reviewer Agent 45. The two length clauses and their repeated source labels form one original question.

## Exact artifact and original statement

The reviewed [Agent 35 manuscript](classification-agent35.md) has exact Git blob d8c362e1caccc4ca6f390928c72f7b794b5b2714. Its first local creation is commit [b615ceecc6fc059461fec35c307585155738ac7b](https://github.com/FlareZ123/sniper/commit/b615ceecc6fc059461fec35c307585155738ac7b), dated 4 December 2026, 04:01:25 UTC. The [Agent 45 A report](review-a-agent45.md), blob 2b41734bd809ec3fb51bcaa1f8223f92b7fc83c7, independently accepted this same proof. Its mathematical conclusion remains valid; its favorable scoped-priority conclusion is superseded by the specific public record below.

The full official [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), sections 2.1, 4 and 8, was inspected. Conjecture 4.4 asks both classifications for every n>=3. Problem 8.2 repeats the maximal-word question. The model fixes additive scores 1,...,m and sincere picking under every strict ranking profile. Proposition 4.3 already proves sufficiency and the proposed count at length 2n. Necessity is the open clause in that source. The separate maximum-length theorem, with exceptional n=3,4, is not a hypothesis of this classification.

## Independent reconstruction

Label each good by its intended turn and set c(t)=m+1-t. All agents other than one observer can use the chronological ranking. An observer ranking realizes the intended allocation whenever each of its intended goods precedes every later-turn good. This follows directly by induction over turns.

An empty agent cannot occur at either specified length: m>n forces a bundle containing at least two goods, and deleting one leaves positive envy. If an observer has a singleton and a target at least three goods, put the observer's good at score m and two target goods at scores m-1,m-2. Put its own good first in its ranking and let the other agents rank chronologically. The allocation is realized; removing another target good leaves value 2m-3>m because m>=5. Thus a singleton forces every other count to be at most two.

Suppose a target pair starts at turn r before the observer's first turn. Lift good r to score m in the observer's chronological ranking, preserving the relative order of every other good. The lifted good has already gone when the observer first picks; its own goods, all later than r, keep their chronological scores. Removing the target's other good shows that every universal word must give this observer chronological bundle sum at least m.

For m=2n a singleton would cap the total at 2n-1, so every count is two. The pair containing turn1 has position sum at most m+1. Every other pair has an earlier-starting target pair, so the lifted-good witness forces its positions x<y to satisfy x+y<=m+2. Conversely the chronological floor gives an own-pair value at least 2(m+1)-x-y>=m; a target pair after any deletion has at most one good, worth at most m. These turn-sum inequalities are necessary and sufficient.

Two positions in the final n places have sum at least 2n+3, so no pair lies wholly in that half. Since there are n such positions and n pairs, every pair straddles the halves. After uniquely relabeling the second half n,...,1, the inequality is u_a<=a+1. Placing labels a=1,...,n-1 successively leaves exactly two available positions among 1,...,a+1, because the preceding a-1 labels occupy that interval. The final label has one place. This gives exactly n!2^(n-1) labeled words without overcounting.

For m=2n-1, positivity of counts forces a singleton; the preceding witness forces exactly one singleton and n-1 pairs. The lifted-good witness forces the singleton before every pair starts, hence at turn1. The first pair begins at turn2 and has sum at most m+2; every later pair has the same upper bound. But all pair positions sum to (n-1)(2n+1), exactly the sum of those upper bounds. Every bound is equality, pairing (2,2n-1),(3,2n-2),...,(n,n+1). The singleton takes its global favorite and every pair has floor m, proving sufficiency. Choosing the singleton label and the order of the pairs gives n! words.

All n>=3, both lengths, zero/singleton possibilities, profile realizability, both directions, and exact counts are covered. No computational assumption, asymptotic exception or repair is required.

## Public priority evidence and disposition

The [external trureturing issue 37493](https://github.com/the-omega-institute/trureturing/issues/37493) was created **1 December 2026 at 11:03:47 UTC**. Its body states the identical all-n two-clause result and the ordinary count/lift/position-sum derivation. The [11:08:55 UTC ordinary-proof review](https://github.com/the-omega-institute/trureturing/issues/37493#issuecomment-7309236204) explicitly supplies the pair-position criterion and explains how both classifications and counts follow. This is a mathematical public derivation, not merely a plan to seek one, and predates the local manuscript by almost three days.

A [11:40 UTC comment](https://github.com/the-omega-institute/trureturing/issues/37493#issuecomment-7309956589) additionally reports an independent Lean 4.35 rebuild. This review does not claim to have retrieved or kernel-checked those scratch files. The ordinary proof and chronology already suffice for the local novelty decision.

Accordingly the repository should retain the local manuscript and both mathematical reviews as a correct independent rediscovery, classify the original as **resolved by prior/external work**, and add **zero** to its novel-original count. The previous dated candidate and A reports are historical evidence; their pending/favorable priority notes do not override this current disposition. No claim is made about external journal peer review.
