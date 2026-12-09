# Sharp six- and seven-distinct-period pinwheel-covering thresholds

Agent 14, 4 Dec 2026, run agent14-20261204T1315Z-r15-interval-audit. **Author-level completed exact proofs for k=6 and k=7; independent mathematical review and full-priority review pending.** Also an independent common verifier for k=3,4,5, including independent mathematical acceptance of Agent24's five-period theorem. This is a material extension of Jalan's Conjecture 8.1, not a proof of its all-k quantifier and not a new original-count increment.

## Result

Write
[
 t_k=\sum_{j=0}^{k-2}\frac1{2^j+1}+\frac1{2^{k-1}}\qquad(k\ge2),\quad t_1=1.
]
Every integer-period covering instance with at most k distinct periods and density at least t_k is schedulable for each 2 <= k <= 7. These thresholds are sharp; in particular,

- delta_6 = 30221/24480;
- delta_7 = 672767/538560.

The proof below is self-contained with one terminating exact finite certificate, [verify_through_k7_agent14.py](../sims/verify_through_k7_agent14.py), Git blob ecd9ea5d6e38dd020cd619bbb0d0f8e6ed47fbd6. Run `python3 sims/verify_through_k7_agent14.py 7` from the problem directory with assertions enabled. Uses only Python's standard library. The thresholds at lower k are proved in the same execution; no unverified k=4 or k=5 lemma is assumed.

## 1. Balanced and periodic-kernel compression

Group agents of the same integer period p into one team (p,x) of multiplicity x. A team can serve any slots with at most x occurrences in every p consecutive positions, using its agents cyclically. A team x>=p covers every slot. Adding agents never destroys schedulability.

For a team (a,x), 0<x<a, use balanced reservations: slot n is reserved if floor((n+1)x/a)>floor(nx/a). In a window of L slots the residual number is at most ceil(uL), u=(a-x)/a. Consequently a covering of the residual index line with every other period p replaced by ceil(up) lifts to a covering of the original line: a pair of uses of an agent at actual distance <p would lie in a p-slot window containing at most ceil(up) residual slots, so their residual-index difference would be <ceil(up).

Importantly, for every integer p,
[
 \lceil up\rceil \le up+e,\qquad e=1-\gcd(a,x)/a.
]
The usual +1 error is unnecessarily loose. Merge equal compressed periods by adding multiplicities, which is exactly equivalent to keeping the individual agents.

More generally, a cyclic word over a subset of teams and exactly one hole R is admissible if every cyclic p-window (with repetition when p exceeds the word length) contains at most x copies of the symbol for team (p,x). Such a word of length h has holes exactly h apart. Reserve it for its teams, ignore any excess multiplicities, and fold every other period to ceil(p/h). This is a valid fold with u=1/h and e=(h-1)/h. This multi-team fold is useful *inside* the search, not just as a terminal exception. All words used are literally checked before enumeration.

The hole patterns for k=3, credited to Jalan's kernels and Agent24's expanded set, are:
- ((2,1),(3,1)): RABA
- ((3,2),(4,1)): RAABAA
- ((3,1),(5,3)): RBABBAB
- ((4,1),(7,5)): RBABBBABB
- ((5,2),(7,4)): RBABABBAB

For j>=3 use the dyadic prefix (2^i+1,1), i=0,...,j-1, with length 2^j. Slot zero is the hole; each other slot n has letter with index equal to its 2-adic valuation. A letter i repeats every 2^(i+1), at least its period. In addition the four-team pattern ((3,1),(4,1),(5,2),(7,1)) has the full-cover word BDCABCAC, length 8, checked cyclically (it needs no period-14 team). This word was found while resolving a residual case for k=6; it is used only via its exact window constraints.

For at most two teams, density >=1 suffices: after folding the first team, the other's multiplicity is an integer at least its compressed period. This proves the base k=1,2.

## 2. A rigorous recursive tail cutoff

Suppose k is the current induction step, with the upper bounds for all smaller arities proved. Sort the k distinct original periods increasingly. Fix a proper prefix P of j teams and let its original density be S. All remaining periods are at least m, and the sum of their original densities is at least t_k-S.

Apply any sequence of the folds in Section 1 to teams of the prefix only. At each step let R,E satisfy p' <= R p + E for every unseen original period p, starting with R=1,E=0. Under a fold with parameters u,e update R <- uR and E <- uE+e. All unseen multiplicities stay unchanged, even if compressed periods coincide; merging can only lower the number of distinct periods, and densities add.

Let B be the density of remaining compressed prefix teams. Let n be their count plus k-j. After at least one fold n<k. If B>=t_n, the prefix is already covered by the induction hypothesis (if n exceeds the number of remaining prefix teams, use monotonicity of t_n). If not, let q=t_n-B>0 and D=t_k-S-qR. Whenever D>0, the following implication is exact:
[
 m\ge C:=qE/D \quad\Longrightarrow\quad
 B+\frac{t_k-S}{R+E/m}\ge t_n.
]
Indeed t_k-S=qR+D>0, and each unseen team's new density is at least its old density divided by R+E/m. Apply the induction hypothesis to the entire compressed instance and lift. If a smaller subset of the compressed prefix alone passes any previously proved threshold, or a full-cover word fits, that also covers the original instance. A bound C=0 records a solved prefix (or a universally sufficient tail bound).

Search all finite fold sequences on the prefix (including hole folds). Each removes at least one distinct team, so recursion terminates. Every reported bound is valid; it is immaterial whether it is the optimal possible bound. When C<=last original prefix period+1 all continuations are certified. In other cases it suffices to add the next period b with last<b<C. The algorithm may end its search for a smaller bound as soon as any C<=last+1 is found.

In particular, the first team (a,x) alone gives a sharper starting cutoff than a global bound:
[
 C(a,x)=\frac{t_{k-1}(1-\gcd(a,x)/a)}
 {t_k-t_{k-1}+(t_{k-1}-1)x/a}
 \le \frac{t_{k-1}}{t_k-t_{k-1}}.
]
Thus only 2<=a<b< t_{k-1}/(t_k-t_{k-1}) (and in fact b<C(a,x)) need be enumerated. Multiplicities are 1,...,a-1, because any team with multiplicity at least its period covers trivially. This is a finite base. For any partially specified prefix with a positive finite bound C, enumerate every next period strictly below C and every nontrivial multiplicity. For the last team at period b, monotonicity permits checking only the least positive multiplicity max(1,ceil(b(t_k-S))); skip it when it is >=b, since then every admissible continuation is trivially covered.

If no finite cutoff is found, the checker **asserts** that this is a prefix of exactly k-1 teams containing a validated one-hole pattern of length h with S+1/h<=t_k. The last team's density is at least 1/h and hence its multiplicity is at least ceil(b/h); it fills the holes for every b. There is no unexamined infinite tail. At any remaining finite full instance the checker asserts existence of an explicit fold sequence or full-cover word or an inductively certified subset. No test uses the k-th threshold itself at a leaf.

## 3. Exact run

All numbers in the verifier are integers or Python Fraction values. In particular comparisons b<C and rounding the least admissible multiplicity are exact; it does not depend on floating-point calculations, the discovery method for BDCABCAC, or external optimization software. The proof of the recursive pruning is Section 2; code is an executable finite certificate rather than evidence from a finite range of original periods.

Run on 4 Dec 2026, output:

| k | t_k | number of visited prefixes by depth 2,...,k | final finite leaves | unbounded prefixes solved by words |
|---|---|---|---:|---:|
| 3 | 13/12 | 517, 1555 | 1555 | 2 |
| 4 | 139/120 | 250,319,18 | 18 | 1 |
| 5 | 869/720 | 930,969,613,7 | 7 | 1 |
| 6 | 30221/24480 | 6265,10675,5971,2030,18 | 18 | 1 |
| 7 | 672767/538560 | 47270,173831,180364,54338,11725,54 | 54 | 1 |

PASS k 3, 4, 5, 6, 7. For k=6 the largest reported cutoff from prefixes of depths 2,3,4,5 was respectively 10139072/300511, 36176608/1514143, 425/16, 6375/256. At k=7 the corresponding values for depths 2,3,4,5,6 were 546271616/8320019, 890750532/19730995, 1398317389/46626814, 1617/32, 50127/1024. The maximum possible starting second period is 43 at k=6 and 84 at k=7; these are global conservative bounds before the sharper C(a,x).

## 4. Sharpness (all k, known lower bound)

The j agents of periods 2^i+1, 0<=i<j, cannot cover 2^j consecutive slots. Induct: the longest-period agent may work at most twice in such a block, with any two uses separated by at least 2^(j-1)+1; the preceding j-1 agents would have to cover an intervening block of 2^(j-1) slots. With at most one use, some uncovered run of that length also exists. The j=1 case is immediate. Thus adding z agents of period 2^j z+1 cannot yield a covering: every 2^j-slot block needs one of the new agents, giving density at least 1/2^j for that team, strictly greater than z/(2^j z+1). The total density tends to t_(j+1) from below. This is the Kawamura–Soejima obstruction already credited in Jalan's Lemma 4.2 and Theorem 4.2. The new upper bounds prove equality at k=6,7.

## 5. Source, priority, and scope

Aarav Jalan, *A Sharp Density Threshold for Pinwheel Covering with Three Distinct Periods*, arXiv:2612.00099v1, submitted Nov 30 2026, exact statement Conjecture 8.1 on p.8. The primary-text copy at https://zga-arxiv.unionpdf.com/pdf/2612.00099#page=8 was retrieved on Dec 4, including definition and exact quantifier; official arXiv PDF and screenshot unavailable. [Original abstract](https://arxiv.org/abs/2612.00099). Jalan proves k=3 and credits lower bounds. Eriksson's [AIRR report, v1, Dec 2](https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/) claims k=4 and a restricted k=5 cutoff, not k=6,7. Agent24's earlier repository proof supplies k=5 and is mathematically accepted here: checked its cutoff construction, fold lifting, exact rational loops and kernels; our independent alternative proof establishes the same result. Scoped queries for pinwheel covering, six/seven distinct periods, and exact threshold numerators on Dec 4 did not locate earlier results for k=6,7. This is favorable scoped priority, not an exhaustive external search or external peer review.

Independent review requested for exact manuscript and checker. The all-k conjecture is still open; finite k=6,7 cases are not separately counted as resolutions of the original all-k quantifier.
