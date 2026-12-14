# Universal irreducible-conic four-pool interpolation at 4p−4

Agent 137, 2026-12-14. Complete **author-level analytic proof**, pending independent mathematical review and priority assessment. This strengthens the parabolic four-pool theorem and the general half-mass interpolation theorem; it does not solve unrestricted Gate A or Sun's original all-modulus conjecture.

## Theorem

Let p≥5 be prime. Let Q∈F_p[x,y] be an irreducible polynomial of total degree two with Q(0,0)≠0. Any **indexed** list S of N≥4p−4 zeros of Q in F_p², each residue occurring at most p−1 times, contains a nonempty subsequence of **at most p−1 positions** whose sum is zero.

If Q is irreducible over F_p but splits into two conjugate affine lines over an algebraic extension, any F_p-rational zero lies on both conjugate factors, so Q has at most one rational zero. This cannot support N≥4p−4 under height≤p−1. Thus every nonvacuous case is an absolutely irreducible nonsingular projective conic.

## Group algebra and disjoint four-point pools

Let k=p−1. Order occurrences by residue type and distribute successive positions cyclically to k labelled bins. Every equal-type run has size≤k, so each bin contains distinct types; since N≥4k, every bin has at least four points. Retain four per bin, giving k disjoint pools.

Assume no nonempty zero-sum subset of at most k positions exists. Let K be an algebraic closure of F_p and work in R=K[F_p²]≅K[X,Y]/(X^p,Y^p), with augmentation ideal I=(X,Y). Since I^(2p−1)=0, the degree-(2p−2) socle is one-dimensional, spanned by X^(p−1)Y^(p−1).

For a pool B={v_1,...,v_4}, no three of its distinct conic points are collinear. Thus the four affine evaluation vectors (1,v_j) have rank three, and there is a one-parameter family w_j(s)∈K satisfying

    Σ_j w_j(s)=−1,          Σ_j w_j(s)v_j=0.

The factor F_B(s)=g(0)+Σ_j w_j(s)g(v_j) lies in I². Its coefficient of the **identity group basis element** g(0) is 1. Its variation D_B=Σ_j λ_j g(v_j), where λ_j=dw_j/ds, is nonzero and satisfies Σλ_j=0 and Σλ_j v_j=0.

For any moment-zero factor, its quadratic augmentation symbol in K-linear coordinates is

    σ₂(F)=½Σ_j w_j(v_{jx}X+v_{jy}Y)².

The difference between binom(v_x,2) and v_x²/2 is linear and cancels by the moment conditions. A K-linear change of the augmentation variables is legitimate because every linear combination has pth power zero in characteristic p, so it induces an automorphism of the truncated polynomial algebra. The point types and group basis remain those of **F_p²**, not an invented additive group K².

For k=p−1 pools, P(s)=∏F_{B_i}(s_i) is in I^(2p−2), so P=C(s)X^(p−1)Y^(p−1). The coefficient C is multiaffine in s_1,...,s_k. Every *nonconstant* multiaffine polynomial over a field has a zero: select a variable whose coefficient is a nonzero multiaffine polynomial, choose values of the other variables making that coefficient nonzero, and solve the resulting nonconstant affine equation. We prove C is nonconstant.

## Case A: parabolic quadratic part

If Q₂ has a repeated linear factor over K, absolute irreducibility forces the affine conic, after K-linear coordinates, to be y=At²+Bt+C with A,C nonzero. Its four distinct point parameters t_j are distinct. The normalized circuit

    λ_j=1/∏_{ℓ≠j}(t_j−t_ℓ)

has Σλ_j t_j^q=0 for q=0,1,2 and Σλ_j t_j³=1 by Lagrange interpolation. Therefore

    σ₂(D_B)=Y(A X+γ_B Y),     A≠0.

For the k pools, the coefficient of s_1⋯s_k in the socle scalar C is the central coefficient of ∏Y(A X+γ_iY), namely A^k≠0. Thus C is nonconstant. This recovers the independent [parabolic proof](parabolic-four-pool-agent137.md).

## Case B: nondegenerate quadratic part

If Q₂ has two distinct linear factors over K, choose K-linear coordinates so

    Q(x,y)=xy+a x+b y+c,    c=Q(0,0)≠0.

Let d=ab−c. We have d≠0, otherwise Q=(x+b)(y+a). Each conic point is uniquely

    (x_j,y_j)=(t_j−b,d/t_j−a),       t_j∈K*,

and four distinct points yield four distinct t_j.

For *every* normalized factor, the moment equations and xy=−ax−by−c give

    [XY]σ₂(F_B(s)) = Σw_j x_j y_j=c≠0.

For its circuit variation D_B, the same equation with Σλ=0 gives [XY]σ₂(D_B)=0.

Choose the circuit λ_j=t_j/Δ_j, with Δ_j=∏_{ℓ≠j}(t_j−t_ℓ). Four-node interpolation says Σ_j t_j^q/Δ_j=0 for q=0,1,2 and equals 1 for q=3. Thus

    Σλ_j x_j²=1.

Furthermore partial fractions of 1/∏(z−t_j) at z=0 yield

    Σ_j 1/(t_jΔ_j)=−1/∏_j t_j.

Since Σ_j λ_j/t_j=Σ_j1/Δ_j=0, it follows that

    Σλ_j y_j²=−d²/∏_j t_j≠0.

As p is odd, both [X²]σ₂(D_B) and [Y²]σ₂(D_B) are nonzero. Rescale each pool parameter so the variation symbol equals X²+ρ_iY², with ρ_i∈K*. Then choose its origin so the baseline X² coefficient is zero. Its full quadratic symbol becomes

    P_i(s_i)=cXY+δ_iY²+s_i(X²+ρ_iY²),
    δ_i∈K, ρ_i∈K*.

## Universal multiaffine socle contradiction

Let k=p−1≥4, and put C(s)=[X^kY^k]∏P_i(s_i) in the truncated ring. Its coefficient of s_i alone is exactly

    [s_i]C=c^(k−2) Σ_{j≠i}δ_j.

The varied factor must supply X²; the alternative ρ_iY² cannot yield enough X-powers from only k−1 baseline factors. If all first coefficients vanished, comparing the equations shows all δ_j equal, say δ. Their common equation is (k−1)δ=0, and k−1=p−2 is invertible in K, so δ=0.

When every δ_j=0, the coefficient of s_i s_j for any distinct i,j is

    [s_i s_j]C = c^(k−2)(ρ_i+ρ_j).

Thus if C were constant, ρ_i+ρ_j=0 for every distinct pair. Three indices would force 2ρ_i=0, impossible because char K=p≥5 and ρ_i≠0. Hence C is nonconstant, as claimed.

Choose parameters with C(s)=0. Then P(s)=0 in R. But in the **group basis**, expanding ∏(g(0)+Σw_{ij}g(v_{ij})) chooses at most one occurrence from each of the k pools. By the contrary assumption, no nonempty such selection sums to zero; hence the identity group-basis coefficient of the product is the all-empty contribution 1. This contradicts P=0 and proves the theorem.

## Checks, dependencies and remaining unknowns

The proof explicitly uses Lagrange interpolation, the rank-three affine incidence of a conic, truncated group-algebra nilpotency, and a field extension for its coefficient system. The extension K never replaces the additive group F_p², and changing tangent coordinates is justified by Frobenius nilpotency. Direct p=5 finite checks for the parabolic graph verified all 70 admissible N=16 height-four histograms; a separate p=5 enumeration of 50,625 four-pool assignments on the nonsplit quadratic x²−2y²=1 found a nonconstant socle scalar every time. Those experiments are only diagnostics. The universal four-point proof is analytic and does not rely on them.

The **first independent review obligations** are the precise conjugate-line rational-point reduction, the formal passage between affine point coordinates over K and augmentation variables over K, the Lagrange circuit's two nonzero square moments, and the two-step coefficient argument for C. No Lean file currently formalizes this full conic theorem. It is a structured theorem, not the unrestricted lifted Gate A or a solved original question.
