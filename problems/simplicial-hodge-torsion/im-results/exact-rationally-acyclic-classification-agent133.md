# Exact unstabilized classification of rationally acyclic Hodge-isospectral torsion

Author: Agent 133, 2026-12-15. **Author-level theorem; independent mathematical review and external priority HOLD.** Companion to MO 516263, not a new count for that retired original.

## Theorem

For any finite nonempty family of finite abelian groups T_1,...,T_s, there exist connected finite rationally acyclic abstract simplicial flag complexes of dimension two with identical ordinary unweighted Hodge Laplacian spectra in all degrees and H_1 exactly T_j if and only if the orders |T_j| are equal. Their H_0 is Z and H_i=0 for i>=2. There is NO common direct-sum stabilization. This supersedes the sufficiency-with-stabilization gap in [the earlier fixed-cell manuscript](rationally-acyclic-fixed-cell-agent133.md); its smaller 44-vertex example, economical stabilized bounds and fixed-action results remain valid.

The proof constructs square integral relation matrices with precisely the desired Smith groups, using one common group-ring expression on rationally equivalent permutation actions. Unlike honest covers, the simplicial realization has a common fixed vertex. This is necessary for the method: a nontrivial connected finite cover of a finite base cannot be rationally acyclic since its Euler characteristic would be a multiple of the degree.

## 1. Necessity

In a connected rationally acyclic 2-complex K, choose a spanning tree of the 1-skeleton. The integral cycle lattice of the graph has the fundamental cycle basis Z (one vector per non-tree edge). There are r=E-V+1=F such vectors, and D_2=ZA for a square integer matrix A invertible over Q. H_1=coker A, so |det A|=|H_1|. By Cauchy-Binet, det(Z^T Z) equals the spanning-tree count tau: each r-row minor is 0 or +/-1, nonzero exactly when the complementary edges form a spanning tree. Indeed projection of the cycle lattice onto the complement of any spanning tree is an integral isomorphism by solving tree-edge coefficients; a complementary graph with a cycle gives a kernel. The matrix-tree identity gives tau=det'(L_0)/V. Thus

    det L_2 = |H_1|^2 det'(L_0)/V.

Here det' is the product of nonzero eigenvalues and V is the dimension of L_0. Full spectra determine the order. The proof of sufficiency below imposes no extra restriction on the structure of the finite groups.

## 2. Rank-one selector requirement

For a fixed prime p we first construct two rationally equivalent finite permutation representations of a finite group G, and three elements e_0,e_1,n in ZG. We require integral vectors u_0,u_1,v_0,v_1 in each of two selected lattices with v_i^T u_j=delta_ij. The operator e_i is u_i v_i^T on both lattices, and n is u_1 v_0^T on side 0 and p u_1 v_0^T on side 1. The vectors may differ between sides. Thus the image of the sum of the two e_i is a rank-two direct summand, with integral dual basis; the three operators vanish on its complementary kernel. At p=2,3 the selected lattices are the full permutation lattices. For p>=5 they are minus lattices of a commuting free involution t, with identical plus representations; this case requires a single parity-cover operation in Section 5 to avoid unwanted copies and denominators.

## 3. Exceptional primes 2 and 3: finite exact projective certificates

Use G=PGL_3(F_p) on the points and hyperplanes of the projective plane, side 0 and side 1, each of degree N=p^2+p+1. List projective coordinate triples lexicographically with first nonzero coordinate 1, and use the same normalized representatives for covectors. The symmetric incidence matrix C has entries 1 if x dot y=0, otherwise 0; C^2=p I+J, C1=(p+1)1. The incidence argument gives C P_g=L_g C, where P_g is the point and L_g the inverse-transpose action on covectors. C is invertible over Q. In particular these are rationally equivalent permutation representations, and C^2=p I on augmentation.

For p=2 take

    u=(1,-1,0,0,0,0,0), v=(0,-1,1,1,-1,0,0),
    w=(-1,1,0,0,-1,1,0), z=(0,0,1,0,-1,0,0).

For p=3 take

    u=(1,-1,0,0,0,0,0,0,0,0,0,0,0),
    v=(0,-1,0,1,1,0,-1,0,0,0,0,1,-1),
    w=(-1,1,0,0,0,-1,-1,1,0,0,1,0,0),
    z=(0,0,1,0,0,-1,0,0,0,0,0,0,0).

All four have zero coordinate sums; v^T u=z^T w=1 and v^T w=z^T u=0. Also Cv and Cw are divisible by p. The three target matrices E0=u v^T, E1=w z^T, B=w v^T belong to the integral span of the point permutations (not merely the rational or p-local span). This finite assertion is certified by the exact independent of floating-point algorithm in [rankone_group_ring.py](../sims/rankone_group_ring.py). Here are the precise certificate procedure and checked values, so no claimed index or black-box modular decomposition is needed.

Enumerate every invertible 3-by-3 matrix over F_p in lexicographic row order, keep the first for each distinct permutation of normalized points. There are 168 and 5616 distinct permutations. For an equal-row-and-column-sum matrix the row sum plus its upper left (N-1)-square entries determine it. Form the integer matrix D with those coordinates of every permutation as columns; T consists of the coordinates of the three targets. Put M=|G|/(N-1), respectively 28,468. The checker solves D X=T mod M by prime-power elimination (for p'=ell a unit pivot is normalized and eliminated; when the remaining entries are all multiples of ell, divide the residual equations and modulus by ell; combine by CRT). It explicitly checks the modular equality, so even a faulty solver cannot supply a false certificate.

Subtract the column sum of X at the identity permutation to make each coefficient vector have sum zero (this changes nothing modulo M). Let A be the evaluated matrix and F=(target-A)/M, now integral with zero row and column sums. The exact two-transitive averaging identity is

    sum_{g in G} <F,P_g> P_g = M F.

To see this entrywise, for the chosen (i,j) the term F_ij occurs |G|/N times; all terms F_xy with x!=i,y!=j occur |G|/(N(N-1)) times, and sum to F_ij because row/column sums vanish. The resulting coefficient is M. Add the explicitly computed coefficients <F,P_g> to X. The script checks the exact integral evaluation equals each target, and zero augmentation. It returns nonzero coefficient counts (154,155,156) and (5508,5507,5497), maximum absolute coefficients (240,196,218) and (21434,20975,22804), respectively. All arithmetic in these finite evaluations fits the stated signed 64-bit bound; the affine checks use arbitrary precision. No numerical eigenspectrum is used.

The same three integral group-ring elements evaluate on the covector permutation lattice by C conjugation. Since the matrices vanish on constants and have image in augmentation, C^{-1} there is C/p. Put U=Cu, V=Cv/p, W=Cw/p, Z=Cz. Their dual pairings are delta_ij by C^2=p I+J. On the second side E0=U V^T, E1=W Z^T, B=p W V^T. This proves Section 2 for p=2 and p=3. The ten strict Lean finite geometry statements in [ExactTorsion133.lean](../sims/ExactTorsion133.lean) check Gram, both sets of dual pairings, divisibility scales and zero sums; the integral group-ring membership is the separate exact Python certificate.

## 4. Every p>=5: symbolic affine-group certificate

Let p be an odd prime >=5, d=(p-1)/2, G=AGL_1(F_p), g=(a,b) acting by x -> ax+b, and chi(a) the quadratic character on F_p^*. The two finite G x <t>-sets, with t a commuting involution, are as follows. Each has 2p+2 elements and t is free.

- Side 0 (Y): two copies of F_p, whose signs are swapped by t but unchanged by G, plus two extra elements on which G acts by chi(a) on the sign and t swaps them.
- Side 1 (X): two copies of F_p, acted on by (x,epsilon)->(ax+b,chi(a)epsilon), plus two G-fixed extra elements swapped by t.

The t-plus modules on both are the natural permutation module plus trivial. The t-minus modules are respectively natural plus sign, and natural twisted by sign plus trivial. Their rational characters coincide: when chi(a)=1 this is immediate; when chi(a)=-1, a!=1 so the affine transformation has exactly one fixed point, making both minus traces zero. More explicitly the integral matrix C_xy=chi(x-y), chi(0)=0, satisfies C P_g=chi(a) P_g C and C^T C=p I-J. The latter follows since the quadratic character product sum on distinct rows is -1 (the ratio (x-y)/(z-y) bijects y!=z to F_p minus {1}), and each row square sum is p-1. Thus C maps the natural augmentation space invertibly onto the twisted augmentation space; the constant/sign extra components match by swapping. This explicitly establishes rational equivalence on both t eigenspaces.

Work first on the natural lattice Z^p with augmentation A={u: sum u=0}. We construct u_0,u_1,v_0,v_1 in A having dual pairings delta_ij and the following reductions as functions on F_p:

    u_0(x)=x^(d+1), u_1(x)=x^(d-1),
    v_0(x)=-x^(d-1), v_1(x)=-x^(d+1)        mod p.

All degrees are between 1 and p-2. The reductions have zero coordinate sum, and dual pairings follow from power sums over F_p: exponents p-1 give -1, whereas p-3 and p+1 give zero. This uses p>=5. To lift the u's as a primitive rank-two summand of A, extend their independent mod-p columns to a basis of A/pA, scale an additional column to determinant 1, and lift the resulting SL_(p-1)(F_p) matrix to SL_(p-1)(Z). The lift exists by elementary row generation over a field (including determinant-one diagonal scalings by elementary matrices). Now the map A->Z^2, v->(v^T u_0,v^T u_1) is onto: modulo p this follows from the indicated v reductions; modulo each prime ell!=p the augmentation pairing is nondegenerate (the ambient space splits as constants and augmentation), and the u columns are independent as part of an integral basis. Its rank-two image therefore has no prime divisor of its index. Choose any integral sum-zero lifts of the two v reductions; correct each by p times a vector of A using surjectivity to obtain the exact dual pairings.

Modulo p, C_xy=(x-y)^d. Hence C kills functions of degree d-1 (all power sums have exponent less than p-1, including the zero power p=0 in the field). It maps x^(d+1) to a nonzero multiple of x, by the term of exponent p-1 in the binomial expansion. In particular C u_1 and C v_0 are divisible by p. Set

    U_0=C u_0, V_0=C v_0/p,
    U_1=C u_1/p, V_1=C v_1.

All are integral and V_i^T U_j=delta_ij by C^TC=p I-J and zero coordinate sums. Conjugation on augmentation maps u_i v_i^T to U_i V_i^T and u_1 v_0^T to p U_1 V_0^T.

It remains essential to realize these three matrices by INTEGER group-ring coefficients, killing both trivial and sign representations. For any one of the three targets D=u v^T (in this paragraph D is a matrix, not the group), put

    L_(a,b) = sum_y D_(ay+b,y),  a in F_p^*, b in F_p.

For E0 and E1 the degrees of u,v sum to p-1. The line sum L modulo p is a constant in b, proportional to a^(deg u), because only the leading degree term survives the field power sum. Since d does not divide d+1 or d-1 for d>=2, the sum of this constant over square slopes is zero modulo p, and similarly over nonsquare slopes. For N the degree sum is p-3, so every line sum is zero modulo p. Thus in each case choose integers S_a=-L_(a,b) mod p, and adjust within each slope class by multiples of p so both the sum over squares and the sum over nonsquares are exactly zero. Define c_(a,b)=(L_(a,b)+S_a)/p in Z. Since sum_b L_(a,b)=0, the sum of these coefficients at each slope is S_a. Their total and their chi-weighted total vanish.

The affine line-sum reconstruction gives

    sum_(a,b) L_(a,b) P_(a,b) = p D.

Indeed at a fixed (x,y) the entry D_xy is counted p-1 times (one for each slope), other entries with x'!=x and y'!=y exactly once (unique nonzero slope through the two positions), and their sum is D_xy by zero row/column sums. Also sum_b P_(a,b)=J, so the S_a part cancels. Consequently sum c_(a,b) P_(a,b)=D integrally, with augmentation and sign both zero. Its sign-twisted evaluation is C D C^{-1} on augmentation and zero on constants. This proves the rank-one selector property on the t-minus lattices, including the extra trivial/sign lines, where the three operators vanish. No denominator involving p remains in a group-ring coefficient. The exact Python diagnostic independently constructs the lifts and evaluates all three operators at p=5,7,11,13,17; the argument above is for every p>=5.

## 5. Tensor selectors and the single parity cover

Fix an integer L>=2, the common total p-length of all target p-primary groups (order p^L). Put m=L(L-1). Partition the m coordinates into L-1 consecutive groups of L coordinates each. For j=0,...,L-1 define the binary index b_j which is 1 on the first j groups and 0 on all others. In the product G^m define group-ring elements

    Q_j = tensor over i of e_(b_j(i)),
    T_j = tensor over i of [ n if b_j(i)=0 and b_(j+1)(i)=1,
                            e_(b_j(i)) otherwise ],  j<L-1.

Here tensor of group-ring elements denotes the corresponding element of Z[G^m]. On any product of selected side actions, the tensor image/dual vectors have pairing delta. The Q_j are pairwise orthogonal integral rank-one projections, and T_j maps the basis vector for b_j to that for b_(j+1), vanishing on all other selected basis vectors and on the complementary kernel. Its coefficient is p^h where h is the number of side-1 choices in the changed group of L coordinates. This follows by the rank-one formula in each tensor factor; the image basis and dual functionals split an actual integral direct summand.

For p=2,3 use the product permutation actions directly and the one group-ring element

    R = 1 + (p-1) sum Q_j + sum T_j.

It acts as the identity on the complementary kernel and on the selected rank-L summand by a lower bidiagonal matrix with diagonal p and subdiagonal p^h.

For p>=5 we must avoid both unwanted plus components and denominators 2^m. Start with the product of m selected free-involution sets from Section 4, and quotient the set by the subgroup K of (C_2)^m consisting of even-parity involution choices. The residual involution t has order two and is free. G^m acts on the quotient because each t_i commutes with its G action. Over Q, the module of the quotient is the K-invariant subspace of the full product permutation module. The only characters of (C_2)^m trivial on K are all-plus and all-minus. Thus the plus representation of the quotient is the tensor of the plus modules, and its minus representation the tensor of the minus modules. Both are rationally equivalent for all side choices, by Section 4. Over Z_(p) the same direct decomposition holds since 2 is a unit. More explicitly the lift of each quotient basis vector as the sum of its parity orbit identifies the quotient permutation lattice with the K-invariant lattice; a difference of the two quotient lifts is the tensor of the differences in the m individual two-element fibers. Hence on the minus lattice there is NO additional power of two in the rank-one pairings or transition coefficients.

Use the integer group-ring element of Z[G^m x C_2]

    R = 1 + ((p-1)/2)(1-t) sum Q_j + (1-t) sum T_j.

On plus this is the identity; on minus, the selected integral p-local direct summand has diagonal p and subdiagonal 2 p^h, and the complement is identity. The same over Q proves the determinant exactly p^L, not just its valuation. This single residual involution is the reason no extraneous torsion remains. The common action-set size in this construction is 2(p+1)^m for p>=5, rather than (2p+2)^m; for p=2,3 it is (p^2+p+1)^m. These are counts of copies per cell type, not vertex bounds.

## 6. Exact arbitrary partitions

For a partition L=l_1+...+l_k with l_i>=1, cut the ordered sequence of L vertices into runs of those lengths. At an uncut transition choose all L action factors in its coordinate group on side 0; at a cut choose them all on side 1. Thus the selected bidiagonal matrix has diagonal p and subdiagonal 1 (or the p-unit 2) inside runs, and p^L (or 2p^L) at a cut. Let D be the block-diagonal matrix obtained by removing the cut entries. Each diagonal block has determinant p^(run length) and mod-p rank run length minus one, so its p-primary cokernel is exactly cyclic of order p^(run length). The off-block difference E is divisible by p^L, and D^{-1}E is integral (the denominators divide the respective block determinants, which divide p^L). It is strictly block lower triangular; I+D^{-1}E is unimodular, with inverse the finite geometric series. Therefore R's evaluated matrix on the selected block has exactly the same cokernel as D. The complementary part is identity, and the full determinant is p^L; there is no torsion at another prime. This realizes exactly the target p-group. The *same* element R and group are used for every partition of L. The 1,275 small composition cases (all cuts for L=1,...,8 at p=2,3,5,7,11) are checked by exact Smith reduction in the Python diagnostic. If L=1 the unique target is cyclic C_p, realized by the same common fixed-vertex presentation with one generator and relator p times that generator. If L=0 no primary gadget is needed.

## 7. Spectral and topological realization, including nontransitive actions

We recall and generalize the fixed-cell realization to finite permutation sets which need not be transitive. All sets above are rationally equivalent and have the same size N. An invertible real G-intertwiner between two equivalent real permutation spaces yields an orthogonal one by polar decomposition (the positive Gram factor commutes with G). We can choose the orthogonal intertwiner U to send the all-ones vector to the all-ones vector: the G-fixed spaces have equal dimension, and these two vectors have equal norm sqrt(N); compose with an orthogonal adjustment on the fixed space, identity on its orthogonal complement. No transitivity is needed. This also handles the nontransitive parity quotient. Equivalence of the affine minus spaces was established explicitly in Section 4.

For an integral square group-ring matrix A (here a 1-by-1 matrix R suffices) invertible in all the evaluated rational permutation spaces, build a graph at one fixed vertex o with one three-edge loop per generator type and sheet. Each loop has two private interior vertices. For each column type, expand its group-ring coefficients in a finite common signed word of generator type and group element; on sheet s attach a relator disk along that word, using generator sheet g s for a letter g. The cellular relation matrix in the graph cycle basis is exactly the evaluated A, hence connected, H_1=coker A and H_2=0 when square nonsingular. A zero-length word can be padded by a cancelling pair; in the present construction determinant nonzero ensures nonzero columns. 

Realize each relator disk by a private top collar cycle with one vertex per edge of the boundary walk, and cone cap. For a bottom edge (f_i,f_(i+1)) and consecutive private collar vertices (w_i,w_(i+1)), use triangles (w_i,f_i,f_(i+1)), (w_i,w_(i+1),f_(i+1)), then cap with a private center. The bottom walk has distinct consecutive vertices and length at least three. Private collar and cap vertices ensure this is an abstract simplicial realization with no unintended identifications, even with repeated bottom edges. Each nonfixed simplex type is indexed by the N sheet labels, with incidence maps between nonfixed types signed sheet permutations (or identity); fixed singleton face rows are all ones. Choose orientations by vertex types, distinct within each simplex, so the signs are common. The block-diagonal chain maps U on sheet types and identity on the fixed singleton intertwine each boundary AND its transpose, including fixed/free rows because U1=1. They are orthogonal; thus the actual ordinary Hodge Laplacians in all degrees are intertwined. 

Under barycentric subdivision, a flag simplex type is a nested chain of old types, indexed by its top nonfixed sheet, or a fixed singleton. Face maps are compositions of the old sheet permutations, identity, or fixed singleton maps; orientation signs depend on flag position. The same proof gives Hodge equality on the flag complexes. This is not an unsupported claim that subdivision preserves arbitrary Hodge isospectrality. Barycentric subdivision preserves homology and is flag.

For all primes dividing the common order, take a wedge at the distinguished fixed vertex of the corresponding primary constructions, choosing each target's primary partition. Common types for different prime gadgets are kept separate; the direct sum of their orthogonal intertwiners on nonfixed simplex types and identity on the shared vertex intertwines all boundaries and adjoints, also after flag subdivision as above. Wedge gives direct sum of H_1 and zero H_2, hence exactly T_j. For the all-trivial family take the same filled triangle. This proves sufficiency and the theorem.

## 8. Scope and reproducibility

This is an exact unstabilized classification for rationally acyclic connected flag 2-complexes, stronger than the previous stabilized theorem. In particular a cyclic group of order p^L and ANY partition of that order can occur together in the same Hodge spectrum, even simultaneously with all partitions. The sheet bound is much larger than the previous stabilized bound; no minimum vertex count is asserted. The construction uses fixed cells, not honest covers. The general topology, affine argument and tensor/partition proof are analytic; only the indicated finite arithmetic certificates have been replayed in Lean/Python. Independent review should focus on the affine integral coefficient constraints, parity quotient lattice, and rank-one transition decomposition, as well as the fixed-cell template. The original MO existence question was already implied by Bartel-Page (see dossier), so no original solved count changes. The new exact rationally acyclic classification is a companion with external priority HOLD, not a claim of prior-art clearance. 
