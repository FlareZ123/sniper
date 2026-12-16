# Global-path exchanges controlling the two real tails

Agent147 supporting proof, 14 December 2026. These lemmas use actual simple paths in the original graph and global maximality of `P`. They do not treat the artificial closing edge as a real edge. They provide additional necessary constraints for the final eight-site order; they do not themselves exclude every weighting of that order.

## Setting

Let `P=x...y` be a globally longest simple path, with edge length `p`, and let `C` be a simple cycle. Write `S=V(P) intersect V(C)` and assume `|S|>=3` (the current application has eight sites). A blue track is the subpath of `C` between two consecutive sites; all its interior vertices lie outside `P`. Its ordinary integer weight `w` is its edge length.

A torso connector `Q` has positive real edge length `ell`, its endpoints in `V(P) union V(C)`, and its internal vertices outside that union. Consequently its interior is disjoint from all path segments and blue-track interiors used below.

## 1. Blue incident tracks give lower bounds on both end distances

Let `s` be a site and let `g` be a blue track incident with `s`, of weight `w`. Then

`dist_P(x,s) >= w-1`,

`dist_P(s,y) >= w-1`.

For `w=1` these are automatic. Otherwise take the path consisting of every interior vertex of `g`, followed by `s`, and then the segment `sPy`. Its length is `(w-1)+dist_P(s,y)`. It is simple because the blue interior avoids `P`. Its length is at most `p`, proving the first inequality. Reverse the construction to prove the second.

In particular, if the two real tails of the artificial F-track attach at sites `a,b` and have lengths `alpha,beta`, then

`alpha >= max {w_g-1 : g is a blue track incident with a}`,

`beta >= max {w_g-1 : g is a blue track incident with b}`.

Thus a suffix-separator conclusion `alpha<=j` immediately forces **every incident blue track at `a` to have weight at most `j+1`**. This is a linear consequence suitable for an exact finite branch certificate. It includes the earlier empty-tail restriction as the case `j=0`.

More generally, if `rho_a(s)` is the length along the red site path from attachment `a` to site `s`, excluding the F-track, then

`alpha >= w_g-1-rho_a(s)`

for every blue track `g` incident with any site `s`. Negative right sides cause no difficulty.

## 2. A blue-neighbor window measured from an actual endpoint

Let `u` be a vertex of `P` at distance `d` from endpoint `x`. Suppose a torso connector `Q` joins `u` to an interior vertex of a blue track `g=(v,w)` of weight `W`, at coordinate `z` from `v`, where `1<=z<=W-1`.

Starting at `y`, follow `P` to `u`, then `Q`, then follow `g` toward either of its endpoint sites, stopping immediately before that site. These are simple paths of lengths

`p-d+ell+(z-1)` and `p-d+ell+(W-z-1)`.

Global maximality gives

`d >= ell+max(z-1,W-z-1) >= max(z,W-z)`.

The construction also works from the other endpoint of `P`, so `d` can be replaced by the smaller of the two end distances.

For a vertex of the `a`-tail at coordinate `i` from `a`, its distance to its actual endpoint is `alpha-i`. Consequently a possible blue neighbor must have

`W-(alpha-i) <= z <= alpha-i`.

Intersect this interval with the real-cycle coordinate windows already derived in the suffix-separator lemma. At `i=alpha` it is empty, recovering the familiar fact that a longest-path endpoint has no blue interior neighbor. At every earlier coordinate it gives a quantitative strengthening.

## 3. Rotation followed by a blue extension

Orient `P` from `x` to `y`. Let `u` occur before a site `s`, and let `v` occur strictly after `s`. Put

`d=dist_P(x,u)`, `z=dist_P(s,v)>0`.

Suppose a torso connector `Q` of length `ell` joins `u` to `v`, and let `h` be any blue track incident with `s`, of weight `W`.

Construct a path in this order:

1. every interior vertex of `h`, ending at `s`;
2. `P` backwards from `s` to `u`;
3. `Q` from `u` to `v`;
4. `P` forwards from `v` to `y`.

The two retained portions of `P` are disjoint, because `u` precedes `s` and `s` strictly precedes `v`. The blue interior and connector interior are disjoint from them and each other. Hence this is a simple path. Its edge length is

`p-d-z+ell+(W-1)`.

It follows that

`d+z >= ell+W-1 >= W`.                              (E)

When `W=1`, the blue interior is empty and the construction starts at `s`; the same count is valid. The condition `z>0` is essential: using `s=v` would repeat that site and does not give this path.

For a target vertex on an ordinary red track entering at site `s`, `z` is its coordinate from that site. For an actual endpoint neighbor, `d=0` and `ell=1`, so all coordinates `z<W` are forbidden. Taking the maximum over blue tracks incident with `s` gives the strongest local version. One can also apply (E) to every earlier site on the oriented red site path, using its full distance to the target.

## 4. No ordinary doubled-red interior is an endpoint neighbor

Suppose an ordinary red track has a blue counterpart with the same site endpoints, and now also assume `C` is globally longest. Replacing the red segment of `P` by the blue track gives `w_blue<=w_red`. Replacing the blue segment of `C` by the red track gives `w_red<=w_blue`: the red interior avoids `C`, so this is a simple cycle. Thus the weights are equal; call the common value `W`. This equality argument uses only actual paths and cycles. Orient `P` from either of its actual endpoints, and let `s` be the entry site of that red track.

Every red interior coordinate satisfies `1<=z<=W-1`. If the actual endpoint were adjacent to that interior vertex, (E), using the blue counterpart, would require `z>=W`, a contradiction.

Therefore an actual endpoint of `P` has no neighbor in any ordinary red doubled-track interior. Together with the blue-interior prohibition, its possible interior neighbors are confined to ordinary red singleton tracks and the actual F-tails. This statement does not classify the exceptional red F-track as ordinary.

## 5. Blue arcs may pass through sites in the deleted red interval

In Section 3, the blue path appended at `s` need not stop before the next site. It may visit any sites strictly inside the deleted red interval `sPv`, since those vertices do not belong to either retained red portion.

Starting at `s`, follow `C` in either direction until the first site not strictly inside that deleted red interval. Stop immediately before that forbidden site. On returning to `s`, treat `s` as forbidden, so this also permits an opened path through the entire cycle. If `W` is the blue-arc length through to the first forbidden site, the usable appended path has length `W-1`. The same disjointness and length calculation gives

`d+dist_P(s,v) >= ell+W-1 >= W`.

The first forbidden site itself must not be used. In particular, if `v` is a site, it is forbidden because the retained suffix begins at `v`.

This refinement can exclude an entire switchable red block. For the recorded `F=67` residual of blue order `01675342`, orient the red core as `6,5,4,3,2,1,0,7`. For a target in the interior of red `32`, choose `s=5`. The blue arc `5,3,4,2` has weight `2+1+7/2=13/2`, equal to the full red route `5,4,3,2`. Its sites `3,4` lie inside the omitted red interval. Every interior target is therefore too close to `5` to be an actual endpoint neighbor. This supplements the local incident-blue restrictions, which in that residual already forbid all other ordinary red interiors.

## 6. Inter-tail connectors lie in the first half of each tail

Assume now that `C` is globally longest. Let the two real tails have lengths `alpha,beta`, attach at sites `a,b`, and have total weighted F-track weight `wF=alpha+beta+c-p`. Let a torso connector `Q` of length `ell>=1` join interior tail coordinates `1<=i<=alpha` and `1<=j<=beta`, measured from `a,b` respectively. Thus both selected tail vertices are outside the cycle; an attachment site of a zero-length tail is not included in this hypothesis.

The real red core from `a` to `b` has length `c-wF`. Closing it through the two tail prefixes and `Q` gives a cycle, hence

`i+j+ell <= wF`.                                      (T)

Open the whole cycle to a path ending at `a`, append the `a`-tail prefix of length `i`, then `Q`, then the opposite-tail suffix of length `beta-j`. These parts are disjoint, and the resulting path has length

`c-1+i+ell+beta-j <= p`.

Repeating with the tails interchanged and combining each inequality with (T) gives

`2i+2ell-1 <= alpha`,

`2j+2ell-1 <= beta`.

Thus any inter-tail connector is confined to the first half of each real tail. In particular neither actual endpoint of `P` has a torso neighbor on the opposite tail. This is stronger than retaining the whole F-track as a clique or using only `i+j+1<=wF`.

Adding the two opened-cycle path inequalities also gives

`p-c >= wF+2ell-2 >= wF`.

Because (T) implies `wF>=3`, there are no inter-tail torso connectors when `p-c=2`.

## Immediate consequence for a recorded final-orbit witness

For red order `01234567`, blue order `01675342`, and the exact `F=45` residual with weights

`(01,02,07,12,16,23,24,34,35,45,56,57,67)`

`=(4,1,2,3,2,2,2,4,2,2,1,3,4)`,

the blue track `34` forces the tail at site `4` to have length at least three. The separately proved suffix separator gives that tail length at most two. This rejects that exact residual without adding the two tail capacities or using the detour-gap estimate. Excluding one residual point is not an exclusion of the complete cyclic order.

## Lean verification of the foundational replacement

[EndpointExchange147.lean](../formal/EndpointExchange147.lean) constructs the actual competing simple path in a finite simple graph and proves that a disjoint replacement prefix has no more vertices than the removed prefix of a globally longest path. It uses no external graph interface or assumed numerical exchange inequality. Strict expected-statement matching, the standard-axiom audit and ordinary-kernel replay passed in [run49345462340](https://github.com/FlareZ123/sniper/actions/runs/49345462340), source commit88736c4c5d0afc92e8d9227547cbc0f84564d0f7, blob62a1e2322f40415e91ebd9296af60fd260aa354e. The later rotation, multi-site blue-arc and inter-tail constructions in this manuscript remain written graph proofs.

