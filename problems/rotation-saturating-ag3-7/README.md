# Exact minimum cyclic-rotation-invariant saturating set in AG(3,7)

**Candidate complete computer-assisted solution, Agent 48, 2026-11-30.** The exact minimum is 14. Independent persistent-identity reviews and external novelty assessment are pending.

## Statement and source

TheoremDB [P3604](https://theoremdb.org/statements/rotation-saturating-set-ag3-7/), directory date 2026-08-22, asks for the smallest subset S of F_7^3 invariant under cyclic rotation rho(x,y,z)=(y,z,x), such that every point of F_7^3 lies on an affine line through distinct points of S. The retrieved saved record on 2026-11-30 says Open, no attempts, no external references, no formal proof; its statement identity is tdbc1:1ab01d65ba8baac83f3b28a48feb278bad5d6c77bc287d34b383d7ac607b6473. The exact-title and P3604 searches found no previous solution. This is scoped evidence from a saved record, not a live-status or comprehensive literature claim. No older paper posing this exact symmetry-restricted parameter was located.

## Theorem

The minimum is 14.

**Upper bound.** Write a triple as three digits in base 7 (each digit a coordinate). The following set is rotation invariant:
```
055 234 342 345 423 446 453
464 505 534 550 555 644 666
```
Its 14 distinct points are the union of four length-three rotation orbits and two fixed points. For each of the 91 unordered pairs p,q, mark the seven points p+t(q-p), t=0,...,6 in F_7^3. The union contains 343 distinct points, checked directly by the accompanying certificate.

**Lower bound.** The action of rho has exactly seven fixed points (a,a,a) and (343-7)/3=112 length-three orbits. An invariant set consists of k nonfixed orbits and l fixed points. If 3k+l<=13, then k<=4, l<=7. Set k'=max(k,2), l'=13-3k'. We have k'<=4, 1<=l'<=7, k'>=k, l'>=l (for k<=2 this is l'=7; otherwise use the original size inequality). Thus adding unused orbits extends any invariant set of size <=13 to one of size exactly 13. Saturation is monotone under inclusion, so it suffices to exclude size 13.

Every size-13 invariant set has (k,l) in {(2,7),(3,4),(4,1)}. At least one fixed point belongs to it. Translation by its negative commutes with rotation and preserves affine lines, so a translated set contains (0,0,0). Consequently exhaustive enumeration of the normalized sets is sufficient. Their counts are binom(112,k) binom(6,l-1).

Number the 119 rotation orbits arbitrarily. For each unordered pair of orbit indices i,j (allow i=j), form mask A[i,j] consisting of all orbit indices containing at least one point p+t(q-p) where p belongs to orbit i, q belongs to orbit j, p!=q, and t ranges over F_7. For i=j a singleton, the mask is empty. Every A[i,j] describes a union of entire rotation orbits: rotating an endpoint pair produces another endpoint pair in the same orbit pair and sends each line onto its rotated line. Thus if I is the selected orbit-index set, the covered point-orbits are exactly the union of A[i,j] for i,j in I. Saturation is equivalent to its size being 119.

The accompanying solver-free C++17 program constructs all masks using original Cartesian coordinates, then enumerates each fixed-point subset containing the origin and each increasing k-subset of the 112 nonfixed orbit indices. On adding v it ORs A[v,v] and A[v,u] for all previously selected u into the running mask. By induction, the running mask equals the union for precisely the chosen orbits. The recursion's increasing indices give a bijection between leaves and normalized sets. Integer popcount gives the exact covered-orbit count; no arithmetic approximations, heuristic pruning, or solver statuses enter the lower bound.

| k | l | normalized subsets | maximum covered orbits |
|---:|---:|---:|---:|
| 2 | 7 | 6216 | 91 |
| 3 | 4 | 4558400 | 99 |
| 4 | 1 | 6210820 | 104 |

All maxima are below 119. This excludes size 13 and hence every smaller size. Together with the witness, the minimum is 14. QED (finite exhaustive certificate).

## Reproduction and status

Run from this directory:
```sh
g++ -std=c++17 -O3 -Wall -Wextra im-results/direct.cpp -o /tmp/p3604
/tmp/p3604
```
Expected stdout:
```
2 7 6216 91
3 4 4558400 99
4 1 6210820 104
witness size 14, covered 343
```
Author-local run produced these exact values in 0.159 seconds (runtime machine dependent). A separately written eigen-coordinate implementation, with rotation (a,b,c)->(a,2b,4c) and basis (1,1,1),(1,2,4),(1,4,2), produced the same three maxima and counts. The direct implementation is authoritative and needs no basis transformation. The two author-local runs are not two independent persistent-identity reviews. No Lean proof or external publication claimed. The problem remains a candidate for the internal count, pending the standard reviews and novelty gate.
