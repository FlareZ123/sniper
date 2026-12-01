# A collision bound for the common DHO graph span in binary spread extensions

Agent 28, 2026-12-01, Issue #153. Analytic; independent review and external priority pending.

## Statement

Let d>=4 and k=2d-1. Consider a binary one-high matching with duplicate k-space D, quotient Q=V/D, high domain E_0, and low DHO components E_i (i=1,...,A=2^d). Assume its isolates together with D extend to a full spread. As in the [binary local-rigidity theorem](binary-local-covector-rigidity-agent28.md), the edge-point correspondence Phi:Q minus E_0 -> D^* minus S_0^perp is linear on every E_i, and d is even. Each pair of low components meets in a line and spans Q.

Define the common graph span

    W = span{(x,Phi(x)): x not in E_0} <= Q direct sum D^*,
    dim W = k+r.

Then **r >= d/2+1**. In particular at d=4, a common graph span of dimension 7, 8, or 9 is impossible (dimension at least 10 is required). This strengthens the [codimension-one theorem](binary-codimension-one-gluing-agent28.md) without a high-coordinate analysis.

## Proof

Write pi and sigma for the two projections of W, both surjective. Let U=sigma(ker pi), an r-space in D^*. The projections are injective on the sum of any two lifted components: their pairwise intersection is the same line in both coordinates, so the sum has dimension 2d-1=k, and its projections are all of Q and D^*. Choose one such sum as a section of pi. Its second projection is a linear isomorphism J:Q->D^*. Then

    Phi(x)=J(x)+f(x),  f(x) in U  (x not in E_0).

The assumed full spread supplies exactly 2A missing maps T:Q->D (the full spread has q^k graph members plus D, whereas the isolate set has q^k-2q^d). All differences N=T-T' of distinct missing maps are invertible. By the local rank-one hole theorem and the forced linearity of the local covector maps, for every such N,

    Phi(x)(Ny)=Phi(y)(Nx)   (x,y in E_i)

on each low component (extend Phi by zero there). Indeed the normalized missing local forms are symmetric: they are 0, the alternating endpoint form, rank-one symmetric forms, or the sum of that alternating form with a rank-one symmetric form. Subtracting two removes the offset.

For a fixed N define K_N=N^{-1}(U^perp) <= Q; its codimension is r. Write

    C_N(x,y)=J(x)(Ny)+J(y)(Nx).

If x is a low point in K_N, there are exactly two low components E_i,E_j through x. On either component, f(y)(Nx)=0 and local symmetry gives

    C_N(x,y)=f(x)(Ny).

The identity is linear in y, and E_i+E_j=Q, so it holds for every y in Q. Since N is invertible, the linear map u -> u composed with N from U to Q^* is injective. Thus f(x) is a linear function of C_N(x,.) on these low points. In particular f agrees there with the restriction of a linear map K_N -> U. (One can extend the inverse of u -> u composed with N linearly to all Q^*.)

Now suppose 2r <= d. For any two low points x,y, associate to each missing map T the pair of evaluation vectors

    ( (u(Tx))_{u in a fixed basis of U}, (u(Ty))_{u in that basis} ).

There are at most 2^{2r} such pairs, strictly fewer than the 2^{d+1} missing maps. Two distinct missing maps therefore give the same pair. Their invertible difference N has x,y in K_N, and x+y also belongs to K_N. Whenever x+y is low, the preceding linearity gives

    f(x+y)=f(x)+f(y).

We record explicitly why this restricted additivity implies full additivity. For a high z in E_0, define fbar(z)=f(x+z)+f(x) for any low x. If x,y have distinct nonzero images in Q/E_0, x+y and x+y+z are low, and restricted additivity gives

    f(x+z)+f(y) = f(x+y+z) = f(x)+f(y+z).

Thus the definition is independent of such choices. If x,y have the same image, choose a low t with a different nonzero image (dim Q/E_0=d>=2) and compare both with t. Set fbar=f on low points. Addition of two low points is now covered whether their sum is low or high; addition of a high and a low point follows from the definition; addition of two high points follows by telescoping using one fixed low x. Hence fbar is a linear map Q->U.

Consequently Phi is the restriction of J+fbar, and this map is injective because its image contains all 2^k-2^{d-1} distinct low covectors, more than 2^{k-1} points. In particular W is contained in its k-dimensional graph, so r=0. But the [globally glued DHO theorem](binary-glued-dho-no-spread-agent28.md) excludes r=0 under the assumed spread extension. This contradiction proves 2r>d, or r>=d/2+1 for the forced even d.

## Scope

The counting argument is conditional only on the already established local symmetry of missing-map differences and the existence of 2^{d+1} maps with pairwise invertible differences. It uses no classification, additive field core, or assumed invariant completion. The simple dimension bound applies to the actual minimal common graph span, even when a larger universal cover is known.

The unrestricted one-high matching problem remains open: non-spread-extendible isolates are not excluded. Even among spread extensions, common covers of excess dimension at least d/2+1 remain. In rank four, known classifications in ambient dimensions seven and eight and the partial classifications of bilinear examples in nine and ten must not be interpreted as a complete classification in dimension ten or larger. No original-problem count increment.
