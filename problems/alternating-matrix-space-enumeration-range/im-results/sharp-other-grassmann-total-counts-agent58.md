# Sharp enumeration for symmetric, general and Frattini matrix spaces; exact total counts

Agent 58, 2026-12-13. Companion to [the sharp alternating-range candidate](../results/proof.md). This extends the enumeration method in three directions, including the non-split characteristic-two Frattini module, and derives exact asymptotics rather than only cubic and quadratic logarithmic terms. The 2025 source is Bläser–Li–Qiao–Rogovskyy, *On average orders of automorphism groups of bilinear maps over finite fields*, [arXiv:2503.07299v1](https://arxiv.org/html/2503.07299v1), §§1.2–1.4 and 4. The stronger 2026 Li–Qiao aggregate-count preprint may overlap; its full text was inaccessible during the initial search. These are author-level companion results, not additional complete-original counts.

## 1. Statements

Put V=F_q^n, N=n(n−1)/2, M_+=n(n+1)/2, M_0=n². For each of the following representations let X_d denote the Grassmannian of d-dimensional subspaces of the indicated module, and let G be the indicated acting group. For n≥96:

| Module | Acting group | Full sharp enumeration range | Expected excess stabilizer upper bound in range |
| --- | --- | --- | --- |
| Alternating forms (dimension N) | PGL_n(q) | 3≤d≤N−3 | q^(24−n)/(q−1) (previous manuscript) |
| Symmetric forms (dimension M_+) | PGL_n(q) | 3≤d≤M_+−3 | q^(24−n)/(q−1) |
| All bilinear forms (dimension M_0) | PGL_n(q) | 2≤d≤M_0−2 | q^(20−2n)/(q−1) |
| Mixed Λ²V⊕V (dimension M_+) | GL_n(q) | 3≤d≤M_+−3 | q^(25−n) |
| Frattini module in characteristic two (dimension M_+, q=2) | GL_n(2) | 3≤d≤M_+−3 | 2^(25−n) |

In each case the number of orbits is asymptotic to [dim(module) choose d]_q / |G| uniformly throughout the stated range, with relative error at most the last column. Every complementary boundary layer fails this asymptotic along any sequence n→∞, even with q varying. For the mixed/Frattini and symmetric modules, the layer d=2 is ruled out by a positive expected contribution from projectively distinct rank-one transvections or reflections, **not** by a dimension-count argument. Almost all labelled and unlabelled interior objects have trivial effective stabilizer.

The upper bound for the mixed module holds more generally for any GL(V)-module W in an exact sequence 0→Λ²V→W→V→0, without assuming the extension splits. The lower-bound sharpness statement is for the split mixed module and the specific Frattini module, as exhibited below.

### Exact total group/algebra counts

For any finite field of order q write C_q=product_{i≥1}(1−q^(−i)), and let ell=3t+r, 0≤r≤2. As ell→∞, uniformly in the field size (restricted to prime p for group counts), the number of isomorphism classes is given by the following equivalents.

Define the three exponent tables:

| r | E_−(ell) | E_+(ell) | E_0(ell) |
| --- | --- | --- | --- |
| 0 | 2t³−6t² | 2t³−4t²+t−2 | 4t³−5t² |
| 1 | 2t³−4t²−3t−1 | 2t³−2t²−t−1 | 4t³−t²−2t−1 |
| 2 | 2t³−2t²−5t−2 | 2t³−2t−1 | 4t³+3t²−t−1 |

Put A_−(r,q)=1+q^(−1) if r=0, and 1 otherwise. Put A_+(r,q)=1+q^(−3) if r=2, and 1 otherwise.

* Groups of order p^ell, class at most two and exponent dividing odd p: (p−1) C_p^(−2) A_−(r,p) p^E_−(ell).
* Groups of order p^ell with central elementary-abelian Frattini subgroup, for **every** prime p: C_p^(−2) A_+(r,p) p^E_+(ell).
* Cube-zero commutative F_q-algebras of dimension ell, not necessarily unital: (q−1) C_q^(−2) A_+(r,q) q^E_+(ell).
* Cube-zero associative F_q-algebras of dimension ell, without a commutativity assumption: (q−1) C_q^(−2) q^E_0(ell).

Thus even the exact residue-class-dependent leading constants and linear terms are determined. The factors 1+q^(−1) and 1+q^(−3) arise from two adjacent dominant generator dimensions whose exponent gaps stay constant. The remaining generator dimensions are exponentially negligible.

## 2. Common invariant-subspace estimates

We use Sections 2–3 of the previous [alternating-space proof](../results/proof.md), which established the following two bounds for any invertible operator T on an M-dimensional space. Let m be its maximum geometric eigenspace dimension over an algebraic closure, r(T)=M−m, and P_d(T) the probability that a uniform d-space is invariant. Then

       P_d(T) ≤ q^(d²+d−d r(T)),
       P_d(T) ≤ 2^M q^(d−r(T)d(M−d)/M).

These follow respectively from counting ordered invariant bases and counting rational-canonical submodule types, so they apply without a semisimplicity assumption. Passing to the annihilator of an invariant subspace replaces d by M−d and the operator by its dual inverse, with the same r(T).

For g∈GL_n(q) put c(g)=dim End_{F_q[t]}(V_g), L(g)=n²−c(g). The previous proof also gave:

* At most q^(2n) rational-canonical conjugacy classes and class size at most q^(L+n).
* For non-scalar g with L<16n, a rational eigenvalue λ with s=rank(g−λI) in 1,...,15. There are at most q^(2ns+1) matrices for each s.
* For the exterior square, r≥n−2 for nonscalars, r≥(L−2n)/2 generally, and r≥s(n−2s) in the near-scalar range.

We recall the key bilinear eigenspace estimate because it also gives the symmetric and full-tensor versions. Extend scalars to the algebraic closure. If v_{a,j} counts Jordan blocks of eigenvalue a with length at least j, the dimension of all bilinear forms satisfying β(gx,gy)=μ β(x,y) is

       H_μ = sum_{a,j} v_{a,j} v_{μ/a,j} ≤ sum_{a,j} v_{a,j}² = c(g).

The identity follows from the minimum-of-block-lengths dimension of the intertwiner space, and the inequality from 2ab≤a²+b². For symmetric or alternating forms the off-diagonal Jordan-block pairs are determined by one of the two opposite blocks, whereas the sum of the same-block contributions is at most n (each single-block intertwiner space has dimension at most its length). Consequently the eigenspace dimension is at most (c+n)/2 for either symmetry. This is valid in characteristic two: symmetry and alternation still determine the opposite block by its transpose, with the diagonal restrictions only reducing dimension.

For symmetric forms M=M_+, giving r≥L/2, in particular the weaker exterior-square bound. For all bilinear forms M=M_0 giving r≥L.

## 3. Uniform rank bounds for symmetric and general bilinear representations

It is convenient to work on the dual modules Sym²V and V⊗V; dualizing and replacing g by g^(-1) preserves all eigen-codimension bounds. In characteristic two, the symmetric bilinear-form space is the dual of the quotient symmetric power Sym²V; we do **not** identify it with the invariant subspace of tensors by averaging over the two permutations.

For non-scalar g choose independent x,gx in V. In Sym²V, the subspace x·V has dimension n and intersects gx·V in exactly the line spanned by x·gx (verify on a basis starting with x,gx). An eigenspace of the induced operator intersects x·V only in that intersection, so r≥n−1. In V⊗V the spaces x⊗V and gx⊗V have zero intersection, yielding r≥n.

Now take s=rank(g−λI)≤15, with E=ker(g−λI), I=im(g−λI), and A a complement to E. Choose E_0≤E disjoint from I with dimension at least n−2s. On E·A in Sym²V,

       (Sym²g−λ²I)(e·a)=λ e·(g−λI)a.

The products E_0·I are independent on product bases of the disjoint spaces, giving rank at least s(n−2s) for the eigenvalue λ². For any other eigenvalue the operator minus that eigenvalue is invertible on Sym²E, whose dimension is at least s(n−2s) since n≥96. Thus the same near-scalar bound as the exterior square holds.

For the full tensor square the analogous two formulas on E⊗A and A⊗E give image containing E_0⊗I and I⊗E_0. They are disjoint, as seen by extending bases of E_0 and I. Hence rank at least 2s(n−2s) for λ². For other eigenvalues E⊗E gives rank at least (n−s)²≥2s(n−2s). Therefore the full-tensor bound is twice the near-scalar bound used for alternating and symmetric squares.

## 4. Mixed and non-split Frattini modules

Suppose 0→Λ²V→W→V→0 is an exact sequence of GL(V)-modules. For each eigenvalue μ of g on W, its eigenspace maps into the μ-eigenspace on V, with kernel contained in the μ-eigenspace on Λ²V. Thus its dimension is at most m(Λ²g)+n. Since dim W=N+n, it follows that r_W(g)≥r_{Λ²V}(g). All three exterior-square nonscalar rank bounds transfer immediately. This handles the non-split representation in characteristic two without choosing a GL-invariant complement.

For a nonidentity scalar g=λI, λ≠1, the actions on the submodule and quotient are the scalars λ² and λ, respectively, and these are different. The minimal polynomial on W divides (X−λ²)(X−λ), so W splits into the corresponding eigenspaces for this particular element. Their dimensions are N and n. Thus r_W(g)=n. The identity alone acts trivially throughout the Grassmannian. There are fewer than q nonidentity scalars to count.

## 5. Summation bounds

By annihilator duality it suffices to treat d≤M/2. All exponent estimates below are valid for n≥96 and q≥2. Write Z for the sum of P_d(g) over nonscalar matrices, not merely the probability of a nontrivial stabilizer.

### Symmetric and mixed modules

For 3≤d≤n−6, the basis-count bound reduces to q^(12−3r), because

       (d²+d−dr)−(12−3r)=(d−3)(d+4−r)≤0.

As in the alternating proof, the near-scalar contribution is at most

       q^13 sum_{s=1}^{15} q^(−sn+6s²) ≤ q^(23−n),

using the maximum at s=1 and 15≤q^4. The large-class contribution is at most

       q^(2n) max_{L≥16n} q^(L+n+12−3(L−2n)/2)
       ≤ q^(12−2n) ≤ q^(23−n).

For n−5≤d≤M/2, d(M−d)/M≥n−7, since M≥N and (n−5)²/N≤2. The submodule-type bound gives P_d≤q^(3M/2−r(n−7)). For M=M_+ the near-scalar contribution is at most

       q^(2n+5+3M_+/2−(n−2)(n−7)) ≤ q^(23−n),

because 2ns−s(n−2s)(n−7) is maximal at s=1 for 1≤s≤15. The final exponent inequality, multiplied by four, reduces to −n²+51n−128≤0. For the large classes the upper bound is

       max_{L≥16n} q^(L+3n+3M_+/2−(L−2n)(n−7)/2)
       ≤ q^(23−n),

by decreasingness in L and −25n²+279n−92≤0 at L=16n.

Thus the sum over nonscalars is at most 2 q^(23−n)≤q^(24−n). For symmetric forms the effective stabilizer excess is this sum divided by q−1, since scalars act trivially on subspaces. For mixed modules add the nonidentity scalar contribution: in the small-d region it is ≤q^(13−3n), and in the larger-d region it is ≤q^(1+3M_+/2−n(n−7))≤q^(23−n), the latter inequality reducing to −n²+35n−88≤0. The total is at most 3q^(23−n)≤q^(25−n).

### General bilinear forms

For 2≤d≤n−6 use r≥n and the identity

       (d²+d−dr)−(6−2r)=(d−2)(d+3−r)≤0.

For near-scalars the contribution is bounded by

       q^7 sum_{s=1}^{15} q^(−2ns+8s²) ≤ q^(19−2n),

using the maximum at s=1 and 15≤q^4. For large classes, r≥L yields

       q^(2n) max_{L≥16n} q^(L+n+6−2L) ≤ q^(6−13n).

For n−5≤d≤M/2, M=n², the same large-d probability bound gives near contribution

       q^(2n+5+3n²/2−2(n−2)(n−7)) ≤ q^(19−2n),

and large-class contribution

       max_{L≥16n} q^(L+3n+3n²/2−L(n−7)) ≤ q^(19−2n).

The first inequality reduces after multiplication by two to −n²+44n−84≤0, the second to −29n²+266n−38≤0 at L=16n. Hence Z≤q^(20−2n). Dividing by q−1 gives the claimed projective effective-stabilizer excess. The supporting integer inequalities compile in [SharpOtherGrassmann58.lean](../sims/SharpOtherGrassmann58.lean).

Burnside's lemma says that the orbit count divided by |X_d|/|G| is exactly the expected effective stabilizer order. The expected excess also bounds the probability of a nontrivial stabilizer, and twice that excess bounds the fraction of unlabelled orbits with nontrivial stabilizer: the total bad-orbit weight is E[|Stab|1_bad]≤E[|Stab|−1]+Pr(bad). This proves all interior assertions.

## 6. Sharp complementary boundary layers

Let [M choose d]_q be the Gaussian coefficient. Its standard product formula gives

       q^(d(M−d)) ≤ [M choose d]_q ≤ 4 q^(d(M−d)),
       |GL_n(q)| ≥ q^(n²)/4.

The constant 4 is uniform: product_{i≥1}(1−q^(−i))≥(1−q^(-1))(1−sum_{i≥2}q^(−i))≥1/4.

For symmetric and mixed modules the proposed main term tends to zero when d=0 or 1, so it cannot be asymptotic to an orbit count ≥1. For d=2, consider the following large sets of distinct effective group elements having a fixed eigenspace of codimension n−1.

* Symmetric forms, odd q: reflections with eigenvalue −1 on a line and +1 on a complementary hyperplane. Each induces an eigenspace of codimension n−1 on Sym²V (the cross products), and hence on the dual. For n≥3 their projective classes are distinct, since the eigenvalue of multiplicity n−1 is normalized to +1. There are ((q^n−1)/(q−1)) q^(n−1) such elements.
* Symmetric forms, even q: nonidentity transvections. With g e_2=e_2+e_1 and other basis vectors fixed, the image of Sym²g−I is spanned by e_1² and e_1 e_j for j≥3, so has dimension n−1. This follows directly by substituting e_2+e_1, with the cross term in its square zero in characteristic two. Their projective classes are distinct (all eigenvalues are 1).
* Mixed split module, every q: the same transvections have rank n−2 on Λ²V and rank 1 on V, hence rank n−1 on W.
* Frattini module at q=2: choose the standard commutator basis c_ij and power basis s_i of the free group's Frattini subgroup. The above transvection changes c_2j by c_1j for j≥3 and changes s_2 by s_1+c_12, fixing all other basis elements. The n−2 wedge images and the final vector are independent, so its rank is n−1.

The number of nonidentity transvections in GL_n(q) is exactly

       (q^n−1)(q^(n−1)−1)/(q−1),

by writing the transvection as I+x⊗f with x,f nonzero, f(x)=0, and dividing the pairs by the q−1 simultaneous inverse scalings. Every 2-space contained in the displayed fixed eigenspace is invariant. Its probability is

       [M−n+1 choose 2]_q/[M choose 2]_q
       = q^(−2(n−1)) (1+o(1)),

uniformly in q as n→∞, by the Gaussian product formula. Thus the transvection contribution to the expected effective stabilizer excess is at least q/(q−1)(1+o(1)), and the reflection contribution has the same lower equivalent. In particular the excess does not tend to zero, even when q→∞. This proves sharpness at d=2.

For general bilinear forms, d=0 is again impossible for the proposed asymptotic. At d=1,

       [n² choose 1]_q/|PGL_n(q)| = (q^(n²)−1)/|GL_n(q)| ≤4,

while the congruence orbit count is at least n, by the n distinct nonzero ranks of a bilinear form. Hence it too fails. Dual annihilator arguments give all complementary upper layers in all cases. For general/symmetric/exterior representations the dual action is identified by the automorphism g↦g^(−T); for mixed modules the transvection fixed-space codimension is unchanged upon taking the dual inverse, so no self-duality assumption is needed.

## 7. Exact correspondence with groups and cube-zero algebras

Here we give the bridge to group counts, including the characteristic-two module. The classical correspondence is also stated in the 2025 source Proposition 4.1, Proposition 4.2, and §4.3 (which references Higman and Blackburn–Neumann–Venkataraman).

A group with central elementary-abelian Frattini subgroup has exponent dividing p², central commutators of exponent dividing p, and central p-th powers. For generator rank n its relatively free group F can be presented with generators x_i, central elements s_i=x_i^p and c_ij=[x_i,x_j] for i<j, with all central generators of order p and the indicated commutator relations. Normal forms are x_1^a_1...x_n^a_n times a central word, with all exponents in 0,...,p−1. Independence of the normal-form coordinates can be seen by constructing the group on F_p^n×F_p^(N+n): the central cocycle is the sum of the coordinate carry cocycles (integer representatives 0,...,p−1, then reduction mod p) in the s_i coordinates and the bilinear cross cocycle sum_{i>j} ±a_i b_j c_ji with the sign chosen for the commutator convention. Carry satisfies the cocycle identity by comparing the total integer carry of three summands, and the cross term satisfies it by bilinearity. The resulting group realizes all relations and all independent central coordinates. Hence F/Φ(F)=V and Φ(F) has independent c_ij,s_i basis.

Every group of the variety with generator rank n is a quotient F/K with K≤Φ(F), by choosing a minimal generating tuple and using the universal presentation. Indeed the induced map of Frattini quotients is an isomorphism of n-spaces, forcing the kernel into Φ(F). Conversely every such quotient has generator rank n and Frattini subgroup Φ(F)/K. Two quotients are isomorphic exactly when a lift of the generator change carries their kernels into one another. To justify the lift, choose preimages in F of the isomorphic images of generators; their classes form a basis modulo Φ(F), so the endomorphism of F defined by them is onto by the finite-p-group Burnside basis theorem (alternatively their commutators and powers span Φ(F) as explained next). It is therefore an automorphism. Conversely an automorphism carrying one kernel to the other induces the quotient isomorphism.

Changing the generating tuple by central factors does not change commutators or p-th powers. The induced action on Φ(F) therefore depends only on g∈GL(V), and every such g occurs. The span of c_ij is the invariant Λ²V. Modulo this span the powers s_i transform by g on V, so there is the exact sequence in Section 4. For odd p, (xy)^p=x^p y^p because the central commutator has exponent p and p divides p(p−1)/2; hence the power span is invariant, giving the split representation Λ²V⊕V. For p=2, the square identity (xy)²=x² y²[y,x] gives the non-split action and specifically the transvection formula in Section 6. The kernel K has codimension d=dim Φ(F/K), and annihilator duality turns this into a d-space with the same stabilizer size. Thus the mixed enumeration applies to **all primes**, including p=2.

For exponent-p odd groups the same presentation with s_i=0 gives the exterior-square correspondence. For cube-zero algebras A (A³=0), take V=A/A², W=A². Multiplication is an onto bilinear map V×V→W, since W is annihilated by A. In the commutative case it is symmetric. Conversely every onto map of this kind gives a cube-zero associative algebra on V⊕W; associativity holds because all triple products vanish. Changes of bases on V,W classify these algebras, since adding a linear map V→W does not affect multiplication. Equivalently classify the kernels of the surjective maps V⊗V→W (general case) or Sym²V→W (commutative case) up to GL(V). Their annihilators are precisely the d-spaces of the bilinear-form modules already counted. This includes characteristic two without extra square constraints.

## 8. Summation over generator dimensions: exact leading constants

Let ell be the total logarithmic group order, or total algebra dimension. For a fixed n take d=ell−n. In each of the four cases the total number is the sum of the parameter counts just described, ignoring infeasible d. For n in the middle interval ell/2≤n≤5ell/6, both n,d tend linearly to infinity and d≤M−3 when ell is large. The uniform interior theorem gives the parameter equivalent

       c C_q^(−2) q^F(n,ell),

uniformly over this interval, where c=q−1 for modules acted on by PGL, c=1 for Frattini modules acted on by GL, and

       F(n,ell)=d(M−d)−n².

Indeed [M choose d]_q/q^(d(M−d)) tends uniformly to 1/C_q when d and M−d tend to infinity, and |GL_n(q)|/q^(n²) tends uniformly to C_q. These assertions follow from the product formula and the bound on geometric-series tails, with C_q≥1/4. The errors in Section 5 are also uniformly vanishing.

The contribution outside the middle interval is negligible: every parameter count is at most the number of subspaces, ≤4q^(d(M−d)). For M=n(n±1)/2 its cubic leading expression is n²(ell−n)/2, whose maximum in the two excluded regions is at most ell³/16 or 25ell³/432, respectively, strictly less than 2ell³/27. For M=n² double all these cubic expressions, still with a strict gap. The other terms are bounded in magnitude by O(ell²) uniformly, and a middle parameter n≈2ell/3 gives the leading cubic maximum up to O(ell²). Summing at most ell+1 outside terms does not affect the relative asymptotic.

It remains to evaluate the discrete maximum and all contributions within constant exponent distance of it. For the exterior and symmetric/mixed modules set sigma=−1 or +1 respectively. The exact cubic polynomial is

       F_sigma(n,ell) = −n³/2 + (ell/2−b)n² + b ell n − ell²,
       b=2+sigma/2.

Its discrete difference ΔF(n)=F(n+1)−F(n) is strictly decreasing throughout the middle interval: the second difference is ell−3n−3−2b<0. Equivalently the continuous second derivative there is negative. With ell=3t+r, the dominant n and neighboring difference values are:

| Module | r | maximizing n | ΔF immediately before, at maximum |
| --- | --- | --- | --- |
| exterior | 0 | 2t | 1, −3t−2 |
| exterior | 1 | 2t | 2t+2, −t |
| exterior | 2 | 2t+1 | t+2, −2t−2 |
| symmetric/mixed | 0 | 2t−1 | 2t+4, 2−t |
| symmetric/mixed | 1 | 2t | t+4, −2t |
| symmetric/mixed | 2 | 2t+1 | 3, −3t−3 |

For the first line the next preceding difference is 3t+1, so only n=2t−1 is within constant distance of the maximum, with exponent gap 1. For the last line the next preceding difference is 3t+6, so only n=2t is within constant distance, with exponent gap 3. In every other case all nonmaximizing terms have gap at least t−2. Strict discrete concavity makes the same statement for all farther integers. Substituting these maximizing n in F_sigma gives exactly E_− and E_+ in Section 1.

For the full tensor case the polynomial is

       F_0(n,ell) = −n³+(ell−2)n²+2ell n−ell².

Its second difference is strictly negative in the middle interval. The maximizing n is 2t,2t,2t+1 for r=0,1,2 respectively; the neighboring differences are respectively (t+1,−5t−3), (5t+2,−t), (3t+3,−3t−3). Thus there is no constant-gap runner-up and all nonmaximizing terms have gap at least t. Substitution gives E_0 in Section 1.

These difference identities and polynomial values are kernel-checked by the Lean file. The discrete concavity argument gives a relative remainder O(ell q^(−t+2)) for the exponent sum, which tends uniformly to zero. Combining with the uniform parameter equivalents and negligible outer sum yields all four displayed exact total-count asymptotics.

## 9. Status and checks

[SharpOtherGrassmann58.lean](../sims/SharpOtherGrassmann58.lean) contains sixteen declarations: eight stabilizer-bound exponent inequalities, two discrete-concavity inequalities, three conjunctions of exact maximizing/runner-up exponent values, and three conjunctions of adjacent-difference identities. They compile with Lean 4.36.0-rc2, warningAsError, without sorry and using only the standard axioms propext, Classical.choice, Quot.sound. These are explicit arithmetic checks, not a fully formalized group-enumeration proof. The module/rank arguments and group/algebra bridges are proved analytically here.

The result strengthens the source's earlier cubic/quadratic estimates for groups and commutative algebras, and relaxes the analogous linear-dimension restrictions for symmetric and general matrix spaces. It does not claim that the already answered 2007 problems in §1.2 are new. Priority against the later 2026 enumeration work and independent review are pending. The separate alternating-space open question is the only complete-original candidate currently registered for this research strand.
