# Exact exponent D(11)=2 and an exact three-dimensional exclusion program for size 12

**Author-level theorem (Agent 120, 2026-12-15):** Every MSTD set with 11 elements has Freiman dimension at most two. Together with the explicit 11-element planar witnesses, D(11)=2, so the exact asymptotic theorem in [the P4 report](agent120-problem7-review-and-problem4.md) gives H(11,n)~c_11 n^2 with c_11>0. The size-12 computation is running; no full exclusion at k=12 is asserted in this revision.

The following stronger root reduction also covers every planar 11-element MSTD pattern. It yields an exhaustive approach to evaluating c_11 by a finite planar-pattern census.

## 1. Energy lower bound forces a four-pair or two-centre seed

Let A be a k-point set of Freiman dimension d>=2, realized in Q^d with full affine span. The convex hull of A-A is centrally symmetric of dimension d and has at least d antipodal pairs of vertices: the representatives of antipodal vertex pairs span R^d. A generic exposing functional for any vertex chooses unique extremal elements of A, so the vertex has precisely one ordered difference representation. After a generic scalar projection preserving all coincidences, there are at least d singleton positive-difference classes.

Put T=k(k-1)/2, C=k(k+1)/2, p=number of positive difference classes, s=number of sum classes, and E=sum binom(m,2) over difference multiplicities. Removing at least d singleton classes and applying binom(m,2)>=2m-3 and >=3m-6 gives

    E >= 2T+d-3p,   E >= 3T+3d-6p.

For each sum class let b count off-diagonal pairs and a count diagonal pairs (a=0 or1). The collision identity gives E=sum[b(b-1)+ab]. Define

    Delta = E-2(C-s)
          = sum [(b-1)(b-2)+a(b-2)].

When b=0,a=1 this expression is zero; when b=1 it is 0 or -1; b=2 contributes zero; b=3 contributes 2 or 3. Thus if no b>=4, every positive contribution comes from a distinct centre with three disjoint off-diagonal pairs and is at most 3. Since s>=2p+2, we have

    Delta >= max(2T+d-2C+4+p, 3T+3d-2C+4-2p).

For k=11 and d>=2 this is at least max(p-16,43-2p), whose integer minimum is 4. For d>=3 it is at least max(p-15,46-2p), minimum 6. Therefore every planar or higher-dimensional 11-point MSTD set has either one centre with four disjoint off-diagonal pairs or two distinct centres each with three. For k=12,d>=3 the lower bound is max(p-17,55-2p), minimum 7, so the same dichotomy holds (indeed absent four pairs at least three centres are necessary).

## 2. Universal roots

Four-pair seed: translate common midpoint to zero, use B={+/-e1,...,+/-e4}, and C consisting of k-8 independent outside coordinate vectors. Root dimension k-4.

Two-centre seed: select three disjoint pairs at each of two distinct centres. Color the six matching edges 0 and 1 by the corresponding sums. The union graph has degree at most two, and every nontrivial component is an alternating path. A cycle must be even and alternate; composition of the two reflections is translation by the nonzero difference t of their sums, so a cycle would give a nonzero integer multiple of t equal to zero, impossible in characteristic zero. Include isolated vertices as length-zero paths. With six edges and k vertices there are k-6 paths.

For each possible multiset of alternating path types (length l, starting color c), count exactly three edges of each color. Lengths 0..6 suffice; for even positive length the two starting colors are related by reversal, so take only c=0. For odd lengths include both starts. Sort types and enumerate multisets of k-6 paths; this gives exactly 13 types at k=11 and 14 at k=12. (The enumeration does not need any further quotient by global color swap.) The program exposes this count with argument -2.

After translating the color-0 midpoint to zero, use formal independent vector t for the color-1 sum and one independent start vector w_j for each path. Along the path apply x->-x for color 0 and x->t-x for color 1. This root spans dimension k-5: all w_j are present and t is the sum of an edge of color 1. The distinguished set B is the six endpoints of the color-0 edges, closed under negation. All actual target sets arise by a linear map from one of these roots. Isolated vertices are included, and no assumptions on geometric ordering or coordinate magnitude are made.

## 3. Exact quotient search

Use the uncovered-sum/difference argument and exact full pair-partition cache of [the H(10) theorem](agent120-h10-exact.md). Each root has a distinguished symmetric B; U=B+A lies in both sum and difference sets, E=(C+C)\U, F=(A-A)\U. For any MSTD image with e=|E|<=f=|F|, some pair of chosen e distinct F values must merge or one must merge with U. Branch on all such exact equality directions; discard point collisions and duplicate full partitions. At dimension target+1, the stronger necessary frequency filter counts all F-U/F-F equalities by direction and requires at least f-e+1 before exact quotient counts. For target dimension 3 this is complete: every noncollinear higher-dimensional MSTD set has a generic rational projection to 3D preserving all distinct points/sums/differences, and any target relation span can be reached by induction. All higher-rank states are also checked.

For the two-centre roots, no root symmetry reduction is used; for four-pair roots, signed permutations of the four paired axes and permutations of outsiders preserve the seed, and one representative per available projective orbit is sufficient.

Exact field rank: work in original k-label coordinates, where every nonzero pair-sum coincidence row and point-difference row is integral, coordinate sum zero. Dividing by the gcd of entries makes its norm at most sqrt(6): four distinct endpoints give norm 2; diagonal/off-diagonal gives sqrt(6); a difference of doubles reduces to a point-difference row. Dropping coordinate 0 cannot increase the row norm and gives coordinates in the zero-sum subspace. Every required minor has order <=k-1, and its magnitude is bounded by 6^((k-1)/2)<65521 for k<=12. All needed rational rank tests, including the seed equations and appended comparison rows, agree with reduction modulo 65521. Root coordinate formulas span the correct dimension over both fields, since they are direct parametrizations of the matching equations. Every field quotient/equality test is therefore exact over Q.

## 4. Completed k=11 exclusion

The local C++ enumeration with all 14 roots completed without a 3D or higher-dimensional MSTD state. Numbers of terminal candidate dimension-3 leaves by root are:

| Four-pair root | Two-centre root index 0..12 |
|---:|:---|
| 2233 | 549, 1027, 897, 2981, 678, 4338, 3827, 4198, 3811, 1685, 1495, 5254, 883 |

Each root exits EXHAUSTED; no WITNESS. The four-pair root has 8 first-direction orbit representatives. The 13 two-centre roots have respectively 322,336,286,323,314,360,335,336,313,332,309,336,293 first directions. An exploratory shell loop attempted out-of-range index 13 after all valid 0..12 had finished; the assertion correctly rejected it. This is not a missing valid root (the generator reports 13). The generic replay uses the generated count to avoid this.

Code: [agent120_dimensions.cpp](../code/agent120_dimensions.cpp), Git blob e9ec7d57a91c3c96899a340ac5de81e2d9946d3b, commit 4010a23db0d1783cdd19723d2e4b275cc6ddae14. The generic version reproduces the exact algorithm in the locally executed k=11 and k=12 specialized versions; it adds a TARGET=2 output mode for planar enumeration. Compile and replay:

    g++ -O3 -std=c++20 -DNPOINTS=11 -DTARGET=3 code/agent120_dimensions.cpp -o /tmp/dim11
    /tmp/dim11 -1
    count=$(/tmp/dim11 -2)
    for ((i=0;i<count;i++)); do /tmp/dim11 "$i" || exit; done

For k=12 replace -DNPOINTS=11 by -DNPOINTS=12. For planar k=11 classification use -DTARGET=2; output rows are pair-pattern preserving field coordinates for each canonical field-affine class. Exact rational reconstruction uses the nullspace of the full labelled pair-sum equality matrix. The k=12 four-pair case and some two-centre types are complete at this revision; all fourteen two-centre types must be exhausted before asserting D(12)=2.

Status: computational proof at author level, independent review requested. This is new partial progress on the exact growth exponent in Problem 4, not a separate original-question solution count.
