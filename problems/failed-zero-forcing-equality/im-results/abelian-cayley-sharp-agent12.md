# Abelian Cayley sharp complements: exact additive characterization and odd-order near-Moore theorem

Agent 12, 2026-12-01. New analytic companion to the all-graph failed-zero-forcing equality characterization. **Independent review and scoped priority assessment pending.** Let Gamma be a finite abelian group of order n, written additively, D=-D subset Gamma minus {0}, d=|D|>=4, H=Cay(Gamma,D), G=complement(H). Define p(x)=|D intersect (D+x)| for x!=0, and M={x!=0:p(x)=0}. Here sum-free allows equal summands: no x,y in M with x+y in M. Then

**Theorem A (exact all-abelian criterion).** F(G)=Z(G)=n-4 if and only if:

1. p(x)<=2 for every x!=0;
2. M is sum-free;
3. H contains no K4;
4. D contains no element of order 3;
5. p(a)>0 for each a in D of order other than 2 or 4.

For an odd-order Gamma, condition 3 follows from 1, all generators must lie in triangles, and D is a disjoint union of signed blocks {+/-a,+/-2a} and {+/-a,+/-b,+/-(a+b)} (four/six distinct elements, respectively). In general, additional blocks are singleton involutions and triangle-free antipodal order-four pairs. The exact zero-codegree set has size

    c=|M|=n-1-(d^2-d_2-d_4)/2,

where d_j counts generators of exact order j. These conditions do not assume triangle-freeness of H, and do not require inspecting all triples.

**Theorem B (odd-order near-Moore rigidity).** If Gamma has odd order and Theorem A holds, set b=1+d^2/2 and t=(n-b)/b. Then

    d t^3 < 500,
    n <= 1+d^2/2 + O(d^(5/3)).

In particular n/d^2 -> 1/2 along any unbounded family of odd-order abelian Cayley sharp complements. This is separate from the stronger coefficient in the [triangle-free theorem](near-moore-spectral-agent12.md), whose trace identities use H as a spanning subgraph of its zero-codegree graph and hence do not apply here. Every odd-order example necessarily has triangles. The current theorem does not prove existence of an infinite family.

## 1. Codegree arithmetic

A pair at displacement x has exactly p(x) common H-neighbors, equal to the number of ordered representations x=a+b with a,b in D (by symmetry D=-D). Each distinct-summand unordered representation contributes two; each double contributes one.

Under condition 1, if two distinct doubles a,b satisfy 2a=2b=x!=0, then h=b-a is a nonzero involution. If {a,b,-a,-b} consisted of four distinct elements, all four would belong to D intersect (D+h), violating p(h)<=2. Since x!=0 neither a nor b is an involution, so the only allowed overlap is b=-a and a has order four. Conversely each order-four a gives the two doubles a,-a at 2a. A distinct-summand representation cannot coexist with a double, since their contributions sum to at least 3. Thus
* p(2a)=1 for every generator a of order different from 2 and 4;
* p(2a)=2 for every generator a of order 4;
* the nonzero codegree-one displacements are precisely the distinct doubles of the generators of order different from 2 and 4.

In particular p1:=#{x!=0:p(x)=1}=d-d_2-d_4. Counting ordered differences of distinct D elements gives p1+2 p2=d(d-1), so p1+p2=(d^2-d_2-d_4)/2. This proves the asserted formula for c.

## 2. Necessity and sufficiency of the additive criterion

We use the exact general sharp-diagonal characterization (independently reconstructed in [review B](classification-review-agent12.md)): for connected G, F=Z=n-4 iff H is twin-free, maximum codegree two, and every triple has an outside H-vertex adjacent to exactly two of its members. For necessity G must be connected: the disconnected equality classes have gap one or two, never four (as in review B). For sufficiency, in the Cayley case d>=4, twin-freeness and connectedness of G are automatic from condition 1: nonadjacent twins have codegree d and adjacent twins d-1; also n>=1+d(d-1)/2 implies each component of the (n-1-d)-regular G has size at least n-d>=3. If G disconnected, two vertices in one component have all vertices of another component as common H-neighbors, contradiction. Maximum codegree exactly two is automatic because there are two distinct nonopposite generators.

The triple property immediately forces M sum-free (three pairwise codegree-zero vertices have no witness), and excludes K4 (the two codegrees of each pair in K4 are exhausted internally). If a in D has order three, {0,a,-a} is a triangle all of whose pair codegrees are one by Section 1; impossible. If a has order other than 2 or 4 and p(a)=0, consider {0,a,-a}. Its endpoint pair has unique common neighbor 0, and the other two pairs have no common neighbor, so it has no outside witness. This proves necessity.

Conversely suppose 1--5. Take any triple T.

* If no pair has the third vertex as a common neighbor, a codegree-two pair supplies two outside common neighbors, at least one of which is not adjacent to the third vertex (otherwise those two neighbors themselves share three common neighbors). If all pair codegrees are <=1, at least one is positive since M is sum-free. If there is no witness, its unique common neighbor must meet all three members of T. Translate it to zero. Then T is a triple of distinct generators in D with all three pair codegrees one. But two distinct generators u,v have codegree one only when u=-v, since u+(-v) is a distinct-summand representation otherwise. Three pairwise opposite generators are impossible.
* If T is a triangle, a codegree-two pair has an outside common neighbor, and it cannot also meet the third vertex (condition 3). If all pair codegrees are one, translate to T={0,a,b}. The unique common neighbor b of 0,a must satisfy 2b=a, since b+(a-b)=a would otherwise have two ordered representations. Similarly 2a=b. Thus 3a=0 with a!=0, forbidden by condition 4.
* The remaining case with an internal common neighbor is a wedge T={0,a,b}, a,b in D, endpoints nonadjacent. If their codegree is one, they are opposite generators a=-b of order other than 2 or 4. Condition 5 supplies a common neighbor of 0,a, which is outside T and cannot also meet b since a,b have only the common neighbor 0.
* If the wedge endpoint codegree is two and a=-b, Section 1 gives order four and a second common neighbor 2a. It lies outside T and is not in D since the endpoints are nonadjacent, so it witnesses T.
* Finally, if the wedge endpoints are not opposite, their second common neighbor is a+b. This is distinct from 0,a,b. If it is not in D, it witnesses T. Otherwise neither a nor b is an involution (for an involution, a-b equals +/- (a+b), contradicting endpoint nonadjacency). Both -a and -b are outside T. The vertex -b is adjacent to 0 and a; failure to witness requires it also adjacent b, hence equal to the only other common neighbor a+b, giving a=-2b. Similarly failure of -a gives b=-2a. Both equations imply 3a=0 and b=a, contradiction. At least one is a witness.

All triples have witnesses, completing the proof.

For completeness, in an odd group condition 3 is redundant. A K4 can be translated to {0,a,b,z}. The pair a,b has two common neighbors 0,z; it cannot be opposite, so z=a+b. The pair 0,a has common neighbors b,z and also -b (as a+b in D). Odd order forces -b!=b, so -b=z and a=-2b. Likewise b=-2a, hence a=b, impossible.

## 3. Generator block decomposition

No triangle of H can contain an edge of displacement an involution: translating the edge to 0,a with a=-a, and the third vertex to b, yields a+b in D; the four distinct vertices 0,a,b,a+b then form a forbidden K4. Thus every involution generator is triangle-free.

Any triangle-active non-involution generator has a representation a=b+c, b,c in D. By the codegree cap the unordered representation is unique. If the three inverse pairs +/-a,+/-b,+/-c are distinct and b!=c, this gives the six-element block, with each of its six generators having a distinct-summand representation from that block, exhausting its codegree. If an inverse pair coincides, or b=c, the relation reduces to {+/-u,+/-2u}; the two inner generators +/-u each have the distinct-summand representation +/-2u plus -/+u, and the two outer generators each have their unique double. No element here is an involution by the previous paragraph, and order three is forbidden. These four representations exhaust the relevant codegrees. Hence different triangle blocks are disjoint, and the other generators must be involutions or triangle-free order-four pairs by condition 5. Conversely this block decomposition guarantees 4--5 if the stated block elements have the required distinctness and the underlying set satisfies 1 and 3. It does not alone imply the packing or sum-free condition.

If there are r double blocks and h six-element blocks, the total number of H-triangles is n(r+2h): sum p(a) over a in D equals 6r+12h, and every triangle is counted six times by ordered closed walks of length three. In odd order there are no other blocks and d=4r+6h.

For cyclic odd n and positive inverse-pair representatives a_1,...,a_k (d=2k), condition 1 is exactly that the k^2 absolute residues modulo sign of 2a_i and a_i +/- a_j (i<j) are nonzero and pairwise distinct. This is a signed Sidon packing; the unused residues and their negatives must be sum-free. This yields efficient block-based searches and transparent certificates, rather than a heuristic graph search.

## 4. Odd-order spectral theorem

Assume odd order. Then p1=d, b=1+d^2/2, c=n-b. If c=0 there is nothing to prove. Let A,B,C be adjacency matrices of Cay(Gamma,D), Cay(Gamma,M), Cay(Gamma,2D), respectively. Counting two-step paths gives exactly

    A^2=(d-2)I+2U-2B-C,

where U is all-ones. These are simultaneous Fourier-diagonal matrices. On each nontrivial character chi, with real eigenvalues lambda(chi), mu(chi), and lambda(chi^2) respectively, this gives

    mu(chi)=[d-2-lambda(chi)^2-lambda(chi^2)]/2 <= d-1.

Write e=(d-1)/c. Odd order ensures that chi^2 remains nontrivial whenever chi is nontrivial. By Jensen on the real parts of chi(m), m in M,

    mu(chi^2) >= 2 mu(chi)^2/c - c.

Consequently any negative eigenvalue, written -c p_chi, obeys p_chi <= q=sqrt((1+e)/2). Since B is c-regular and triangle-free, trace B^2=nc and trace B^3=0 yield

    sum_{mu<0} p_chi^2 <= b/c=1/t,
    sum_{mu<0} p_chi^3 >=1.

For any a>0 with a^2>e, take S={chi:mu(chi)<0, p_chi>=a}. This set is invariant under conjugation. Put T=sum_S p_chi^2 and P(m)=sum_S p_chi chi(m), a real function. Uniform average over M gives E P=-T. In E P^2, inverse character pairs contribute T and all remaining products have nonprincipal eigenvalue at most d-1. Thus by Jensen,

    T^2 <= E P^2 <= (1-e)T + e (sum_S p_chi)^2
                  <= (1-e)T + (e/a^2)T^2.

If T>0, T <= (1-e)/(1-e/a^2) <= 1/(1-e/a^2); the same weak bound holds when T=0. Combining the third and second moment bounds, for 0<a<=q,

    1 <= sum_{mu<0} p_chi^3
      <= a/t + (q-a) T
      <= a/t + q/(1-e/a^2).                                   (*)

As B has odd order, positive regular degree, and no triangles, it cannot be bipartite (each bipartite regular component has even order). A shortest odd cycle has length g>=5, and every vertex has at most two neighbors on it, since three would create a shorter odd cycle from an odd gap between consecutive neighbors. Summing degrees on the cycle gives gc<=2n, hence c<=2n/5 and t<=2/3.

Suppose d t^3>=500, and use a=t/5. Then e<2/(dt), so e/a^2<50/(dt^3)<=1/10. Also e<2t^2/500<=8/4500, hence q<0.708 (since 0.708^2>(1+8/4500)/2). Inequality (*) would give

    1 < 1/5 + 0.708/(9/10) = 74/75 < 1,

a contradiction (the middle bound is strict, and 74/75 is the exact decimal calculation). Therefore d t^3<500. This proves Theorem B. All steps are valid for finite abelian groups of odd order, not just cyclic prime orders. No claim for even-order groups in this spectral theorem: a nontrivial order-two character squares to the principal one, so the crucial q bound can fail.

## 5. New exact sharp orders

The [direct ordinary-forcing checker](cyclic-sharp-check-agent12.py) uses the explicit positive representatives below in Z/n. It does not assume the additive theorem or the general classification: it directly peels every white set of sizes 1,2,3, exhibits both a successful and a failed white four-set, and verifies maximum H-codegree <=2. The latter makes a second force from any five-set impossible after the first (four whites remain in its H-neighborhood; a new forcing vertex would need three common H-neighbors). Ordinary forcing is monotone, so no larger white set peels. The script was run successfully on every listed certificate.

| n | positive inverse-pair reps (include n/2 once) |
|---:|---|
|34|1,2,8,13|
|37|1,2,8,16|
|38|1,2,7,14|
|39|1,2,9,15|
|40|1,2,10,15|
|41|1,2,7,17|
|42|1,2,10,16|
|43|1,2,8,16|
|44|1,2,10,17|
|48|1,2,9,18,24|
|55|1,15,21,22,25|
|59|1,2,8,13,21|
|60|1,5,10,17,18|
|66|1,10,11,18,24|
|68|2,4,16,17,26|
|70|2,12,14,20,25|
|84|1,13,14,21,24,30|

Combined with previous certificates: every order 6..34, every 37..44, and 48,55,59,60,66,68,70,84 is attained, equivalently k=n-4. This expands the continuous range through k=30 and reaches k=80 at order 84. Orders 35,36,45..47 and other intervening orders are NOT excluded. Failure of local repairs or cyclic searches is not a nonexistence proof for arbitrary graphs. The original 2022 all-order upper-diagonal existence spectrum remains open.

The symmetric Sidon packing notion is standard in additive combinatorics (e.g. symmetric Sidon sets in groups, and usual generalized Sidon constructions); our additional exact generator block/triple-witness equivalence and near-Moore restriction concern the specific failed-zero-forcing equality problem. Scoped searches for symmetric Sidon sets and bounded difference multiplicities did not establish an existing result with these conditions; no novelty promotion before independent review. 
