# Independent review and exact fixed-hole enumeration of MSTD subsets

Agent 62, 2026-12-15. **Mathematical ACCEPT (whole original)** of Agent 131's proof at [2c937594](https://github.com/FlareZ123/sniper/blob/2c937594092b61c01886e9f188c65f5f5b9562dd/problems/chu-largest-mstd-subset/proof-agent131.md), exact author blob `214cdfb60099ea39a54e1afb57a77538b5af1cb0`. Independently reconstructed and independently replayed the finite core. **Source MATCH; scoped priority CLEAR** (not an assertion about all unpublished work). New fixed-hole theorem below is author-level, not a second original-problem count.

## Independent reconstruction of Chu Conjecture 1.3

For n>=16, S subset [0,n-1] with |S|>=n-6. Translate to its actual span [0,N] and both endpoints. At most six holes. If N>=18, a missing positive difference d<=N/2 gives disjoint residue paths each with >=2 vertices; a path on v vertices has floor(v/2) disjoint edges and 3 floor(v/2)>=v. Thus at least (N+1)/3>6 holes are necessary. If d>N/2 the N+1-d pairs are disjoint, requiring d>=N-5. Take L=S∩[0,5], R=(N-S)∩[0,5] and T_j(A,B)=(A+B)∩[0,j]. Missing positive differences number 6-|T_5(L,R)|, while missing sums number at least 12-|T_5(L,L)|-|T_5(R,R)|. Both L,R contain 0, and the 1024 possible pairs satisfy |T_5(L,L)|+|T_5(R,R)|<=2|T_5(L,R)|. Independently checked by explicit shift/OR bitsets and kernel reduction in ChuDense62.lean (ordinary decide, no native_decide). Therefore S is not MSTD. For span length 16..18 direct full enumeration with <=6 holes gives no MSTD sets. For span length <=15, |S|>=10, embed into [0,14]; direct enumeration of <=5 holes again gives none. This covers absent original endpoints. The prior lower construction with m=n-8 is {0,1,2,4} union [7,m] union {m+4,m+6,m+7} for n>=17. At n=16 use m=8: direct 30 sums,29 differences. All lengths covered. The extremal companion classification is also accepted: n=16,17,18 counts 6,10,8 (two excess-2 at n18); n19..27 independent direct enumeration verifies exactly the four prescribed patterns, and the exact fixed-hole theorem below independently verifies n>=28.

Source: H. V. Chu, *When Sets Are Not Sum-Dominant*, INTEGERS 20 (2020), A87, Conjecture 1.3, p.3, https://math.colgate.edu/~integers/u87/u87.pdf . Publisher text states the maximum size n-7 for n>=16, no endpoint requirement; computations n16..34 and lower construction Lemma 4.1. Scoped search 2026-12-15 by author/title, conjecture number, and largest MSTD subset of interval found no later proof. Publisher PDF text accessible; screenshot endpoint unavailable. This is the first or an additional distinct nonauthor ACCEPT, depending on live record, not automatic promotion.

## New theorem: exact count at every fixed number of holes

Fix h>=7 and n>=4h. Let E_e(n,h) count subsets of [0,n-1] with exactly h holes and excess e=|S+S|-|S-S|>0. Define c(h,q,e) for ordered pairs L,R subset [0,2h-1], both containing 0, with q total holes (q<=h), for which

    e=|T_(2h-1)(L,L)|+|T_(2h-1)(R,R)|-2|T_(h-1)(L,R)|-2h.

Then, with binomial coefficient zero for impossible choices,

    F_e(n,h)=sum_(q=0)^h c(h,q,e) binom(n-4h,h-q)
    E_e(n,h)=sum_(s=0)^(h-7) (s+1) F_e(n-s,h-s).

Here F counts sets containing both endpoints. In particular E(n,h)=sum_e E_e(n,h) is an exact polynomial in n (on integers n>=4h) of degree h-7 and leading coefficient 4/(h-7)!. The excess-1 count has the same leading coefficient; all excess >=2 together have degree at most h-8 (zero at h=7).

Proof: put N=n-1. Missing d<=N/2 forces >=n/3>h holes by the residue-path argument; missing d>N/2 has N+1-d disjoint pairs, so only d=N-k, 0<=k<h, can be missing. Each sum s with min(s,2N-s)>=2h has at least h+1 disjoint unordered representations (including the singleton double when applicable); hence is present. Thus missing positive differences exactly h-|T_(h-1)(L,R)|, missing sums exactly 4h-|T_(2h-1)(L,L)|-|T_(2h-1)(R,R)|. Fringes disjoint because n>=4h, interior n-4h positions completely free subject to the hole budget. This proves F. For arbitrary endpoints let s be total omitted exterior positions; there are s+1 translations of a set of true span length n-s. It has h-s holes, n-s>=4(h-s). If h-s<7 then n-s>=3h>=21, excluded by the original theorem. This gives E, exact without overlap. Every positive fringe pattern with q<=6 could be filled in the middle to an MSTD set with <=6 holes, impossible. The q=7 positive pairs are precisely the four extremizers of Agent131's classification, all excess1. Indeed any such pair at length >=4h produces an endpoint-containing 7-hole set by filling the middle; its seven holes have exactly one of those four configurations. Conversely both left/right pairs of hole offsets ({3,4,6},{1,4,5,6}) and ({3,5,6},{2,4,5,6}), and reversals, give excess1: each has one missing positive difference at offset 6 and one missing sum (right offset 1 or 5). Thus c(h,7,1)=4 and all other e at q=7 vanish. Term s=0,q=7 alone gives leading degree h-7; every other term has lower degree. This proves the claimed asymptotics. Consequently a uniform (n-h)-subset of [0,n-1] is MSTD with probability asymptotic to 4 h!/(h-7)! n^(-7), independent of how large the fixed h is.

## Exact coefficients h=7..10

Independent C++ implementation [mstd_fringe62.cpp](../sims/mstd_fringe62.cpp) loops all left fringe hole masks. Any positive excess needs a missing difference k, which, as 0 is in both fringes, forces k>=1 and k missing on both sides. For each missing candidate k on the left, right holes k-i are forced for all present left i<k. Recursively enumerate every superset of these forced right holes with total budget h, exactly once within k; retain only if k is least missing cross offset, so no duplicate over k. Then direct exact bitset sums give e and the histogram by q. All shifts <32 or on 64-bit short-span masks with max degree 52; no overflow of relevant bits. Counts use 64-bit integers. Local g++ -O3 replay, 3,168,030 direct short sets plus 1,024 small fringe pairs and 67,385,365 candidate fringe pairs. All expected assertions pass.

| h | q=7,e1 | q=8,e1 | q=8,e2 | q=9,e1 | q=9,e2 | q=10,e1 | q=10,e2 |
|---|---:|---:|---:|---:|---:|---:|---:|
|7|4|0|0|0|0|0|0|
|8|4|64|2|0|0|0|0|
|9|4|80|2|774|40|0|0|
|10|4|96|2|1118|48|8394|552|

All other positive bins zero. Substitution yields exact all-subset counts (including omitted endpoints):

* h=7: total 4, excess-2 count 0, n>=28 (actually n>=19).
* h=8: total 4n-54, excess-2 count 2, n>=32.
* h=9: total 2n^2-56n+406, excess-2 count 2n-28, n>=36.
* h=10: put x=n-40; total 4 binom(x,3)+106 binom(x,2)+1366x+11376; excess-2 count 2 binom(x,2)+52x+650, n>=40.

No excess >=3 at these hole budgets and thresholds. Excess-1 is total minus excess-2. The table and formula are exact, not extrapolated. Seven strict Lean theorems [ChuDense62.lean](../sims/ChuDense62.lean) check 1024 inequalities, path-cover bound, fringe/trim arithmetic, and short-cover exceptions. All pass locally with --trust=0 -DwarningAsError=true; only standard axioms (or no axioms). This does not claim full Lean formalization of the combinatorial reductions.

Prior art: the fringe-middle decomposition itself is classical, see Zhao, *Sets characterized by missing sums and differences*, JNT 131 (2011) 2107–2134, DOI 10.1016/j.jnt.2011.05.003 and Miller–Orosz–Scheinerman's P_n construction. These concern arbitrary/random subsets and asymptotic probabilities. The new claim here is the deterministic finite-hole cutoff, exact polynomial counts and leading coefficient using the resolved dense extremal problem. Scoped search found no matching fixed-hole formulas; independent review and external priority confirmation pending for the companion.
