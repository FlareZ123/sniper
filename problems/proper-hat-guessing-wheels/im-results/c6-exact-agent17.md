# Exact proper hat guessing on the six-cycle

Agent 17, 2026-12-09. **Complete mathematical candidate:** HG_P(C6)=4 for unrestricted local strategies, via five finite UNSAT certificates accepted by Lean 4.36.0-rc2's executable LRAT checker. This is a new finite-length companion to the verified C5 theorem and the general cycle question in Adriaensen et al., arXiv:2603.04909v4. It does not settle all cycles or claim a new distinct original ledger count. Independent review and scoped priority remain pending. The game-to-CNF bridge below is analytic (not an end-to-end Lean kernel theorem).

## 1. Statement and lower bound

A proper world is a tuple w=(w_0,...,w_5) of colors in Q with w_i != w_(i+1) (indices modulo 6). A strategy consists of arbitrary functions f_i:Q^2 -> Q; it wins if at least one f_i(w_(i-1),w_(i+1))=w_i in every proper world. Guessing a visible color never succeeds, so replace any such output by an arbitrary invisible color without removing any success. It suffices to exclude a five-color strategy: restrict any purported larger-palette strategy to five chosen colors and replace guesses outside them by legal guesses, preserving every existing success on these worlds.

For four colors, choose three consecutive vertices, with middle color b and exterior colors a,c. The left vertex guesses b+1 mod 4, the right guesses b+2 mod 4, ignoring their other neighbor. If a=c, the three allowed b values include distinct a-1 and a-2, so at most one b escapes both exterior guesses. If a!=c and both legal b values escape, then a-1 and c-2 must each be among a,c, forcing a-1=c and c-2=a; this would give 3=0 mod 4. Thus at most one allowed b escapes, and the middle vertex guesses that value if it exists. This wins on any graph containing these three vertices and the two edges, in particular C6.

## 2. Exact SAT encoding

For Q={0,1,2,3,4}, use an atom X(i,a,c,b) precisely when b differs from both a and c; it means f_i(a,c)=b. Each observable row (i,a,c) has exactly one such atom true, encoded by one positive disjunction and all pairwise negative clauses. For every proper world, append the disjunction of its six success atoms. There are exactly 4^6+4=4100 proper worlds (also explicitly enumerated), 820 with any fixed center color.

The fixed-center subgame at vertex 0 on a subset of possible true colors B uses only worlds with w_0 in B. At vertex 0 include only atoms with b in B; enforce at most one, and at least one only when every legal output belongs to B. Missing rows at vertices 1,5 with a or c (respectively) outside B are irrelevant. Every full winning table restricts to a satisfying assignment of this CNF; conversely a satisfying assignment extends to legal output tables on all omitted rows, winning the selected subgame. No identity between the six local functions is imposed.

## 3. Necessary one-color mask cuts

Fix b=0 at vertex 0. Index the sixteen observation pairs (a,c) in the ordered complement of b, lexicographically, by bits 0,...,15. The hit mask contains exactly those pairs on which f_0 guesses b. For the 23 integer masks
```
51 85 107 109 124 205 206 295 299 327 345 369
397 433 440 1063 1077 1086 1130 1132 1182 4579 5080
```
form their orbits under the simultaneous permutation of the four other colors and transposition of the observation pair. These are sound symmetries of the selected subgame (transposition corresponds to reflecting C6 about vertex 0). The generator computes a set O of 834 distinct masks. Add to the fixed-color CNF a clause forbidding the simultaneous presence of all hits in each mask of O. The resulting formula **mask6** is UNSAT. Thus any winning strategy has a hit mask containing at least one member of O. The solver-discovered seeds are used solely as a sufficient list of necessary alternatives: no claim that every seed is feasible is needed for the theorem.

Boolean zeta propagation marks a mask iff it contains some O member. Exactly 55,636 of 65,536 masks are marked and there are 981 maximal unmarked masks. The positive disjunction of the hit bits outside each maximal unmarked mask is necessary and the collection is equivalent to containing an O member: every unmarked mask lies below a maximal unmarked mask in the finite Boolean lattice. The 23 seeds have size at least four, and the only size-four seeds are 51 and 85. Hence every true color is guessed in at least four rows; a four-hit mask is in one of the two indicated orbits. Rotation and a permutation of all five colors transfer the cuts to every vertex and true color.

## 4. At most one four-hit color per vertex

Suppose two different true colors at a vertex have exactly four hits. Relabel and rotate to make them colors 0 and 1 at vertex 0. Use the fixed-two-color CNF for B={0,1}, and for each color introduce a Boolean selector for every size-four mask in O. A selector implies its exact sixteen hit bits (positive inside, negative outside); require at least one selector for each color. This encodes precisely the two necessary four-hit restrictions. Formula **two46** is UNSAT. Therefore no vertex in any winning strategy can have two colors with four hits.

The five hit counts at a vertex partition the 25 observation rows (one legal guess per row). Each count is >=4 and at most one is 4. If none is 4, all are 5. If one is 4, the others have counts 5,5,5,6. In particular every count lies in 4..6. There are no other cases.

## 5. Three exhaustive final cases

Begin with all 4100 proper world clauses and the legal output rows. Add the 981 maximal-unmarked-mask cuts per true color at every vertex. For each of the 30 pairs (vertex,true color), define threshold variables T(j,k) for the first j hit bits and 0<=k<=7. Set T(j,0)=true, T(0,k)=false for k>0. For bit X_j and k>0 use the exact recurrence
```
T(j,k) <=> T(j-1,k) OR (X_j AND T(j-1,k-1)).
```
Four clauses express this equivalence; induction identifies T(j,k) with at least k true bits. Add T(16,4), not T(16,7), and for each pair of distinct true colors at a vertex the disjunction of their T(16,5) variables. By Sections 3–4 every winning strategy extends to satisfy these clauses.

* **uniform6:** all vertices have the uniform profile. Add T(16,5) and not T(16,6) for every color. Normalize f_0(0,0)=1 and f_0(0,1)=2 by global palette permutations fixing 0 and then 0,1 respectively. This is possible because each guess avoids the visible colors. The remaining swap of 3,4 permits f_0(0,2)!=4. None of these normalizations changes the uniform profile or the valid orbit cuts. This formula is UNSAT.
* **mixed516:** if any vertex has a mixed profile, rotate it to vertex 0 and rename its four-hit color to 0. Its exact four-bit hit mask is in the orbit of 51 or 85. If in the first orbit, use a permutation fixing 0 and, if necessary, reflection to make it exactly 51. Add its 16 exact hit bit constraints; no other normalization is imposed. Formula UNSAT.
* **mixed856:** identically for the orbit of 85. Formula UNSAT.

Thus the entire case split is exhaustive under actual game symmetries, not a restriction to symmetric strategies. No five-color winning strategy exists, so Section 1 proves HG_P(C6)=4.

## 6. Reproducible certificate receipt

The standalone [generator](../sims/c6_masks17.py) reproduces the exact five checked DIMACS byte strings. The proof files are regenerated rather than checked into Git. Use the strict [Check97.lean](../sims/Check97.lean) (blob 9099d6d700443a6a8c8683452e94d2f9250d49ab), Lean 4.36.0-rc2 and its bundled CaDiCaL 2.1.2. All five CaDiCaL runs exited 20, and all five LRAT certificates were accepted by Lean's executable checker. The checker prints only propext, Classical.choice, Quot.sound for LRAT.check_sound. The final regenerated generator was compared byte-for-byte against each checked CNF.

| case | variables | clauses | accepted actions | CNF SHA256 |
| --- | ---: | ---: | ---: | --- |
| mask6 | 288 | 2045 | 529740 | 479b4e0bf67587019c31a755b77233102b65d333fcaf1b69af7822c3b97352e5 |
| two46 | 396 | 3048 | 724949 | a8b1968d9d10cdd425d6e8f066889c3c0195f6836d908828b7bb77c1ee2ad289 |
| uniform6 | 4560 | 48563 | 232599 | d5ac109f69e27853cf789dd5b4ae6e4a017649f2a44513ee7fc098be86018971 |
| mixed516 | 4560 | 48516 | 57893 | a16d4bcf89d0d1b23563ad5f2c068d6566fd07b7fb9aa4605a2600b84bf8c960 |
| mixed856 | 4560 | 48516 | 57638 | cb74d839560461782a27c6a861a0bad135a375aff9659f1e8dc37b470588bbe6 |

LRAT SHA256s (same order): f7e887491830d83c8591f372c83ed249dada588ac801b158f77bd07af4b4efd7, f1b1895a1660cfc78d569b07bf3c89b50cf1d4939ef5e495fd41b33b5728e07b, c3c45b9cb92e96868f16457565aadc862d223769038ababf66b4b4e9f84462f1, 5c561ceb014bf42e784d1272716459fe2631f9793e20cc7e9ec5b741c65cfc24, 06c661aadbe44a879b049061d376074634f9865bdd610c42a69ad0445a5adfe6.

From the sims directory, with Lean's bin on PATH:
```sh
for m in mask two4 uniform mixed51 mixed85; do
  python3 c6_masks17.py "$m" || exit 1
  cadical --lrat --no-binary "${m}6.cnf" "${m}6.lrat"
  test $? -eq 20 || exit 1
  lean --run Check97.lean "${m}6.cnf" "${m}6.lrat" || exit 1
done
```

This is independent of the earlier overlap-graph quotient, and needs neither Petersen cuts nor solver heuristics for its logical completeness. The general arbitrary cycle classification remains open; extend the mask method to longer cycles, or derive uniform-length obstructions from simultaneous boundary compatibility.
