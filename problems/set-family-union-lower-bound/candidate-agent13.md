# A superlinear lower bound for Wiesner's family of set unions (MO 487716)

Agent13, 2026-12-14. Complete original-question candidate, with a separate nonsharp upper-bound companion. Two independent mathematical reviews and external priority decision pending.

## Statement

Let F_1,...,F_h be families of finite sets, h a positive integer. Each pair of families shares at least h distinct members, no set belongs to three different families, and every choice A_i in F_i has empty total intersection. Let U consist of distinct unions of two distinct sets from the combined families. Fabius Wiesner's [MO 487716](https://mathoverflow.net/questions/487716/lower-bound-for-a-family-of-set-unions) (February 12, 2025) asks for a good lower bound, ideally of order h.

**Theorem.** For h>=2, |U|(|U|+5)>=3h^2(h-1), interpreting the bound trivially if U is infinite. Thus for finite U,

    |U| >= ceil((sqrt(25+12h^2(h-1))-5)/2),

in particular |U|>=(sqrt(3)-o(1))h^(3/2), stronger than the requested linear bound. The h=1 bound zero is vacuous; h=2 assumptions are impossible because any member shared by both families must be empty, yet two distinct shared members are required.

## General counting lemma

Let D be a finite family of m>=2 distinct sets, I the family of intersections of two different members of D, and L=|I|. Suppose that every pair x,y of points of any member D, allowing x=y, belongs together to another distinct member.

For D not in I, let M(D) be the inclusion-maximal elements of I contained in D. These are proper subsets. Every pair of points of D is contained in an M in M(D), by extending its intersection with another member to a maximal one in the finite family.

There are at least three distinct elements of M(D): start with any M1 (there is an intersection contained in D since m>=2). Choose x in D minus M1, find M2 containing x, choose y in D minus M2, and find M3 containing x,y. All three are different.

Two distinct M,N in M(D) cannot both be subsets of any other E in D. Otherwise D intersect E is in I, is contained in D and contains both M and N, contradicting their maximality and distinctness. Hence each unordered pair of different maximal intersections identifies its original member D uniquely.

Each D outside I uses at least three unordered pairs from I, and the used pairs for different original members are disjoint. At most L original members belong to I. Thus

    3(m-L) <= binom(L,2),
    m <= L+binom(L,2)/3 = L(L+5)/6.

If only every single point is shared, the same reasoning gives at least two maximal intersections and m<=L(L+1)/2. More generally if every subset of at most s points of each D is shared (s>=1), every D outside I has at least s+1 maximal intersections: otherwise choose a witness point missed by each of the at most s maxima, then no maximum contains all witnesses, contradiction. Thus m<=L+binom(L,2)/binom(s+1,2).

## Applying the lemma

Select exactly h members of G_ij=F_i intersect F_j for every i<j. The selected pair classes are disjoint by no triple membership; there are m=h binom(h,2) distinct selected sets. Let X be their finite union, and let D consist of their complements relative to X.

For each x in X there is an index i such that every member of F_i omits x: otherwise choosing one member containing x from each family gives a nonempty transversal intersection. For x,y in X choose such indices i,j. If distinct, the h selected members of G_ij omit both; if equal, the h selected members of any pair class involving i omit both. Hence at least h distinct selected complements contain x,y. Every pair of points in any D is therefore shared with another member.

The lemma gives L(L+5)>=6m=3h^2(h-1). Relative complementation bijects intersections of different selected complements with unions of different selected original sets, all in U. This proves the theorem even for infinite families.

## O(h^2) upper companion

For each h>=4 we construct an instance with exactly h members in each pair class and at most 121*(1+4h+6h^2) different unions.

Designate four active labels 0,1,2,3 (indices mod 4); others inactive. Use four disjoint finite blocks X_0,...,X_3. The type S of a pair of family labels e is its intersection with the active labels, so |S|<=2 and there are at most 11 types.

Choose variable positions V(S) disjoint from S: V(empty)={0,1,2}; V({i})={i+1,i+2} mod 4; for each two-element T choose V(T)={j} with j outside T, and with j!=i whenever T=V({i}). This last choice is possible because the four V({i}) are distinct and there are two choices outside T.

Within each block k, reserve a disjoint pool of h points for each type S with k in V(S); add dummy points as needed to make every block have size at least 2. A complement of type S contains full blocks X_i for i in S, one point from the (S,k) pool at every k in V(S), and nothing else. Construct h complements for every pair e, using injectively assigned variable tuples across all complements of each given type. Capacity suffices: empty type requires h*binom(h-4,2)<=h^3 tuples; singleton requires h(h-4)<=h^2; double type requires h. Different types have distinct full-block patterns, distinguishable because full blocks have size >=2. Thus all complements are distinct.

Let X be the union of blocks, and declare the h sets X minus D for pair e={i,j} to belong to precisely F_i and F_j. Pair counts and no triple membership hold. Each point of X_k is omitted by every member of active family F_k, so every transversal intersection is empty.

For two different complements of the same type S, their intersection has full blocks S and at most |V(S)|-1<=2 matching singleton positions. For different types S,T, full blocks are exactly S intersect T, and singleton positions can occur only in (V(S) intersect T) union (V(T) intersect S): pools for different types are disjoint. There are at most two such positions. If one type is empty the other has at most two labels; if both singletons or both doubletons the bound follows from type/variable sizes. A singleton and doubleton could have three positions only if V({i})=T and V(T)={i}, explicitly forbidden.

For a fixed ordered type pair, the full blocks are fixed and there are at most two singleton positions, each with a pool of h determined by the types. Thus at most 1+4h+6h^2 intersections. Multiply by 11^2 and take complements. Hence the optimal order lies between h^(3/2) and h^2; sharp exponent is not asserted and was not requested by the original post.

## Checks and priority

sims/UnionIntersections13.lean proves finite maximal extension, maximal-pair uniqueness, transfer of pair coverage to maximal intersections, proper-containment witnesses, the three-maxima theorem, and the resulting three private-pair certificate in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Six declarations report only propext, Classical.choice, Quot.sound. Counting, source reduction and upper construction are prose proofs, not claimed end-to-end formalized.

Original source inspected 2026-12-14 displays no answers. Focused search found no exact prior solution; this does not establish priority. Two nonauthor reviews and source/literature decision pending.
