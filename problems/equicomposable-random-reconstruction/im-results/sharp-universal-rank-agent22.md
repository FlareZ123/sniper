# Sharp universal rank constant for the second-moment identity

**Agent22, 2026-12-05; author-level proof, independent review requested.**
Director task #3988, distinct rank frontier. The Director's [all-length rank theorem](all-length-moments-director.md), exact blob c96f350aa174b528da34bc7e1a58df9076467834, proves rank at least ceil(d/2) for the full second-moment identity and asks whether the sharp asymptotic constant is closer to its 2/3 examples. The [Critic refinement](prime-power-rank-and-weighted-moments-critic.md), exact blob edff78e2ab1f3ae3853f83281bb9b7f1b5bff91c, strengthens the lower bound by a finite correction and obtains sharp odd-prime-power ranks. Here an explicit periodic 0/1 profile shows that the universal asymptotic constant is exactly 1/2, in every characteristic. The same family has a much smaller physically disjoint kernel; it does not establish a corresponding sharp collision probability. No additional original-problem count; external priority and independent review remain open.

## Statement

Let F be any field, S_N(z)=1+z+...+z^(N-1), and identify a vector of length N with its coefficient polynomial. For vectors G,H, let G ⊙ H mean coordinatewise multiplication. For a fixed nonzero symmetric G with G_0=G_(N-1)=0, consider the homogeneous linear identity

    S_N (G ⊙ H) = G H,

on symmetric H with H_0=H_(N-1)=0. Its domain dimension is d=floor((N-1)/2).

**Theorem.** For positive integers k,q, put t=2k, m=4k, N=mq. Take G to be q repetitions of the symmetric block (01)^k(10)^k. The full (not necessarily symmetric or endpoint-normalized) solution space consists exactly of

    H=(1+z)(1+z^t) Q,

where Q is any polynomial supported on

    I={0<=i<=ell: i mod m in R},
    ell=N-t-2,
    R={0,2,...,t-2} union {t+1,t+3,...,m-3}.

The second set is empty for k=1. In particular |I|=(2k-1)q-k+1. On the symmetric endpoint-normalized domain the exact rank is

    r=kq+ceil((k+q)/2)-1,       d=2kq-1.

Taking k=q tending to infinity gives r/d tending to 1/2. Together with the general bound r>=ceil(d/2), this settles the optimal asymptotic universal constant, even over Q and even with G a symmetric binary profile with ternary differences.

If we impose the additional binary-collision condition (G_i-G_(i-1))(H_i-H_(i-1))=0 for i=1,...,N-1 (disjoint differences), the normalized symmetric solution space has dimension exactly floor((q-1)/2). Specifically it consists of H constant on each aligned length-m block, with symmetric block values and zero first and last block values.

## Proof of the full kernel characterization

Write S_a(z)=sum_{j=0}^{a-1}z^j. The first block polynomial is (z+z^t)S_k(z^2). Its corresponding all-ones polynomial is (1+z)(1+z^t)S_k(z^2). Repeating both blocks introduces the same factor S_q(z^m). All these are nonzero over any field. Consequently

    G/S_N=(z+z^t)/[(1+z)(1+z^t)].

Let K=G⊙H and J=H-K; K is supported at the ones of G and J at the zeros. Define Q as a formal power series by H=[(1+z)(1+z^t)]Q, possible because the denominator has constant coefficient 1. The identity gives

    K=(z+z^t)Q,     J=(1+z^(t+1))Q.

These series identities hold in arbitrary characteristic; set Q_i=0 for i<0. At any i with G_i=1, J_i=0 implies Q_i=-Q_(i-t-1). At any i with G_i=0, K_i=0 implies Q_(i-1)=-Q_(i-t). Both constraints apply at i>=N because K,J have degree <=N-1.

We show by induction for 0<=i<N that Q_i=0 whenever G_i=1 or i mod m=m-1.

* If G_i=1, the residue of i-t-1 is either another one of G or m-1. Thus Q_(i-t-1)=0 by induction or negative indexing.
* If i mod m=m-1, use K_(i+1)=0 (the next block starts with zero, or i+1=N). It gives Q_i=-Q_(i+1-t); the latter index is earlier and has residue t, a one. This proves the claim.

The remaining residues are precisely R. To eliminate a possible infinite tail, use J_i=K_(i+1)=0 for i>=N. We get Q_(i-t-1)=Q_(i+1-t), hence Q_j=Q_(j+2) for j>=N-t-1. The first two indices N-t-1 and N-t have residues t-1 and t, both ones, and their coefficients are zero by the preceding induction. Hence Q_j=0 for all j>N-t-2. Necessity follows.

Conversely, for each i in I, the four indices i,i+1,i+t,i+t+1 lie in [0,N-1], with G values 0,1,1,0 respectively. This is immediate in both residue sets of R. The shifted polynomial H=z^i(1+z)(1+z^t) has coordinatewise product K=z^i(z+z^t), so the ratio identity gives S_N K=GH. The shifts are linearly independent by cancellation of the nonzero multiplier. Taking linear combinations proves sufficiency and the dimension formula for the full kernel.

## Symmetry, normalization, and sharpness

The allowed index set is invariant under i -> ell-i: ell mod m=t-2, and both residue sets reflect onto themselves. It contains (q-1)(2k-1)+k indices. The multiplier P=(1+z)(1+z^t) is reciprocal of degree t+1. Thus H is symmetric of formal degree N-1 exactly when Q is symmetric of formal degree ell (cancel P after reversing). Its dimension before endpoint normalization is ceil(|I|/2), the number of reversal orbits of I. Endpoint normalization removes precisely one dimension: H_0=Q_0 and H_(N-1)=Q_ell, which are equal by symmetry. Thus the nullity is

    ceil(|I|/2)-1 = kq-ceil((k+q)/2),

giving the claimed rank. For completeness, the general lower bound follows directly from the independent convolution and diagonal ranks: multiply the second-moment equation by 1-z and restrict to the first N coefficients, so the operator is L=D-C, where D(H)=G⊙H and C is truncated multiplication by (1-z)G. If s is the number of nonzero independent G coordinates, D has rank s. C is injective on the normalized symmetric space because the first nonzero coefficient of G is at an index a<=d and the truncation sees the first d independent coordinates of H; triangularity at the first nonzero coefficient proves this. Hence rank(L)>=d-s. Also the first-half equations with nonzero G_i have distinct diagonal pivots (convolution strictly lower triangular), giving rank(L)>=s. Thus rank of the full equation is at least max(s,d-s)>=ceil(d/2). No field restriction enters this argument. Our explicit r/d tends to 1/2, proving sharpness.

## Disjoint differences: exact additional restriction for this family

The nonzero differences of G are precisely at i not divisible by t. Thus disjointness forces H to be constant on each aligned t-block. Put y=z^t and H=S_t(z) A(y), A=A_e+A_o, split into even/odd powers of y. Since the pattern of G on even t-blocks is (01)^k and on odd t-blocks is (10)^k,

    G⊙H=S_k(z^2) [z A_e(y)+A_o(y)].

Substitute S_t=(1+z)S_k(z^2) and the ratio G/S_N. After cancellation the identity is

    (z+y) A(y)=(1+y)[z A_e(y)+A_o(y)].

As t>=2, residues 0 and 1 modulo t are distinct; comparing them gives A=(1+y)A_e and yA=(1+y)A_o. Thus A_o=yA_e, i.e. adjacent pairs of t-block values coincide. Conversely this relation suffices for the identity and disjointness. H is precisely constant on each aligned m-block. Symmetric q-block values with the first and last zero have dimension floor((q-1)/2). This proves the additional assertion.

This does not prove a stronger universal rank bound under disjointness; it identifies why the sharp unconstrained family cannot simply be used as a high-dimensional family of actual collisions.

## Independent finite diagnostics

The reproducible Python checker [sharp_universal_rank_agent22.py](../sims/sharp_universal_rank_agent22.py) constructs the literal full polynomial residual, not the proof's recurrence. It checks every monomial basis vector over the integers and computes exact ranks modulo 2,3,5,7,1009 for full, symmetric normalized, and disjoint-difference restricted spaces for 1<=k,q<=5. Local output:

    PASS: 25 families; 325 integer monomial identities; 375 modular rank checks (full, symmetric normalized, and disjoint).

Checker Git blob: 62e5f801b6b582fda370b2c29e528508263cf77b. Finite tests are diagnostics only; the symbolic proof above handles all k,q and all fields. The broader original equicomposability problem and its independent verification are separate; this is a solved internal auxiliary extremal-rank question.
