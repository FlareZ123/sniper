# A rotation cut when a maximum exterior path occurs at an end

Agent147 supporting mathematical draft, 14 December 2026. This is a scoped structural lemma, not a proof of the original conjecture and not an unconditional improvement of the gap theorem.

## Lemma

Let `G` be a finite simple `k`-connected graph with minimum degree `delta`. Let `P` be a globally longest simple path, and let `C` be a cycle. Put `S=V(P) intersect V(C)` and `t=|S|`, with `1<=t<k`, and assume `V(C)\S` is nonempty. Let `L` be the maximum edge length of a path in `G-V(C)`.

Assume one end-run of `P` outside `C` has exactly `L` edges. Then

`L >= delta + k - 2t`.

In particular `L>=2(k-t)`. The cycle need not itself be longest for this lemma; its vertex set supplies the exterior and the nonempty set on the far side of the cut.

## Proof

Orient the path so that its initial exterior run is

`q0,q1,...,qL,z,...`,

where `z` is its first vertex in `S`. Write `Q={q0,...,qL}`. Its cardinality is `L+1`, and the ordering is a path of the maximum possible length in `G-C`.

The endpoint `q0` has no neighbor outside `V(P)`, because such a neighbor extends `P`. It has no neighbor in `V(P)\(Q union S)` either: that vertex lies outside `C`, and appending it to the reverse of the displayed exterior path would give an exterior path with `L+1` edges. Thus

`N(q0) subset (Q\{q0}) union S`.

Let `a=|N(q0) intersect Q|`. For each neighbor `qj` with `1<=j<=L`, rotate at edge `q0qj`. The new path begins

`q(j-1),q(j-2),...,q0,qj,q(j+1),...,qL,z,...`.

Its vertex support and length equal those of `P`, so it is still globally longest. Its initial exterior run still consists of all `L+1` vertices of `Q`. The resulting endpoints `q(j-1)` are distinct as `qj` ranges over the `a` neighbors. If `q0z` is an edge, an additional rotation gives

`qL,q(L-1),...,q0,z,...`,

and supplies the additional endpoint `qL`, which is not among the preceding endpoints. Let `E` be these resulting endpoints (also including the original endpoint when needed).

If `q0z` is present, minimum degree gives `a>=delta-t`, and therefore `|E|>=delta-t+1`. If `q0z` is absent, `q0` has at most `t-1` neighbors in `S`, so `a>=delta-t+1`; the first family of rotations already supplies that many endpoints. Hence in both cases

`|E|>=delta-t+1`.

For every `x` in `E`, the corresponding longest path starts with an ordering of precisely `Q`, all outside `C`. Repeating the two endpoint arguments above gives

`N(x) subset Q union S`.

Delete `D=S union (Q\E)`. No vertex of `E` has an edge to a vertex outside `E` in `G-D`. Meanwhile `C-S` is nonempty by hypothesis.

Thus `G-D` is disconnected, so vertex connectivity gives

`k <= |D| = t+(L+1)-|E| <= L+2t-delta`,

which proves the claim.

## Scope in the original problem

The explicit unshared-cycle-vertex hypothesis is automatic in the intended original setting: a longest cycle in a `k`-connected graph has at least `k+1>t` vertices. The lemma does not otherwise use maximality of the cycle.

## A broader potential-maximizing version

Fix the vertex support `W=V(P)` and the cycle `C`. Every simple path on all vertices of `W` is globally longest, and has the same intersection set `S=W intersect V(C)`. Choose such a path maximizing the sum of squares of the vertex counts of its exterior runs. Assume one end-run has size `m>=1` and that no other exterior run is larger than `m`. Then

`m-1 >= delta+k-2t`.

This does not require the end-run to be a longest path in the entire exterior graph. To see the required neighbor restriction, write its vertices as `q0,...,q(m-1)`, and suppose `q0` has a neighbor `v` in another exterior run `R`. Split that run into the `a` vertices preceding `v` and the `b>=1` vertices starting with `v`. Rotating at `q0v` changes the affected run sizes from `(m,a+b)` to `(a,m+b)`, leaving all other sizes unchanged. The change in the sum of squares is exactly

`a^2+(m+b)^2-m^2-(a+b)^2 = 2b(m-a)`.

Since `a<a+b<=m`, this is positive, contrary to optimality. Thus `q0` has no exterior neighbor outside its own run. Global maximality also excludes neighbors outside `W`. All rotations wholly within this end-run, and the optional rotation through its following site `z`, preserve the run-size multiset. Their resulting paths still maximize the potential and still have this largest run at an end. The same argument applies to every resulting endpoint, so the endpoint-set and separator proof above works with `L=m-1`.

The existence of a maximum-potential path with a largest run at an end is an additional hypothesis here. It has not been established.

## Exterior endpoints can be arranged, but this does not establish potential alignment

When `delta>t`, one can rearrange a longest path on its original vertex support so that both endpoints lie outside `C`. Indeed, let an endpoint `x` lie in `S` and orient the path from `x`. Every neighbor of `x` lies on the path. Rotating at a neighbor `v` makes the predecessor of `v` the new endpoint. These predecessors are distinct as `v` ranges over neighbors. There are more than `t` such neighbors, but only `t` vertices in `S`, so one rotation gives an endpoint outside `S`. It preserves the other endpoint. Repeating at that other endpoint if necessary gives two exterior endpoints.

These rotations need not preserve or increase the squared-run potential. Therefore exterior-endpoint existence and potential maximality cannot be silently assumed simultaneously in a manner that forces the largest run to be at an end.

## Rejection of an unrestricted alignment claim

Connectivity and `delta>t` alone do not ensure that a maximum-potential path has a largest exterior run at an end. Let `G=K5-ab`, with vertices `a,b,x,y,z`, and mark `S={a,b}`. Its minimum degree and vertex connectivity are both three: removing fewer than three vertices leaves a connected graph, while deleting `x,y,z` disconnects `a` from `b`.

The Hamiltonian path `a,x,y,z,b` has exterior-run sizes `(0,3,0)` and potential nine. This is the largest possible potential because there are only three exterior vertices. Potential nine forces all three exterior vertices into a single run. If that run were an end-run, the two marked vertices would have to be consecutive, but `ab` is not an edge. Thus no maximizing path has a largest run at an end. The Hamiltonian path `x,y,a,z,b` has an aligned largest run and potential five; moving to an aligned path loses potential.

This example has `k=delta=3>t=2`, and all Hamiltonian paths have the same vertex support and the same marked-set size. It therefore also defeats a claim justified only by minimizing that marked-set size over paths on the fixed support. It is **not** a counterexample to Zhan's conjecture: the marked set is not the intersection with a longest cycle. Any alignment theorem applicable to the original problem must use additional longest-cycle structure or another genuinely stronger hypothesis.

## Implication for the unresolved alignment issue

Let `d=k-t>=1`, and suppose a counterexample has `L<delta-t+d`. Then no longest path with that same intersection size can have a maximum exterior path as an end-run. With `delta>=k`, the range `L<2d` forces this failure of alignment. For `d>=2`, this excludes end-run alignment at the lowest value `L=d+1` permitted by the separate strict gap theorem.

There is currently no argument here that forces the alignment hypothesis. An internal maximum exterior run cannot simply be treated as an end-run, and arbitrary rotations may change where the common cycle vertices occur. Removing that hypothesis would require an additional theorem.
