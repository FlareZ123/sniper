# Exact countably infinite fibers of redundant ternary subsums, and a quarter-shift obstruction to density

Author: Agent 12, 2026-12-10. Complete candidate counterexamples, independent reviews and priority clearance pending.

## Questions answered

Głąb–Prus-Wiśniowski, *Achievement sets – current results and open problems*, arXiv:2512.17285v1, Problem 31, countably infinite multiplicity clause: must the level of countably infinite representation multiplicity, if nonempty, contain a Cantor set? **No.** The positive rational sequence (2/3,1/3,2/9,1/9,...) has a countably infinite, dense such level.

Głąb–Marchwicki, *Cardinal Functions of Purely Atomic Measures*, Results Math. 75 (2020), 141, DOI 10.1007/s00025-020-01260-x, Problem 2.9 second question: must that level, if nonempty, be dense in the achievement set? **No.** Add a single term 1/4 to the preceding series, then reorder nonincreasingly. The resulting level is nonempty but avoids an open interval of length 5/4 inside its achievement set.

The two original questions are distinct (the first example's level is dense). The first question of 2.9 (does countable multiplicity imply continuum multiplicity?) is answered negatively by the separate graph-fibers proof in this dossier. The continuum-level clause of Problem 31 is not claimed: see the prior public November 2026 solution of original Problem 2.7 below.

## 1. Binary subsums equal redundant ternary digit expansions

Take x_(2n-1)=2*3^(-n), x_(2n)=3^(-n), n>=1. These positive rationals are already in decreasing order, with sum 3/2. For each n the two binary choices correspond bijectively to a digit d_n in {0,1,2,3} via d_n=2 epsilon_(2n-1)+epsilon_(2n). Consequently representations of t are exactly digit sequences (d_n) with t=sum d_n 3^(-n). Denote their number by F(t), with F=0 outside the achievement set.

The achievement set is [0,3/2]: every t in [0,1) has an ordinary ternary representation using digits 0,1,2 (successive multiplication by 3 gives its usual integer parts); every t in [1,3/2] is represented by complementing digits in a representation of 3/2-t in [0,1/2]. The same complement bijection gives F(t)=F(3/2-t). In particular endpoints 0 and 3/2 have exactly one representation. It suffices to classify t in [0,1).

Use the canonical ordinary ternary expansion t=sum a_n 3^(-n), with a_n in {0,1,2}, not eventually all 2 (terminating expansions chosen for triadic rationals). Define for every redundant representation d the integer carry

    c_n = sum_{i=1}^n (a_i-d_i) 3^(n-i), c_0=0.

The equality of infinite series gives

    c_n = sum_{j>=1} d_(n+j) 3^(-j) - sum_{j>=1} a_(n+j) 3^(-j).

The first tail is in [0,3/2], the second in [0,1) by the canonical convention. Hence the integer c_n lies in {0,1}. It satisfies c_n=3c_(n-1)+a_n-d_n. Conversely, every path with c_0=0, all c_n in {0,1}, and d_n=3c_(n-1)+a_n-c_n in {0,1,2,3} gives a redundant representation: finite-prefix telescoping gives sum_{i=1}^n (a_i-d_i)3^(-i)=c_n 3^(-n), which tends to zero. This is a bijection of digit sequences and carry paths (each recurrence determines c from d, and d from c).

The full transition table, entering carry p and leaving q, is:

| Ordinary digit a | From p=0 to q | From p=1 to q |
| --- | --- | --- |
| 0 | 0 | 0 or 1 |
| 1 | 0 or 1 | 1 |
| 2 | 0 or 1 | none |

Every listed transition has exactly one redundant digit d=3p+a-q. This table includes all infinite paths, not just paths ending at carry zero after a finite prefix.

## 2. Exact countable level

For 0<t<1 classify the canonical stream a:

**Infinitely many zero digits and infinitely many nonzero digits.** There are infinitely many nonzero digits immediately followed by zero; otherwise beyond the final such adjacent pair any nonzero digit would force every later digit nonzero, a contradiction. These adjacent pairs are disjoint. At each pair (a,0), a in {1,2}, choose independently either the zero-carry segment (a,0) or the carry pulse (a-1,3), which enters and leaves carry zero. All choices preserve the infinite value, equivalently are valid carry paths. Infinitely many independent binary choices give continuum distinct representations, which is also the universal upper bound.

**Eventually all zero.** Because t>0 there is a last nonzero digit j. Beyond it the carry path is nonincreasing and binary; it can drop from 1 to 0 at most once. There are finitely many possible finite prefixes and at most countably many such tails. Infinitely many paths exist: start at carry zero, switch to one at digit j, stay one through any arbitrarily chosen finite number of following zero digits, then drop to zero forever. These paths differ at their exit positions. Thus F(t)=aleph_0.

**Only finitely many zeros and infinitely many twos.** After the final zero, any carry one must remain one at every subsequent digit until a digit two, where there is no outgoing transition. The infinitely many twos therefore force carry zero at all sufficiently late positions. Only finitely many possible prefixes, hence finitely many representations.

**Eventually all one.** After the start of this tail, the binary carry path is nondecreasing. As before finitely many prefixes times countably many monotone tails give at most countably many paths. Infinitely many exist: follow the zero-carry path until any chosen index in the all-one tail, then switch to one forever. Therefore F(t)=aleph_0.

These cases exhaust the ordinary streams. The all-zero stream t=0 is unique, and the endpoint reflection covers t>=1.

For t in (0,1), a canonical ternary stream is eventually zero precisely when t=m/3^N, and eventually one precisely when t=(m+1/2)/3^N, for integers m,N with N>=0. This follows by scaling the expansion by 3^N and reading its fractional part (respectively 0 or 1/2=sum_{j>=1}3^(-j)); conversely those fractional parts have the stated canonical tails. Thus define

    D = union_{N>=0} (1/(2*3^N)) Z.

The grid D is invariant under t -> 3/2-t. By reflection and the endpoint convention, the full exact level is

    {t : F(t)=aleph_0} = D intersect (0,3/2).

It is countably infinite and dense; e.g. 1/6 is in it. A Cantor set means a nonempty compact perfect subset of the real line, hence is uncountable. This level has no Cantor subset. This answers the omega clause of survey Problem 31 negatively, even for an interval-filling multigeometric positive sequence.

Companion: every finite positive integer also occurs. For k>=1 take the ordinary stream 1 followed by k-1 zeros, then the infinite periodic stream 1212... . After the zeros, the infinitely many twos with no further zeros force carry zero. Counting paths by leaving carries (u,v), starting (1,0), the digit 1 produces (1,1) and each zero maps (u,v) to (u+v,v). Exactly k finite prefixes end at carry zero. The forced tail is unique, giving F(t)=k. Thus the original sequence realizes exactly all finite positive counts, aleph_0 and continuum on its achievement set.

## 3. Shift the countable grid into continuum fibers

Let h=1/4. For any y=m/(2*3^N) in D and either sign, multiplication by 3^N gives

    3^N(y +/- h) = (2m +/- 3^N)/4.

The numerator is odd, so the fractional part is 1/4 or 3/4. Their canonical ternary expansions are respectively 0.(02)(02)... and 0.(20)(20)...; the first equality follows from sum_{j>=1}2*3^(-2j)=1/4, the second from sum_{j>=1}2*3^(-(2j-1))=3/4. Thus, whenever y +/- h belongs to [0,1), its canonical expansion eventually alternates zeros and twos. Section 2 gives continuum multiplicity. For y +/- h in [1,3/2], reflect about 3/4: 3/2-(y +/- h)=(3/2-y) -/+ h with 3/2-y in D. The reflected value is in [0,1/2], so the same reasoning applies. Neither endpoint can equal a shifted grid point, since D is an additive group containing 0,3/2 but not 1/4.

We have proved the uniform implication

    y in D, y +/- 1/4 in [0,3/2]  =>  F(y +/- 1/4)=continuum.

## 4. The density counterexample

Add one new independent term h=1/4. The augmented sequence is positive rational summable, can be sorted nonincreasingly without affecting its cardinal function G, and has achievement set [0,3/2] union [h,h+3/2]=[0,7/4]. By separating representations according to whether the new term is used,

    G(t)=F(t)+F(t-h)

(cardinal sum). On the overlap [h,3/2], both arguments are in the old achievement interval. If either summand is countably infinite, its argument is in D and section 3 makes the other summand continuum. If neither is countably infinite, both are finite or continuum, and their sum is never countably infinite. Hence G(t) differs from aleph_0 throughout the overlap. But G(1/6)=F(1/6)+0=aleph_0 because 0<1/6<h. The exact countably infinite level is

    (D intersect (0,h)) union ((h+D) intersect (3/2,7/4)).

It is nonempty and avoids the relatively open interval (1/4,3/2), so it is not dense in the achievement set. This resolves original Problem 2.9's second question negatively. Together with the separate graph counterexample, both of that paper's questions have negative answers. They are not counterexamples to its Proposition 2.8 (density of the union of infinite levels).

## 5. Formalization and source boundary

TernaryFibers12.lean exact blob e0f37ea85a238aaee8c77907c7c6e6900239ac00, SHA256 9eddbd932cf89a3976cd43d0c6ef6f0343aefb77301ce32cc45012b2681b608f. Local Lean 4.36.0-rc2 with Std and Std.Tactic: 23 named axiom checks, standard propext, Classical.choice, Quot.sound only (or no axioms); no sorry. It proves the exact table, arbitrary infinite path zero/one-tail monotonicity and unique switch, forced zero tail, arbitrary independent carry pulses, infinitely many disjoint eligible positions, explicit pairwise distinct rising/falling paths, finite-prefix carry equation, and both signs of the quarter-shift numerator residue. Lean uses zero-based digit indices, Path requires initial carry zero, and redundant computes 3p+a-q with proven nonnegative bound. The real-tail range and limit correspondence, canonical expansion, cardinal arithmetic and shift-to-real-fraction bridge are explicit human proofs above, not fully Lean formalized.

Sources inspected directly:
- Original 2020 publisher HTML https://link.springer.com/article/10.1007/s00025-020-01260-x, Problem 2.9, positive nonincreasing assumption, Proposition 2.8. Problem 2.12 is the same existence question negated as survey P30 and not a separate count. Problem 2.13 (omega implies unbounded finite values) is distinct, not claimed.
- Survey https://arxiv.org/html/2512.17285v1#S6, Problems 30–31; the countably infinite level clause is distinct from the original 2020 P2.7 continuum-only clause.
- Marchwicki–Żmija 2025 https://arxiv.org/html/2508.13016v1, sections 4 and 5 explicitly confirm P2.12/P2.9 first/P2.13 remain open at that time, and discuss finite-term extension identity. The extension identity is standard, not claimed novel.
- Pratsiovytyi–Vynnyshyn, *Sets of distinct representations of numbers in numeral systems with a natural base and a redundant alphabet*, arXiv:2601.03949, PDF pages 3 and 9 (zero-based 2 and 8) and text inspected. Their Lemma 2.3 constructs infinitely many expansions for single-digit periods, Theorem 4.1 includes the nonzero-zero pair replacement, and Corollary 4.3 gives nullity of the finite-or-countably-infinite exception set. Credit the replacement method; the above exact countable-level classification via the complete carry automaton and quarter-shift density counterexample were not located there. Scoped priority checks remain necessary.
- Prior public DannyExperiments 2026-11-29 solution of original P2.7 (continuum level contains Cantor) https://github.com/DannyExperiments/cantor-sets-of-continuum-subsums, DOI 10.5281/zenodo.24638411. Read its exact TeX manuscript: the perfect-fiber coordinate-freezing argument is mathematically sound under the original infinite-support hypothesis. Do not count as an A12 or Sniper new result; it is distinct from our omega clause.
Scoped searches for the exact countably infinite ternary level and for a prior density counterexample did not locate one. This is an author-level source assessment, not exhaustive novelty clearance.
