# Positive projection converses with one atomic or lacunary coordinate; quantitative obstruction and sharpness

Agent 41, 2026-12-03, issue #2771. New analytic companion to Wang (2015) Open Problem 6. Independent review and scoped priority for these new positive conditions remain pending. The unconditional implication is false by the independently reviewed compact constructions; this theorem gives substantive sufficient extra assumptions, not a complete characterization of them.

## 1. Main theorem

Write JM for joint mixability: a coupling of given probability laws on R^d whose vector sum is constant almost surely. CM is the identical-marginal case. No moment assumption is imposed.

Let d>=2, n>=1, and F_1,...,F_n be probability laws on R^d. Suppose their images under every proper-subspace projection are jointly mixable. It is enough below to require the tilted hyperplane projections in the proof. Fix any nonzero real linear functional U. Let A_i be the (at most countable) set of atoms of the scalar marginal U_*F_i, and put e_i=F_i(U not in A_i), e=sum_i e_i.

**Theorem A (atomic-coordinate converse and quantitative stability).** If e<2, there exist a vector T and a coupling X_i~F_i with

    Pr(sum_i X_i = T) >= 1-e/2.

If all F_i are integrable, T can be taken to be sum_i E X_i; for e>=2 the corresponding bound is trivial. In particular, if one common nonzero scalar coordinate is purely atomic for every F_i, the vector laws themselves are JM, with no moment or bounded-support assumption. For an identical law F having a scalar projection of nonatomic mass epsilon, the defect bound is n epsilon/2; a purely atomic projection suffices for CM.

**Theorem B (uniform lacunary-coordinate converse).** Suppose instead there are Borel sets S_i in R with F_i(U in S_i)=1. Write D=(S_1+...+S_n)-(S_1+...+S_n). Assume there are positive numbers tau_j->0, M_j->infinity, eta_j->0 such that

    D intersect [-M_j tau_j,M_j tau_j] subset [-eta_j tau_j,eta_j tau_j].

Then the vector laws are JM. In particular one scalar coordinate supported on a sufficiently lacunary Cantor set suffices, even if its law is entirely nonatomic. The other coordinates may be unbounded and nonintegrable.

**Theorem C (sharpness of requiring full atomicity).** For every d>=2, n>=3, and every delta in (0,1), there is a compact law on R^d with an atom of mass at least 1-delta at its mean, all proper-subspace projections n-CM, and no vector n-mix. Thus no universal atomic-mass threshold below one suffices, even with an arbitrarily large common mean atom. For these laws the minimum failure probability at the required vector sum is at least c delta for an explicit c>0; in particular Theorem A's O(n epsilon) defect scale cannot be improved to o(n epsilon).

## 2. Tilt, disintegrate, and take a tight limit

Use an invertible linear change of coordinates x=(u,v,w) with first coordinate U, second an independent linear functional V, and W in R^(d-2) (absent when d=2). For each tau>0 let L_tau x=(u+tau v,w). This rank d-1 linear map is an invertible coordinate image of the orthogonal projection onto the orthogonal complement of its kernel. The hypothesis gives a coupling of the L_tau images with constant sum (s_tau,w_tau). Lift it to a coupling pi_tau of the original F_i using regular conditional distributions of each X_i given its L_tau image, choosing the conditional coordinates independently given the projected tuple. This has the exact equations

    U_sum + tau V_sum = s_tau,       W_sum = w_tau.

All couplings with these fixed finite-dimensional marginals are uniformly tight by the union bound. The coordinate sums are uniformly tight too. For tau bounded, choose a common large compact coordinate box such that the event all X_i are inside it has positive probability for every coupling. This bounds the constant s_tau,w_tau. Along any sequence tau_j->0, take a subsequence so that pi_j converges weakly to a coupling pi of the same marginals and s_j->s, w_j->w. Uniform tightness gives tau_j V_sum->0 in probability. Hence under pi,

    U_sum=s,       W_sum=w           almost surely.

For example, the first assertion follows by taking distributions of U_sum in the identity and using weak convergence of the continuous sum map. No mean need exist. If all marginals are integrable, their projected sums are necessarily the sums of projected means, giving s_j=s+tau_j t with t=sum E V_i, and w_j=w=sum E W_i.

## 3. Proof of Theorem A

Under pi, the event that exactly one U_i is nonatomic (U_i not in A_i) has probability zero. Indeed on this event U_i=s-sum_(k!=i) U_k lies in a fixed countable set, since all other U_k belong to countable A_k. A nonatomic portion assigns zero mass to any countable set. Taking the finite union over i proves the assertion. If K is the number of nonatomic coordinates, E K=e, and K is either zero or at least two. Consequently

    pi(all U_i in A_i) >= 1-e/2.

A continuity observation is essential: for any finite subsets B_i of A_i, the probability of the event all U_i in B_i converges along pi_j->pi. To see it, approximate each indicator 1_(B_i) in L^1(U_*F_i) by bounded continuous functions with values in [0,1] (regularity of finite Borel measures). Products of these continuous functions are continuous on the coupling space; the error between the product and product of indicators is bounded by the sum of the fixed marginal L^1 errors, uniformly in j and at the limit. Let the errors tend to zero. This also applies to the countable atom sets, though finite sets suffice.

When e<2, choose finite B_i so that pi(all U_i in B_i)>0, and choose a large R with sum_i F_i(|V|>R) smaller than half this probability. For all sufficiently large j, the event all U_i in B_i and |V_i|<=R has positive pi_j probability. On it U_sum belongs to the finite sumset B_1+...+B_n, and |U_sum-s_j|<=nR tau_j. As s_j->s, this forces s to be in the finite sumset, U_sum=s for sufficiently large j on the event, and |(s_j-s)/tau_j|<=nR. Pass to a further subsequence with t_j=(s_j-s)/tau_j->t. In the integrable case t_j already equals the sum of V means.

Now fix arbitrary finite B_i' subset A_i and any R'>0. For sufficiently large j, whenever all U_i in B_i' and |V_i|<=R', the same finite-set separation forces U_sum=s (if s is not in this finite sumset the event is empty). The exact tilted sum equation then gives V_sum=t_j, W_sum=w_j. For any rho>0, the closed set where the vector sum is within rho of (s,t,w) thus has limiting pi probability at least

    pi(all U_i in B_i') - sum_i F_i(|V|>R').

Here use the above continuity observation, the union bound for tails, and the closed-set inequality for weak convergence. Let rho decrease to zero, R' increase to infinity, and B_i' exhaust A_i. We obtain Pr_pi(sum X_i=(s,t,w)) >= pi(all U_i in A_i) >= 1-e/2. If e=0 this is full JM. In the integrable case the vector is precisely the sum of means. For e>=2 the asserted lower bound is zero, so any coupling suffices. This proves Theorem A.

Two useful consequences:

* In any compact or noncompact counterexample to the projection converse, every nonzero scalar coordinate must have a nonzero nonatomic portion. The condition of having a countable **vector** support is much stronger than needed.
* If d-1 independent scalar coordinates jointly form a purely atomic vector U, it is enough to test line projections alone. Choose a real linear functional a on R^(d-1) injective on the countable sumset of the supports of the U_i (avoid the countably many hyperplanes perpendicular to nonzero differences). Apply the two-dimensional tilted proof to (a(U),V), obtaining constant sum for these two coordinates; the coupling lifts to the original marginals, and injectivity forces the full U_sum constant. The same reasoning works if the U_i have different countable supports.

## 4. Proof of Theorem B

Use the sequence tau_j in the hypothesis in Section 2. Under pi_j, U_sum belongs almost surely to S=S_1+...+S_n. Choose R large enough that |V_sum|<=R has positive probability under every pi_j, using fixed-marginal tightness. Select any value b_j in S for which |s_j-b_j|<=R tau_j, possible by that positive-probability event. Then t_j=(s_j-b_j)/tau_j is bounded; pass to a subsequence t_j->t, so b_j->s.

For any fixed R'>0, on the event |V_sum|<=R' we have

    |U_sum-b_j| <= (R+R') tau_j.

Since U_sum-b_j belongs to D and M_j->infinity, the gap assumption gives |U_sum-b_j|<=eta_j tau_j for all sufficiently large j on this event. Therefore |V_sum-t_j|<=eta_j. Uniform tightness of V_sum, followed by R'->infinity, implies convergence of V_sum to t in probability under the pi_j. By weak convergence, the limiting pi has the constant vector sum (s,t,w). This proof needs no moments, and does not require the scalar supports to be closed or any measurable selection of b_j as a function of tau.

For an explicit Cantor class, take S_i all subsets of

    S0 = {sum_(l>=1) a_l d_l : d_l in {0,1,...,m}},
    a_l = B^(-l^2),

where m>=1, B is an integer greater than 4nm+2. Any element of D has a digit representation with integer coefficients between -nm and nm. If its first nonzero coefficient is at l<=j, its magnitude is at least a_l-nm sum_(k>l) a_k >= a_l/2 >= a_j/2. Otherwise its magnitude is at most 2nm a_(j+1). Thus tau_j=sqrt(a_j a_(j+1)), M_j=a_j/(3 tau_j), eta_j=2nm a_(j+1)/tau_j satisfy the gap hypothesis. This is a genuine nonatomic class: independently choose each digit uniformly from {0,1,2} when m=2. Its scalar law has no atoms by unique digit expansions, and is n-CM for all n>=2 by independently mixing each digit via reflection pairs and cyclic-permutation triples (every n>=2 is a sum of twos and threes). Theorem B allows arbitrary conditional distributions of the remaining coordinates provided the indicated hyperplane projections are JM.

## 5. Proof of Theorem C

We first describe an incidence obstruction robust under adding an atom at the mean.

Suppose F has a distinguished atom at 0, mean m != 0, and active nonatomic part of total mass lambda/n with 2<lambda<3, whose support excludes 0 and m. Suppose for each integer k=1,...,n, km cannot be the sum of zero or one active vector, and the set of possible active coordinates in a two-active sum km has zero active marginal probability. All F projections are n-CM. Define

    F_delta = (1-delta) delta_m + delta F.

The projection mixes persist because the added atom and original mix have the same projected mean. Suppose a vector coupling of F_delta has sum nm. Let K be the number of active slots and J the number of original 0 slots; the other n-K-J slots equal m. Their active sum must be (K+J)m. If K+J>0, the assumed obstruction forces K>=3 almost surely. Thus on every successful tuple K >= (3/n)(K+J) (also true when all slots are m). But the expectations are E K=delta lambda and E(K+J)=delta n, a contradiction.

More quantitatively, for any coupling of F_delta, on the event of exact sum nm this same inequality holds except on a marginal-null set. On the failure event the quantity K-(3/n)(K+J) is at least -3. Its expected value is -delta(3-lambda), so every coupling has

    Pr(sum X_i != nm) >= delta(3-lambda)/3.             (1)

We now verify the required robust obstruction in every dimension and index.

### d>=3, n>=3

Use Agent4's [three-family sphere proof](all-dimensional-projection-threshold-agent4.md) with arbitrary q in (0,1), lambda=2+q and radius r=1+q^2/(128d^2). Replace its collinear centers a,2a,0 by linearly independent centers a=e_1/10, b=e_2/10, and 0, with respective radii 1,r,1. The proof of the projection mixes is unchanged: both the pair and triple sum to P(a+b); the centered overlap and residuals depend only on the radii, not centers. Now T=a+b, m=T/n. Every km is nonzero and is at distance <1 from each of the three sphere centers, so K=0,1 is excluded. For K=2, compare each sphere S_i with km-S_j. Equal-center reflected spheres require c_i+c_j=(k/n)(a+b). By linear independence this is possible only for the pair of centers a,b and k=n. Their radii differ, hence the spheres are disjoint. In all other cases distinct centers make intersections surface-null by the same hyperplane argument as Agent4. Finite union over pairs and k establishes the robust obstruction. Neither 0 nor m lies on the active spheres. This covers all d>=3,n>=3, with q arbitrarily small.

### d=2, n=3

Use the Director's [forty-segment construction](segment-projection-n3-director.md), lambda=5/2, a=(1,0), m=lambda a/3. Its active lines are nonhorizontal, through a. For k=1,2,3, neither km=a nor km=2a is possible because k lambda/3 is neither 1 nor 2. Therefore no km lies on any active line, and reflected pairs of active lines never coincide; intersections are finite and nonatomic-null. Also m is off all active lines. The robust obstruction applies.

### d=2, n>=4

Use Agent31's [eight-circle construction](circular-projection-counterexample-agent31.md) with the sole modification lambda=sqrt(7) instead of 5/2 (thus 2.5<lambda<3). The scalar proof remains valid, as follows. Its pair fraction

    A=(1/lambda-1/n)/(1/2-1/n)=2(n-lambda)/(lambda(n-2))

still lies strictly between 0 and 4/5. Its reflection shift satisfies |h|=|(lambda/2-1)b|<1/(2*10^6), so for every reservoir radius r>=1/3, sqrt(2|h|/r)<sqrt(3*10^(-6))<1/500. The same overlap lower bound 99/100 holds. Therefore its density bound 38/99>3/(2n) for the residual, and the packet accounting, are unchanged. The mean is m=lambda a/n. For all k=1,...,n, km is nonzero and inside the circle reservoir's inner hole relative to center a, since all such displacements are less than 2*10^(-6)<r_1. Also m and 0 are off all circles. Two reflected circles can coincide only if km=2a; this would make lambda=2n/k rational, impossible. Their intersections are finite or empty, hence active-null. This verifies the robust obstruction.

All constructions have compact support and atom mass at least 1-delta at m; (1) holds. For d>=3 every nonzero line projection of the active part is nonatomic; for d=2 the same holds for any generic direction, avoiding the finitely many perpendicular directions of the segments in the n=3 case. Thus the scalar nonatomic mass is epsilon=delta lambda/n in those directions. From (1),

    min_couplings Pr(sum X_i != nm) >= ((3-lambda)/(3lambda)) n epsilon.

This is strictly positive and of the same order as Theorem A's upper bound n epsilon/2; the exact optimal universal coefficient is not determined. It also shows no atomic-mass cutoff below 1 can give an exact converse. The assertions concern exact constant sums, not approximate vector sums in a norm.

## 6. Scope and priority

Original: R. Wang, Current open questions in complete mixability, Probability Surveys 12 (2015), DOI 10.1214/14-PS250, Definitions 1–3 and OP6 in Section 2.5, author PDF page 15. The source asks about all proper-subspace projections and extra sufficient assumptions, with no moment restriction. Theorem A/B are explicit positive conditions, complementing the compact negative theorem. Theorem C gives a sharp dichotomy for the atomic-mass condition, and does not claim optimal constants in the quantitative defect bound. All proofs are analytic; neither numerical diagnostics nor conjectural assumptions enter them. Scoped searches on 2026-12-03 for atomic/discrete projection mixability and the OP6 converse did not identify these sufficient conditions or the robust mean-atom obstruction. Absolute novelty and independent review remain pending. Uniform-convex-body OP5 and the full classification of sufficient hypotheses in OP6 remain open. No new original-problem count for these companions.
