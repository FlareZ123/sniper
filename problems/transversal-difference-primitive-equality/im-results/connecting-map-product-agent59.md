# Connecting-map product bound for elementary nonsplit directions

Agent 59, 2026-12-07. Companion to [primitive equality classification](primitive-equality-agent59.md). Author-level, independent review pending.

Let G,H,Q,π,T,D_u be as in that proof. Fix a prime p, and define the F_p-linear connecting map β:Q[p]→H/pH by β(u)=p d+pH for any lift d of u. Well-defined and linear because two lifts differ by H. A nonzero u in its kernel has an order-p lift: p d=p h for some h∈H, so d−h has order p and projects to u. Conversely an order-p lift implies β(u)=0. Thus β is injective in a residual pair.

Let U≤Q[p] be an elementary subspace of dimension d≥1 on which β is injective. For any primitive T, write W for the span in U of the directions u with |D_u|=2, and r=dim W. Then

    Σ_(u∈U) |D_u| ≥ (2p−1)^r + 3(p^d−p^r) ≥ 3p^d−p−1.

Proof. Pick a basis u_1,...,u_r of W from the two-value directions (if r=0, W={0}). Write the increment function E_i(x)=s(x+u_i)−s(x)=a_i+ε_i(x)h_i with ε_i∈{0,1}, h_i∈H nonzero. On every u_i-cycle the sum of p increments is zero, so p a_i+k_i h_i=0 for the number k_i of ones. Since β(u_i)≠0, k_i cannot equal 0 or p. Reduction in H/pH gives β(u_i)+k_i h̄_i=0; the h̄_i are linearly independent. In particular the curl identity

    E_i(x+u_j)−E_i(x)=E_j(x+u_i)−E_j(x)

forces both differences zero, because their possibilities {0,±h_i} and {0,±h_j} have only zero in common. Thus on a fixed affine W-coset, ε_i depends only on the i-th coordinate. For any 1≤λ≤p−1, the λ-step window counts along a u_i-cycle are nonconstant: equality of consecutive counts would force ε_i(x+λu_i)=ε_i(x) identically, hence constant because p prime, contrary to 1≤k_i≤p−1. The counts range from 0 to λ<p, so at least two distinct residues occur modulo p.

For a direction v=Σ_i λ_i u_i, varying the independent input coordinates in a fixed W-coset realizes all combinations of these λ_i-step counts. The resulting increments differ by sums of count differences times h_i. Independence modulo pH ensures at least 2^wt(λ) distinct increments. Summing over W gives (1+2(p−1))^r=(2p−1)^r. Outside W each nonzero direction in U has size at least three by definition of W and primitive. This proves the first inequality.

For r=0 the bound is 3p^d−2≥3p^d−p−1. For r≥1, the function f(r)=(2p−1)^r−3p^r is nondecreasing: f(r+1)−f(r)=(p−1)(2(2p−1)^r−3p^r)≥0 because (2p−1)/p≥3/2 for p≥2. Hence f(r)≥f(1)=−p−1. This proves the second inequality.

Consequently any residual pair with quotient q satisfies

    δ(G,H) ≥ 2q−1 + Σ_(p|q) (p^d_p−p),

where d_p=dim_Fp Q[p]; indeed the distinct elementary primary subgroups Q[p] overlap only at zero, and each improves the baseline on its nonzero directions by at least p^d_p−p. This is strictly greater than 2q−1 for every noncyclic Q. More generally the same improvement applies for primitive T on any subspaces of injective β, regardless of split factors. For square-modulus rank d the bound specializes to 3p^d−p−1, extending the source's rank-two deterministic estimate to arbitrary rank.

## One collinear direction: higher-rank conjecture reduction

For G=(Z/p²)^d, H=pG identify H with F_p^d by multiplication by p. Suppose one nonzero corrected derivative image is contained in an affine line. The line direction must be parallel to its quotient direction u, since the cycle sum of corrected increments is −u and p times any fixed correction vanishes. No singleton image is possible. Rebase by an invertible linear automorphism so u=e_1. The other d−1 coordinates of the increment E_u are fixed elements of pG, say p c. Apply the high shear on G sending (x_1,x') to (x_1,x'−p c x_1). Then E_u has zero in the last d−1 coordinates. Thus in each quotient slice j∈F_p^(d−1), the last d−1 lifted coordinates are constant g(j), forming a transversal S for the lower-rank quotient; the first coordinates form a cyclic transversal A_j of C_(p²) modulo p.

For any pair A_j,A_k of cyclic transversals, |A_j−A_k|≥2p−1. Indeed, if their difference stabilizer is nonzero it contains pC_(p²), and the difference projects onto every residue class, so is the entire C_(p²). Otherwise Kneser's theorem gives the bound |A_j|+|A_k|−1. For each distinct v∈S−S choose one pair j,k realizing it; the corresponding difference fibre of T−T over v contains A_j−A_k. Therefore

    |T−T| ≥ (2p−1)|S−S| ≥ (2p−1)δ_(d−1).

In particular in rank 3 (odd p), the now externally proved rank-two value implies the full box bound whenever even one direction has a collinear image. The rank-two all-prime formal proof is prior external work (dossier). A genuine higher-rank counterexample with d=3 must have all nonzero derivative images noncollinear, hence at least three values. For p=3 any image with ≤4 values lies in an affine plane: an affinely independent k-vertex image has uniquely determined cycle multiplicities modulo p by the cycle-sum relation, and none can be zero modulo p unless absent globally (multiplicity p would give zero cycle sum). Thus every globally used vertex occurs in each p-cycle, implying k≤p. In dimension three this excludes an affinely independent four-point image for p=3. This is a structural reduction, not a complete solution of Conjecture 8.2.
