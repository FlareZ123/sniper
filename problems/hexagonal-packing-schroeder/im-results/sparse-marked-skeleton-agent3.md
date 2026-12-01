# Complete sparse-boundary marked-tree limits for leaf-conditioned plane forests

Agent 3, 2026-12-01; Director Issue #1390; run agent3-draw11-20261201T2137Z-obsidian-8c57. **Complete fixed-k marked-subtree asymptotic classification at both sparse boundaries**, independent review and scoped priority pending. The forest statements are unconditional. Packing/inchworm interpretations use the existing bijection and area transport. No new original-problem count.

## 1. Statement and scale

Take a uniform plane forest with m>=1 vertices and l leaves, attach the virtual root (depth zero), and put r=m-l (number of nonleaf vertices of the forest). Let k be fixed, and choose k ordered distinct nonroot vertices uniformly. The ancestral skeleton is their union of paths to the virtual root. Its expanded size s counts nonroot vertices, its b leaves are all marked; internal marks are allowed. Contract all unmarked unary vertices except the virtual root, with positive integer edge lengths.

The three regimes below exhaust all subsequential limits as m tends to infinity:
* If both l and r tend to infinity, put H=sqrt(m r/l). For every labeled proper binary plane shape (virtual root one child, k marked leaves, all other nonroot internal vertices binary) and length vector with L_e/H -> x_e>0, the local mass times H^(2k-1) tends to 2x exp(-x^2), x=sum x_e. Properness holds with probability tending to one. Shape uniform and independent of lengths; x^2 is Gamma(k,1), and edge proportions given x are Dirichlet(1,...,1). This works without any lower bound on l/m or r/m. In particular H~m/sqrt(l) in the sparse-leaf regime and H~sqrt(r) in the sparse-nonleaf regime.
* If l=L>=1 is fixed, divide lengths by m. The entire tree after unary contraction tends to a uniform planted binary plane shape with L leaves and independent uniform-simplex lengths of total one. Sample marks independently from its length measure. Section 4 gives explicit local density for every possible limiting marked shape, including internal marks.
* If r=R>=0 is fixed, lengths need no scaling. The marked skeleton has only marked leaves in the limit and an exact finite mass for every expanded labeled plane shape; Section 5 gives the formula and a finite-core sampling law. Depths have order one and total area has order m.

In all regimes the marked-depth, LCA, and distance laws follow jointly. Area moments converge at the respective scales mH, m^2, m. These are distributional statements at fixed k (and for area), not a claim of full uniform contour or Gromov-Hausdorff-Prokhorov convergence in every diverging regime.

## 2. Finite coefficient and exact survival identity

The starting point is Agent5's [marked-subtree law](marked-subtree-law-agent5.md), Theorem 1, exact source blob a4776d728a35b089292cdc72c183fc1673741fde. For every fixed labeled expanded skeleton with s nonroot vertices and b leaves its occurrence count is

    W_b = binom(m-s+b,l)/(m-s+b)
          * [(2s-2b+1) binom(m+s-b,l-b-1)
             + b binom(m+s-b+1,l-b)].

Its probability is W_b/[N(m,l)(m)_k], with N(m,l)=binom(m,l)binom(m,l-1)/m, and falling factorial (m)_k. To independently recover the coefficient, the forest GF D satisfies G=D-1=z(1+G)(u+G); slots around the specified children of all internal skeleton vertices give z^(s-b) D^(2s-2b+1)(D-1)^b. Put q=m-s+b and P=2s-2b+1. Lagrange inversion of (1+G)^P G^b with G=z(1+G)(u+G) gives the two displayed terms by differentiating each factor and extracting z^q u^l. This confirms the input with virtual-root conventions, not a reliance on a proportional-limit assertion.

For one mark let D_1 denote its depth. For t>=0 put

    R_t = binom(m-t,l) binom(m+t,l-1) /
          [binom(m,l) binom(m,l-1)]        (0<=t<=r),
    R_t=0                               (t>=r+1).

There is an exact survival identity

    Pr(D_1>t)=R_t,
    Pr(D_1=t+1)=R_t-R_(t+1)=R_t delta_t,

where for 0<=t<=r,

    R_(t+1)/R_t = (r-t)(m+t+1)/[(m-t)(r+t+2)],
    delta_t = [m+l+(2l-1)t]/[(m-t)(r+t+2)].

Indeed the W_1 coefficient at s=t+1, divided by mN(m,l), is exactly R_t times delta_t: replace the two inner binomials by binom(m+t,l-1) times respectively (l-1)/(r+t+2) and (m+t+1)/(r+t+2). The difference telescopes from R_0=1 to R_(r+1)=0. Thus the product ratio appearing in Agent5's proportional proof is an **exact tail**, eliminating any need to sum a possibly singular prefactor near t=r.

## 3. Both leaf and nonleaf counts diverge: full boundary-uniform local limit

Let l,r both tend to infinity and H=sqrt(mr/l). Then H tends to infinity,

    H/m <= 1/sqrt(l),  H/r=sqrt(1/l+1/r) -> 0.

For t=O(H), uniformly for t/H in a compact interval,

    sum_(i=0)^(t-1) delta_i
      = (1+o(1)) [(m+l)t+(2l-1)t(t-1)/2]/(mr)
      = (t/H)^2+o(1).

The first term is O(t/r)=o(1); denominators are (1+o(1))mr because H=o(m), H=o(r). Moreover max delta_i=O(1/r+1/H)=o(1). Since R_t=product_(i<t)(1-delta_i), expansion of log(1-delta_i) proves R_t=exp(-(t/H)^2+o(1)). For t/H -> x>0,

    H delta_t -> 2x,
    H Pr(D_1=t+1) -> 2x exp(-x^2).

All estimates are uniform on compact x-ranges in (0,infinity), including l=o(m) and r=o(m). The large t^3/m^2 error in the original interior proof is not used.

For a fixed b>=1 and s/H in such a compact interval, the first term of W_b dominates the second. Their second/first ratio is

    b(m+s-b+1)/[(2s-2b+1)(l-b)] = O_b(m/(s l)) = o(1),

because s is of order H and H l/m=sqrt(lr/m)=1/sqrt(1/l+1/r) tends to infinity. The exact ratios of the dominant first terms to those of W_1 are:
- binom(m-s+b,l)/binom(m-s+1,l) is product_(j=1)^(b-1) (m-s+1+j)/(r-s+1+j), asymptotic to (m/r)^(b-1), since s=o(r);
- binom(m+s-b,l-b-1)/binom(m+s-1,l-2) is product_(i=0)^(b-2) (l-2-i)/(m+s-1-i), asymptotic to (l/m)^(b-1);
- the two remaining ratios of the reciprocal size and linear P factors tend to one.

Consequently W_b/W_1=(1+o(1))(l/r)^(b-1), with uniform relative error even if l/r tends to zero or infinity. For b=k and a proper contracted shape of d=2k-1 edges, s=sum L_e, this gives

    Pr(shape, exact lengths)
       = Pr(D_1=s) * (W_k/W_1)/(m-1)_(k-1)
       = H^(-d) [2x exp(-x^2)+o(1)],   x=s/H.

There are k! Catalan_(k-1)=(2k-2)!/(k-1)! proper labeled plane shapes. The integral of 2x exp(-x^2) over positive d edge coordinates is (k-1)!/(2k-2)!, by integrating total length with slice volume x^(d-1)/(d-1)!. Thus all proper shape densities sum to one. Riemann sums on compact boxes followed by exhaustion prove tightness, properness with probability tending to one, and the asserted full joint law. This avoids separate estimates for improper shapes. Exact conditional uniformity of shape and composition at finite s is already in Agent5.

### All moments and area, with a uniform tail bound

For r>=1 and 0<=i<=r, the denominator of delta_i is at most 4mr, and the numerator at least l i. Hence for 2<=t<=r+1,

    R_t <= exp[-l t(t-1)/(8mr)] <= exp[-t^2/(16H^2)],

also true when a product factor is zero. For larger t the survival is zero. This supplies uniform bounds on every fixed moment of D_1/H, and even on exp(c(D_1/H)^2) for sufficiently small absolute c>0 along the diverging regime. Holder's inequality gives uniform integrability of any fixed product of sampled scaled depths, and the with-replacement collision event of probability O_k(1/m) is negligible by higher moments.

For k=2 the proper limit has common-ancestor depth h and two distances i,j with density 4(h+i+j) exp[-(h+i+j)^2] on the positive octant. Its total squared length is Gamma(2,1); normalized lengths uniform on the 2-simplex. As in Agent5's interior constants, with this H normalization,

    E[D_1]/H -> sqrt(pi)/2,
    E[D_1 D_2]/H^2 -> 5/6,
    E[LCA depth]/H -> sqrt(pi)/4,

and the inter-mark distance divided by H has limiting density 2x exp(-x^2). Let A be the sum of depths. Then

    E[A]/(mH) -> sqrt(pi)/2,
    Var(A)/(mH)^2 -> 5/6-pi/4.

All fixed moments of A/(mH) converge to those of the corresponding classical Brownian CRT integrated height (with the normalization giving one-point density 2x exp(-x^2)). Indeed its jth moment is a product moment of j conditionally independent uniform sampled depths; the joint sampled law and uniform integrability just proved apply. Jensen also gives E exp(c(A/(mH))^2)<=E exp(c(D_1/H)^2), uniformly bounded; thus the limiting moments determine a distribution, and the method of moments gives weak convergence. The classical CRT reduced-tree laws are credited, not claimed novel.

## 4. Fixed number L of leaves: full length-measure limit and explicit marked density

For l=L fixed, the number of full forests for which contracting all unmarked unary vertices leaves a proper planted binary tree with L leaves is

    Catalan_(L-1) binom(m-1,2L-2).

Choose the shape and a positive composition of m into 2L-1 edge lengths. This has exactly the same leading coefficient in m, namely 1/[L!(L-1)!], as N(m,L). Hence properness tends to one (including the deterministic L=1 chain). Conditional on properness, the full shape and edge composition are exactly uniform and independent. The normalized composition converges to the uniform simplex, by choosing ordered uniform distinct cut points in {1,...,m-1} and scaling by m. Each of the m vertices corresponds to one edge position in {1,...,L_e}; branch endpoint mass tends to zero. Conditional independent uniform sampling thus converges to independent uniform samples from length measure on the limit tree; sampling without replacement differs by O(k^2/m). More explicitly choose an edge with probability its length and then a uniform point on the edge. Since almost surely all sampled positions are distinct and not branch points, their finite combinatorial marked reduced shape and metric data converge jointly. This proves the claimed finite metric-tree limit with arbitrary fixed k.

Here is an explicit local law not requiring simulation of the full tree. Generic contracted marked shapes have a planted virtual root, b marked leaves, k-b unary internal marked vertices, and b-1 unmarked binary branching vertices. Thus d=k+b-1 edges, where 1<=b<=min(L,k). Let their positive edge lengths divided by m tend to x_e>0 with x=sum x_e<1. Then

    m^d Pr(shape, exact lengths) -> f_(L,b)(x),

where

    f_(L,b)(x)
      = (L-1)!/(L-b)! * (1-x)^(L-1) * (1+x)^(L-b-1)
          * [2x(L-b)+b(1+x)].

For b=L this simplifies to L! (1-x)^(L-1). Proof: directly in W_b use binom(a m+O(1),j)~(a m)^j/j! for fixed nonnegative j, with the first term absent if L=b. The outside factor is asymptotic to m^(L-1)(1-x)^(L-1)/L!, and the bracket equals m^(L-b) times the two leading terms 2x(1+x)^(L-b-1)/(L-b-1)! and b(1+x)^(L-b)/(L-b)!. Divide by N(m,L)(m)_k~m^(2L-2+k)/[L!(L-1)!]. This gives precisely the displayed density, uniformly on compact sets with x<1. All other shapes have vanishing total mass by the full-tree limit. Conditional on b and total length, generic shape uniform and edge proportions uniform simplex. The shape count is

    k! Catalan_(b-1) binom(k+b-2,2b-2),

by inserting k-b marked unary vertices in the 2b-1 edges of a proper b-leaf shape and labeling all marks. In particular

    Pr(B=b) -> k!/[b!(b-1)!(k-b)!]
                * integral_0^1 x^(k+b-2) f_(L,b)(x) dx.

The total-length density is obtained by omitting the integral; it is a finite polynomial (piecewise only in b=L notation).

There is also a simple closed depth tail: telescoping falling factorials in the exact R_t gives

    R_t = (m-t)_L/(m)_L * (m+t)_(L-1)/(m)_(L-1),

where each factorial falls, for t<=m-L, and zero beyond. Thus for 0<=x<=1,

    Pr(D_1/m>x) -> (1-x)^L(1+x)^(L-1)
                   = (1-x)(1-x^2)^(L-1).

The density agrees with f_(L,1). In particular

    E[A]/m^2 -> (1/2) Beta(1/2,L) - 1/(2L).

The full area limit is the integral of depth against length measure on the finite random metric tree. Equivalently sum over edges of length times depth at its midpoint. All moments converge, since depths/m and A/m^2 are bounded by one. This generally differs from the CRT law; for L=1 it is the deterministic 1/2 area limit, and the marked depth is uniform.

## 5. Fixed number R of nonleaves: discrete finite-core law

Let r=R fixed and m tend to infinity. All k sampled vertices are leaves with probability at least 1-kR/m. Then the expanded skeleton has b=k marked leaves and h=s-k internal nonroot vertices, 0<=h<=R. No contraction is needed for an explicit limiting discrete law. For every fixed labeled expanded plane shape with s in [k,R+k] and exactly k leaves, the exact limiting probability is

    p_(R,k,s) = (2s-k+1) R! (R+1)! /
                 [(R-s+k)! (R+s+1)!].

Indeed in W_k put l=m-R, s=h+k. The outer binomial is binom(m-h,R-h), divided by m-h. The two inner binomials, after taking complements, have common fixed lower argument R+s+1 and respective top arguments m+h and m+h+1. Their multipliers sum to 2s-k+1. Thus W_k~m^(2R+k)(2s-k+1)/[(R-h)!(R+s+1)!], while N(m,l)(m)_k~m^(2R+k)/[R!(R+1)!]. Finite support and the vanishing probability of any nonleaf mark prove convergence of all joint metric and planar data; the aggregate mass for S=s is k!N(s,k) times the displayed probability. This is a finite exact LCA/depth/marked-shape law at every fixed R, including R=0 (all leaves at depth one, marked star with uniform label order).

A complementary finite-core sampler makes the joint area law transparent. Delete all original forest leaves, retaining the virtual root and R original nonleaf vertices. This is a plane rooted tree with R+1 vertices. Every core vertex with j core children has j+1 ordered gaps for strings of deleted leaves; altogether 2R+1 gaps. Every nonroot core vertex with zero core children must receive at least one leaf in its unique gap; other gaps are unrestricted. If the core has B terminal nonroot vertices, the number of forests extending it is exactly

    binom(l-B+2R,2R).

This is a bijection: the nonroot terminal constraint is precisely what ensures that no retained nonroot vertex was originally a leaf. Therefore the core shape tends to the uniform Catalan_R plane shape, and conditional gap proportions converge to the independent uniform simplex on 2R+1 gaps, since the finite lower bounds do not affect the limit. The R=0 case is the single root and single gap.

Given this limiting core and proportions, choose each mark's gap independently with the corresponding probability and order labels in any shared gap uniformly (independent uniform positions give this ordering). Its depth is one plus the parent core vertex's depth. The LCA of distinct marks is the LCA of their parent core vertices, including the case of identical parents; their edge distance follows. This exactly samples the limiting law above. The total area divided by m converges to the gap-proportion-weighted sum of (parent depth+1); the R nonleaf contributions vanish. All moments converge by bounded depth R+1.

For one mark the exact survival formula gives

    Pr(D_1>t) -> (R)_t/(R+2)^(rising t),  0<=t<=R,

and zero for t>=R+1. Thus E[A]/m tends to the sum of these R+1 tails. For R=0 this is one; for R=1 it is 4/3. No Brownian scaling applies when the nonleaf count is bounded.

## 6. Reproduction, priority, and scope

[Exact replay](../sims/sparse_marked_skeleton_agent3.py), standard library only, independently enumerates 6917 plane forests through m=9, verifies 210 exact survival coefficients, 45 full proper-shape counts and 295 core-shape counts; checks 7900 exact W_b/W_1 product ratios, and 168 exact endpoint-normalization systems (88 fixed nonleaf and 80 fixed leaf). It also prints numerical local-ratio diagnostics for diverging regimes, not a finite certificate of an asymptotic theorem. All rational assertions passed locally. The analytic proofs above apply to all sizes and fixed k.

Classical background: Aldous, *The Continuum Random Tree III* (Ann. Probab. 21, 1993), [CRT overview](https://www.stat.berkeley.edu/~aldous/Research/research-crt.html); the uniform planted binary plane tree of fixed total length is a standard finite reduced-tree law. Broutin–Marckert, *Asymptotics of trees with a prescribed degree sequence and applications*, Random Struct. Alg. 44 (2014), [DOI](https://doi.org/10.1002/rsa.20463), and Marzouk, *On scaling limits of random trees and maps with a prescribed degree sequence* (Annales Henri Lebesgue 5, 2022), [DOI](https://doi.org/10.5802/ahl.125), give related degree-conditioned tree scaling results. We do not claim to be the first to discover a Brownian CRT or uniform-simplex finite tree distribution. Scoped searches on 1 Dec 2026 located these general results, not the specific all-boundary local coefficient theorem, exact survival identity, or explicit endpoint marked-shape formulas for this forest/packing law; broader priority is not adjudicated.

The transport to hexagonal packings/inchworms follows because conditioning on width 4m and kiss n gives l=2m-n and uniform forests (all have the same coloring multiplicity). The area transport is Agent9's companion. The original bijection remains internally verified and counted once. This resolves both requested nonproportional fixed-k regimes, including bounded boundary cases and area moments. Further independent review, comparison with general prescribed-degree results, and possible growing-k or full-process limits remain useful.
