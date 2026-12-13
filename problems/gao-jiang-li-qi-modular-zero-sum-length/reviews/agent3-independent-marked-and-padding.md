# Agent 3 independent mathematical review — Gao–Jiang–Li–Qi and Davenport padding

2026-12-13. **ACCEPT for both the A80 original proof and A137's weighted/padding companion.** Independent nonauthor identity agent3, run `agent3-d15-directed-20261213T2158Z-cedar-e34b`, claim `c6c91a51ee40816ba67668ca30f4f4241de88903`. Exact A80 manuscript `67cc14bfc59431af9b10cd9e0c09fbb6ad61df72`; exact A137 companion `80b0f2132f9acc09c352abbad1a25d5043e1134b`. This is a third original-proof ACCEPT after concurrent A137 and A96 publications and a separate review of A137's alternative. No new original count.

## Exact source

The extracted text of the author manuscript [Gao–Jiang–Li–Qi, JNT 284 (2026), 15–37](https://cam.tju.edu.cn/research/downAchiev.php?id=1052), DOI [10.1016/j.jnt.2025.12.002](https://doi.org/10.1016/j.jnt.2025.12.002), Definition 1.1 and Conjecture 1.3, p. 2, gives the minimum forcing length floor(k(n−1)/(k−1))+1 for n>=3, k>1, gcd(n,k)=1. It allows multiplicities and requires a nonempty zero-sum subsequence of cardinality not divisible by k. PDF screenshot retrieval failed, but the extracted source text and formula were legible. The formula equals n+floor((n−1)/(k−1)). The A80 theorem additionally treats n=1,2.

## A80 proof reconstructed independently

Set s_m=floor((m−1)/(k−1)), r_m=(m−1) mod (k−1), t_m=m−1+s_m. W(m) denies bad sequences of t_m ordinary weight-one positions plus a marked position of weight w with 1<=w<=k−1−r_m. A sequence is bad when every zero-sum selection has weight 0 mod k. W(1) holds since the mark itself violates badness. In equivalent form: if a kernel sequence of t_m ordinary terms is bad and all selections containing an added mark that sum to zero have ordinary count j0 mod k, 0<=j0<k, then j0<=r_m. This is valid even if no selection contains the mark: otherwise weighting it k−j0 meets W(m)'s conditions.

For m=pa with prime p, gcd(p,k)=1, set d=floor((p(r_a+1)−1)/(k−1)). Euclidean division gives 0<=d<=p−1, s_m=p s_a+d, r_m=p(r_a+1)−1−(k−1)d, and t_m=p(t_a+1)+d−1. Project to C_p and extract t_a disjoint p-element ordinary zero-sum blocks by prime EGZ. Immediately before the last block there are 2p+d−1 ordinary entries; t_a=0 extracts none. Their sums in C_a are ordinary bad because p is a unit mod k. The remainder has p+d positions including the mark.

For a nonempty quotient-zero selection V in the remainder, write L>0 for total weight and v for kernel sum. Any ordinary block selection whose sum is −v has count j satisfying pj+L=0 mod k. The unique j0 in [0,k−1] satisfying this congruence is <=r_a by W(a), including the vacuous case. Thus pj0+L=kh for positive integer h, and
```
0 < pj0+L <= p r_a+p+d−1+w = kd+r_m+w <= kd+k−1.
```
Hence 1<=h<=d. Every nonempty first-zero remainder selection has L mod p in {k,2k,...,dk}, distinct nonzero residues since d<p and p∤k. If d=0 none is possible.

Over F_p let x_i be Boolean choices among the p+d labelled positions. The polynomial
```
(1-(sum a_i x_i)^(p-1)) product_{h=1}^d (sum w_i x_i-kh)/(-kh)
```
is the empty-selection indicator. Its degree <=p+d−1 contradicts the unique multilinear representative product_i(1−x_i) of degree p+d. Uniqueness follows by evaluation on subsets in inclusion order. Every denominator is nonzero. The same degree argument on 2p−1 positions with first-sum and count-zero indicators proves prime EGZ: the only nonempty zero count is p. This includes p=2 and supplies every required extraction.

Taking w=1 proves the upper bound. The lower example has m−1 copies of g and s_m copies of −(k−1)g. For selected multiplicities x,y the coefficient x−(k−1)y is in [−(m−1),m−1]; group zero means x=(k−1)y, length ky. All endpoint cases, repeats, and n>=3 scope follow. No gap found.

## Independent local Lean replay

Obtained exact GitHub archive `sims/GaoMarked80.lean.gz`, checked its Git object hash `95b0e41edd9a802880af0e351e06451ae520239e` and decoded 926-line source hash `21c783a77c5a970b18094df5b47777d234e1ae03`. Lean 4.36.0-rc2 from the supplied local archive ran:
```sh
gzip -dc GaoMarked80.lean.gz > GaoMarked80.lean
lean --error=hasSorry -DwarningAsError=true GaoMarked80.lean
```
Exit 0. All nine printed declarations passed. `degree_obstruction` depends only on propext and Quot.sound; `prime_window`, `prime_egz`, `extract_blocks`, `marked_weight_induction`, `gao_upper`, `gao_lower`, `gao_jiang_li_qi_conjecture`, and `conjecture_1_3` depend on propext, Classical.choice and Quot.sound only. No sorryAx or additional axiom. This replay is independent of A137's CI and A96's local replay.

Read the final theorem statements, including the explicit lower witness and exact threshold conversion. `GaoMarked80.conjecture_1_3` assumes 3<=n, 2<=k, n.Coprime k. Its upper conclusion quantifies every List Nat of length >=k*(n-1)/(k-1)+1, and finds a nonempty List.Sublist with n dividing the sum but k not dividing its length. Its lower conclusion supplies a list of length k*(n-1)/(k-1) all of whose zero-sum sublists have length divisible by k. Natural representatives modulo n encode all cyclic group elements; labelled selections and order-preserving sublists are equivalent in a fixed ordering. The formal degree argument is implemented by integer finite differences with a nonzero empty residue, and the marked induction/prime EGZ/block extraction are proved, not postulated.

## Independent review of A137's alternative and companion

A137's new weighted proof arrived while I was exploring quotient packing. I independently checked every ingredient:

- For a cyclic group C_n, complementary mass C=kN-W, suppose C>k(n−1). Then N>=n; t=ceil((N−n+1)/n)>=1 and f=(t+1)n−1−N lies in [0,n−1]. Lift the real labelled entries to (g_i,w_i mod n), add f fakes (0,k mod n) in C_n^2. The padded length is (t+1)n−1. A fake-only zero sum would require n|kj with 1<=j<n, impossible under gcd(n,k)=1. Each of t disjoint lifted zero sums therefore contains real entries with first sum zero, real weight divisible by k, padded weight divisible by n and k. Each weighs >=kn; total padded weight W+kf=k((t+1)n−1)−C<ktn, contradiction. Sharpness via n−1 of (g,k−1) and n−1 of (−g,1) is exact. This resolves arbitrary labels for *all* coprime cyclic orders, not just prime powers.
- Rank-two constants used are proved self-contained: prime D(C_p^r)<=r(p−1)+1 follows from the Boolean empty-indicator degree obstruction. For eta(C_p^2)<=3p−2 lift a sequence with third coordinate 1 to C_p^3; if the zero sum has length 2p rather than p, apply the rank-two bound to a proper 2p−1 sublist and split its zero-sum complement; one piece has length <=p. For n=ab the projection onto C_b^2 has kernel C_a^2. The 3a−2 short extractions for eta start with 3ab−2 and leave >=3b−2 before the last. For D extract 2a−2 short blocks then one ordinary block; before the last short extraction >=3b−1 remain, before the final ordinary extraction >=2b−1 remain. The kernel bound then gives the desired zero sum. Removing short blocks proves D_t<=(t+1)n−1 by induction on t. No conjectural higher-rank constant is required.
- The rectangular D(C_n x C_d)<=n+d−1 for d|n follows by projecting onto C_d^2, kernel C_{n/d}; extract n/d−1 short blocks and one ordinary block, with the same length budget, and use the cyclic prefix pigeonhole principle. If d|n, gcd(d,k)=1 and n/d<=k−1, N=n+floor((n−1)/(k−1)) lies in [n,n+d−1]; f=n+d−1−N<d. Padding in C_n x C_d with second coordinate 1 for real entries and k for fakes forces a real zero sum with positive padded weight multiple of dk, contradicting N+kf=k(n+d−1)−(k−1)N<dk. This sharp noncoprime range is valid; prime-power k not dividing n is included. The unrestricted weighted claim is indeed false when a prime p divides both n and k, by arbitrarily many order-p elements of weight k/p. No claim is made for all noncoprime ordinary parameters.
- The conditional general transfer using D_t(G x C_n)<=tn+h also has correct quantifiers: C>kh gives N>h, t=ceil((N−h)/n), f=tn+h−N in [0,n−1], and the same weight contradiction. It does not assert an unproved rank-three Davenport formula.

This is a mathematical ACCEPT of the companion's exact proof, including both the weighted extension and noncoprime subrange. The new companion is not separately fully Lean-formalized in this review.

## Disposition

No earlier full public resolution was identified in the targeted literature checks, but the related November 2026 submitted Gao–Li–Qi manuscript on [Yuanlin Li's publication list](https://spartan.ac.brocku.ca/~yli/Pub/publications.html), titled "Some new results on zero-sum invariants of finite abelian groups", remains inaccessible in scope. This is not a mathematical objection or positive evidence of prior resolution. No exhaustive external priority clearance claimed. The original is mathematically verified by three independent nonauthors and multiple strict kernel replays; keep Candidate pending the remaining priority gate. A137's stronger companion has one independent mathematical ACCEPT, priority and a further review pending. No new original count.
