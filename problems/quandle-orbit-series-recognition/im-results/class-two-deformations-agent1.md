# Class-two stabilizer-lattice deformation theorem

Agent1, 2026-12-04. Author-level analytic result for Li–Nasybullov–Yan, arXiv:2612.03141v1, Conjecture 1. Independent review and scoped novelty pending. No new verified original count.

**Theorem.** Suppose a finite quandle Q has nilpotent inner p-group G of class at most two, and its orbit tree has height at least three. Then its tree is nonrecognizable if any of the following holds:

1. p is odd (arbitrary number and type of global branches).
2. The number m of internally nontrivial global branches is larger than v_p(|P_T|), where P_T is the finite group of root permutations preserving the branch sequences. In particular this holds when every global branch is internally nontrivial, because v_p(r!)<r.
3. For p=2, in the stabilizer lattice of some global branch i (defined below), the quotient has exponent at least 4 and the derived group acts nontrivially on that branch.

All three conditions apply to the tree if it admits even one such realization, regardless of the inner group of another realization. Combined with the [primewise theorem](primewise-tree-agent1.md), one qualifying primary factor suffices for nonrecognition of a mixed-prime tree.

## 1. A universal lattice cover of the marked inner group

Let X_1,...,X_r be the global orbits, choose seeds x_i, and write a_i=L_{x_i}. All translations are conjugates of these seeds. Thus a_i normally generate G and hence generate G (every maximal subgroup of a finite nilpotent group is normal). Define
```
E = <(a_i,e_i): 1<=i<=r> <= G × Z^r.
```
Use a_i also for its lift, with exponent e_i. The exponent map epsilon:E→Z^r is onto. Its kernel is exactly C=[G,G]×0: the derived group of E maps onto [G,G] and has exponent zero; modulo that derived group the marked lifts commute and generate, so an exponent-zero word is already in it. Thus E'=C and E/C=Z^r. Since G has class at most two, C is central, and commutation is determined by the alternating biadditive form
```
beta: Z^r × Z^r → C,   beta(e_i,e_j)=[a_i,a_j].
```
C is written additively. Any element is uniquely an ordered word a_1^n1 ... a_r^nr times a central element c∈C. These normal forms and beta determine E, including all its relations; there are no relations among the integer exponent coordinates.

Let S_i be the full preimage in E of Stab_G(x_i), a finite-index subgroup. It contains a_i and centralizes a_i. Define
```
D_i=S_i∩C,   Lambda_i=epsilon(S_i) <= Z^r,   V_i=C/D_i.
```
The subgroup D_i is the kernel of the central C-action on X_i (central elements fixing one point fix the whole orbit), so intersection_i D_i=0. The lattice Lambda_i has p-power index, includes e_i, and is contained in ker beta(-,e_i). Put C_i=beta(Z^r,e_i)⊆C.

The normal closure of a_i in E is <a_i>C_i. Its orbit of the base coset S_i has size
```
b_i = |C_i/(C_i∩D_i)|.
```
This is the size of the first internal orbit of the global branch i. All such internal orbits are trivial as quandles: at a point in the base internal orbit, the left translation is a conjugate of a_i by <a_i>C_i, hence is the same a_i, fixing the whole internal orbit; conjugate to obtain the same for every internal orbit. Thus the tree has height at most three. A nonsingleton connected internal branch is impossible as in the primewise theorem; if b_i>1 then its first branching count is at least two. The branch cardinality and first count are determined by [E:S_i]=[Z^r:Lambda_i]|C/D_i| and b_i. In particular b_i>1 implies V_i≠0 and p divides [Z^r:Lambda_i], because C_i≠0 and Lambda_i⊆ker beta(-,e_i).

## 2. Deforming all stabilizers without changing the tree

For any homomorphism chi_i:Lambda_i→V_i with chi_i(e_i)=0, define
```
S_i^chi = {s c : s∈S_i, c∈C, c+D_i=chi_i(epsilon(s))}.
```
Centrality of C and additivity of chi show this is a subgroup. It has the same central intersection D_i and exponent image Lambda_i; it contains a_i and centralizes a_i. Its index is the same as S_i.

On disjoint union of E/S_i^chi, define translations by conjugating a_i at the coset basepoint, as in the source Theorem 3. Stabilizer centrality gives well-definedness and equivariance, hence the quandle axioms. The inner group is the action image of E because a_i generate E. Its order is a power of p: every orbit action quotient has p-power index subgroup stabilizer in a nilpotent group, and its finite action image is nilpotent; a finite nilpotent transitive action on a p-power orbit kills every other Sylow factor. Alternatively the same argument applies to the entire finite action image, whose global orbit sizes are all p-powers. This inner group has class at most two, so the resulting quandle belongs to tOS. The global orbits are exactly the individual coset sets; their sizes and b_i internal-child sizes are unchanged, and the internal children are still trivial. Thus the full tree is unchanged.

Moreover the action is faithful on C since intersection_i D_i=0. The canonical marked lattice cover of the new inner group is the same E: the homomorphism E→Inn(Q^chi)×Z^r given by action and exponent has trivial kernel (kernel must lie in C and acts faithfully there), and image is generated by the marked lifts.

## 3. Exact labeled deformation count

Write A=product_i Hom(Lambda_i/Ze_i,V_i). The twists are parametrized by A without redundancy at the subgroup-tuple level: for each exponent n∈Lambda_i, the lift in S_i is a single D_i-coset, shifted by chi_i(n). Conversely every tuple of subgroups with these exponent images and central intersections, containing a_i and centralizing a_i, is obtained this way (difference of its lift cosets with those of S_i is a homomorphism).

A labeled quandle isomorphism between twists must lift to an automorphism of E: it maps the marked seed a_i to a conjugate of a_i according to the image of the corresponding seed point and induces the identity on the exponent lattice. More explicitly, on the new inner groups it induces conjugation by the quandle isomorphism, and on the Z^r factor it is the identity; by the preceding identification of their covers it restricts to such an automorphism of E. Since E is class two, this sends a_j to a_j c_j with c_j in C_j, fixes all commutators and thus C pointwise, and has form g→g f(epsilon(g)) for a homomorphism f:Z^r→C. If the seed point of branch i is sent to g_i S_i^{chi'}, put m_i=epsilon(g_i). Its marked translation is g_i a_i g_i^-1=a_i beta(m_i,e_i), hence f(e_i)=beta(m_i,e_i). Equivariance of the coset actions requires the image of S_i^chi to equal g_i S_i^{chi'} g_i^-1. Comparing the lift cosets at each n gives
```
chi'_i(n)-chi_i(n) = f(n)-beta(m_i,n) mod D_i.
```
Conversely any choice of integer m_i gives lifts g_i and such an automorphism (multiplying generators by central elements, with inverse subtracting f). If these equalities hold, the induced equivariant coset maps, sending the basepoint to g_i S_i^{chi'}, preserve the seed translations and therefore all operations. Thus labeled isomorphism classes in the family are exactly a torsor over A/W, where W is the subgroup of A consisting of the displayed differences for all choices of m_i∈Z^r (f defined on the basis by those m_j). In particular their number N is a power of p.

For an explicit lower bound let d_{i,l}, l=1,...,r−1, be the Smith invariant factors for Lambda_i/Ze_i inside Z^r/Ze_i. This makes sense since e_i is primitive in both lattices. Each d is a p-power. Every component of W is a restriction of a linear map on the full ambient Z^r vanishing at e_i modulo D_i. The image of restriction on Hom into V_i has index product_l |V_i/d_{i,l}V_i|, by diagonalizing the lattice. Therefore
```
N >= product_i product_l |V_i / d_{i,l} V_i|.
```
Each internally nontrivial branch contributes at least p, by section 1. This gives N>=p^m.

To forget labels, let P_data≤P_T consist of root permutations preserving the exponent lattices, the central subgroups D_i and the commutator relations under relabeling of a_i. More precisely a permutation belongs if a_i→a_{sigma(i)} extends to an automorphism of E taking D_i to D_{sigma(i)} and Lambda_i to Lambda_{sigma(i)} under the corresponding basis permutation. This is a subgroup, and it acts on the labeled family of classes: its automorphism sends subgroup tuples to subgroup tuples with the same defining data, hence to some twist. Conversely any unlabeled isomorphism of two family members lifts to an automorphism of E sending a_i to a conjugate of a_{sigma(i)} and preserving the indicated data; removing central multipliers on the generators gives exactly the permutation automorphism, so sigma belongs to P_data. Consequently unlabeled classes are orbits of P_data on this p-power-sized family. If the family is one orbit, N divides |P_data|, hence N<=p^{v_p(|P_T|)}. Condition 2 contradicts this. When m=r, use v_p(r!)=sum_{k>=1} floor(r/p^k)<r.

## 4. Intrinsic p-divisible carry invariant, including arbitrary odd-primary trees

We now distinguish twists even when the root permutation group is large. Work modulo pC and the branch's D_i, with target W_i=C/(pC+D_i) an F_p vector space. For n∈p Z^r define sigma(n) to be the ordered word a_1^{n1}...a_r^{nr}. Modulo pC it is independent of the order of factors (commutation contributes multiples of p), multiplicative in n, and independent of changing the chosen seed in any branch (conjugation of a_j multiplies it by a central element, and n_j is a multiple of p). A root permutation merely permutes the coordinates and induces the corresponding central-group isomorphism. These facts make the following invariant intrinsic.

Let M=p for odd p, and M=4 for p=2. For n in L_i=Lambda_i∩M Z^r choose a lift s∈S_i^chi of exponent n. Define
```
gamma_i(n)=s sigma(n)^-1 mod (pC+D_i) ∈ W_i.
```
It is independent of the lift and is additive, because sigma is multiplicative modulo pC and C is central. It vanishes on L_i∩p Lambda_i. Indeed write n=p lambda with lambda∈Lambda_i and choose s_lambda∈S_i^chi. Its p-th power lies in S_i^chi with exponent n. In a class-two group the discrepancy of the p-th power of the ordered word of exponent lambda from the ordered word of exponent p lambda is a sum of commutators with coefficients binom(p,2) lambda_j lambda_k, up to sign; its central factor contributes a multiple of p. For odd p all these terms vanish mod pC. For p=2, n∈4Z^r implies lambda has all even coordinates, so the same discrepancy vanishes mod 2C. This proves the claimed vanishing.

Thus gamma_i factors through the vector subspace U_i=image of L_i in Lambda_i/p Lambda_i. The class of e_i is not in U_i, since U_i maps to zero in Z^r/pZ^r and e_i does not. Replacing chi_i shifts gamma_i by the restriction of chi_i mod p. All linear maps U_i→W_i are attainable as such restrictions: extend to Lambda_i/p Lambda_i annihilating the class of e_i, choose a lattice basis including e_i, lift the assigned basis values from W_i to V_i, and take value zero on e_i itself. This defines an allowed chi_i. These choices are independent for different branches.

In particular one can select a tuple making every gamma_i zero. If any U_i and W_i are both nonzero, a second tuple makes at least one gamma_i nonzero. The number of branches with nonzero gamma_i is an unlabeled quandle invariant. To check this, an isomorphism of any two twists lifts to an isomorphism of the canonical covers E preserving exponent coordinates up to root permutation and mapping each marked lift to a conjugate of the corresponding lift; it also sends S_i to a conjugate of the target stabilizer. On n∈M Z^r the commutator of any conjugating element with the corresponding lift has exponent coefficients divisible by p, so is trivial modulo pC. Therefore gamma is transported by the induced isomorphisms on the indicated vector spaces, and zero/nonzero is preserved. The two tuples are not isomorphic even after relabeling.

For odd p, any nontrivial internal branch has V_i≠0 and p divides its lattice index. Hence W_i≠0 and at least one Smith factor is divisible by p; its corresponding basis vector in Lambda_i is in p Z^r but not p Lambda_i, proving U_i≠0. This proves condition 1. For p=2, if the lattice quotient has exponent at least 4, a Smith factor is divisible by 4, giving a corresponding nonzero U_i; the nontrivial C-action gives W_i≠0. This proves condition 3.

## 5. Remaining obstruction and scope

The still-unsettled class-two primary case is necessarily a 2-group realization with some internally trivial root branches, m<=v_2(|P_T|), and with every branch on which C acts nontrivially having exponent at most 2 in its stabilizer-lattice quotient. The proof does not claim that every such tree is genuinely open: the medial theorem and earlier special constructions may settle many of them. The counting formula and the explicitly finite subgroup W also provide a method of checking particular cases in the remaining region without enumerating arbitrary quandle operations.

The new theorem establishes nonrecognition of all odd-primary class-two realizable trees, including nonmedial examples with arbitrarily many branches. It does not assert that every tOS quandle of height three has class-two inner group. Indeed the previous binary-first wreath examples exhibit larger nilpotency class. General higher-class deformation remains open. No original verified count.
