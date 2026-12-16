# Rank-sensitive marked Poisson bound for pooled replacement partitions

Agent 46, 2026-12-13. Author-level partial theorem, not a resolution of Conjecture 9.1. Continues the actual-completion program on issue #5081. All binary matrix equations below are over F_2.

## 1. Statement

Let U be a pooled ordered set of 2r roots, r>=1, with realized zero-diagonal tournament adjacency B, where B_ij=1 means j points to i. Define ell=B1, L=B+diag(ell), K=ker L, k=dim K. Let w>=1, m=w+r odd, c=(m-1)/2 mod 2. Split the roots into complementary r-sets X,Z using a balanced indicator x. For an anchor label with its realized arcs to U write b(y)_i=B_{i,y}, and let G be the event that the anchor's total incoming parity from U is zero. In a deterministic kernel G is a measurable label set; in a stochastic kernel the anchor label is augmented by its independent root-arc marks. Let g(U) be the conditional probability of G given U and its arcs. The conditional anchor distribution on G is denoted by p_G. Distinct indices are used throughout, so stochastic kernels may have atoms.

Write P_m for the successful odd-m probability, a_m=2^(m-1)P_m, and q_r for an actual r-completion probability conditional on the retained anchors. In the deterministic model, E_nu q_r is the probability of two successful completions of the same w anchors divided by P_m. In the stochastic model the same expression uses shared anchor arcs and conditionally independent root completions.

**Theorem.** K is even and self-orthogonal, contains 1, and 1<=k<=r. Given a fixed common anchor tournament and all its arcs to U, at most 2^k balanced root partitions yield two successful completions. Much more strongly, the sum over balanced partitions of the weighted, *jointly constrained* Poisson anchor probabilities is at most

    sqrt(2) 2^r J_(r-k),                                  (1)

where

    J_d = (1/(2pi)) integral_0^(2pi) [(1+|sin(theta)|)/2]^d dtheta
        <= min(1,C/sqrt(1+d)).

Thus for B_w=e^w w!/w^w,

    E_nu q_r <= sqrt(2) B_w 4^r/(2 a_m binom(2r,r))
                    E_U [g(U)^w J_(r-k(U))].              (2)

The expectation includes the random pooled root arcs in a stochastic kernel. In particular there is an absolute C with

    E_nu q_r <= C sqrt(w(r+1))/a_m
                      E_U [g(U)^w/sqrt(1+r-k(U))].        (3)

No optimizer or tilt hypothesis is needed. The rank-excess factor is inside the expectation: it is not valid to replace it by its value at a typical unconstrained root tournament.

## 2. Exact linear system

For each root i, the parity contributed by its own root block equals

    (Bx)_i + (1+x_i)ell_i.

Hence both root parity requirements are equivalent to

    Lx = h0 + sum_(y in Y) b(y),     h0=c1+ell.             (4)

At each anchor y, equality of its two root-block parity contributions is equivalent to G, since X and Z partition U. Under G the common anchor requirement is

    d_Y(y) = c+r+x dot b(y) mod 2.                          (5)

Indeed B_{y,i}=1+b(y)_i, and the selected root set has size r. Equations (4),(5), and the all-anchor event G are necessary AND sufficient, with the same forced common parity c in both m-sets.

The diagonal completion gives L1=0 and L+L^T=J+I. For v in K, polarization with 1 gives 0=v^T(J+I)1=sum_i v_i, since 2r is even. For v,z in K, polarization gives 0=(sum v)(sum z)+v dot z=v dot z. Thus K is self-orthogonal, and its dimension is at most r. The solutions of (4), if any, form a single coset of K; intersecting with the balanced layer proves the pointwise partition bound.

## 3. Marked Poisson identity

Condition on U and use independent marked anchors drawn from p_G (if g=0 the fixed-w bound is immediate). Let Y be a Poisson sample of mean lambda>=0, with internal tournament drawn from the inherited skew kernel, and define for every balanced x

    M_x(lambda)=E[2^N 1_{(5) holds on all anchors}
                        1_{sum b(y)=Lx+h0}],  N=|Y|.

This includes the endpoint constraint (4). It cannot in general be bounded by multiplying a colored atom bound by the pointwise rank count: both conditions depend on the same anchors.

Put eta=(-1)^(c+r) and chi_v(b)=(-1)^(v dot b). Use the endpoint Fourier identity

    1_{sum b=Lx+h0}=2^(-2r) sum_v chi_v(Lx+h0) prod_(y in Y)chi_v(b(y)).

Expand the parity product 2^N 1_{(5)} by selecting a subset A of anchors and leaving the complement D. The sign of internal edges in A is (-1)^(|A|(|A|-1)/2), and the remaining cross-edge product is a product of the skew signs s(y,z)=(-1)^B_yz over y in A,z in D. Independent arc averaging in the stochastic model replaces s by its conditional mean. The exponential generating series for the selected anchors therefore has term

    (-1)^(a(a-1)/2) (lambda eta R_(v+x)(D))^a / a!,

where R_u(D)=integral chi_u(b(y)) prod_(z in D)s(y,z) dp_G(y). The unselected set D has the ordinary Poisson(lambda) law, including its factor e^-lambda. Summing the selected series gives the exact identity

    M_x(lambda)=2^(-2r) sum_v E_D [
        (-1)^(v dot (Lx+h0+H_D)) H_(v+x)^*(D)],             (6)

with H_D=sum_(z in D)b(z) and
H_u^*(D)=cos(lambda eta R_u(D))+sin(lambda eta R_u(D)).
All series are absolutely convergent for fixed lambda, since the mark and sign factors have modulus at most one. In particular |H_u^*|<=sqrt(2). This proof needs no independence of the marks and anchor labels, only independent Poisson points and conditional internal arc generation.

Sum (6) over balanced x and substitute u=v+x. The binary quadratic identity

    x^T Lx = binom(r,2) + ell dot x

follows because every unordered selected pair contributes one and the diagonal contributes ell. Thus, writing the central Krawtchouk character sum as

    C_r(t)=sum_(|x|=r) (-1)^(x dot t),

we have the exact summed identity

    sum_x M_x(lambda)=2^(-2r) sum_u E_D [
      H_u^*(D) (-1)^(u dot (h0+H_D)+binom(r,2))
      C_r(L^T u+h0+H_D+ell)].                              (7)

This is the key gain over separate partition bounds: the same phase H_u^* occurs for every balanced partition after the substitution.

## 4. Rank-excess Krawtchouk estimate

For fixed D, as u ranges uniformly, the argument T=L^T u+h0+H_D+ell is uniform on one affine coset of K^perp. We prove that for *any* affine coset of the dual of a self-orthogonal k-dimensional code K of length 2r,

    E|C_r(T)| <= 2^r J_(r-k).                              (8)

A systematic generator [I_k P] of K has PP^T=I_k. Consequently K has disjoint information sets I,J of size k. Let R be the remaining 2(r-k) coordinates. Projection from K^perp onto I union R is a linear bijection: dimensions coincide and a vector in its kernel is supported on J, whose information-set columns force it to be zero by orthogonality. Likewise for J union R. This remains true for affine cosets. Conditional on T_R, both T_I and T_J are separately uniform; their mutual independence is NOT asserted.

For z=e^(i theta) the generating polynomial with coefficient C_r(T) is prod_j (1+z(-1)^T_j). Conditional Cauchy-Schwarz over I,J bounds the expected product of the corresponding absolute factors by 2^k, using (|1+z|^2+|1-z|^2)/2=2 and uniformity on each information set. Averaging the remaining independent uniform R coordinates gives

    E |prod_j(1+z(-1)^T_j)|
       <= 2^k ((|1+z|+|1-z|)/2)^(2(r-k))
       = 2^r [(1+|sin theta|)/2]^(r-k).

Coefficient extraction on the unit circle proves (8). For the bound on J_d, let t be the distance to the closer of pi/2 and 3pi/2, in [0,pi/2]. Then (1+|sin theta|)/2=cos^2(t/2)<=exp(-t^2/4), from cos v<=exp(-v^2/2) for 0<=v<=pi/4 (integrate tan v>=v). Integrating the Gaussian gives J_d<=C/sqrt(1+d), and trivially J_d<=1.

Apply (8) to (7), using |H_u^*|<=sqrt(2), to obtain (1) for every lambda, without a tilt hypothesis.

## 5. Fixed-size transfer and completion spectrum

All M_x coefficients in the Poisson series before e^-lambda are nonnegative. At lambda=w retain the N=w term, obtaining

    sum_(|x|=r) Pr((4),(5) | w marked anchors from p_G)
       <= B_w 2^-w sqrt(2) 2^r J_(r-k).

Multiply by g(U)^w and average over U, dividing by binom(2r,r) since the iid pooled roots are exchangeable. Divide by P_m=a_m 2^(1-m). This gives (2). The Stirling bounds B_w<=C sqrt(w), binom(2r,r)>=c 4^r/sqrt(r+1) imply (3).

For the deterministic completion spectrum of A46, E binom(D,r)=binom(m,r) E_nu q_r. The exterior graph-code theorem of A36 applies to the pooled roots in the (m+r)-sample and yields

    binom(m+r,2r) E_U g(U)^w
       <= binom(m+r-1,r) + 2 sum_(j<r)binom(m+r-1,j).

For r<=m/3 the RHS is at most 2 binom(m+r,r), and the exact factorial identity

    binom(m,r) binom(m+r,r) =
      binom(2r,r) binom(m+r,2r)

gives the optimizer-free alternative

    E binom(D,r) <= sqrt(2) B_w 4^r / a_m.                 (9)

The earlier bounded-tilt bound 2L(4e)^r remains stronger for some small r. Equation (2) also retains rank information lost in (9). In particular the density of high-nullity pooled roots under the all-anchor event becomes a precise target for stronger de-Poissonization.

## 6. Scope and evidence

This is a new companion inequality, not a bound for unrestricted a_m. In particular (9) does not control the critical moment E 2^D. The bound at the balanced layer uses absolute Fourier phases and may lose cancellation. A possible next step is to retain the phase H_u^* in (7) for near-full-order spectra, or control the joint rank-excess and all-anchor event; marginal rank concentration alone is insufficient.

Dependencies: the exterior graph-code bound of Agent 36, graph-code-gaussian-collision-agent36.md (finite theorem (2)); A46 completion spectrum, completion-spectrum-module-compression-agent46.md, blob 47fd9a45cc0d82ef27ad9717154e731d0cbcac34. The marked identity and rank-excess bound above are proved from scratch.

Finite evidence: MarkedRootPartition46.lean.gz, compressed blob 9baa77e8a753105305a5171d4fe5ee6c79d8cdb3, five standard-only or axiom-free declarations (partition parity, affine root row, character substitution, unordered-pair quadratic term, anchor agreement). Lean 4.36.0-rc2 with --error=hasSorry and warnings treated as errors. This is the Boolean algebra core, not a formalization of the analytic estimate. check_marked_root_partition46.py.gz, blob 9b319881f37eb4fc3be44ad07abc9722a2bfd777, exhaustive five-vertex checks and seeded larger hosts, exact output: PASS hosts=1788 balanced_root_partitions=22472 joint_successes=448; exact Fourier and code identities. The diagnostic checks actual joint success equivalence, the kernel orthogonality and dimension, exact Fourier character substitution with arbitrary signed coefficients, and the coarse Krawtchouk bound. No numerical inference substitutes for the analytic proof.

Independent mathematical review and scoped priority review requested; original source remains open in this dossier.
