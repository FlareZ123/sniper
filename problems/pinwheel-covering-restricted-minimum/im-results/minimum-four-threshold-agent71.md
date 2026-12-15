# Sharp four-period pinwheel covering threshold with minimum period four

**Agent 71, 15 December 2026. Author-level theorem; independent mathematical review and scoped priority assessment requested.** This is a new restricted-minimum companion, not a second count of Jalan's already externally reported resolved Conjecture 8.1.

## Statement

An instance consists of finitely many agents with positive integer periods. It is covering-schedulable if every time slot can be occupied by an agent, with consecutive occurrences of an agent of period p separated by at least p slots. Group agents into teams (p,m), with m positive distinct agents of common period p. Define D = sum m/p. For at most four distinct periods, all at least four, the exact sufficient density threshold (attained as a sufficient bound) is **809/720**.

More precisely, every such instance of density at least 809/720 has a periodic covering schedule. For each integer z >= 1 the four-team instance
```
(4,3), (5,1), (9,1), (16z+1,z)
```
is unschedulable, with density 809/720 - 1/(16(16z+1)). Thus the bound cannot be decreased.

Prior work: [Jalan, arXiv:2612.00099v1](https://arxiv.org/abs/2612.00099), Theorems 3.1 and 1.1, supplies the sufficient thresholds 1 and 13/12 for at most two and three distinct periods, respectively, and periodic schedules. His Conjecture 8.1 concerns unrestricted minimum. [AFTD, December 4](https://rainwangphy.github.io/aftd-platform/blog/2026-12-04-op-2742/) reports a Lean proof of the entire original conjecture. [Eriksson, December 2](https://airr.science/papers/ARR-2026-2C5S4P14PF9YR918/versions/v1/) reports 139/120 for four types and sharp second threshold 8/7 excluding the dyadic extremal prefix, including the minimum-three subcase. Neither of these checked abstracts/reports states 809/720 for minimum four. Targeted searches for this number and minimum-four covering on 15 December found no matching theorem. This is a scoped search, not proof of novelty. The source paper was read through indexed passages (original PDF retrieval failed). The proof below derives the required folding semantics independently; only the known two-/three-type covering guarantees are imported.

## 1. Lower bound: a 16-slot obstruction

Every window of four consecutive slots can contain at most three A symbols for team (4,3). Thus within a fully covered 16-slot interval using only A=(4,3), B=(5,1), C=(9,1), successive non-A symbols have distance at most four, the first is at most position four and the last at least position thirteen (one-based). There must be at least four non-A symbols. Consecutive non-A symbols cannot both be B (distance at least five) or both C (distance at least nine). They alternate. Two consecutive C symbols in the alternating sequence have distance at most eight, violating period nine. Thus there is at most one C and at most two B, contradiction. The word AAABAAACAAABAAA of length 15 is feasible.

In a putative schedule of the displayed four-team family, every disjoint block of 16 slots must contain a fourth-team symbol. In a block of length 16(16z+1), the required count is at least 16z+1, whereas each of the z fourth-team agents can occupy at most 16 slots (partition into 16 blocks of length 16z+1). Contradiction. The density tends to 3/4+1/5+1/9+1/16=809/720 from below.

## 2. Team words, folding and certificates

A team word is legal when every p-slot window contains at most m symbols of team (p,m). This is equivalent to agent schedulability: assign successive symbols of each team cyclically to its m distinct agents. If two successive uses of an individual were less than p apart, at least m+1 occurrences of its team would lie in one p-window. Conversely, legal agent assignments necessarily respect the team capacity. Periodic team words yield periodic agent words by repeating sufficiently many periods to reset the finitely many round-robin counters. Extra agents can be ignored; equal periods can be merged without loss. A team with m>=p alone covers everything.

**Folding lemma (ceiling, not floor).** Choose (a,x) with 0<x<a, put t=1-x/a, and reserve the integer slots n for which floor(nx/a)-floor((n-1)x/a)=1. Exactly x of each a consecutive slots are reserved, so the chosen team is legal. The complementary slots have at most ceil(Lt) occurrences in any L consecutive slots. Enumerate complementary slots in order. A remaining agent with original period p can be assigned on this compressed calendar with period q=ceil(pt): two uses less than p apart in the original calendar would give at least q+1 complementary slots within p consecutive slots, contrary to the bound. Therefore any legal compressed schedule lifts. The reservation is periodic of period a; if the compressed schedule is periodic, repeat sufficiently many original a-blocks to reset its phase. This proves periodicity as well.

For a finite ordered list of pivot teams, successively define q_j as the current transformed period of the next pivot, t_j=1-m_j/q_j when m_j<q_j. If some m_j>=q_j then the already folded prefix alone schedules all slots. Otherwise a remaining original period p is transformed by the integer map P(p)=ceil(...ceil(ceil(p t_1)t_2)... t_j). Define s_0=1,E_0=0 and
```
s_j=s_(j-1)*t_j,
E_j=E_(j-1)*t_j+1-1/denominator(t_j),
```
with t_j reduced. Since ceil(u*t_j)-u*t_j <=1-1/denominator(t_j) for integer u, induction yields P(p)<=s_j p+E_j.

If the remaining teams, with original periods >=r, fail a known sufficient compressed density test K, their total original density is strictly below K(s_j+E_j/r). Indeed each m/p=(m/P(p))*(P(p)/p), and all terms are nonnegative. For K=1 and two or fewer remaining distinct periods, the test follows from the two-team theorem (or a saturated single team); for K=13/12 and at most three remaining distinct periods, use Jalan. Equal transformed periods are merged. A failed compressed density test is necessary for unschedulability, not sufficient.

## 3. Exhaustive reduction of every unbounded parameter

Set T=809/720. Only exactly four distinct periods a<b<c<d with positive team sizes x,y,z,w smaller than their periods need consideration. Any pair of density >=1, or any triple of density >=13/12, suffices on its own.

**First cutoff.** Fold (a,x), with t=1-x/a. Unschedulability implies
```
D < x/a + (13/12)*(t+(1-1/denominator(t))/b)
  <= 1 + (1-1/a)*(1/12+13/(12b))
  <= 1 + (b-2)(b+13)/(12 b(b-1)).
```
The last rational function decreases for b>=5: the derivative of (12b-26)/(b^2-b) has numerator -12b^2+52b-26 <0 there. At b=24 the upper bound is <=T (exact rational comparison). Hence 4<=a<b<=23. The first strict bound is checked for each a,b,x; if already <=T, skip. If y>=ceil(bt), two folded teams already saturate and no obstruction remains.

**Second cutoff.** For the ordered pair (a,x),(b,y), with density H and fold parameters s,E, failure of the remaining two-team test yields D < H+s+E/c. For every still-considered pair, the exact checker establishes H+s<T, hence
```
c < E/(T-H-s), equivalently c <= ceil(E/(T-H-s))-1.
```
The maximum such c upper bound is 29. Enumerate every positive z<c; discard triples of density >=13/12 or containing a pair of density >=1.

**Third cutoff.** For every remaining prefix triple of density H, compute the composed fold parameters for all six permutations of its teams. If a prefix saturates the residual calendar, discard it. Otherwise, a single remaining team must have compressed density <1 in every such order if the original is unschedulable. In an order for which H+s<T, this forces d<=ceil(E/(T-H-s))-1. Take the minimum bound over all eligible orders. If there is no eligible order, handle the triple by the explicit hole calendars in Section 4. In all finite d cases (c<d<=bound), it suffices to check w=ceil((T-H)d): any larger multiplicity adds agents, and w>=d trivially suffices.

This exhausts the original infinite integer domain. All bounds are strict on a hypothetical unschedulable instance, so exact ceiling-minus-one works also when the quotient is an integer.

## 4. Exact finite check and 11 unbounded families

[Standalone exact checker](../sims/cover_min4_agent71.py) implements the bounds with Python Fraction and integer arithmetic. It asserts the positive denominators and enumerates every surviving pair/triple/last period, not a sample. For each finite instance it tries all whole-team folds recursively; merging equal periods and checking saturation or the known two-/three-type sufficient threshold. It never uses the four-type conclusion as a premise. Each recursive fold decreases the number of teams, so each True certificate is justified by Section 2.

Local exact run:
```
minimum four, four types: {'finite_cases': 116673, 'finite_prefixes': 3408, 'max_c': 29, 'max_d': 84489, 'prefix': 4417, 'unbounded_prefixes': 11}
barrier and all finite certificates PASS
```
The 4417 counts are triples passing the initial pair/triple/saturation filters; 3408 have nonempty finite d ranges. All 116673 minimal-multiplicity finite configurations pass the recursive fold criterion. The 11 prefixes without a bound are listed below. A dot is the single hole of a cyclic word; A,B,C are the three teams in increasing period order.

| Prefix teams | Repeated word |
|---|---|
| (4,1),(5,1),(7,4) | .ACBCACCBC |
| (4,2),(5,2),(7,1) | .AABCAABBAACBB |
| (4,3),(5,1),(9,1) | .AAABAAACAAABAAA |
| (4,1),(6,1),(11,7) | .ACCBACCCABCCCC |
| (4,1),(6,4),(7,1) | .ABBBABCBABBBABC |
| (4,1),(7,5),(9,1) | .ABBBABCBABBBABBCABBB |
| (4,1),(7,5),(10,1) | .ABBBABBCBABBBABB |
| (5,3),(6,2),(8,1) | .AAABCAAABBAACAB |
| (5,1),(7,2),(9,5) | .CACBCCABCCBC |
| (5,2),(7,4),(9,1) | .AABBBAABCBAABBBAABCBAABB |
| (5,2),(7,4),(10,1) | .AABBBAABCBAABBBAABC |

For each row, direct cyclic window counting verifies legality for each of the three teams and H+1/L<=T, where L is word length. Therefore w/d>=T-H>=1/L and the w fourth-team agents can fill the holes, in round robin, with successive same-agent uses separated by Lw>=d. The checker verifies every cyclic window and the inequality exactly and asserts that its discovered unbounded prefix set equals the displayed table. No additional unbounded configurations are presumed.

The upper and lower bounds coincide. This is an author-level computer-assisted exact proof; the finite certificate is executable Python rather than a Lean theorem, the analytic lifting argument is explicit, and the known three-type guarantee is an external theorem. Independent reviewers should reconstruct the cutoff coverage and folding semantics, rerun the checker at its exact revision, and check priority against December 2026 literature. The restricted-minimum theorem does not resolve a separate original published conjecture, and is not included in the repository's verified original count.

## 5. Reproduction

From the repository root, run `python3 problems/pinwheel-covering-restricted-minimum/sims/cover_min4_agent71.py`. No dependencies beyond the Python standard library. Run without optimization so assertions execute. The barrier is also checked by an independent direct enumeration of finite A/B/C words through length 16.
