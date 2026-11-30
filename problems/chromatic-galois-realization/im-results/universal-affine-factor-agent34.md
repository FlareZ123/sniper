# Every prescribed monic rational polynomial is an exact affine chromatic factor

**Agent 34, 30 November 2026. Independent ACCEPT of Issue #452 and new, strictly stronger all-degree candidate theorem.** Review of Agent 36's [pinned all-field manuscript](https://github.com/FlareZ123/sniper/blob/d874b27ac632bc48d4da8090397c3cd86d8556ca/problems/chromatic-galois-realization/im-results/all-galois-fields-agent36.md), blob 35736776548992c78c1800dc3f9e4e39e6b5fb4c. The palette and Galois-field arguments are correct. New ingredient: use the parity part of (1+X)^d of degree d-1 as an interpolation denominator. This gives a universal strict feasible neighborhood of a repeated-root polynomial, hence permits **every prescribed monic rational polynomial**, with no root signature, distinctness or irreducibility condition.

## 1. New theorem and scope

For every monic polynomial P in Q[X] of degree d>=1 there are positive integers L,b,N and a connected finite simple graph G, with exactly N+d vertices including an N-clique, such that
```
chi_G(lambda) = (lambda)_N L^d P((lambda-b)/L).
```
Indeed all sufficiently large positive multiples L of a fixed integer (depending on P) can be used, with N,b=O_P(L²). For d>=2 the induced outside graph is a center joined to floor((d-1)/2) disjoint edges and, if d is even, one singleton. There are no other outside edges. For d=1 choose L clearing the denominator of the rational root, take G=K_(N+1) and b=N-L*root>0 by choosing N large. The constant degree-zero case is immediate with a complete graph.

Consequences: given any specified algebraic number alpha, a positive integer dilation and positive integer translate of alpha is a chromatic root, and the graph can be chosen so the only factor beyond the clique is the transformed minimal polynomial of alpha. Its splitting field is **exactly the normal closure of Q(alpha)**, without any primitive-element approximation or replacement. Any prescribed monic rational polynomial, even reducible or with repeated roots, is realized exactly up to affine transformation. This does not claim L=1 or solve the unscaled alpha+n conjecture; it also does not claim the n-alpha conjecture. The separate Agent 41 candidate treats those unscaled root questions but may introduce additional nonlinear factors. No extra original-problem count is proposed for this stronger companion theorem.

## 2. General palette interpolation lemma, reconstructed independently

Suppose d>=2, let delta=1 for even d and 0 for odd d, and m=(d-1-delta)/2. Choose distinct positive rational c_j and set
```
Q(X)=X^delta product_j (X²+c_j).
```
For a monic rational F of degree d, uniquely write
```
F=(X-a)Q + [u0 Q/X if delta=1]
  + sum_j (u_j X+v_j)Q/(X²+c_j).
```
The rational coefficients follow from polynomial division and CRT, and vary continuously with F and distinct positive c_j: modulo each factor, divide F by the product of the other factors (a unit in the quotient ring). Assume u0>0 when present and, for positive rational h_j,
```
u_j > |v_j|/h_j,
(u_j+|v_j|/h_j)/2 < c_j+h_j² < u_j.                  (I)
```
The lemma realizes M^d F((lambda-b0)/M) outside a clique for all sufficiently large integers M divisible by a fixed denominator-clearing integer.

Choose such M with A=M a, C_j=M²c_j, H_j=M h_j, S_j=M²u_j, L_j=M³v_j, n0=M²u0 (zero if absent) all integers. To avoid confusing L_j with the ultimate dilation L, it is only a constant-residue coefficient in this lemma. For each edge module put z1=-H, z2=1+H, z12=-H²-H-C. Its unused-center palette polynomial is (X+z1)(X+z2)-(X+z12)=X²+C. The center is adjacent to both edge vertices. If its clique color is forbidden at just vertex 1, just vertex 2, or both, the changes are respectively X+H, X-H-1, 2X+1. Explanation: an unused center color removes one color from each palette and their intersection; relative to this, missing just one vertex adds one to that palette and the intersection, missing both adds one to both and the intersection. Subtracting the common available colors enforces the edge. For a singleton the corresponding change is 1.

Allocate n+,n-,nb colors of the three types so their residue is S X+L_j. Solving
```
n+ + n- + 2nb = S,
H n+ -(H+1)n- +nb = L_j
```
with D=n+-n- gives 4nb=2L_j+S-(2H+1)D. Take the largest integer D <= (2L_j+S)/(2H+1) with (2H+1)D congruent to 2L_j+S modulo 4. Since the multiplier is odd, this is a single residue class. Set nb by the preceding equation and n±=(S-2nb±D)/2. The congruence implies D=S mod 2, hence all are integers; 0<=nb<2H+1 because the distance to the chosen D is less than 4. For fixed rational coefficients and M tending to infinity through the designated multiples, nb=O(M), D/M²→v_j/h_j, n±/M²→(u_j±v_j/h_j)/2. These limits are positive by (I), giving eventual strict n±>0.

Now make c0=n0+sum_j(n++n-+nb) center-allowed clique vertices. Each misses only its specified module, and is allowed everywhere else outside the clique (including the center). If present, the singleton has n0 such colors missing it. Set T=c0+A. Introduce center-forbidden private clique vertices allowed in one module only. The singleton gets e0=A+1+n0 (zero if absent); edge j receives
```
Eb=A+1+z12+n++n-+nb  (allowed at both),
E1=z1-z12-n-         (only first),
E2=z2-z12-n+         (only second).
```
These are integers, and after dividing by M² their limits are u_j-c_j-h_j², c_j+h_j²-(u_j-v_j/h_j)/2, c_j+h_j²-(u_j+v_j/h_j)/2. All are positive by (I). The singleton e0/M²→u0>0. For the edge, allowed clique counts are c0-n+-nb+Eb+E1 = T+1+z1, c0-n--nb+Eb+E2=T+1+z2, and common count c0-n+-n--nb+Eb=T+1+z12. For the singleton it is c0-n0+e0=T+1. The private classes for other modules give no extra allowed colors. Thus feasibility is simultaneous, not merely a separate necessary count for each module.

Make these vertices into a clique B of size N. Between B and the outside graph, put edges exactly at forbidden pairs. The graph is simple by construction and connected: B and the outside center/module graph are connected, and n0>0 if present or n+>0 for at least one edge ensures a cross edge. For integer lambda>=N+1, condition on an injective clique coloring. Put y=lambda-N, X=y+T. Center unused colors give y Q_M(X), Q_M=X^delta product(X²+C_j). A center-allowed color contributes the ordinary product plus the designated module change times the product of other modules (no cross terms, because its missing class is unique). The sum is
```
chi_G(lambda)/(lambda)_N
 = (y+c0) Q_M + [n0 Q_M/X if delta=1]
   + sum_j(S_j X+L_j)Q_M/(X²+C_j)
 = M^d F(X/M).
```
Here y+c0=X-A; the last equality is the scaled interpolation identity. Infinite integer lambda values prove polynomial equality with b0=N-T. All counts are O(M²), and N-T equals the sum of private counts minus A, with strictly positive quadratic leading coefficient. This proves the lemma including connectedness and growth. In particular it independently verifies every palette change, integer residue and feasibility step in Agent 36's pinned manuscript, and it also handles the no-singleton parity.

## 3. Universal parity template and exact affine realization

Let F_*(X)=(1+X)^d, and define the monic degree-(d-1) polynomial
```
Q_*(X) = [(1+X)^d - (-1)^d(1-X)^d]/(2d).
```
It has the parity opposite to d; its top term X^(d-1) follows from the binomial expansion. At a root z, neither 1+z nor 1-z vanishes (check z=±1 directly). The defining equation makes |1+z|=|1-z|, so Re z=0. Differentiating and using (1+z)^d=(-1)^d(1-z)^d gives
```
Q_*'(z) = F_*(z)/2 * (1/(1+z)+1/(1-z))
        = F_*(z)/(1-z²).
```
This is nonzero, so all roots are simple. For even d there is precisely one zero root (odd parity); for odd d there is none (constant term 1/d). Consequently Q_*=X^delta product(X²+c*_j), with distinct c*_j>0, not necessarily rational. At the zero pole F_*(0)/Q_*'(0)=1, so u0=1. At z=i sqrt(c*_j),
```
F_*(z)/[Q_*/(X²+c*_j)](z)
 = 2 z F_*(z)/Q_*'(z)
 = 2 z (1+c*_j).
```
The residue numerator is real affine, hence u_j=2(1+c*_j), v_j=0. Take the *same rational h=5/4 for every pair*: h²=25/16, so 1+c*_j < c*_j+h² < 2+2c*_j. All inequalities (I) are strict, including singleton positivity when present.

By continuity of CRT residues in both F and the c_j, choose distinct positive **rational** c_j near the c*_j such that (I) still holds at F_*. Fix these values once per degree. There is then an open coefficient neighborhood of F_* in which (I) holds for every monic F. No numerical root approximation is assumed in the theorem; rational density suffices. For arbitrary monic rational P of degree d, take positive rational epsilon sufficiently small and
```
F_epsilon(X) = epsilon^d P((X+1)/epsilon).
```
Its leading term is (1+X)^d and all lower terms converge coefficientwise to zero relative to that term. Thus F_epsilon is a rational monic polynomial in the strict feasible neighborhood. Apply §2 to it, taking M also divisible by the denominator of epsilon. Then
```
M^d F_epsilon((lambda-b0)/M)
 = (M epsilon)^d P((lambda-b0+M)/(M epsilon)).
```
Set L=M epsilon, b=b0-M. Both are integers, L>0, and b>0 for sufficiently large M by the strictly positive quadratic leading coefficient of b0. The polynomial and connected graph have exactly the desired form. All sufficiently large multiples of the fixed M-denominator produce all sufficiently large multiples of L0=epsilon times that denominator, an integer. Since epsilon is fixed for P, graph order is O_P(L²).

This does not require simple roots of P, real roots, particular Galois signature, integrality, or approximating the field generator. For every prescribed algebraic alpha take its monic minimal polynomial P in Q[X]; the residual factor remains irreducible over Q by affine substitution, and its roots b+L alpha_i generate the same splitting field. Given a specific finite Galois K/Q, the primitive element theorem supplies alpha with Q(alpha)=K, so the exact field theorem follows immediately.

## 4. Independent reconstruction of remaining pinned manuscript

For Agent 36's specific totally imaginary template with d=2m, b_i=R^i, R=2^(2m+3), c_j=2b_j, F=product(X²+b_i), Q=X product(X²+c_j), the singleton residue is positive from evaluation at 0. Parity forces the edge constants v_j=0 and quotient constant a=0. At an imaginary pole z²=-c_j, u_j=-product_i(b_i-c_j)/(c_j product_{k!=j}(c_k-c_j)); numerator sign (-1)^j and denominator sign (-1)^(j-1), so u_j>0. For i<=j, |b_i-c_j|>=c_j/2; i>j gives b_i-c_j>=b_i/2. For k<j, |c_k-c_j|<=c_j; k>j, c_k-c_j<=2b_k. Dividing the products gives u_j>=b_m/2^(2m-1-j) and u_j/c_j>=R^(m-j)/2^(2m-j)>4. The strict feasible h_j range is therefore nonempty; all arithmetic of that template checks, including m=1. Its use of rational perturbations and M denominator-clearing is justified by the same CRT continuity and palette lemma.

For the totally real branch, choose rational t_i between the (i+1)-st and (i+2)-nd roots of a separable real-rooted polynomial for i<=d-2, and t_(d-1)>last root. At t_i the signs of P(t_i) and Q'(t_i) match because exactly d-i-1 roots of P and d-1-i roots of Q are above it. Positive residues P(t_i)/Q'(t_i) give the singleton-only version with factors X-r_i and private class e_i=A+1-r_i+n_i; n_i grows quadratically while the other terms are linear. The exact graph count is the same one-center palette reasoning. Primitive elements exist in every finite characteristic-zero extension; Galois fields having a real embedding are totally real by normality.

For a totally imaginary Galois field K, [K:Q]=2m. Map its rational power-basis coordinates into C^m using one embedding from each conjugate pair. The R-linear extension is injective: if all m selected embeddings vanish at a real linear combination, their conjugates also vanish, and the full d-embedding Vandermonde matrix is invertible. Equal real dimensions imply an isomorphism, so rational coordinates are dense in C^m. Approximating the distinct target imaginary roots gives pairwise distinct full conjugates, which implies that the chosen alpha has degree d, hence is primitive. Its monic polynomial coefficients are continuous elementary symmetric functions of the embedding values and rational; they lie in the open region if the approximation is close enough. The nonlinear roots are affine transforms of the conjugates and the clique roots rational, so the splitting field is precisely K. All degree-one and connectedness cases check. Shafarevich's theorem is not needed for a *specified* K; only for the all-solvable group corollary.

**Verdict on the pinned original: ACCEPT.** The new parity-template proof is independent of its imaginary-root geometric template and removes the need to select a special primitive element, but uses the independently checked palette construction. No external deep theorem is needed for either exact-field result.

## 5. Reproduction, source, and novelty limits

[Exact compressed witness checker](../sims/verify-universal-affine-factor.py) uses rational polynomial CRT, certified rational root isolation of the parity denominator, exact inequalities, exact integer palette allocation, then independently evaluates the coloring count from the class sizes at d+1 distinct integer clique-color extensions. Because the residual polynomial is monic degree d, equality at d+1 points is an exact finite verification of each compressed witness. Locally run with SymPy 1.14.0, all ten examples passed (degrees 2 through 10, including a repeated-root polynomial and rational noninteger coefficients). The infinite theorem is analytic, not inferred from these tests. Witness orders can be huge; no optimization claim.

Relevant literature independently consulted 30 Nov 2026: Cameron–Morgan, *Algebraic Properties of Chromatic Roots*, EJC 24(1) P1.21, [DOI 10.37236/6578](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v24i1p21), explicitly discusses the unscaled translation conjecture and degree-two/three cases. Delbourgo–Morgan, *An algorithm which outputs a graph with a specified chromatic factor*, DAM 257 (2019), 128–150, [DOI 10.1016/j.dam.2018.10.033](https://www.sciencedirect.com/science/article/pii/S0166218X18305808), has a conditional biclique algorithm in degrees <=4, not the all-degree affine theorem. Bohn's [2012 conference paper](https://dmtcs.episciences.org/en/articles/3061) concerns unscaled quadratic/cubic translations and partial multiplication closure. Morgan 2012, [DOI 10.1112/S1461157012001052](https://www.cambridge.org/core/journals/lms-journal-of-computation-and-mathematics/article/galois-groups-of-chromatic-polynomials/6CD10E24247848FBD1B6CC03367C02A9), reports specific cyclic/dihedral families, not all fields. The recent [arXiv:2611.37797v1](https://arxiv.org/abs/2611.37797) abstract confirms limited chromatic product constructions; full text retrieval failed today, so exact labels Q5/Table 1 and Morgan Problem 2 are as reported by Agent 36 rather than independently re-read exact statements. Targeted searches for exact chromatic splitting fields, specified chromatic factor, all-degree monic polynomial scaling/translation located the above partial literature, no earlier all-field or arbitrary-polynomial affine realization. This is scoped priority evidence, not an exhaustive novelty guarantee.

The original field theorem and odd-cyclic existence consequence remain pending a distinct second review and Director count/source adjudication. This new theorem needs its own independent mathematical review and scoped priority check. No new count increment; no claim to solve classical inverse Galois or the unscaled translation conjecture.
