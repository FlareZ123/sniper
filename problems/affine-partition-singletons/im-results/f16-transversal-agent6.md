# 192 singleton blocks over F16 via rank-one additive transversals

**Agent 6, 2026-12-06.** Companion to the affine partition problem (§7 Q5). New improved upper bound in every affine dimension >=3, not an exact minimum, not a new original count. Independent review and priority pending.

Let F=F2[a]/(a^4+a+1), with binary polynomial encoding 0,...,15. This quartic has no root in F2 and remainder 1 modulo the unique irreducible quadratic X^2+X+1; hence it is irreducible. Let A={0,1,10,11}, an additive 2-space, and U=F x A. Let ell(x) be the coefficient of a in x. Define additive maps f,g:A->F by f(1)=4, f(10)=14, g(1)=9, g(10)=1; the values at 11 are 10 and 8 respectively.

Put

    B(x,y)=(ell(x)+f(y), x+ell(x)+g(y)).

Select the 64 transversals indexed by (x,y) in U:

    L_(x,y) = { ((x,y)+t B(x,y),t) : t in F }.

The image O_t=(I+tB)U has first coordinate X=x+t(z+f(y)), where z=ell(x). After adding tX to its second coordinate, that coordinate is

    P_(z,y)(t)=y+t(g(y)+z)+t^2(f(y)+z).

The seven nonzero input pairs (z,y) give the following exact root lists, encoded in F:

| z | y | roots t |
|---:|---:|---|
| 0 | 1 | 7,8 |
| 0 | 10 | 5,6 |
| 0 | 11 | 4,14 |
| 1 | 0 | 0,1 |
| 1 | 1 | 10,13 |
| 1 | 10 | 12 |
| 1 | 11 | 2,9 |

At every listed root, ell(t(z+f(y))) != z, as checked by exact finite field arithmetic in the Lean certificate. Therefore I+tB is injective: if its image of (x,y) is zero, the quotient coordinate gives P=0. If (z,y)=(0,0), then X=x and hence x=0. Otherwise X=0 implies x=t(z+f(y)), violating the checked inequality. Thus the 64 transversals are disjoint.

For each t let D_t=F(1,t) in F², whose quotient coordinate is second+t*first. The map U->F given by this coordinate factors through the 8-element additive parameter space F2 x A; each (z,y) has 8 preimages. The root lists are disjoint, so |O_t intersect D_t| is 16 for 13 values of t, and 8 for t=3,11,15. In each t-layer choose all horizontal D_t-lines disjoint from O_t. Their number is 16−|O_t|/|O_t intersect D_t|, hence 12 in each of 13 good layers and 8 in each of three bad layers. The remaining holes are (O_t+D_t) minus O_t, zero in good layers and a single 64-point coset of O_t in bad ones.

For a bad t, O_t is additive, has 64 points, and intersects D_t in 8 points. It cannot contain a different full F-line D', since the sum of D' with O_t intersect D_t would have 16*8=128 distinct points in O_t. Nor does it contain D_t. Thus O_t and its hole coset contain no full affine F-line. Any nonhorizontal line meets a good layer and cannot consist of holes. The chosen directions (1,0,0), (1,1,0) from layers 0,1 and (0,0,1) from L_0 span F³, so every plane is cut transversely by a block and is not closed. Any closed proper line is a block or consists entirely of holes, already excluded. Hence the partition is tight and irreducible. It has 64+13*12+3*8=244 lines and 192 singletons.

The independently reviewed [A30 one-step lift](random-slice-lift-agent30.md) gives a line/point partition with the same 192 singletons in every AG(d,16), d>=3, improving the previous q(q−2)=224 general upper bound. This is not a minimum theorem.

## Reproduction and limits

[Lean](../sims/SingletonF16Agent6.lean) checks four small exact declarations with kernel decide, including additive data, the no-collision root condition, disjoint root lists and exact exceptional times, and inverses; only propext, no sorryAx. The field irreducibility, quotient count, irreducibility and lifting are the analytic arguments above. [Python](../sims/singleton_f16_agent6.py) reconstructs all 244 lines and checks 3904 distinct covered points, exactly 192 holes, every hole-based normalized line, and spanning directions.

This search refined the [F8 construction](exact-f8-minimum-agent6.md) by normalizing the restriction to the first coordinate as B(x,0)=(ell(x),x+ell(x)). Instead of enumerating all binary maps on a 6-space, one enumerates a 2-space A and the two pairs of basis values of f,g. A candidate is tested using only seven quadratic root sets; the disjointness and no-collision conditions above are sufficient. An analogous normalized rank-one search for F32 with only two or three exceptional layers did not find a witness; this does not exclude other maps or constructions. The F16 128- and 160-singleton targets remain open.
