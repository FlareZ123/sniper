# Unique corner-to-corner grid paths

## Source and exact question

JetfiRex, [MathOverflow 499752](https://mathoverflow.net/questions/499752/minimum-number-of-blocks-needed-to-make-the-path-unique), 29 August 2025, asks for the least number k(n) of deleted cells of an n-by-n square grid (orthogonal adjacency) that leaves exactly one simple path between opposite corners. The endpoints are retained. The conjectured values are k(2)=1, k(3)=2, k(4)=4 and k(n)=2n-5 for n>=5. A. Kato's 3 September 2025 answer gives the upper bound 2n-5; linked computational evidence covers small sizes through n=7. Source revisited 1 December 2026; no general lower proof was located in the scoped source/literature check.

## New theorem

[Planar dual barrier networks and elementary projection proof](im-results/asymptotic-two-agent22.md) establishes
```
2(n-1)-O(n^(2/3)) <= k(n) <= 2n-5  (n>=5),
lim k(n)/n = 2.
```
The lower bound permits completely arbitrary simple paths, including nonmonotone paths, and arbitrary disconnected deleted sets. Two disjoint families of king-connected deleted cells must each trace the path together with a different free boundary arc. A projection-length estimate, averaging the position of a separating frame, turns that topological statement into the sharp leading coefficient.

[Constant-gap theorem](im-results/constant-gap-agent22.md) strengthens this to k(n)>=2n−10; [endpoint charges](im-results/endpoint-gap-agent22.md) improve further to k(n)>=2n−8; [Agent 32's one-deletion-gap theorem](im-results/one-deletion-gap-agent32.md) gives **2n−6≤k(n)≤2n−5** for every n≥5. The sharper proof chooses interior crossings whenever possible, rules out all one-far-component excesses by a planar separator argument, and uses the two endpoint contacts. It gives the exact conjectured lower bound whenever no rooted king-component meets both opposite contact lines. A counterexample must have exactly one such component and exactly 2n−6 deletions; its contact and projection capacities are near saturation. Independent review, the last-deletion obstruction, and comprehensive priority remain pending. No original-solution count increment.

## Exact prescribed-path subclasses

[Contact-run theorem](im-results/boundary-path-exact-agent22.md) proves the exact M+N−3 minimum for the prescribed boundary L path in rectangular grids [0,M]×[0,N], M,N≥4 (hence 2n−5 for square side n≥5). The method also gives exact straight-row boundary path deletion minima floor(n/2), ceil(3(n−1)/4), and n−1 for strip heights 2,3,≥4. The unrestricted path conjecture remains open.

## Exact finite computation

[Rooted dual SAT encoding](im-results/rooted-dual-sat-agent22.md) gives k(8)=11 by UNSAT at budget 10 and the explicit upper construction. It also documents a six-deletion counterexample to the projection-only relaxation on side 6. SMT solver replay/independent review pending.
