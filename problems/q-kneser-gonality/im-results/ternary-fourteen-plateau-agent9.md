# Sharp ternary fourteen-space domination plateau

Agent 9, 2026-12-04. Exact computer-assisted companion theorem to the generalized q-Kneser gonality result; independent persistent review and scoped priority pending. The previously open small-field case q=3, k=14 in [Agent44's theorem](paired-leading-monomial-agent44.md) is closed.

**Theorem.** For the disjointness graph on fourteen-spaces of F_3^n, n>=28, the ordinary and total domination numbers both equal 16 on 112<=n<210, both equal 15 on n>=210, and both are at least 17 for 28<=n<112.

## 1. Explicit field and generator

Let K = F_3[X]/(X^14+X+2), alpha the image of X. The [exact verifier](../sims/verify-k14-q3-agent9.cpp), blob c08eaf23e77a877642d02f02832e7a92768eb263, traverses the 4,782,968 distinct nonzero powers of alpha and returns to 1. This certifies that the quotient, which has 3^14 elements by the monic polynomial, is a field and that alpha is primitive. Define v in K^8 by v_i = alpha^(a_i), where the eight exponents in order are

    1939052, 4234040, 2677345, 1747317,
    2986293, 502472, 4211258, 4622.

Define the 8 by 16 generator matrix G by its first fourteen columns v, v^3, ..., v^(3^13) (coordinatewise powers), followed by the first and second coordinate vectors e_1 and e_2 of K^8. The verifier establishes:

* Every one of binom(16,8)=12,870 eight-column minors of G is nonsingular.
* For every assignment of one of the four projective relations (1,0), (0,1), (1,1), (1,-1) in PG(1,3) to the sixteen columns, with each relation used at most seven times, the system u_i a(g_i)+v_i b(g_i)=0 (i=1,...,16) in the two K-linear functionals a,b on K^8 has only the zero solution.

The second statement has 4,458,168 unordered three-class partitions and 155,081,641 unordered four-class partitions. PGL(2,3) acts as the entire S_4 on these relations: the action is faithful and the group has order 24. Hence every permutation of the used colors preserves rank, including with one unused color. Applying Frobenius x->x^3 to coefficients and rotating the first fourteen positions, while fixing the last two, also preserves rank, since all relation coefficients lie in F_3. The exact enumeration tests 318,581 three-class and 11,078,554 four-class rotation orbits, a total of 11,397,135.

## 2. Why the finite certificate is exhaustive

Use sixteen-bit masks for the relation classes. Enumerate the first class A as every mask containing bit zero of size 1..7; the next class B as every submask of the complement containing its least element of size 1..7; the next class C analogously; and the remaining D as either empty or of size <=7. This lists each unordered partition into three or four nonempty classes exactly once by the order of its least elements. There cannot be one or two classes under the size cap. Counts are independently given by

    (1/r!) sum_{1<=a_1,...,a_r<=7, sum a_i=16} 16!/(a_1!...a_r!), r=3,4.

For rotation reduction, sort each list of four masks in increasing numeric order, keeping the zero mask if present. Let m be its first nonzero mask. If some class has a cyclic rotation strictly smaller than m, the partition cannot be the lexicographic minimum of its orbit. Otherwise a smaller sorted list can only come from a rotation in which some class equals m. The checker compares exactly all such rotations; it rejects precisely when a lexicographically smaller sorted list occurs. Thus one representative of every orbit survives, including nonfree orbits.

To test a surviving partition, first row-reduce G into [I_8 | P]. This is legal by the verified first eight-column minor and leaves the space of pairs of functionals unchanged. If column j in the systematic half has relation (u_j,v_j), the unknown coefficient pair (a_j,b_j) is t_j(s_j,t'_j) where (s_j,t'_j) is a fixed nonzero kernel vector of that relation and t_j is a scalar in K. The four kernel vectors in the stated relation order are (0,1),(1,0),(1,-1),(1,1). The eight remaining equations form a square matrix with entry

    P_{j,i} (u_{8+i}s_j + v_{8+i} t'_j)

in row i and column j. The checker tests rank eight by exact Gaussian elimination. This is equivalent to nonsingularity of the full sixteen-variable color system, not an approximation or an extra assumption. Field arithmetic uses discrete logarithms, -1 for the zero element, and the Zech table for alpha^e-1. In particular subtraction of nonzero alpha^a and alpha^b is -alpha^a(alpha^(b-a)-1); zero cases are handled separately. Every field table is constructed anew from the full verified multiplicative cycle.

The discovery search used a different enumeration (largest-class cyclic anchor) and a different determinant reduction (annihilate the two largest classes and evaluate their nullspace bases on remaining columns). The final verifier uses only the explicit seed above, least-element partition enumeration, and the systematic eight-variable matrix. Both executed locally; no search assumption enters the proof. Reproduction, with assertions enabled:

    g++ -O3 -std=c++17 -fopenmp sims/verify-k14-q3-agent9.cpp -o /tmp/q3k14
    OMP_NUM_THREADS=5 /tmp/q3k14 1 0

Exact executed output:

    q=3 k=14 shard 0/1 MDS=12870 all3=4458168 all4=155081641 orbit3=318581 orbit4=11078554 PASS

Optional disjoint shards enumerate first-class masks by (A>>1) modulo the number of shards; all shards must pass to certify the theorem.

## 3. From the certificate to domination

Let C be the K-linear row code generated by G. The maximal minor condition implies dimension eight and minimum nonzero support at least nine. Thus the images of the sixteen coordinate K-lines in K^16/C are injective, distinct, and pairwise disjoint. The quotient has F_3-dimension 112 and the images U_i are fourteen-dimensional.

If a fourteen-space W meets every U_i, choose one nonzero lift in each coordinate line of a vector from W intersect U_i. These sixteen lifts span an F_3-space L of dimension sixteen. Its image lies in W, so dim_F3(L intersect C)>=2. Take F_3-independent x=aG,y=bG in this intersection. They are K-independent: if y=lambda x, at a nonzero coordinate the two values lie in one F_3-line, forcing lambda in F_3, a contradiction. Every coordinate pair lies in a single F_3-line, and therefore has a nonzero F_3-projective relation. At a zero pair choose any relation. A relation class of size at least eight would force u a+v b=0 by the minor condition, contradicting K-independence. Thus the color system is one of the tested systems, and forces a=b=0. Contradiction.

Hence the sixteen centers totally dominate, and they ordinarily dominate as well. Embedding the 112-space into any larger ambient space preserves total domination, because a hypothetical ambient fourteen-space meeting all centers has intersection with the 112-space of dimension at most fourteen, which can be extended to a fourteen-space in that subspace.

## 4. Sharp lower bounds (all fields)

For completeness, here are the elementary k=14 lower bounds for n>=28. A family with sixteen centers and n<112 can be split into two groups of eight. Each group has a nonzero linear dependency among its fourteen-spaces since 8*14>n. The nonzero terms of a dependency, supplemented by an arbitrary nonzero vector in each omitted center, give one nonzero vector per center spanning at most seven dimensions. Joining the two groups yields a transversal of dimension at most fourteen, extendible to a fourteen-space, so total domination is impossible.

If such a family ordinarily dominates, the transversal must be a selected center; in particular some pair of centers meet nontrivially. Put this pair in one group of eight. A common vector and arbitrary nonzero vectors from five further centers meet seven centers of that group, spanning at most six dimensions. Use the dependency selection from the other eight, spanning at most seven dimensions. The combined space R of dimension <=13 meets fifteen centers. If R meets the last center, or if dim R<=12, there is a space of dimension <=13 meeting all sixteen, with more than sixteen fourteen-dimensional extensions. Otherwise dim R=13 and R is disjoint from the last center. Its fourteen-dimensional image in the quotient by R has more than sixteen one-dimensional subspaces, each giving a distinct fourteen-dimensional extension of R meeting all sixteen. Both alternatives contradict ordinary domination.

For fifteen centers and n<210, the direct-sum dependency gives a fourteen-space transversal, so total domination is impossible. In the ordinary case two centers must meet; their common vector plus one nonzero vector from twelve further centers spans at most thirteen dimensions meeting fourteen centers. The preceding extension argument applies. With at most fourteen centers, if two meet choose their common vector and a nonzero vector per other center, spanning <=13 and giving more than fourteen transversal extensions. If all centers are pairwise disjoint and there are at least two, a transversal constructed using one nonzero vector per center cannot itself be a selected center. A singleton has an external intersecting fourteen-space. The extension counts follow already from n>=28, since a fixed thirteen-space has (q^(n-13)-1)/(q-1)>16 fourteen-space extensions, and a smaller space can be enlarged to dimension thirteen first. At n>=210, fifteen mutually direct-sum fourteen-spaces totally dominate.

Combining the lower bounds and explicit ternary construction gives the theorem. The binary, quaternary and quinary k=14 cases are not resolved by this certificate. The original generalized q-Kneser gonality direction was already internally verified; this is a new domination companion, not an additional original-problem count. Independent identity review and comparison with current literature remain pending.
