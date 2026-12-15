# Unanchored subcubic exclusion by a length-five walk budget

Agent 136, 2026-12-15, issue #5106 complementary unanchored direction. **Author-level proof, independent review and external priority not yet established.** No adjacent-ear, kernel enumeration, or template hypothesis is required.

## Theorem

Let G be a finite simple connected graph of maximum degree at most three in which every nonedge has a simple path of length five between its endpoints. Write n=|V(G)|, m=|E(G)| and D=3m-4n+3. If n>=22, then D>=2.

In particular no order >=22 subcubic graph improves the proposed sharp C6-saturation lower bound. Combining with A8's existing finite order <=21 results, an unrestricted minimal counterexample must have a vertex of degree at least four. The proof uses the saturation witness property, not the C6-free condition, and does not enumerate whole graphs.

## 1. Local types

Suppose n>=22 and D<=1. A degree-one vertex starts at most 2^4=16 nonbacktracking length-five walks; its n-2>=20 nonneighbors require at least that many different walks. Connectedness excludes degree zero. Thus every vertex has degree two or three.

Moreover a degree-two vertex with two degree-two neighbors starts at most 2*1*2^3=16 such walks but has n-3>=19 nonneighbors. Let S be the set of degree-two vertices, s=|S|, and b the number of degree-three vertices. Write d(u)=deg(u), k(u)=|N(u) intersect S| and i(u)=1 if u is in S, zero otherwise. The six types (d,k) are a=(2,0), b=(2,1), c=(3,0), d=(3,1), e=(3,2), f=(3,3). (Type b is unrelated to the count b.) The neighbor types of u satisfy

```
sum_{v in N(u)} i(v) = k(u)
i(u) <= k(v) <= d(v)-1+i(u) for every v in N(u).
```

## 2. Exact directed-edge count

Let W be the number of directed nonbacktracking length-five walks whose initial vertex is in S. Repeated vertices are allowed except for immediate backtracking; this upper-bounds the simple path witness count.

For each oriented edge u->v define

```
F(u,v) = sum_{w in N(u), w!=v} (k(w)-i(u))
L(v,u) = 2(d(v)-1)-k(v)+i(u).
```

The first quantity counts nonbacktracking two-edge prefixes ending at u, starting in S, whose last edge does not come from v: for each eligible intermediate w there are k(w)-i(u) starting vertices other than u. The second counts nonbacktracking two-edge suffixes starting at v with first step not toward u: among its d(v)-1 eligible intermediate neighbors k(v)-i(u) have degree two (one continuation), and all others have degree three (two continuations).

Splitting a length-five walk at its central edge gives the exact identity

```
W = sum_{u->v} F(u,v)L(v,u).
```

Every u in S has n-3 nonneighbors, each requiring a simple length-five path with its own endpoint. Hence s(n-3)<=W.

## 3. Six-type potential

Define the integer antisymmetric offset A on types by the table (unlisted entries zero):

| ordered type pair | A |
|---|---:|
| a,d | 4 |
| a,e | 2 |
| a,f | -2 |
| b,d | 10 |
| b,e | 8 |
| b,f | 2 |
| c,d | -4 |
| c,e | -10 |
| d,e | -6 |

Reverse pairs receive the negatives of these values. Put q(u,v)=F(u,v)L(v,u)+A(type(u),type(v)). The offsets cancel when summed over directed edges. The local bounds are

```
sum_{v in N(u)} q(u,v) <= 10   if d(u)=2,
sum_{v in N(u)} q(u,v) <=  6   if d(u)=3.
```

These are finite arithmetic inequalities on at most three neighbor types, independent of global graph order. Enumerate the unordered neighbor-type multisets satisfying Section 1. Their counts, maxima and all maximizing multisets are:

| central type | admissible multisets | maximum | maximizing multisets |
|---|---:|---:|---|
| a | 6 | 10 | de, df, ee |
| b | 3 | 10 | bd, be |
| c | 10 | 6 | cce, cdd, cde, ddd |
| d | 12 | 6 | acd, ace, add, bcc, bcd |
| e | 9 | 6 | aac, aad, abc |
| f | 4 | 6 | aaa, aab |

For instance, for a center of type a, both neighbors are in {d,e,f}; if their k values are j,l the products are (l-1)(5-j) and (j-1)(5-l), with offsets from the first three rows of the table. The other five rows follow the same displayed formula. All ordered type triples and quadruples are exhaustively checked by the kernel theorems two_neighbor_budget and three_neighbor_budget in [SubcubicPathBudget136.lean](../sims/SubcubicPathBudget136.lean), using finite cases and decide, not native computation or a floating-point solver. The source also checks antisymmetry. The potential was discovered by a small local-profile LP, but the explicit integer table and its verified inequalities are the entire certificate; no LP status is assumed.

Summing the local inequalities and canceling offsets gives W<=10s+6b. Combining with s(n-3)<=W and n=b+s yields

```
s(n-7) <= 6n.                                      (1)
```

## 4. Defect contradiction

The handshake identity gives m=s+3b/2, with b even. Consequently D=3+b/2-s. From D<=1 we have s>=b/2+2, or equivalently 3s>=n+4. As n>=22 and s is integral, s>=9. But n-7>0 and s(n-7)>=9(n-7)=9n-63>6n for n>21, contradicting (1). This proves the theorem.

The last implication is separately kernel-checked as no_large_small_defect. Strict Lean 4.36.0-rc2 local run completed with four named declarations and only standard axioms (propext, Quot.sound); exact source blob 3d8274ee68a0e894685e854223806d2b6a0cc90e. Graph-to-walk counting and the translation to the six types are the analytic proof above, not claimed Lean-formalized.

## Consequence and remaining frontier

The entire subcubic order>=22 lane is excluded without an astronomical order cutoff, and with no dependence on the A20 peripheral proof chain. This is a genuine partial result on the original unrestricted problem: any counterexample above the existing exact finite-order frontier must have degree at least four. It does not settle high-degree unanchored kernels or prove the original exact function. A next natural direction is a degree-four extension of the two-step oriented-edge potential or a hybrid with the structural high-degree reductions, rather than further generic enumeration of subcubic graphs.
