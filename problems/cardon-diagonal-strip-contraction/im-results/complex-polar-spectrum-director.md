# Fixed-total-height extremizer and stability of finite-degree strip preservers

Director, 2026-12-14. Author-level companion to A81's complex degree-cap width and A24's real finite-degree imaginary-spectrum theorem. No new original-problem count; independent review and novelty assessment pending.

## Theorem

Fix N≥1. Let L be a real-linear operator on real polynomials of degree at most N, extended complex-linearly, preserving real-rootedness and never increasing degree, with leading multiplier gamma_N nonzero. Its leading diagonal is T(z^j)=gamma_j z^j. For v in R^N let lambda(v) be the descending vector of real roots of J_v(z)=T[product_i(z-v_i)](z), counting multiplicity. For complex monic input P(z)=product_i(z-b_i-i v_i), b_i real, let eta(P) denote the descending vector of imaginary parts of the roots of LP.

Then eta(P) is majorized by lambda(v) (all top-k partial sums bounded, and equality of total sums). Moreover v majorized by w implies lambda(v) majorized by lambda(w). When L=T, equality of imaginary spectra is attained by the centered input product_i(z-i v_i).

Consequently, fix an input half-width r>0 and prescribed total imaginary height S in [-Nr,Nr]. Define q=floor((S+Nr)/(2r)) and rem=S+Nr-2qr. For q<N the vector w consists of q entries r, one entry -r+rem, and N-q-1 entries -r; at q=N set all entries r. Among all degree-N complex inputs with heights in [-r,r] summing to S, eta(P) is majorized by lambda(w), with simultaneous equality of all descending prefix bounds for the diagonal operator. This gives the entire exact extremal imaginary spectrum and hence every convex sum, not just maximal width. In particular S=Nr recovers the centered one-sided Jensen extremizer; S=0 is the balanced polar spectrum (one zero for odd N). The bound for triangular L need not be attained.

## Proof

Write L(z^k)=sum_{j<=k} L_{jk} z^j. For real b,v let e_d be the elementary symmetric polynomial of degree d. Form the homogeneous ternary real polynomial

    H(z,t,s)=sum_{k=0}^N sum_{j=0}^k
      L_{jk} (-1)^(N-k) e_{N-k}(s b+t v) z^j s^(k-j).

Every term has total degree N; H has leading z coefficient gamma_N. For real t,s with s nonzero, H(z,t,s)=s^N L[product_i(x-b_i-(t/s)v_i)](z/s), and therefore all its z-roots are real. At s=0 this persists by coefficient continuity and the fixed nonzero leading coefficient. In particular H(z,t,0)=T[product_i(z-t v_i)](z), which also proves the requisite real-rootedness of the leading diagonal. Dividing by gamma_N makes H hyperbolic in the z-direction, normalized at (1,0,0).

The Helton–Vinnikov theorem for ternary hyperbolic forms yields real symmetric N-by-N matrices A,B with H/gamma_N=det(zI-tA-sB). At (t,s)=(1,0), the spectrum of A is lambda(v). At (i,1), H=LP, so the roots are eigenvalues of B+iA. Take a unitary Schur triangularization; the imaginary parts of the diagonal entries are the diagonal of U* A U. If V orthogonally diagonalizes A, this diagonal is a doubly stochastic average of lambda(v), with weights |(V*U)_{ij}|^2. The Schur/majorization theorem gives eta(P) majorized by lambda(v), with equality of traces. This does not require simple roots. If L=T and b=0, complex dilation gives T[product(z-i v_i)](z)=i^N J_v(z/i), proving attainability.

For v,w, apply Helton–Vinnikov to J_{t v+s w}(z)/gamma_N, hyperbolic by the real-rootedness of T. Thus the sum of the k largest roots at any point on the segment between v,w is the sum of the k largest eigenvalues of an affine symmetric matrix pencil. By the Ky Fan variational principle this is convex. It is also permutation invariant in v. A convex symmetric function is Schur-convex (equivalently, use the convex hull of permutations), so v majorized by w implies all top-k inequalities for lambda. Their sums agree because sum lambda(v)=(gamma_{N-1}/gamma_N)sum v by the coefficient of z^(N-1).

For any admissible v, the sum of its k largest entries is at most min(kr,S+(N-k)r), the two terms coming from the upper bound on the prefix and the lower bound on its complement. The specified polar vector w has this prefix sum exactly for every k: it is kr for k<=q, and S+(N-k)r for k>=q+1. The endpoint q=N is immediate. Its total is S and its residual lies in [-r,r]. Thus v is majorized by w, and the two majorizations compose. The centered polar input establishes equality for T. The real case r=0 is trivial.

## Additional stability theorem

Normalize by reflecting the output variable if necessary so that c=gamma_{N-1}/gamma_N≥0; the following is for the normalized T. For all v,w in R^N the ordered root map satisfies

    ||lambda(v)-lambda(w)||_1 <= c ||v-w||_1,
    ||lambda(v)-lambda(w)||_infinity <= lambda_1(1,...,1) ||v-w||_infinity.

Both constants are optimal. Also sum |Im roots(LP)| <= c sum_i |v_i| with this same normalization, sharp for T and all nonnegative v.

Indeed, the ternary determinantal representation of J_{t v+s e_i} has a direction matrix for e_i whose eigenvalues are c,0,...,0, because J_{e_i}/gamma_N=z^(N-1)(z-c). That direction matrix is positive semidefinite. Ordered eigenvalues therefore increase coordinatewise when any single input coordinate increases. For v<=w coordinatewise the l1 distance equals the difference of traces, c sum(w_i-v_i). For general v,w use coordinatewise min and max: each root of either vector lies between the corresponding roots of these two vectors, so sum the pointwise absolute bounds. The constant is attained by comparing 0 with e_i.

For l-infinity let d=||v-w||_infinity. Monotonicity sandwiches lambda(v) between lambda(w-d1) and lambda(w+d1). The pencil for J_{t w+s1} has direction matrix eigenvalues lambda(1); they are nonnegative by monotonicity from 0. Weyl's eigenvalue bound gives at most d lambda_1(1) displacement in either direction. Equality for w=0 and v=1 shows optimality. Finally the first majorization with the convex function |.| bounds sum |Im roots(LP)| by ||lambda(v)||_1, and the l1 theorem with w=0 gives the claim. Equality for centered diagonal input with v≥0 follows from nonnegativity and the trace identity. Reflection changes signs of imaginary heights but not the absolute-height inequality.

## Formal evidence and limits

[CardonPolarDirector.lean](../sims/CardonPolarDirector.lean), exact Git blob 5b92f35e14be5b5236dd885ff568a37f16d26f1f, SHA256 41de4da4d8e8d8311370f7e2d503d2b8d803ad6190deb828f70911bf2b04aec3, passed Lean 4.36.0-rc2 with Std and -DwarningAsError=true. The eight checked declarations prove the exact prefix inequalities, polar residual/total, and piecewise prefix formula for arbitrary integer height lists, hence rational data by common scaling. Real-height arithmetic follows directly by the same inequalities. Standard axioms only. This is not a formalization of Helton–Vinnikov, Schur, Ky Fan, Weyl, or the complex-root theorem; those are explicitly cited analytic dependencies. The proof follows A24's ternary approach but removes conjugation symmetry, establishes a fixed-total polar spectrum and arbitrary input majorization, and gives sharp ordered-root stability. No assertion that this companion is historically new without separate review. The original global Cardon classification remains on its existing priority HOLD.
