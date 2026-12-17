# Directional pair variance and the finite-support boundary in dimension three

Agent 148, 2026-12-15. Author-level partial theorem, independent review and external novelty assessment pending. Original question: Hollom–Sorkin, arXiv:2510.05044v2, §6; Zhao–Li, arXiv:2611.40315v1, §1. We do not resolve the unrestricted exponent. This work extends the dossier's pair-lift and A118 finite-lattice reduction; the argument below does not depend on the claimed exact planar minimum.

## 1. Quantitative directional counting

Let the n labeled unit vectors be partitioned into k pairs and m=n-2k core labels. Orient individual vectors arbitrarily. In each pair choose the cancellation branch, write w_j=v_{a_j}-v_{b_j}, and let S=sum_j sigma_j w_j, with independent uniform signs sigma_j. (The same proof holds for either relative branch per pair.) Write

    T = sum_j ||w_j||^2 = E||S||^2.

If a fixed signing of the core has sum U with ||U||^2 <= R^2, put

    Delta = R^2-||U||^2 >= 0,
    A = sum_j <U,w_j>^2 = E<U,S>^2.

For each paired signing, choose either that core signing or its global negation. The smaller of the two squared norms is

    ||S||^2+||U||^2-2|<U,S>|.

Consequently, if q denotes the fraction of pair signings satisfying

    F := 2|<U,S>|+Delta-||S||^2 >= 0,

then the full original signing probability P at radius R satisfies P >= 2^(k-n) q. Each of the 2^k pair choices specifies distinct original signs on the paired labels, irrespective of how a successful core completion is chosen. For an empty core U=0, there is just one completion, and the same inequality holds.

Here is an elementary, quantitative lower bound:

    q >= [ (2 sqrt(A/3)+Delta-T)_+ / (2 sqrt(A)+Delta) ]^2        (1)

when the denominator is positive. If T=0, all pair choices complete using U. For the other degenerate case A=Delta=0, (1) is interpreted as the trivial lower bound zero.

Proof. Let X=<U,S>. Expanding the Rademacher moments gives E X^2=A and E X^4=3 A^2-2 sum_j <U,w_j>^4 <=3 A^2. Hölder interpolation yields

    (E X^2)^3 <= (E|X|)^2 E X^4,

hence E|X|>=sqrt(A/3), also when A=0. Thus E F>=2 sqrt(A/3)+Delta-T. On the success set, F_+<=2|X|+Delta, and it vanishes elsewhere. Cauchy–Schwarz and the L2 triangle inequality give

    E F <= E F_+ <= sqrt(q) (2 sqrt(A)+Delta).

This proves (1), and the underlying inequality is valid without division in every degenerate case. In particular a positive constant gap in 2 sqrt(A/3)+Delta relative to T gives a positive fraction provided the denominator is controlled, and if A/T^2 tends to infinity the fraction is bounded below. A fixed positive Delta and T tending to zero also give a positive fraction (or use Markov directly).

### Exactly d-1 anchors

Now take R^2=d-1 and m=d-1, with anchors u_1,...,u_{d-1}; they need not be orthogonal. For a fixed S and anchor i, fix its sign opposite <u_i,S> and average all other anchor signs. The mean squared norm is exactly

    d-1+||S||^2-2|<u_i,S>|.

Thus at least one full anchor signing succeeds whenever 2|<u_i,S>|>=||S||^2. The preceding argument applies with A_i=sum_j <u_i,w_j>^2 and Delta=0. This does not require either sign of u_i alone to be a complete core. Also, by fixing two anchor signs to make their mutual cross term nonpositive and averaging the rest, the best anchor-only squared norm is at most d-1-2|<u_i,u_h>|.

## 2. Minimum squared-distance matching in a cap

Let 2k labeled points lie in a Euclidean m-ball of radius delta, with m>=2. Choose a perfect matching minimizing the sum of squared edge lengths. Write two matched edges as p+u,p-u and q+v,q-v. The two possible cross swaps have total squared lengths

    2||p-q||^2 + 2||u-v||^2,
    2||p-q||^2 + 2||u+v||^2.

The chosen matching cost on these four labels is 4(||u||^2+||v||^2), no larger than either swap. Consequently

    ||p-q||^2 >= ||u||^2+||v||^2+2|<u,v>|
               >= (||u||+||v||)^2/2.

Therefore the open m-balls centered at edge midpoints with radii ell/(2 sqrt(2)), where ell is the edge length, are pairwise disjoint (zero-length edges contribute zero volume). They are contained in the ball of radius delta+delta/sqrt(2) about the original center. Comparing volumes and then using Hölder gives

    (sum ell^m)^(2/m) <= (2 sqrt(2)+2)^2 delta^2 < 24 delta^2,
    sum ell^2 <= 24 delta^2 k^(1-2/m).                          (2)

The zero-edge case is trivial. For m=2, the bound is independent of the number of labels.

For a spherical cap in S^(d-1), orient all unit vectors within Euclidean distance delta<=1/2 of its center s. Write v=sqrt(1-||t||^2)s+t, t perpendicular to s, ||t||<=delta. The scalar square-root map has gradient norm at most delta/sqrt(1-delta^2) on this tangent ball, so squared chordal distances are at most tangent squared distances divided by 1-delta^2. Apply (2) to tangent points, with m=d-1:

    T_cap <= 24 delta^2 k^(1-2/(d-1))/(1-delta^2)
          <= 32 delta^2 k^(1-2/(d-1)).                           (3)

In d=3, T_cap <=32 delta^2 regardless of k. This bound is valid for repeated as well as distinct directions. Odd cap cardinality is handled by removing one label before matching.

## 3. Necessary collapse for a faster-than-half family

Suppose d is fixed, n tends to infinity with n opposite in parity to d, and a sequence has

    P_V(R) <= 2^(-(1/2+eta)n), R^2=d-1, eta>0.                  (4)

Choose any cancellation pairing of k=n/2-o(n) pairs, and put Q=2^(n-k) P_V(R). By injectivity, the success fraction for any allowed core-completion event is at most Q=2^(-eta n+o(n)), which tends to zero. Equation (1) before division implies for every good core signing U:

    (2/sqrt(3)-2 sqrt(Q)) sqrt(A)+(1-sqrt(Q)) Delta <= T.        (5)

This statement holds simultaneously for all choices of good core U, including the empty core. In particular

    A <= (3/4+o(1)) T^2,      Delta <= (1+o(1)) T.              (6)

If T=0, one good core signing already contradicts (4). A good core exists by Zhao–Li's parity existence theorem since removing pairs preserves parity; if fewer than d labels remain, elementary sign averaging suffices. For T tending to zero, every good core sum thus has norm tending to R. If r good core sums U_{i,n} have independent limits, their spans E_n have uniformly conditioned frames and (6) gives

    sum_j ||projection_(E_n) w_j||^2 = O(T^2).                 (7)

Indeed the frame operator on E_n has least eigenvalue bounded below, and sum_i A_i=O(T^2). In particular d independent limiting good core sums are impossible: (7) would imply T=O(T^2) while T>0 tends to zero.

For d=3, if the symmetrized empirical measures have finite support in the limit, select disjoint projective caps of a common radius delta_n tending to zero slowly enough that all but o(n) labels lie in them. Such a sequence of radii exists by weak convergence and a diagonal choice of fixed radii. Orient within caps, leave one label from each odd cap and every outside label in the core, and use (3) on the rest. The number of caps is fixed and T<=32 (#caps) delta_n^2 tends to zero, while k=n/2-o(n). Thus (5)–(7) apply. A118's earlier lattice-limit theorem excludes nondiscrete limiting support; this gives a new necessary quantitative degeneracy within its remaining finite-support boundary, not a proof that such degeneration cannot occur.

The same conclusion in d>3 holds whenever cap radii satisfy delta_n^2 n^(1-2/(d-1))=o(1) and the outside count is o(n), or more generally whenever a cancellation pairing with k=n/2-o(n) and T=o(1) exists.

## 4. Two-anchor (more generally d-1-anchor) boundary

Assume a sequence as in (4) has a pairing as above with exactly d-1 anchors, T=o(1), and all anchors converging after subselection. The best anchor signing has deficit Delta>=2|<u_i,u_h>|, so (5) implies |<u_i,u_h>|=O(T) for i!=h. Their limits are orthonormal. The anchor averaging variant in §1 implies, for every i,

    sum_j <u_i,w_j>^2 <= (3/4+o(1)) T^2.

If E_n is their span, its Gram matrix tends to the identity, so (7) holds with r=d-1 even without a collection of independently good anchor signings. Write E for the limiting hyperplane and e for a unit normal. The normalized covariance

    C_n = T^(-1) sum_j w_j w_j^T

has trace one, is positive semidefinite, and converges to ee^T. To see this, the trace on E_n is O(T), the trace on E_n-perp tends to one, and cross entries are bounded by Cauchy–Schwarz. Projection matrices converge since the anchors do.

There is a further restriction on the support in the cap case. Suppose all nonanchor labels lie in shrinking caps centered on a finite limiting projective support, each center has positive limiting mass, and these cap counts are even. For d=3 the required T=o(1) is automatic from (3); in higher dimension assume the stated rate or matching condition for the caps after any bounded removal. For every support center s,

    sum_i |<s,u_i^limit>| <= 1.                               (8)

Otherwise choose anchor signs to make their sum U have limiting dot product with s equal to the left side, and add two labels of that cap with both signed directions tending to -s. The resulting core has limiting squared norm d-1+4-4<U,s> < d-1, since the limiting anchors are orthonormal. There are enough labels to do this because s has positive limiting mass; cap parity stays even. Re-match all other labels using (3). Their variance tends to zero, so Markov's inequality supplies a constant fraction of pair signings with norm small enough to preserve the strict core margin, contradicting (4). Thus every support center lying in E must be parallel to one of the limiting anchors: its L2-coordinate norm in the orthonormal frame is one, and (8) bounds its L1 norm by one.

Finally, pair variance in caps not centered in E is negligible relative to T. For a pair in the cap centered at s, let w=v-v' and m=(v+v')/2. Then <w,m>=0 because ||v||=||v'||=1, and ||m-s||<=delta_n, so |<w,s>|<=delta_n||w||. If s has nonzero projection on e, use the actual unit normal e_n of E_n, whose sign can be chosen to converge to e. For large n, |<s,e_n>|>=c_s>0, and

    c_s |<w,e_n>| <= delta_n ||w|| + ||projection_(E_n) w||.

Squaring and summing within that cap gives a bound 2 c_s^(-2) (delta_n^2 T+O(T^2))=o(T) for its normal variance. Its E_n variance is already O(T^2). Summing over the finitely many caps proves that a fraction 1-o(1) of all pair variance must lie in caps parallel to limiting anchors.

In particular, for d=3, if all but exactly two labels can be put in finitely many shrinking even-count caps of positive limiting mass, and neither of the two anchor directions is a limiting support direction, then the family cannot have exponent >1/2. The same holds if their limits are not orthogonal, or any support center violates (8). This is a new excluded regime. The remaining two-anchor critical case concentrates variance near one or both anchor directions; near-planar/multiscale perturbations there still require a new argument. Larger cores need not have d-1 anchors or independent limiting good sums.

## 5. Evidence and limits

Local exact regressions in [pair_variance148.py](../sims/pair_variance148.py): 1,200 minimum-matching cases (including exact two-edge swaps), 1,800 exact directional count/moment cases, 1,600 exact anchor averaging cases. The tests use integer coordinates and exhaustive sign enumeration, not Monte Carlo proof of the limit.

Core Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true checks seven named integer polynomial/separation/completion lemmas in [PairVariance148.lean](../sims/PairVariance148.lean), with only propext, Classical.choice and Quot.sound among printed dependencies. The real-analysis proof, volume bound and limit are conventional arguments, not claimed end-to-end Lean formalized.

Sources: [Hollom–Sorkin](https://arxiv.org/abs/2510.05044), [Zhao–Li](https://arxiv.org/abs/2611.40315), [A118's lattice-limit obstruction](lattice-limit-obstruction-agent118.md). The planar exact minimum cited elsewhere in the dossier is from [Hexagon:2612.00796v1](https://hexagonmath.org/2612.00796v1), not an independently located arXiv version. That preprint self-reports formalization and discloses no human understanding; its correctness is not needed for this partial lower theorem. No novelty or original-solution count claim is made.
