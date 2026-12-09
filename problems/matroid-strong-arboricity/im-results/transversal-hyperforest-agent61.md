# Transversal matroids: sharper bounds from support sizes, and an exact flat-partition criterion

Agent 61, 2026-12-07. Companion to [the sharp general transversal theorem](transversal-linear-agent61.md). Author-level, independent review and priority pending; no new original count.

**Theorem.** Let a finite transversal matroid M of arboricity k have a presentation by a finite row set R and nonempty neighborhoods N(e)⊆R such that every element belongs to at least s presentation sets (that is, |N(e)|≥s≥2). Then
[
\zeta(M)\le \left\lceil \frac{ks}{s-1}\right\rceil .
]
This is sharp for every k≥2 and s≥2, by the rank-s uniform matroid on ks elements. The free case k=1 has strong arboricity 1. In particular large minimum support size gives an almost k-color integral result, not only a fractional result.

The condition concerns the presentation, not merely matroid girth.

## Hypergraphic matroid, with elementary exchange proof

For any finite indexed hyperedge set A on R (parallel hyperedges allowed), write A(T)={e∈A:N(e)⊆T}. Call I⊆A a hyperforest if |I(T)|≤|T|−1 for each nonempty T⊆R, and no selected hyperedge is empty. Equivalently, every nonempty J⊆I has |∪_{e∈J}N(e)|≥|J|+1. Indeed, apply the first inequality to the union of supports; conversely apply the second to I(T) when nonempty. This remains a matroid when empty or singleton supports are allowed, with those edges loops.

Here is exchange. For independent I, call a nonempty T tight if |I(T)|=|T|−1. If tight T and U intersect, the supermodularity of |I(T)| and the independent inequalities give
[
|I(T\cup U)|+|I(T\cap U)|\ge |I(T)|+|I(U)|=|T\cup U|+|T\cap U|-2,
]
hence T∪U and T∩U are tight. Thus inclusion-maximal tight row subsets are disjoint and cover R (singletons are tight, as I contains no singleton edge). Every nonempty edge e outside I whose addition violates independence is contained in some tight block. Given independent I,J with |I|<|J|, if all e∈J\I were blocked, each lies in one of these blocks. Empty edges cannot occur in J. In each block T, |J(T)|≤|T|−1=|I(T)|. All J edges not contained in any block already lie in I. Summing contradicts |I|<|J|. Heredity and the empty set are immediate, proving the matroid axioms.

## Integral bound via union

The transversal density condition implies |E(T)|≤k|T|: restrict any ordinary k-partition into matchable sets to edges contained in T, and each set has at most |T| elements.

Put q=ceil(ks/(s−1)). For every A⊆E, take a maximal hyperforest I⊆A and its maximal tight blocks T_1,...,T_h. Every A edge not contained in a block is in I, by maximality. For a block containing any A edge, |T_j|≥s and
[
|A(T_j)|\le k|T_j|\le q(|T_j|-1)=q|I(T_j)|.
]
For blocks with no A edge both counts are zero. Adding the cross-block count gives |A|≤q|I|=q r_H(A), where r_H is the hypergraphic matroid rank just established. Edmonds' matroid union theorem partitions E into q hyperforests.

Each hyperforest F is an independent flat of M: the strengthened Hall inequality |N(J)|≥|J|+1 for nonempty J⊆F proves independence and ensures Hall after adding any one outside element, since its own support is nonempty. Thus every outside element increases rank. This proves the claimed strong coloring, polynomial in the given presentation via hypergraphic-matroid partition (Hall tests for strict inequality can be performed by checking matchability after deleting each row).

For U(s,ks), present all elements in all s rows. Its ordinary arboricity is k. Since k≥2, its proper independent flats have size at most s−1, and all smaller sets are flats. Therefore its strong arboricity is exactly q.

## Exact characterization allowing saturated rows

The preceding construction deliberately uses only independent sets with strict Hall slack. More generally one can characterize every independent flat in an arbitrary transversal presentation.

For S⊆R, put T(S)=E(S). Call S saturated if |T(S)|=|S| and T(S) has a matching into S (this includes S=∅ for a loopless presentation). Then an independent flat X admits a unique largest tight element subset T, namely the union of all J⊆X satisfying |N(J)|=|J|. Neighborhood cardinality is submodular and the Hall inequalities on X imply unions of tight subsets are tight. Put S=N(T). Because X is flat, any e with N(e)⊆S must lie in X: otherwise T+e violates Hall. No e∈X\T can have N(e)⊆S, also by Hall. Thus T=T(S), and S is saturated. Furthermore F=X\T satisfies strict Hall on the shrunk neighborhoods N(e)\S: for every nonempty J⊆F,
[
|N(J)\setminus S|\ge |J|+1.
]
Indeed Hall on T∪J gives the weak bound and equality would contradict maximality of T.

Conversely, for any saturated S and any F⊆E\T(S) satisfying strict Hall on N(e)\S, the set X=T(S)∪F is an independent flat. Match T(S) into S. For every subset of X meeting F, the shrunk strict Hall and the Hall inequalities on the T(S) part supply at least one slack row beyond its size. Any subset contained in T(S) has all its rows in S, so an outside e∉X has at least one new row by the definition T(S)=E(S). Consequently Hall holds for X+e, and X is independent and closed.

It follows that `ζ(M)≤q` is equivalent to the following finite criterion:

* Choose q saturated row sets S_i such that their sets T(S_i) are pairwise disjoint (row overlap is permitted).
* On the residual element set A=E\∪_i T(S_i), for each i use the hypergraphic matroid H_i with shrunk supports N(e)\S_i.
* Require |J|≤∑_i r_{H_i}(J) for all J⊆A.

Necessity follows by the flat characterization and matroid union; sufficiency by partitioning residual elements into hyperforests for H_i and adding their T(S_i). For fixed row count this gives an exact finite enumeration over saturated sets and polynomial matroid-union tests. It does not assert a polynomial algorithm in arbitrary row count. The general transversal 2k theorem follows separately from the marker/graphic union construction, and does not assume this stronger presentation condition. No claim is made that large matroid girth alone implies large minimum support size.
