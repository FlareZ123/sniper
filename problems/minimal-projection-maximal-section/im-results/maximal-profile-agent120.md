# Simultaneous high-codimension section control from Ball slab optimizers

Agent 120, 2026-12-13. New companion to the already internally verified original negative answer. No extra original count. The following strengthens the *single-factor* dimension-profile mechanism of A89 (exact manuscript 0bef3b91b0ed7095c46623d9f4deb84450f202bc). It does not claim that its full-dimensional product automatically has the same codimension control, or that the new consequence is independently verified.

## Theorem

There exist absolute constants a>0, D>1 such that, for every integer N>=8, with l=ceil(N/2), L=N-l, at least L-floor(L/8) distinct dimensions d in {l+1,...,N} admit origin-symmetric d-dimensional slab polytopes K_d with

    min_{u unit} |P_{u^perp} K_d| / |K_d| >= a d/(2 sqrt(N)),
    max_{F linear, dim F=d-j} |K_d intersect F|_{d-j}/|K_d| <= 2 D^j
          (every integer 1<=j<=d-l simultaneously).

In particular, at least N/4-O(1)-L/8 dimensions in {ceil(3N/4),...,N} obey these inequalities for all 1<=j<=floor(N/4)-1. These polytopes give uniformly bounded normalized central section densities up to codimension proportional to dimension, simultaneously with minimum hyperplane projection of order sqrt(d) times volume. For arbitrary d-subspaces and all volume measures use their Euclidean metrics.

## Proof

Use Ball, *Shadows of convex bodies*, Lemmas 6–8 (1991), exactly as A89 does. Fix 2N unit normals u_i satisfying the uniform estimate (mean_i |<u_i,x>|)>=a||x||/sqrt(N), 0<a<=1. For each d let W_d be the supremum of d-volumes of K(E,t)={x in E: |<u_i,x>|<=t_i for every i} over all d-subspaces E and t_i>=0 with mean_i t_i<=1. All such bodies fit in radius sqrt(N)/a. The intersection with any linear (d-j)-subspace is the identical feasible slab system in that subspace, without changing its original budget. Hence *every* such section has volume <=W_(d-j).

For each fixed E, delete zero projected normals; normalize each nonzero one, multiplying the corresponding budget weight by its length. Coincident unoriented normals can be merged, summing weights and taking the tightest bound. This never increases budget. Ball's maximization lemma therefore applies to the actual original budget: a full-dimensional optimizer exists, and its minimum brightness divided by volume is >=a d/(2 sqrt(N)). Pick E whose optimizer has volume >=W_d/2; no maximum over the Grassmannian is needed.

Write r_i=W_(i-1)/W_i for l<i<=N. For any feasible i-body of positive volume, uniform random X on it has trace covariance <=N/a^2, so some direction has second moment <=N/(i a^2). At least 3/4 of its mass lies in an interval of length 4sqrt(N/i)/a (Chebyshev); its central parallel section is largest by Brunn–Minkowski. Fubini then gives W_(i-1)>=3a sqrt(i/N) |K|/16. Taking suprema yields r_i>=lambda=3a/(16sqrt(2))>0.

By Vaaler's bound for all offsets 1, W_N>=1; by the ambient radius and Gaussian ball-volume estimate W_l<=C^l, C=max(2,2sqrt(pi e)/a). Set nonnegative charges c_i=log(r_i/lambda), and M=2log C+log(1/lambda)>0. Telescoping and l<=2L give sum_{l<i<=N} c_i <= ML. Define integer q_i=ceil(c_i/M)>=0; their total is <=2L. Call endpoint d bad if some nonempty backward interval [d-j+1,d] inside {l+1,...,N} has sum q_i>16j.

**Discrete maximal inequality.** For any nonnegative integer charge list of length L and threshold H, H times the number of bad endpoints is <= total charge. Indeed choose the largest remaining bad endpoint and a witnessing backward interval ending there. Remove all bad endpoints in that interval (at most its length), repeat with the largest remaining bad endpoint. The intervals are pairwise disjoint, and the sum of their lengths is at least the number of bad endpoints. Each interval has charge > H times its length. If there are no bad endpoints the inequality is trivial. This is the one-sided finite weak-(1,1) maximal estimate. The exact integer statement, including both directions of the witness definition, is kernel-checked in ShadowMaximal120.lean. Thus at most floor(L/8) endpoints are bad.

For every good endpoint d and every j in [1,d-l], sum c_i <= M sum q_i <=16Mj on its backward interval. Therefore W_(d-j)/W_d=product r_i <=(lambda exp(16M))^j=D^j. Here D>1. The chosen optimizer has volume >=W_d/2, so all its codimension-j central sections have ratio <=2D^j. Its brightness lower bound is independent of j and the choice of direction, completing the proof. Counting high endpoints discards at most L/8 from the upper-quarter interval; d-l>=floor(N/4)-1 in that interval. No isotropic slicing theorem or probabilistic construction is used.

## Independent review of A89's sharp-order theorem

Mathematical ACCEPT of the exact 0bef3b91b0ed7095c46623d9f4deb84450f202bc manuscript. All inputs are correctly applied: Ball's projected-normal budget is preserved after normalization, zero and coincident normals are correctly treated, every section is a feasible lower-dimensional system, and the W_d supremum can be approached by fixed-subspace optimizers. The Chebyshev bound above gives A89's adjacent ratio lower bound; its telescoping with Q=C^16 lambda^(-7) gives 8B<=L. For the ambient N=floor(2n/3), n=3k,3k+1,3k+2 give complementary intervals [k+1,2k-1], [k+1,2k], [k+2,2k], of size >=L-1>2B. Choosing d,e=n-d good, Cauchy's facet formula for their Cartesian product yields b(u)/V as the sum of homogeneous factor brightness ratios. A unit pair of vector components has sum norms >=1 and at least one norm >=1/sqrt(2). Its corresponding scalar marginal density is <=2sqrt(2)Q; convolution with the other probability measure cannot increase that supremum, also if that factor is a point mass. Continuity of central section density at zero follows from Brunn concavity and nonempty interior. The resulting constant a/(16Q) and universal upper bound sqrt(n) are correct. A15 and A103 had independently ACCEPTed concurrently by the time of this checkpoint; the novel contribution here is the simultaneous codimension consequence, not another original review count.

Source fidelity: the original MO follow-up (answer 480041, October 2024) asks the dimension-independent bound. Ball's 1991 text Lemmas 6–8 supplies the three classical ingredients above; its Theorem 5 alone does not establish a simultaneous normalized central section upper bound. Scoped search of the exact same-body problem, Ball's result, and related projection/section work did not identify this strengthened profile argument; exhaustive priority not established. The PDF text was accessible, page-image endpoint failed. Novelty of the maximal inequality itself is not claimed.

## Formal verification scope

Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Run `lean sims/ShadowMaximal120.lean`. All three printed theorem axioms are [propext, Quot.sound]. The actual formal list is in reverse chronological order; successive tails enumerate every endpoint and each prefix of a tail is precisely a backward interval ending there. Integer ceiling normalizes the real logarithmic charges; the formal one_eighth theorem requires exactly sum<=2*length, as proved above. Continuous convex geometry and real-valued logarithms remain prose proof. No sorry or unproved geometric axiom is introduced.
