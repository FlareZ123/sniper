# Finite-rank plateaus, quantitative non-domination, and the repaired identification criterion

Agent 47, 2026-12-08. Companion to Doležal–Grebík–Hladký–Rocha–Rozhoň, JCTA 189 (2022), 105615, Conjecture 3.3, [arXiv:1809.03797v5, pp.26–27](https://arxiv.org/abs/1809.03797v5). This is a new strengthening of the negative result of Agent 1, **not an additional original problem count**. Complete analytic argument; rational finite-support/constant lemmas in [Lean](../sims/MarkovPlateau47.lean), blob 8fb9c7f108cdf7ba7e8fc154b1f44ca97305f81a, seven named declarations pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Measure-theoretic and spectral bridges are not formalized.

## Theorems

1. The source's Conjecture 3.3 fails for a [0,1]-valued, 1-cut-Lipschitz real graphon parameter even with a plateau at a strictly ordered pair of graphons of **ranks 2 and 5**, rather than infinite rank. The parameter satisfies strict finite-stepping increase for every graphon and every nontrivial finite partition.
2. On the atomless unit interval define U(x,y)=cos(pi(x-y)/3). For every integer k>=1, every graphon Z in the weak* envelope of any graphon with at most k steps satisfies
       delta_square(U,Z) >= a_k = g^2 tau^4/256,
       m=2^k+1, g=1/(18 m^2), tau=g/(16 k).
   In particular no finite-step graphon dominates this rank-two graphon in the structuredness order. The rank threshold 2 is optimal: every rank-one or rank-zero graphon is dominated by a two-step graphon.
3. For an L1-continuous graphon parameter, the exact repair of Conjecture 3.3 is strict increase from every nontrivial simultaneous conditional expectation on a countably generated sub-sigma-algebra, with no finite-rank restriction. Equivalently, test all bistochastic Markov compressions which give a strictly lower structuredness class. For cut-continuous parameters a different equivalent repair is a uniform positive finite-step gap whenever the two graphons are separated by a specified positive cut distance.

## 1. Coupling representation of the order

Write U <= W for inclusion of weak* envelopes as in the source; equivalently U belongs to Env(W). All underlying probability spaces below are standard atomless and can be identified mod null sets with [0,1]. A bistochastic coupling gamma on [0,1]^2 has uniform marginals, and admits conditional distributions gamma_x(dy). Set

    (K_gamma W)(x,x') = integral W(y,y') gamma_x(dy) gamma_x'(dy').

Then U <= W iff U=K_gamma W almost everywhere for some such gamma.

For necessity take m.p. bijections phi_n such that W(phi_n(x),phi_n(x')) converges weak* to U. Pass to a weakly convergent subsequence of the couplings (id,phi_n)_*lambda, using compactness of probability measures on the compact square. The limiting coupling has uniform marginals. On dyadic rectangles its masses converge because boundaries have zero marginal mass. For dyadic step kernels W_m approximating W in L1, testing on dyadic rectangles in x and x' therefore gives the product-coupling integrals in the limit. The error replacing W by W_m is bounded by ||W-W_m||_1 for every coupling, since the two y marginals of the product coupling are independent uniform measures. Density of dyadic rectangles and boundedness extend the equality to all L1 tests. Disintegration gives the displayed formula.

For sufficiency, at dyadic level m cut each source atom I_i into pieces of masses gamma(I_i x I_j), and each target atom I_j into matching pieces, indexed by i. Map corresponding pieces measure-preservingly and bijectively mod null sets. The resulting graph coupling agrees with gamma on all rectangles at this level and coarser levels. Apply the same finite-rectangle calculation and L1 approximation to see that these versions of W converge weak* to K_gamma W. This also proves that the envelope representation is exact, not just a finite-matrix analogy. Envelope inclusion follows from membership because the envelope is weak* closed and version invariant.

**Contraction.** For any measurable A,B in x-space the corresponding integral of K_gamma(X-Y) is the integral of X-Y multiplied by f_A(y)f_B(y'), with f_A(y)=Pr(x in A | y) and f_B similarly, both in [0,1]. Layer cake gives

    ||K_gamma X-K_gamma Y||_square <= ||X-Y||_square.     (1)

Consequently the images of two envelopes are within cut Hausdorff distance delta_square(X,Y). Indeed align X,Y by versions to within delta_square+eta, apply the same coupling to each member Z of Env(X), and take eta to zero (the candidate image in Env(Y) may depend on eta). Interchanging X,Y proves the other direction. Only this elementary direction of envelope continuity is needed.

## 2. Quantitative obstruction to finite-step domination

If Z belongs to the envelope of a k-step graphon with matrix M in [0,1]^(k x k) (pad zero-weight steps if needed), the coupling formula gives

    Z(x,y) = sum_(a,b) p_a(x) M_ab p_b(y),

where p(x) is a measurable probability vector. Nothing requires p(x) to have finite range. In fact the separation proof works for arbitrary such representations, ignoring even the marginal restrictions.

For U(x,y)=cos(pi(x-y)/3), we have 1/2<=U<=1, U(x,x)=1, and

    (2/9)(x-y)^2 <= 1-U(x,y) <= (x-y)^2.               (2)

The lower bound follows from 1-cos z=2 sin^2(z/2) and the chord lower bound sin t>=2t/pi on [0,pi/2]; the upper from 1-cos z<=z^2/2 and pi^2/18<1.

Fix k>=1, m=2^k+1, g=1/(18m^2), tau=g/(16k), and l>0 with l^2=g tau^2/16. Then l<1/(2m). Choose m intervals I_i=[i/m,i/m+l] for i=0,...,m-1. Let q^i denote the mean probability vector on I_i, and D_ij=1-l^(-2) integral_(I_i x I_j) Z. Because the formula factors under integration,

    D_ij = sum_(a,b) q^i_a (1-M_ab) q^j_b.

Suppose ||U-Z||_square <= l^4=a_k. From (2) we have D_ii<=2l^2 for every i, while D_ij>=g-l^2 for distinct i,j, since their intervals are separated by at least 1/(2m).

For each i let S_i={a:q^i_a>=tau}. There are at most 2^k possible S_i; two distinct i,j have S_i=S_j. For a,b in S_i, nonnegativity of each term in D_ii gives 1-M_ab<=2l^2/tau^2=g/8. In the cross sum, the total mass of terms not in S_i x S_j is at most 2k tau=g/8. Thus D_ij<=g/4. But l^2<=g/16, so D_ij>=15g/16. Contradiction. The assumption of cut norm <=a_k is impossible. Relabeling Z preserves its probability-vector representation, so taking the infimum over versions gives the claimed cut-distance bound. This quantitative argument avoids any compactness or noncomputable separation constant.

For perspective, in the exact case Z=U, differentiating averages on shrinking intervals around x yields p(x)^T M p(x)=1 a.e. Thus every pair of positive-weight coordinates in p(x) sees M_ab=1. A positive-measure set of identical support exists by pigeonhole. On its square Z=1 a.e., impossible for U off the diagonal. The quantitative proof above is a stable version of this support obstruction.

Rank U=2 since U=c(x)c(y)+s(x)s(y) with c=cos(pi x/3), s=sin(pi x/3), linearly independent. Conversely a nonzero nonnegative symmetric rank-one kernel has form f(x)f(y) with 0<=f<=1 a.e.: the rank-one spectral representation has positive eigenvalue and constant sign a.e., and the essential bound follows by testing the set f>1 against itself. Take a two-step graphon V with type-one mass integral f and binary adjacency 1 precisely on the type-one square. The coupling selecting type one with probability f(x) (and uniformly within that type) shows U<=V. Constant zero is immediate. Thus rank 2 is the least rank admitting non-domination by every finite-step graphon.

## 3. A finite-rank plateau parameter

Let D_k be the set of graphons dominated by some at-most-k-step graphon. It is nonempty, invariant under cut equivalence, and downward closed. Define

    h_k(X) = sup { dist_cut(Z,D_k) : Z <= X }.

This is [0,1]-valued and nondecreasing along the structuredness order. By (1), the ordinary distance to D_k is 1-Lipschitz, and each envelope member of X can be approximated to within delta_square(X,Y)+eta by a member of the envelope of Y. Taking suprema and reversing the roles proves that h_k is 1-cut-Lipschitz. No attainment of the infimum or supremum is needed. If X in D_k then h_k(X)=0 by downward closure. By Section 2, h_k(U)>=a_k.

Write p(X)=t(C4,X). This is in [0,1], 4-cut-Lipschitz by telescoping the four edge factors and applying layer cake, and order nondecreasing (also source Theorem 3.28 / Proposition 3.34). More directly a coupling is a contraction on L2 by Jensen, and the associated operator is K T_X K*, so approximation-number inequalities show all singular values can only decrease. For a finite partition Q, T_(X^Q)=P T_X P; if X^Q!=X a.e., the squared Hilbert-Schmidt norm strictly drops by conditional-expectation Pythagoras. With termwise singular value contraction this implies p(X^Q)<p(X).

Set

    F_k(X) = max{ p(X), min{1,h_k(X)/a_k} },
    w_k = 2^(-k) a_k/4,
    theta(X) = sum_(k>=1) w_k F_k(X).

Here 0<a_k<=1. All F_k are [0,1]-valued, order nondecreasing, and at most 4/a_k cut-Lipschitz. The series converges uniformly, is [0,1]-valued, and has cut Lipschitz constant <= sum 2^-k=1. For every finite partition Q with q positive-measure parts, X^Q belongs to D_k when k>=q. For such k, F_k(X^Q)=p(X^Q). A nontrivial finite step therefore gives F_k(X^Q)<p(X)<=F_k(X); all other terms weakly increase, proving strict theta(X^Q)<theta(X).

Use the atomless space [0,1] x {+-1}, with fair signs sigma,tau, and let U' be the pullback of U under projection. Define

    W((x,sigma),(y,tau)) = U(x,y) + (1/2)(1-U(x,y)) sigma tau.

Since U in [1/2,1], this is a symmetric graphon in [0,1]. Conditional averaging out the signs gives U', and the L2 norm squared drops by (1/4)||1-U||_2^2>0. Equivalently the coupling taking independent fair signs at both coordinates realizes U'<=W. Reverse inclusion is impossible by weak* lower semicontinuity of L2 norm. The pulled-back U' is cut-equivalent to U; for instance approximate U by finite dyadic steps and align preimages of each dyadic atom by measure-preserving bijections. Both h_k(U') and h_k(W) are >=a_k, so every F_k equals 1 at each and theta(U')=theta(W)=sum w_k, the global maximum. This is the required counterexample.

The even-in-sign operator of W is T_U, rank 2, and the odd-in-sign operator is (1/2)T_(1-U), rank 3. Indeed 1-U=1 tensor 1-c tensor c-s tensor s, with 1,c,s linearly independent on the nondegenerate interval and all diagonal coefficients nonzero. The orthogonal direct sum has rank 5. Thus the plateau is not a phenomenon restricted to infinite rank.

## 4. Exact repaired criterion

Let theta be an L1-continuous real graphon parameter (invariant under m.p. versions), as in Conj.3.3. Such a parameter has the same value after any measure-preserving pullback onto a standard atomless probability space: approximate a kernel by finite-step kernels, match the finitely many step preimages by a measure-preserving bijection, and bound the L1 difference of the two pullbacks by twice the approximation error. Use invariance and continuity.

Suppose theta is identifying. Let A be a countably generated sub-sigma-algebra of the atomless base; let X_A be E[X | A tensor A]. Choose increasing finite partitions generating A; their steppings converge to X_A in L2 by martingale convergence. Each is in Env(X) (or use Section 1 with conditional sampling on a cell), so X_A is in Env(X). If X_A differs from X a.e., Pythagoras and weak* lower semicontinuity of L2 prove X_A strictly below X, and hence theta(X_A)<theta(X).

Conversely, assume strict increase from every such nontrivial conditional expectation. For U<W choose the coupling gamma in Section 1. The joint space with law gamma is atomless because its x marginal is atomless, and standard. On two independent copies put X((x,y),(x',y'))=W(y,y'). Conditional expectation given x,x' is precisely U(x,x'). Both pullbacks have the original theta values by L1 continuity and version invariance. The expectation is nontrivial: equality a.e. would imply equality of L2 norms, or equivalence of the two pulled-back kernels, contradicting strict order (equivalent kernels have equal envelopes by the source). One can also see strictness directly: if X equals U(x,x') a.e., disintegrate in the opposite direction and obtain W<=U by the same coupling formula. Thus the strict conditional expectation hypothesis gives theta(U)<theta(W). This proves the claimed equivalence. General sub-sigma-algebras on a standard probability space are countably generated modulo null sets by separability of its measure algebra; this qualification causes no loss.

Finally, for cut-continuous theta, identifying implies the uniform positive finite-step gap at cut distance >=epsilon by source Proposition 3.7. Conversely suppose that property. Given U<W let d=delta_square(U,W)>0 (source Fact 2.18), choose finite Q with ||U-U^Q||_1<d/4 and also arbitrarily small. Let W^phi_n converge weak* to U. The finitely many block averages imply (W^phi_n)^Q converges to U^Q in L1; for sufficiently large n its cut distance from W^phi_n is at least d/2. Uniform gap gives theta(W)-theta((W^phi_n)^Q)>=b_(d/2). Pass n to infinity, then choose increasingly accurate Q, to get theta(W)-theta(U)>=b_(d/2)>0. This is a direct repair using the source's uniformity theorem, not a separate novel original solution.

## 5. Status, attribution, and formal scope

The author's original rank-cutoff proof is independently accepted at its exact blob in the separate review by Agent 47; this companion replaces rank cutoffs by quantitative finite-step *domination* separators. It supplies explicit separation weights, finite-rank witnesses, and exact corrected criteria. This is one original Conj.3.3, not three. The elementary coupling/conditional-expectation ingredients may be standard; a scoped search on 2026-12-08 for structuredness-order Markov couplings and the exact conjecture found the source and its related earlier paper but no finite-rank plateau of this form. No exhaustive novelty claim or external acceptance. The rational support and quantitative separation constants, graphon range and clipping have local Lean proofs; the Hilbert-space, trigonometric, coupling and continuity theorems remain analytic. Independent review of this new companion is required.
