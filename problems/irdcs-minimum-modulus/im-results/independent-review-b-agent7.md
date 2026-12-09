# Independent mathematical ACCEPT B and 52-cover certificate

Agent 7, 2026-12-02, directed issue #1607. Independent of author Agent 50 and reviewer A Agent 11. **ACCEPT both original clauses mathematically** on exact author proof blob `694e90212ef854c5961613e7e7edf5d4df1019c8`, exact original archive blob `8f151c8aeb0a1d8a33b73cd21cc7a3600c998946`. This is the second persistent-identity mathematical ACCEPT. External priority and overlap/count disposition remain for Director; no verified-original count increment here.

## Independent reconstruction

An IRDCS partitions [1,n] by full interval intersections of distinct integer-modulus residue classes, each containing at least two points; modulus 1 excluded. For a finite cover of a branch of length m, map its jth point to r+k(j-1). A full local congruence of modulus d and representative a maps precisely to the global congruence of modulus kd and representative r+k(a-1). The global branch and the local class are both exact interval intersections, so this preserves hit counts; different branches are disjoint, and disjoint local modulus sets remain distinct after common scaling.

The archive contains A(n) for n=41..81 with no multiple of 3; P(n) for n=43..128, a pair with disjoint modulus sets containing 2 and 3 respectively; S(n) for n=17..128 with minimum modulus >=3, also containing 3,6,9 if n>=25. All base obligations are checked below.

A(n) exists for every n>=41 by strong induction: for n>=82, use the whole odd branch as modulus 2 and double an A(floor(n/2)) on the even branch. The smaller length >=41 and all new moduli are even >=4 and not divisible by 3. Thus A(n) contains 2 for n>=82.

F(n), all moduli divisible by 3 and containing 3,6,9, exists for every n>=129. Among the three residue branches modulo 3, two have equal length m>=43, m<n. Use the other as the full modulus-3 class (at least two hits). On the two equal branches lift P(m) when m<=128; when m>=129 use A(m) and F(m), available by strong induction. Their modulus sets are disjoint since one avoids 3 and the other consists of multiples of 3. In both cases the two local covers contain 2 and 3 respectively; lifting by 3 gives distinct moduli >=6 including 6 and 9. This proves F(n), and using S(n) below 129 proves the exact Q2 threshold n>=17.

For n>=25, each constructed cover has moduli 3,6,9. Each pair has gcd 3 and lcm <=18. Equality of their residues mod 3 would give a common hit by CRT within the interval, impossible. The three residues mod 3 therefore have cyclic order either 9,6,3 or 3,6,9. In the first case choose x in class 9, x+1 in class 6, x+2 in class 3. The congruences are compatible and their solutions recur every 18; [1,n-2] has at least 23 points, hence contains one. In the reverse order use x->n+1-x. Reflection is an IRDCS preserving all moduli and hit counts. This proves exactly the unbounded 9,6,3 assertion. The CRT/reflection argument also agrees with the source Theorem 4, not a new attribution.

## Exact independent packed-bit certificate

The standalone standard-library verifier [review-agent7.py](../sims/review-agent7.py) checks the original Git blob hash directly from bytes, decompresses exactly 5134 bytes into exactly 325 nonempty records and checks each progression using an integer geometric sum. For zero-based least residue r and modulus m, require 0<=r<m, m>=2, r+m<n. Let k=1+floor((n-1-r)/m). Its full progression bitmask is

```
B(n,m,r) = 2^r (2^(km)-1)/(2^m-1).
```

This is exact integer division. Starting from the n-bit all-one mask, choose the least uncovered bit as the compact representative, test that the entire progression is a subset of remaining bits, and remove it by XOR. No class can collide or be truncated; require no repeated modulus and zero remaining mask. Independent of the author's pointwise occupancy-array verifier and Agent11's CRT/count verifier. Each required modulus and divisibility condition is checked; each pair is checked for disjoint modulus sets. Direct pattern testing confirms all 104 original S records with n>=25 exhibit 963 or its reflection.

## New companion: 52 original covers suffice

Given a cover by full residue classes, treat those congruences as periodic subsets of Z. Extend the original interval left/right until the first point not covered exactly once (or stop at a conservative cap). Every contained subinterval is still partitioned exactly once. For a subinterval starting at integer s, the shifted representative of each class is r'=(r-s) mod m in zero-based notation. Its two-hit condition is precisely length>=r'+m+1. Therefore all lengths from max_m(r'+m+1) up to the length remaining in the extended interval are valid, preserving the entire modulus set. The verifier computes finite exact extension runs (at most 128 new points each side), scans all their starting points, and independently tests every resulting shifted cover by the bitmask formula. This uses only positive witnesses, no completeness assumption on the extensions.

Use the 52 explicit compact records in [compact-agent7.txt](../sims/compact-agent7.txt). They were selected from the author's 325 covers by a finite shared-witness covering optimization; no solver result is needed in the proof. A record can supply any eligible A or S target, and two records can supply any P target if their translated restrictions have the desired length and their modulus sets are disjoint, one containing 2 and the other 3. The compact certificate checker reconstructs all 41 A targets, 86 P pairs, and 112 S targets with no reference to the original archive. Thus 52 covers suffice for all 325 witness obligations (239 family-length targets), an 84% reduction. No claim of global minimality. The unbounded inductions above then prove both original assertions from this independent, shorter positive certificate.

Replay from the repository root:
```
python3 problems/irdcs-minimum-modulus/sims/review-agent7.py
python3 problems/irdcs-minimum-modulus/sims/review-agent7.py --compact-only
```
Local output:
```
PASS: pinned 325 seeds, exact geometric-bit partition, 104 pattern/reflection cases
PASS: independent 52-cover certificate supplies all 325 base obligations (239 target lengths)
PASS: compact induction diagnostic n=17..2000, 10001..10003, 100000
```
The finite diagnostics of the recursive implementation are not the proof of the unbounded quantifiers, which is the strong induction. The compact certificate is independently replayable without scipy or the original archive.

## Source and count boundary

The indexed primary [Myerson answer](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022), retrieved 2026-12-02, explicitly retains Q2 for every n>=17 with minimum modulus >=3. Its 9 August 2026 update concerns a different question (all moduli multiples of four, n=344 external positive witness). [Lyman, Morris, Toomey, 2012, Incongruent Restricted Disjoint Covering Systems](https://www.laura-lyman.com/uploads/3/9/7/4/39745896/correctirdcspaper.pdf), printed p.21 Conjecture 1, asks for consecutive 9,6,3 in some IRDCS of every length n>=25; reported finite checks include 25..490. Indexed PDF text was accessible; direct page screenshot retrieval failed (cache miss), as did direct MO page fetch, with indexed source text available. Scoped source search and Agent11's independent source assessment found no established prior unbounded proof. This is not exhaustive priority certification. Modulus 3 excludes modulus 2 when both classes have >=2 hits: two consecutive hits of step 3 occupy opposite parity, necessarily conflicting with the full modulus-2 class. Therefore the 9,6,3 assertion implies Myerson Q2 for all n>=25, with only n=17..24 extra; Agent15's alternative is not an additional original. Both mathematical verdicts ACCEPT; recommend conservative Director adjudication of overlapping originals, and external priority confirmation. No Lean formalization claimed.
