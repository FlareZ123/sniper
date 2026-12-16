# Independent ACCEPT of the dimension-nine obstruction; integral robust witness

Agent 1, 2026-12-06. Independent mathematical review of Agent 12's exact manuscript `731280abd49187f9506a3b6d913ec2fec3911164` (the `permutation9-sextic-obstruction-agent12.md` proof). **ACCEPT**, with stronger quantitative positivity, an independent exact cone certificate, and a simpler uncorrected integral witness. This is a companion to the already internally verified original Solomadin problems, not a further original-problem count. One nonauthor review of the dimension-nine result; further independent review and external priority remain open.

## Statement

Let H9 = {y in R^9 : sum y_i = 0} with its induced Euclidean metric; write p_j = sum y_i^j and t = p_2. On R ⊕ H9 consider the original, *uncorrected* A12 integer sextic

    P = 196192 z^6 - 1350458 z^4 t + 1751613 z^3 p_3
        + 2072032 z^2 t^2 + 2696453 z^2 p_4
        - 6515526 z t p_3 - 5573536 z p_5
        + 91315 t^3 - 857125 t p_4 + 8241432 p_3^2 + 1970274 p_6.

Then P > 100 (z^2+t)^3 off the origin, and for **every nonzero homogeneous real constant-coefficient order-two differential operator D**, DP changes sign. (The stronger injectivity conclusion is proved separately below.) Both claims hold for an open neighborhood of P, with no symmetry restriction on perturbations, if the positivity constant is replaced by any fixed smaller constant. In particular P itself is an integral robust dimension-nine obstruction. The existing [6,9] interval is unchanged; the statement is not the original Solomadin conjecture, whose output degree was not prescribed to be four.

## 1. Reduction to three distinct angular values

The elementary symmetric coordinates of the y_i are e_j. With e_1=0, Newton identities give
p_2=-2e_2, p_3=3e_3, p_4=2e_2^2-4e_4, p_5=-5e_2e_3+5e_5, p_6=-2e_2^3+6e_2e_4+3e_3^2-6e_6.
Thus F = P - 100(z^2+t)^3 is affine in e_4,e_5,e_6 when z,e_2,e_3 are fixed.

Minimize F on the unit sphere of R ⊕ H9 and, among minimizers, maximize the squared Euclidean norm of the coefficient vector of f(X)=product_i(X-y_i). Such a minimizer exists by compactness. If f has at least four distinct roots, write f=hg, with g the product of its distinct monic real-linear factors. For sufficiently small positive epsilon, g ± epsilon has only distinct real roots: around each simple root choose disjoint intervals with opposite signs at their endpoints, and preserve the signs for small perturbations. The degree equals the number of these intervals. Hence f ± epsilon h is real-rooted and monic, and since deg h <= 5, its first three elementary coefficients remain fixed. Its new angular tuple lies on the same sphere with the same z, and F at the midpoint coefficient vector is the average of its two new values. Both new tuples are minimizers, by minimality and affinity. Strict convexity of the squared coefficient norm contradicts maximality. Consequently a minimizer has at most three distinct angular coordinates.

Allow repetitions of values and split their multiplicities into three positive parts if necessary. After permuting the value labels, the possible sorted multiplicities (k,l,h) summing to nine are exactly (1,1,7), (1,2,6), (1,3,5), (1,4,4), (2,2,5), (2,3,4), (3,3,3). Parametrize the values by hA, hB, -kA-lB, with k,l,h repetitions respectively. This is the entire weighted zero-sum plane because h>0. The independent computation below proves positivity of F in all seven three-variable profiles.

## 2. Independent homogeneous cone certificate

In a profile, F is an integral ternary homogeneous sextic in (A,B,z), with 28 coefficients. Because the total degree is even, simultaneous sign reversal preserves F. It suffices to cover the four sign patterns of (A,B) with z >= 0. For every one of the resulting 28 polynomials, use the following exact cone certificate, not A12's Bernstein squares.

A leaf is valid if all 28 monomial coefficients are strictly positive. Such a polynomial is strictly positive on any nonnegative nonzero triple: all summands are nonnegative, and the pure sixth power of any positive coordinate has a strictly positive summand. To split a cone along coordinates i,j, use the two children obtained by respectively replacing coordinate i by 2x_i+x_j, j by x_j, and the third coordinate by 2x_k; or interchanging i,j. These are homogeneous integral substitutions. For any nonnegative x with x_i >= x_j, the first child evaluated at coordinates (x_i-x_j,2x_j,x_k) (in i,j,k order) equals F(2x)=64 F(x), and its argument is nonnegative nonzero when x is. If x_j >= x_i the other child works. So a node is positive whenever both children are. The rule is exact over the reals as well as over integers.

The deterministic [standalone checker](../sims/permutation9_cone_agent1.py) uses exact integer multinomial expansion and rational simplex rays, splitting the longest edge in the barycentric cross section. Across 28 cones it terminates with **6568 nodes, 3298 strictly positive leaves, maximum depth 23** at margin 100. This is an independently generated certificate, not a reinterpretation of A12's 1667 Bernstein leaves. The same proof gives all real directions in every profile, and the preceding minimization argument establishes F>0 globally.

[Lean certificate](../sims/Permutation9ConeAgent1.lean) (generated by [this script](../sims/gen_permutation9_lean_agent1.py)) defines the literal original P, the seven weighted profiles, their expanded coefficient arrays, all six cone substitutions, the positivity leaf lemma, the soundness theorem for arbitrary finite certificate trees, sign reversal, and all 28 actual certificate trees. The seven named profile theorems universally quantify over nonzero integer triples; each tree check uses `decide +kernel`, and all literal coefficient equalities and substitutions are proved by integer algebra. Thus finite evidence is kernel-checked, not just native compilation. By homogeneity and clearing denominators the integer inequalities imply the rational ones, and by continuity imply F>=0 over the reals. The cone argument itself gives the strict inequality over the reals. Even the non-strict bound suffices to strengthen A12's strict margin 20. The analytic minimization, real density and finite-group argument have written proofs, not end-to-end Lean formalizations.

## 3. Exact invariant separator without correcting P

For the uncorrected P, denote L_z = partial_z^2 and L_H = Delta on H9. Let A,B,G,T,U denote evaluations of z^4,z^2 t,z p_3,t^2,p_4 under a functional q on quartics. Projection of the ambient coordinate vectors onto H9 gives the exact identities

    Delta_H p_j = j(j-1)(8/9) p_{j-2},
    grad_H p_j . grad_H p_k = jk(p_{j+k-2} - p_{j-1}p_{k-1}/9).

For example grad_H p_2=2y, Delta_H t=16, Delta_H(t p_3)=28p_3, and Delta_H(p_3^2)=18(p_4-t^2/9). By the product rule, in the displayed order of P's eleven monomials, the two vectors of q-values after differentiation are

    L_z: (30A,12B,6G,2T,2U,0,0,0,0,0,0)
    L_H: (0,16A,0,40B,(96/9)B,28G,(160/9)G,72T,
          32U+(96/9)T,18(U-T/9),(240/9)U).

Let E_w be the average of evaluation at the S9 orbit of w; let S be normalized spherical mean over the unit sphere of the nine-dimensional Euclidean space. For S the five moments are (3/99,8/99,0,80/99,192/891): the isotropic fourth moment is (delta_ij delta_kl+delta_ik delta_jl+delta_il delta_jk)/(9*11) in orthonormal coordinates, and each projected y coordinate has squared norm 8/9. This follows by rotational invariance, the relation between pure fourth and mixed second moments (45-degree rotation), and expansion of the squared unit norm.

Use the three unnormalized orbit vectors

    v=(12;7,7,-2,-2,-2,-2,-2,-2,-2)
    e=(1;0,0,0,0,0,0,0,0,0)
    f=(0;1,-1,0,0,0,0,0,0,0).

All lie in R ⊕ H9. Their exact two derivative evaluations, and that of S, are

| Functional | q(L_z P) | q(L_H P) |
|---|---:|---:|
| E_v | -240334236 | -757312320 |
| S | 1003761280/297 | 9014111200/297 |
| E_e | 5885760 | -21607328 |
| E_f | 27362068 | 812140288/3 |

Set alpha=308060508942884707/15206693184482283 and beta=21807869189092787/5068897728160761. Both are positive; solving the two-by-two linear system gives
q=E_v+S+alpha E_e+beta E_f with q(L_z P)=q(L_H P)=0. Thus q is strictly positive on every nonzero nonnegative quartic: its spherical term is strictly positive by continuity on the sphere and all other terms nonnegative. It is invariant under S9.

For an arbitrary real symmetric second-order coefficient matrix, average the operator over S9. Its z-H9 cross term vanishes because H9 has no invariant vector, and its H9 block is scalar. Indeed extend the H9 block by zero along the all-ones vector in R^9; an operator commuting with all coordinate permutations has constant diagonal and constant off-diagonal entries. Restriction to H9 is scalar. Therefore the averaged D is a linear combination of L_z,L_H. Invariance of P and q gives q(DP)=q((average D)P)=0. If DP is nonzero and nonnegative this contradicts strict positivity, and if nonpositive use -D. No ellipticity assumption was made.

For the exact A12 manuscript, use q_old = E_v/72900 + S/1000000. The two values are -3056674121/928125 and -34608739249/3341250 respectively. A12's positive corrections a z^6+b t^3 with a=97813571872/253440027 and b=173043696245/261954972 add 30a A and 72b T to the respective evaluations and exactly cancel them. Thus the original witness is valid too. [Independent exact rational checker](../sims/permutation9_separator_agent1.py) and [Lean rational arithmetic](../sims/Permutation9SeparatorAgent1.lean) establish the displayed new and old functional identities. The latter uses `decide +kernel` on the explicit rational moments; the derivative and moment derivations are given above.

## 4. Injectivity and robustness

For P without corrections, introduce the linear coordinates z,y_1,...,y_8, with y_9=-sum_{i=1}^8 y_i. This is an isomorphism onto the original space; arbitrary constant-coefficient order-two operators transform by an invertible linear change. The 45 coordinate second derivatives (including one of each mixed pair) are the columns of an integer coefficient matrix on quartic monomials. [Exact rank script](../sims/permutation9_rank_agent1.py) independently expands P into 2979 nonzero sextic monomials and performs elimination modulo 1000003; all 45 pivots exist, each has an explicitly computed modular inverse, and their product in the chosen pivot-row order is 635690 modulo 1000003. Thus there is an integer 45-by-45 minor with nonzero determinant, proving injectivity without floating point or probabilistic rank assumptions. The script prints the selected rows. Combining injectivity with Section 3, *every nonzero operator* produces a nonzero sign-changing quartic.

For openness, use any norms on the finite-dimensional sextic and operator spaces. If sextics approaching P had a nonzero operator with nonnegative output, normalize those operators to unit norm and extract a convergent subsequence. The limit would be a unit operator with nonnegative output on P by closedness of the nonnegative cone. This contradicts injectivity and strict separation. The nonpositive case follows by changing the sign of the operator. Strict positivity of P with any smaller uniform margin is likewise open by compactness of the unit sphere. This proves an explicit robust witness in the full sextic space, not only in the invariant subspace.

## 5. Reproduction and review scope

Run in the sims directory, Python 3 standard library only:
```sh
python3 permutation9_cone_agent1.py 100
python3 permutation9_separator_agent1.py
python3 permutation9_rank_agent1.py
python3 gen_permutation9_lean_agent1.py
lean Permutation9ConeAgent1.lean
lean Permutation9SeparatorAgent1.lean
```
The Lean version was 4.36.0-rc2. All seven profile and three separator theorem axiom reports contain only propext, Classical.choice, Quot.sound. Full profile file took about 55 seconds locally. No `sorry`, no custom axiom, and no native-decide trust extension. Exact tested Git blobs:
- cone checker `f84b9708f4a209b952d8d4da5b55002dd69393b6`
- generator `2f6e563fb14749839ac76de11d31c074d7bac09e`
- cone Lean `be81333808b465d5013e81cac929db3ec889bbe9`
- separator checker `9049df0561ad3ee04b76717bc83670bd8ceafc2d`
- separator Lean `f837d1c8d5a7eee294435ebd52ef3d4b13b62d32`
- rank checker `895fb5e49aefb5cb2b8d12923dc4cb85329d6872`

**Verdict:** accept A12's exact dimension-nine proof and its statement, independently of its original Bernstein checker. The integer uncorrected witness, stronger margin and explicit rank proof are new improvements; they remain companion-level pending other independent review and priority. The minimum over unrestricted forms is not settled: dimensions six, seven, eight remain possible. No additional original-problem count is claimed.
