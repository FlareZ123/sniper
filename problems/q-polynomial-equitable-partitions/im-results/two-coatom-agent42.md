# Two coatom first orbits at arbitrary odd cyclic order

Agent 42, 2026-12-10, #4375. Author-level analytic partial theorem, independent review and external priority pending. Follows the complete two-primary theorem by extending the trace obstruction to partial CRT-coordinate invariance.

## Statement

Let X be a connected regular simple graph with a full Q-polynomial filtration F_k=V_0+...+V_k and two cyclic layers of equal odd size n, with rational first nonconstant adjacency eigenvalue theta. Write n as a product of its distinct primary factors. Assume primitive first support is absent.

Call a Galois orbit of frequencies a **coatom orbit at r** if it is unit in every primary coordinate except r, where its coordinate has strictly smaller than maximal order (possibly zero). Suppose there are two distinct primes p,q dividing n such that each has a coatom first orbit whose first space projects nontrivially onto both sheets. Then X admits an equitable singleton CRT grid or d<=3, for arbitrary numbers of primes and arbitrary prime exponents.

In the branch where the primitive W_2 is a mixed line, the both-sheet hypothesis can be weakened to mere nonzero first support on a coatom orbit at each of two distinct primes: the product obstruction forces both these first orbits to be mixed. In the scalar primitive W_2 branch the stated both-sheet hypothesis is used.

The prior odd d=3 theorem then gives Liu's conclusion in this class at author-chain level. This does not claim that every primitive-absent first support contains two such coatoms.

## 1. Notation and partial unit-slab rigidity

Use the notation and elementary facts of [the complete two-primary theorem](two-primary-complete-agent42.md): R,S,T are the connection indicators, H_g is the Hermitian two-coordinate Fourier block, W_k(g) is its part in F_k, Delta_g=hat R(g)-hat S(g), and L_g=hat R(g)+hat S(g). The labels theta,eta,xi are the first three nonconstant adjacency eigenvalues. All labels are integers by rationality of the first space. Galois actions vary primary units independently, and changing a primary r-coordinate preserves the unordered residues of H_g's two integer eigenvalues modulo r. The layer projections of W_1 generate the entire frequency group. A mixed first line deficient at degree two is balanced by doubling. An entire primary axis with Delta=0 yields an equitable singleton grid.

Here is a useful strengthening of the unit-slab lemma. Let B be an integer digit function on the spatial cyclic group with values in [0,M], where M<r, and suppose its Fourier coefficients are integers throughout the r-unit slab. Let s be any distinct primary factor. If the Fourier coefficients on that slab are invariant **modulo r** under changing the s-coordinate while holding all the other coordinates fixed, then they are invariant **exactly** under changing the s-coordinate there.

Proof: split the group as C_{r^e} x H, where H is the complementary product of primary factors. For any r-unit u, write

    f(y)=sum_x B(x,y) chi_u(x).

The Fourier transform of f on H equals hat B(u,v). Since the latter is integer-valued, Galois conjugacy shows that f is unchanged when u varies through its orbit. Averaging over u gives

    f(y)=B(0,y) - (1/(r-1)) sum_{ord(x)=r} B(x,y).

It is rational in [-M,M] and also an algebraic integer, hence an integer. By the assumed residue invariance, choose an integer c(v_rest) depending only on the complementary coordinates other than s so that hat B(u,v)-c(v_rest) is divisible by r for every v. At a spatial y with nonzero s-coordinate, Fourier inversion gives

    (|H|/r) f(y) =
       sum_v ((hat B(u,v)-c(v_rest))/r) conj(chi_v(y)),

because the subtracted term cancels in the s-coordinate sum. The right side is an algebraic integer; the rational left side is an integer. Since r is coprime to |H|, r divides f(y). The digit bound gives f(y)=0. Thus f is supported on the spatial subproduct with s-coordinate zero, which says exactly that its Fourier transform is independent of the s-coordinate. The same proof with a constant residue in all complementary coordinates yields the earlier constant-slab lemma.

We use this with B=R+S, M=2. The lemma requires no bound on the number of complementary primes, since only the r-coordinate is averaged.

## 2. Primitive degree-two possibilities

Let U be the primitive orbit and A_p,A_q the two coatom orbits in the statement. If each has first support with both projections, choose mixed first vectors from them and vary their coordinates independently so that their sum is primitive: at p or q exactly one summand is a unit; at all other primes both are units and cancellation can be avoided since the primes are odd. Their nonzero mixed product lies in W_2(U). Hence W_2(U), as W_1(U)=0, is either a mixed line of label eta or the scalar full plane with pair (eta,eta).

Assume from now on that no primary-axis grid exists and d>=4.

## 3. Mixed primitive W_2

This branch only needs the existence of nonzero coatom first support at p and q. Indeed, any pure first vector on A_r (r=p or q) can be multiplied by a first vector with unit r-coordinate and nonzero projection onto its sheet (exists by separation); independently adjust all coordinates to make the sum primitive. Its pure product contradicts mixed W_2(U). A full first plane likewise contains pure vectors. Thus both A_p,A_q have mixed first lines.

If W_2(A_r) remains a line, it is balanced by doubling. Choose any primary axis on which A_r is unit. For every first vector on that axis, multiplying by a suitable balanced first vector of A_r whose sum with it stays in A_r forces that axis first vector balanced. Also every frequency on the axis is the sum of two A_r frequencies, by canceling all other coordinates and expressing the target as two units. W_2 on that axis therefore contains a balanced mixed vector. At each nonzero axis block a balanced first eigenline, a balanced degree-two eigenline, or a scalar degree-two plane implies Delta=0. This gives a grid, contrary to assumption. Consequently W_2(A_p),W_2(A_q) are full with pair (theta,eta).

Let H_r be the subgroup generated by A_r; it contains the entire product of the other primary factors and the subgroup in the r-factor of the orbit's additive order. Every member of H_r is a sum of two members of A_r, by independent odd unit two-sums in each factor of its subgroup. A full W_2(A_r) times a mixed W_1(A_r) fills W_3 on H_r. Also W_2(A_p) times W_1(A_q) fills W_3(U), with pair (eta,xi). (In fact d<=5, since H_p+H_q is the whole group and every frequency is a sum of two members of each orbit, one upgraded to degree two, although this bound is not needed below.)

Compare A_p to U by changing only the p-coordinate, and A_q to U by changing only the q-coordinate. The unordered pair reduction gives

    theta=xi mod p, and theta=xi mod q.

Call theta,eta,xi the low labels. Every nonzero block full at W_3 has both labels low. For any complementary coordinates of p not all zero, the block obtained by setting its p-coordinate to zero is in H_p and nonzero, so every pair with these complementary coordinates has only low residues modulo p. When the complementary coordinates are all zero, use a nonzero p-axis block, in H_q. The same holds for q. Thus every label occurring at a nonzero frequency is congruent to either theta or eta modulo p, and similarly modulo q. If theta and eta were congruent modulo p, all nonzero traces would have the same residue modulo p. The constant-slab lemma would force exact equality on the p-unit slab, contradicting the distinct traces theta+eta of A_q and eta+xi of U. Hence theta and eta are distinct modulo p, and by symmetry modulo q.

We may therefore count, in a nonzero block, the number of eta residues modulo p or modulo q. For a low pair these two counts coincide because theta and xi lie in the same class and eta is in the other class in both moduli.

### 3.1. Axis count

The count modulo p is constant on the nonzero p-axis by the single-coordinate residue invariance. All these blocks are full at W_3 by H_q, and W_2 on each contains a mixed vector from two A_q first vectors (cancel other coordinates). If the count is zero, every such pair is among theta,xi. A pair (xi,xi) contradicts the nonzero W_2. A pair (theta,theta) is scalar. A pair (theta,xi) has a mixed first line deficient at degree two, balanced by doubling within its Galois orbit. All these possibilities give Delta=0 at every p-axis block; regularity also gives zero at the constant block. This is a grid. If the count is two, every pair on the axis is scalar (eta,eta), again a grid. Thus the count is exactly one on the nonzero p-axis, and by symmetry also on the nonzero q-axis. Their pairs are low, so the count is one for either modulus on either axis.

### 3.2. Residue propagation in the two-coordinate slices

Write a frequency as (u,v,w), with u in the p-primary group, v in the q-primary group, w in the product of all remaining factors. If w!=0, every block (0,v,w) is nonzero and belongs to H_p, hence has a low pair. Its eta-residue count modulo q is invariant under varying v. Since low pairs have the same count modulo p and q, its eta-residue count modulo p is also invariant under varying v. For every p-unit u, compare (u,v,w) to (0,v,w) modulo p; it follows that its count modulo p is independent of v.

When w=0 and v!=0, the q-axis block (0,v,0) has count one modulo p by section 3.1, so (u,v,0) has count one modulo p too. When v=0, (u,0,0) is the p-axis and also has count one. Therefore the modulo-p count at (u,v,w) is independent of v for every p-unit u and every w. No comparison to the constant block is needed.

As every p-residue is theta or eta, the trace modulo p on the p-unit slab is therefore independent of the q-coordinate. Apply the partial unit-slab rigidity lemma to B=R+S with r=p and s=q: the trace is EXACTLY independent of that coordinate throughout the slab. But A_q and U differ only in their q-coordinate and have different traces theta+eta and eta+xi. This contradiction excludes the mixed branch.

This reasoning also shortens the two-primary proof: the propagated residue counts themselves suffice, without needing to enumerate crossed high-label types.

## 4. Scalar primitive W_2

Here U has pair (eta,eta). Every frequency is a sum of two primitives, so F_4 is full. By assumption d>=4 we have d=4, with fourth nonconstant label zeta.

For any prime r, let L_r denote the frequency set in which all primary coordinates other than r are units. Every block on L_r is full at W_3. Indeed, for each sheet choose a first orbit with unit r-coordinate and nonzero projection on that sheet. Given target g in L_r, vary this orbit's unit coordinates independently to make g-h primitive: in r choose a unit avoiding cancellation modulo r; in other coordinates g is a unit, so avoid cancellation if the first orbit coordinate is also a unit (if not, no cancellation is possible). The full primitive W_2 at g-h times the chosen first vector gives the pure vector on its sheet at g in W_3. Both sheets are obtained.

Now suppose r is either p or q, with the stipulated coatom first orbit A_r having both projections. The first label theta occurs on L_r, and eta occurs by the primitive pair. The third label xi must occur there as well: otherwise W_2 is full on all L_r since W_3 is full there. For an arbitrary frequency g, choose a mixed first vector from A_r and vary its unit coordinates to make g-h have unit coordinates at every prime other than r, so g-h lies in L_r. This is possible by the odd unit choice in each of those coordinates, with no restriction on the r-coordinate. Multiplication by the mixed vector fills W_3(g), making F_3 terminal, contradiction. Thus theta,eta,xi all occur on L_r. Comparing each block to the primitive pair by changing only the r-coordinate shows theta,eta,xi congruent modulo r.

Consequently the residue partitions on the four labels theta,eta,xi,zeta modulo p and modulo q both coarsen the triple-plus-singleton partition {{theta,eta,xi},{zeta}}. They are comparable. Choose r whose partition is coarser, and write s for the other prime. Changing the s-coordinate preserves the unordered pair modulo s and therefore modulo r. In particular the trace modulo r on its unit slab is independent of the s-coordinate. The partial unit-slab lemma implies exact independence there.

Compare A_s to U by changing only s, while retaining the other unit coordinates (including r). Their traces must be equal, namely 2 eta. A_s is full at W_3 by its inclusion in L_s. Its pair contains theta and the other label is among theta,eta,xi. Because theta!=eta, the only possible pair at trace 2 eta is (theta,xi), not (theta,theta) or (theta,eta). In particular its first space is a line still deficient at W_2. The both-projection hypothesis makes it a mixed line, so it is balanced by doubling. As A_s is unit in the r-coordinate, the balanced-axis argument of section 3 gives Delta=0 on the entire r-axis, hence a grid. Contradiction.

This proves the stated theorem.

## Status

The argument uses no enumeration or bound on prime sizes or exponents. The new key is partial unit-slab Fourier rigidity: residue invariance along one coordinate lifts to exact invariance even when all other residue classes vary. It gives an analytic extension of the two-primary proof to arbitrary odd coatom-rich first support. The residue cancellation, count compatibility and partition comparability primitives are included in [OneThinPrimary42.lean](../sims/OneThinPrimary42.lean) and [TwoPrimary42.lean](../sims/TwoPrimary42.lean), whose exact blobs were locally kernel checked with standard axioms only. This manuscript's Fourier and grade arguments are handwritten and require independent mathematical review. No original solution-count increase.