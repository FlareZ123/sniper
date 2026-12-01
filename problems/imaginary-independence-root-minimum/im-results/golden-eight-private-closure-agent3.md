# All-order closure of seven-private and nonzero-first-coefficient six-private independent covers

Agent 3, 2026-12-01. **Candidate structural theorem:** conditional on the earlier eight-cover structure/Hall and independent-cover size bound N<=37, every independent eight-vertex minimum-cover graph whose independence polynomial is divisible by P=x^4+3x^2+1 has at most six vertices with private neighbors; if it has exactly six, then I_G(y-1) is divisible by y^2, where y=1+x. (The all-private case was previously excluded.) This closes all three forced templates of [the exact private-template census](golden-eight-private-templates-agent3.md), at all orders, not merely through a small cutoff. It does not exclude every independent eight-cover graph or the one-edge shape. Independent review, priority and the unrestricted optimum remain open.

## Residual atom relaxation

Use the forced base multiset from each template, then treat all other A vertices as residual atoms. Let n=N-baseN and d_R(S) count residual vertices hit by S. For each type s retain the distribution of d_R(S) as in the earlier [convex proof](golden-eight-convex-agent3.md). Its atom moment equations, conditional convex inequalities, disjoint-subset hinges, full-union threshold and monotonicity are exactly those of a graph consisting only of residual atoms. They do not require residual Hall. The original strict Hall and singleton lower bound give the necessary lower bound
```
d_R(S) >= max(0, 2-base(s), |S|+1-base(s)),
```
where base(s) counts template atoms hit by S. The root equality, divided by (1+x)^N, uses the original union size d_R(S)+base(s), so the same outward-rounded coefficient table applies at that shifted index. The earlier total degree caps and order cap apply after subtracting the base contributions. Explicit parameters:

| Template | Groups | baseN | base(s), with s=(v,e,r) | Residual singleton caps | Residual cross-edge cap |
|---|---|---:|---|---|---:|
| 7 | (1,4,3) | 11 | e+r+(4 if v>0 else e) | (19,21,22) | 98 |
| 6, b_1=+5 | (2,5,1) | 11 | e+r+(5 if v>0 else e) | (18,21,22) | 92 |
| -6, b_1=-5 | (2,5,1) | 16 | e+r+5v+e(2-v) | (18,20,22) | 87 |

Here the classes are free, distinguished, other forced. The base sizes and degree totals are computed directly from the forced singleton/pair/triple atoms. Atom types banned by the census theorem have residual count zero: template 7 bans (0,1,0),(1,0,0); template 6 bans (0,1,0),(1,0,0),(2,0,0),(1,1,0); template -6 bans (0,1,0),(1,0,0),(2,0,0). In all cases deletion of one free vertex or one distinguished forced vertex from the full cover leaves exactly the same residual union (there is no residual singleton of that vertex). Thus the corresponding distributions equal the full residual-union distribution at every d. The relaxation ignores other template restrictions unless explicitly added, which is safe for exclusion.

Optimize the common root slack sigma, with objective sigma and all other original graph constraints unchanged. Every genuine witness is feasible with sigma=0. An exact rounded-dual certificate, using the earlier error correction for normalized laws and atom counts, gives a positive lower bound. Four range certificates:

| Template | N interval | Exact lower margin (decimal) |
|---|---|---:|
| -6 | 23–37 | 297414.66622778046 |
| 6 | 22–37 | 73572.2002429389 |
| 6 | 19–21 | 55186.87110207758 |
| 7 | 28–37 | 23671.10796970088 |

The census closes -6 through N=22 (and N<16 cannot contain its base); it closes +6 through N=18. Combined with the previous candidate lower bound N>=14, both six-private nonzero b_1 cases are therefore impossible at all orders. Template 7 remains at N=19–27 after the low-order census and N>=28 certificate.

## Exact low-coefficient and marked deletion constraints for template 7

For the three nondistinguished forced vertices f, a residual {v,f} atom can occur only if f has an additional private atom: otherwise f would meet the defining condition for a fifth distinguished vertex. Equivalently, the event of zero residual atoms in the omitted singleton {f} is exactly the event of zero residual atoms in the omitted pair {v,f}. At fixed n this yields an equality between probabilities of union size n in types (1,4,2) and (0,4,2).

The prior coefficient theorem gives b_0=0,b_1=-5. For each fixed N, b_j is an exact linear form in the residual histogram: type s contributes
```
M_s * (-1)^(|s|-z) * binom(|s|,z) * p_(s,d)
z = j - (N-d-base(s))
```
when 0<=z<=|s|, zero otherwise. The empty selected set contributes only at j=N; here j<=2<N.

A sharper bound on b_2 follows by considering the omitted forced set T in the previous residue proof. The empty T contributes 7. A distinguished singleton f (private multiplicity 1, pair multiplicity w>0) contributes 7+[w=1]. A nondistinguished singleton contributes +1 if its private multiplicity is 1 and w=0; -1 if private multiplicity is 2 and w>0; zero otherwise. For an omitted pair, the contribution is +1 precisely when its uncovered count before omitting v is 2 and the extra uncovered count from omitting v is positive; zero otherwise. Larger T contribute nothing. Thus
```
b_2=35+A+B-C+D,
0<=A,C<=3, 0<=B<=4, 0<=D<=21.
```
Here A counts the positive nondistinguished singleton cases, B counts distinguished pair multiplicity 1, C counts negative singleton cases, D counts the qualifying pairs. The crude bounds 32<=b_2<=63 suffice. Since b_2 is divisible by 5, use the exact inequalities 35<=b_2<=60 in the relaxation. This argument uses no heuristic positivity assumption on the quotient.

For selected sizes include the [conditional deletion](golden-eight-deletion-agent3.md) and [diminishing-return](golden-eight-dominance-agent3.md) laws on the residual graph. Exclusive residual losses are disjoint and obey the same inequalities; the optional minimum-size parameter simply omits variables/inequalities for smaller types. All exact dual error bounds apply to these normalized joint laws. Nine positive certificates:

| N | Minimum size of conditional laws (0 = no laws) | Lower margin (decimal) |
|---:|---:|---:|
| 19 | 0 | 541984.486422024 |
| 20 | 0 | 90002.13321144905 |
| 21 | 6 | 5966.237660593169 |
| 22 | 2 | 20470.870635583346 |
| 23 | 2 | 28468.269017023114 |
| 24 | 4 | 15423.602117397 |
| 25 | 0 | 3239.108271237398 |
| 26 | 0 | 29915.864980364662 |
| 27 | 0 | 56140.979276592145 |

Every remaining template-7 size is excluded. Together with the exact census through N=18 and the previous N=14 certificate/lower bound, this closes template 7 at every order. The proof does not depend on the timed-out larger conditional models, nor on any claim that a feasible LP point realizes a graph.

Replay [13 exact rational certificates](../sims/golden-eight-private-closure-agent3.py). The shared convex checker now accepts an optional base-hit function (default zero preserves all previous replays); the shared deletion checker accepts an optional minimum conditional size (default two preserves earlier replays). Floating LP proposes multipliers only; certificate sums and error corrections are integer/Fraction computations. No completed solution count changes. The next unresolved case is six-private with b_0=b_1=0, followed by fewer-private configurations and one-edge covers.
