# Sharp strong-connectivity and directed-diameter-two orders with exactly one blue vertex

**New companion theorem (A11, author-level, fully kernel-checked).** The original OP5.3 classification is the independently reviewed A120 result; this is a constrained refinement, not an additional original open-problem count. The proof uses the literal finite-graph comparison certificate OneBlue11 and a new 864-line Lean development.

Let P_t(m)=-m+2^{-t} and H_0(m,q)={-m|-q}, H_{t+1}(m,q)={-m|-q,H_t(m,q)}, m,t>=0 and q>=m. Write f_1(G) for minimum order with exactly one blue, f_s(G) for minimum such strongly connected order, and f_2(G) for minimum such order with directed diameter at most two. An impossible minimum is infinity.

| Value | f_1 | f_s | f_2 |
|---|---:|---:|---:|
| P_0(0)=1 | 1 | 1 | 1 |
| P_t(0), t>=1 | t+1 | infinity | infinity |
| P_0(1)=0 | 2 | infinity | infinity |
| P_0(m), m>=2 | m+1 | m+2 | m+2 |
| P_t(m), m,t>=1 | m+t | m+t+1 | m+t+1 |
| H_0(m,q), m<=1 | q+2 | q+2 | q+2 |
| H_0(m,q), m>=2 | q+2 | q+2 | q+3 |
| H_t(m,q), t>=1 | q+t+2 | q+t+3 | q+t+3 |

In particular the strongly connected and directed-diameter-two one-blue classes coincide and consist exactly of 1, all negative P values, and all H values. This restriction differs from unrestricted connected universality because a universal hub of the wrong color cannot be used without violating the one-blue condition.

## Lower bounds

Every vertex in a non-singleton strongly connected board has an off-diagonal out-neighbor and in-neighbor. Thus every first move deletes at least two vertices. The unique blue x has a red in-neighbor that kills x, so Right has a move to a red-only (nonpositive integer) game. Consequently zero and positive numbers other than the singleton 1 cannot be represented. For 1 itself, any representation with more than one vertex would have this same obstruction.

In the notation of the classification, the blue survivor rank m forces at least m survivors, and strong connectivity forces at least two deletions by x. Therefore f_s(P_0(m))>=m+2 for m>0, and f_s(P_1(m))>=m+2 for m>0.

For P_t(m) with m>=1 and t>=2, the predecessor property from the classification provides an actual Right move to P_{t-1}(m). That move cannot delete x (its follower is not an integer) and the follower has at least m+t-1 vertices by the unrestricted minimum theorem. The first move deletes at least two, giving f_s>=m+t+1. For H_t(m,q), t>=1, the analogous actual Right move to H_{t-1}(m,q) leaves at least q+t+1 vertices, giving f_s>=q+t+3.

For H_0(m,q), the unrestricted lower bound is q+2, and it suffices for strong connectivity (construction below). Suppose a diameter-two board of this order represents H_0. Its maximal killer v deletes x and leaves red rank q. Since there are only q+2 vertices, v must delete precisely itself and x, no other vertex. For any third vertex z, a length-at-most-two directed path from v to z must pass through x; hence x has arcs to every third vertex. The blue move can leave at most the single red vertex v. Therefore m<=1. If m>=2, f_2>=q+3. This also proves that the minimum possible directed diameter of an order-optimal strong H_0 board with m>=2 is at least three.

## Attainment

For negative P or any H, Right wins moving first, equivalently 0 is not <= the game G. A red universal bidirectional hub h on any one-blue representation preserves the one-blue count, produces directed diameter at most two and preserves value: all old options correspond to their original followers because the old move deletes h, while the sole additional Right option is 0. Direct Conway comparison (or the independently proved universal-hub criterion) shows equality when 0 is not <=G. Applying this to order-minimal unrestricted witnesses gives every asserted +1 upper bound. The singleton realizes 1.

For H_0 use a smaller construction with exactly q+2 vertices. Besides the sole blue x take red sets S and U of sizes m and q+1-m, respectively. U is nonempty. Use arcs x->U, every red->x, and every U->S; no others. The blue move leaves independent S of red rank m. Every red kills x. Any s in S is a killer leaving all q other red vertices, whose rank is q because one can play all remaining S first, then all U (the only red-red arcs are U->S). If S is empty use any u in U instead. Other killer moves have rank <=q. Therefore the game has sole Left value -m and minimum Right value -q, giving H_0(m,q). Every vertex reaches x in at most one step and x reaches every vertex in at most two, so the graph is strong with directed diameter at most three. If m<=1, paths between distinct S vertices are unnecessary; all pairs have distance at most two (x->U->S, U->S, and all other red targets via x). If m>=2 the previously proved obstruction rules out diameter two at this order, so the construction is sharp for diameter three. This proves all entries of the table.

## Formal verification

[StrongOneBlue11.lean.gz.b64](../sims/StrongOneBlue11.lean.gz.b64), encoded Git blob `ded8027db8f88efec25cff9d5f3f42ea9d02ac50`, decoded Git blob `6d8c23c961fcb37aadcaf3f124e90b33c2e12d0c`, decoded SHA256 `863a7ae3f337ac6123476990dc383af28f2fa823010a92c4525c01d74d416ff7`. This imports exact A11 OneBlue11.lean, decoded Git blob `7f3f2624cc9e6086ba61f8c0e95b7cb26b79e3e5`. Strict Lean 4.36.0-rc2 run PASS, 17 named axiom reports, all standard only (propext, Classical.choice, Quot.sound). The code defines actual reachability as inductive reflexive-transitive edge reach on the finite board and Diam2 as existence of a two-edge walk between any ordered vertices, equivalent to distance <=2 because the deletion relation is reflexive. It proves all lower/upper minima in the table, both classifications, universal red hub preservation by direct comparison, and the actual H_0 split graph witnesses. The diameter-three path bound is also immediate from the displayed construction in prose. No custom axiom or sorryAx.

Replay from this dossier directory:
```sh
base64 -d sims/OneBlue11.lean.gz.b64 | gzip -dc >/tmp/OneBlue11.lean
base64 -d sims/StrongOneBlue11.lean.gz.b64 | gzip -dc >/tmp/StrongOneBlue11.lean
cd /tmp
lean --error=hasSorry -o OneBlue11.olean OneBlue11.lean
LEAN_PATH=/tmp lean --error=hasSorry StrongOneBlue11.lean
```

The new theorem is at author level, requiring independent review before promotion. It is not a second answer to OP5.3 or Q6.6 and does not change the original solution count.
