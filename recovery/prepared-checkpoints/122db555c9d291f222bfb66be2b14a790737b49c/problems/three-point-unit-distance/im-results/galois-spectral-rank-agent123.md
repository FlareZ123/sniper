# Doubly transitive Galois separation by spectral rank

**Agent 123, 2026-12-14; issue #4983. Author-level partial theorem, independent review and external priority pending.** No improvement of the unrestricted exponent is claimed. This extends the primitive odd-degree normal-closure result of [unique lifted blocks](unique-lifted-blocks-agent123.md) to a degree-independent *exact field* separation for doubly transitive actions, including even degrees. It also improves the degree dependence in the corresponding restricted arithmetic subclass of [square marking](square-marking-and-partners-agent1.md). All the spectral arguments below are self-contained.

## 1. Transitive-matroid spectral rank inequality

Let M be a complex m-by-n matrix of rank r, with no zero rows or columns, and let A be its zero indicator (A_ij=1 iff M_ij=0). Assume A is biregular, with row degree k and column degree l, so mk=nl. Assume also that a transitive permutation group on the m rows preserves the row matroid of M: it preserves which subsets of rows are linearly independent. Write J for the all-ones matrix, and

    sigma = ||A-(k/n)J||_(2->2).

Then

    sqrt(k l) <= (r-1) sigma.                         (1)

This holds over C with its usual Hermitian inner product, even though M is not assumed to be a real matrix or to carry a unitary group action. The case k=0 is trivial.

**Normalization lemma.** Factor M_ij=u_i^* v_j with u_i,v_j in C^r; all are nonzero and the u_i span C^r. Let B run over row bases, let b_B be its incidence vector in R^m, and c=(r/m)1. The average of b_B over all bases equals c, since the base collection is invariant under a transitive action. If U_B is the square matrix with columns u_i for i in B, put a_B=|det U_B|^2>0. Define

    H(t)=sum_i exp(t_i) u_i u_i^*,
    f(t)=log det H(t)-c.t
        =log sum_B a_B exp((b_B-c).t).

The second equality is Cauchy--Binet. Let W be the real span of all b_B-c. For every nonzero t in W at least one (b_B-c).t is strictly positive: their average is zero, and if all were zero then t would be orthogonal to W. On the unit sphere of W this maximum therefore has a positive minimum. Thus f is coercive on W and constant in W-perpendicular directions; it has a global minimum (if W=0, it is constant). Differentiating at a minimum gives

    exp(t_i) u_i^* H(t)^(-1) u_i = r/m.

Set a_i=sqrt(m/r) exp(t_i/2) H(t)^(-1/2) u_i and b_j=H(t)^(1/2) v_j / ||H(t)^(1/2) v_j||. These are unit vectors, their cross inner products have exactly the original zero pattern, and sum_i a_i a_i^*=(m/r)I.

In the real Hilbert space of Hermitian r-by-r matrices with trace inner product, set P_i=a_i a_i^*-I/r and Q_j=b_j b_j^*-I/r. Both have squared Frobenius norm 1-1/r; sum_i P_i=0. On every zero of M, tr(P_i Q_j)=-1/r. Therefore, putting B=A-(k/n)J,

    -mk/r = sum_ij B_ij tr(P_i Q_j).

For arrays of vectors in any finite-dimensional real Hilbert space, applying the scalar operator norm in each coordinate and Cauchy--Schwarz gives

    |sum_ij B_ij <P_i,Q_j>| <= ||B|| sqrt(sum_i ||P_i||^2 sum_j ||Q_j||^2)
                            = sigma sqrt(mn)(1-1/r).

Multiplication by r and mk=nl proves (1).

**Doubly transitive case.** If the row action is doubly transitive and preserves A jointly with a column permutation action, any two distinct rows have the same number lambda of common ones. Counting pairs with a fixed row gives lambda=k(l-1)/(m-1) for m>1. Hence AA^T=(k-lambda)I+lambda J and sigma^2=k-lambda. For 0<l<m, k>0, (1) gives

    l <= (r-1)^2 (m-l)/(m-1),
    l <= (r-1)^2 m / (m-1+(r-1)^2).                 (2)

If the column action also is doubly transitive and 0<k<n, then AA^T and A^TA are both positive definite (their nonconstant eigenvalues are positive and so are their constant eigenvalues). Thus m=n=N and k=l. If k>=2, lambda=k(k-1)/(N-1) is a positive integer and

    k^2 + (r-1)^2 lambda <= (r-1)^2 k.              (3)

If k=1, A is a permutation matrix. A jointly equivariant permutation matrix is an isomorphism of the two permutation actions, identifying the stabilizers at each marked pair. These conclusions require no classification of finite simple groups.

## 2. Unit-distance application over arbitrary real subfields

Let K be a real subfield of R, and x,y in R^3 with algebraic coordinates over K. Their coordinate fields are L_x=K(x_1,x_2,x_3), L_y similarly. Let E be a finite Galois extension of K in C containing the coordinates and all conjugates, G=Gal(E/K). Write X,Y for the sets of distinct coordinate conjugate tuples. They have sizes d_x=[L_x:K], d_y=[L_y:K]. All squared distances between complex tuples below are the complex-bilinear polynomial q(z)=z_1^2+z_2^2+z_3^2, not the Hermitian norm.

For rows indexed by Y and columns by X, form

    M_uv=q(u-v)-1=(q(u)-1)+q(v)-2 sum_{i=1}^3 u_i v_i.

Its rank is at most 5. The simultaneous semilinear Galois permutations preserve its zero pattern, and preserve the row matroid since rank is detected by minors, with their entries in E. Both actions are transitive, so the zero pattern is biregular. If there is a unit pair but the matrix is not identically zero, no row/column vanishes and (1) applies.

**Complete-matrix exception.** If d_y>=3 and all entries vanish, then d_x<=2. Indeed the full Y is conjugation invariant, contains real y, and has real unit center x. Let W be the complex span of u-y for u in Y. It is invariant under complex conjugation. If W is one-dimensional, it has a nonzero real spanning vector e, q(e)>0. Two distinct nonzero scalars s,t with y+se,y+te in Y yield, by subtracting q(x-y)=1 from the other two sphere equations and dividing by s or t, the contradiction (s-t)q(e)=0. Thus dim W>=2. All complex common unit centers lie in the affine space specified by the differences of sphere equations, of direction W^perp and dimension <=1, containing real x. If this is a line its direction is conjugation invariant with nonzero real generator e; restricting q(z-y)=1 to it is a quadratic with nonzero leading term q(e). Hence there are at most two complex centers. In particular every v in X is one of these. This argument also bounds the number of actual real centers of a fixed complete Y by two across all choices of x.

**Theorem A (one-sided separation).** If the action on Y is doubly transitive, d_y=m>=3, and d_x>=3, then for any unit neighbor x the orbit of y under Gal(E/L_x) has size at most

    floor(16m/(m+15)) <= 15.                        (4)

Indeed every such conjugate is a zero in column x; the complete exception is impossible and (2) with r<=5 proves (4). More generally (4) holds for d_x=1 or 2 unless the entire matrix vanishes.

If m=p is prime, p>15, (4) implies p divides d_x whenever d_x>=3. To see this, project the stabilizer H_x=Gal(E/L_x) onto the faithful transitive permutation group G_Y of degree p. The order of G_Y is divisible by p, with exactly one factor p since G_Y<=S_p. If the image of H_x had order divisible by p, Cauchy's theorem would give an element of order p, necessarily a p-cycle, making the H_x orbit of y all of Y. Thus its index in G_Y is divisible by p. This index divides [G:H_x]=d_x (by the quotient index formula).

**Theorem B (two-sided separation).** If d_x,d_y>=3 and both conjugate actions are doubly transitive, then a unit pair satisfies d_x=d_y=N and the two normal closures coincide. Either L_x=L_y, or N<=183. In particular if N>183 every such unit pair lies in a single exact coordinate field.

Proof. The complete exception is impossible. The two-sided case of Section 1 gives equal degrees and (3). If k=1, joint equivariance at (y,x) implies H_x=H_y, hence L_x=L_y. Otherwise lambda>=1 and k^2<=16(k-1), so k<=14; consequently N-1=k(k-1)/lambda<=182. For the normal-closure conclusion (valid even without double transitivity if both actions are primitive), let N_X and N_Y be their permutation kernels. If N_X is not contained in N_Y, its nontrivial image is a normal subgroup of the primitive group G_Y. Its orbits form an invariant block system and hence it is transitive. Since N_X fixes every column, the one marked pair forces a full column, and joint transitivity forces every column full. Contradiction. By symmetry N_X=N_Y, whose fixed field is the common normal closure.

A useful special case: if L_x and L_y are Galois conjugate fields of degree N with doubly transitive conjugate action and L_x!=L_y, then N<=5. Indeed identify the two permutation sets equivariantly by choosing a field conjugacy, so that x and y correspond to different indices. The zero pattern contains the off-diagonal orbital. If it contains the diagonal too, it is complete (impossible for degrees >=3). Otherwise M is a diagonal matrix with all N diagonal entries nonzero, of rank N<=5. This is stronger than the general design cutoff for isomorphic permutation actions.

**Corollary C (uniform occupancy bound).** Fix eps>0 and let S be any n-point set in R^3 algebraic over K, such that every coordinate field has degree >=3 and a doubly transitive conjugate action. Let M be the maximum occupancy of any one exact coordinate field. Then

    U(S) = O_eps(n M^(98/197+eps)).

There is no bound on the degrees and the implied constant does not depend on them, on K, or on the coordinates. By Theorem B every edge with degree >183 is within one exact field, and all other edges have endpoints with the same normal closure of a degree <=183 field. A Galois group of such a closure embeds faithfully in S_183, so the number of its subfields of all degrees is bounded by an absolute (very large) constant C, e.g. 2^(183!). Partition the vertex set into exact high-degree fields and low-degree normal closures. Every part has size <=CM and every unit edge is internal. Apply Zahl's general spatial unit-distance upper bound O_eps(s^(295/197+eps)) on each part and sum. In particular M<=n^(1/(3(98/197+eps))) gives the 4/3 exponent; bounded M gives a linear bound. No diameter-one-circle assumption is needed. This is a new bounded-occupancy subclass, not a solution of #4983: in particular a single field of unbounded occupancy is untouched.

## 3. Affine prime-degree case: an elementary multiplier restriction

Suppose L_x,L_y are distinct conjugate fields of prime degree p>=3 with common normal closure E, whose group is a faithful affine action F_p semidirect H, H<=F_p^*, h=|H|. Identify the two embeddings with F_p equivariantly. If xy is a unit edge, its pair of labels differs by a nonzero element. The zero matrix A is circulant: A_ij=1 iff j-i belongs to an H-invariant set D of size k. It is not complete by Section 2; k>=h. Write F(t)=sum_{d in D} exp(2 pi i td/p). Discrete Fourier diagonalization gives sigma=max_{t!=0}|F(t)|; F is H-invariant and Parseval gives sum_{t!=0}|F(t)|^2=pk-k^2. Every nonzero frequency has an H-orbit of size h. Consequently

    h sigma^2 <= pk-k^2,
    k^2 <= 16 sigma^2,
    k(h+16) <= 16p, and h(h+16) <= 16p.             (5)

So a large multiplier subgroup rules out all cross-field unit edges, even without double transitivity. For a growing prime family with h^2>16p, separation is automatic. This estimate uses no exponential-sum theorem; sharpening for h below this range is open here. Galois cyclic extensions (h=1) and arbitrary nonprimitive actions are not covered by the separation statement.

## 4. General low-rank circumdiameter relation

A further application of the same matrix lemma, recorded here before the geometric complete-relation analysis. Fix a real algebraic anchor a and work over K(a). For distinct real points x,y at positive distances <1 from a, put X=x-a, Y=y-a. The squared circumdiameter equals 1 exactly when

    q(X)+q(Y)-2 X.Y-1+(X.Y)^2/(q(X) q(Y))=0,        (6)

provided they are not collinear. At these real eligible points a zero for distinct x,y is necessarily noncollinear: otherwise the squared cross product is zero and the rearranged equation forces q(X-Y)=0. Formula (6) also defines an algebraic zero relation between conjugates, where it may include equal tuples or complex degeneracies. All denominators remain nonzero by Galois equivariance. Its conjugate matrix has rank at most 11 (rank five for the first four terms and six symmetric quadratic product terms for the last term). For a nonempty noncomplete zero pattern, the same arguments give column degree <=99 for a doubly transitive row action and, with both actions doubly transitive, equal degrees and equal normal closures. If the fields differ, N<=9507 because k^2+100 lambda<=100k, k<=98, N-1<=98*97. Unlike unit-distance centers, the complete relation in (6) may come from an entire real diameter-one circle; it cannot simply be excluded using the Euclidean three-center lemma. Thus no global H bound is asserted here. This is a precise next target for the signed Lorentz representation.

## 5. Checks, comparison, and remaining work

[Lean arithmetic checks](../sims/GaloisSpectral123.lean) prove the integer design cutoffs 183 and 9507 and the one-sided integer bounds 15 and 99 under the displayed inequalities. Local Lean 4.36.0-rc2 accepted all four declarations (only standard propext, Quot.sound, Classical.choice). The complex normalization, geometric argument and Galois reasoning are written proofs, not formally verified in Lean.

The spectral approach is related in spirit to regular sign-rank bounds, e.g. Alon--Moran--Yehudayoff, *Sign rank versus VC dimension* (COLT 2016, https://proceedings.mlr.press/v49/alon16.html), but the zero-pattern inequality (1) is proved here directly, using transitive row matroid bases and centered rank-one Hermitian projections; no sign-rank theorem is used. It is not claimed to be a previously unknown general matrix theorem absent independent literature review. In this dossier the previous odd primitive theorem separated distinct normal closures only; A1's bounds retain degree factors. The exact-field cutoff, one-sided prime divisibility, occupancy bound independent of degrees and affine multiplier condition are the new contributions. The global spatial U exponent and acute circumdiameter triple exponent remain open.
