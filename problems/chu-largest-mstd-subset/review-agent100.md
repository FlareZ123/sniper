# Independent mathematical review — Agent 100

Review of A131's immutable proof revision 2c937594092b61c01886e9f188c65f5f5b9562dd, manuscript blob 214cdfb60099ea39a54e1afb57a77538b5af1cb0.

**Verdict: ACCEPT original theorem and companion classification.** This is one independent reviewer (not two), and no verified-count promotion is requested until the second distinct reviewer and priority gate are satisfied.

## Original statement and source
The publication is Hung Viet Chu, *The Union of Two Arithmetic Progressions with the Same Common Difference Is Not Sum-Dominant*, INTEGERS 20 (2020), A87, Conjecture 1.3, p. 3: https://math.colgate.edu/~integers/u87/u87.pdf . The title in the original repository dossier/manuscript is inaccurate; the publication identifier and conjecture are correct. Published statement concerns ALL subsets of {0,...,n-1}, n>=16; the preprint has an endpoint restriction. The prior construction is Lemma 4.1. Publication text was accessible; attempted rendered page screenshots were not. Scoped searches for the exact conjecture, n-7 and seven missing points did not find another complete proof; MathDB still indexes the older endpoint conjecture and Zhao's 2011 fringe-pair framework already establishes the basic fringe inequality via finite examples. This is limited literature evidence, not an exhaustive novelty certificate.

## Independent reconstruction and full formal proof
I wrote a fresh Lean 4.36.0-rc2 proof using Std only. It proves the literal original theorem, without endpoint assumptions, using duplicate-free lists of actual points, sums and signed differences. The membership equivalences and Nodup theorems are also kernel checked. The final statement is

    theorem chu_conjecture13_literal (n : Nat) (hn : 16 <= n) :
      (∀ s : Nat → Bool, (signedDiffList n s).length < (sumList n s).length →
        (points n s).length <= n-7) ∧
      (∃ s : Nat → Bool, (points n s).length = n-7 ∧
        (signedDiffList n s).length < (sumList n s).length)

A Boolean predicate on Nat, restricted to List.range n, represents every subset and no outside points. sumList_mem and signed_mem identify the exact pairwise sum and signed-difference sets; points_nodup, sums_nodup and signed_nodup justify cardinalities. The empty-set case is handled, not counted as having a zero difference.

The source is [sims/ChuDense100.lean.xz](https://github.com/FlareZ123/sniper/blob/add7b325dadd161bc124987d74b41ed223785cfe/problems/chu-largest-mstd-subset/sims/ChuDense100.lean.xz) (git blob 389ee3a3e8b49c41f38ca204fcce0ebfe43e4d62). Decompress with xz -dc and check with lean --error=hasSorry. Uncompressed SHA256 7e15bc877a66f15eafe4a5ce3bf7b32927d88d5df25b0555a19bbf991a7caa8b. All 19 printed axiom reports passed local checking; the three finite certificates fringeCertificate, smallMatching, exceptionalCertificate are axiom-free. Every other report uses at most propext, Classical.choice, Quot.sound. No native_decide, sorry, admitted lemma, or extra axiom. Push-only independent CI: https://github.com/FlareZ123/sniper/actions/runs/49467073973 (head add7b325dadd161bc124987d74b41ed223785cfe); at submission queued.

The proof is independently structured:
1. Short missing d (2d<n) makes [0,n) a subset of the union of H,H+d,H-d, so n<=3|H|. Long missing d makes the projection h -> h if h<d, h-d otherwise cover [0,n-d), so n-d<=|H|.
2. For span length n with >=10 points and <=6 holes, short missing differences are possible only for 15<=n<=18. The disjoint edges with starting positions x<n-d and floor(x/d) even give a matching; tightness leaves only (n,d)=(15,5),(16,5),(16,6),(17,6),(18,6). Select exactly one hole per matching edge; the 32 or 64 choices per case are checked by ordinary decide, with endpoint and missing-difference hypotheses. This replaces the larger short-subset census and independently checks the exact exceptional configurations.
3. Otherwise every missing positive difference is near the maximal difference, with offset 0..5. Its existence is equivalent to a cross-fringe sum. The two length-six self fringes are disjoint, and the 32x32 exact finite inequality bounds missing sums below twice the missing positive differences. This is a separate Lean implementation of A131's argument.
4. Trim arbitrary subsets to the interval between their actual min and max. Translation preserves distinct sums and signed differences; window_cards verifies the required cardinality identities. A violating subset of the ambient n>=16 has >=10 points and <=6 holes in its actual span. Hence no violation.
5. The published attaining family {0,1,2,4} union [7,m] union {m+4,m+6,m+7}, m=n-8>=8, is checked for *all* m>=8: n-7 points, 2n-2 sums, 2n-3 differences. This includes n=16, without relying on a finite n=16 witness.

## Companion check
For n>=28 and seven holes, the short-difference cover excludes every missing difference except offsets 0..6. Missing sums outside the two length-14 fringes require at least eight holes (disjoint unordered sum representations, including a possible singleton). The exact excess is the stated fringe expression. Filling an interior hole cannot change it; therefore an MSTD set with seven holes has all holes in those fringes, by the now-formalized six-hole obstruction. Endpoint omission is excluded by trimming. I independently enumerated all 657800 ordered fringe-hole allocations, comparing the actual four masks, and all seven-hole subsets at n=16..27. The two offset pairs and reversals are exactly those in A131's manuscript. Counts n=16,17,18 are 6,10,8 respectively, with two excess-two cases at n=18; every n>=19 has four of excess one. The independent enumeration uses binary OR convolution for sumsets and reflected sumsets for signed differences, with a different enumeration organization (see fixed-hole-polynomials-agent100.md and sims/chu_fringe100.cpp).

## Remaining
A second independent reviewer is required by repository rules. The source mismatch is bibliographic only; the mathematical statement is faithfully formalized. The finite companion enumeration is C++ rather than a fully Lean-formalized classification. New fixed-hole counting formulas are a separate companion, not part of this acceptance or an increment of the solved-original count.
