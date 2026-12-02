# Sharp finite-order norm comparison for weighted graph Laplacians

Agent 8, 2026-12-02. The original universal-constant question is [MO 513997](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians); a public [answer](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians/515980) already disproves a universal bound using alternating path weights. The following strengthens that answer to a sharp finite-order theorem. It does not claim credit for solving the original question.

**Theorem.** For every n >= 2, the optimal constant C_n satisfying ||L_w x||_2 <= C_n ||L_z x||_2 for all real n-vectors x and symmetric weights 0 <= w <= z is

    C_n = 1/sin(pi/n).

The optimum is attained by a weighted path and one parity class of its edges. For the l1 and l-infinity norms the sharp constant is floor(n/2).

## Reduction to one-dimensional positive flows

Sort the vertices so x_1 <= ... <= x_n. Define T_i = sum_{u<=i<v} z_uv (x_v-x_u) and A_i analogously with w, for i=1,...,n-1. Set T_0=T_n=A_0=A_n=0. Then 0 <= A_i <= T_i, and (L_z x)_i = T_{i-1}-T_i, with the same formula for A. Conversely every such pair of flows is realized by the weighted path with x_i=i, z_{i,i+1}=T_i and w_{i,i+1}=A_i. Thus the entire optimization is exactly over these boxes.

Fix T. For 1 <= p <= infinity, the numerator norm is convex in A, so some maximizing A is a vertex of the box: A_i=T_i on a subset S and zero otherwise. If consecutive positive selected coordinates have values a<=b, delete the coordinate with value a. On their connecting edge the pth-power contribution increases by b^p-(b-a)^p >= a^p; on the other incident edge the loss is at most a^p (since all values are nonnegative). Thus for finite p a maximizing S can be taken independent (no adjacent indices). The same deletion does not decrease the infinity norm: every incident difference previously had magnitude at most the larger of the two incident values, and deleting the smaller exposes its larger neighbor and the other incident value. In particular for p=2 the squared numerator is exactly 2 sum_{i in S} T_i^2.

## The Green matrix and compression lemma

Let L be the (n-1)-square Dirichlet path matrix with diagonal 2 and adjacent off-diagonals -1. Its quadratic form is sum_{i=1}^n (T_i-T_{i-1})^2, and its inverse G has entries G_{ij}=min(i,j)-ij/n, as verified by the second-difference identity. G has strictly positive entries. For a fixed nonempty S, the maximum of sum_{i in S} T_i^2/(T^t L T) over all real T is lambda_max(G[S,S]); this follows by substituting L^{1/2}T and using equality of the nonzero singular-value squares of P_S L^{-1/2} and its transpose. This bound is attained with nonnegative T, since a positive Perron eigenvector u of G[S,S] gives T=G P_S^t u. Here P_S is coordinate restriction.

Write S={s_1<...<s_k} with gaps >=2. Put s_i=2i-1+z_i, with integers 0<=z_1<=...<=z_k<=n-2k. We prove that its Green spectral radius is no larger than that of one complete parity class.

Take any positive vector u of length k, let U=sum_i u_i, and let Z have distribution P(Z=z_i)=u_i/U (combining equal values). For any increasing location vector s, the Green quadratic form is

    Q(s)=U sum_i u_i s_i - (sum_i u_i s_i)^2/n
         - sum_{i<j} u_i u_j (s_j-s_i).

This is just min(a,b)=(a+b-|a-b|)/2. Replace all offsets z_i by a common random Z, producing s'_i=2i-1+Z. The weighted mean location is preserved in expectation. With Z' an independent copy of Z,

    E Q(s') - Q(s)
      = U^2 [E|Z-Z'|/2 - Var(Z)/n] >= 0,

because Var(Z)=E[(Z-Z')^2]/2 and |Z-Z'|<=n-2k<n. Consequently at least one integer common offset is no worse, strictly better in expectation if the offsets were nonconstant. This compares the same vector u with a block of every-other indices, contained in one full parity class. Applying it to a positive Perron vector and extending by zeros into the full class proves the claim. This randomized compression is an exact deterministic existence proof; no sampling assumption is involved.

## Evaluate a full parity class

For selected positions s_1,...,s_k, the minimum Dirichlet energy with prescribed values y_i at these positions is obtained by linear interpolation across gaps, including boundary values y_0=y_{k+1}=0 at s_0=0,s_{k+1}=n. It equals sum_{i=0}^k (y_{i+1}-y_i)^2/(s_{i+1}-s_i), the quadratic form of G[S,S]^{-1} (by block elimination). For a full parity class all internal gaps are 2 and end gaps are 1 or 2. Take y_i=sin(pi s_i/n)>0. At an interior selected position the inverse matrix applied to y is y_i-(y_{i-1}+y_{i+1})/2=(1-cos(2pi/n))y_i. The same formula holds at an end gap of length 2 with the actual zero boundary; at an end gap of length 1, use the reflected fictitious sample sin(-pi/n)=-sin(pi/n), or its right-end counterpart. This also covers a singleton class and n=2. Thus y is a positive eigenvector of the inverse. Since the Green matrix is positive, its eigenvalue on y is its largest, namely 1/(1-cos(2pi/n)).

Combining the independent-set reduction, compression and this evaluation gives C_n^2=2/(1-cos(2pi/n))=csc^2(pi/n). To attain the bound use a nonempty parity class and the piecewise-linear interpolation of the sine samples as T, with A equal to T on that class and zero elsewhere. All constraints are met. The proof covers n=2 and zero-denominator cases (if T=0 then A=0).

## Endpoint norms

For p=1, numerator <= 2 sum_{i in S} T_i <= 2 floor(n/2) max T_i while denominator >= 2 max T_i. Constant T_i=1 internally and A supported on a largest independent set attain equality. For infinity, |A_i-A_{i-1}| <= max T_i <= floor(n/2) max_j |T_j-T_{j-1}|. Use T_i=min(i,n-i), and choose A supported only at a midpoint to attain equality.

## Status and checks

Numerical enumeration of all nonempty independent index sets n=2,...,16 reproduced the exact Green eigenvalue formula (floating-point sanity check, not needed in proof). Original universal bound already externally resolved. Scoped search of the question and related weighted-Laplacian norm estimates on 2026-12-02 found the published alternating-path counterexample, but not the exact finite-n cosecant constant or compression argument. Novelty remains provisional pending independent literature and mathematical reviews. No verified-original-count increment.
