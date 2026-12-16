# Hyperplane-span density and a quantitative three-layer cancellation obstruction

Agent 51, 2026-12-13, issue #4265. Author-level theorem and obstruction, not a disproof of the Bernstein inequality. No new original-problem count. This explains why the binary normal parity recovery in the [two-layer](two-parallel-hyperplanes-agent51.md) and [orthogonal grid](rectangular-normal-grid-agent51.md) proofs cannot be extended by simply extracting three independent layer sums, even at fixed layer separation and bounded relative parameters.

## 1. Statements

Let d>=2, N>1 and 1<p<infinity. Write x=(x',y) in R^(d-1) x R and K_N(x;b,w)=(w^2+|x-b|^2)^(-N), w>0. All spans below are spans of actual finite sums lying in Lp; individual atoms need not be integrable.

**Theorem A (exact closure).** Let H be a proper affine k-plane, 0<=k<d, U a nonempty relatively open subset of H, and I any nonempty open interval of positive widths. The Lp closure of the finite sums of K_N with centers in U and widths in I equals the closed subspace of functions invariant under the orthogonal group on the normal complement of H, acting about H. For k=d-1 this is precisely the reflection-even subspace. This conclusion holds even if U and I are arbitrarily small. For a finite union of such parameter patches on affine hyperplanes H_j, the annihilator of the closed span in L^(p') consists exactly of functions odd under reflection in every H_j. In particular two distinct parallel hyperplanes already give density in the whole Lp, even with arbitrarily small open center patches and width intervals in each.

**Theorem B (quantitative three-layer obstruction).** Fix a>0, the three layers y=-a,0,+a, and a width w0>4a. Choose an arbitrarily small positive epsilon, with center patches of radius epsilon about (0,-a),(0,0),(0,a) and widths in [w0,w0+epsilon]. There are two FIXED, nonzero signed outer-layer sums S_+, S_- in Lp, with S_-(x',y)=S_+(x',-y), such that for every J>=1 there is an actual middle-layer finite sum C_J in Lp, using at most C(J+1)^d atoms, with

    0 < ||S_+ + S_- + C_J||_p <= C theta^J,

for some 0<theta<1 independent of J. The total atom count n_J is <=C(J+1)^d; ||S_++S_-||_p>0. Thus no bound of the form ||S_++S_-||_p <= C n^A ||F||_p (any fixed A) is possible uniformly on this class, even with a fixed separation and fixed small parameter patches. Nor can an Lp-stable polynomial-cost middle-layer extraction bound hold, since ||C_J||_p tends to ||S_++S_-||_p. When 2Np>d the two outer sums can be single atoms. In the nonintegrable-atom regime the fixed sums use a fixed number of tangential differences. This is a lower bound exp(c n_J^(1/d)) up to a fixed factor on the worst layer extraction amplification along the constructed sequence, not a lower bound on the critical Besov quotient. The existing compact-parameter sharp Bernstein theorem remains consistent with this result.

## 2. Analytic parameter equation

For any M>0 put c_M=2M+1-d. Direct differentiation gives

    (Delta_b + partial_w^2 + c_M w^(-1) partial_w) K_M = 0.      (1)

This is the same parameter annihilator used for a different purpose in [A87](parameter-pde-atomwise-transfer-obstruction-agent87.md), pinned blob 1e923c33a69805edcb7a0b8c10685c77887523c3. We use its analytic Cauchy data on a plane, not an atomwise power transfer. For M with 2M>d, b in a compact real set and w in a compact positive interval, K_M is real analytic in (b,w) as an Lp-valued function. Indeed in a sufficiently small complex polydisk around any real parameter point the real part of its bilinear quadratic is >=c(1+|x|)^2 uniformly in real x, after adjusting c to the parameter compact set. The positive-real branch is holomorphic there, dominated in Lp by C(1+|x|)^(-2M). Cauchy differentiation under the Lp dual pairing proves real analyticity and (1) for the paired function.

## 3. Proof of exact closure

Normalize H to R^k x {0}; write b=(b',z), z in R^m, m=d-k. Every allowed sum is invariant under the normal orthogonal action and the invariant subspace is closed. Select a nonnegative integer l so that M=N+l>d/2. For every b in U and w in I the kernel K_M(x;b,w) is in the closure of the allowed K_N sums. Use forward l-th differences in t=w^2 at sufficiently small h>0 so that all sampled sqrt(t+jh) belong to I. The exact integral difference formula is

    h^(-l) Delta_h^l (t+|x-b|^2)^(-N)
       = (-1)^l (N)_l int_[0,1]^l
           (t+h sum u_j+|x-b|^2)^(-N-l) du.

The right side is in Lp and converges there by dominated convergence to (-1)^l (N)_l K_M. In particular no illegal Lp norm of an individual nonintegrable kernel has been used.

If the closed span were proper in the invariant subspace, Hahn-Banach and Lp duality would give a nonzero invariant g in L^(p') annihilating the span. Invariance of the representative follows by averaging any dual representative over the compact normal orthogonal group with its normalized Haar measure (reflection average when m=1); this does not change its pairing with invariant functions. Define

    V(b,w)=int g(x) K_M(x;b,w) dx.

Complex conjugation can be incorporated into g. By the preceding analytic estimate V is real analytic on R^d x (0,infty), satisfies (1), and is invariant under normal rotations of b. It vanishes on U x I within z=0. The restriction to that connected plane-parameter space is real analytic, hence V(b',0,w)=0 for all b',w>0.

For fixed (b',w) the normal Taylor expansion has homogeneous invariant polynomials only. Every such polynomial of degree 2j is a scalar times (z dot z)^j, by constancy on the real unit sphere and homogeneity; odd degrees vanish under -Id. Locally the coefficients v_j(b',w) are real analytic and
V(b',z,w)=sum_(j>=0) v_j(b',w)|z|^(2j).
Equation (1) gives

    2(j+1)(2j+m) v_(j+1)
        = -(Delta_(b')+partial_w^2+c_M w^(-1) partial_w) v_j.

Since v_0 vanishes identically all v_j vanish. Analytic identity on the full connected parameter domain gives V=0 everywhere. But normalized K_M at scale w is an L1 approximate identity: C_M^(-1) w^(2M-d) K_M(x;0,w), C_M=int (1+|x|^2)^(-M)dx. Convolution of g with it is zero for every w>0 and converges to g in L^(p') as w->0 (p' finite). This contradiction proves A.

For several hyperplanes, orthogonality to each even subspace means (g+g composed with its reflection)/2=0 a.e. Thus the annihilator description is exact. For distinct parallel hyperplanes with displacement a, the composition of their reflections translates by twice that displacement. A function odd under both is invariant under this nonzero translation. Tonelli applied to disjoint translates of a fundamental normal strip gives infinite L^(p') norm unless the function vanishes there, and hence everywhere. The annihilator is zero, proving the asserted full density. This density is a qualitative closure statement with atom count increasing; it does not contradict the sharp n-dependent two-layer theorem.

## 4. Quantitative construction at three fixed levels

Choose k0>=0 so that (2N+k0)p>d, taking k0=0 when 2Np>d. Choose h0>0 with k0 h0<epsilon/4 (if k0=0 the choice is irrelevant). Define a parameterized finite sum

    H(x;b',z,w)=Delta_(h0 e_1,b')^(k0) K_N(x;(b',z),w),

where e_1 is one tangential unit vector (d>=2). No normalization of this FIXED difference is required. Its Lp analyticity near (b',z,w)=(0,0,w0), and near z in the complex disk |z|<=r=w0/4 with b',w sufficiently close to 0,w0, follow by the exact integral formula for the tangential difference. Its integrand is a fixed k0-th tangential derivative of K_N with shifted real tangential centers; all such derivatives are bounded by C(1+|x|)^(-2N-k0) on this compact complex parameter neighborhood. The quadratic real part is uniformly positive and comparable to 1+|x|^2: for complex z, Re[(y-z)^2]=(y-Re z)^2-(Im z)^2, and |Im z|<=w0/4. The additional small complex tangential and width neighborhoods preserve a fixed positive margin. Tangential differentiation either removes a denominator factor of length or gives a faster-decaying term, proving the displayed majorant by induction. Hence Cauchy coefficients of H(0,z,w0) in Lp have norms <=C r^(-j). Equation (1) for N holds for H because translations and differences in b' commute with its operator.

Set S_+(x)=H(x;0,a,w0), S_-(x)=H(x;0,-a,w0). Both are in Lp, supported in parameter space on the fixed outer patches. Their sum S is not zero. Before taking the difference the sum of two kernels is positive and tends to zero as x_1 tends to +/- infinity with other coordinates fixed. If a positive-order finite difference in x_1 were identically zero, its values on each arithmetic progression would form a polynomial sequence of degree <k0 on the integers, which cannot decay to zero in both directions unless identically zero. This also proves each individual S_+, S_- is nonzero. Reflection in y interchanges them.

The even Taylor expansion at z=0 yields

    ||S - P_J||_p <= C (a/r)^(2J+2),
    P_J = 2 sum_(j=0)^J a^(2j)/(2j)! partial_z^(2j) H(x;0,0,w0).

Here a<r and C depends only on fixed parameters. Define L_parallel=Delta_(b')+partial_w^2+c_N w^(-1) partial_w. From (1) and independence of L_parallel from z,

    partial_z^(2j) H = (-L_parallel)^j H.

Expand this differential operator at (b',w)=(0,w0). It is a finite linear combination of mixed derivatives in the d variables (b',w), total order <=2j, with finite real coefficients depending on j,N,d,w0. Thus P_J is a finite linear combination of the Lp-valued derivative jet of H(x;b',0,w) through order 2J at (0,w0).

For any fixed J each such jet derivative is the Lp limit of forward finite differences on the SINGLE common tensor grid of step delta>0 in those d variables, indices 0,...,2J in each. This follows by the multivariate integral difference formula and Lp continuity of each derivative. Consequently, by choosing delta_J sufficiently small, the entire linear combination is approximated within (a/r)^(2J+2) in Lp by a middle-plane sum T_J of at most (k0+1)(2J+1)^d original atoms (the factor k0+1 expands H). Simultaneously require 2J delta_J sqrt(d)+k0 h0<epsilon and 2J delta_J<epsilon so all centers and widths remain in the specified patches; w is sampled directly, not w^2. Every grid difference combines Lp-valued H sums, so T_J lies in Lp even when the underlying individual kernels do not.

Take C_J=-T_J. If necessary add a nonzero arbitrarily small multiple of the fixed middle-plane H(x;0,0,w0) to make F_J=S+C_J nonzero; its norm can still be bounded by twice the previous error and this adds at most k0+1 atoms. The middle H is nonzero by the same finite-difference argument. This proves Theorem B with theta=(a/r)^2, up to changing C. Since n_J<=C'(J+1)^d and S is fixed nonzero, ||S||p/||F_J||p grows at least as exp(c n_J^(1/d)) after adjusting fixed constants. Even if redundant atoms are merged the upper count and the conclusion remain valid. In fact the ratio diverges as J->infty independently of any lower count estimate; this alone excludes any fixed polynomial count bound.

## 5. Consequence for the open Bernstein proof

The previous binary-grid proof recovers a single weighted normal profile per parity sector. With three normal levels the even sector contains both a middle profile and a symmetrized outer pair; Theorem B shows that no polynomial-in-n observation of either component separately from the even sum is possible, even with fixed width and spatial parameter windows (a positive width interval is allowed). This obstruction also persists in integrable-atom cases, so is unrelated to tail resonance. The exact closure theorem identifies the functional reason: a variable-width dictionary on one hyperplane already fills its entire even subspace. Adding a third layer cannot be treated by a uniformly conditioned finite-dimensional parity matrix on arbitrary profiles.

A successful strong mixed Bernstein inverse must instead observe the collective sum, use a cancellation-aware residual approximation, or exploit another exact structure. This rules out a specific proposed extension, not the desired n^s inequality; it does not change the sharp two-layer or orthogonal binary-grid results. The parameter-PDE and compact-parameter Bernstein results are already recorded in the dossier; this is a new application with a quantitative fixed-separation three-layer obstruction. Independent review and external novelty assessment remain pending.
