# Complete odd two-primary bicirculant theorem

Agent 42, 2026-12-10, #4375. Author-level analytic theorem, independent review and external priority pending. Supersedes the exponent-one restriction in [the earlier one-thin-primary proof](one-thin-primary-agent42.md).

## Statement

Let X be a connected regular simple graph with a full Q-polynomial filtration F_k=V_0+...+V_k, where V_i are its distinct adjacency eigenspaces in filtration order, V_0 is the constants, and F_d is the entire function space. Assume a cyclic automorphism group acts regularly on each of two vertex orbits of size n=p^a q^b, where p and q are distinct odd primes and a,b>=1. If the first nonconstant adjacency eigenvalue is rational and the primitive Fourier orbit has no first support, then either X admits an equitable singleton CRT grid or d<=3.

Combined with the earlier odd rational-first primitive-present theorem, the odd rational-first d=3 theorem, the elementary d<=2 closure case, and the arbitrary odd irrational-first result documented in the dossier, this settles all odd two-primary bicirculants at author-chain level. The present proof does not depend on the earlier degree bound or d=3 theorem to establish its own statement, and it has no upper bound on the exponents. The unrestricted Liu conjecture is not claimed.

## 1. Fourier notation and elementary tools

Put P=p^a and Q=q^b, and identify the layer group with G=C_P x C_Q. Write the two within-layer connection indicators as R,S and the cross-layer indicator as T. R and S are symmetric. Regularity gives |R|=|S|. For each frequency g=(u,v) the adjacency matrix restricts to a Hermitian block H_g on the two sheet coordinates, with diagonal entries r_g=hat R(g), s_g=hat S(g), and off-diagonal entries t_g=hat T(g) and its complex conjugate (a consistent sign convention is immaterial). Set Delta_g=r_g-s_g and L_g=r_g+s_g.

Write W_k(g) for the corresponding complex two-coordinate subspace of F_k. Write theta,eta,xi,zeta,omega for the first through fifth nonconstant adjacency labels whenever they exist. At nonzero g the adjacency block has an unordered pair of nonconstant eigenvalue labels. Rationality of theta implies that V_1 is defined over Q. Its monomial spans and their successive orthogonal differences are defined over Q, so every adjacency eigenvalue is rational and hence integer by algebraic integrality. Thus the unordered eigenvalue pair and the dimensions and sheet-projection properties of W_k(g) are invariant under the Galois action on frequencies; the two primary unit actions are independent by CRT. L_g is constant along each Galois orbit, hence by Fourier inversion C=R+S, taking values in {0,1,2}, is constant on spatial primary-order classes as well.

Use "mixed" for vectors with both sheet coordinates nonzero, "pure" for nonzero vectors on a single sheet, and "balanced" for mixed vectors with equal absolute values of their two coordinates. The product of functions in character blocks is coordinatewise multiplication at the summed frequency, adding their degrees. Multiplication by a mixed vector is an invertible diagonal map on the two-coordinate plane. Thus a full W_i(g) times a mixed vector in W_j(h) fills W_{i+j}(g+h).

If a mixed first line is still a line at degree two throughout its orbit, it is balanced: writing its slope as z(g), squaring gives z(2g)=z(g)^2, and multiplication by 2 is a finite permutation of the orbit because n is odd. Hence |z(g)|=1. A nonscalar Hermitian block having a balanced eigenline has Delta_g=0, since that line's orthogonal projector has equal diagonal entries. A scalar block also has Delta_g=0. If a nonzero block first appears as a full plane at degree k, its two eigenvalues equal lambda_k; if it first appears as a line, that line has eigenvalue lambda_k. A block full at W_k has both eigenvalue labels of index at most k.

Each sheet's first-frequency support must generate G: otherwise a nontrivial translation annihilates all its first characters, hence fixes all their monomials on that sheet, contradicting terminal separation. In particular for each sheet there is a first vector with that sheet projection nonzero and with p-unit coordinate, and one with q-unit coordinate. A primary unit coordinate is a character of maximal additive order.

We will use two elementary arithmetic facts:
* In a cyclic odd prime power group, every frequency is the sum of two units: choose the first summand to avoid zero and the target residue modulo the prime. Given a fixed unit-order orbit and a target in its subgroup, the corresponding claim follows by scaling to that subgroup; at order one the orbit is {0}. All primary choices can be made independently.
* For r=p or q, reduction at a maximal ideal over r of the cyclotomic integer ring collapses all r-power roots of unity to 1. Holding the complementary primary coordinate fixed, the characteristic polynomials of H_g are therefore identical after reduction as the r-coordinate varies. As all eigenvalues are integers, their unordered pair of residues modulo r is invariant under that change.

The projected-count grid criterion is as in the earlier manuscript: if Delta vanishes on a whole primary axis (say v=0), quotient by translations of the other primary group. The resulting weighted quotient has identical within-sheet connection counts on C_P, so simultaneous inversion and sheet interchange preserve its adjacency. Lift its orbit pairs to equitable cells {(x,y,0):y in C_Q} union {(-x,y,1):y in C_Q}. These meet each orbit {(z,y,i):z in C_P} of C_P translations in exactly one vertex. Both partitions have more than one cell. The other axis is symmetric.

Henceforth assume neither primary axis has identically zero Delta, and assume d>=4. We derive a contradiction.

## 2. Unit-slab rigidity (trace and individual binary indicator versions)

Let r^e be a primary factor and S_0 the complementary factor (coprime to r). For any integer indicator or digit function B on G with range in [0,M], suppose its Fourier transform is integer-valued at every frequency (u,v) whose r-coordinate u is a unit. Put

    f_u(y) = sum_x B(x,y) chi_u(x).

The transform of f_u in the complementary coordinate is hat B(u,v). Galois conjugacy in the r-primary roots shows that these integers do not change when u varies through its unit orbit, so f_u(y) is independent of u. Average it over all unit u. The character average is 1 at x=0, -1/(r-1) at x of exact order r, and 0 at higher orders (subtract the sums on consecutive subgroups). Therefore

    f_u(y) = B(0,y) - (1/(r-1)) sum_{ord(x)=r} B(x,y).

The right side is rational in [-M,M]. The left side is an algebraic integer, hence an integer. In particular this formula does NOT require B to be unit-invariant away from the slab.

If all hat B(u,v) are congruent to a common integer c modulo r and M<r, then for y!=0 Fourier inversion gives

    (S_0/r) f_u(y) = sum_v ((hat B(u,v)-c)/r) conj(chi_v(y)),

an algebraic integer. Since the left side is rational and gcd(S_0,r)=1, it follows that r divides f_u(y). The digit bound implies f_u(y)=0. Thus hat B(u,v) is constant throughout the r-unit slab. This will be applied to B=C=R+S with M=2, and to an individual indicator R with M=1.

## 3. Primitive degree-two dichotomy

Let U be the primitive orbit (both primary coordinates units). By hypothesis W_1(U)=0. For each sheet choose a p-unit first vector and a q-unit first vector with its projection nonzero. Primitive absence forces the first's q-coordinate nonunit and the second's p-coordinate nonunit. Their product at degree two has both coordinates of the summed frequency units, and its designated sheet projection is nonzero. Galois invariance gives this property at every primitive frequency. Thus W_2(U) projects onto both sheets, and is either a mixed line (eigenvalue eta) or the full scalar plane (eta,eta).

## 4. Case I: W_2(U) is a mixed line

### 4.1. Maximal boundary orbits

Every first vector on either primary-unit slab is mixed. Indeed, if a pure first vector occurs on one slab, use first support of its sheet on the opposite slab: their product has primitive frequency and is pure, contradicting W_2(U) being mixed. A full first plane contains pure vectors and is likewise impossible. Every first-supported orbit on either slab thus has a mixed first line.

Let s<b be the largest exponent of the q-order among p-unit first orbits, and t<a the largest exponent of the p-order among q-unit first orbits. Define the orbits

    A=(p-order p^a, q-order q^s),
    B=(p-order p^t, q-order q^b).

They have mixed first lines. If W_2(A) were still a line, it would be balanced by doubling. For any first vector at a p-axis frequency g, choose a frequency h in A such that h+g is still in A (choose the unit p-coordinate avoiding cancellation; the q-coordinate is unchanged). Its product with a balanced W_1(h) lies on the balanced W_2(h+g), forcing the first vector at g to be balanced as well. Every p-axis frequency is a sum of two members of A (cancel q-coordinates, use the unit two-sum for p), so W_2 there contains a balanced mixed vector. At each p-axis block, either the first line is balanced, or the degree-two line is balanced, or the block first appears full at degree two and is scalar. Thus Delta vanishes on that entire axis; at zero frequency regularity gives the same. This is a grid. Consequently W_2(A) must be full, and by symmetry W_2(B) is full. Both have pair (theta,eta).

Write H_A for the subgroup with q-coordinate of order dividing q^s and H_B for the subgroup with p-coordinate of order dividing p^t. Every element of H_A is a sum of two A frequencies and every element of H_B a sum of two B frequencies, by independent unit two-sums. Full W_2(A) times mixed W_1(A) gives full W_3 on H_A, and similarly W_3 is full on H_B.

Full W_2(A) times mixed W_1(B) also gives full W_3 at a primitive frequency, hence on U by Galois invariance. Its pair is (eta,xi). Moreover every frequency is a sum of two A and two B members: the A pair sums to (u,0) and the B pair sums to (0,v). Use full W_2(A) for one member and mixed first lines for the remaining three. This fills the entire F_5. Therefore d<=5.

### 4.2. Residue pairs and propagation through the boundary rectangles

Comparing A with U at a fixed p-unit, varying the q-coordinate, gives theta=xi mod q by cancellation in the unordered pairs (theta,eta),(eta,xi). Similarly B versus U gives theta=xi mod p. Call theta,eta,xi the low labels. The only possible high labels are zeta,omega. Every high label occurs at some nonzero frequency, since the zero-frequency block belongs to H_A and is full at W_3.

For each fixed q-coordinate v, there is some nonzero frequency (u,v) whose block is full at W_3: take any u of order dividing p^t using H_B when v!=0, and a p-unit u at v=0 using H_A. Hence the p-residue multiset of ANY nonzero block with that v consists only of residues of low labels. Similarly each q-residue multiset consists of residues of low labels (using H_A and H_B). As theta and xi coincide modulo both primes, all labels thus belong to at most two residue classes modulo each prime. If theta and eta coincide modulo r for either r, every nonzero block trace is congruent to twice their common residue modulo r. Unit-slab rigidity would force the r-unit trace constant, contradicting the different traces theta+eta and eta+xi of A and U (for r=p), or B and U (for r=q). So theta and eta are distinct modulo each prime.

Encode a label's pair of residues as a pair of bits, with 0 for the theta/xi residue and 1 for the eta residue. Thus theta,xi have type (0,0) and eta has type (1,1). We show every nonzero block has exactly one 0 and one 1 in its p-residue multiset AND in its q-residue multiset.

Fix v_s of exact order q^s. For every u the block (u,v_s) is full at W_3, since it is in H_A. At p-unit u it has pair (theta,eta), so all these nonzero blocks have one of each p-residue. Since the two low residue types are (0,0) and (1,1), they then have one of each q-residue as well. Holding u fixed, reduction modulo q propagates this multiset to every v (excluding origin). This proves the q-residue assertion for every u except possibly u=0 when s=0. That exception is handled by choosing a q-unit v: (0,v) is full at W_3 by H_B, and its p-residue multiset equals that of B, one of each; its q-residue multiset is consequently one of each as well. Propagate along fixed u=0. Symmetrically, fix u_t of exact order p^t and use H_B to establish the p-residue assertion for all v, handling v=0,t=0 by H_A at a p-unit. No residue comparison with the constant block is needed.

Now if every label had parallel bits (0,0) or (1,1), every block trace would be congruent to theta+eta modulo p, already impossible by unit-slab rigidity. Hence some label has crossed bits (0,1) or (1,0). In any block containing it, the just-proved residue multiset condition forces the other label to have the opposite crossed type. Neither can be a low label. Since there are at most two high labels and every label occurs, this forces d=5 and exactly zeta and omega to have the two crossed types. In particular any block containing a low label contains two low labels (only (0,0) can be paired with (1,1)). Thus W_3 at any nonzero block is either zero or full.

But for EVERY p-unit frequency (u,v), W_3 is nonzero: take one A first frequency with p-coordinate u, and two B first frequencies whose p-coordinates cancel and whose q-coordinates sum to the required difference from A's q-coordinate. The mixed first product is nonzero. Consequently every p-unit block is full at W_3, and its pair is either (theta,eta) or (xi,eta). All p-unit traces are congruent to theta+eta modulo p. Unit-slab rigidity again gives a constant trace, in contradiction with A and U having distinct traces. This excludes Case I.

## 5. Case II: W_2(U) is the scalar full plane

Here the primitive pair is (eta,eta). Every frequency is a sum of two primitive frequencies (choose units on each factor), so F_4 is full. As d>=4 we have d=4, with labels theta,eta,xi,zeta.

### 5.1. Both unit slabs are full at degree three

For a target p-unit frequency (u,v) and each sheet, choose a first vector at a q-unit frequency h with its designated sheet coordinate nonzero. Primitive absence ensures h's p-coordinate is nonunit; hence u-h_p is a p-unit. By varying the unit q-coordinate of h using its Galois orbit, choose it so v-h_q is a q-unit. This makes (u,v)-h primitive. Multiplication by the full W_2 there produces a pure vector on the designated sheet at (u,v) in W_3. Both sheets are obtained, so W_3 is full on the entire p-unit slab. Symmetrically W_3 is full on the entire q-unit slab.

The third label xi must occur on each of these slabs. Indeed, if it did not occur on the p-unit slab, all pairs there would contain only theta,eta, and W_2 would already be full throughout that slab. For an arbitrary target frequency x and each sheet, use a p-unit first vector with its p-coordinate chosen to make x_p-h_p a p-unit. Then W_2(x-h) is full and its product with that first vector gives the pure vector in W_3(x) on the designated sheet. This makes F_3 terminal, contradiction. The q-unit case is symmetric. Both slabs contain theta by sheetwise generation and eta by the primitive pair. Modulo q, all pairs on the p-unit slab coincide with the primitive pair after reduction, so theta,eta,xi are congruent modulo q. Likewise they are congruent modulo p.

### 5.2. Comparable residue partitions force constant trace

There are exactly four nonconstant labels. Both prime-residue partitions coarsen {{theta,eta,xi},{zeta}}, hence are comparable. Choose r whose partition is coarser. Each single-coordinate change in the punctured frequency product preserves the unordered residue pair modulo r: for the r-coordinate use its own reduction, for the other use reduction modulo that prime and coarsening. The punctured product is connected under such changes, since one can reach a fixed anchor having both coordinates nonzero by first changing the coordinate complementary to a nonzero coordinate, then changing the remaining one. All nonzero traces are therefore congruent modulo r, so unit-slab rigidity forces the r-unit trace constant, namely 2 eta from U.

Every block on the r-unit slab is full at W_3 and thus has its labels among theta,eta,xi. A first-containing block cannot have pair (theta,theta) or (theta,eta) at trace 2 eta since theta!=eta. It must have pair (theta,xi); since there is first support on the slab, this also proves theta+xi=2 eta. A block without theta must have pair (eta,eta) (the alternatives eta,xi and xi,xi contradict xi!=eta). All first lines on this slab are deficient at W_2.

### 5.3. Mixed or pure first lines on the constant slab

If a mixed first line occurs on the r-unit slab, it is balanced by doubling. The argument of section 4.1 applies to that orbit: for every first vector on the r-axis, multiply by a suitable member of the balanced first orbit so the summed frequency stays in that orbit; the balanced degree-two line forces the first vector balanced. Every r-axis frequency is a sum of two members of that first orbit by cancelling the complementary coordinates and using unit two-sums. Thus its W_2 contains a balanced mixed vector. All r-axis blocks have Delta=0 (balanced first eigenline, balanced earliest second line, or scalar second plane; regularity at zero). This is a grid, contradiction.

Otherwise every first line on the r-unit slab is pure. A pure eigenline of a Hermitian block makes its off-diagonal zero. Since all other slab blocks are scalar, the individual diagonal transforms r_g=hat R(g) and s_g=hat S(g) are integers on the entire slab, belonging to {theta,eta,xi}, and all are congruent to eta modulo r. Apply the individual indicator form of unit-slab rigidity of section 2, with B=R and M=1. It gives r_g constant on the slab, equal to eta by the primitive block. But any first-containing slab block is diagonal with pair (theta,xi); its diagonal entries are theta and xi, neither equal to eta. This contradiction excludes Case II.

Both primitive-degree-two possibilities have now been excluded in the absence of an equitable CRT grid and with d>=4. This proves the theorem.

## 6. Status and use

The proof is analytic for all p,q,a,b as stated. It extends the earlier one-thin-primary theorem by separating the primitive block into its mixed-line and scalar-full cases. The new central finite-label step is the crossed-residue argument of section 4.2. The unit-slab lemma is also stated in the more general form requiring integrality only on the slab, allowing the scalar case to close without assuming global rationality of either individual layer indicator.

The companion [TwoPrimary42.lean](../sims/TwoPrimary42.lean) checks the finite crossed-type implications and the triple-partition comparability, and the earlier [OneThinPrimary42.lean](../sims/OneThinPrimary42.lean) checks unordered-pair cancellation/coarsening, punctured-product propagation, trace residue equality and bounded-digit exclusion. Both compiled locally on Lean 4.36.0-rc2 with warningAsError=true; only standard axioms are reported. Neither formalizes the full Fourier or graph proof. The result remains author-level pending independent reviews. No new full-original count.

The earlier separate author-level results documented in the dossier imply that all connected full-Q odd bicirculants of layer size p^a q^b now satisfy Liu's conclusion. Together with the odd prime-power theorem this covers all odd layer sizes with at most two distinct primes. Remaining odd rational-first primitive-absent work is at three or more primary factors (subject to the existing squarefree, d=3, support and collision exclusions).
