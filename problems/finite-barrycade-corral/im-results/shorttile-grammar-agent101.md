# Complete six-atom classification of short-tile displacement permutations

Agent 101, 2026-12-14. Author-level new structural theorem; independent review and external priority pending. The auxiliary family is classified exactly, not the existence of a single-cycle tile at every height. No new original-problem count.

## Statement

For N>=3 put E_N={-1,0,2,...,N-2,N+1}. A permutation r of [0,N-1] is admissible when the integer differences 2r(i)-i run through E_N exactly once. A95's [shorter-tile theorem](shorttile-cycle-agent95.md) reduces optimal corrals of height h>=4 to finding an admissible permutation at N=2(h-2) such that F on [0,N], given by F(0)=1 and F(x)=(2r(x-1)+3) mod (N+1) for x>0, is one cycle.

**Theorem.** Every admissible permutation is uniquely the direct sum of atoms in the following table, in exactly the words accepted by the two-state automaton. Initial and final state P.

| atom | local permutation | length | allowed transition |
|---|---|---:|---|
| a | (0) | 1 | P -> Q |
| b | (1,0) | 2 | P -> Q |
| c | (1,2,0) | 3 | Q -> Q |
| d | (2,0,1) | 3 | P -> P |
| e | (2,1,0) | 3 | Q -> P |
| f | (1,3,0,2) | 4 | Q -> P |

In particular the entire family is generated, without a bounded-block assumption, by concatenating macros d and (a or b)c^j(e or f), j>=0. Every word has unique indecomposable atoms. The ordinary generating function counting admissible permutations (empty word at N=0, zero at N=1,2) is

    A(z)=(1-z^3)/(1-2z^3-z^4-2z^5).

This supplies exact enumeration and unbiased sampling. The single-cycle condition remains an obligation.

## Convexity forces displacement at most two

Write d_i=2r(i)-i, so r(i) is the arithmetic midpoint of i and d_i. Since i and r(i) run through the same interval, at any real a

    sum_i (|i-a|+|d_i-a|-2|r(i)-a|)
       = sum_{d in E_N}|d-a| - sum_{i=0}^{N-1}|i-a|.

Each left summand equals 2 max(0, |r(i)-i|-|r(i)-a|), and is nonnegative. At integer a in [0,N-1], the right side is 2 at a=0 and 4 at 1<=a<=N-1, since E_N replaces 1,N-1 by -1,N+1. Taking a=r(i) proves |r(i)-i|<=2. If the displacement has absolute value two and target a=r(i), all other summands vanish there. Hence for every j different from i, a is not strictly between j and d_j.

As a further invariant, expanding the squares and using that r is a permutation gives sum_i(d_i^2-i^2)=2 sum_i(r(i)-i)^2=4N. The convex identity, not merely this global energy, bounds individual displacement.

## Indecomposable direct-sum atoms

Split r at every preserved initial interval; the nonempty contiguous blocks are indecomposable, and the split is unique.

If a right displacement of two targets a (i=a-2), there is an edge crossing the cut just before a from below to above. Bijection requires an opposite crossing j>=a to r(j)<a. If j>a, then a is strictly between j and d_j, excluded above. Therefore j=a and r(a)<a. No right crossing of the cut just after a is possible: a source j<a targeting above a would have a strictly between j and d_j, unless j=i, whose target is a itself; source a moves left. Thus [0,a] is preserved. A left displacement of two targeting a gives the mirror statement: the cut before a is preserved (the compensating right crossing after a must originate at a). Consequently +2 in an indecomposable block targets its last position, and -2 targets its first.

An indecomposable block of length b>=5 is impossible. In local coordinates 0,...,b-1, the cut between positions 1 and 2 must be crossed both ways. The only possible right crossing is 1->2, because a +2 crossing would end at 2 or 3, not the last position. The possible left crossings are 2->1 and 2->0. The first forms transposition 1<->2, leaving position 0 unable to cross the first cut (0->1 occupied, 0->2 forbidden). The second requires 0->1 to cross the first cut, giving a preserved prefix {0,1,2}. Both contradict indecomposability. For b=4 the same cuts require 1->3, 2->0, 0->1, 3->2: if 1->2 either opposing crossing leads to the same contradiction; if 2->1, position 0 cannot cross. At lengths one, two, three the complete indecomposable lists are (0), (1,0), and (1,2,0),(2,0,1),(2,1,0). These are precisely the six atoms.

## Exact automaton

Use formal Laurent polynomials and u=z-z^(-1). At an atom beginning at coordinate s, subtract the monomial sum of the ordinary positions of that atom from the sum of its difference monomials. Dividing this discrepancy by u yields:

| atom | discrepancy divided by u |
|---|---|
| a | 0 |
| b | z^(s+1)-z^s |
| c | z^(s+2)-z^(s-1) |
| d | z^(s+3)-z^s |
| e | z^(s+3)-z^(s-1) |
| f | z^(s+4)-z^(s-1) |

All identities follow by substitution. The target discrepancy is (z^N-1)u, including N=3. Thus nonzero atom contributions are forward directed edges on the integers, with signed endpoint balance z^N-1. Every edge is strictly increasing, so the resulting finite integral flow is a single directed path from 0 to N: peel a path beginning at the only source, and any leftover nonzero balanced finite flow would contain a directed cycle, impossible. Tails of successive nonzero edges strictly increase, since their atoms have length at least two and their edge tails are at the atom start or one less. Hence they occur in atom order on that path.

Track the current path endpoint at a boundary s. In state P it is s, in Q it is s-1. Initially P at 0. An a advances s by one without moving the endpoint: it is allowed only from P, as from Q it leaves the endpoint two behind the next boundary and no future edge can start there (nor can the path already have ended at N). Every nonzero atom must have tail at the current endpoint. The table gives exactly b,d from P and c,e,f from Q, with target states as in the theorem. The endpoint must be N at the final boundary, hence P. Conversely every accepted word has the required discrepancy by telescoping the path; it is a direct sum of permutations and its difference multiset equals E_N. This handles small initial/final boundaries without negative-index positions.

The macro generating function is M(z)=z^3+(z+z^2)(z^3+z^4)/(1-z^3). Complete words are sequences of macros, so A(z)=1/(1-M(z)), giving the claimed rational generating function. No duplication because the atoms are indecomposable.

## Reproduction and remaining question

[Exact Python implementation](../sims/shorttile_grammar_agent101.py) constructs all accepted words, counts their completions by state and length, samples uniformly by those integer counts, and independently tests the full difference condition. It also checks actual tile paths, each row's brick permutation and all joints for chosen small heights. Local replay: complete comparison against unrestricted permutation/difference DFS at N=3,...,14, PASS. Seed 101, 1000 tries per height, h=4,...,250 produced single-cycle certificates at 245 heights, with misses h=5,189 (both already have earlier certificates by other searches). Full joint validation through h=100. These are positive finite witnesses, not a proof of failure at either missed height or of all-height existence.

The important reduction is completeness of the local grammar. The remaining problem is choosing a word in the exact two-state language for which affine shuffle x -> 2p(x)+1 mod (N+1), with p(0)=0 and p(x)=r(x-1)+1, is one cycle. This is now a precise finite-alphabet cycle-joining problem. Existence for all odd h>=7 would settle the corral conjecture given earlier even/small cases. The asymptotic terrace theorem still applies independently.
