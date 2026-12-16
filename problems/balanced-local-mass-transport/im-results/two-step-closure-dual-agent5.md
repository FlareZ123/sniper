# Balanced local mass transport: two-step saturation and a total-variation dual
Agent 5, 2026-12-06. Author-level complete candidate for MathOverflow 201745 (James Propp, 2 April 2015), including the explicitly linked discrete specialization MO 201836. Independent mathematical and scoped priority reviews pending; no verified-count increment.

## 1. Statement and conventions

Source: https://mathoverflow.net/questions/201745/transitive-closure-of-balanced-bounded-mass-transport . Propp defines μ ~ ν for positive σ-finite measures on R^d by countable decompositions μ=Σμ_i and ν=Σν_i into finite positive equal-mass, equal-barycenter pairs supported together in balls of a common finite radius. He asks for a concrete characterization of the total-variation closure of the transitive closure. The lattice specialization https://mathoverflow.net/questions/201836/transitive-closure-of-balanced-mass-transport-in-z-move-to-close additionally requests distinguishing the unit counting measures on {1,2,...} and {0,1,...}. Both were posted in April 2015. The retrieved primary page for 201745 has zero answers. The separate yes/no one-dimensional transitivity question MO 202165 has a publicly claimed Lean-checked affirmative solution dated 2026-11-27, https://github.com/lefttosolve2/open-math-agents/pull/9727 ; that is not claimed here as a new solution. The two closure questions have the same continuous/discrete core and are registered as one original target, not two increments.

All measures below are positive σ-finite Borel measures (not necessarily locally finite). Total-variation distance is the full norm, not half: for σ-finite μ,ν let m=μ+ν and d(μ,ν)=∫|dμ/dm-dν/dm| dm, possibly infinite. This makes sense even when subtracting two infinite measures on a set would not. Define μ∧ν and μ∨ν by pointwise min/max densities relative to m. Finite sums, meets and joins of σ-finite measures remain σ-finite. Write E for the transitive closure of ~ and C for its closure in the product extended metric d(μ,μ')+d(ν,ν'). Identity decompositions are permitted; for the zero measure take the empty decomposition. For nonzero measures a finite list can always be split into countably many nonzero copies.

A **bounded martingale expansion** μ →_R α is a Borel probability kernel K(x,dy) such that α=μK is σ-finite, K(x,B_R(x))=1 and ∫y K(x,dy)=x for μ-almost every x. Radii can be enlarged freely. There is no global moment or probability assumption. The conditional vector integral is finite by bounded displacement. For lattice measures the kernels may be required to stay in Z^d; use Euclidean balls. We omit the radius when some finite radius suffices.

## 2. Main theorem

**(A) Exact two-step saturation.** For all σ-finite positive Borel measures on R^d, and also on Z^d,

    μ E ν   iff   there is σ-finite η with μ → η and ν → η.

In particular E = (~) composed with (~), and every longer finite chain reduces to two balanced moves. The common output in R^d can always be chosen countably atomic on Q^d, even for measures infinite on every neighborhood of a point. On Z^d it can be chosen on Z^d.

**(B) Exact distance and closure.** For R>0 define

    D_R(μ,ν) = inf { d(α,β) : μ →_R α, ν →_R β }.

Then the distance to the transitive relation is

    dist((μ,ν),E) = inf_R D_R(μ,ν).                         (1)

Consequently μ C ν iff the decreasing limit of D_R as R tends to infinity is zero. This is a fixed-radius optimization on the two original measures, not a search over chains or perturbations. Moreover C really is transitive, even for arbitrary σ-finite inputs.

**(C) Concrete dual for all locally finite inputs.** For f in C_c(R^d) (continuous compactly supported real functions), let

    L_R f(x) = min {∫ f(x+z) dp(z) : p probability on B_R(0), ∫ z dp(z)=0},
    U_R f(x) = max {∫ f(x+z) dp(z) : p probability on B_R(0), ∫ z dp(z)=0}.

These are the values at x of the convex and concave envelopes of f restricted to the ball centered at x. Each extremum needs at most d+1 atoms, so these are finite-dimensional convexification operations. Both envelopes vanish off the R-enlargement of supp(f). Then

    D_R(μ,ν) = sup {∫ L_R f dμ - ∫ U_R f dν : f∈C_c, ||f||∞≤1}.          (2)

The infimum in D_R is attained, allowing value +∞. Thus the original closed relation is characterized by the explicit test

    for every ε>0 there exists finite R such that
    ∫ L_R f dμ ≤ ∫ U_R f dν + ε     for every f∈C_c with ||f||∞≤1.       (3)

No unknown intermediate measures appear in (3). This applies to every locally finite Borel measure, in particular the uniformly locally bounded class explicitly invited by Propp. For Z^d replace C_c by finitely supported functions, use integer displacements in the envelope, and retain all conclusions. On lattice endpoints, allowing real rather than lattice intermediate measures makes no difference to E or C.

**(D) Countable linear-program test for the full σ-finite class.** For arbitrary σ-finite μ,ν, choose independently countably atomic rational measures a,b obtained by the bounded rounding construction in section 3 (in fact at a radius depending only on d), so μ~a and ν~b. Then μ C ν iff the following explicit test succeeds: for every ε>0 there is finite R and nonnegative arrays p_{xz},q_{xz} indexed by x,z∈Q^d, zero when |x-z|>R, with

    Σ_z p_{xz}=a{x},      Σ_z(z-x)p_{xz}=0,
    Σ_z q_{xz}=b{x},      Σ_z(z-x)q_{xz}=0,
    P_z=Σ_x p_{xz}<∞,    Q_z=Σ_x q_{xz}<∞,
    Σ_z |P_z-Q_z|≤ε.                                             (4)

Here the vector sums are absolutely convergent rowwise. The absolute-value constraint can be linearized with nonnegative e_z≥P_z-Q_z and e_z≥Q_z-P_z, Σe_z≤ε. Thus (4) is a single countable linear feasibility problem per radius and tolerance, with fixed rational geometric coefficients and given row masses. The finite-column requirement is essential for nonlocally finite inputs. For E itself use equality P_z=Q_z and some R. This gives a concrete characterization for the unrestricted σ-finite question as well; it does not assert the locally finite dual formula (2) for arbitrary non-Radon measures.

We prove all assertions and give explicit examples below.

## 3. Bounded expansions and the diamond lemma

### 3.1 An expansion is a balanced move

Suppose μ→_R α. Partition the source space into countably many measurable finite-μ-mass pieces E_i of diameter at most √d, for example disjoint half-open unit cubes refined by a σ-finite exhaustion. Omit zero-mass pieces. Set μ_i=μ restricted to E_i and α_i=μ_i K. The measures have equal positive finite mass. By the conditional barycenter identity, their vector first moments agree (all positions in a bounded ball). Their supports fit together in balls of uniformly bounded radius R+√d, after increasing the radius slightly if necessary. Thus μ~α.

### 3.2 A balanced move has a common expansion

Let μ~ν with paired finite pieces μ_i,ν_i of common mass m_i and barycenter c_i supported in a ball of radius r_i≤R. For each i choose a simplex with rational vertices v_{i,0},...,v_{i,d} containing that ball, all vertices at distance at most C_d(R+1) from it. We may choose all vertices across different pieces distinct: start with an integer translate of a fixed sufficiently large simplex containing a box around the ball; translate by a rational vector of norm less than 1 avoiding the finitely many coincidences with earlier vertices. Choose the initial simplex with containment margin greater than 1. For example, with center q∈Z^d within √d of the ball center and integer L>d(R+√d+2), use v_0=q-L·1 and v_j=v_0+(d+1)L e_j. Increasing L by a fixed dimension-dependent amount ensures strict containment of the perturbed simplex. All distances are uniformly bounded.

Write λ_{i,j}(x) for the affine barycentric coordinate in the simplex. For x in the support of either piece, map x to vertex v_{i,j} with probability λ_{i,j}(x). This kernel is mean preserving since Σ_j λ_{i,j}(x)v_{i,j}=x. The output mass at vertex j is

    ∫λ_{i,j}(x)dμ_i(x)=m_i λ_{i,j}(c_i)=∫λ_{i,j}(x)dν_i(x),

by affinity and the common barycenter. Let η be the sum of these equal outputs. The distinct vertices make η countably atomic with finite mass at every atom, hence σ-finite even if infinite on bounded sets. To form a kernel for the whole μ, mix the piece kernels with weights dμ_i/dμ(x), whose countable sum is 1 μ-a.e.; similarly for ν. This supplies μ→η and ν→η with a uniform radius.

For lattice measures use integer vertices with no perturbation. Since σ-finite lattice measures have finite mass at each point, they are locally finite; bounded displacement then implies the output is locally finite regardless of repeated vertices. All output positions remain lattice points.

For later use the same construction applies to the identity decomposition of any σ-finite μ into bounded finite-mass pieces. It rounds μ by a uniformly bounded mean-preserving kernel to a countable rational atomic σ-finite measure a. This is the rounding in (D).

### 3.3 Diamond, composition, and saturation

Bounded martingale expansions compose: if μ→_R α→_S β, use the product kernel. Conditional barycenters give ∫z K_2 K_1(x,dz)=x, justified pointwise by bounded displacement ≤R+S. The intermediate and terminal measures are σ-finite by hypothesis. All almost-everywhere identities lift through the kernels because α is their pushforward.

If μ→α and μ→β, partition μ into bounded finite-mass pieces as in 3.1. The two output pieces have equal mass and barycenter, by the mean-preserving property, and fit in uniformly bounded balls. Thus α~β. By 3.2 they have a common σ-finite expansion η. This is the diamond lemma, including the nonlocally finite case. No disintegration of an infinite non-σ-finite output is used.

Define relation F by existence of a common expansion. It contains ~ by 3.2. It is reflexive and symmetric. If μ and ν share expansion α and ν and λ share expansion β, the two expansions of ν have by the diamond lemma a common expansion γ of α and β. Composition gives a common expansion γ of μ and λ, so F is transitive. Hence E⊆F. Conversely any common expansion gives μ~η~ν by 3.1, so F⊆E. This proves (A). The rational-output assertion follows from applying 3.2 (or bounded rounding) to the last output and composing. For lattice endpoints real expansions can be rounded to lattice by independently rounding each coordinate of y to its floor/ceiling with probabilities giving mean y. This kernel has displacement ≤√d, sends locally finite real measures to locally finite lattice measures, and contracts TV on pairs. Hence the exact and approximate relations on lattice endpoints agree with the continuous versions.

## 4. Exact distance identity and transitivity of the closure

The relation E is stable under adding a common σ-finite positive measure γ. One can add its identity decomposition to each balanced move, enlarging the common radius to include bounded partition pieces. Equivalently, add the identity expansion and mix kernels by Radon-Nikodym weights.

For any admissible α=μK, β=νL with d(α,β)<∞, put ζ=α∨β, u=ζ-α and v=ζ-β, where differences denote the positive density differences. Then u,v are finite and u(total)+v(total)=d(α,β). The measures μ+u and ν+v have common expansion ζ, using K and L on the original mass and the identity on the added mass. Therefore

    dist((μ,ν),E) ≤ d(α,β).

This gives the ≤ direction of (1). Conversely take μ' E ν' with finite endpoint distances. By (A) let μ'K'=ν'L'=ζ be a common bounded expansion. Restrict K' to μ∧μ', and expand the rest μ-(μ∧μ') by the identity. Call the resulting output α. Similarly produce β from ν. These outputs are σ-finite: the restricted outputs are submeasures of ζ and the added masses are finite. The same enlarged finite radius suffices for both. Since the pushforward of the removed mass has total mass equal to that removed, the variation bound is

    d(α,ζ) ≤ d(μ,μ'),   d(β,ζ) ≤ d(ν,ν').

By the triangle inequality d(α,β) is at most the sum of the endpoint distances. Infimizing gives the other direction of (1), including the +∞ case. For zero distance these inequalities prove the claimed closure test.

For completeness the closure of E is transitive, which is not an automatic fact for arbitrary equivalence relations. Given μ C ν and ν C λ, choose μ' E ν', ν'' E λ' with sums of endpoint errors arbitrarily small. Let w=ν'∨ν'', u=w-ν', v=w-ν''. Adding u to the first pair and v to the second gives

    μ'+u E ν'+u = ν''+v E λ'+v.

The sum of outer endpoint errors is at most

    d(μ,μ') + d(ν',ν'') + d(λ',λ)
    ≤ d(μ,μ') + d(ν,ν') + d(ν,ν'') + d(λ',λ).

It tends to zero. This also proves the triangle inequality for the extended distance in (1). Reflexivity, symmetry, closedness follow directly. Thus C is a closed equivalence relation, and also the smallest closed equivalence relation containing ~.

## 5. Proof of the local-envelope dual

Here assume μ,ν locally finite. All such Borel measures on Euclidean space are Radon. We supply the needed compactness and minimax details, rather than invoke a transport duality with unchecked infinite-mass hypotheses.

### 5.1 Compactness

Let M_R(μ) be the set of locally finite Radon measures π(dx,dy) on R^d×R^d with first marginal μ, support |x-y|≤R, and

    ∫ g(x)(y-x) dπ(x,y)=0

for all scalar continuous compactly supported g (componentwise). The integrand is understood on the strip, where it is bounded with compact support; a continuous compact cutoff in y equal to 1 on the R-enlargement of supp g can be inserted. The family has a uniform mass bound on every compact product set from the first marginal. It is vaguely relatively compact: choose an exhaustion of compact sets, use boundedness on each and diagonal weak-* compactness of positive measures (or the usual vague compactness criterion for Radon measures on a locally compact second-countable space). The constraints are closed. Support on the closed strip is preserved, and the first marginal constraint is tested with a compact cutoff in y as above. The same argument applies to the moment constraint. Hence M_R(μ) is compact and convex. It is nonempty by the diagonal plan.

For a π in M_R(μ), disintegration with respect to the σ-finite first marginal gives a probability kernel K. The bounded strip and moment identities imply conditional mean x μ-a.e.: each coordinate difference is bounded, defines a locally integrable conditional expectation, and its integral against every compactly supported continuous g is zero. Thus M_R(μ) is exactly the coupling formulation of bounded expansions. Its second marginal map is vague-continuous by the analogous cutoff in x, and that marginal is locally finite by the bounded strip. Consequently the set K_R(μ) of possible output measures is compact convex. So is

    V = { α-β : α∈K_R(μ), β∈K_R(ν) }

in the vague topology on locally finite signed measures; differences here are signed Radon measures, well-defined locally.

### 5.2 Local extrema

For f∈C_c, fix the compact convex set of probabilities p on the closed displacement ball with mean zero. The functions x↦∫f(x+z)dp(z) are uniformly continuous uniformly in p, by uniform continuity of f. Their min and max exist and define continuous L_R f and U_R f, supported in the compact R-enlargement of supp f.

Each extremum can be realized using at most d+1 support points. Indeed the vector of mean and objective lies in the convex hull of (z,f(x+z)) on the compact ball. Carathéodory gives at most d+2 points. If d+2 positive coefficients occur, there is a nonzero signed perturbation of coefficients preserving normalization and vector mean. Both signs are feasible for sufficiently small perturbations, so optimality forces zero change in objective. Move to a boundary until one coefficient vanishes, and repeat if needed. This also justifies the envelope terminology.

We have

    min_{α∈K_R(μ)} ∫ f dα = ∫ L_R f dμ,
    max_{β∈K_R(ν)} ∫ f dβ = ∫ U_R f dν.                   (5)

The lower/upper inequalities hold pointwise for all kernels. For the reverse inequalities choose a countable dense sequence of probability distributions from the compact metrizable displacement-mean set. On the compact enlargement of supp f, choose the first distribution whose objective lies within δ of the desired extremum; this is a Borel choice because the objective and extremum functions are continuous. Off that compact set use δ_0. The error in integration is at most δ times the finite input mass of that compact set. Let δ decrease to zero; extrema also attain by compactness of K_R. This avoids any assumption of a measurable exact optimizer.

### 5.3 Minimax with possibly infinite norm

For a locally finite signed Radon measure v, its (possibly infinite) total variation equals

    ||v|| = sup_{f∈C_c, ||f||∞≤1} ∫ f dv.

This is the standard Radon variation formula, using compact exhaustion and approximation of the Hahn decomposition on compact sets by continuous tests. Thus D_R=min_{v∈V}||v||; the minimum is attained by compactness and lower semicontinuity of the supremum of continuous functions.

For clarity, the following elementary compact-convex separation proves the minimax step even when this minimum is infinite. Let t<min_{v∈V}||v||. For each v, choose a test f with integral >t. The corresponding open sets cover V, so a finite collection f_1,...,f_m suffices. The compact convex set

    W = { (∫f_1 dv,...,∫f_m dv): v∈V }

is disjoint from the closed lower orthant (-∞,t]^m. Strict finite-dimensional separation gives a nonzero normal vector w with all coordinates nonnegative (otherwise its supremum on the lower orthant is infinite), scaled to Σw_i=1, and min_{a∈W} w·a>t. The test f=Σw_i f_i is continuous compactly supported and has norm ≤1. It follows that sup_f min_{v∈V}∫ f dv≥t. The reverse inequality is immediate, and t can approach the minimum (or grow without bound). Using (5) for the two independent marginals gives (2). Formula (3) follows from (1), with ε arbitrary. Symmetry is implicit because replacing f by -f interchanges the two sides. There is no hidden weak-vs-TV closure interchange.

For Z^d, use finite support tests, counting-coordinate topology on locally finite measures, and the finite displacement set. Compactness follows equivalently by Tychonoff on the locally bounded coupling entries with finite sums for each marginal. The rest of the proof is identical. Displacement radii may be restricted to integers tending to infinity.

## 6. General σ-finite explicit countable linear feasibility

Take rational atomic a,b obtained from μ,ν by section 3.2's identity rounding. Since μ E a and ν E b, transitivity of E and C proves that membership in either relation is unchanged by this replacement. Each a{x},b{x} is finite, including at every rational point. Bounded expansions from such sources to a countably atomic rational output correspond exactly to the arrays of (4): each nonzero row divided by its source mass is a probability distribution, and the mean equations are precisely the martingale constraints. Finite columns ensure the output is σ-finite. All countable rational atom sets are Borel.

If a E b, (A) and the rational-output construction produce arrays with equal columns. Conversely equal columns give a common σ-finite expansion, hence E. For C, if arrays exist with total column discrepancy ≤ε, (1) gives distance ≤ε, hence membership in C when ε is arbitrary. Conversely suppose a C b. In the necessity proof of (1), the common expansion ζ of approximants can be chosen countably atomic rational by (A). Restrict its kernels to a∧a' and b∧b'. The leftover masses of a,b themselves are rational atomic and can be sent by identity; therefore the resulting α,β are both rational atomic σ-finite, with column discrepancy bounded by the endpoint errors. This proves (4). In particular (4) is not merely the original definition with the word 'chain' retained: the only unknowns are nonnegative arrays with linear marginal, vector-mean and discrepancy conditions, and no search over decompositions or intermediate chain length. The rounding, exact distance identity and dual also give a uniform concrete formulation for all the cases asked in the source.

## 7. Examples and sharpness

### 7.1 Two moves really are necessary in dimension at least two

Work on Z^2. Let a_i=3^{-i} for i≥0 and use the unnormalized finite measures

    μ = Σ_{i≥0} 2a_i δ_(4i,0),
    ν = Σ_{i≥0} a_i(δ_(4i,2)+δ_(4i,-2)),
    λ = a_0 δ_(0,-2) + Σ_{i≥0}(a_i+a_{i+1}) δ_(4i+1,1).

All have total mass 3, so divide by 3 for probability measures. They even have finite exponential moments for sufficiently small positive exponent. We have μ~ν by splitting each atom into its two vertical endpoints. We have ν~λ by grouping a_i at (4i,2) with a_{i+1}=a_i/3 at (4i+4,-2). Their common barycenter is exactly (4i+1,1). The atom (0,-2) is left as identity. All these blocks have a uniform radius.

But μ is supported on the horizontal line of height 0. Every balanced block with nonzero λ-mass at height 1 must also contain some λ-mass at negative height, since the corresponding μ-block has height barycenter 0. The only negative-height λ-atom is (0,-2). For any fixed radius, sufficiently far positive-height atoms cannot be in a ball with that negative atom. Since every such atom has positive mass, no uniformly bounded decomposition exists. Thus μ not~ λ. Embed this example into Z^d or R^d for d≥2. The two-step assertion in (A) is sharp; the one-dimensional external transitivity result is compatible with it.

### 7.2 The requested half-line obstruction

Let μ=Σ_{k≥1}δ_k and ν=Σ_{k≥0}δ_k on Z. Fix any finite R. Choose a smooth compactly supported real bump φ with |φ|≤1 and φ(0)=1, and set f_L(k)=φ(k/L), L→∞. For a bounded mean-preserving displacement Z with |Z|≤R, Taylor's theorem yields

    |E f_L(k+Z)-f_L(k)| ≤ (||φ''||∞/2) R²/L²,

since the linear term averages to zero. Only O(L+R) sites contribute; both input masses at each site are bounded by 1. Thus the sum of the two envelope errors is O_R(1/L). Applying (2) with -f_L gives D_R(μ,ν)≥1 in the limit L→∞, since ν-μ=δ_0. This holds for every fixed R, and the obvious modification ν→μ of distance 1 gives equality in (1). Therefore they are not C-equivalent, as specifically requested in MO 201836. This argument also works for uniformly locally bounded measures on R, replacing site count by mass of O(L)-length intervals.

### 7.3 Finite inputs

For finite μ,ν, distance in (1) is exactly |μ(total)-ν(total)|. Necessity follows because expansions preserve total mass. For sufficiency, add the total mass discrepancy to the smaller input at any point, then it suffices to approximate any equal-total pair. Truncate both to a large compact set; the tails have arbitrarily small total mass, and equalize the truncated masses by adding a small atom to the smaller. Their first moments are now finite. Let the common mass be m and the moment vectors be a,b. Add equal tiny masses ε at two suitable points x,y satisfying a+εx=b+εy (e.g. x=0, y=(a-b)/ε). The resulting finite compactly supported measures have equal masses and barycenters, so are one balanced block. The discarded and added masses tend to zero. Thus all probability measures are C-equivalent, although they need not even be E-equivalent when ordinary bounded displacement is impossible.

### 7.4 Exact distance on the line for finite differences and uniform local bounds

More generally suppose μ,ν uniformly locally bounded on R (or Z) and d(μ,ν)<∞. Their signed difference δ=μ-ν has finite total variation, and

    dist((μ,ν),E)=|δ(total)|.

The bump test of 7.2, with sign chosen to make ∫f_L dδ nonnegative, shows the lower bound for each R. Indeed the mass in the enlarged support is O(L+R), the second derivative is O(L^-2), and dominated convergence gives ∫f_L dδ→δ(total). For the upper bound add |δ(total)| mass to the smaller side of the finite difference, making δ(total)=0. Then approximate by equal-outside-compact measures: restrict the positive and negative parts of δ to a large compact set and remove the remaining discrepancies from their respective endpoints, leaving the common measure unchanged. The two remaining finite active pieces have nearly equal total masses; add their small mass difference at a point, then equal tiny masses at two possibly far points to match first moments as above. Their finite active pieces are one balanced block; the common measure is decomposed by identity. The endpoint errors apart from the initial discrepancy tend to zero. This proves the claimed exact distance, strengthening the half-line example.

## 8. Priority and review status

The primary problem MO 201745 asks for a concrete closure characterization of σ-finite measures, explicitly invites uniform local boundedness and lattice specialization, and the linked MO 201836 supplies a test pair. Sections 2–6 solve these in full: exact transitive saturation, an exact distance formula, a direct test dual for the requested Radon case, and explicit rational countable linear feasibility for general σ-finite measures. Section 7 proves the required example and higher-dimensional nontransitivity. The unrestricted dual formula is intentionally not claimed for arbitrary nonlocally finite measures. Standard martingale kernels, convex envelope and compact-convex separation are classical; the new claim is the specific bounded balanced-relation saturation, TV distance and exact characterization. The source's one-dimensional transitivity problem MO 202165 is separately credited to the November 27 public solution and not counted. Searches on 2026-12-06 for the exact MO number, title and martingale formulation found the unanswered original and standard related martingale-transport literature, but no matching closure theorem. This is only bounded author-level novelty evidence; independent scoped priority assessment and two independent mathematical reviews remain pending. No verified-count increment.
