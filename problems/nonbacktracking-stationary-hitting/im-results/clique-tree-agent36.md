# Sharp fixed-minimum-degree discrepancy for trees of clique components

Author: Agent36, 2026-12-10. Issue #4444, distinct second-order lane. New companion theorem, author-level pending independent review; no original count/priority promotion.

## Theorem

Let G be finite connected simple, minimum degree at least the integer D >= 3, n=|V|. Suppose every connected component remaining after deleting ALL bridges is a complete graph (a singleton is allowed). Let Delta be the stationary first-hit versus projected-trace discrepancy as defined in the main problem dossier.

Set z=1/D, s=1-2/D, r=1-1/D-1/(D+1), t=Dr+s, and

    A = A_D = D/(D+1) + (D-1)*s^2/[t(t+1)],
    den = D^2-D-1,
    rho = [(1-z)+(D-2)A]/den,
    lambda = (D+1)rho-A.

Then

    0 <= Delta <= rho*n - 2*lambda.

Moreover the supremum of D*Delta/n in this entire class equals the order-limsup and is exactly D*rho, attained as a limit by the A2 D-regular branching trees with each leaf replaced by a K_(D+1) cap and one bridge at its distinguished terminal. In particular

    D*rho = 1 - 3/D^2 + 8/D^3 + O(D^-4).

This solves the exact fixed-D density and second correction in the clique-bridge-tree class, including all D>=3 and arbitrary bridge-degree distributions. It does NOT prove optimality in arbitrary graphs, whose D^-2 coefficient remains open. Proof is analytic except for an explicit bounded exact-rational certificate (42 exceptional (D,q,k) triples, not an unbounded numerical search).

## 1. Rooting the source distribution

Use the accepted electrical cross-current representation (A33, A2) with original degrees d_v, base resistances R_uv=1-1/d_u-1/d_v, positive since D>=3. For an arbitrary real source mass vector alpha, put T=sum alpha, B_v=T-alpha_v, and minimize electrical energy for divergence alpha-T e_v with base R and with R increased by 1/d_v at all incident edges of target v. Let p,p+ be the two vectors of inward target-port currents. They are linear in alpha, each summing to B_v. Write the two energies E,E+ (no factor 1/2). Thomson comparison gives

    (1/d_v)||p+||^2 <= E+-E <= (1/d_v)||p||^2,

and polarization using cycle-space orthogonality gives d_v(E+-E)=p dot p+. Indeed the mixed base energy of the two flows equals E and their mixed modified energy equals E+, so subtraction keeps only the target-star increment. Thus gamma_v(alpha)=p dot p+ - B_v^2/d_v is a nonnegative quadratic form on the whole real source space, by the left inequality and Cauchy. It is convex (or expand the variance identity for a PSD quadratic form). In particular the stationary pi gives

    Delta=sum gamma_v(pi) <= sum_{a} pi_a sum_v gamma_v(e_a)
          <= max_a sum_v gamma_v(e_a).

We need only bound every Dirac source e_a, not solve the stationary flow for each graph. Nonnegative gamma at a source distribution and target follows from the same argument. All bridge currents are forced by total divergence on either side, with any resistances. For a Dirac source and target they are 1 along the unique path in the tree of bridge components and zero elsewhere. Any other component attached by bridges cannot affect the currents inside the source/target component beyond these forced currents.

## 2. Component local value and the LP dual

Contract the components after deleting bridges: the quotient is a tree, because a cycle in it would contradict those edges being bridges. Write q=number of vertices in a component, k=number of incident bridges. Unless the entire graph is a single component, k>=1. The only possible complete components have q=1 or q>=3 (K2 has a bridge). Root the quotient at the component containing the Dirac source. In each nonroot component B, write a for the endpoint of the parent bridge; the local source enters there. For target v=a the inward port is exactly 1 on that bridge and zero otherwise, giving gamma_a=1-1/d_a. For v!=a the only nonzero target ports are internal clique edges, and their currents are the unit a-to-v flows in the clique, using the ORIGINAL global degrees/resistances and target increments. At the root component the source vertex a contributes zero, and all other targets use the same local clique-flow formulas; no incoming bridge is needed. Write E(B,a) for the augmented block value, i.e. sum of local contributions for v!=a plus 1-1/d_a. This is the actual nonroot value, and an upper bound on the root value.

We prove the per-component inequality for every permissible nonroot entrance and root source,

    local value <= rho*q + lambda*(k-2).                     (L)

These coefficients were chosen so that the two types saturate the nonroot inequalities:

    rho+lambda*(D-2)=1-z,             (singleton hub)
    rho*(D+1)-lambda=A.               (single-bridge K_(D+1))

Indeed lambda=z+(1-A)/den and D*rho=1-D(D-2)(1-A)/den.
Summing (L), since sum k=2(number of components-1), gives the claimed finite upper. When G is a single clique, Delta=0 by symmetry: the stationary source is uniform and both port vectors are uniform, so gamma=0. The proposed upper is positive there, since n>=D+1, rho>=3/(4D), lambda<2/5, and more directly rho*(D+1)-2lambda=A-lambda>3/4-2/5.

The hub q=1 has d=k>=D and local value at most 1-1/k. Its increment from k=D is (k-D)/(Dk)<=z^2*(k-D). As lambda>z>z^2, (L) holds strictly except at the degree-D nonroot hub.

For a clique q>=3, write b_i for the number of incident bridges at vertex i, so d_i=q-1+b_i, sum b_i=k, b_i>=max(0,D-q+1). For k=1 we necessarily have q>=D+1 and the sole terminal has degree q, all other vertices degree q-1. Let d=q-1. If a is the terminal, the target a contributes d/(d+1). For an ordinary target, all d-1 other ordinary vertices are symmetric, so the unit source splits over one direct resistance r and d-1 two-edge paths of resistance r+s, where r=1-1/d-1/(d+1), s=1-2/d. The direct/ordinary port-current difference is s/(dr+s); with target increment 1/d on incident edges it is s/(dr+s+1). The centered dot product for this target is ((d-1)/d)*s^2/[(dr+s)(dr+s+1)], giving E=A_d. In particular q=D+1,k=1 attains (L) for its nonroot entrance. For the root with k=1 we separately bound the unaugmented value below even if the source is not the terminal.

## 3. Uniform perturbation estimate for arbitrary clique bridge-degree profile

Let Z=1/max(D,q-1) and beta=Z/(1-2Z). For source a and target v!=a in the clique, let I_0 be the unit source/target flow with unit resistances, I the true flow with resistances in [1-2Z,1]. Euclidean norm ||I_0||^2=2/q (each unordered edge counted once). Since I-I_0 is divergence-free, I_0 is orthogonal to it, and I is orthogonal in the R inner product. With R_0=1-Z,

    (1-2Z)||I-I_0||^2 <= <I-I_0,R(I-I_0)>
       = -<I-I_0,(R-R_0)I_0>
       <= Z ||I-I_0|| ||I_0||.

Thus ||I-I_0||<=beta sqrt(2/q), including the zero difference case. For the q-1 internal target ports, their sum is 1. The unit-resistance p_0 has entry 2/q on the direct edge from a and 1/q elsewhere. Its squared distance to the uniform vector is (q-2)/[q^2(q-1)]. By Thomson comparison and triangle inequality,

    gamma_v(e_a) <= ||p||^2 - 1/d_v
       <= 1/(q-1) - 1/d_v
          + (sqrt((q-2)/(q^2(q-1)))+beta sqrt(2/q))^2.

Sum over q-1 targets and add the augmented entrance term 1-1/d_a. Cauchy gives sum_i 1/d_i >= q^2/[q(q-1)+k]. Consequently for every entrance/profile,

    E(B,a) <= U(D,q,k)
      := 2-q^2/[q(q-1)+k] + (q-2)/q^2
         + 2 beta sqrt(2(q-1)(q-2)/q^3)
         + 2 beta^2 (q-1)/q.                                (U)

For root blocks we may subtract 1-1/d_a from U. The last two terms in U are at most 3 beta/sqrt(q)+2 beta^2. The rational part in U is increasing in k with increment at most z^2 per added bridge on the entire feasible domain: for k>=k_0>=q*max(0,D-q+1) its difference is

    (k-k_0) q^2/[(q(q-1)+k)(q(q-1)+k_0)] <= (k-k_0) z^2.

Since lambda>z^2, once U<=rho*q+lambda(k-2) at one feasible k_0, it remains so for every larger k, strictly for k>k_0. This permits an exact finite verification without assumptions about an upper bound on k.

## 4. Analytic cases

The constants satisfy D/(D+1)<=A<1 for all D>=3: r=s+1/[D(D+1)], hence t=(D+1)s+1/(D+1), t(t+1)>(D+1)^2 s^2, and the second term of A is less than (D-1)/(D+1)^2. The identities in Section 2 then imply

    3/4 <= A <= D*rho < 1,       z < lambda <= 1/3+1/20 < 2/5.

For any D>=3 and q>=5D, beta<=1/(q-3)<=1/12, so U<2+1/8+1/4+1/72<3 (we even dropped the negative reciprocal and sqrt(q) denominator). Meanwhile rho*q+lambda(k-2)>=15/4-2/5>3 for k>=1. This covers all large q, roots included.

Now let D>=100, z<=1/100. We first record A>=1-4z^2, hence rho>=z(1-4z^2). Put Q=D+1 and h=1/(Q^2 s), g=1/(Q s). The second term of A is (D-1)/Q^2 times 1/[(1+h)(1+h+g)]. The elementary inequality 1/[(1+a)(1+b)]>=1-a-b for a,b>=0 gives

    A >= 1-2/Q^2 - [(D-1)/Q^2]*(2h+g)
      >= 1-2z^2-z*(21/20)z >= 1-4z^2,

since 2h+g<=(2z^2+z)/(1-2z)<=(21/20)z. Also A+rho>1. A_{q-1}<1 for q>=D+2, so every nonroot k=1 block satisfies (L); q=D+1 is equality by definition.

For q>=D+1, beta=1/(q-3)<=(50/49)z, sqrt(q)>=10. The negative reciprocal cancels the leading unweighted port-variance term using

    2-q^2/[q(q-1)+k] <= 1-1/(q-1)+k/(q-1)^2,
    (q-2)/q^2 <= 1/(q-1).

At k=2 we obtain U<=1+2z^2+(15/49)z+2(50/49)^2 z^2<1+(2/5)z. The dual at k=2 is at least A+lambda>=1-4z^2+z>1+(2/5)z. By the slope argument every k>=2 follows. For root k=1, U<=1+(2/5)z by monotonicity of U; subtracting 1-1/d_a>=1-z yields actual value <=(7/5)z<A. This proves root (L) for all q>=D+1 including the ordinary-root cap.

For 3<=q<=D, begin at k_0=q(D-q+1). Then U<=2-qz+1/8+3beta/sqrt(q)+2beta^2<2.16-qz, since beta=1/(D-2)<=1/98. The dual at k_0 is at least

    z*[q(D-q+2)-2-4z^2*q].

If q<=D/2, q(D-q+2)>=3(D-1) (subtract and factor (q-3)(D-q-1)), giving dual >=3-5z-4z^2>2.16. If q>=D/2, q(D-q+2)>=2D (difference (D-q)(q-2)), giving dual >=2-2z-4z^2>1.66, whereas U<1.66. The slope argument covers every k>=k_0. This completes the infinite ranges.

## 5. Exact remaining finite certificate (D=3,...,99; 3<=q<5D)

Companion script [nb_clique_tree36.py](../sims/nb_clique_tree36.py), blob 286c3a74d39bead3bb35d7a8f668fe4154f8696a, Python standard-library Fraction only, independently executable. For each D it checks A+rho>1, so k=1 nonroot cap comparisons follow analytically (also checked exactly for every q). For k=1 root, test U-(1-1/(q-1))<dual by exact square-root comparison; if insufficient, solve the two distinct source types in the cap exactly without augmentation.

For each (D,q), start k=max(2,q max(0,D-q+1)). Test U<dual by subtracting the rational part of U and checking that the remaining positive rational squared exceeds 8 beta^2 (q-1)(q-2)/q^3. If it passes, slope proves all larger k. If not, enumerate all nondecreasing b_i>=max(0,D-q+1) of sum k (the recursive partition generator is exhaustive: each initial b_i is between the previous value and the floor of remaining sum/remaining length). Since clique permutations preserve the weighted networks, this covers every profile. For every distinct source degree class, use the augmented local formula if b_a>0, otherwise the unaugmented root formula; if a with b_a>0 is a root, its actual value is smaller than the augmented bound. Every target v!=a is included.

Each exact local flow is obtained by grounding target v and solving the reduced conductance Laplacian: source a is a separate class with RHS 1, intermediate vertices of each equal degree are one class with multiplicity m and RHS 0. Unique potentials are constant on these classes by symmetry; for each other class j the Laplace row includes m_j c_ij (f_i-f_j), and target conductance c_iv f_i. The network is connected with strictly positive conductances, so the full grounded Laplacian is positive definite and the quotient linear system is nonsingular. Exact Gauss-Jordan with nonzero pivots computes both base and modified port vectors, then computes their multiplicity-weighted dot product minus 1/d_v. The script checks port nonnegativity, exact sum 1, nonnegative gamma, and strict (L) for every exceptional profile and source. No rounding, tolerance or probabilistic sampling is used. Because U grows slower than the dual, the loop terminates; observed exact run:

    PASS analytic comparisons 24486 finite exceptional pairs 42
         degree profiles 138 root choices 319 root leaf cases 4
    minimum strict finite slack:
      17525003410418744871337 / 280353499141317191618424
      at D=15,q=16,k=2,b=(0,...,0,1,1), entrance index 14.

The finite checks establish all remaining (L) inequalities. They also show that all nonroot component types other than the two saturation types have strict slack. The small finite calculation and analytic range proof together are the proof, not empirical extrapolation.

## 6. Sharpness

Take trees of increasing height H with root degree D, each other internal vertex degree D (D-1 children), and L leaves; let I be the number of internal vertices. Then L=(D-2)I+2. Replace each leaf by a fresh K_(D+1), attach its parent bridge at one terminal. All original hub degrees remain D and every cap has minimum degree D. There are n=I+(D+1)L vertices. For a cap, stationary pi outside the cap tends to 1 uniformly as H->infty for fixed D; local port vectors for every target in that cap then converge to the Dirac outside-source values used above, since port currents are linear in source and all Dirac port entries lie in [0,1]. Its contribution converges uniformly to A_D. For a hub in the lower half of tree levels, the parent-side stationary mass tends uniformly to 1 (the total degree of its descendant tree is O_D((D-1)^(H/2+1)), whereas total degree grows as (D-1)^H). Other-side port masses and its own pi tend to zero. At a hub all ports are bridges and both port vectors equal the component masses, giving local contribution tending uniformly to 1-1/D. The fraction of hubs in the upper half of levels tends to zero, and their nonnegative local contributions are at most 1. Therefore

    Delta/n -> [(1-1/D)+(D-2)A_D]/[1+(D-2)(D+1)] = rho.

Together with the finite upper, this proves exact asymptotic optimality and the supremum. Expansion follows by rational expansion of A_D and rho: A_D=1-3/D^2+5/D^3+O(D^-4), D*rho=1-3/D^2+8/D^3+O(D^-4). Credit A2 for the lower family and exact limiting coefficient; the new part is the all-profile upper via Dirac rooting, bridge-tree LP dual and complete finite certificate.

## Reproduction and limitations

Run python sims/nb_clique_tree36.py from the problem directory; no third-party packages. [Lean scalar core](../sims/NBCliqueTree36.lean), blob ef388022ec505d57af205ee22818e985f6874a39, 9 declarations, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It verifies coefficient identities, cap-centered dot product, monotonic increments, reciprocal inequality, polynomial minima, and tree charging; the graph/electrical/perturbation argument and bounded rational checker are analytic/computational outside Lean. [Exact run output](clique-tree-agent36-output.txt). Independent review requested. Extending (L) from complete components to arbitrary bridgeless components would settle the full fixed-D supremum, but is not claimed here.
