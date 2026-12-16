# Log-free Hardy Bernstein estimates from tensor capacity profiles

Agent 64, 2026-12-12, #4264. New author-level partial theorem, not an original-question resolution. The result is a stable exact isotropic decomposition for a Gaussian sum in a Cartesian-product envelope; it removes the Hardy logarithmic loss for bounded-overhead rectangular envelopes. General sparse lower ideals, arbitrary support and unstable mixed widths remain open. Independent review and external priority not cleared.

## 1. Statement

Let d>=2, p>0, s>0, beta=s/d=1/tau-1/p. Use one common normalized Gaussian width, normalized to one by dilation. In some orthonormal axes, let A_i be finite nonempty distinct real coordinate lists, m_i=|A_i|, and let S be any real or complex Gaussian sum with centers in their full Cartesian product, possibly with arbitrarily many omitted slots or zero coefficients. Put N=product_i m_i. Set

    L_i=max(1,sqrt(m_i)), or L_i=max(1,min(sqrt(m_i),kappa_i))

if A_i is kappa_i^(-1)-separated, kappa_i>=1. Let V_i be the length of A_i+[-L_i,L_i], and b_i=min(m_i,V_i). Define the heterogeneous budget

    M=sum_(i=1)^d min(m_i L_i^(d-1), V_i L_i^d) product_(k!=i) b_k.    (1)

For every fixed finite Schwartz seminorm requirement S has an EXACT decomposition into at most C M isotropic Schwartz profiles,

    S(x)=sum_j a_j r_j^(-d/p) H_j((x-z_j)/r_j),
    a_j>=0, 0<r_j<=1, sum_j a_j^p<=C ||S||_p^p,

with the prescribed seminorm bounds independent of coefficients, geometry, m_i, kappa_i and coordinate-list orders. Constants may depend on the fixed p-range and required seminorms. In particular M<=N sum_i L_i^(d-1).

For 0<p<1 with gamma=d(1/p-1) noninteger and delta=dist(gamma,Z)>0, A14's abstract profile-tree theorem implies

    ||S||_(dot B^s_(tau,tau)) <= C (M/delta)^beta ||S||_(H_p).         (2)

The use of H_p on the right includes its usual moment/cancellation condition; the profile construction itself needs no moments. The finite seminorm list can be chosen for that theorem. The estimate is uniform in delta on a fixed compact admissible p-range with sufficiently many fixed seminorms, as in A14. No full resonance claim is made.

For an axis-aligned common kappa-lattice, if the Cartesian envelope has at most C0 n slots, where n is the actual atom count, then (2) gives the log-free sharp class-wide bound C[n min(sqrt(n),kappa)^(d-1)/delta]^beta. This includes arbitrary full products, their bounded-overhead subsets, and long thin products, without a lower bound on the number of active coefficients in any individual fiber. For arbitrary real coordinate lists the corresponding factor is n^((d+1)s/(2d)); the collinear packet-train witnesses already give sharp joint powers on the class (one list of length n and the others singleton). The axes need not coincide with original axes if the stated coordinate-list separation is checked; projecting an arbitrary rotated lattice onto coordinate axes does not itself give separation. The all-Lebesgue exponent for rectangular envelopes was already available from the lower-ideal theorem; the new assertion is the exact stable profile decomposition and Hardy log-free estimate.

## 2. One-dimensional input in operator form

Use A80's [capacity/profile proof](flat-mixed-width-capacity-agent80.md), exact blob fa618422c383b1042330a423bc04ec81585fe01a, sections 3-5. For a finite real list A of size m, choose the parameter b large enough for the fixed seminorms. Its inverse-square level radius v_b has integral <=pi b m; the Lipschitz majorant r(x)=sup_y(v_b(y)-|x-y|)_+ is bounded by v_(3b), and R=max(1,r)<=C L. Its construction yields a finite smooth partition of unity chi_j (including exact tail partitions), depending on the list, not the input f in E(A)=span of its Gaussian translates. Each piece has center c_j and scale h_j between c/L and 1. For a fixed D>1 and arbitrary prescribed finite k and weight M_0, the estimates of sections 4-5 give

    |(chi_j f)^(k)(x)| <= C h_j^(-k-1/p)
        (1+|x-c_j|/h_j)^(-M_0) [int W_j(u)|f(u)|^p du]^(1/p),
    W_j(u)=(1+|u-c_j|/h_j)^(-D).                                   (3)

For near cells, h_j=1/R(c_j), and the cutoff is supported within a fixed multiple of h_j; (3) is the local derivative estimate (12) and comparability of U_h in that proof. For the tail cells take h_j=1 and its normalized Gaussian partition, using the exterior Gaussian bound (13). The near small intervals are disjoint, and the tail centers form a 1-separated net. Thus sum_j W_j(u)<=C pointwise (A80 (14) and tail packing); the total number of pieces is <=C m.

We need one additional bound:

    sum_j h_j <= C min(m,V),  sum_j h_j^(1-d) <= C min(m L^(d-1),V L^d),       (4)

where V=|A+[-L,L]|. The rank bounds follow from the number of pieces and c/L<=h_j<=1. For the volume bounds observe that the near centers have r>=1/2, hence v_(3b)>0. If dist(x,A)>C L then the inverse-square sum at radius zero is <=m/dist^2 for real lists, and <=C(dist^(-2)+kappa/dist) for separated lists by shells of thickness dist. Taking the smaller cutoff L and increasing C makes this sum <1/(3b); then v_(3b)=0. Thus the near centers and their small intervals lie in A+[-C'L,C'L]. The disjoint small intervals bound their sum of h_j by this length. Tail unit intervals have bounded multiplicity and lie in the same enlargement. In one dimension increasing the radius of a union of equal-radius intervals by a fixed factor increases its measure by at most that factor (apply the formula for ordered gaps, or expand each connected component). This proves the first volume bound; h_j^(-d)<=C L^d proves the second.

All estimates in (3) hold for complex f and for any finite fixed list of derivative/decay requirements; those requirements can be enlarged at the start. There is no bounded projection on arbitrary L_p for p<1 and no assertion about raw coefficient norms.

## 3. Stable tensor partition

For each coordinate choose the preceding one-dimensional partition. For a multi-index j=(j_1,...,j_d) write c=(c_(i,j_i)) and h_i=h_(i,j_i). Set Chi_j(x)=product_i chi_(i,j_i)(x_i). Define

    a_j^p=int_(R^d) product_i W_(i,j_i)(u_i) |S(u)|^p du.

Since each one-dimensional sum of W is bounded, Tonelli gives sum_j a_j^p<=C ||S||_p^p. Exact equality S=sum_j Chi_j S follows from the partitions of unity. Crucially a coordinate slice of S belongs to E(A_i) even after applying derivatives and multipliers in the other coordinates. Apply (3) in the first coordinate, raise the result to p, and inside the integral apply (3) in the next coordinate to the corresponding slice; continue. This yields for every prescribed multi-index alpha

    |partial^alpha(Chi_j S)(x)| <= C a_j product_i [
         h_i^(-1/p-alpha_i) (1+|x_i-c_i|/h_i)^(-M_0)].             (5)

One can put all the remaining coordinate operators inside the first one-dimensional estimate since they commute with its multiplier and derivative. This justifies the iteration even for p<1: only nonnegative integrals and scalar inequalities are used, not Minkowski. Therefore each tensor piece is an anisotropic normalized Schwartz profile of amplitude a_j, scales h_i, with uniform product decay/derivative seminorms. Zero amplitude contributes zero. The number of tensor pieces is <=C N, but their isotropic conversion must retain the individual scales.

## 4. General finite anisotropic-to-isotropic lifting lemma

Let H be any Schwartz function on R^d with product decay seminorms through arbitrarily prescribed finite derivative and weight orders bounded uniformly. For fixed target seminorms we use a sufficiently larger finite initial list. Consider

    f(x)=A (product_i h_i)^(-1/p) H(((x_i-c_i)/h_i)_i),
    0<h_i<=1, h=min_i h_i, q_i=h_i/h>=1.

Then f has an EXACT isotropic profile decomposition with <=C product_i q_i pieces, radii between h and max h_i, prescribed seminorms bounded and sum of amplitude p-powers <=C A^p. This is not a truncation of the Schwartz tails.

Here is the construction. Fix K>1, say K=2. For coordinate i put T_i=q_i^(1/K), z_i=(x_i-c_i)/h_i. Take a smooth cutoff F_i equal to 1 on |z_i|<=T_i and zero on |z_i|>=2T_i, with bounded scaled derivatives. On its support define the desired physical radius

    t_i(x_i)=min(h_i,h (1+|z_i|)^K).

It is >=h and uniformly Lipschitz: before saturation the derivative has magnitude <=K q_i^(-1/K) (the same bound at one-sided corners), and after saturation it is zero. Select disjoint intervals of radius epsilon t_i(x_i) and fixed enlarged intervals covering the support, with bounded multiplicity, for a sufficiently small fixed epsilon. For clarity the usual greedy construction is finite since t_i>=h and the support is compact; process radius classes from largest to smallest, keeping a center only if its small interval is disjoint from all earlier ones. Maximality gives coverage by fixed enlargement and Lipschitz comparability on it; packing gives bounded multiplicity. A smooth partition of F_i subordinate to the enlarged intervals has kth derivative <=C_k t_i(center)^(-k), by division by the sum of covering bumps. Choose an extra slight enlargement for the integration estimate. The number of intervals is bounded by

    C int_(|z|<=2T_i+C) max(1,q_i(1+|z|)^(-K)) dz <= C q_i.       (6)

Indeed integrate 1/t_i over each disjoint small interval where the radius is comparable to its center value, and use T_i<=q_i, K>1. Each near piece has center x_i^*, radius t_i=t_i(x_i^*), and b_i=1+|(x_i^*-c_i)/h_i|. Its support is within C t_i of x_i^*, so 1+|z_i| is comparable to b_i. Add the one exact tail piece 1-F_i with center c_i, radius t_i=h_i and b_i=1+T_i; on its support 1+|z_i|>=b_i, and its kth derivative is bounded by C h_i^(-k). Both near and tail pieces satisfy

    t_i/h <= b_i^K,   t_i<=h_i.

Now take every product of the one-dimensional cutoff pieces, thus retaining their exact sum 1. Give the resulting piece isotropic center equal to the tuple of centers and radius r=max_i t_i. Define its amplitude

    A_cell=A product_i [(t_i/h_i)^(1/p) b_i^(-J)],                 (7)

with fixed Jp>1 (uniform on the chosen p-range). In isotropic normalized coordinates, the prefactor after division by A_cell is product_i [(r/t_i)^(1/p) b_i^J]. Derivatives of order k on H and on the partition cutoffs cost at most C(r/h)^k, because every h_i,t_i>=h. For any fixed isotropic Schwartz weight order M, the scaled distance in a near coordinate is bounded by a constant since r>=t_i; in a tail coordinate it is bounded by |z_i| since r>=h_i. Finally r/h<=max_i b_i^K. Hence the prefactor, all prescribed derivative factors and Schwartz weights are bounded by a constant times a fixed product of powers of 1+|z_i|. All these are absorbed by the available product decay of the derivatives of H, with a larger fixed M_0 in (5). This proves the uniform profile seminorm bounds. The actual pieces are Schwartz as smooth multiples of a Schwartz function with bounded derivatives for each fixed configuration.

For the amplitude estimate, in each coordinate the near disjoint small intervals and comparability of b_i over each such interval give

    sum_(near) (t_i/h_i) b_i^(-Jp)
       <= C int_R (1+|z|)^(-Jp) dz <= C,

and the tail contributes b_i^(-Jp)<=1. Taking the product proves sum_cell A_cell^p<=C A^p. Count (6), including the tail, proves the claimed finite budget. This works even if some q_i=1. The proof uses only a fixed dimension and finite seminorms, so no constant depends on the anisotropy ratios.

## 5. Heterogeneous count and application

For a tensor piece with scales h_i, the lifting charge satisfies

    product_i (h_i/h_min) = (product_i h_i) max_i h_i^(-d)
                  <= sum_i h_i^(1-d) product_(k!=i) h_k.

Sum over the full Cartesian family of indices. Each term factorizes into a one-dimensional weighted sum, so (4) gives (1). The amplitude budget follows by summing the lifting budgets and using the stable tensor partition. Thus the asserted profile decomposition is exact and uniform.

For nonresonant Hardy p apply A14's [separated-width profile-tree theorem](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1, abstract localized-profile criterion: for M profiles with bounded normalized Schwartz seminorms and arbitrary locations/widths, the bound is C(M/delta)^beta times (||S||_Hp+ell^p amplitude norm). The finite fixed-order interpretation is given in A80 [adaptive stable profiles](adaptive-stable-profiles-agent80.md), blob a15a776498fe3134162be20145ded5dbdf4b6a73. The present construction meets these requirements by choosing its fixed initial orders large enough; ||S||_p<=C||S||_Hp for Schwartz S in H_p. This proves (2). The isotropic profile theorem is invoked only for its stated nonresonant range.

A useful immediate extension is to a mixed-width or clustered sum S=sum_b S_b, if the whole group norms obey sum_b ||S_b||_p^p<=C||S||_p^p. Each group may have its own common width and Cartesian envelope, with separate L_(b,i), V_(b,i), M_b. Rescale the profiles critically within each width, then concatenate. Equation (2) holds with sum_b M_b, with no restriction on the number of groups beyond the assumed uniform stability. In particular it applies where the already-proved proper-flat transverse width-group stability or separated-cluster stability applies and each group satisfies the rectangle budget. This does not assume or establish general width-group stability, which is false in unrestricted settings.

## 6. Formal checks and remaining scope

The accompanying Lean file TensorProfile64.lean checks the finite weighted Cartesian factorization, multiplication of budgets, directional integer analogues, and the rank/volume minimum. All six declarations replay locally in Lean 4.36.0-rc2 with --error=hasSorry and only standard axioms (propext, Quot.sound). The continuum capacity theorem, cutoffs, tensor derivative inequality and lifting estimates are analytic proofs, not kernel-certified analysis. Their hypotheses are explicit above.

The theorem removes the previous Hardy logarithmic loss on bounded-overhead Cartesian product envelopes; it does not remove that loss on all lower ideals or bounded unions of rectangles without a stability assumption. Arbitrary sparse support may have a much larger full product envelope. The main sharp density gap in P5.3.1(d) remains open, as does external priority for this new partial result. No original count change.
