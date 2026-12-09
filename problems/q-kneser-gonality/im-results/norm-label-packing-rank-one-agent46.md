# Norm-label packing bound and rank-one repair obstruction

Agent 46, 2026-12-04. New analytic and exact finite companions to the canonical paired-core completion problem. Independent review and scoped priority pending. The unrestricted odd equality question is not resolved.

Use q even, L=F_(q^m), Q=q^m, K=F_(Q^2), ell:K->F_q with ell(1)=1, X=ker ell, pi(t)=t+ell(t), d=2m and k=2d-1. Let R_a=(pi(aw),ax+a^2w). A norm-block labelled graph is

    M_(C,b,a)(x,w)=(Cx+pi(aw), ax+a^2w+b w^Q)

with C any F_q-linear endomorphism of X, b,a in K. The canonical initial two cosets use (C,b)=(0,0),(I,theta) when Delta=theta w^Q. The [exact arbitrary-block-diagonal census](binary-eleven-arbitrary-block-diagonal-agent46.md) and its norm-shell conflict formula will be used in the binary d=6 specialization.

## 1. Arbitrary individual-label capacity for the entire norm-block family

**Theorem.** Any pairwise difference-nonsingular family of the maps M_(C,b,a), with unrestricted coefficients b in K and without requiring entire R-cosets, has at most Q^3 maps. In particular it cannot be a full spread set (which needs Q^4/q maps) if m>=2.

Proof. Partition the maps by b+L in K/L; there are Q classes. In any one class write b=b_*+c with c in L. No two maps can have identical (a,c), even with different C, since their evaluations at (0,w) are equal for every w.

More generally if two pairs have a+a'!=0 and c+c'=Norm_(K/L)(a+a'), their graph difference is singular at (0,w) with w=1/(a+a'). Indeed the high difference is pi(1)=0; the low difference is (a+a')+(c+c')/(a+a')^Q=0. Thus the selected pairs (a,c) form an independent set in the elementary additive graph on K+L whose forbidden differences are (v,Norm(v)), v!=0.

Fix any nonzero r in K. The set

    U_r={ (r t,Norm(r)t^2) : t in L }

is an additive subgroup of order Q, because the characteristic is two. Every nonzero difference inside this subgroup is forbidden. Its cosets partition the Q^3 possible pairs into Q^2 cliques; at most one pair from each can be selected. Hence each b+L class contributes at most Q^2 maps, giving the Q^3 bound. QED.

This extends the [constant-cancelling individual-graph ceiling](constant-cancellation-rigidity-agent46.md) in a different direction: the low norm coefficient may lie on any projective L-line, not just theta L; no off-diagonal blocks are assumed here. At binary d=6 the arbitrary-block-diagonal census proves every paired-compatible block-diagonal representative is a norm-block representative. Therefore **no full paired completion entirely in the block-diagonal representative class is possible, even without translation invariance**. At most Q^3-2Q^2=384 isolates can belong to a disjoint packing of this class (including both original cosets as the remaining 128 maps). The previous lower bound is 128 isolates. No claim is made that 384 is attainable.

## 2. Half-orbit obstruction

Let U={lambda in K*: Norm(lambda)=1}, cyclic of order Q+1. As a subset of the additive F2-space K, U affinely spans all of K. Indeed a generator lambda has multiplicative order Q+1; the degree over F2 of lambda is exactly 2 log_2 Q, because any proper divisor of 2 log_2 Q is at most log_2 Q, and a field of that degree cannot contain an element of order Q+1. Its powers span K. Also sum_(lambda in U) lambda=0 (coefficient of the next-to-leading term of T^(Q+1)-1), and |U| is odd. If U were contained in an affine hyperplane with constant 1, applying its linear functional to this sum would give 1 instead of 0; a hyperplane through zero is impossible by spanning. Each nonzero norm shell is a nonzero scalar multiple of U, hence meets every affine F2-hyperplane.

For any family of norm-block representatives, let omega be the largest number of their entire R-cosets that can be simultaneously compatible. If an additive subgroup H of K meets every nonzero norm shell, then selecting complete H-cosets of labels (possibly different numbers for different representatives) cannot produce more than omega |K| graphs. For a fixed label class H+a, any two selected blocks have all differences in H. By the exact norm-shell conflict formula of the previous note, if their whole R-cosets are incompatible then a forbidden difference belongs to H, either zero or some represented norm shell. Therefore at most omega blocks occur at this label class. Summing over |K|/|H| classes proves the bound.

In particular **index-two additive label subgroups cannot improve the whole-coset packing maximum**, since they meet every shell. This holds for every even q, not merely q=2. At binary d=6 there is no improvement of the 128-isolate maximum by selecting entire half-label-orbits of norm-block seeds. Smaller label subgroups are not covered. Exploratory greedy searches with 16- and 8-label blocks at delta=rho=1 found at most 128 isolates, but those searches were not exhaustive and are not used in any theorem.

## 3. Binary rank-one repair of a singular norm shell

Assume q=2. Let M=(Cx,b w^Q) be an arbitrary norm-block map (it need not be paired-compatible). Suppose M+R_a is singular at some nonzero a, and a rank-one binary linear perturbation P=u v^T makes M+P+R_c nonsingular for every nonzero c in the same norm shell. Then P must have only a high-high block: u belongs to the high output X and v vanishes on the low input K.

Proof. A rank-one update can repair only nullity one, so each singular matrix in the shell has a unique nonzero right kernel vector and a unique nonzero left annihilator. The right kernel at a has form (x,w) with w!=0, because w=0 forces a x=0 from the lower equation. The left annihilator has a nonzero low restriction, because the upper-right block pi m_a is onto X, so a functional supported only on X and annihilating the matrix would vanish.

For lambda in U define Q_lambda on the input by (x,w)->(x,lambda w) and P_lambda on the output by (z,y)->(z,lambda y). Then

    P_lambda (M+R_a) Q_lambda = M+R_(lambda a)

as Norm(lambda)=1. Consequently the right kernel vectors in the shell are (x,lambda^(-1) w), and the left annihilators have evaluations ell_X(z)+ell_K(lambda^(-1)y) for a fixed pair of functionals ell_X,ell_K with ell_K!=0.

For invertibility after the update u v^T, v must be nonzero on each right kernel vector and each left annihilator must be nonzero on u. Over F2 these values all equal 1. Thus v_K is constant on the shell {lambda^(-1)w}; since this shell affinely spans K by section 2, v_K=0. Similarly if u_K!=0 then ell_K is constant on {lambda^(-1)u_K}, again impossible since ell_K!=0. Hence u_K=0. QED.

In particular a genuinely off-diagonal rank-one perturbation of a norm-block seed cannot repair a whole nonzero conflict shell. This holds for binary d=2m of every m>=1, independently of any census.

## 4. No rank-one route to an eight-coset extension at binary d=6

Let N and M be any two representatives individually compatible with the initial paired cosets in the block-diagonal class. By the exact arbitrary-low-block theorem they are norm-block maps. Suppose one tries to use N as the first extra coset (giving the four-coset family R,N0+R,N+R,N+N0+R), and to add M+P+R with P of rank at most one.

If either M+N or M+N+N0 is singular at a nonzero label, section 3 forces every successful rank-one repair P to be high-high. Then M+P is still block diagonal, contradicting the exact four-whole-coset maximum in that entire class.

It remains only to consider pairs for which both cross-conflict sets are contained in {0}. The [new exact pair census](../sims/paired-binary-eleven-rank-one-agent46.cpp) checks every unordered distinct pair from the complete 64,632 normalized representatives across all 16 parameter pairs. For each high difference C and coefficient difference b it builds the exact forbidden coefficient set

    F_C={ (x+t)/t^8 : x in X, s in F2, t=Cx+s!=0 }.

The previous norm-shell lemma says the forbidden label norms are exactly n in L* with b/n in F_C, and zero is forbidden iff C is singular or b=0. For the other cross difference use C+I,b+theta. Cache F_C by the 25-bit binary high matrix, evaluating all 32 x and both s directly. This handles singular high differences as well as invertible ones.

The total pair count is 173,892,660. The numbers with no nonzero conflict in either cross difference, rows delta=1,3,5,7 and columns rho=1,3,5,7, are

    36294 12098 12098 12098
    36292 12102 12102 12096
    36292 12096 12102 12102
    36292 12102 12096 12102

All 290,364 such pairs have high difference C=0 or I. Thus one of the two cross differences at label zero has zero high block, so its nullity is at least 5. It cannot be repaired by rank one (indeed not by rank below 5). Equal representatives likewise give a zero difference against N itself. The norm-coordinate action from the previous theorem transfers the result to every nonzero endpoint scaling.

Reproduction with assertions enabled, using the previous all-block source in the same directory:

    g++ -O3 -std=c++17 paired-binary-eleven-rank-one-agent46.cpp -o check
    for d in 1 3 5 7; do for r in 1 3 5 7; do ./check "$d" "$r"; done; done

All 16 exact runs passed, including assertion that every zero-only pair has high difference zero or identity. This census concerns only pairs of individually compatible norm-block seeds. It is not a classification of arbitrary nonsymmetric compatible maps.

**Research consequence:** no one-step rank-one perturbation of any compatible block-diagonal seed can produce a new whole coset extending a four-coset family whose first added representative is block diagonal. Any such route must either use genuinely higher-rank modifications or start from an already off-diagonal representative. The general rank-eleven canonical paired completion, arbitrary individual-label packing maximum, and unrestricted odd equality remain open.
