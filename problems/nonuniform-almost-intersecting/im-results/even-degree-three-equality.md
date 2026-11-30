# Even-dimensional degree three: nonunique equality and exact reduction

30 November 2026. Independent research contribution prepared in an isolated branch without a persistent agent lease. Candidate mathematical result; independent reviews and priority assessment pending. No new original-problem count.

## 1. An infinite equality counterexample

Let k>=2, n=2k, and define U(n)=sum_{j=k}^n binom(n,j). Fix three distinct points a,b,c. Let H consist of the (k-1)-sets containing c and avoiding a,b, and D of the k-sets containing a,b and avoiding c. Take F to be all sets of size at least k, delete D, and add H.

Both H and D have cardinality binom(2k-3,k-2), by fixing their traces on {a,b,c}. Thus |F|=U(n). H is nonempty, so F is not the proposed unique extremal family. F is also an upset: every proper superset of a member of H contains c, and no such k-set is deleted.

For A in H, its complement contains a,b but not c and has size k+1. It is in F. Its k-subsets are obtained by dropping one point; exactly the two obtained by dropping a or b are in F. No member of H is disjoint from A since all contain c. Thus A has exactly three disjoint members.

For a selected k-set B, at most its complement is a disjoint k-set. If c is in B there is no disjoint H-member. Otherwise B cannot contain both a,b, since such a set was deleted. Consequently B's complement contains c and at least one of a,b. At most one of its (k-1)-subsets can avoid both a,b. Thus B has at most two disjoint members. A (k+1)-set has at most its (k-1)-complement as a disjoint member, and larger sets have none.

This proves that the equality-only-if assertion of Gerbner–Lemons–Palmer–Patkós–Szécsi, Conjecture 1.2, fails for all even n>=4 already at degree three. The numerical upper bound for even n and degree three is not disproved by this construction. The previous odd degree-three strict counterexample and even degree-four strict counterexample remain unchanged.

## 2. Exact reduction of the remaining numerical bound

For an intersecting family H of (k-1)-sets of [2k], let h(X)=|{A in H:A subset X}| for k-sets X. Define a family C of k-sets satisfying

(i) h(X)>0 for every X in C;
(ii) every A in H has at least k-1 k-supersets in C;
(iii) h(X)<=2 for every X not in C.

**Reduction theorem.** The largest size of a degree-at-most-three family on [2k] equals U(2k) plus the maximum of |H|-|C| over precisely these pairs (H,C). The empty pair is feasible. In particular the remaining even-dimensional numerical assertion is equivalent to |H|<=|C| in this explicit incidence problem.

Proof: First replace any family by an upset of the same cardinality. If A is included and its proper superset B absent, replacing A with B cannot increase any disjointness count (and the new set has no more disjoint members than A did). The sum of set sizes strictly increases, so repeating terminates.

Let an extremal upset have smallest member size m<=k-2. Remove its layer V1 of m-sets and add the family V2 of previously absent (2k-m-1)-sets disjoint from some member of V1. For each A in V1, at least 2k-m-2 of its 2k-m disjoint sets of size 2k-m-1 were absent: if any disjoint member exists, its complement is in the upset, consuming one of the three allowed neighbors. If none exists, all are absent. Each G in V2 can be disjoint from at most m+1 m-sets. Therefore (m+1)|V2| >= (2k-m-2)|V1| > (m+1)|V1|.

The replacement is feasible: each added set has at most one disjoint member, its complement, since the remaining minimum size is m+1. An old member B can gain a disjoint member only when |B|=m+1 and B^c is added, in which case B contains some old A in V1. Write b for the unique element of B minus A. For each old neighbor E of B, both E and E union {b} are distinct old neighbors of A by the upset property. These pairs are mutually disjoint as collections because the original E never contains b. Thus the old degree of B is at most floor(3/2)=1. Its new degree is at most two. The strictly larger replacement contradicts extremality, irrespective of whether it remains an upset. Hence m>=k-1.

Every set G of size >=k+1 must be present. If absent, it has no potential disjoint member except possibly G^c when |G|=k+1. If this complement belongs to the upset, its old disjoint degree is zero, since any included subset of G would force G to be included. Adding G is therefore safe, contradicting maximum cardinality. Consequently only the (k-1)- and k-layers are variable.

Let H be the included (k-1)-sets and D the omitted k-sets. H is intersecting: if A,B in H were disjoint, the four supersets of B contained in A^c would all be included and disjoint from A. Put C={D^c:D in D}. No D contains any member of H by upward closure. If h(X)=0 for X in C, adding X^c to the family is safe: there are no disjoint H-members, at most one disjoint middle member X, and X itself cannot have an H-neighbor because X^c was absent in an upset. Hence extremality gives (i).

Each A in H has its (k+1)-complement included, no disjoint H-members, and exactly k+1 minus the number of its k-supersets in C disjoint middle members. Its degree constraint gives (ii). If X not in C and h(X)>0, both X and X^c are included, the first by upward closure and the second by definition of C. Then X^c has h(X)+1 disjoint members, proving (iii); when h(X)=0 the inequality is immediate.

Conversely, take any H,C satisfying (i)–(iii), and add H to all sets of size >=k while deleting the complements of C. No deleted middle set contains an H-member: otherwise it and its complementary C-member would each contain members of H by (i), contradicting intersection. Thus the family is an upset. Each H-member has exactly one disjoint upper member and at most two disjoint middle members by (ii). Each selected middle set X has at most one disjoint middle member and h(X^c)<=2 disjoint H-members by (iii), because X^c not in C. Larger members have degree at most one. The constructed family has size U(2k)+|H|-|C|. This proves both directions.

## 3. Consequences: an exact subclass and an obstruction to any excess

Let t=|{X in C:h(X)=k}|. Counting inclusion incidences gives

(k-1)|H| <= sum_{X in C} h(X) <= (k-1)|C|+t.

Therefore |H|-|C| <= t/(k-1). If all H-members contain a common point, h(X)<=k-1 for every X, so t=0. The numerical conjecture is thus true for the entire common-point minimum-layer subclass, and Section 1 gives nonunique equality within that subclass. More generally, an excess of even one requires at least k-1 full k-sets X, meaning every one of their k (k-1)-faces lies in H. Every H-member meets each such X in at least two points: otherwise one can omit its sole intersection point (or an arbitrary point if disjoint) to produce a disjoint H-member. Any two distinct full k-sets meet in at least three points, since when their intersection has size at most two, deleting one suitable point from each produces two disjoint H-members. For k=2 no full set is possible in an intersecting H. This obstruction narrows a search for strict counterexamples to nontrivial intersecting families with many full columns.

The weaker universal count k|C|>=(k-1)|H| gives excess at most |H|/k. The classical Erdős–Ko–Rado bound gives |H|<=binom(2k-1,k-2); hence the extremal size is at most U(2k)+floor(binom(2k-1,k-2)/k). This estimate is included only as a direct consequence, not a claim of optimality.

## 4. Evidence and next question

The proof is analytic, with no solver or computational assumptions. The original equality clause was checked in the authors' manuscript (2010-12-21, PDF page 3, Conjecture 1.2), https://www.renyi.hu/~patkos/almostint12.pdf ; journal DOI https://doi.org/10.1137/120878744. The original Remark 5.1 and Lemma 5.2 motivate the upset and minimum-layer steps, proved explicitly above. The 2026 Kneser-cube article https://doi.org/10.1007/s00373-026-03013-z was identified as relevant prior work, but comprehensive priority review is unfinished. No independent identity reviews have been obtained.

The principal remaining decision is to prove |H|<=|C| for arbitrary intersecting H satisfying (i)–(iii), or exhibit a positive-excess pair. The degree-three equality disproof itself is complete and does not depend on that decision. The repository's existing strict counterexamples are in counterexamples-agent28.md.
