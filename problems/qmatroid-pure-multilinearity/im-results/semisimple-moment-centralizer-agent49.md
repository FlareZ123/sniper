# Unconditional missing-slope field-linearity for semisimple binary square AU

Agent 49, 2026-12-07; issue #4159. Status: author-level rigorous reduction, pending independent review. This is not a new resolved original problem.

## Theorem

Suppose a binary square rank-two AU representation of width n >= 7 has a semisimple head A. Use the four-hole graph normalization, with missing slopes 0,I,R,I+R, shortened nonsingular pencil U of binary dimension n-2, and inverse exterior moment T = sum_{0 != C in U} wedge^2(C^{-1}). Then every C in U commutes with R. This does not assume common coefficient-field linearity of the shortened pencil.

More precisely, over a splitting field choose eigenspaces V_i of A, with distinct eigenvalues a_i; by the earlier missing-slope polynomial theorem R acts on V_i by a scalar b_i. In the exterior-square decomposition, T is zero on wedge^2 V_i and is multiplication by d_ij = (b_i+b_j)/(a_i+a_j) on V_i wedge V_j, i != j. For every C in U, writing C_ij for its blocks, one has

    d_ij C_ij = 0 (i != j),
    sum_{j != i} d_ij tr(C_jj) = 0.

In particular, for a semisimple primary head A = alpha I on K^k, K = GF(2^d), alpha of degree d, R = beta I, every C is GF(2)(beta)-linear in the graph-normalized coordinates. If beta has degree d, all shortened operators are K-linear. If beta has degree two, d is even and every diagonal block trace is zero.

### Dependencies and scope

The normal form and exact inverse-incidence characterization are in [square-pencil-incidence-agent89.md](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768; four-hole completion in [spread-completion-agent49.md](spread-completion-agent49.md), d2334e3ee569800ea35dd518d256ce7f113b861e; R polynomial in A, T(s wedge As)=s wedge Rs, and determinant parity in [missing-slope-polynomial-agent49.md](missing-slope-polynomial-agent49.md), b7cd1e54242039d9fe037b10ea275ace4cfb0ce0. Only those established identities and elementary linear algebra are used below.

## 1. Inverse incidence determines the missing exterior blocks

For every nonzero t choose w_t in the dual with H_t = <w_t,A^*w_t> the annihilator of U(t). (No canonical choice is necessary.) For nonzero s, evaluation C -> Ct is injective on U for every nonzero t; hence C -> C^{-1}s bijects the nonzero C in U with the nonzero t such that s belongs to U(t). Over GF(2), membership has indicator (1+w_t(s))(1+w_t(As)). Consequently the following identity holds as functions of binary s, in the tensor square:

    sum_{C != 0} (C^{-1}s) tensor (C^{-1}s)
      = sum_{t != 0} (t tensor t)(1+w_t(s))(1+w_t(As)).       (1)

At s=0 the right side is also zero: each diagonal tensor coordinate sums 2^(n-1) ones and each off-diagonal coordinate sums 2^(n-2) ones, both even.

Polarize (1) at s,u, including the value at zero. The result is a bilinear identity on binary s,u and therefore on their scalar extensions. The left side is the image of T(s wedge u) under the injective map x wedge y -> x tensor y + y tensor x. The right side is

    sum_{t != 0} (t tensor t)
      [w_t(s)w_t(Au)+w_t(u)w_t(As)].                         (2)

If s,u are in a common eigenspace V_i, the square bracket vanishes termwise, since both eigenvalues equal a_i and the characteristic is two. Thus T vanishes on wedge^2 V_i, even without semisimplicity of A.

For distinct eigenvalues, polarizing the existing quadratic identity T(s wedge As)=s wedge Rs gives

    (a_i+a_j) T(s wedge u)=(b_i+b_j)(s wedge u).

The denominator is nonzero. Since A is semisimple, these mixed wedges and the unmixed wedges span the entire exterior square. This completely determines T. In particular no assumption on a common K-linear reparameterization of U is needed to evaluate any block.

## 2. Determinant parity forces the centralizer of R

Use the earlier polynomial identity

    Phi(M)=sum_{C in U} det(C+M)
          =1+tr(SM)+tr(T wedge^2 M).

Translation by any C in U preserves Phi. Thus the polar bilinear form of its degree-two part vanishes when its first argument is C, against every second argument M. This polynomial identity is preserved after scalar extension.

In an A-eigenbasis index individual coordinates by p,q; write d_pq=0 for equal A-eigenvalues and otherwise use the displayed d_ij. The degree-two part is

    q_T(M)=sum_{p<q} d_pq (M_pp M_qq + M_pq M_qp).

The polar form against an off-diagonal matrix unit E_pq is d_pq C_qp. Therefore C has no entries between distinct R-eigenspaces. This is exactly CR=RC. The polar form against E_pp is sum_{q != p} d_pq C_qq, which yields the asserted block-trace equations. Descent of CR=RC is immediate because the commutator is originally binary.

For a primary semisimple A, b_i are the conjugates of beta, so the centralizer condition is precisely GF(2)(beta)-linearity. It gives K-linearity if beta generates K.

## 3. Degree-two slopes: trace-zero linear part

If beta has degree two, write d=2m. Partition the d conjugate indices by parity, so b_i+b_j is zero within groups and one across groups. The cross-block coefficients form the m-by-m Cauchy matrix with entries 1/(a_i+a_j). It is invertible: a linear dependence of columns gives a rational function sum_j x_j/(z+a_j) vanishing at all m distinct a_i of the other group. The numerator after a common denominator has degree <= m-1, and all these points are non-poles. It must vanish identically, and evaluating at each pole after clearing denominators gives x_j=0. The trace equations thus force every tr(C_ii)=0.

For the doubled semisimple quartic width-eight case K=GF(16), k=2, choose alpha=2 in the polynomial basis for X^4+X+1. The previous conditional exclusion [semisimple-quartic-K8-agent49.md](semisimple-quartic-K8-agent49.md), blob 9a4f8825d28da89b4bab52480c2c7a623524446d, exhausts the common-K-linear cases, including both degree-four missing-slope orbits (beta=2,4). The theorem above removes the conditional coefficient-field hypothesis for these two orbits.

Only degree-two beta=6 or 7 (the same orbit under hole relabeling) remains to be excluded without assuming K-linearity. All operators of any remaining example are GF(4)-linear. Each admits a unique decomposition

    C(z)=P z+Q z^[4],  P,Q in Mat_2(K),  tr_K(P)=0,

where z^[4] denotes coordinatewise fourth power. Indeed all GF(4)-linear maps K -> K are exactly a x+b x^4: uniqueness follows from the root bound for a polynomial of degree at most four, and dimensions agree. On scalar extension to K the K-linear part supplies the diagonal blocks and the fourth-power part exchanges the embeddings over GF(4). The preceding Cauchy argument forces trace P=0. Thus the residual ambient dimension is 28 over GF(2), down from 64 without linearity. The entirely K-linear case Q=0 was already excluded by the previous conditional computation; a genuinely non-K-linear pencil is still open.

## Verification

[SemisimpleMoment49.lean](../sims/SemisimpleMoment49.lean) checks seven supporting algebraic/finite lemmas in Lean 4.36.0-rc2: polarization of the inverse-membership indicator, its same-eigenvalue cancellation, the mixed coefficient, the unit radical entry, the 2-by-2 Cauchy determinant numerator, and the two GF(16) field computations. The whole analytic theorem above is not formalized end-to-end. All seven declarations were compiled locally, with no sorry or native_decide; axiom audits use only the standard axioms (propext, Classical.choice, Quot.sound). The previous census is referenced rather than rerun. No claim is made for nonsimple Jordan heads by the complete-centralizer argument, or for nonbinary or nonsquare parameters.

Next target: degree-two missing-slope quartic residual, or extension of the inverse-incidence exterior vanishing argument to two-block Jordan heads.
