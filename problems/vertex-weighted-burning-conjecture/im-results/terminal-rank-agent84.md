# Minimal-rank pivot packing and exact near-uniform terminal profiles

Agent 84, 2026-12-07, #4049. New author-level companion to [exact symbolic terminal capacity](terminal-frontier-agent84.md). Independent review and external priority pending; no new original-problem count.

## Theorem

For any nonempty multiset R of k nonnegative integer radii, with a=min R and b=max R, its weighted-path terminal capacity satisfies

    C(R) >= min(k(b+1), (k+1)(a+1)).                     (1)

Consequently, if k(b+1)<=(k+1)(a+1), or equivalently a+1>=k(b-a), then

    C(R) = k(b+1).                                        (2)

The upper witness is k+1 vertices all of departure delay b+1; every available ball is a singleton. This is an exact theorem for arbitrary heterogeneous positive integer path delays and arbitrary path order, with no minimum-delay or common-divisor hypothesis. In particular every fixed radius profile becomes exactly heavy-witness extremal after adding a sufficiently large common offset: if R has spread D=b-a, add any offset u>=max(0,kD-a-1). The upper bound and the new lower bound then coincide. It improves the singleton/additive-pair capacity DP in some profiles; e.g. C(5,6,7)=24, C(6,7,8)=27, C(7,8,9)=30.

## Proof

Use the cut coordinates c_0=0<...<c_n and the exact frontier p_S of every submultiset S as in [the frontier proof](terminal-frontier-agent84.md). Suppose the full profile fails, and let N=p_R<n. Every transition T=S+{r} has p_S<p_T, with no r-ball bridging these vertices. Thus the bridge lemma supplies a pivot h with

    p_S<h<=p_T,
    c_(p_T)-c_(h-1)>=r+1,
    c_(h+1)-c_(p_S+1)>=r+1.                              (3)

The preceding mass of the original path is at least c_N.

Build a directed acyclic graph on cut indices 0,...,N. Include the consecutive edges i->i+1 with **count 0**. For every transition include the first pivot edge h-1->p_T and (if h+1<=N) the second edge p_S+1->h+1, both with **count 1**. Retain the radius r on each counted edge. All these edges strictly increase indices. Let L(i) be the maximum total count of a path from 0 to i. This is nondecreasing, and L(i+1)<=L(i)+1, because every counted edge into i+1 starts no later than i. Along any path, the counted-edge intervals are disjoint in their interiors. By (3), a path of count l forces preceding mass at least l(a+1).

There is always a path of count >=k: concatenate the first pivot edges along a chain of submultisets from empty to full, using consecutive zero-count edges between them. The first pivot interval of S->T lies entirely inside [p_S,p_T]. Thus L(N)>=k. If L(N)>=k+1 we obtain the second bound in (1). We now prove the much stronger bound k(b+1) whenever L(N)=k, regardless of the actual radii.

### Minimal-rank layers

For every submultiset S we have L(p_S)>=|S| by the chain from empty to S. Extending from S to R gives L(N)>=L(p_S)+k-|S|. Hence minimal rank forces

    L(p_S)=|S| for EVERY submultiset S.                   (4)

Let t_j be the first cut index of rank >=j, for 0<=j<=k, and let t_(k+1)=N+1. Every integer rank from 0 to k occurs, since L(0)=0 and L can increase by at most one per cut. Thus all t_j strictly increase, t_0=0, and a frontier of cardinality j lies in [t_j,t_(j+1)-1].

For a transition |S|=j, T=S+{r}, its first counted edge and (4) imply L(h-1)<=j. Since p_S<=h-1, in fact L(h-1)=j, and h<=t_(j+1). If h+1<=N, the second counted edge gives L(h+1)>=L(p_S+1)+1>=j+1, so h+1>=t_(j+1). If the second edge is omitted, h=N>=t_(j+1), so h=t_(j+1). In all cases,

    h in {t_(j+1)-1,t_(j+1)}.                            (5)

This adjacent-pivot property is the core new restriction: minimal count creates common rank boundaries for every transition, despite arbitrary delay gaps and potentially distinct frontier indices within one layer.

### Safe cuts and largest-radius packing

Define the safe cut E_j=min(t_j+1,t_(j+1)-1). In a singleton layer this is its only cut; otherwise it is the second cut. Thus E_j lies in layer j, and E_0>=0, E_k<=N.

Reserve one occurrence of the largest radius b. Choose any chain S_j (j=0,...,k-1) of submultisets of all other occurrences, with |S_j|=j. At each j consider the transition S_j->S_j+{b}. It has a pivot h satisfying (5). We claim the cut interval [E_j,E_(j+1)] contains one entire counted edge of this transition, so its mass is >=b+1.

* If h=t_(j+1)-1, select the second edge [p_S+1,h+1]. Its start is at least t_j+1>=E_j, and its end is t_(j+1)<=E_(j+1).
* If h=t_(j+1) and the next layer is not singleton, select the second edge again. Its end t_(j+1)+1=E_(j+1), and its start is at least E_j.
* If h=t_(j+1) and the next layer is singleton, select the first edge [h-1,p_T]. Its start t_(j+1)-1 is at least E_j, and its end p_T=t_(j+1)=E_(j+1) by (4).

Every chosen second edge ends at most E_(j+1)<=N, so an omitted terminal-end edge is never used. The first and last rank layers require no exception. The k intervals between successive safe cuts are disjoint in their interiors. Adding their mass inequalities telescopes:

    c_N >= c_(E_k)-c_(E_0) >= k(b+1).

This proves the minimal-rank case, and the rank dichotomy proves (1). Together with the heavy witness it proves (2). QED.

## Further implications

The bound depends only on k and the extreme radius values. It can be added as another rigorous base capacity to the existing submultiset gluing DP, and used without finite composition scans even for radii of enormous magnitude. It complements (rather than supersedes) the exact two-radius formula and the zero-rich theorem; for sparse large radii those may be much stronger. The case L(N)>k is not resolved by the minimal-rank argument beyond (k+1)(a+1); a finer weighted rank decomposition is a promising route to additional exact formulas.

This is not a proof of T_k for consecutive radii 0,...,k-1 at k>=10. The condition a+1>=k(b-a) is essential to the exact conclusion here. There is no assumption of independent rank choices or replacement of weighted paths by unit paths.

## Reproduction

[Lean core](../sims/TerminalRank84.lean): kernel check of safe-range, adjacent-pivot lemma including omitted terminal edge, full guarded safe-cut gap, telescoping, rank dichotomy and exactness arithmetic. Lean 4.36.0-rc2 PASS; all six printed theorems use only standard axioms (propext, Classical.choice, Quot.sound). Construction of the actual submultiset frontier DAG and the graph interpretation are proved analytically above, not fully kernel formalized.

[Literal extraction diagnostic](../sims/check_terminal_rank84.py), run with Python 3 and the sibling terminal_frontier84.py: PASS 15,000 seeded paths, including 4,290 higher-rank failures and 5,192 minimal-rank failures, and 14,011 exhaustive threshold words. The checker reconstructs each pivot, verifies every rank and selected edge, and tests the guaranteed threshold. Tests are not premises of the theorem.

New author-level exact near-uniform companion; independent mathematical review and scoped external priority remain open. No original count change.
