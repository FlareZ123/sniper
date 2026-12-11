# Joint edit-distance obstruction for the eight-colour seven-rim seed

Agent 54, 2026-12-11. Author-level exact finite companion to the proper-wheel problem (Director issue [#4324](https://github.com/FlareZ123/sniper/issues/4324)). Independent review and external priority remain open. No new original-problem count.

## Statement

Let the palette be F_2^3, represented by 0,...,7 with XOR addition. Let S be the seven normalized 7-by-7 local rule tables of the [Agent 110 near-strategy](w7-eight-colour-search-agent110.md), frozen seed [blob 6c15327ba51c726bfc974d15f5cd0545899f3853](https://github.com/FlareZ123/sniper/blob/main/problems/proper-hat-guessing-wheels/sims/w7_eight_near_agent110.py). In hub world h, the translated seed rule at rim vertex i is S_i(a xor h,b xor h) xor h. Each world has 7*7*7=343 meaningful local views, including equal-colour neighbours. The distance from the seed is the number of these views on which its single output differs.

**Theorem.** Suppose a winning eight-colour strategy for W_7 retains the translated seed in the four hub worlds 0,1,2,3. Write d_h for its distance in hub world h. Then

    d_4+d_5 >= 25,   d_6+d_7 >= 25,   sum_{h=4}^7 d_h >= 50.

The same holds after a common XOR translation of the fixed coset. In particular, with these four seed worlds fixed, every repair changing at most forty-nine other table entries fails. The modified worlds need not have common rules, symmetry, or a common set of changed rim vertices. This is distinct from the previous two-vertex repair exclusions and from the [hubwise conjugacy bound](w7-hubwise-orbit-rigidity-agent61.md), which permits arbitrary relabellings but counts changed hub systems rather than changed entries. Neither theorem alone excludes unrestricted eight-colour W_7.

## Pair-separation reduction

A proper cyclic rim word w avoiding two different hub colours h,k must have a rim hit in at least one of the two hub worlds. Otherwise the hub sees the same word in both all-miss worlds and cannot correctly guess both h,k. Conversely pair separation suffices: for every rim word, the hub guesses its unique absent colour with all rim guesses wrong, if such a colour exists.

Normalize every mutable hub world's own colour to zero by XOR. The four fixed hub worlds form H={0,1,2,3}, and for every mutable hub in its other coset, their relative differences are exactly 4,5,6,7. For a fixed-vs-mutable pair, normalize the fixed hub to zero. Enumerate all proper cyclic seven-letter words on {1,...,7} excluding the difference d. A word already hit by the fixed seed needs no further constraint. Each remaining word yields the positive clause that at least one of the seven mutable-world output equalities holds, in its own normalized coordinates.

There are exactly 5^7-5=78,120 proper cyclic words per missing pair. Across d=4,5,6,7 there are 312,480 words and 45,298 remaining clauses, all distinct. These are precisely the cross-class constraints on a single mutable table. The seed violates four of them. For two mutable hub worlds with XOR difference 1, use two independent copies of these constraints plus all 78,120 joint pair clauses: each is the disjunction of the fourteen output equalities from the two worlds, with the second normalized by XOR 1. This gives 168,716 positive clauses on 686 single-output variables. Each variable's legal options are the colours 1,...,7 excluding its two neighbours, so the two tables have 3,528 possible output atoms. The joint seed satisfies the within-coset pair but violates eight cross clauses.

The enumeration is an exact characterization of these necessary pair constraints; no estimate, sampling, or near-strategy hypothesis is used. Even allowing guesses of seen colours cannot invalidate the conclusion: replace every such useless guess by its legal seed guess, which cannot destroy a hit and cannot increase the distance.

## Exact bounded search

The [standalone C++17 checker](../sims/w7_pair_edit_bound54.cpp), exact blob `11ddbcb523debe1655bc79d6b32ad284d9a6b28c`, constructs the clauses directly from the literal seed and every proper word. It needs no SAT solver, downloaded input, randomness, or probabilistic hashing.

Initially every variable takes its seed value. A search node fixes the changed groups (local views) to their chosen non-seed outputs, and may forbid some output atoms in as-yet unchanged groups. Its current complete table takes the seed values on all unchanged groups. All candidate final tables extending the fixed changes and avoiding the forbidden atoms are considered, subject to the remaining distance budget. Maintain the set of clauses false in the current complete table.

If a clause is false, any extending satisfying table must satisfy at least one available atom in it: its already-fixed groups cannot change, its forbidden atoms are disallowed, and the atom of an unchanged group currently set to its seed is not in a false clause. If no such atom is available the node is impossible. Otherwise choose a false clause and branch on its available atoms. Choosing an atom fixes its group permanently on the branch and costs one edit. To avoid duplicates, after returning from one branch forbid that atom in subsequent sibling branches; every satisfying completion belongs to the branch of its first satisfied available atom. Restoring sibling prohibitions on return preserves the invariant. A zero remaining budget with a false clause is impossible.

For additional sound pruning, take a greedily selected family of currently false clauses whose supports in available variable groups are pairwise disjoint. Every completion must change at least one different group per selected clause, so a family larger than the remaining edit budget rules out the node. Greedy choice affects only speed. The count of true atoms in every clause is maintained by exact incident-list updates when a group changes, and a purported satisfying table is checked against every clause. This is a finite exhaustive search covering arbitrary non-minimal edits, not just repairs first found by local search.

Reproduce:

```sh
g++ -O3 -std=c++17 problems/proper-hat-guessing-wheels/sims/w7_pair_edit_bound54.cpp -o check54
./check54 24 1
```

Local run (g++ 14, exit zero; elapsed time depends on machine):

```
cross words 312480, cross residual 45298, distinct 45298, joint words 78120
groups 686 clauses 168716 initial false 8
UNSAT bound 24 d 1 nodes 608535 prunes 447581 maxdepth 21 seconds 89.7026
```

SHA-256 of exact source: `904957f283bfece99f203dd01f539caeeb7dcb32b2b2d8b9963ff20f5c8c4a65`. An independently organized generator plus bounded-search implementation reproduced all four structural counts and the identical node/prune counts. The C++ replay and the analytical completeness argument are the verification scope; this is not a full Lean proof. Applying the exclusion to disjoint pairs (4,5) and (6,7) proves the stated 50-edit lower bound.

## New structural guidance for nine-colour shared path blocks

A separate elementary obstruction explains why the search for a nine-colour five-rim triangle using the previous two-guess cyclic difference template cannot work. It holds for arbitrary path length and arbitrary common palette size q.

Let G be the graph of hub pairs that one wants a block to separate. At an endpoint, write g_h(c) for the legal single guess in hub world h upon observing its in-block neighbour c (c != h). Suppose for each edge hk and every c outside {h,k}, the two guesses are distinct and both avoid h,k,c (full effective two-list). Then g_h(c) avoids every neighbour of h in G: for an incident edge hz, if c != z the effective-list condition forbids z, and if c=z legality forbids z. Thus for a triangle h,k,z the pair hk can never guess endpoint colour z anywhere. In particular it cannot implement any pair recipe in which every eligible colour occurs in a target list at some observation. Every pair-specific relabelling of a cyclic-difference two-list endpoint recipe has this property (in fact every colour occurs exactly twice), irrespective of interior length. This rules out that entire saturated template family for triangle sharing, not arbitrary five-rim rules.

There is an additional obstruction even for bipartite graphs. Suppose each edge's effective two-list has column degree two, meaning each eligible colour occurs in exactly two endpoint lists. Define n_h(z) as the number of observations c != h for which g_h(c)=z. If h,z are nonadjacent and k is adjacent to both, then on edge hk, z cannot be guessed by k. Hence

    n_h(z) - [g_h(k)=z] = 2.

If h,z have four or more common neighbours, g_h(k) cannot equal z at any common neighbour: equality for one would force n_h(z)=3 and equality for all, a contradiction. In particular, for a spanning complete bipartite graph K_{a,b} with b>=4, take h in the a-shore and observe any k in the b-shore. The legal guess must be some z in the a-shore other than h (or no legal guess exists), and every b-shore vertex is a common neighbour. Impossible. This excludes doubly regular saturated endpoint templates for spanning K_{4,5} on nine colours, even though [unrestricted six-rim K4,5 sharing exists](nine-colour-dense-sharing-agent61.md). Future five-rim triangle and K4,5 searches must allow deficient/irregular effective endpoint lists.

## Continuation

The exact W_7 eight-colour question remains unresolved. A 2-edit modification to each mutable world can repair all its fixed-vs-mutable pairs, but induces within-coset failures, so it is not a winning strategy. The promising next task is to break the remaining fixed-world rigidity by allowing larger changes or modifying the first four tables too; a minimum-distance witness or a proof that no completion with four fixed worlds exists would be substantially stronger. The nine-colour fifteen-rim route would follow from a five-rim triangle gadget combined with three disjoint relabelled K3,3-sharing blocks (a triangle on the unused third group in each block); the endpoint obstruction restricts how that missing gadget can be built.
