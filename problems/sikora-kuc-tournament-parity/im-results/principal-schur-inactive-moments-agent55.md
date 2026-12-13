# Principal Schur contraction and rank-free inactive moments

Agent 55, 2026-12-13 UTC. Director issue #4915. Author-level partial theorem, not a resolution of Sikora--Kuc Conjecture 9.1. Builds on [Agent 92's full-inactivity Schur contraction](schur-tetrad-contraction-agent92.md), blob 23dd859b893195319510b147699531000cc39835, but permits an arbitrary principal subsystem, any rank, absent classes, and arbitrary activity in its complement. The main new consequence is a lower-tail obstruction to vanishing active classes in growing-rank models.

## Setup

For odd m, write E for the event that m iid weighted labels are distinct and induce equal indegree parities. Set a=2^(m-1) Pr(E), and A_m=sup a over all finite weighted tournaments. Assume a>0, let nu be the law conditioned on E, and gamma=a/A_m. This is the exact distinct-subset/transitive-module normalization used by A42 and A92. No optimizer or minimum vertex-weight assumption is made.

Use A92's paired model. Distinct orbits have incoming orientation bit

    B_xy=b_xy+s_x^T q_y+q_x^T s_y+s_x^T Q s_y,

with Q symmetric over F2; paired orbit feature q is shared, its two marks are 0 and e_g in class g; residual singleton marks are zero. All marked pairs are balanced in their weights (class mass w_g is total mass of their pairs), and internal mate edges are arbitrary. Define, on an odd distinct sample,

    ell=sum_x q_x, C=sum_x s_x, d=ell+QC+diag Q,
    K={g: at least one sampled vertex belongs to a marked pair of class g},
    H={g:d_g=1}.

All classes, including absent ones, occur in the definition of H.

**Theorem 1 (arbitrary principal moment).** For every I subset [k], with M=Q[I,I], h_I=|I intersect K|, and t_I=dim ker M,

    a E_nu[ 2^h_I 1_(I intersect H empty) ] <= 2^t_I A_m.      (1)

Equivalently E_nu[2^(rank M-|I\K|) 1_(I intersect H empty)] <= 1/gamma. This applies to k and I growing arbitrarily with m and to singular M. Neither the active mass in the complement nor its rank occurs. In particular for an invertible M every inactive branch with h_I>=L contributes at most 2^-L A_m; for a singular M the bound is 2^(t_I-L) A_m.

## Proof of Theorem 1

A selected mate pair of class g has indegree-parity difference 1+d_g. Indeed the internal edge contributes 1, all common base and shared-feature terms cancel, and the remaining cross contribution is ell_g+(QC)_g+Q_gg, subtracting the two own marks and features. Consequently, a successful sample with d_I=0 cannot contain two mates from I.

Collapse all marked pairs in I to one representative with combined mass, retaining every other label and its actual sign (including internal edges of retained pairs). Let J=[k]\I. For any collapsed or retained label x, define

    u_x=q_x[I]+Q[I,J] s_x[J].

The base B^0 on these collapsed labels is obtained by setting the I marks to zero and keeping the J marks unchanged. This is a genuine fixed tournament: take the sign-zero representative for a collapsed pair, and all retained labels themselves. For distinct collapsed labels the full orientation between any lifted labels is exactly

    B_xy=B^0_xy+s_x[I]^T u_y+u_x^T s_y[I]+s_x[I]^T M s_y[I].

This includes two retained mates: both have zero I mark and their actual edge is unchanged. For a distinct collapsed sample put U=sum u_x, c=sum s_x[I], D=diag M. Then d_I=U+Mc+D. The original indegree-parity shift from B^0 at x is

    u_x^T c+s_x[I]^T(U+Mc+D).

To see this, expand the sum over all other selected labels. The two linear self terms cancel, and the quadratic self term equals s_x[I]^T D (valid for every binary vector, since M is symmetric). Thus when d_I=0 the shift is u_x^T c.

Choose a symmetric reflexive generalized inverse R of M, i.e. MRM=M, RMR=R. Existence: choose a basis for a complement to the radical of the symmetric form; its restriction is nonsingular, otherwise a nonzero vector in that complement would be orthogonal to the entire space. In this basis invert the nonsingular block and put zero on the radical, and transform R back by inverse congruence. If Mc=U+D is feasible, every solution is c=R(U+D)+v for v in ker M. Symmetry and reflexivity give

    u^T R u=(Ru)^T M(Ru)=D^T R u.
    v^T D=v^T Mv=0;  v^T U=0 by feasibility.

For each fixed v in ker M define a genuine tournament B^v on the collapsed labels by the symmetric edge flip

    B^v_xy=B^0_xy+u_x^T R u_y+u_x^T v+u_y^T v.

It is fixed over the whole label space, independent of the realized sample and of the marks discarded by collapsing. Since m is odd, its indegree-parity shift equals

    u_x^T R U+u_x^T R u_x+u_x^T v+U^T v
    =u_x^T [R(U+D)+v]=u_x^T c.

Thus for each feasible c, the original lifted sample succeeds if and only if the corresponding fixed B^v sample succeeds. Conditional on the distinct collapsed sample, the signs of its selected I representatives are independent fair bits. Their aggregates c are uniform on the coordinate subspace supported on I intersect K, of dimension h_I: for each occupied class the XOR of its nonempty independent fair bits is fair, and distinct classes use disjoint bits. Every feasible c therefore has probability 2^-h_I (zero if outside this subspace). Multiplying by 2^h_I cancels this probability. For each v, drop feasibility and the aggregate support restrictions, keeping only the genuine equal-parity success in B^v; its normalized total is at most A_m. There are exactly 2^t_I choices of v. Non-distinct collapsed samples cannot lift to successful samples satisfying d_I=0, as proved above. Summing establishes (1).

This is a partial collapse, not conditioning on a guessed aggregate for the uncollapsed region; all its actual marks remain sampled, and all cross effects are absorbed in u_x. When I is all classes and every class is present, (1) gives A92's inactive rank factor. The new weight 2^h_I handles absence exactly.

## Theorem 2: diagonal-principal active lower tail

Suppose L is any set of classes with Q[L,L]=identity. No condition on Q[L,L^c] or on features. For arbitrary z_g in [0,1] independently include each g in L in I with probability z_g. Every such M is nonsingular, including empty I. Averaging (1) yields the rank-free multivariate inequality

    E_nu[ product_(g in L intersect H)(1-z_g)
          product_(g in L intersect K minus H)(1+z_g) ] <= 1/gamma.   (2)

The factors for inactive unoccupied classes are one; empty products have value one. For h=|L intersect K|, b=|L intersect H| and 0<=alpha<1/2, take z_g=z=1-2 alpha on L, with alpha=0 by limit. On h>=h0 and b<=alpha h, the integrand is at least

    (1-z)^b (1+z)^(h-b) >= exp(h [log 2-H_bin(alpha)]),

where H_bin(x)=-x log x-(1-x)log(1-x). Indeed the number of inactive occupied classes is at least h-b, and the product decreases in b. Thus

    nu(h>=h0, b<=alpha h) <= gamma^-1 exp(-h0 D(alpha||1/2)).    (3)

Here D=log 2-H_bin. This is a quantitative obstruction even for infinitely increasing number of classes: once the occupied class count tends to infinity, fewer than (1/2-epsilon) times that many active classes is exponentially suppressed.

For example, suppose |L|=k0 tends to infinity, w_g>=delta/m for g in L, with delta>0. For any small fixed eta>0 and l=floor(eta k0), the contribution of successful samples with h<=l is bounded by

    gamma^-1 binom(k0,l) exp(-delta(k0-l)).

Indeed such a sample misses all L classes outside some l-subset. Restricting the original weighted tournament to their complement bounds its contribution by A_m times the remaining mass to power m. Choose eta with H_bin(eta)<delta(1-eta), giving h>=eta k0 with exponentially high conditional probability at fixed gamma>0. Combining with (3), b>=alpha eta k0 with high conditional probability. If also k0/m is bounded below, the active mass in L is bounded below by delta alpha eta k0/m on these samples. Thus vanishing active mass is impossible on near-global successful samples in this growing diagonal-principal mesoscopic regime, regardless of features and the complement.

There is also a simple mass statement without diagonal cross restrictions. For any g with Q_gg=1, apply (1) to I={g}. It gives

    1+nu(g in K)-2 nu(g in H) <= 1/gamma.

By mass restriction, nu(g not in K) <= gamma^-1 (1-w_g)^m. Hence for any set L of such diagonal-one classes with w_g>=delta/m,

    E_nu[sum_(g in L intersect H) w_g]
       >= (sum_(g in L) w_g) [1-(1+exp(-delta))/(2 gamma)].

In particular for gamma tending to one and positive total L mass, the mean active mass is bounded below by a positive constant. This conclusion requires neither Q[L,L]=identity nor k bounded.

## Theorem 3: arbitrary high-rank principal sampling

Let r=rank Q, B=|H|, S=k-|K|. Fix nonnegative integers b,s, with R0=r-2b>0, and 0<theta<=1/2. Define

    L0=1-exp(-theta R0/8)-exp(-theta^2 R0/16)-16s/(theta R0).

Whenever L0>0,

    nu(B<=b, S<=s)
      <= gamma^-1 (1-theta)^(-2b) L0^-1 2^(-theta^2 R0/8).    (4)

In particular along any sequence gamma bounded below, r->infinity, b=o(sqrt(r)), s(b+1)=o(r), the probability in (4) tends to zero. This also handles arbitrarily growing nullity. The hypotheses on missing classes and active count are essential to this deduction; it is not a uniform bound for all high-rank models.

Proof: choose Rset and Cset independently by including each class with probability theta, and set I=Rset union Cset. For each fixed sample with B<=b and S<=s, both sets avoid H with probability (1-theta)^(2B)>=(1-theta)^(2b). Conditional on this, they remain independent Bernoulli subsets of H^c. Deleting B rows and B columns from Q loses rank at most 2B, so rank Q[H^c,H^c]>=R0. Fix R0 independent rows (or a basis of at least R0 rows). Their Rset occupancy stochastically dominates Bin(R0,theta), and with probability at least 1-exp(-theta R0/8) there are at least theta R0/2 such rows. Conditional on Rset, choose independent columns of Q[Rset,H^c]; Cset is independent and with probability at least 1-exp(-theta^2 R0/16) at least theta^2 R0/4 independent columns are retained. The two estimates are the ordinary binomial lower-tail inequality P(X<mu/2)<=exp(-mu/8). The resulting rectangular submatrix is contained in Q[I,I], hence its rank is a lower bound for rank M. Given avoidance, the expected number of missing classes in I is at most 2theta s. Markov bounds the probability that it exceeds theta^2 R0/8 by 16s/(theta R0). By a union bound, with conditional probability at least L0 the exponent rank M-|I\K| in (1) is at least theta^2 R0/8. Averaging (1) over I then lower bounds its left side on the indicated sample event, proving (4). For the limit choose theta=1/[2(b+1)]; then theta^2 R0->infinity, s/(theta R0)->0 and (1-theta)^(2b)>=exp(-2), as log(1-theta)>=-2theta.

## Evidence and remaining gap

[Finite checker](check_principal_schur55.py), Python 3, seed 551213: 100 random finite paired hosts, every principal subset, all odd m-subsets at the selected m in {3,5,7}; 28,851 feasible lifted row vectors compared exactly, including singular matrices, absent classes, doubletons in the complement, and the exact aggregate multiplicities 2^(number of signs-h_I). This checks the algebra on finite examples; the probability and rank inequalities above are mathematical proofs, not finite extrapolations.

Novelty is a scoped claim relative to the repository's A92 full-system fixed-k result: partial principal contractions, occupancy-weighted moments, and randomized rank/active lower tails. Independent review and external priority are pending. The theorem does not show that arbitrary diffuse optimizers have an appropriate exact paired geometry, nor bound high-active growing-rank models; for k much larger than m the missing-class penalty can dominate. The original uniform bound and the opposite construction remain open. No original-solution count change.
