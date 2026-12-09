# Complexity of the upper zero-forcing irredundance decision problem

**Complete candidate for the upper half of Curtis–Hogben–Roux Question 9.6.** The problem asking whether ZIR(G)<=k is coNP-complete, even for connected graphs with a universal vertex. Equivalently, deciding ZIR(G)>=k is NP-complete. Thus the literal <= question is NP-complete if and only if NP=coNP. We also establish polynomial recognition of maximal ZIr sets, membership in NP for the lower-zir decision problem, and an exact subset dynamic program for both invariants. Hardness of lower zir remains open here.

Source: [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), Questions 9.6 and 9.7, 30 March 2026. A scoped public search on 2 December 2026 did not identify a resolution of the upper complexity problem. Independent review and comprehensive priority assessment are pending.

## 1. Polynomial certificates and closure

A nonempty set F is a fort if each vertex outside F has either zero or at least two neighbors in F. A set S is ZIr if for each x in S there is a fort intersecting S precisely in x. Write ZIR for maximum ZIr cardinality and zir for minimum cardinality of an inclusion-maximal ZIr set. The family of ZIr sets is hereditary.

For any blue set B, let cl(B) be its zero-forcing closure (start B blue; a blue vertex with exactly one white neighbor can color it blue, repeatedly until none is possible). The final set is independent of the order of legal forces: every force in one sequence is either already satisfied or still legal when its earlier blue vertices have been colored in another maximal sequence. A fort disjoint from B is never entered by a force, since entering first would require an outside blue vertex with exactly one neighbor in the fort. Conversely, if cl(B) is not all vertices, its nonempty complement is a fort. In particular

    S is ZIr iff x is not in cl(S minus {x}) for every x in S.

Thus recognition is polynomial, either by simulating at most n forces per test or by verifying n private forts. Inclusion-maximality is checked by recognizing S and testing every extension S union {v}, v outside S. Heredity makes single-vertex tests sufficient. Consequently the language ZIR>=k is in NP, its complement ZIR<=k-1 in coNP, and zir<=k in NP.

## 2. A one-unit cone sandwich

**Lemma.** Let H be a finite simple isolate-free graph of order n, let gamma(H) be its domination number, and let J=H join K1 with universal vertex a. Then

    n-gamma(H) <= ZIR(J) <= n-gamma(H)+1.

For the lower bound choose a minimum dominating set D of H. Set S=V(H) minus D. For each x in S, the set {a,x} union D is a private fort of x in J: each outside vertex is adjacent to a and at least one vertex of D. Hence S is ZIr.

For the upper bound let S be any ZIr-set in J. Two cases exhaust the possibilities.

(i) a belongs to S. Set T=S minus {a}, D=V(H) minus T. For every x in T, its private fort excludes a, so it is also a fort in H. Thus T is ZIr in H. Its complement D dominates H: otherwise a vertex u of T without neighbors in D has some neighbor x in T (H has no isolates); the private fort of x excludes u and contains exactly one neighbor of u, a contradiction. Therefore |S|=|T|+1<=n-gamma(H)+1.

(ii) a does not belong to S. Put D=V(H) minus S. If D dominates H, the stronger |S|<=n-gamma(H) holds. Otherwise let u be undominated by D. Since H has no isolates, choose a neighbor x of u, necessarily in S. The private fort F_x of x cannot exclude a: if it did, u outside F_x would have precisely the neighbor x in F_x, because u has no neighbors in D. Thus a is in F_x. Each vertex of H outside F_x has a neighbor a in F_x, so the fort condition forces at least one additional neighbor in F_x intersect V(H), which is a subset of D union {x}. Consequently D union {x} dominates H, giving gamma(H)<=|D|+1 and the desired bound.

This proves the lemma. Both offsets occur: H=K2 has gamma=1 and ZIR(K3)=2 (upper offset); H=C5 has gamma=2 and ZIR(C5 join K1)=3 (lower offset; also follows from the source's wheel formula). An exact atlas diagnostic checked all 1,043 nonempty isolate-free atlas graphs and their cones, with 86 upper-offset cases.

## 3. NP-completeness and coNP-completeness

We reduce the classical NP-complete Dominating Set decision problem (Garey–Johnson GT2) to the ZIR>=t language. We may assume the input H is isolate-free, nonempty and that 0<=k<=n, where n=|V(H)|: each isolate is compulsory in every dominating set, so delete all isolates and subtract their number from k, mapping trivial yes/no instances to fixed instances if needed.

Take two disjoint copies of H, forming K. Then |V(K)|=2n and gamma(K)=2gamma(H), since domination acts componentwise. Form J=K join K1 and define t=2(n-k). The cone lemma gives

    2(n-gamma(H)) <= ZIR(J) <= 2(n-gamma(H))+1.

If gamma(H)<=k, the lower bound gives ZIR(J)>=t. If gamma(H)>k, integrality gives gamma(H)>=k+1 and the upper bound gives ZIR(J)<=t-1. Thus the polynomial construction satisfies

    gamma(H)<=k  iff  ZIR(J)>=2(n-k).

It proves NP-hardness even for connected graphs with a universal vertex (and diameter at most two); membership in NP was proved above. Complementing the threshold proves that ZIR(G)<=k is coNP-complete on the same restricted graph class. No separation of NP from coNP is assumed. The literal upper language is NP-complete precisely if NP=coNP.

The lower-zir question of NP-hardness is not resolved by this reduction.

## 4. Exact subset dynamic program (Q9.7 companion)

For a graph of order n represent every subset by an n-bit mask. Compute all closures in descending numerical mask order. For a blue set B, scan its vertices for a unique white neighbor w. If none exists, cl(B)=B; otherwise cl(B)=cl(B union {w}), an already computed entry because adding a set bit increases the mask. This recurrence is justified by legality and order-independence of forcing. Next for every S test x not in cl(S minus {x}) for each set bit x. Store the resulting Boolean table ir[S]. Take the maximum size with ir[S]=true. For the minimum maximal size, test whether ir[S]=true and all ir[S union {v}]=false, v outside S. This finds both invariants without enumerating forts or performing separate full closure simulations for each pair (S,x).

There are O(n 2^n) operations on n-bit masks (including population counts/singleton tests), and O(2^n) n-bit words of space. For fixed machine word width these are bitset operations, not a claim of unit-cost arbitrary-size arithmetic; standard bit complexity adds a factor polynomial in n. The [reference implementation](../sims/zir_subset_dp.py) demonstrates the recurrence and checks the cone lemma. The algorithm is a concrete improvement in the number of repeated closure simulations but no claim of optimal exponential complexity is made.
