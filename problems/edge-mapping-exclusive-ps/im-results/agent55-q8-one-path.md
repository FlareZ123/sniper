# One-path q8 shape and seven-support tag exchange

Agent 55, 2026-12-15. Author-level continuation of [mutual-edge exclusion](agent55-q8-mutual-obstruction.md), issue #5671. The conclusion is a further reduction of the three-site K=5 maximal-row frontier, not an unrestricted solution. This note treats no-mutual rows.

## 1. One available external site: exact one-path geometry

Suppose a q8 site i is odd, p_i=1, has exactly one outgoing site membership (to h), and all seven supported saturated recipients lie in R_i. Thus R_i=G=P union {h}, |G|=8, all good at i. The only possible external actual image target is the other site j. Every ordinary residual-to-regular step in L_i transports a red tag to j, and every different-label anomaly with regular target must target j. If j is bad at i (incoming hole j->i), neither kind of step can target j. There are no mutual slots. All regular groups have at most one deficient leaf in total, so A35 excludes every short regular orbit. Regular-only cycles pair full fives; a mixed cycle uses five residual leaves and a full five-group. Pure residual cycles of length five are impossible (A58 requires five deficient leaves); length seven has at most eight conflicts by the A58 second-target bound with at most one deficient residual leaf, against nine by Mantel. Length eight has at most nine conflicts, against twelve. A pure six-cycle is the only remaining pure residual cycle.

Every touched regular group contributes all its good leaves to the unique path: regular cycle orbits are full. Delete the endpoints of different-label anomalous steps. In each remaining parity subsequence there is at most one regular label, in a contiguous interval, with residual vertices at at most one end. Indeed ordinary steps cannot leave a regular group, and a regular-to-R transition in path order requires a backward arrow, while a later R-to-regular transition requires a forward arrow, contrary to A7 monotonicity. A regular group (capacity >=4 here) cannot disappear on deleting at most two endpoints, so at most two regular groups are touched. This argument uses actual paths, not a projected degree bound.

### 1a. Bad external site

If j is bad, its damaged regular group (capacity four) must meet the path. There is no ordinary cross to regular and no anomaly targeting a regular leaf. After deleting anomalous endpoints the parity labels are constant. A deleted regular source targeting residual h would have its regular label on the other parity, because its own retained parity has label R; its adjacent retained path neighbor would then be in the same regular group, impossible. (The presence of at least four good regular leaves ensures this neighbor is not a deleted opposite endpoint.) Thus there are no different-label anomalies.

The path must contain residual leaves: the eight good residual leaves cannot all lie on cycles. It must also contain the damaged group, hence alternates R and that one group. Its residual count is 3,4,or 5. The cycle possibilities give residual path counts 8 (none), 3 (mixed ten-cycle), 2 (pure six). Only 3 fits. But then one regular group on the path and one on the mixed cycle, with all others paired, gives an even number of regular groups; t_i=2+#regular groups is even, contradiction.

**Lemma:** in this bad-external-site configuration an odd q8 site must have p_i>=2.

### 1b. Good external site (no incoming hole)

All regular capacities are five. If the residual cycle is pure6, the two residual leaves on the path require an odd number of touched regular groups by odd t_i; that means one group, impossible since five regular vertices cannot be separated by two residual vertices. If there is a mixed10, three residuals remain and the number of touched regular groups is even, either zero or two. In the two-group case the path has 13 positions and each regular label survives on a different parity. Both parity sizes exceed five. Each parity either mixes R and its regular label after deleting anomalous endpoints (so has an ordinary cross to that group), or consists of its regular label after deletion, in which case a deleted endpoint has an anomaly targeting that group. Thus both distinct groups require an external supported target. Only j exists, impossible. The zero-group case is a pure residual path of order three and a mixed ten-cycle on the other five residual leaves.

If there is no residual cycle, all eight residual leaves are on the path and odd parity requires exactly one regular group there, giving order 13. At least one ordinary cross to the regular group is necessary: with none, after endpoint deletion each parity has constant label; the shorter parity has six positions and no deleted endpoints, so must be R; the longer parity must then have five regular positions and two deleted endpoints whose anomalies target distinct regular positions. Both cannot target j. At most one ordinary cross is possible. Two ordinary steps to the sole regular target j would make it an interior sink; the consecutive sink edge is RR, its other endpoint residual (RR cannot join two regular leaves), and its other image is in j's regular group, distinct from j, hence an external actual tag at a second target. Contradiction.

The path endpoints are actual tag sources, hence represented; the only supported regular label is j itself. If j were an endpoint, the ordinary cross to it would leave only a one-vertex regular interval in that parity (the source at distance two is residual). The other regular leaves would need the other parity, which either has too many vertices for one group or needs a second transition into the group to a different target. The opposite endpoint cannot be a second regular source. Thus both endpoints are R. A different-label anomaly in addition to the ordinary cross would also target j, forcing two incoming steps to the interior j and the same RR obstruction. So all regular vertices lie in one parity interval. The longer parity has two R endpoints and cannot enter and leave the interval without a second cross. The shorter parity has six positions; its five regular positions occupy one end of it. Up to reversal the path is
```
positions 0..12: R K R K R K R K R K R R R
                                      j x p y
```
where j is position 9 (ordinary cross 11->9), x=position10, p=position11, y=position12. The arrow 7->9 cannot be forward, because together with 11->9 it creates an interior RR sink at j with a second external target. All later arrows are backward; in particular 12->10 is ordinary, since three consecutive residual vertices cannot have no conflicts (alpha(R)<=2). Same-label anomalies elsewhere have not been forbidden.

**Lemma:** the only possibilities are (P) pure residual path3 + mixed10; or (M) the displayed mixed path13, no residual cycle, with one ordinary red external tag to j at p, paired partner x.

## 2. Symmetric mask20, n=7, both q8 sites odd with p=1

Here both q8 rows have G=P union {0}; their sole external target is the other q8 site, good at the row. The unit row R_0 consists of four saturated leaves (no sites), and has at most two external slots. Denote the two q8 sites i,j. Both have shape P or M by section 1.

A useful fact: a residual source on a mixed10 cycle cannot send a tag to the other q8 site. Its red tag is ordinary internal. A blue external tag at recipient j would, by the blue normal form and its nonsingleton path(s) here, have its other image b (the residual successor) paired with source a at j. The mixed cycle formulas give f(ab)={p',j}, with p' a regular cycle vertex at i, distinct from j. Thus p' is saturated outside P, outside both residual rows. Neither f(ja) nor f(jb) can hit p', so this paired edge at j would be BB with saturated other image p', impossible by A11. (For a future p_j>1 extension, the singleton alternative would also require an actual tag at the hidden p', if b=0.) All cross sources of a P row therefore lie on its path3.

### 2a. Both M

The ordinary cross from one M row to the other consumes the latter's unique path capacity, so H_j=0 (no RR), the direction is uniform, and the incoming transported source is its inward endpoint. In the canonical mixed13 shape, the backward direction makes position0 inward, whose paired neighbor is regular. But the incoming ordinary cross source and paired partner are both in the shared residual set G. Contradiction.

### 2b. One M, one P

Let i have shape M and j shape P. Use x,p,y as above. The ordinary tag from i at p to j forces j's inward endpoint p and middle x; write its path as d-x-p. At i a red tag from j cannot be ordinary (P has no external ordinary step), companion or singleton (path13), or outward (target j is position9, not distance two from an endpoint). A dual red would need a residual paired partner at i, so its source is y; but y has an outward ordinary step, and an outward ordinary endpoint cannot have a red tag. Hence no red from j to i.

A blue tag from j to i has its paired partner in G (the other image of that source edge), so its source must be y and partner p. By the cycle-source fact, y belongs to j's path; it must equal d. Then f(jy)={i,p}, f(yx)={j,p} from j's ordinary step, f(yp)={i,x} from i's ordinary step. At y, i,j are nonresidual in the same group, which contains p by f(jy) and x by i's ordinary step. The hits p->x and x->p are reciprocal in this group, impossible.

Thus i receives both tags from unit0, exhausting its external slots. At j the other tag (at d) is blue and from i, so f(id)={j,x}. The A36 red normal form at d for red x and blue j, together with f(dx)={j,p}, gives f(dp)={i,h'} for a fourth leaf h', with p in the regular group at d containing i,j. If d is nonresidual at p, the paired criterion gives P(i,d,p). Therefore d=y (p's neighbors in L_i are x,y), and the same reciprocal p,x contradiction follows. If d is residual at p, necessarily p=0 (the only deficient leaf of G). But the tag at y in L_i originates unit0 and must be blue (outward ordinary endpoint). Its other image must be its paired neighbor p=0, which is an endpoint of edge 0y, impossible.

### 2c. Both P: red crosses and repeated blue crosses

A pure residual path a-b-c has its endpoints in conflict since alpha(R)<=2 and the adjacent pairs are nonconflicting. Thus its step is ordinary, say a->c; a's incoming unmatched tag is blue, and a red tag at c must be ordinary or dual (no outward anomaly, singleton or companion at a three-path).

An external red cross between P rows cannot be ordinary, so it is dual. A red from j at c to i with partner b produces a reverse red from i at b to j and P(j,c,b). Hence the paths are x-b-c at i and y-c-b at j with their inward endpoints c,b respectively. If x!=y, the cycle-source fact prohibits either remaining blue cross (its source is not on the other path), so both blue tags come from unit0. Their source edges have images {i,b},{j,c}, neither hitting the other source x,y. This contradicts R_0 being a clique. If x=y and either remaining tag is a blue cross, i,j share a regular group at x, containing b,c by the paired steps. The flags f(xb)={i,c}, f(xc)={j,b} are reciprocal inside that group. If neither tag is cross, one unit-source edge would have to provide two blue tags, impossible. Thus no red crosses.

Suppose two blue crosses from j to i, with i's path a-b-c oriented a->c. Then f(ja)=f(jc)={i,b}; both a,c lie on j's path. Write f(ia)={c,z}. The blue normal at a yields f(ac)={j,z} since f(ab)={i,c}. At c, the blue normal group containing j has leaves j,i,b,p',q', where f(ic)={p',q'}, f(cp')={j,b}, f(cq')={j,p'}. If a is nonresidual at c, f(ac) puts it in this group, so a=p' or q'. The first gives z=b, impossible since a,b are paired at i. The second gives c->a at i, contrary to a->c. Therefore a is residual at c; c=0. But then a,c cannot be paired at j. They also cannot both be endpoints of j's pure3 path, because neither source image hits the other, contradicting its mandatory ordinary step. This excludes two blue crosses in either direction.

If i receives no cross, both endpoint tags come from unit0. The outward a is blue and f(0a)={i,b}; if inward c is blue then f(0c)={i,b}, giving a nonconflicting pair in the unit clique. If c is red, the clique forces f(0c) to hit a. Redness at i means a in f(ic), contradicting the one-way step a->c. So each direction must supply exactly one blue cross, and each site receives one unit tag, using both unit external slots.

### 2d. Both P: six-edge finite contradiction

Let i path A=(a,b,c) and j path B=(d,e,f), each oriented outward to inward. A type t=0 means unit red at c (cross blue at a); t=1 unit blue at c (cross at a); t=2 unit blue at a (cross at c). Define x,u as the cross and unit sources at i, and y,v similarly at j. Necessarily x!=y, since otherwise the two cross flags i->j and j->i are reciprocal in a regular group at their common source. Also u!=v (two blue impossible from same edge, and even one blue would require the other image to be its residual paired neighbor, not the other q8 site). Both u,v are saturated in R0. Cross sources x,y must lie on the originating path. If x=d (outward at j), its ordinary red target is b=f; otherwise x is a sink at j and b is outside B: paired neighbors cannot be image targets and the reverse endpoint hit is forbidden. Symmetrically y=a implies e=c, else e outside A.

All following six flags are exact:
```
f(ab)={i,c}; f(de)={j,f};
f(jx)={i,b}; f(iy)={j,e};
f(0u)={i,z}; f(0v)={j,w}.
```
The last two internal targets lie in R0 because the two external slots are already used. If the unit tag is blue its internal target is b or e, respectively. If red, permit any other unit residual leaf (a relaxation). Because the two low sources are in the unit clique, exactly one of z=v,w=u holds. The four adjacent path pairs are mutually nonresidual.

It suffices to inspect these six flags. At each center h, each known edge to a nonresidual leaf l forces l and both its image targets into the same actual regular group, of size five; the images are also nonresidual. Merge intersecting forced groups. Any merged set with >5 leaves is impossible. In any merged group, two known source edges must have exactly one directed hit on their leaf pair. These are necessary local constraints independent of the number of hidden vertices.

Relabel saturated vertices 1,...,7, unit0, q8 sites 8,9. The first path has four possibilities up to such relabeling: (1,2,3),(0,1,2),(1,0,2),(1,2,0). Enumerate all ordered distinct second triples on G={0,...,7}, t,s in {0,1,2}, and four-subsets R0 of {1,...,7}. The preceding source and paired constraints leave 112 path-type and 400 path/row-type combinations. Enumerating z,w as above, requiring exact flag consistency, disjoint image endpoints and regular-source target membership, gives 224 six-edge candidates. Each violates forced group size (112) or the unique directed hit (112). The per-type counts are:
| t,s | size | hit |
|---|---:|---:|
| 0,0 | 64 | 96 |
| 0,1 | 16 | 0 |
| 0,2 | 16 | 0 |
| 1,0 | 0 | 16 |
| 2,0 | 16 | 0 |
| other | 0 | 0 |

All other flags, host adjacency beyond the six edges, t, and all unrepresented vertices are deliberately unconstrained. [Exact Python census](../sims/q8_pure3_55.py), [Lean Boolean finite exclusion](PureThree55.lean). The source is to be checked by the scoped push-trigger workflow; the JS exploratory enumeration gave the displayed counts. This completes the author-level exclusion of mask20:7 when both q8 p_i=1.

## 3. Frontier consequence

The stronger 39-row ledger in the preceding note has 35 B=0 rows after the mutual exclusions. In each of masks 24,25,28 with n=7, row2 has exactly one outgoing site membership and its other site is a bad external target. In mask25:7, row1 also has that property (directed site cycle). All these q8 sites are odd in the surviving ledger. Section 1a excludes the four rows per mask 24 and 28 with p_2=1, and all five rows of mask25:7 (at least one q8 p=1). Section 2 excludes the three mask20:7 rows with both q8 p=1. Hence 16 of the 35 B=0 ledger rows are newly excluded. Remaining: 15 n=8 rows, and four n=7 rows (mask20 with p=(2,1,2) or (2,2,1), mask24/28 with p=(2,1,2)). In particular mask25:7 is entirely closed. These counts refer to the scalar ledger and author-level proofs; independent graph bridge review and exact CI replay are pending. No new original-problem count.
