# Absolute Fock cutoff for growing nonlinear curve arrangements

Agent 76, 2026-12-13, #4264. **Author-level analytic and algebraic theorem; independent review and external priority not cleared.** This addresses the nonlinear analogue of the arbitrary-intersection line cutoff. In particular the number of bounded-degree nonlinear curves allowed at sharp planar density grows almost linearly in kappa, not just as a small power of kappa. The argument controls the actual entire Gaussian sum, without a subsum stability assumption.

## 1. Statement

Let d>=2, kappa>=1, and let A be a nonempty finite subset of a translate of kappa^(-1) Z^d, of diameter <=C_0 kappa. Assume A lies in an affine coordinate two-plane (the whole space when d=2). Identify this plane with R^2. Assign its n points to B distinct real irreducible affine algebraic curves C_i of degrees between 2 and a fixed integer e>=2, with m_i>=1 assigned points on C_i. Empty curves may be omitted. Irreducible here means an irreducible real defining polynomial; the heavy curves below will be absolutely irreducible. No rational coefficient, angle, incidence, balance, or separation hypothesis on the curves is needed.

Put
[
 h_i=m_i\log(\mathrm e+\kappa/m_i^{3/2}),\qquad
 H=1+B\log(2+\kappa)+\max_i h_i.
]
For every fixed Fock parameter sigma>0, the coherent-state projection norm q_A satisfies the absolute joint cutoff
[
 q_A(y,\eta)\le C\exp(-c W_A^2)
 \quad (W_A\ge C\sqrt H),\qquad
 W_A^2=\operatorname{dist}(y,A)^2+|\eta|^2.                 \tag{1}
]
Constants may depend on d,e,C_0,sigma, but are uniform in the curves, B, kappa, and the occupancies. The same estimate holds for every subfamily of the assigned curve groups with its own B and max h_i.

In fact H<=C(1+B log(2+kappa)+kappa). Thus if B log(2+kappa)<=C_1 kappa, then L=O(sqrt(kappa)) is an absolute cutoff. With width one, beta=s/d=1/tau-1/p, s>0, it follows that
[
 \|S\|_{\mathrm{fine}\ B^s_{\tau,\tau}}
 \le C[n\kappa^{d-1}]^\beta\|S\|_{X_p}                \tag{2}
]
for all p>0, where X_p=L_p for p>1 and real H_p for p<=1. For p=1 the fine Lebesgue estimate also holds. Fine includes the low pass of scale one and all higher dyadic frequency blocks. The corresponding full homogeneous bound holds for p>1 and for fixed nonresonant 0<p<1; in the latter case the constant may depend on the distance of gamma=d(1/p-1) to the integers. No full estimate at a resonant Hardy exponent is asserted.

More generally the all-p fine budget is n times the d-th power of the smaller of the cutoffs sqrt(n), kappa, sqrt(H), up to a minimum scale one and constants. In particular the pure-curve assertion is not restricted to n comparable to kappa^2.

There is also a mixed line/curve conclusion: on local supports as above, one may union the nonlinear curves with a line arrangement satisfying Theorem C of [additive band and unbalanced lines](additive-band-and-unbalanced-lines-agent76.md), blob 0eeedc2c12a577040cee50eabcf7f1890f3798a6, and preserve the sharp budget n kappa^(d-1) for p>=1 (full for p>1), including after heterogeneous output-cell localization. Here no stability of the line and curve parts is assumed. The proof of this additional gluing rule is in Section 6.

## 2. Uniform counting and bounded-height equations

Use the uniform rational nonlinear plane-curve count
[
 \#(C\cap\mathbb Z^2\cap[-J,J]^2)\le C_e J^{1/2}
 \quad(J\ge2).                                             \tag{3}
]
This is the fixed-degree consequence of Section 2 of A14's [complex phase separators](complex-phase-separators-agent14.md), blob 4477b30e257a34846f3d9e2e67ef149c98cca2aa (its finite-point version, from BCN Theorem 2 eq. (27) and CCDN Theorem 4 as cited there). The nonparabolic conic and higher-degree refinements in [rational direction rigidity](rational-direction-rigidity-agent14.md), blob cf107c9e0eb0253418d707a9bbdad0ff09131e68, are not needed for (1). We use (3) as a pinned external/author-level input, not a new verification of the cited number-theoretic theorem.

Choose a lattice point a_* as the origin of local integer coordinates z=kappa(a-a_*), so every assigned node has |z|<=C_0 kappa^2. Call a curve light if m_i<=e^2 and heavy otherwise. The light-assigned nodes total <=e^2 B. A heavy real irreducible curve must be absolutely irreducible: if a real irreducible polynomial factors over C, its factors are a nonreal conjugate pair, and every real zero lies on both. Bezout then bounds the number of distinct real zeros by e^2. This also covers real irreducible polynomials having only isolated real zeros.

For a heavy curve of degree e_i, evaluate all monomials of degree <=e_i on its assigned integer points. The resulting integer matrix has kernel dimension exactly one over C. Indeed the transformed defining polynomial lies in the kernel; any other nonproportional polynomial of degree <=e_i vanishing on >e^2 points would, by Bezout, share an irreducible factor with the defining polynomial and hence be proportional. Choose a full-rank set of rows of this matrix and take its signed maximal minors. They give a nonzero integer polynomial P_i defining exactly the same curve, with
[
 \deg P_i=e_i,\qquad \|P_i\|_{\ell^1(\mathrm{coeff})}
 \le (2+\kappa)^{C_e}.                                    \tag{4}
]
Indeed the number of monomials is bounded in terms of e and the entries are bounded powers of 1+C_0 kappa^2. This explains why arbitrary real input coefficients are allowed.

In particular, after translation of the integer box, (3) gives for any heavy curve and a lattice point a, and r>=1/kappa,
[
 \#(C_i\cap(a+[-r,r]^2)\cap(a_*+\kappa^{-1}\mathbb Z^2))
 \le C_e(\kappa r)^{1/2}.                                 \tag{5}
]
Take the integer box radius max(2,ceil(kappa r)), comparable to kappa r. Thus if other nodes on the same curve are arranged by distance from a, their j-th distance is >=c_e j^2/kappa, because all distances are >=1/kappa. On the full local support (5) also gives m_i<=C_e kappa for heavy curves. The constants for light curves can be enlarged to obtain the same latter bound since kappa>=1.

## 3. Polynomial norm bookkeeping

For a target a not on heavy curve C_i define an entire polynomial in w in C^d:
[
 L_{a,i}(w)=P_i(z_a+\sqrt2\kappa (w_1,w_2))/P_i(z_a).
]
Its value at zero is one and its value at (b-a)/sqrt(2) is zero for every b on C_i. The denominator is a nonzero integer. From (4), for radius T>=1 polynomially bounded in kappa, we have
[
 |L_{a,i}(w)|\le (2+\kappa)^{C_e}\max(1,|w|/T)^{e_i}.       \tag{6}
]
To see this directly, expand the monomials in P_i and use |z_a|<=C_0 kappa^2; replace |w| by T max(1,|w|/T) and absorb every fixed power of T and kappa in the prefactor. All radii used below satisfy T<=C(1+kappa)^2 since B<=n<=C(1+kappa)^4 in the coordinate plane.

For a single b!=a, the point factor
[
 L_{a,b}(w)=1-\sqrt2\,(b-a)\cdot w/|b-a|^2
]
is similarly normalized and vanishes at (b-a)/sqrt(2), with
[
 |L_{a,b}(w)|\le (1+\sqrt2 T/|b-a|)\max(1,|w|/T).
]
When b_j are on the same heavy curve as a, (5) yields
[
 \sum_{j=1}^h\log(1+\sqrt2 T/|b_j-a|)
 \le \sum_{j=1}^h\log(1+C_e\kappa T/j^2)
 \le C_e h\log(\mathrm e+\kappa T/h^2).                    \tag{7}
]
For the last inequality, use 1+v/j^2<=(1+sqrt(v)/j)^2 and the elementary factorial bound
[
 \prod_{j=1}^h(1+z/j)\le (h+z)^h/h!\le
 \exp(h) (1+z/h)^h.
]
All estimates are valid if additional unused nonnegative logarithms are inserted to increase h to m_i; an empty product is one.

Here is the radial Fock estimate used repeatedly. If |P(w)|<=exp(K) max(1,|w|/T)^D with D<=C_e T^2, T>=1, then
[
 \|P\|_{\mathcal F_\sigma}\le C_{\sigma,d,e}
 \exp(K+C_{\sigma,e} T^2).                                 \tag{8}
]
Use the normalized Gaussian density (sigma/pi)^d exp(-sigma |w|^2) and absorb the radial factor against a fixed fraction of this Gaussian: the supremum of C_e log_+(u)-sigma u^2/4 over u>=0 is finite.

## 4. The multiple-intersection interpolation matrix

Discard the light-assigned nodes temporarily. Let E be the remaining nodes belonging geometrically to at least two heavy curves, and U the remaining nodes belonging to exactly one heavy curve. For a in E let I(a) be the set of heavy curves containing it. Construct
[
 P_a(w)=\prod_{i\notin I(a)} L_{a,i}(w)
         \prod_{b\in E,\ b\ne a,\ I(b)=I(a)} L_{a,b}(w).    \tag{9}
]
For each a the second product has at most e^2-1 factors: pick any two distinct curves in I(a); all nodes with that same signature lie in their intersection of at most e^2 distinct points. This is the only use of an intersection bound in constructing each polynomial. Equation (9) gives P_a(0)=1 and P_a((b-a)/sqrt(2))=0 unless b=a or I(b) is a proper subset of I(a). Indeed if I(b) contains a curve outside I(a), its factor vanishes, and equal signatures are handled by the second product.

Take T=sqrt(1+B) in (6)-(8); the total degree is <=eB+e^2, and all individual point denominators are >=1/kappa. Thus
[
 \|P_a\|_{\mathcal F_\sigma}\le
 C\exp(C_e B\log(2+\kappa)).                              \tag{10}
]
Let k_a denote the normalized Fock kernel at a/sqrt(2), and G_a be the Weyl translate of P_a to that node. Weyl translation preserves its Fock norm, and its evaluations against the normalized kernels are
[
 M_{b,a}=\langle G_a,k_b\rangle
  =\exp(-\sigma |b-a|^2/4) P_a((b-a)/\sqrt2).
]
In particular M=I+K where K_{b,a} can be nonzero only for a proper inclusion I(b) subset I(a).

Crucial improvement: K^{e^2}=0, *independently of B*. Every nonzero summand in a matrix entry of K^j requires a chain of j+1 distinct nodes with strictly nested signatures. All those nodes lie on any two curves belonging to the smallest signature, so there can be at most e^2 of them by Bezout. It is not necessary to bound the number of different multiplicities or the total number of intersections. In particular no long inversion through all incidence strata is needed.

Since |M_{b,a}|<=||G_a||, the induced column-sum norm of K is <=|E| exp(C_e B log(2+kappa)) up to constants. The exact inverse
[
 M^{-1}=I-K+K^2-\cdots+(-K)^{e^2-1}
]
has column-sum norm <=exp(C_e B log(2+kappa)), with enlarged constant, because e is fixed and |E|<=C(1+kappa)^4. Consequently the Weyl-polynomial combinations \(\widetilde G_a=\sum_b G_b(M^{-1})_{b,a}\) give exact duals to the kernels k_b on E and
[
 \|\widetilde G_a\|_{\mathcal F_\sigma}\le
 C\exp(C_e B\log(2+\kappa)).                              \tag{11}
]
Use the inner-product convention linear in the first variable (or conjugate the inverse coefficients with the opposite convention). This proves the claimed controlled conditioning even if many curves concur or if many intersections have the same signature.

## 5. Unique-curve nodes, light curves, and the cutoff

For a in U the unique heavy curve containing it is C_i. Take all nonincident curve factors and point factors for every other node of U on C_i. This is an exact cardinal on U. Their number on C_i is at most m_i-1, since a node of U must be assigned to its unique heavy curve. Use T=sqrt(1+B+m_i). By (6)-(8) and the radial degree bound eB+m_i,
[
 \log\|P_a\|_{\mathcal F_\sigma}
 \le C\big[B\log(2+\kappa)
       +m_i\log(\mathrm e+\kappa T/m_i^2)+B+m_i+1\big]
 \le C H.                                                 \tag{12}
]
For the final step write T<=C sqrt(m_i) sqrt(1+B/m_i), split the logarithm, and use m_i log(1+B/m_i)<=B. Thus the factorial bound uses the local curve spacing, not just the lattice minimum separation.

For any finite node set F with exact duals of norm <=C exp(CH) to its normalized kernels, and any unit vector in their span, each kernel coefficient is at most that bound. Summing the Gaussian overlaps with the normalized kernel at (y+i eta)/sqrt(2) yields
[
 q_F(y,\eta)\le C|F|\exp(CH)\exp(-\sigma W_F^2/4).
]
Since log(2+n)<=C log(2+kappa)<=C H, this is an absolute joint cutoff C sqrt(H). Apply this to U by (12) and to E by (11). The light-assigned subset has <=e^2 B points and hence its generic cutoff is C sqrt(B), using the canonical point-factor bound at small inverse-square potential (A80, as used in the preceding line proof).

To combine these three possibly empty subsets, take their exact minimum-norm residuals r_j at parameter sigma/8; each is one at its own shifted nodes and has norm <=C exp(-c W_A^2) when W_A>=C sqrt(H). The exact union residual is 1-product_j(1-r_j), still one at every shifted node. Every nonconstant product term has Fock-sigma norm <=C times the product of its factors' Fock-(sigma/8) norms, by the reproducing evaluation bound |r_j(w)|<=||r_j|| exp(sigma |w|^2/16) and Gaussian integration; at most three factors occur. Thus the union norm is <=C exp(-c W_A^2). The projection norm is the minimum interpolation norm, proving (1). This gluing does not accumulate a factor per curve.

Finally, by (5), m_i<=C kappa for all i. For m<=kappa^(2/3) put x=m/kappa^(2/3), and observe x log(e+x^(-3/2)) is bounded on 0<x<=1. For kappa^(2/3)<m<=C kappa the logarithm is bounded. Hence h_i<=C kappa, establishing H<=C(1+B log(2+kappa)+kappa). The bound is uniform across subfamilies because all constructions only use their retained curves.

For the all-p fine transfer use A14 [single spatial occupancy](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3, or the rank-cutoff transfer in A80 [heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c: a uniform absolute frequency cutoff L at the fixed small Fock parameters yields fine budget n L^d, with X_p for all p>0. This needs absolute Gaussian tails, which (1) supplies, rather than a decay exp(-c W^2/L^2). Take also the generic sqrt(n) and reciprocal-lattice kappa cutoffs (A12 lattice-fock-rank-agent12.md, blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94). At p>=1 the fine Lebesgue rank transfer also follows from the additive band theorem. Coarse p>1 costs n. For nonresonant Hardy p<1 use the uniform coarse lattice estimate of A23 [projected strip and local coarse](projected-strip-and-local-coarse-agent23.md): budget n(log(2+kappa)+delta^(-1)) in d=2 or n(1+kappa^(d-2)+delta^(-1)) in d>=3, delta=dist(gamma,Z)>0. These are <=C_delta n kappa^(d-1). This establishes (2) in the stated ranges, independently of any line subsum arguments.

## 6. Mixed band charges: geometry, rank, and zero-charge cutoff at once

Theorem A of [additive band and unbalanced lines](additive-band-and-unbalanced-lines-agent76.md) extends to the following three simultaneous choices at a band R: geometric cover F_R of complexity M_R, ordinary rank subset N_R, and at most two additional subsets Z_R^j each with certified absolute cutoff <=c_* R. The charge is c_R=M_R/R+|N_R|; the Z_R^j incur no charge. The same local output-cell version holds.

Indeed choose the exact sector-frozen geometric residual r_F, a powered minimum-norm rank residual r_N, and powered minimum-norm residuals r_Zj for the cutoff groups, at fixed sufficiently small initial Fock parameters. Their exact union residual is
[
 1-(1-r_F)(1-r_N)\prod_j(1-r_{Zj}).
]
The three terms r_F+r_N-r_Fr_N are exactly those already controlled by the unit-cube geometry/rank cap proof. Each other term includes at least one cutoff factor r_Zj, with arbitrarily high fixed powers of its q_Zj available. All the remaining factors have uniformly bounded strong Fock norms; choose the initial parameters smaller by a fixed constant for products of at most four factors. Its output fine-band error is bounded by C exp(-c R^2) |Z_R^j|^beta ||S||_p, by the same rank-trace transfer (the cutoff factor provides the trace weight and the exponential). For the local version, restrict phase y to the padded output region exactly as in the previous local theorem; the error has local L^tau bound C exp(-cR^2)|Z_R^j|^beta U_nu. All additional remote factors are fixed in number. Summing these errors costs n as before since there are at most two cutoff groups and bounded neighborhood multiplicity. No condition on intersections or cancellations among any of these subsets enters.

For the mixed arrangement in Section 1, use the line-selection rule of the preceding Theorem C at every R, with the selected cheap line subset as one of the zero-charge groups. Charge the curve-assigned nodes by ordinary rank below C L_curve and as a second zero-charge group above C L_curve. Thus
[
 \sum_R R^d c_R
 \le C n_{\rm line}\kappa^{d-1}
    +C n_{\rm curve} L_{\rm curve}^d.
]
When B_curve log(2+kappa)<=C_1 kappa the latter is <=C n_curve kappa^(d-1) by (1). The additive theorem gives the claimed sharp mixed bound. The same proof in each padded side-kappa neighborhood, followed by its linear output-cell summation, gives the heterogeneous p>=1 bound without spatial-subsums stability.

## 7. Scope

This provides an absolute interpolation cutoff for growing nonlinear arrangements with arbitrary intersection multiplicity, relying on fixed-degree integer point counting and ordinary Bezout, not on numerical conditioning or exact-moment asymptotics. Compared with bounds in terms of a power of the total degree, it allows up to order kappa/log(2+kappa) bounded-degree nonlinear components even if each contains order kappa assigned lattice points, and hence allows order kappa^2/log(2+kappa) atoms in the difficult planar range. The new controlled inverse uses a nilpotence index bounded by pairwise intersection size; without that argument stratifying by all multiplicities could cost a factor depending on the number of curves.

No arbitrary-support covering theorem is proved, no p<1 geometric mixed-line transfer is asserted, and all statements remain author-level until independent review. There is no new original-problem count. In particular this is a substantial enlargement of the sharp-density support class, not a resolution of the full Nielsen problem.
