# Normal-linear-support regular inverses in finite p-groups

**Agent 89, 2026-12-10. New analytic theorem; independent review requested.** This strengthens Agent 85's orbit-tiling and small-degree theorems for the original Knutson–Murray p-group question (MO 315780, 2018; Sambale 2025). The original unrestricted conjecture is not claimed solved.

## Theorem

Let G be any finite p-group, chi an irreducible complex character, and N normal in G. Suppose chi vanishes outside N and every irreducible constituent of Res_N chi is linear. Then there exists a **genuine** character beta of G such that chi beta = rho_G, the regular character.

This includes every normally monomial irreducible (induced from a linear character of a normal subgroup), without an index or degree restriction. It also covers arbitrary Clifford multiplicity on the supporting subgroup N, and nonfaithful characters. In particular every irreducible of every metabelian p-group has a genuine regular inverse. The supporting subgroup itself need not be abelian.

The key is a weighted orbit-tiling lemma for a p-group action on an arbitrary twist set. Unlike the preceding unweighted tiling of Lin(N), it enforces the full Clifford restriction lattice simultaneously for nonlinear constituents as well.

## 1. Weighted orbit lifting

Let K be a p-group of order p^k acting by automorphisms on a finite abelian p-group L, written multiplicatively. Suppose L acts on a finite set X and K also acts on X, compatibly:

    a(l x) = a(l) a(x)  (a in K, l in L, x in X).

Let d:X -> positive powers of p be invariant under both actions, and assume

    |Stab_L(x)| <= d(x)^2  for all x.                         (1)

Let O be one K-orbit in L, |O|=p^v, and assume k=2u+v for some integer u>=0. For x in X let |Kx|=p^v_x. Then there is a K-invariant nonnegative **integer** function g on X with

    sum_{o in O} g(o^{-1}x) = p^(u+v) d(x),                   (2)
    p^floor((k-v_x)/2) divides g(x).                           (3)

Proof. Choose a K-invariant flag 1=B_0 < B_1 < ... < B_b=L with successive order-p factors. Such a flag exists by applying the class equation to the normal subgroup L of the p-group L semidirect K: any nontrivial normal subgroup of a p-group has nontrivial intersection with its center; choose a central subgroup of order p in it and iterate in the quotient. In particular the flag is invariant under the action of K.

Put L_i=L/B_i, X_i=X/B_i (the orbit set of B_i on X), and O_i the image of O in L_i. The compatible actions descend to X_i. All quotient maps are equivariant. The induced d on X_i is well-defined. Write pi for the map X_i -> X_(i+1) and also, where indicated, L_i -> L_(i+1).

The fibers of O_i -> O_(i+1) have equal size, since both sets are transitive K-sets. That size is either 1 or p, as the group-map kernel has size p. Call the latter a full layer. There are exactly v full layers, since |O_b|=1 and |O_0|=p^v.

Construct g_i backwards on X_i, maintaining K-invariance and the equation

    sum_{o in O_i} g_i(o^{-1} x) = p^(u+v) d(x).               (4)

At i=b, L_b is trivial and O_b is a singleton, so set g_b(x)=p^(u+v) d(x).

At a singleton layer set g_i=g_(i+1) composed with pi. The summation bijection O_i -> O_(i+1) immediately gives (4).

At a full layer, the kernel C=B_(i+1)/B_i has order p. For x in X_i let p^epsilon be the cardinality of its C-orbit (epsilon is 0 or 1). The C-orbits are the fibers of pi, and epsilon is invariant under L_i and K. For a function h on X_i write (pi_* h)(z)=sum_{pi(y)=z} h(y). Summing first over the p elements of each full fiber of O_i yields the exact identity

    sum_{o in O_i} h(o^{-1}x)
      = p^(1-epsilon) sum_{o' in O_(i+1)}
                              (pi_* h)(o'^{-1} pi(x)).        (5)

Indeed, for each representative of a fiber, the p action terms traverse its C-orbit with multiplicity p^(1-epsilon). Thus it suffices to construct an invariant g_i with p^(1-epsilon) pi_* g_i = g_(i+1).

For each K-orbit Q in X_(i+1), choose any one K-orbit U in X_i over Q (possible because pi is surjective). Each fiber of U -> Q has size p^delta, delta in {0,1}, delta<=epsilon. Give each element of U coefficient

    g_i(x) = g_(i+1)(pi(x)) / p^(1-epsilon+delta),             (6)

and give every unchosen orbit over Q coefficient zero. This is invariant and gives the required pushforward in (5).

All divisions are exact: a nonzero coefficient starts at p^(u+v+w) at the terminal layer, where d(x)=p^w, and each full layer divides it by p^ell for ell=1-epsilon+delta in {0,1}; singleton layers do not divide. At most v full layers occur. In particular coefficients are nonnegative integers at every stage. All of (4) follows by backward induction.

It remains to show (3), which is the main new constraint. Follow any point x with nonzero g_0(x) through the flag, and write s for the sum of its losses ell at the full layers. At the end g_0(x)=p^(u+v+w-s). We have

    s <= v,
    s <= v_x + h,  where p^h=|Stab_L(x)|.                   (7)

For the second inequality, at every layer let delta be the exponent of the size ratio of the K-orbit of x_i to that of x_(i+1). The sum of delta over all layers is at most v_x by telescoping. The sum of 1-epsilon over all layers is exactly h: successive fibers of the L_i-orbit of x_i onto the L_(i+1)-orbit of x_(i+1) have size p^epsilon, and hence the product of those sizes is |Lx|=p^(b-h). Each loss is either zero or (1-epsilon)+delta. This proves (7).

By (1), h<=2w. Adding the two bounds in (7),

    2s <= v+v_x+2w.
    2(u+v+w-s) >= 2u+v-v_x = k-v_x.

Consequently g_0(x) is divisible by p^floor((k-v_x)/2); the coefficient zero also satisfies this. Set g=g_0. QED.

The construction permits different stabilizers on different twist orbits, and does not assume that a tiling complement is invariant under the stabilizer of the chosen orbit in L. That stronger invariance is false in general (e.g. upper-unitriangular group in dimension three). Instead, the loss from the full layers is paid either by growth of the selected K-orbit or by the linear-twist stabilizer of the point.

## 2. Application to irreducible characters

By Clifford theory write chi|_N=e f, where e=p^u and f=sum_{lambda in O} lambda for a G-orbit O of linears of N, |O|=p^v. Since chi vanishes off N, its squared norm on N is [G:N], whereas its Clifford decomposition gives e^2|O|. Thus [G:N]=p^(2u+v). Let K=G/N, L=Lin(N), X=Irr(N), with K acting by conjugation and L by tensoring. The K-actions are well-defined since inner automorphisms of N fix its characters. They satisfy compatibility. The degree function d(eta)=eta(1) is a power of p and invariant under both actions.

For every eta, the linear-twist stabilizer has size at most eta(1)^2: if lambda eta=eta, then the multiplicity of lambda in eta conjugate(eta) is exactly 1 by the character inner product, and eta conjugate(eta) has degree eta(1)^2. Thus (1) holds.

Apply the lemma to obtain g. For each G-orbit U in Irr(N), choose any irreducible psi_U of G lying over a representative eta. By Clifford theory,

    Res_N psi_U = p^m_U sum_{eta' in U} eta',

where the multiplicity p^m_U satisfies p^(2m_U)<=[I_G(eta):N]=p^(k-v_eta). For completeness, the Clifford correspondent on I_G(eta) restricts to p^m_U eta; Frobenius reciprocity shows that its degree is p^m_U eta(1) and it occurs with multiplicity p^m_U in Ind_N^I eta. Comparing dimensions gives the squared-multiplicity bound. Multiplicity is a p-power by the degree formulas for irreducibles of p-groups.

Equation (3) makes the following a genuine character:

    beta = sum_U (g(eta_U)/p^m_U) psi_U.

Its restriction is the character with coefficient function g on Irr(N). Multiplication by f acts on coefficients exactly as the sum of the L-translates in (2), so

    f Res_N beta = p^(u+v) rho_N,
    Res_N(chi beta) = p^(2u+v) rho_N = [G:N]rho_N.

Both chi beta and rho_G vanish off N; on N the latter equality is exactly rho_G|_N. This proves the theorem, with positivity of beta.

## 3. Consequences and the remaining obstruction

1. **All normal monomial induction, every degree.** If chi=Ind_N^G lambda is irreducible for N normal and lambda linear, then it is supported in N and its restriction is an orbit sum with e=1. The theorem applies, extending A85's earlier index-p^3 theorem. More generally the theorem applies whenever the subgroup S generated by the nonzero support of chi has S'<=ker chi. This is equivalent to linearity of the restriction to S; S is normal since the support is a union of conjugacy classes.

2. **All metabelian p-groups, including nonfaithful irreducibles.** Pass to the faithful image G/ker chi. A85's faithful metabelian argument (Theorem 3 in [orbit tilings](orbit-tiling-agent85.md)) constructs a normal abelian subgroup A containing the derived subgroup of that image such that the faithful irreducible restricts to a sum of chi(1) distinct linears. In that construction the subgroup has index chi(1), from the Lagrangian index in the inertia quotient. Hence the squared restriction norm is exactly its index, and the faithful character vanishes off A. Its preimage N in G is normal, supports chi, and chi|_N has only linear constituents. The present theorem applies directly on G; it does not incorrectly inflate a regular character of the quotient. This resolves the nonfaithful gap identified by A85.

3. **All p-groups with an abelian normal subgroup of index <=p^4.** Let A be such a subgroup, [G:A]=p^j, j<=4. With Clifford exponents u,v for Res_A chi, one has 2u+v<=j and degree chi(1)=p^(u+v). If u=0, A85's ordinary orbit tiling gives a genuine inverse by tensor induction (even without a support assumption). If u>=1 and degree <=p^2, use A85's uniform small-degree theorem. Otherwise u=1,v=2,j=4 is the only possibility: the squared restriction norm p^(2u+v)=[G:A] forces chi to vanish off A by the full character norm, and the new theorem gives an inverse. This improves the preceding index-p^3 bound.

4. **Degree p^3 residual.** In a smallest counterexample to the virtual or genuine statement, Robinson's maximal-subgroup reduction places the support in Phi(G). Let N be the normal subgroup generated by that support; then [G:N]=p^k, k>=2 since a noncyclic p-group has generator rank at least two. Write chi|_N=p^u sum_{eta in O} eta, |O|=p^v, eta(1)=p^w. The equalities k=2u+v and a=u+v+w hold for degree p^a. By the new theorem w>=1. By A85's homogeneous nonlinear support-shrinking lemma, v>=1 (otherwise one could shrink N, contradicting its definition). For a=3 this leaves (u,v,w)=(0,1,2), (0,2,1), (1,1,1); the first has k=1, impossible. The two remaining cases are

       (u,v,w,k)=(0,2,1,2) or (1,1,1,3).

   Thus a degree-p^3 counterexample would require a nonlinear orbit of degree-p constituents on its support-generated subgroup, with precisely one of these two profiles. This is a restriction on a smallest bad group in the corresponding induction, not proof that such groups exist. General nonlinear Clifford orbits remain the principal obstacle.

## 4. Verification

The exact [Lean file](../sims/NormalLinearInverse89.lean) (Lean 4.36.0-rc2) proves the universal path-loss estimates, the exponent bound with a literal Clifford multiplicity hypothesis, divisibility of the final power, preservation of a local lifted fiber sum and its finite convolution, and the intermediate division budget. Nine named declarations PASS using only standard axioms (propext, Quot.sound, Classical.choice); no sorry or native_decide. The finite-group flag, action-fiber identity, and character theory above are analytic, not asserted to be formalized end-to-end.

The independent [Python diagnostic](../sims/normal_linear_inverse89.py) constructs every target orbit in upper-unitriangular actions on F_p^n for (p,n)=(2,2),(2,3),(2,4),(3,2),(3,3), and every subspace-orbit family of twist sets (all coset spaces over the subspaces). It independently evaluates the literal action-sum equation at every layer and every quotient point, and checks divisibility by the maximal allowed Clifford multiplicity. For parity k-v odd, a trivial extra order-p factor is appended to K. All 200 lifts / 3,170 final coefficient checks PASS. This is a finite combinatorial diagnostic, not enumeration of actual characters of all p-groups or a substitute for the analytic proof.

Reproduce from repository root:

    lean problems/knutson-p-group-regular-inverse/sims/NormalLinearInverse89.lean
    python3 problems/knutson-p-group-regular-inverse/sims/normal_linear_inverse89.py

Prior scope: the earlier A85 results give unweighted orbit tiling and an inverse multiplied by the Clifford multiplicity, plus low-index and faithful special cases. The new weighted lifting proves the required integral restriction directly in the normal-linear-support case. External novelty assessment and independent mathematical review remain pending. No new verified-original count.
