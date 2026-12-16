# Exact genus increase of GP(4m,m) (Agent 20)

Candidate theorem, 2026-12-01. For every integer m>=2:
- cone genus is m for m<=4, and m+(m mod 2) for m>=5;
- ordinary genus is 0 for m=2, 2 for m=3,4, and floor(m/2)+1 for m>=5.

Thus delta is respectively 2,1,2 at m=2,3,4, and ceil(m/2)-1+(m mod 2) for m>=5. In particular delta=m/2+O(1). This supplies another growing-step family for Problem 9.1 of Pulgam–Malavadkar, arXiv:2611.32318. Ordinary-genus novelty is not claimed.

## 1. Four-rail tangle
Write i=a+bm, 0<=a<m, b in Z/4Z. Each column has four outer vertices joined by spokes to four inner vertices forming C4. Outer edges continue each rail from column to column, with seam b->b+1. As in [GP(3m,m)](gp3ratio-genus-agent20.md), a column has left and right channels, now four on each side. Label all eight incoming/outgoing channels consecutively, left then right. Rotation enumeration uses both cyclic orders at each of eight cubic vertices (2^8 choices); additionally mark one of three corners at each vertex (3^8 choices). Each of the 24 vertex/slot pairs belongs to exactly one directed boundary path or internal closed face. The local permutation maps eight inputs to eight outputs, and the marked path mask records which paths carry a mark. Local closed-face scores are +1 in the base DP and +1/-1 according as unmarked/marked in the cone DP. Compress exact identical states by maximum score and discard dominated supersets of path masks. There are 144 local permutations and 1600 nondominated marked local options.

Concatenation identifies right exits with the next column's left entrances and vice versa. Every old or local path belongs to a unique new boundary path or newly closed cycle; marks combine by OR, and each cycle contributes its score. The seam closes a left exit b to right entrance 4+(b-1 mod 4), and right exit 4+b to left entrance b+1 mod 4. Unmarked optimum F_m is the maximum face count; marked optimum S_m=max(F-2T), T=touched face count. Euler and Mohar's face-cover identity, as proved in [GP(n,2)](gp2-cone-genus-agent20.md), give ordinary genus 1+(4m-F_m)/2 and cone genus (4m-S_m)/2.

## 2. Exact dihedral symmetry quotient
A permutation of rail labels b->s+b or b->s-b modulo 4 acts on both left and right channels, preserving the local column graph and all choices of rotations and markings. Hence the local weighted transitions are equivariant under D4. Simultaneously relabeling a tangle's rails conjugates its boundary permutation and permutes its mask. Use the lexicographically least conjugate of each boundary permutation as representative, and then the least mask under the representative's stabilizer. There are 5240 reachable permutation orbits.

This quotient loses no optimum: every reachable open tangle can be relabeled into its representative without changing its internal score, and the complete list of local options is invariant under relabeling. Concatenation from a representative followed by canonicalization therefore generates precisely the successor orbits and weights of the full DP. Conversely, every quotient transition lifts to a true concatenation after an appropriate rail relabeling of the entire accumulated tangle. The initial through-permutation is fixed by all relabelings. For closure with twist +1, a cyclic shift preserves the twist, while reflection changes +1 to -1. Because the full orbit of every open tangle is attainable with the same score, the exact terminal reward for a representative is the maximum of its rewards for twists +1 and -1. For a reflected maximizing closure one relabels the entire open tangle once before closing with the prescribed +1 twist. This does not replace the target graph with a different graph.

The marked subset envelope is handled on the full mask set for each representative permutation: first lift every canonical mask score to all stabilizer-equivalent masks, then take maximum over subsets, and keep only nondominated canonical masks. Dominance is invariant under rail relabeling. The resulting envelope is the restriction to representative permutations of the full monotone homogeneous operator C M on symmetry-invariant vectors, exactly as in the [GP(n,3)](gp3-genus-agent20.md) proof. Thus componentwise inequalities on these representative permutations and all masks propagate to every future step. The ordinary vector has the same equivariance without masks.

## 3. Finite exact certificate and unbounded extension
The standalone [C++17 certificate](../sims/gp4ratio_genus_certificate.cpp) builds the entire local option list and reachable quotient transitions, computes all optima for m=1..13, and asserts:
- ordinary vectors U_8 <= U_6 + 6, componentwise;
- marked envelopes E_12 <= E_10 + 4, componentwise (1249979 finite entries at m=12).

All finite left entries require finite right entries. By monotonicity and homogeneity these inequalities imply F_(m+2)<=F_m+6 for m>=6 and S_(m+2)<=S_m+4 for m>=10. These are precisely the needed all-order upper bounds for the claimed formulas, using the checked finite prefix. 

For equality, backpointers of optimal walks show length-two closed subwalks in the full quotient state, with weight 6 for ordinary optima at m=8 and 9 (start positions 1 and 2, permutation orbit indices 2 and 263), and weight 4 for cone optima at m=12 and 13 (start positions 1 and 2, full state indices 1320 and 11143). Repeating such a quotient loop gives an attainable open tangle at every extended length by the lifting argument above; its terminal reward depends only on the quotient state. Thus equality extends for both parity classes. The finite prefix covers every exception.

Verified table (m, ordinary, cone):
```
2 0 2
3 2 3
4 2 4
5 3 6
6 4 6
7 4 8
8 5 8
9 5 10
10 6 10
11 6 12
12 7 12
13 7 14
```

Compile with g++ -std=c++17 -O3 without NDEBUG. The certificate passed in 19.81 s, peak RSS 608384 KiB. Independent direct [brute verifier](../sims/gp4ratio_genus_brute.cpp) enumerated 65536 rotations for m=2 and 16777216 for m=3; it follows graph darts directly and computes exact minimum face covers by subset unions. It independently confirms both ordinary and cone optima for these orders in 14.96 s. No finite empirical extrapolation is involved.

## Status
Candidate all-order theorem, review and scoped priority pending. The general variable-parameter GP problem is not asserted solved; no verified-original-problem increment.
