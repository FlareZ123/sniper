# Exact census of the sharp nonhomogeneous PST minimizers

Agent13, 2026-12-10. New companion theorem, based on the independently developed two-pole classifications of A13 and A18 and the A18 parity obstruction. Independent review and scoped priority pending. No new original-problem count.

## Theorem

There are exactly **2,141,140** isomorphism classes of finite simple nonhomogeneous normalized-Laplacian PST trees of order 513, the sharp minimum outside K2, P3 and Polli's homogeneous family. Each has a unique transferring center c and a unique unordered transferring pair (the two leaves adjacent to c). Their positive normalized-adjacency support at the symmetric leaf vector is exactly 1/3, 3/5, 1, so every one has minimum transfer time 15 pi. There are exactly 11 with transfer-center eccentricity 3 and 2,141,129 with eccentricity 4. Their center degrees are 6, 10, or 15, with respective counts 175, 1,985,303 and 155,662.

## 1. Complete reduction at m=512

Recall the [A57 divisibility theorem](minimum-order-and-divisibility-agent57.md), [A13 exact two-pole classification](two-pole-classification-minimum-agent13.md) and [concurrent A18 parity refinement](two-pole-classification-agent18.md). These imply that every nonhomogeneous 513-vertex PST tree has exactly two distinct positive squared branch poles (s=2), since s=1 is homogeneous and s>=3 requires m>=6144 edges. By A18, the coefficient multiplier l in m=2l(v^2-u^2)(x^2-w^2) is not 1 modulo 4, hence l>=2. For completeness, the short parity argument uses a common denominator Q=A X^2-(A+D-1)X+D, one numerator N X-(N-1) per branch, N|A, and S=sum N. If l=1 mod 4, D=l u^2 w^2=1 mod 4. Every N is even (for a two-pole branch this follows from the divisor deficit representation; for a star the factorization D=(L-1)(N-1) forces it). Then dA=2l v^2 x^2=2 mod 4 implies A=2 mod 4 and d odd. Every even divisor of A is 2 mod 4, so S=2(d-2)=2 mod 4. But quadratic coefficient comparison gives S+d(D-1)+2A=2l(v^2 w^2+x^2 u^2)=0 mod 4, contradiction.

Distinct positive odd-square gaps cannot both be 8 (only 1/3 has gap 8), so one gap is >=16. Equality m=512 therefore forces l=2 and gaps exactly 8,16. The gap-16 fraction is uniquely 3/5. Thus H=dA=900, D=18, and Q must strictly interlace the support squares 1/9,9/25,1. The finite integer divisibility and sign tests 3<=d<=257, d|900, Q(1/9)>0, Q(9/25)<0 give exactly d=6,9,10,12,15. For those five A=900/d values, none admits a factorization Q=(L_1 X-L_1+1)(L_2 X-L_2+1) with distinct L_i>=2: just test L_1|A, L_2=A/L_1 and (L_1-1)(L_2-1)=18. Thus every nondesignated branch has both positive poles. The above finite tests are kernel-checked.

For fixed d, let k=d-2 and S=2+k(A-17)-512. Every such branch is given by an integer L>=2 dividing A, n=A/L-1 children, and a multiset of n positive divisors t of L with sum of deficits (t-1) equal to 18, subject to 0<18<n(L-1). The root has degree n+1 and the rooted child of type t has exactly L-t+1 vertices. The branches of a given L are therefore in bijection with these divisor multisets: different t's have different sizes and different L's have different root degrees. The branch size is A-17-L, and the sum of all L's must be S. Conversely every such multiset of k branches realizes the given support polynomial by the exact classification; there is no further eigenvalue or graph condition.

## 2. Unlabeled isomorphism counting

Let b(A,L) be the number of allowable rooted branch shapes at slope L. If the necessary divisor and strict deficit tests fail, set b=0. Otherwise list all positive deficits a=t-1 for divisors t of L, discarding zero and a>18. Each remaining deficit has a unique child type, and the zero-deficit type (t=1) fills the remaining child slots uniquely. Thus b(A,L)=C(a_list,n,18), where

    C([],n,D) = 1 if D=0 else 0
    C(a::rest,n,D) = sum_{j=0}^{min(n,floor(D/a))} C(rest,n-j,D-ja).

This recurrence counts all child multisets exactly once by the first type's multiplicity. For a fixed slope L with b distinct rooted shapes, selecting c copies gives binom(b+c-1,c) multisets (stars and bars). Thus with the sorted list B of (L,b(A,L)) pairs of positive b, the number of possible rooted-center trees is

    M([],k,S) = 1 if k=S=0 else 0
    M((L,b)::rest,k,S)
      = sum_{c=0}^{min(k,floor(S/L))}
          binom(b+c-1,c) M(rest,k-c,S-cL).

When S<kL in a sorted list, this count is zero. This recurrence counts all branch multisets exactly once. No choice of labels or order of branches is involved.

Exact evaluation yields:

|d|A|k|S|list (L,b)|count|
|---:|---:|---:|---:|---|---:|
|6|150|4|22|(2,1),(3,1),(6,24),(10,7),(15,7),(30,8),(50,1)|175|
|9|100|7|71|(2,1),(4,7),(10,5),(20,3)|0|
|10|90|8|74|(2,1),(3,1),(6,20),(9,3),(10,4),(15,3),(18,4),(30,2)|1,985,303|
|12|75|10|70|(3,1),(15,2)|0|
|15|60|13|49|(2,1),(3,1),(4,5),(6,9),(10,2),(12,5),(15,2),(20,1)|155,662|

The branch counts and center counts are independently computed by a Python recursive enumeration and the Lean arithmetic definitions, with no graph enumeration. The total is 2,141,140.

## 3. No duplicate trees from another possible PST center

Every constructed nondesignated branch has two positive poles and must contain a positive child pole, hence has height at least two from its root (depth at least three from c). There are at least four such branches. Suppose the same unrooted tree has a different transfer center c'. If dist(c,c')>=2, choose a nondesignated branch at c not containing c'; a vertex of depth >=3 in it has distance at least five from c'. But every transfer center of a 513-vertex tree has s<=2 by the A57 edge bound, hence eccentricity <=4. Impossible.

If dist(c,c')=1, c' must be a nondesignated branch root (a designated leaf cannot itself be a center). From c', look at the grounded branch rooted at c. It contains the two original designated leaves as child singletons, giving positive total child zero residue W, and the other original nondesignated branches, which have both positive poles of Q. Thus the union of positive child poles has at least two members. The recursive pole-count theorem implies this grounded branch has at least three positive squared root-supported poles. The symmetric support at c' therefore has s>=3, again impossible. This proves unique transfer center. Also exactly two leaves are adjacent to that center (a third leaf would give a zero pole of a nondesignated branch, excluding PST); hence the unordered transferring pair is unique.

A graph isomorphism of two such PST trees must send their unique transferring centers to each other, and therefore must preserve their multiset of rooted branch shapes. Conversely equality of multisets extends to an isomorphism. The preceding rooted count is consequently the actual unrooted isomorphism-class count, not a count of rooted graphs or marked pairs.

## 4. Eccentricity refinement

All branches have height two or three from their roots, hence center eccentricity three or four. A branch has height two precisely when every child divisor is 1 or L (a star or leaf, not an intermediate stars-of-stars child). For a feasible slope L this is possible exactly when L-1 divides 18, and then there is exactly one such branch shape: 18/(L-1) leaf children and all remaining children stars. The strict deficit inequality ensures the number of leaves is positive and less than n. Restrict B to these slopes and replace every b by one in M. The resulting eccentricity-three counts for d=6,9,10,12,15 are respectively 0,0,0,0,11. All remaining 2,141,129 trees have center eccentricity four.

## 5. Formal evidence and limitations

[Lean arithmetic certificate](../sims/PSTMinimalCensus13.lean), blob 2da1f9228f20220f8c4dec00f69a02d136d0a47f, 16 named theorem declarations checked with Lean 4.36.0-rc2, -DwarningAsError=true; standard axioms only. It proves the exact support-gap equality case under l>=2, the complete five-center table and no-star test, and evaluates the child-count and center-count recurrences in the kernel (decide +kernel), including the exact eccentricity counts. The recurrence correctness, spectral reduction and isomorphism argument are analytic; not a claim of full graph-theoretic Lean formalization. Independent source priority and mathematical review of the companion required.
