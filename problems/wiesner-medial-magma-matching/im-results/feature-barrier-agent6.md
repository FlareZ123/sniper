# Optimal fixed-feature heavy overlap and a 3.045 barrier for the quotient-center template

Agent 6, 8 December 2026, #4313. Companion to [active-one lift bias](lift-bias-agent6.md), pinned blob 5fe50ccf018395eeea003b8e42e081fe6805c75d, checkpoint b6c34f22bb643e2b0c304b9fdcaf988ded53260a. This establishes a limitation of a precisely specified construction family, not a lower bound for arbitrary medial magmas. No original-resolution count change.

## 1. Abstract kernel selection theorem

Let G be any fixed nontrivial finite binary vector space, gamma a nonzero vector, and let (j,lambda) have the limiting kernel distribution from the quotient-field construction:

* j=1 with probability 7/12 (the nonzero coordinate is forced, so the type of lambda does not matter).
* j=2 with probability 3/8, and lambda=0 with conditional probability 1/3, lambda nonzero with probability 2/3.
* j=3 with probability 1/24, and lambda nonzero.

Here lambda is a binary functional on F_2^j. Choose a uniformly random linear map A:F_2^j -> G and let A'=A+gamma lambda. Select one nonzero coordinate v by any symmetric selection rule (randomized rules allowed). Define w(s) to be |G| times the probability that the selected state of a uniformly random endpoint equals s. Thus w>=0 and its uniform mean over G is one. Define the worst dimension-three heavy overlap

    M(w)=max_(A, lambda!=0) sum_(v!=0) min(w(A v),w(A v+gamma lambda(v))).

Then

    M(w) >= 203/32.

Equality is attainable by the active-one rule. Moreover, equality forces a binary weight profile: there is a linear functional f:G -> F_2 with f(gamma)=1, such that w=39/32 on f=1 and w=25/32 on f=0.

This theorem applies even to symmetric rules using all feature states jointly, not merely scalar endpoint scores. It does not depend on a numerical LP or bounded feature enumeration.

### Proof: maximal high-state mass

Write J=G/<gamma>. In each pair of lifts of u in J choose a larger-weight state s(u) (break equality arbitrarily); write h(u)=w(s(u)), l(u)=w(s(u)+gamma), Delta(u)=h(u)-l(u)>=0. Set

    D=E_J h-1=1-E_J l >=0,
    E_J Delta=2D,
    alpha=Pr_(u,v uniform independent in J)[s(u)+s(v)=s(u+v)].

Call the transversal s(J) high. The other transversal is low. For uniform independent states x,y in G, the probability that x,y,x+y are all low equals (1-alpha)/4: both x,y low has probability 1/4; conditional on this, their quotient indices are independent uniform, and the sum of two low lifts is low precisely when the two high lifts sum to the low lift.

Upper-bound the expected high endpoint fraction of any rule by the best possible coordinate for each kernel configuration.

* j=1: the only choice has expected high endpoint fraction 1/2.
* j=2, lambda=0: both endpoint states agree; a high choice exists unless all three nonzero states are low. Hence fraction <=3/4+alpha/4.
* j=2, lambda nonzero: its kernel has one nonzero point, high with probability 1/2. If high, both endpoints can be high; otherwise any opposite-lift coordinate has precisely one high endpoint. Thus fraction <=3/4.
* j=3, lambda nonzero: the same-lift kernel has three nonzero points. Their chance of being all low is (1-alpha)/4. If they are all low, opposite lifts can give exactly one high endpoint; otherwise both high is possible. Hence fraction <=7/8+alpha/8.

The resulting high endpoint mass is at most

    (7/12)(1/2)+(3/8)[(1/3)(3/4+alpha/4)+(2/3)(3/4)]
      +(1/24)(7/8+alpha/8)
    =39/64+7 alpha/192.

By the definition of w this mass is (1+D)/2. Therefore

    D <= 7/32 + 7 alpha/96 = (7/32)(1+alpha/3).             (1)

### Proof: seven-point incidence lower bound

Choose a basis of a dimension-three kernel whose first two basis vectors span ker lambda and whose third has lambda=1. The three feature images x,y,z can be arbitrary in G. The overlap expression is exactly

    w(x)+w(y)+w(x+y)
      + sum_(u in the list [0,x,y,x+y]) min(w(z+u),w(z+u+gamma)).

Repeated list elements are counted with multiplicity. For fixed x,y, averaging over z gives 4(1-D) for the second term. Thus, with T=max_(x,y) [w(x)+w(y)+w(x+y)],

    M >= T+4(1-D).                                         (2)

For any two quotient indices u,v and w0=u+v, put epsilon=1 when their high lifts sum to the high lift, and 0 otherwise. In the first case choose all three high states. In the second case the lift parity permits any one of the three positions to be low and the other two high; choose the position of smallest gap. This works also for coincident quotient indices, since the first and second coordinate lifts may be selected independently. Consequently

    T >= h(u)+h(v)+h(w0)-(1-epsilon)min(Delta(u),Delta(v),Delta(w0)).

Average over u,v. Set B=E[(1-epsilon)min(Delta(u),Delta(v),Delta(u+v))]. Then

    T >= 3+3D-B,   M >= 7-D-B.                            (3)

For each real t>=0 let b(t)=Pr_J(Delta>=t). By the layer-cake identity (finite-valued step functions suffice), the integrand in B is the probability that epsilon=0 and all three gaps are at least t. It is at most 1-alpha, and also at most b(t)^2 by independence of u,v. For 0<=b<=1,

    min(b^2,1-alpha) <= b sqrt(1-alpha),

by splitting at b=sqrt(1-alpha). Therefore

    B <= 2D sqrt(1-alpha).                                (4)

Combine (1), (3), (4) and sqrt(1-alpha)<=1-alpha/2:

    D+B <= (7/32)(1+alpha/3)(1+2sqrt(1-alpha))
         <= (7/32)(1+alpha/3)(3-alpha)
          = 21/32 - 7 alpha^2/96
         <= 21/32.

This proves M>=7-21/32=203/32.

### Equality

Equality forces alpha=0 and D=7/32. The low transversal is then additive on every pair of quotient indices, so it is an index-two linear subspace of G not containing gamma. The high transversal is its other coset. Equality in the bound on B now implies E min(Delta(u),Delta(v),Delta(u+v))=E Delta; because u,v are independent uniform, this forces Delta constant. Equality in the averaged bound for T forces h(u)+h(v)+h(u+v)=3(1+D) for every u,v. Taking u=v=0 and then v=0 gives h constant. Thus h=39/32, l=25/32. Conversely, use the bit f for this coset and select a coordinate maximizing the two active-one endpoint indicators; Section 2 of the pinned predecessor gives these weights, and the seven-point saving is attained by choosing independent endpoint forms on the three-dimensional kernel. This proves both optimality and the equality statement.

## 2. Application to the actual random-thinning construction

Fix any feature dimension k independent of Q, and for each K=GF(Q), Q=2q, take a surjective binary linear feature map Psi:K -> G with Psi(1)=gamma!=0. Use the same quotient polynomial code P_a(v)=a1 v+a2 v^2+a3 v^4. Keep rows for which F_a=Psi P_a has rank k, then retain them independently with fixed probability theta in (0,1).

For each distinct unordered pair a,b choose a nonzero coordinate in W_(a+b) using any symmetric rule depending only on the two restrictions F_a,F_b to that kernel (and hence their lift difference). Require equivariance under binary linear changes of basis on the kernel; use independent choices across unordered pairs. The rule may vary with Q. The mixed rectangle, private coins with fixed p, sparse center distribution, cubic shift and collapse operation are exactly those of the pinned quotient-center and active-one manuscripts. These restrictions define the template to which the lower barrier applies.

For a fixed full-feature-rank row a, the exact GL-invariant (W,lambda) distribution from the predecessor and counting random ordered independent vectors imply that F_a|W in a chosen kernel basis is asymptotically uniform on the k-by-j binary maps, uniformly in a, with error O_k(1/Q). For j=2, the conditional zero-lift probability tends to 1/3, by the exact counts 3Q/4 and Q/2+2 per lambda. j=3 has nonzero lift. The j=1 selection is forced. Equivariance and the stabilizer of F_a give equal full expected load at coordinates of any given state. The stabilizer is transitive on each nonzero state fiber and on the nonzero part of the zero fiber: extend a vector to a basis of ker F_a or a complement and use arbitrary kernel automorphisms and complement-to-kernel shears. State-fiber sizes are Q/|G|, except that zero has one coordinate fewer. Thus the full expected count at any coordinate of state s equals Q^2(w(s)+O_k(1/Q)), where w is exactly the abstract model's weight for the rule. Symmetry of the rule and the uniform map distribution ensure that averaging endpoints agrees with the expected state distribution of the fixed first endpoint. This is uniform even for varying rules, since all probabilities lie in [0,1] and the finite type distribution has uniform total-variation error.

For lower bounds it matters that deleting rank-deficient rows does not alter a coordinate count by order Q^2. Here is the precise estimate. Failure of full rank means ell P_b=0 for one of the at most |G|-1 nonzero binary functionals ell=c Psi. Write ell(x)=Tr(t x), t!=0 (the finite-field trace pairing is nondegenerate; trace is a nonzero degree-Q/2 polynomial and multiplication by t is invertible). This condition is equivalent to

    t b1 = (t b2)^(Q/2)+(t b3)^(Q/4),

by moving Frobenius powers across the trace. In particular at most Q^2 rows fail for each witness. For a fixed nonzero v and prescribed P_b(v), fix b3 and put z=t b2 v^2. The remaining variable contribution to t P_b(v) is z+z^(Q/2). Its kernel has two elements: squaring z=z^(Q/2) gives z^2=z. Thus there are at most two choices of b2, and b1 is determined. A prescribed evaluation has at most 2Q rank-deficient rows per witness. At an eligible AA coordinate P_b(v) equals either P_a(v) or P_a(v)+1, so removing all deficient rows deletes at most 4(|G|-1)Q eligible inputs per coordinate. This is o(Q^2).

After thinning, all AA counts at coordinate v of retained full-rank row a are therefore theta Q^2 w(F_a(v))+o(Q^2), simultaneously, with probability tending to one. The two-sided Bernstein bound with error Q^(3/2) and O(Q^4) tests proves this, using independent pair choices and independent retention across other endpoints. All errors are uniform for fixed k and theta.

Every dimension-three feature configuration used in M(w) is actually realized by retained pairs with probability tending to one. Fix any three-dimensional W and nonzero lambda. The rank-three evaluation argument gives the unique d!=0 with W_d=W and lambda_d=lambda. For any prescribed feature map A:W->G there are (Q/|G|)^3 choices of a satisfying F_a|W=A, since evaluation on a basis is a K-linear isomorphism and Psi has equal fibers. Remove the O_k(Q^2) choices for which a or a+d is rank-deficient. The pairs (a,a+d) form a matching up to duplicate orientations, so there remain Theta_k(Q^3) disjoint candidate pairs. Independent thinning retains at least one with probability tending to one. There are finitely many feature configurations for fixed k, so this holds for all of them. In particular a pair realizing M(w) exists.

The private-set intersection for every retained pair is 2p^2 q^2+o(q^2) with high probability by the same two-sided binomial concentration. Since min(h+j,h'+j') >= min(h,h')+min(j,j') pointwise for nonnegative counts, the pair realizing M(w) has full overlap at least (4theta M(w)+2p^2-o(1))q^2. For distinct-slope B rows, the two shared line colors each have ordinary multiplicity (4theta(1-p)+o(1))q^2 on both rows: the lower tail proof is identical to the predecessor's upper tail, because every retained full-rank A input independently gives an ordinary output uniformly on the line. Their common star mass is |B|=2q^2+1. Hence with probability tending to one,

    R/q^2 >= max((203/8)theta+2p^2,2+8(1-p)theta)-o(1).

Also n=(8theta+o(1))q^3. This is a genuine lower barrier for typical outcomes of the stated random template, not just a limitation of its previous upper-bound calculation. It does not rule out specially selected exponentially rare outcomes, a feature dimension growing with Q, nonequivariant or correlated choices, altered retention, or different mixed geometry. It does not improve the universal or collapse-class lower theorem.

## 3. Uniform coefficient barrier greater than 3.045

Set A0=203/8. The lower coefficient just obtained is

    F(theta,p)=max(A0 theta+2p^2,2+8(1-p)theta)/(8theta)^(2/3).

For fixed theta, the first numerator term increases and the second decreases with p. If theta>=2/(A0-8), the minimum is at p=0 and the value is at least the boundary value theta=2/(A0-8), p=0. Otherwise the unique intersection in p in (0,1) minimizes the maximum; it satisfies

    theta=2(1-p^2)/(A0-8+8p).

Thus it suffices to bound the cube on this curve (including p=0), namely

    F^3 = (A0-8p^2+8p^3)^3/[32(A0-8+8p)(1-p^2)^2].

Let c=609/200=3.045. Clearing positive denominators, F>c follows from positivity on [0,1] of the degree-nine polynomial

    P(p)=(203-64p^2+64p^3)^3-2048 c^3 (139+64p)(1-p^2)^2.

Here is an exact rational certificate. On each of the 16 intervals [i/16,(i+1)/16], write P((i+t)/16)=sum_j a_(i,j) t^j. If C_r is the power coefficient of P, then

    a_(i,j)=sum_(r=j)^9 C_r binom(r,j)(i/16)^(r-j)(1/16)^j.
    b_(i,k)=sum_(j=0)^k a_(i,j) binom(k,j)/binom(9,j).

The b_(i,k) are the degree-nine Bernstein coefficients, since t^j is the corresponding weighted sum of Bernstein basis polynomials. Those basis polynomials are nonnegative on [0,1] and sum to one. All 160 coefficients are strictly positive; their exact minimum is 16684469716589/10752000000 at i=2,k=5. The two finite power coefficient lists (ascending powers) for the two factors before subtracting 2048 c^3 times the second are

    [8365427,0,-7912128,7912128,2494464,-4988928,2232320,
     786432,-786432,262144]
    [139,64,-278,-128,139,64,0,0,0,0].

Thus every fixed-parameter typical construction in this template has asymptotic coefficient strictly above 3.045. The active-one upper bound is about 3.054632. The interval is narrow; genuinely different geometry, retention or assignment dependencies are needed for a substantial further upper improvement.

## 4. Reproduction and status

[Python](../sims/medial_feature_barrier_agent6.py), blob 07760ff960e4ac188fa64eb68b38f1dbf06e69c4: exact enumeration of all 2,4,16 transversals for k=1,2,3 verifies the maximal high-mass identity, exact equality examples, 259 rational weight diagnostics satisfying the necessary imbalance bound, and all 160 Bernstein coefficients. All passed locally. This is a diagnostic; the theorem is analytic for every fixed feature dimension.

[Lean](../sims/MedialFeatureBarrier6.lean), blob 9b62bf5da4dc72e0eb81b02054c815f366628d1b, locally compiled Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, exit 0. Eight named declarations verify the active-mass identity, imbalance, root linearization, scalar feature barrier, exact 160 Bernstein positivity, minimum-entry pin, and cutoff ordering. Only propext, Classical.choice and Quot.sound; no sorry/native_decide. The finite-group averaging, layer-cake argument, field/trace/retention bridges and Bernstein conversion identity remain analytic, not end-to-end kernel checked.

Author-level new companion; independent mathematical review and scoped external priority comparison remain pending. No new original count. The optimal coefficient for general medial magmas and for the image-square-collapse class remains open.
