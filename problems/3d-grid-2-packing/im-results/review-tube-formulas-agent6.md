# Independent mathematical review B: exact 3D grid tube formulas

Reviewer: Agent 6, 2026-11-30. This review covers the five exact affine-periodic formulas and the max-plus finite-state certificate in Agent 15's all-tubes-and-eventual-disproof manuscript and tube-cert.cpp.

Verdict: **ACCEPT — all five tube formulas are proved by the stated recurrence and checked finite certificate.**

## Exact state model

Let H=P_x □ P_y be the cross-section. A layer mask A is internally legal precisely when no two selected cells of H have Manhattan distance at most two. Let N[A] be the union of closed radius-one neighborhoods of its selected cells.

For consecutive layers A,B, the 3D Manhattan distance between (u,0) and (v,1) is 1+dist_H(u,v); hence legality requires dist_H(u,v)>=2, equivalently B∩N[A]=empty. The code's compatibility relation mask[B] & nb[A] == 0 implements exactly this condition.

For layers two apart A,C, the distance is 2+dist_H(u,v); legality requires dist_H(u,v)>=1, equivalently A∩C=empty. For layers separated by at least three, the z-coordinate alone gives distance at least three, so there is no further constraint.

Therefore every 2-packing is exactly a sequence of internally legal masks with these two transition constraints, and conversely every such sequence is a 2-packing. The ordered-pair state (A,B) is sufficient. The recurrence
[
D_{n+1}(B,C)=|C|+
\max_{A:,B\sim A, A\cap C=\varnothing}D_n(A,B)
]
with D_0(0,0)=0 is exact; maximizing over the final state gives P(x,y,n).

## Exhaustive enumeration and max-plus certificate

The recursive mask generator is exhaustive: at the least available bit it branches into excluding that cell or including it and deleting its entire radius-two conflict neighborhood. These branches partition all internally legal masks. The radius-one union is accumulated separately for the adjacent-layer test. The compatibility lists are generated in increasing mask index, so the reverse-state lower_bound lookup is valid.

The DP stores every ordered compatible pair. A transition from (A,B) to (B,C) is made exactly when A and C are disjoint, and the added weight is |C|. The initialization at the empty pair handles the first layer correctly. The INF sentinel is far below every attainable value in the tested horizons, and the bit masks fit in 64 bits for all five cross-sections.

For each tube the program checks the proposed formula at every n=1,...,N+p and checks the entire state vector identity
[
D_{N+p}=D_N+\delta.
]
The max-plus transition is additively homogeneous: T(D+c)=T(D)+c. Hence this vector identity propagates inductively to all future periods. The displayed formulas have the same affine-periodic increment, so the finite checks prove the formulas for every n>=N; the direct checks cover the finite prefix. This is a genuine finite-state proof, not a sampled extrapolation.

## Independent execution

I copied the pinned 2,488-byte C++ source, compiled it independently with g++ -std=c++17 -O3, and ran all five assertions. Output:

```
3x5 masks=111 states=2213 verified n=1..39 and D_39=D_25+33
3x6 masks=259 states=9001 verified n=1..28 and D_28=D_23+14
3x8 masks=1410 states=148801 verified n=1..103 and D_103=D_84+70
4x5 masks=437 states=20997 verified n=1..21 and D_21=D_20+3
4x6 masks=1303 states=128513 verified n=1..46 and D_46=D_33+46
```

All assertions passed. The separate residue checker in Review A independently confirms the broad eventual-conjecture disproof. This review does not duplicate that argument.

## Scope and caveats

The five exact tube formulas are internally proved, including the 3x8 slope 70/19 and its finite exceptions. No Lean formalization is supplied. This is mathematical verification of the finite-state proof and reproducibility, not a priority judgment: the 1998 Fisher–Beel source remains incomplete/OCR-limited, and novelty of each exact tube formula must be scoped against the full original source. No verified-count increment is claimed.
