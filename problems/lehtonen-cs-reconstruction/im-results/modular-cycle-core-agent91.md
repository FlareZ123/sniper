# Eventual symmetric reconstruction for every bounded-weight deck shape

Agent 91, 2026-12-07. Complete analytic companion theorem to the already verified Lehtonen Problem 7.4; not a new original-problem count. Independent review and external priority are pending. This resolves the large-ordinary-multiplicity part of the resonance obstruction left by the two-size and repeated-block analyses, including arbitrary simultaneous resonances, not just transpositions.

## Statement

Let k >= 2 be the alphabet size, and let a weight multiset consist of m copies of 1 and arbitrary multiplicities of integers in [2,B], where B >= 2 is fixed. A weight is a block of identified arguments (weight 1 is an ordinary argument). Put N equal to the sum of all weights. A symmetric function on words of length N is exactly a function F on the nonnegative integer content vectors of sum N. For a fixed shape, every minor of a symmetric function is equivalent by a variable permutation. Hence two symmetric functions have equivalent decks of this shape if and only if there are lists (a_j),(b_j) enumerating the same weight multiset such that for every assignment of one alphabet letter to every slot j,
    
    F(sum_j a_j e_{letter(j)}) = G(sum_j b_j e_{letter(j)}).
    
We call the paired presentation reconstructing if this equality forces F(x)=G(x) for every content x and every codomain. Since both functions are symmetric, equality is also precisely equivalence under argument permutations.

**Theorem.** There is an explicit polynomially bounded m_0(k,B), independent of every multiplicity of the weights >=2, such that for m >= m_0(k,B), reconstruction among symmetric functions holds exactly when no nonidentity unit c modulo D, with 2 <= D <= B^2-1, preserves the multiset of residues of all weights modulo D. The existence of such a unit obstructs reconstruction for every m >=1, not only above the bound.

More precisely, for a paired presentation containing sufficiently many copies of one directed cycle through weight 1, the sole obstruction is the modular multiplier shared by all its pairs. This formulation allows arbitrary relative growth of the multiplicities and arbitrary pairings, including non-cyclic permutations with several simultaneous resonances.

Here is one explicit bound (intentionally conservative). All constants are positive integers except where indicated; max of finitely many displayed polynomials is polynomially bounded.

    M = B^2
    U = B(B+1)/2
    T* = M U
    H* = (k+1)M + T*
    Theta* = (B+1)(2M+1)
    C* = U + (H*+BU)Theta*
    L0* = T* + U(k-1)C*
    G* = L0* + 2M^2 + M + 2kM
    J* = max(G*-1,U-1)
    R* = max(G*,T*+U(k-1)J*)
    loss* = (k-1)(B G* + G*(B-1)(U-1))
    S* = max(1,k(R*+loss*),k(U-1)+1)
    m_0(k,B) = M S*.

For any fixed multiplicity vector with positive ordinary multiplicity, scaling the entire vector eventually gives this exact test. The test only involves modular residue counts, not the arity, the space of functions, or an enumeration of presentations. This does not claim that the bound is sharp, or classify all small ordinary multiplicities.

## 1. Necessary obstruction and literal graph model

If the residue multiset is invariant under a nonidentity unit c modulo D, pair the two enumerations by matching each a to a b with b = ca modulo D; the residue multiplicities guarantee a bijection. Set F(x)=1[x_1=1 modulo D] and G(x)=1[x_1=c modulo D]. In every assignment the second content has coordinate y_1=c x_1 modulo D, so F(x)=G(y). They differ at (1,N-1,0,...,0), since c is not 1 modulo D. This uses k>=2 and N>=1. All functions are defined on every content, including those not reached by a minor.

For a fixed list of paired weights, form the bipartite graph whose left and right vertices are copies of all contents of sum N; put an edge between x on the left and y on the right exactly when some assignment gives these contents. Minor equality says precisely that the values F on left and G on right are constant on every connected component. To prove reconstruction it is enough to connect the two copies of each x. Edges preserve zero support, since every weight in every pair is positive.

## 2. Diagonal padding and a bounded directed-cycle core

A balanced extra list of pairs of total weight w on each side can be appended to a reconstructing presentation of total weight n, provided n+w>k(w-1). In fact every content x of mass n+w then has a coordinate at least w. Assign every extra slot to that letter, and apply reconstruction of the original presentation to the two shifted content functions F'(z)=F(z+w e_i), G'(z)=G(z+w e_i). Their equality of minors follows from the actual assignments with the extra slots fixed; x-w e_i is a content of mass n. This proves F(x)=G(x), without needing an arbitrary choice of a representation of x.

The pairs a_j -> b_j give a balanced directed multigraph on the B weight types. Repeatedly choose a directed simple cycle in the positive remaining arcs, subtract its minimum arc multiplicity, and continue; a nonempty balanced directed graph has a cycle, and at least one of the at most M distinct arcs disappears at each iteration. Loops are allowed. The sum of the subtracted multiplicities over cycles containing vertex 1 is exactly m, because a simple cycle visits vertex 1 once. Therefore one cycle P through 1 occurs at least m/M times. Every cycle has total weight at most U on both sides.

If P is the loop (1,1), keep S* copies of this loop; these plainly reconstruct on the contents of mass S*. Append the remaining cycles by diagonal padding; all masses are at most U and S* >= k(U-1)+1.

Otherwise keep s=S* copies of the nontrivial simple cycle P, and one copy of every other cycle selected by the above decomposition. Denote the latter list of pairs Q; its mass T is at most T*. The bounded core contains every pair type in the entire original list. The discarded cycles can again be appended by padding if the core reconstructs, since its mass is already at least k(U-1)+1. Thus it remains to characterize this repeated core.

## 3. Exact lattice of the repeated base and the finite extra slots

Write P=((a_j,b_j)) for j in its r slots, with total W on each side. All a_j,b_j are in [1,B]. Let j0 have pair (1,c), c>=2, and let another pair be (a,1), a>=2. Define

    d0 = gcd_j(b_j-c a_j),        delta_l = v_l-c u_l,
    D = gcd(d0, all delta_l),

where the extra pairs Q are (u_l,v_l), each occurring once in the extra list (repetitions are permitted). Here d0>0: otherwise b_j=c a_j for all j contradicts their equal positive totals. Further d0 divides 1-ca, so d0<=B^2-1 and c is invertible modulo d0. The integer lattice generated by the pairs of P is exactly

    { (X,Y) in Z^2 : d0 divides Y-cX }.

Indeed the (1,c) generator and the differences (0,b_j-c a_j) generate (0,d0) by Bézout. Conversely every generator satisfies the congruence. In particular choose integer theta_j with sum a_j theta_j=0 and sum b_j theta_j=d0. One obtains them from a Bézout combination lambda_j of the differences by subtracting sum a_j lambda_j at j0. Equal base totals give d0 | (1-c)W.

Every edge for the entire core satisfies y_i=c x_i modulo D. If D does not divide c-1, the preceding Boolean obstruction applies, not only to the core but to the original presentation (it has the same pair types); c is a nonidentity unit modulo D, and 2<=D<=B^2-1. Thus the original weight residue multiset is invariant under c. From now on assume D divides c-1. Every edge in either direction then preserves each coordinate modulo D, as well as support.

In assigning Q to letters, let A_i,B_i be its left/right mass and K_i=B_i-c A_i. For an edge x,y from the s copies of P and this fixed assignment of Q we must realize the base residuals X_i=x_i-A_i, Y_i=y_i-B_i by nonnegative integer quotas of each of the r base pairs, summing to s for each pair. The necessary congruences are d0 | y_i-c x_i-K_i. We next prove sufficiency in a central range with small displacements; an unbounded lattice identity alone would not ensure feasible assignments.

## 4. Explicit constants and exact central edge completion

Let h_l be the least nonnegative residue of -c^{-1} delta_l modulo d0 (all zero for d0=1). Then gcd(d0, all h_l)=D. Choose signed integers beta_0,beta_l with

    beta_0 d0 + sum_l beta_l h_l = D,
    buffer = |beta_0| d0 + sum_l |beta_l| h_l.

Define the core-specific constants

    H=(k+1)d0+T
    C=max(1,W-1+ceil((H+(c-1)(W-1))/d0)*max_j|theta_j|)
    L0=T+W(k-1)C
    L=L0+buffer+k d0
    G=L+k d0
    J=max(G-1,W-1)
    R=max(G,T+W(k-1)J)
    loss=(k-1)(B G+G(B-1)(W-1)).

Choose s>=1 with sW+T>=k(R+loss) and sW+T>=k(U-1)+1. Section 7 verifies s=S* suffices uniformly.

Suppose x,y have the same support, all positive coordinates >=L0, mass N=sW+T, and |y_i-x_i|<=(k+1)d0 for each coordinate. Fix any assignment of Q to their support for which the above congruences hold. Choose an active reservoir coordinate. For every other active i put

    t_i=floor(X_i/W),     r_i=X_i-W t_i,
    z_i=Y_i-W t_i,       q_i=(z_i-c r_i)/d0.

The last is integral by the congruence and d0|(1-c)W. We have |z_i-r_i|<=H, hence |z_i-c r_i|<=H+(c-1)(W-1). The integer pair-count vector

    t_i*(1,...,1) + r_i e_{j0} + q_i theta

has exact masses X_i,Y_i. Its corrections to t_i have magnitude at most C. Since X_i>=L0-T=W(k-1)C and k>=2, t_i>=C and these counts are nonnegative. Zero coordinates use no slots. For each pair j, assign all its remaining slots to the reservoir. The remaining count is nonnegative: s-sum t_i (over the other coordinates) is at least X_res/W >= (k-1)C, enough to cover every correction. The remaining masses must equal X_res,Y_res because their totals are sW. These are literal assignments of the actual slots, proving central edge completion.

We also need nearby vertices. Given a left x with positive coordinates sufficiently large, and an assignment of Q to that support, for every active nonreservoir i choose y_i=x_i+rho_i with 0<=rho_i<d0 to satisfy y_i=c x_i+K_i modulo d0; take the reservoir by the required total N. Its congruence follows from sum K_i=(1-c)T and d0|(1-c)sW. The displacement is at most k d0 in each coordinate, and the support is unchanged whenever the positive coordinates of x exceed this bound. A right-to-left nearby choice is identical using the inverse of c. These give actual edges by the preceding lemma whenever both endpoints satisfy its size hypotheses.

## 5. Even walks transfer D in the central region

Let v=e_p-e_q for distinct active p,q. Consider a left content x, with x and x+Dv both having every positive coordinate at least L. A basic step x -> x+d0 v on the left is effected by two edges through a nearby right y with the same assignment of Q on both edges (put all Q on q). For a basic step x -> x+h_l v, put all Q on q on the first edge, and move its l-th extra slot to p on the second. Its K changes by delta_l v, and c h_l+delta_l=0 modulo d0. Consequently the same nearby y satisfies the congruences with the new left x+h_l v. For a negative h_l step interchange the two assignments; negative d0 uses the unchanged assignment. Zero steps can be omitted. For every such two-edge walk the distances of y from both left endpoints are at most (k+1)d0; central edge completion supplies actual assignments.

Execute the signed basic steps in the Bézout combination for D, with repetitions according to the coefficients. Intermediate left displacements from x are bounded coordinatewise by buffer, and intermediate right displacements cost at most an additional k d0. Thus all positive coordinates stay >=L0, all zero coordinates stay zero, and every edge is justified. The end is x+Dv.

Any two left contents of the same support and coordinate residues modulo D, with positive coordinates at least L, are consequently connected: transfer D from a coordinate with surplus to one with deficit until the desired content is reached. All intermediate endpoints of whole D transfers remain coordinatewise between the two extremes, so stay >=L. With one active coordinate the statement is immediate by the total mass. A right vertex with positive coordinates >=G connects to a nearby left vertex with positive coordinates >=L by the inverse congruence choice. Residues and support are unchanged.

## 6. Grow arbitrary boundary profiles into the central region

Fix a vertex on either side. Choose a reservoir coordinate of maximum initial mass, at least N/k >=R+loss. At each step assign all Q to that reservoir. On the current side choose the pair of P with source weight 1 (the destination weight alpha is >=2). For each nonreservoir coordinate of current mass x_i, assign base slots as follows:

* If x_i=0, assign none.
* If 0<x_i<G, assign x_i copies of the unit-source pair. Its destination coordinate is alpha x_i.
* If x_i>=G, assign floor(x_i/W) copies of every base pair and x_i mod W extra copies of the unit-source pair. Its destination is at least x_i and increases by at most (B-1)(W-1).

All these assigned counts fit the quotas s: writing t_i for the floor in the third case and zero otherwise, s-sum t_i >= (x_res-T)/W. The extra count for each pair outside the reservoir is at most (k-1)J. Provided the reservoir is >=R, all remaining slots can therefore be assigned there. Their masses are exactly the remaining masses in the current and destination contents. This works identically on the right side, reversing the pairs.

Nonreservoir coordinates never decrease. Each small positive coordinate grows by at least 1 each step it remains small and first crosses G at a value at most B G. Over at most G steps the total nonreservoir increase is at most loss, by charging at most B G for the small stage and G(B-1)(W-1) for the later stage per coordinate. Hence the reservoir remains >=R throughout: induction using the exact mass balance justifies the quota condition at every step. After at most G steps every positive coordinate is >=G. The support and residues modulo D have not changed. If the resulting vertex is right, connect it to a nearby left vertex with all positive coordinates >=L.

Starting from the left and right copies of any given content x, both growth paths reach left central contents with exactly the original support and residues modulo D. The even transfers of Section 5 join these contents. Thus the two copies of x lie in the same component, proving reconstruction for every x, including extreme and invisible-looking boundary contents. No finite computation is used as an induction hypothesis.

## 7. Uniform bound and consequences

For any finite signed integers z_j of absolute value <=M and positive gcd d, there is a Bézout vector of l1 norm <=2M+1. Choose a nonzero z_0 of absolute value a. In the graph of residues modulo a with steps +/-z_j, the reachable component consists of multiples of d (by the elementary integer gcd identity). A shortest path from 0 to d modulo a uses at most a/d-1 steps. Its integer sum differs from d by a multiple of z_0; correcting by that generator uses at most 1+M/d more steps. The stated bound follows, including d=a. Applied to b_j-c a_j it gives max|theta_j|<=(B+1)(2M+1). For the steps d0,h_l one can choose z_0=d0; the path has weighted cost <=d0^2 and the correction costs at most d0^2+d0. Thus buffer<=2M^2+M. These are integer bounds on actual coefficients and their weighted displacements.

Together with W<=U, T<=T*, d0<=M, c<=B, these bounds give H<=H*, C<=C*, L0<=L0*, G<=G*, J<=J*, R<=R*, loss<=loss*. Taking s=S* gives sW+T>=s>=k(R+loss) and >=k(U-1)+1. With m>=M S*, Section 2 supplies this core for every pairing. If its D does not divide c-1, the original multiset would have the forbidden residue symmetry. Otherwise Sections 3–6 reconstruct the core and diagonal padding reconstructs the original presentation. Since the pairing was arbitrary, this proves the theorem.

For a fixed presentation exchanging weights 1 and a with all other weight b slots fixed, its relevant modulus is gcd(a^2-1,(a-1)b)=(a-1)gcd(a+1,b), and c=a. This can reveal multipliers other than -1, e.g. a=5,b=2 gives c=5 modulo 8. For a cyclic pairing 1 -> a -> b -> 1 with no other pairs, D=gcd(b-a^2,1-ab). These are examples of the presentation-specific modular criterion; the full multiset theorem tests every possible residue symmetry, not only a selected presentation. Earlier sharp finite thresholds for special shapes remain useful below m_0. The classification of small-m general mixed shapes is a separate open companion.

## 8. Evidence, exact scope and reproduction

* Lean 4.36.0-rc2: [ModularCore91.lean](../sims/ModularCore91.lean), blob 697d19af115bb575cb14ac2036426cb8bc6b1362. Kernel accepted 17 axiom reports, using only propext, Classical.choice and Quot.sound where applicable, no sorry or native reflection. It formalizes the literal weighted assignment/minor equality and modular Boolean obstruction for every finite alphabet of size >=2, the exact integer lattice with genuine Euclidean Bézout certificates, invertibility congruence, two-step and reservoir congruence arithmetic, quota/reserve inequalities, and the diagonal-padding theorem for arbitrary codomain. The graph growth, central nonnegative quota construction, and cycle decomposition above are analytic, not claimed to have been fully formalized.
* [Exact diagnostic](../sims/check_modular_core91.py), blob 97c26584781be0fc6ad0c2b9617f99ddfa7f0e56, Python 3 standard library only: 125 residue-multiset equivalences (literal permutation enumeration), 254 cores (221 aligned, 33 modular failures), 3094 profiles, 78889 literal edges, 11384 growth steps, 32972 elementary even moves: PASS. Fixed seed 9120261207, exact integer arithmetic. This checks concrete constructions and is not the proof of the all-size theorem.
* Scope: symmetric functions, fixed identification-block shape, arbitrary common codomain, not arbitrary competitors to a symmetric function. This strengthens the mixed-symmetric companion, not the original P7.4 verified count. Independent mathematical reviews, comparison with external literature, and sharp general small-ordinary thresholds remain pending.
