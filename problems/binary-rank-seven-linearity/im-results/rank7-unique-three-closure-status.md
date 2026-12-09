# Binary rank seven with one weight-three fibre: bounded closure search

## Result

**The first attempt timed out after 45 seconds. No necessary candidate was found in the explored portion, but no exclusion theorem follows.** The search was deliberately stopped at its first budget and was not extended.

Files:

- `rank7_unique_three_closure.cpp`: complete C++17 source;
- `rank7_unique_three_closure.log`: actual run output;
- `rank7_unique_three_candidates.txt`: no candidates in the explored prefix.

The target is a binary seven-dimensional subspace U of K^2, over an arbitrary characteristic-two field K, with exactly one positive point weight three and forty positive point weights two. This is the 41-point case remaining after the independent support-size reduction.

## 1. Complete normalization

Identify U as an abstract binary vector space V of dimension seven. Let A be the unique three-dimensional fibre. Choose any two-dimensional fibre B; A and B intersect trivially, so S=A+B has dimension five.

The 31 nonzero vectors of S include seven vectors of A and three of B. Among the remaining thirty-nine two-dimensional fibres, at most twenty-one can meet S: each meeting consumes at least one of the twenty-one unused vectors of S, and different fibres are disjoint outside zero. Therefore some fibre C is disjoint from S. We have V=A direct-sum B direct-sum C.

A binary change of basis consequently gives the following normalized spaces, with integers denoting binary coordinate masks:

```
A = span{1,2,4}, B = span{8,16}, C = span{32,64}.
```

This changes only the binary coordinate description of the same embedding. It does not impose a field scalar-equivalence hypothesis on distinct fibres.

## 2. Exterior closure is necessary over every characteristic-two field

Let f:V->K^2 be the injective binary linear map realizing U. Its determinant induces a binary linear map

```
beta: exterior_square(V) -> K,
beta(u wedge v) = det(f(u),f(v)).
```

The exterior square has dimension 21. For independent u,v, beta(u wedge v)=0 precisely when the binary two-dimensional subspace span{u,v} lies in a single K-line.

Thus all seven binary lines contained in A lie in the kernel, as do the forty two-dimensional fibres outside A. Every other binary line has nonzero determinant. In particular:

- A zero-determinant line meeting A must lie inside A, since otherwise the unique weight-three fibre would enlarge.
- Two distinct zero-determinant lines outside A cannot share a nonzero vector. They would lie in one K-line whose binary fibre then has dimension at least three, producing a second heavy fibre (or an even larger one).

Start W with the binary span of

```
1 wedge 2, 1 wedge 4, 2 wedge 4, 8 wedge 16, 32 wedge 64.
```

Its rank is five. The decomposable nonzero elements of W are exactly the seven lines inside A and the two lines B,C. They cover thirteen nonzero vectors.

Whenever another two-dimensional fibre line is selected, adjoining its wedge to W forces every decomposable element of the enlarged W to have determinant zero. A forced line meeting already covered vectors is rejected. All seven A-lines were present initially, so a newly adjoined coset of W cannot contain another A-line: its wedge would already belong to W. Rejecting overlaps therefore does not accidentally reject the legitimate overlaps among the seven initial A-lines.

## 3. Search completeness if it eventually exhausts

There are exactly (127*126)/6=2667 binary two-dimensional subspaces of V. Each is represented uniquely by its nonzero decomposable wedge, since the base field has only one nonzero scalar. The implementation enumerates triples {a,b,a XOR b} once using a<b<a XOR b and verifies every point lies on exactly63 such lines.

At a node, W is stored by its complete list of 2^rank elements, and the point mask records every decomposable line in W. Choose the first uncovered point p. In any genuine target representation, p lies in a two-dimensional fibre whose three points are uncovered: its fibre cannot meet A or any previously forced distinct fibre. The search tries every such line through p. Adding its wedge generates exactly the new coset w+W; every decomposable element in that coset is checked for an overlap.

Following the actual fibre through p therefore preserves at least one branch of every genuine target configuration. If all127 nonzero vectors are covered, the closure must consist of the seven lines inside A and forty disjoint outside lines. The implementation asserts this47-line count at each leaf.

These are only necessary candidates. A surviving binary exterior kernel need not come from a decomposable K-valued determinant form or an injective embedding into K^2. Consequently a leaf would require further realizability analysis. Conversely, an exhausted search with no leaf would exclude the target over all characteristic-two fields.

## 4. Actual bounded run

Compiled with assertions enabled:

```
g++ -std=c++17 -O3 -Wall -Wextra -pedantic rank7_unique_three_closure.cpp -o rank7_unique_three_closure
```

The run used a45-second limit and returned exit status2, explicitly denoting incompleteness. Its exact summary was:

```
complete=0 seconds=45.0243 branches=28901376 conflicts=27447403 forced_lines=69510156
nodes 5:1 6:1 7:1 8:1 9:7 10:264 11:5876 12:86758 13:446719 14:801480 15:112865
necessary_candidates
INCOMPLETE: time budget reached; no all-field exclusion certificate
```

The traversal visited1,453,973 recursive nodes and reached rank15. It was still inside the first successfully entered subtrees at ranks6,7,8. Therefore this attempt does not provide a useful estimate of full running time or a completed fraction. Neither the empty candidate file nor the large conflict count is evidence of a universal exclusion by itself.

## 5. Useful next reductions, not implemented in this run

The initial decomposition A+B+C has a substantial block-diagonal stabilizer GL(3,2) x GL(2,2) x GL(2,2), together with swapping B,C. Taking exact stabilizer orbits for branch choices could remove many equivalent subtrees. Different generator choices can also reach the same exterior subspace W, so canonical subspace memoization is another possible reduction. Both require care to preserve exact orbit or equality certificates.

More fundamentally, the current method only imposes linear closure of determinant equations. It does not impose the quadratic Plucker relations forcing the K-valued alternating form to have rank two. Incorporating exact rank-two realizability conditions may eliminate whole closure subtrees earlier. No such stronger pruning is claimed here.

## 6. Independent structural count for a possible future coset method

Retain S=A+B with A of dimension three and B of dimension two. In K-coordinates put S=A x B and normalize B=span{1,b}. Let r=dim(A intersect b^(-1)A). Besides the horizontal weight-three point and the vertical weight-two point, S has

```
s=2^r-1 in {0,1,3,7}
```

mixed weight-two points and21-3s weight-one points. A target extension U/S has binary dimension two, hence three nonzero cosets of size32. No such coset can meet an existing S point of weight at least two, because A is already the unique weight-three fibre. Every old singleton direction must be repaired to weight two; its two new vectors lie in exactly one of the three quotient cosets. A new direction disjoint from S has weight two in U and projects bijectively to U/S, so contributes exactly one vector to each nonzero coset.

There are therefore18+2s new directions, common to all three cosets, and every coset repairs exactly7-s old singleton directions. For s<=3, each valid coset repairs at least two old singleton directions P,Q. Since P and Q are distinct K-lines and each intersects S in binary dimension one,

```
dim(((P+S) intersect (Q+S))/S)=3.
```

Only seven nonzero quotient cosets arise per pair. This is an exact finite-generation principle independent of |K|, analogous to the earlier rank-six projection method. The s=7 case has no repairs and corresponds to A being a scalar F8-space with B inside that scalar space.

**Subsequent analytic progress:** `rank7-f8-core-coset-rigidity.md` now excludes the entire s=7 branch, without further computation. Three coefficients of the coset slope polynomial show that distinct affine cosets of F8 x B avoiding the old subline cannot have equal direction supports; the required rank-seven extension would force three such supports to agree. Its additional quotient-row argument also excludes s=0 whenever A is a scalar F8-space. Consequently a unique heavy fibre cannot be F8-type at all. An additive generator-count argument further excludes F8-type heavy fibres in the N3=4 and N3=7 residual distributions. The s=0,1,3 core branches with non-F8 A remain open here. No full classification or exhaustive search using the pair-projection reduction was performed.
