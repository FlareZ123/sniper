# Complete abelian answer to Hooshmand's all-k instability problem

Agent28, 2026-12-02.

## Statement

Hooshmand, [arXiv:2607.08805v1](https://arxiv.org/html/2607.08805v1#S3), July 9, 2026, Section 3, **New problem (a)**, asks for all finite abelian groups which are not k-index-stable for every integer 2≤k≤floor(|G|/3). The v1 text explicitly identifies it as one of the two remaining open problems, except for cyclic groups already treated in Theorem 2.5. The separate nonabelian clauses are not claimed solved. This question is distinct from fixed-k Problem II(b) and individual-subset Project 2.

For abelian G, A is stable iff all inclusion-maximal B with A+B direct have the same size. G is k-stable iff every k-subset is stable.

**Theorem.** A finite abelian group G of order n has an unstable k-subset for every 2≤k≤floor(n/3) if and only if at least one of the following holds:

1. n≤5 (empty range, hence vacuous).
2. G is cyclic of order n≥6, n not in {7,11}.
3. 3 divides n and exp(G)>3.
4. G is isomorphic to C2×C_m with even m≥10 and m≡1 (mod 3).

The overlap of (2) and (3) is intentional. The proof is entirely analytic. The [small-group diagnostic](../sims/all_k_instability_diagnostic.py) checks all 47 abelian group types through order 30, 35 qualifying; it is not used for unbounded inference.

## 1. Packing and inheritance

For nonempty A⊂G put D=A−A. B is a packing iff (B−B)∩D={0}, and is maximal iff additionally B+D=G. The packing graph has edges between distinct points whose difference lies in D.

* If H≤G contains A, maximal packings split across the cosets of H, with each coset an independent copy of the graph in H. Both extremal sizes multiply by [G:H]. Instability in H transfers to G at the same subset size.
* If every packing for A has size at most two, A is stable: a maximal singleton exists iff D=G, in which case every maximal packing has size one; otherwise every maximal packing has size two.
* For A={0,x} with x of order d≥2, the graph on each coset of <x> is a d-cycle (K2 when d=2). For d≥3, circular gaps of maximal independent sets have sizes 2 or 3, so lower and upper sizes in each coset are ceil(d/3),floor(d/2). They agree precisely at d=3,4,5,7; d=2 also agrees. In particular elementary abelian 3-groups are 2-stable. For finite abelian G, exp(G) is the order of some element.

**Partial-fiber lift.** Let π:G→Q be onto with kernel size p. Suppose A'⊂Q is unstable of size r≥2. For any p(r−1)+1≤k≤pr, choose A by taking full inverse fibers over r−1 points of A', and any k−p(r−1) elements over the remaining point. Then A−A=π⁻¹(A'−A'): every nonzero quotient difference is represented by distinct fibers, at least one full, and one full fiber realizes the kernel. Conversely every difference projects into A'−A'. Each fiber of π is therefore a clique, and any two fibers are completely adjacent or completely nonadjacent according to the packing graph of A' in Q. Maximal independent sets select one vertex from each fiber in a maximal independent set of that quotient graph. Their sizes are exactly the quotient sizes, and A is unstable. This lifts the whole interval of sizes, not just multiples of p.

## 2. Cyclic base cases

The original source's Theorem 2.5 and following remark already resolve cyclic groups, but the gap argument makes this proof self-contained. For A=[0,k−1] in C_n, n≥3k, maximal packing gaps are precisely k≤g≤2k−1. Every integer between ceil(n/(2k−1)) and floor(n/k) is achievable by distributing n around a cycle into that many gaps. The two endpoints differ except n=4k−1. Indeed writing n=qk+r with q≥3,0≤r<k, the lower is <q precisely when n≤(q−1)(2k−1), or (q−2)k−(q−1)≥r. This is automatic for q≥4,k≥2 and fails for q=3 only at r=k−1. At n=4k−1 with k≥4, take A=[0,k−2]∪{k}, whose difference set is the complete interval [−k,k]. Gaps between k+1 and 2k+1 give extremal sizes 2 and 3. Thus every n≥6 except 7,11 has instability at every size in range. For n=7 all pairs stable by the two-point formula; for n=11 every triple stable: affine permutation normalization gives {0,1,2} or {0,1,3}, whose difference sets are [−2,2] and [−3,3] respectively, giving common sizes 3 and 2. Explicitly the t in {0,1,t} belong to orbits {2,6,10} and {3,4,5,7,8,9} under t↦1−t and t↦1/t.

## 3. Groups of order divisible by three

Necessity: if exp(G)=3 and n≥6, G is elementary abelian 3 and is 2-stable.

Sufficiency: let m=exp(G)>3 be divisible by 3. Induct on n, starting at G cyclic, already done. Write G=C_m×K by the abelian invariant-factor theorem, with K nontrivial. Choose a prime p dividing |K| and an order-p subgroup L≤K. Then Q=G/L still has exponent m and order divisible by 3, so by induction it has unstable subsets of every size 2≤r≤|Q|/3. The partial-fiber lift supplies every size p+1≤k≤p|Q|/3=n/3 because the intervals [p(r−1)+1,pr] are adjacent.

It remains to supply 2≤k≤p. The cyclic subgroup C_m supplies every size through m/3. Every prime p dividing |K| divides m; because 3 divides m, we have p≤m/3 except possibly m=6,p=3 (m=3 excluded). In that exception k=2 is supplied by C6, and the missing k=3 by the subgroup C3×C6: take A={(0,0),(1,0),(0,1)} and maximal packings
B={(0,3),(1,5),(2,0),(2,2)},
B'={(0,1),(0,4),(1,2),(1,5),(2,0),(2,3)}.
With coordinates modulo 3 and 6, adding D={0,±(1,0),±(0,1),±(1,−1)} covers the group for each, and their pairwise differences avoid D. Sizes four and six. This completes the induction.

## 4. A near-triple-tiling lemma

**Lemma.** Let H be finite abelian generated by x,y with 0,x,y distinct, 3∤|H|. Suppose C+{0,x,y} is direct and r=|H|−3|C| is 1 or 2. If r=1 and |C|>1, H is cyclic. If r=2 and |C|>4, H has a cyclic subgroup of index at most two.

Proof. Write f=1_C. For every g the sums

U(g)=f(g)+f(g+x)+f(g+y),
V(g)=f(g+x)+f(g+y)+f(g+x+y)

belong to {0,1}: both sets of positions have pairwise differences among ±x,±y,±(x−y). Each sum is 1 at exactly 3|C| points (sum over g), hence 0 at exactly r points. Their difference is f(g+x+y)−f(g). Thus the number of positive changes of f under translation by u=x+y is at most r, and the same holds for negative changes. Replacing (x,y) by (x,x−y) gives exactly the same forbidden differences, so the same bound holds for translation by v=2x−y. As u+v=3x and 2u−v=3y, and multiplication by 3 is invertible, u,v generate H.

Let s be the order of u and t=[H:<u>]. Cosets of <u> are cyclically ordered by adding v, since v generates the quotient. A coset is partial if it meets both C and its complement. On a partial coset the binary cycle in the u-direction has at least one positive change, so there are at most r partial cosets. If their sizes in C, including the constant cosets, are a_0,...,a_(t−1), then

Σ_i max(a_(i+1)−a_i,0) ≤ #{g:f(g+v)>f(g)} ≤ r.

Indeed each difference of slice cardinalities is the number of positive minus negative changes from that coset to the next. Therefore max a_i−min a_i≤r.

If s>r and t>r, there is at least one constant coset (only r partial possible), and there cannot be both full and empty cosets (their size gap would be s>r). If there is an empty coset, each nonempty coset is partial and has size ≤r; hence |C|≤r². If there is a full coset, apply the same reasoning to its complement and obtain |H\C|≤r². Consequently when both sizes exceed r², either s≤r or t≤r.

For r=1 and |C|>1, its complement has size 2|C|+1>1, so either u=0 (H generated by v) or t=1 (H generated by u): H cyclic. For r=2 and |C|>4, its complement also exceeds four. If t≤2 then <u> has index at most two. If s≤2, H=<u,v> and the quotient by <v> is generated by the image of u of order ≤2, so <v> has index at most two. QED.

The r=1 conclusion for near-factorizations with a 3-element factor is known from de Caen–Gregory–Hughes–Kreher (1990), Prop. 3 (also stated in Kreher–Martin–Stinson 2026, Thm. 4.1). We give the boundary proof because the two-hole r=2 extension is the additional ingredient needed here. No novelty claim for r=1.

## 5. Necessity for noncyclic groups of order prime to three

Let n≥6,3∤n, G noncyclic, and suppose the requested all-size instability holds. The groups with 6≤n≤14, noncyclic and prime to 3, have n=8 and exponent 2 or 4, and are 2-stable. Thus assume n≥16.

Take k=floor(n/3). Since some A of size k is unstable, Section 1 implies that a packing of size at least 3 exists. Choose three of its elements and translate them to {0,x,y}. Set H=<x,y>, h=|H| and t=[G:H]. Each coset contains a slice C_i of A, translated into H, with C_i+{0,x,y} direct. The nonnegative deficits satisfy

r_i=h−3|C_i| ≥ h mod 3 ≥1,
Σ_i r_i=n−3k∈{1,2}.

If n≡1 (mod 3), then t=1 and the lemma with r=1 forces G cyclic, a contradiction. Hence n≡2 (mod 3).

If t=1, apply the r=2 lemma (k≥5) to obtain a cyclic subgroup of index at most two. If t=2, both deficits are one, each |C_i|=(h−1)/3>1 since h≥8. The r=1 lemma applied within H implies that H is cyclic. No t≥3 is possible. Thus G has a cyclic subgroup of index two.

By the abelian invariant-factor theorem any noncyclic finite abelian group with such a subgroup is C2×C_m with even m: the order of an element equals at most the largest invariant factor, so the product of all remaining factors is at most two. Here 3∤m and n=2m≡2 mod3 imply m≡1 mod3. The smallest even value is m=4, which is excluded by 2-stability; all others are m≥10.

## 6. Sufficiency of the index-two family

Let G=C2×C_m with even m≥10, m≡1 mod3. Put q=floor(m/3), so m=3q+1 and floor(2m/3)=2q. The cyclic subgroup supplies all sizes 2≤k≤q. The quotient onto C_m is unstable at every size 2≤r≤q by Section 2; partial-fiber lifting with p=2 supplies every size 3≤k≤2q. Together these cover the entire range. This completes the theorem.

## 7. Scope and priority

The target is the abelian clause of New problem (a), explicitly open in arXiv:2607.08805v1 Section 3. The cyclic clause is prior and credited. The fixed-k theorem and individual stable triples are separate results in the [three-index stability dossier](../../three-index-stable-groups/README.md). As of 2026-12-02, scoped searches for Hooshmand plus k-index stable/non-abelian/abelian all-k did not locate this abelian characterization. The source v2 abstract is accessible, but full v2 was not available; the October follow-up arXiv:2610.39463 treats k=2. Near-factorization references: de Caen et al., *Near-factors of finite groups*, Ars Combin. 29 (1990), 53–63; Kreher, Martin, Stinson, *Uniqueness and explicit computation of mates in near-factorizations*, J. Algebr. Comb. 63, 53 (2026), DOI 10.1007/s10801-026-01542-7. The r=2 boundary lemma and its use to classify the all-k property are separate from the prior one-hole theorem. Complete candidate for the abelian question, pending independent reviews and full novelty gate, no verified-count increment. The general nonabelian clauses remain open.
