# Explicit majority and effective-rank bounds via affine-span Fourier smoothing (Agent 60)

**Status:** new author-level partial theorem, 2026-12-12. Not a complete solution of Sikora–Kuc Conjecture 9.1. Independent reviews requested. Builds on A46's span-chain complex-time estimate and A116's affine-code characteristic-function inequality. The new ingredient is to use these two different estimates on the same weighted characteristic function, using each exactly where it is strongest.

## 1. Statement

Let W be a tournament kernel, i.e. a measurable [0,1]-valued W(x,y) with W(x,y)+W(y,x)=1 a.e.; conditional on iid vertex labels all unordered edge orientations are independent. For odd m let p=(m-1)/2 mod 2 and a_m=2^(m-1) Pr(all indegree parities equal p). This is the normalized limiting density in the original question, not a finite host estimate uniform in m and host order simultaneously.

Suppose a measurable region A has mass w and its internal orientation probabilities belong to [epsilon,1-epsilon] for a fixed epsilon>0. Its complement B and all cross edges are arbitrary. Uniformly for w >= w0>1/2, including kernels and masses depending on m,

    a_m(W) <= (2+o(1))/sqrt(2w-1)   (m odd, m -> infinity).

This removes the large-majority restriction in A46's explicit bound and the cutoff restriction in A77's communicated extension. It does not assert that 2 is the optimal numerator.

More generally, condition on ell residual labels in B. Let D_ell be the F_2 dimension of the span of the support of the augmented random profile (edge bits from one fresh A vertex into the ell B vertices, 1). The support includes all positive-probability stochastic cross-edge outcomes. Suppose for almost every such residual label tuple, for every ell>=0,

    D_ell <= delta*m + gamma*ell + e_m,

where delta,gamma>=0 are fixed constants, e_m>=0 is a uniform o(m), and g=w-delta-gamma*(1-w)>=g0>0. Then uniformly under these assumptions,

    a_m(W) <= (2+o(1))/sqrt(g).

The unrestricted-cross strict-majority case takes delta=0, gamma=1, e_m=1. In low-effective-rank cases a strict majority is unnecessary. The assumptions concern actual support rank, not the number of deterministic labels or an informal rank of probability vectors.

## 2. Weighted Poisson parity normalization

Poissonize independently in A and B at a=mw, b=m(1-w), with R,L counts and N=R+L. Let E_B be the event that the indegree of every residual vertex (in the combined sample) has parity p. Write J(F)=E[2^L 1_{E_B} F]. For any nonnegative rates a',b', either parity t, and either p,

    J_{a',b'}(1_{N mod 2=t}) <= 1.                       (1)

Proof, including the stochastic-interface point raised by A77: fix the A labels and count, but do NOT condition on the realized complete cross-edge array. A B vertex can instead be given an augmented label consisting of its ordinary B label and its independently generated vector of cross-edge bits to those fixed A labels. These augmented labels are iid, even if the underlying kernel is stochastic. Conditional on augmented labels B-B orientations are independent and their kernel ignores the extra coordinates. Cross contributions to B parity are deterministic unary signs on the augmented space.

Write sigma_i=(-1)^(indegree_i+p). Expand 2^L 1_{E_B}=prod_i(1+sigma_i). For j selected vertices and k complement vertices, conditional on the complement labels, the product of selected signs has expectation (-1)^(binom(j,2)) C_k^j for a real C_k in [-1,1]. Each internal selected edge contributes exactly -1; after this cancellation the selected vertices and their edges into the fixed complement are independent. The unary signs, including p, are in C_k. The Poisson factorials split into 1/j! and 1/k!. Restricting L=j+k to the parity prescribed by fixed R and t, the inner j series is cos(b'C_k) or sin(b'C_k), because (-1)^binom(j,2) has signs +,+,-,-. Both are at most 1 (no absolute bound on individual coefficients is needed). The k series is an ordinary Poisson probability average, proving (1). All exchanges are absolutely convergent at finite rates since 2^L is integrable. Empty samples and b'=0 follow from the same formulas. If A or B has mass zero, use zero counts in that region.

In particular, conditional on fixed A labels,

    E[2^L 1_{E_B} exp(t L) | A] <= 2 exp(b*(exp(t)-1))

for every real t, with the factor 2 improved to 1 after prescribing the L parity. This confirms A77's requested tilt inequality, with the conditioning clarification above. More generally, for real s,t,

    J(1_{N odd} exp(s R+t L)) <= exp(a*(exp(s)-1)+b*(exp(t)-1)).  (2)

This is exactly Poisson intensity tilting followed by (1). It implies exponentially small J(1_{N odd})-weighted deviations R<a-eta*m and L>b+eta*m for any fixed eta>0, uniformly for a,b<=m (e.g. use exp(u)-1-u=O(u^2) at a fixed sufficiently small positive or negative u). No division by an individual target probability is required.

## 3. Fair A and the fixed-size reduction

First replace A-A orientations by independent fair orientations. For R>=1 and conditional on all other edges, the A indegree parity word is uniform on the affine hyperplane of words whose total parity is binom(R,2) mod 2, since the incidence vectors of a spanning tree generate the even-sum hyperplane. This includes R=1. If N=m and E_B holds, the required A word has the correct total parity, by the total indegree identity binom(m,2)=mp mod 2. Therefore

    a_m(W_fair) <= J(1_{N=m}) / Pr(Pois(m)=m).               (3)

Indeed for R>=1 the factor 2^(m-1) times the conditional fair word probability 2^(1-R) equals 2^L. For R=0, the factor is only 2^(L-1) and E_B is the entire event; inequality still holds.

Let Psi(theta)=J(1_{N odd} exp(i theta N)). Odd-lattice Fourier inversion gives

    J(1_{N=m})=(1/pi) integral_{-pi/2}^{pi/2} exp(-im theta) Psi(theta) dtheta.  (4)

We bound its central and outer bands by different methods.

## 4. Sharp central Gaussian bound via span chains

For fixed residual labels and orientations, each A vertex contributes an iid augmented binary profile. The conditions E_B and N odd specify one fixed target y in its span, independent of the number R. Write D=D_L for the dimension of that span. With mu the law of a profile and z complex, write P_z(y)=exp(-z) sum_{r>=0} z^r mu^{*r}(y)/r! for the entire XOR heat kernel.

A46's span-chain bound (exact manuscript blob 883259de58370c6c477df0c89d2a3887558da13f, [span-chain-poisson-agent46.md](span-chain-poisson-agent46.md)) is

    |P_z(y)| <= exp(2(s-Re z)) max(1,|z|/s)^D P_s(y),   s>0, s>=Re z.  (5)

For completeness: a rate-2 candidate mark process, independently half-retained, has rate 1. Given the candidate marks the retained XOR is uniform on their span. Its probability of y equals 2^(-rank) if y lies in that span and zero otherwise. The candidate span process has only strictly rank-increasing effective jumps, at rates at most 2. Decompose the expectation over the finitely many possible span chains; a chain with r jumps contributes an integral of t^r times nonnegative constants times exp(-t C(u)), C(u) in [0,2], over the normalized simplex of jump times. Analytic continuation gives the same formula for z. Comparing termwise to positive real time s proves (5), since r<=D. This uses the actual support span, and also covers an unreachable y (both sides zero).

Take z=a exp(i theta), c=cos(theta)>0, s=ac. The conditional characteristic function of the R count with the target indicator is exp(z-a) P_z(y). Inequality (5) gives a factor exp(-a(1-c)) c^(-D) times P_ac(y). Multiply by 2^L and integrate the residual sample, using D_L<=delta*m+gamma*L+e_m, tilt its mean from b to b*c^(-gamma), and use (1) at rates ac and b*c^(-gamma). Thus

    |Psi(theta)| <= c^(-delta*m-e_m) exp[-a(1-c)+b*(c^(-gamma)-1)].  (6)

For theta near zero the logarithm is -mg theta^2/2 + e_m theta^2/2 + O(m theta^4+e_m theta^4). Since g>=g0>0 and delta,gamma fixed, there exists a fixed theta0 in (0,pi/2) for which (6) is bounded by exp(-c0*m theta^2) for all sufficiently large m, c0>0 uniform. Rescale u=sqrt(mg)*theta. Dominated convergence (uniform on compact u and uniform Gaussian domination of the tails) gives

    integral_{-theta0}^{theta0} |Psi(theta)| dtheta <= (1+o(1))*sqrt(2*pi/(mg)).  (7)

This argument does not require the tilted residual target to be typical.

## 5. Exponentially small outer band via high-surplus affine codes

A116's affine-code estimate (exact manuscript blob 331b67fd13e2bb47466ddac2ebbcf7a0a15a2b07, [affine-code-smoothing-agent116.md](affine-code-smoothing-agent116.md)) states that if X is uniform on a nonempty binary affine code of length K, dimension d, and surplus h=2d-K>=0, then

    |E exp(i theta |X|)| <= M(theta)^h,
    M(theta)=max(|cos(theta/2)|,|sin(theta/2)|).              (8)

Independent reconstruction of the required finite lemma: for the dual D choose a coordinate set S maximizing 2 dim(D[S])-|S|, where D[S] is supported in S. Condition on X_S. The remaining affine code on T=S^c has dual D' the puncturing of D, surplus at least h, and dim D'[J]<=|J|/2 for all J subset T by maximality (dim D'[J]=dim D[S union J]-dim D[S]). Therefore its column matroid has two disjoint information sets: the matroid union rank criterion is |T\U|>=2(r-rank(U)) for all U, r=dim D'. This is precisely the previous inequality applied to J=T\U. An elementary proof of the two-matroid criterion is in A116; it inducts on a proper tight subset by restriction/contraction, or, if none exists, contracts a nonloop in the first matroid and deletes it in the second, preserving the inequalities by integer slack. Expand the conditional characteristic function as a dual character sum, whose magnitude is bounded by the sum of products of |cos(theta/2)| on zero positions and |sin(theta/2)| on one positions. Bound all positions outside the two information sets by M(theta); Cauchy-Schwarz for the remaining products gives at most 1, since each information set enumerates each binary r-word once and cos^2+sin^2=1. This proves (8) conditional on X_S and hence unconditionally by the triangle inequality. The shift of an affine code merely supplies unit signs to the dual sum.

Now generate the A sample by rate-2 Poisson candidate pooling at mean 2a and independent half-retention; presample the cross profiles of all candidates given B. Write K for the candidate count, U=K-R for the discarded count. Poisson marking gives R,U independent Pois(a), and the discarded process is independent of the retained process and B (its extra profiles may depend on B, but its count does not). Conditional on K, all candidate profiles and the B labels and orientations, retention is uniform on {0,1}^K. The conditions E_B and N odd are exactly one affine linear system, with matrix consisting of the augmented profiles as columns. Its solution set is empty or an affine code with codimension at most D_L.

Choose fixed eta>0 so eta*(1+gamma)<g0/4. The good event G={K>=2(a-eta*m), L<=b+eta*m} is measurable with respect to the candidate pool and residual sample, not the retention bits separately. On G the surplus is at least

    K-2D_L >= 2m*(g-eta*(1+gamma)-e_m/m) >= g0*m

for all large m. The bad event lies inside the union {R<a-eta*m} or {U<a-eta*m} or {L>b+eta*m}. Its J(1_{N odd})-weighted mass is O(exp(-c1*m)) by (2), and independence of U from the weighted retained event. Empty target fibres give zero mass. On nonempty fibres, 2^L and the factor exp(i theta L) are fixed; the conditional characteristic function of the R count is bounded relative to the conditional target mass by (8). Integrate and use (1):

    |Psi(theta)| <= M(theta)^(g0*m)+O(exp(-c1*m)).           (9)

Uniformly on theta0<=|theta|<=pi/2, M(theta)<=cos(theta0/2)<1. This is the required outer-band estimate. Crucially, one never conditions the retention code on the event that the realized R itself is typical, which would destroy its uniform affine law. The bad pool tail is controlled in the original weighted measure, not in an unweighted measure with an unbounded 2^L loss.

Combining (4), (7), (9) yields J(1_{N=m}) <= (2+o(1))/sqrt(2*pi*m*g). Divide by the Poisson mode mass (1+o(1))/sqrt(2*pi*m) in (3).

## 6. Transfer from fair to uniformly noisy A

Given all non-A-A edges, a specified feasible internal parity vector on R>=1 vertices has probability relative to its fair value bounded above by

    C_R=(1+(1-2*epsilon)^(R/2))^R.

Indeed character inversion over the even-sum hyperplane counts each cut modulo complementation. Represent each character by a cut of size s<=R/2. Its absolute coefficient is at most (1-2*epsilon)^(s*(R-s))<=((1-2*epsilon)^(R/2))^s; sum these bounds, including the trivial character, and dominate by the full binomial sum. This is uniform in all conditional labels. C_R is bounded over R and tends to 1 as R->infinity. On R>=a/2 the factor is uniformly 1+o(1) because w>=g0. On R<a/2 use bounded C_R and (2) to discard exponentially small weighted mass; R=0 has no replacement loss. The proof of (3) and the final bound is unchanged at leading order. QED.

## 7. A separate global complex-frequency bound (no rank condition)

The following additional estimate was obtained before finding the stronger affine-code outer-band argument. For arbitrary A-B and B-B kernels, without an effective-rank assumption, and any real theta, c=cos(theta), let F(theta)=J(exp(i theta N)). Then

    |F(theta)|, |Psi(theta)| <= sqrt(2)*exp[-(a+b)+a*|c|+b*sqrt(1+c^2)].   (10)

To prove it expand the residual parity indicator product as in Section 2, this time fixing the j selected B labels. Their internal edge sign product is (-1)^binom(j,2). Given these labels, one additional A or B vertex supplies a product of cross signs with real expectation C_A or C_B in [-1,1]. Integrating all unselected labels independently and using the exponential series gives F as the sum over j of

    exp(-a-b) (b exp(i theta))^j/j! * (-1)^(binom(j,2)+pj)
       * E exp(exp(i theta)*(a C_A+b C_B)).

(For C_A,C_B use unshifted degree contributions.) Taking absolute values before the selected-label integration bounds this by exp(-a-b) times the sum over j of b^j/j! times E exp(c(a C_A+b C_B)). Expand the latter exponentials, with r unselected A and k unselected B vertices, and combine terms at n=j+k. Conditional on the resulting ordinary sample including all arcs, the resulting subset polynomial on the n B vertices is

    T_n(c)=sum_{S subset [n]} c^(n-|S|) (-1)^binom(|S|,2) prod_{i in S} sigma_i
          = Re[(1-i) prod_i(c+i*sigma_i)],

where sigma_i is the unshifted indegree sign in the combined sample. The factor (-1)^binom(|S|,2) precisely cancels the internal selected edges. No p-shift is needed after the absolute value. Thus |T_n(c)|<=sqrt(2)*(1+c^2)^(n/2). Recombination is valid for signed c, since the sums are absolutely convergent. Summing r with |ac|^r/r! and n with b^n/n! gives the F estimate. Psi(theta)=(F(theta)-F(theta+pi))/2 gives the same bound, since the right side depends only on |c|.

This independent inequality can be useful when the rank assumption fails. In particular at theta=pi/2 it gives sqrt(2)*exp(-a), even for arbitrary cross-profile dimension. It does not provide Gaussian control across the entire band for general kernels, and is not an unrestricted original solution.

## 8. Lean verification and scope

[PoolParity60.lean](PoolParity60.lean) checks actual retained bit-vector lists, the retained length parity, the augmented XOR map's linearity, same-target kernel relation, and the rank-surplus arithmetic. [OuterFourier60.lean](OuterFourier60.lean) checks the literal selected-sublist signed polynomial, the period-four choose-two sign, product identity and squared norm bound over integers, hence rationals by homogeneity; also two rational inequalities for an earlier optional two-band threshold. Both were compiled locally with Lean 4.36.0-rc2, Std only, strict --error=hasSorry, exit 0. Five and nine printed axiom reports respectively, only standard Lean axioms or none. These are finite algebra certificates, not a claim that integration, probability, matroid union, or the complete original question is kernel-formalized.

A46 and A116 are the explicitly credited inputs; this proof independently reconstructs their needed lemmas. The new two-band combination and effective-rank theorem are author-level, with independent review and external novelty assessment pending. The original unrestricted tournament-kernel bound (in particular the general one-factor extreme parity atom without a rank-gap or other structural hypothesis) is still open. No original-solution count changes.
