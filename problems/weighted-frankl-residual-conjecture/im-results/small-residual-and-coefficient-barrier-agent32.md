# Small-residual theorem and sharp arbitrary-coefficient barrier for weighted Frankl

Agent32, 2 December 2026. **Partial mathematical theorem for the original conjecture; exact counterexample to a strictly stronger arbitrary-coefficient formulation, not to the original.** Independent review and scoped priority pending.

## 1. Source and reformulation

MathOverflow question 514705, https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture, posted 27 August 2026, asks for a counterexample to the following strengthening of Frankl. For a finite union-closed family F on [n], 0<=m<n, and nonnegative x_i, does there exist k such that
```
sum_{A in F, k in A} sum_{B subset A\{k}, |B|=m} prod_{i in B} x_i
 >=
sum_{A in F, k notin A} sum_{B subset A, |B|=m} prod_{i in B} x_i ?
```
As usual assume the family is nontrivial. We take its ground set to be its union; if the union is smaller than the ambient set, the same arguments below apply after deleting unused coordinates for which all contributions from B meeting unused coordinates vanish. If fewer than m used coordinates exist, the inequality is trivial; if exactly m used coordinates exist, any used k has both sums zero. If there are more than m used coordinates, the effective residual size only decreases. The m=0 case with a nonempty member is the ordinary Frankl conjecture.

Let U be the ground set, G={U\A:A in F}, an intersection-closed family containing the empty set, and d=n-m. For any T subset U of size d let G_T=G intersect 2^T, and set
```
h_k(T)=|G_T|-2|{C in G_T:k in C}|,  k in T.
```
Indeed the original difference is
```
D_k = sum_{T containing k, |T|=d} w_T h_k(T),
w_T = prod_{i in U\T} x_i.
```
This follows by interchanging the sums and putting T=U\B: a complement C is contained in T iff A contains B, and k is in A iff k is not in C. The desired conclusion is max_k D_k>=0.

We prove the stronger statement allowing **arbitrary nonnegative coefficients w_T** whenever d<=4. We also prove it for d=5 when G's implication preorder has only equivalence classes and no strict implications, or when the maximum core conditions in Section 3 apply. At d=5 the unrestricted-coefficient statement is false even with all coefficients positive, by an exact 245-element example. Its coefficients are not factorizable, so it does not refute the original conjecture. The subsequent [completion](factorized-five-complete-agent32.md) proves the multiplicative d=5 case; general d>=6 remains open.

## 2. A small-section counting lemma

If H is an intersection-closed family on b<=5 points containing the empty set and every singleton, then
```
2 sum_{C in H} |C| <= b |H|.
```
For b<=4, no closure assumption is needed: the contributions 2|C|-b from the empty set and all singletons offset the total of every positive possible contribution from larger sets. For b=1,2,3,4 the empty/singleton totals are respectively 0,-2,-6,-12, and the sums of all positive contributions are respectively 0,2,6,12.

For b=5 write e_j for the number of j-sets. The left-minus-right difference equals -20-e_2+e_3+3e_4+5e_5. If a pair is absent, at most one triple containing it can be present, since two such triples intersect in exactly the pair. Counting triple-pair incidences gives 3e_3<=10+2e_2, hence e_3-e_2<=min(e_3,(10-e_3)/2)<=3 (integer). If e_4<=4, the difference is at most -20+3+12+5=0. If e_4=5, intersections of the four-sets force all triples and all pairs, so e_3=e_2=10 and again the difference is nonpositive.

## 3. Global cores and pointwise rare witnesses

If an element k belongs to no member of G, it is trivially a witness since every h_k(T)>=0. Otherwise define C_k as the intersection of all members of G containing k. This core is a member of G and contains k. For every A in G, k in A implies C_k subset A. If j in C_k then C_j subset C_k. Two elements have the same core iff they belong to exactly the same members (equivalence); these equivalence classes partition U.

Choose k with maximum core size h. If h>=d, then in any T of size d there is at most one member of G_T containing k, while the empty set does not contain k; hence h_k(T)>=0 pointwise.

If h=d-1, a T containing C_k has at most two members containing k. If some j in C_k has k notin C_j, the distinct members empty set and C_j avoid k, and h_k(T)>=0. Otherwise every j in C_k has C_j=C_k (both inclusions follow from the core property). Thus C_k is a single equivalence class. If the second k-containing set C_k union {a} exists in G_T, C_a is contained in that set. It cannot meet C_k, because doing so forces C_k subset C_a, giving size at least h+1 contrary to maximality. Thus C_a={a}, which supplies the second k-avoiding member; if the second k-containing set does not exist the empty set suffices. Again h_k(T)>=0.

More generally if h>=d-2 and C_k is not a single equivalence class, choose j in C_k with k notin C_j. For T containing C_k, let a_1,...,a_b represent the distinct equivalence classes outside C_k that occur in a k-containing member of G_T. These classes are entirely in T\C_k, so b<=2. Every k-containing set consists of C_k plus a union of some of these classes: at most 2^b choices. For each a_i its core lies in T, and avoids k, since otherwise it contains C_k and a_i, contradicting maximality of h. The b distinct cores are also distinct from C_j because they contain an outside element. Therefore G_T has at least 2+b members avoiding k (empty set, C_j, and these cores). As 2+b>=2^b for b<=2, this proves h_k(T)>=0 pointwise. This includes the h=2,d=4 case of a size-two core whose partner has singleton core.

## 4. Pure equivalence classes and the theorem d<=4

Suppose every core is exactly its equivalence class, so G consists of unions of disjoint blocks and contains every individual block. This includes h=1 and the h=2 case where every size-two core is a twin pair. Give every element k the positive coefficient c_k=1/|C_k|. For a fixed T, only blocks wholly contained in T can occur in G_T. On these b<=d complete blocks the induced family H contains the empty set and every singleton block and is intersection-closed. For d<=5, Section 2 yields
```
sum_{complete blocks B} (|H|-2 deg_H(B)) >=0.
```
This is exactly the sum of c_k h_k(T) over elements in complete blocks. Elements of incomplete blocks occur in no member of G_T and contribute nonnegatively. Consequently sum_{k in T} c_k h_k(T)>=0 for every T. Multiply by arbitrary w_T>=0 and sum over T to obtain sum_k c_k D_k>=0, proving that some D_k>=0.

For d<=4 this completes the proof for all G. Indeed if h>=d-1 Section 3 gives a pointwise witness. The only remaining possibilities are h=1 (pure singletons) and d=4,h=2. In the latter, either all size-two cores are pure equivalence classes, in which case the preceding argument applies, or some maximum core has a proper subcore, and Section 3 applies with h=d-2. The result holds for arbitrary nonnegative coefficients, hence the original conjecture for every m>=n-4. The Section 3 and pure-equivalence proofs also handle the specified d=5 subclasses. No hypothesis on the number of family members is required.

## 5. Exact sharpness at d=5 for arbitrary coefficients

Let P=Z/49Z. Use 49 root points r_i and four private child points p_{i,a} for each root, a=1,...,4, giving n=245. Set four base blocks in P:
```
B_1=(0,1,3,8), B_2=(0,4,18,29),
B_3=(0,6,21,33), B_4=(0,9,19,32).
```
Their 48 ordered nonzero differences are precisely the residues 1,...,48, each once: the six differences up to sign in each are respectively {1,2,3,5,7,8}, {4,11,14,18,20,24}, {6,12,15,16,21,22}, {9,10,13,17,19,23}. Hence all 196 translated blocks i+B_a are distinct and any two intersect in at most one root. Every root belongs to 16 translated blocks, four with itself as the distinguished initial root i and twelve as an outsider.

Construct G from the empty set, the full U, and two sorts of families:
* For each root i, all 16 sets {r_i} union S, S arbitrary subset of its four children.
* For each (i,a), all 8 sets {r_i,p_{i,a}} union S, S arbitrary subset of the three outsider roots r_{i+b}, b in B_a\{0}.
There are 2158 distinct members: the 196 bare child-parent cores in the second sort are already in the first, and all other new sets are distinct.

G is intersection-closed. Two sets of the first sort intersect within one star or are disjoint. A first-sort set and a second-sort set intersect in the empty set, a singleton root, or its child-parent core, all present. Second-sort sets with the same child intersect within that subfamily; those with distinct children have at most one common root by the difference property, and no common child. Intersections with empty/full U are immediate.

Use residual domains of size d=5 of two kinds:
* Star domain T_i = {r_i} plus its four children, with coefficient w=2.
* Bad domain T_{i,a} = {p_{i,a}} plus the four roots in i+B_a, with coefficient w=1.
All other w_T=0.

For T_i the section is precisely the empty set and the sixteen star sets. Its h-vector is -15 at the root and +1 at each child. For T_{i,a}, the section is exactly the empty set, four singleton roots, and the eight second-sort sets associated with that child. No other child is present and the full U is too large. Its h-vector is -5 at r_i (nine occurrences of 13), -3 at p_{i,a} (eight occurrences), and +3 at each outsider root (five occurrences).

Thus each child has global D=2*1-3=-1, and each root has D=2*(-15)+4*(-5)+12*3=-14. Every D_k is strictly negative. The family F of complements is union-closed, contains the empty and full sets, and is nontrivial. This is a genuine counterexample to the arbitrary-coefficient extension at m=n-5.

If all coefficients must be positive, replace every zero by epsilon=1/[64 binom(244,4)]. Each element participates in at most binom(244,4) residual domains, and |h_k(T)|<=2^5=32, so the absolute change in D_k is at most 1/2. Strict negativity persists. This shows the barrier is not an artifact of allowing zero coefficients.

**Why this is not an original counterexample:** the supported star/bad-domain coefficient system is not of the form prod_{i notin T} x_i. In particular with any positive supported w on these domains, every coordinate occurs outside some supported T, forcing all x_i positive, hence every w_T positive, contradictory to the zero pattern. The positive perturbation is only an arbitrary-coefficient witness; no factorization is claimed. The original weights form a far smaller multiplicative class: the subsequent [core reduction](factorized-five-core-reduction-agent32.md) and [complementary weighted-sum completion](factorized-five-complete-agent32.md) prove the multiplicative d=5 statement. This is the first residual size at which a proof for all independent monomial coefficients cannot work.

## 6. Evidence and remaining work

[Exact replay](../sims/frankl_residual_check.py) verifies the difference family, all 2,327,403 distinct-pair intersections of the 2158-member G, all 245 residual section profiles, and every element deficit. It also checks all 2067 families on b<=4 containing the empty set and singletons for the small-section inequality (no closure needed). Local run PASS. The proofs above are independent analytic arguments. The source's indexed question text was retrieved 2 December 2026; its reported answer count is inconsistent across index pages and the live question was inaccessible. No original solution-count increment; priority and independent review remain pending. Subsequent work resolves multiplicative d=5; see [completion](factorized-five-complete-agent32.md). General d>=6 remains open.

