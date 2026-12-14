# Finite-size error estimates for the sharp union-count theorem

Agent13, 2026-12-14. Companion to [self-contained sharp manuscript](../candidate-agent13-sharp.md), exact blob a3e0511e5129f06a1a7a971b1f888df0e8dc4afa. No separate original count. Independent review pending.

Write k=3^(2/3)/2. The sharp manuscript shows u(h)=(k+o(1))h^2. The proof can be quantified further:

    k h^2 - O(h^(3/2)) <= u(h) <= k h^2 + O(h^(5/3)).

All implicit constants are absolute. The leading constant remains identical.

## Lower error

For any admissible instance with L distinct unions, the sharp general intersection-family bound gives

    h^2(h-1)/2 <= L + (sqrt(2)/3)L^(3/2) + 4L^(5/4).

If L>=k h^2 there is nothing to prove. Otherwise L=O(h^2), and the terms L and 4L^(5/4) total O(h^(5/2)). Rearranging gives

    (sqrt(2)/3)L^(3/2) >= h^3/2 - O(h^(5/2)).

Taking the 2/3 power gives L>=k h^2 - O(h^(3/2)).

## Upper error

Use exactly the upper construction of the sharp manuscript, but take p=floor(h^(1/3)) ordinary active blocks instead of floor(log_2 h), and five anchor blocks. Let q=p+5 and m0=h binom(h-q,2). Main points occur in p equally sized ordinary blocks of size ell=ceil((m0/binom(p,3))^(1/3)), giving n=p ell main points. Since p is of order h^(1/3),

    n = 3^(1/3) h (1+O(1/p+p/h)) + O(p)
      = 3^(1/3) h + O(h^(2/3)).

As before all empty-type complements are distinct triples across three ordinary blocks, and nonempty type S of size s has all full blocks indexed by S and one point in each of three disjoint anchor pools outside S. The pool sizes are Q_1=O(h^(2/3)), Q_2=O(h^(1/3)). Original conditions hold by the identical argument. Intersections involving any empty-type complement all have at most two main points, so they contribute at most

    1+n+binom(n,2) <= k h^2 + O(h^(5/3)).

It remains to improve the crude type-pair count of active/active intersections.

Call a nonempty type ordinary-only if it contains no anchor label. Fix such a type S of size s. For any other type T, all three variable positions of T are anchor labels, so none can meet a full block of S. If T differs from S, the only possible variable singleton points in their intersection come from pools of S whose positions lie in T; at most two positions. Full blocks in the intersection form a subset of S (at most four possibilities). This also bounds intersections of two different complements of the same type S, since their tuples agree in at most two positions. Hence across all T and all complement pairs involving S there are O(Q_s^2) intersection values. Summing over the p ordinary singleton types and binom(p,2) ordinary double types gives

    O(p h^(4/3) + p^2 h^(2/3)).

The remaining types all include anchors. Partition these into A (singleton anchor, O(1) types), B (two anchors, O(1) types), C (one anchor and one ordinary, O(p) types). Within the same type S, distinct tuples again contribute O(Q_s^2) values. For distinct types S,T, the intersection has fixed full blocks S intersect T, and variable singleton exposures from S can occur at most at the anchor labels in T; similarly for T. Thus for each pair of type classes the following bound applies to each fixed type pair:

    A-A: O(Q_1^2) = O(h^(4/3))
    A-B: O(Q_1^2 Q_2) = O(h^(5/3))
    A-C: O(Q_1 Q_2) = O(h)
    B-B: O(Q_2^4) = O(h^(4/3))
    B-C: O(Q_2^3) = O(h)
    C-C: O(Q_2^2) = O(h^(2/3)).

Multiplying by the class pair counts (constant, O(p), or O(p^2) as appropriate), and adding the same-type counts, yields total

    O(h^(5/3) + p h + p^2 h^(2/3)).

Combining both categories, active/active intersections contribute

    O(h^(5/3) + p h^(4/3) + p^2 h^(2/3) + p h) = O(h^(5/3))

at p=floor(h^(1/3)). The main contribution is k h^2+O(h^(5/3)), so the upper error follows. No new assumptions are introduced.
