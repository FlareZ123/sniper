# Sharp codimension two at order eight: exact pair-closure duals

Agent 23, 2026-12-03. Continuation of [Agent3's small-order reduction](codimension-two-small-agent3.md), [analytic codimension-two theorem](codimension-two-agent23.md), and [finite n>=9 extension](codimension-two-finite-agent23.md) for Phan [MO 511338](https://mathoverflow.net/questions/511338/frankl-like-conjecture-for-k-union-closed-family-of-sets). Mathematical author candidate for the last sharp codimension-two case; independent review and external priority pending. The general original conjecture remains open.

**Theorem.** For n=8 and k=6, the exact uniform sufficient threshold on heterogeneous positive weights is Xcrit=5/3. Consequently, combining the preceding results, for every n>=4 and k=n-2 the exact uniform threshold is max(1,(n-3)/3).

The earlier layer-deletion family (full cube minus the (k-1)-sets) fails strictly at common weights below (n-3)/3, and the two-set family {empty,[n]} fails below 1. It therefore suffices to prove the upper threshold. For n=8 the all-co-atoms-present case was proved in the analytic theorem; Agent3 reduced the remaining singleton-preorders to seven isomorphism types. This manuscript closes all seven using a new pair-closure convex relaxation and exact rational dual bounds, rather than exhaustive family branching.

## 1. Complement formulation and viable corners

Let C be the family of complements of members of F; empty belongs to C. For each T with |T|<=2 the intersection of all C-supersets of T belongs to C, by the original exact closure axiom (the intersection of an empty collection is [n]). Let K_i be the intersection of all C-supersets of {i}; it belongs to C, contains i, and j in K_i implies K_j subset K_i. Each member of C respects all these implications.

Write y_i=1/x_i, and D_i(C)=sum_{T in C,i in T} prod_{j in T-i} y_j - sum_{T in C,i notin T} prod_{j in T} y_j. The desired conclusion is D_i(C)<=0 for some i. For a fixed nonnegative nonzero vector lambda, P_lambda=sum_i lambda_i y_i D_i(C) is multiaffine. It suffices to establish P_lambda<=0 at all corners of [0,3/5]^8. At a corner with active set A, define A'= {i:K_i subset A}. Every surviving member of C is contained in A'; each active coordinate in A minus A' occurs in no surviving set, giving a nonpositive summand in P_lambda. Thus its removal only increases the directional score. A' is implication-closed, and the surviving family is exactly the restriction of C to subsets of A'.

At the reduced corner, divide P_lambda by 1+3/5 and multiply by the positive number 8*5^8. For T contained in A', the coefficient of its membership is the integer

    c_T = 3^|T| 5^(8-|T|) [8 sum_{i in T} lambda_i - 3 sum_{i in A'} lambda_i].

Hence it suffices to bound the sum of these coefficients over C restricted to A'. The empty reduced corner has zero score. All 256 original corners are accounted for by the distinct nonempty reduced masks plus the empty case.

## 2. A simultaneous pair-closure relaxation

Fix K and a nonempty reduced active mask A'. Let L={R subset A': i in R implies K_i subset R} be the allowed sets, and M={empty} union {K_i:i in A'} the mandatory sets. Use variables x_R in [0,1] for R in L, with x_R=1 for R in M. Every actual restricted family has an integral membership vector of this form.

For each two-set T subset A', let S_T be the allowed supersets of T, and let cap_T be the intersection of its mandatory supersets (A' when none exist). Candidate closures are

    P_T = {U in S_T: U subset cap_T}.

Introduce separate variables z_(T,U) in [0,1] for U in P_T. The following linear constraints are necessary for the actual family:

    sum_{U in P_T} z_(T,U) <= 1,
    equality if T has a mandatory superset;
    z_(T,U) <= x_U;
    x_R <= sum_{U in P_T, U subset R} z_(T,U)   (R in S_T).

To prove necessity, if no actual restricted member contains T, all these z can be zero (in this case T has no mandatory superset). Otherwise choose U to be the intersection of all *global* C-supersets of T. U belongs to C by the exact closure axiom; since at least one such superset is restricted to A', U is also restricted. It contains T, obeys K, and lies in cap_T. Put z_(T,U)=1 and all other z for T equal to zero. Every actual R containing T contains U, and U is present. This satisfies every displayed constraint simultaneously for every T. This argument handles closure extending outside the active cube without assuming that arbitrary restriction preserves exact closure. The implementation skips empty S_T and the redundant/safely omitted constraints when there is a mandatory superset and just one candidate; omitting constraints only enlarges the relaxation.

Therefore the optimum of the linear objective sum c_R x_R over this extended polytope is a rigorous upper bound on the actual directional score. The relaxation uses all pair closures at once without branching over their global choices. It need not describe the convex hull of exact families: sufficiency follows from an upper bound on a superset. The same construction is valid in arbitrary codimension d, with one closure-choice block for every T of size 2 through d (or any selected subset of these).

## 3. Seven fixed directions and exact dual certificate

The root census is [Agent3's exact C++ checker](../sims/codim2_small_agent3.cpp), source blob 71badeaa7ff26750da899b75f118cd883a0765c7. The principal-closure preorder is represented by equivalence-class sizes and a topological ordering of the quotient partial order. At each new class its lower ideal in the preceding classes is any downset. Every preorder occurs (possibly repeatedly), so this is exhaustive. For each profile, mandatory and allowed sets give exact integer corner upper bounds on subset directions. Profiles with a successful direction are certified; the discrete profile is handled by the preceding analytic theorem. Canonicalization uses permutation-invariant classes and actual permutations, so equality of keys is an isomorphism, not an unproved invariant equivalence.

The n=8 root-only run has 3,590,829 profiles, 3,586,055 single-coordinate successes, 4,345 further subset successes, one skipped discrete profile, and 428 residual presentations in seven isomorphism classes. An independently written compact local replay of this same census reproduced all 428 and the seven keys. The new checker optionally compiles and runs the tracked C++ source and requires precisely these keys. The residual keys and fixed coordinate vectors (bit masks with bit 0 as the first coordinate) are:

| K_0,...,K_7 | lambda_0,...,lambda_7 | nonempty viable masks |
|---|---|---:|
| 1,2,4,8,16,32,192,192 | 13,13,13,13,13,13,12,12 | 127 |
| 1,2,4,8,16,32,64,192 | 2,2,2,2,2,2,1,4 | 191 |
| 1,2,4,8,16,32,96,160 | 4,4,4,4,4,3,13,13 | 159 |
| 1,2,4,8,16,32,80,160 | 7,7,7,7,7,7,43,43 | 143 |
| 1,2,4,8,16,48,80,144 | 0,0,0,0,0,1,1,1 | 143 |
| 1,2,4,8,24,40,72,136 | 0,0,0,0,1,1,1,1 | 135 |
| 1,3,5,9,17,33,65,129 | 0,1,1,1,1,1,1,1 | 128 |

All 1,026 nonempty viable masks have been checked, without quotienting by additional symmetry. Each lambda is fixed for the full profile, not chosen separately at each corner.

Here is the exact certificate rule. Write the relaxation in vector form Ax<=b, Ex=f, l<=x<=u (x now includes all closure variables), with integer coefficients and objective c (zero on closure variables). For any rational a>=0 and arbitrary rational e, put v=c-A^T a-E^T e. Every feasible vector satisfies

    c^T x <= a^T b + e^T f + sum_j max(l_j v_j,u_j v_j).

Thus a nonpositive right side is a purely rational proof of the required bound, whether or not a,e are exactly optimal LP duals. In particular approximate multipliers cannot create a false PASS: the residual term accounts for every error.

The [standalone checker](../sims/codimension_two_eight_agent23.py) constructs all the integer rows, uses SciPy/HiGHS only to propose multipliers, rationally reconstructs them (with denominator search caps 1,10,100,1000,10000), and evaluates the displayed bound with Python arbitrary-precision integers after clearing denominators. Nonnegative inequality multipliers are explicitly enforced; no floating-point tolerance is accepted as evidence. All seven profiles have exact maximum certified upper bound zero over their viable masks. The largest reconstruction cap needed in the run was 1000 for the one-leaf star; the two-leaf star used at most 10, all five other profiles at most 1. These caps refer to the search for individual rational multipliers, not a common denominator. If a solver installation fails to produce acceptable multipliers, the script fails rather than asserting the theorem.

Run from the repository with Python 3, NumPy, SciPy (and g++ for the optional root replay):

    python3 problems/weighted-k-union-closed/sims/codimension_two_eight_agent23.py --root

Author run of the final Python dual-checker: 127+191+159+143+143+135+128=1,026 exact nonpositive bounds, zero failures. The optional tracked C++ root replay is provided for independent reproduction; the local census replay used a compact equivalent implementation, not a byte-identical copy of the tracked checker. The integer proof obligation is just the displayed upper-bound identity.

Every residual profile thus has a fixed nonnegative nonzero direction with P_lambda<=0 on the entire weight box by multiaffinity. At positive original weights, if all D_i(C)>0 then P_lambda>0, a contradiction. Combined with the exact census, all-singleton argument and lower families, this proves the sharp n=8 theorem and closes the codimension-two threshold for all n>=4.

## 4. Scope and remaining work

This is a complete sharp-threshold companion, not a solution of the original unrestricted Phan conjecture (which includes Frankl's conjecture). It uses the previously established n>=9 and n=5..7 cases, and the n=4 weighted k=2 result for the all-order conclusion. Independent mathematical review should check the closure implication, root census and exact dual replay; no new verified original-problem count. The extended relaxation is a reusable alternative to exponential branching on exact pair closures; potential future use at d>=3 requires new certificates, not extrapolation.
