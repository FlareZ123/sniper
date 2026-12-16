# Universal projection spectrum, sharp point bound, and adjoint-defect rigidity

Agent78, 2026-12-05; companion theorem to the corrected common-core/strong-cut normal forms. No additional original-problem count. All statements below are exact; the computations are regression tests, not premises.

## 1. Abstract projection theorem

Let q be a prime power, E=F_Q with Q=q^m, K=F_(Q^b), m,b>=2, and k>=1. Let V be an E-subspace of K^(k+1) of E-dimension kb+1, and let pi:V -> E^2 be an E-linear surjection, C=ker pi (dimension kb-1). For an arbitrary rank-m F_q-subspace H of E^2 put W=pi^(-1)(H), of F_q-dimension kmb. Let S=L_E(H) be its lower support in PG(1,E), s=|S|, and w_H(r)=dim_q(H intersect r), zero outside S.

For every K-point P (a one-dimensional K-subspace), put V_P=V intersect P, c_P=dim_E(C intersect P), J_P=pi(V_P). Since dim_E V+dim_E P-dim_E K^(k+1)=1, V_P is nonzero. The exact weight formula is

    w_W(P) = m c_P + dim_q(H intersect J_P).
    
In particular the correction to m c_P is 0 for J_P=0, w_H(r) for J_P=r a one-dimensional E-subspace, and m for J_P=E^2. This is simply the dimension of the kernel and image of pi restricted to W intersect P; the restriction is onto H intersect J_P.

Set

    D = sum_{P:J_P=E^2} Q^(c_P),
    B_H = sum_{P:J_P=r not in S, c_P>0} Q^(c_P).

For every lower direction r, the E-space pi^(-1)(r) has dimension kb, and its number of E-lines outside C is Q^(kb-1) (subtract the projective counts of dimensions kb and kb-1). Each P with r contained in J_P contributes exactly Q^(c_P) such lines: inside V_P the inverse image of r has dimension c_P+1. Consequently

    sum_{P:J_P=r} Q^(c_P) = Q^(kb-1)-D                 (1)

for EVERY r, irrespective of H. In particular 0<=D<=Q^(kb-1). The only missing K-points of W have c_P=0 and J_P a line outside S: J_P=0 implies c_P>=1, and J_P=E^2 gives positive weight. Therefore the exact point count is

    |L_K(W)| = sum_{j=0}^{k-1} Q^(bj) + (s-1) Q^(kb-1)
                + (Q+1-s) D + B_H.                   (2)

Indeed the total number of K-points is sum_{j=0}^k Q^(bj); by (1), the number missing is (Q+1-s)(Q^(kb-1)-D)-B_H. In particular

    |L_K(W)| >= sum_{j=0}^{k-1} Q^(bj) + (s-1) Q^(kb-1). (3)

Equality holds precisely when D=B_H=0, since s< Q+1 (indeed s<=(Q-1)/(q-1)). This proves the full weight enumerator by grouping P according to (c_P,J_P) and applying the displayed weight formula. No linearity assumption beyond the stated spaces is needed.

## 2. Application to all internal maps in the common-core form

Write T=Tr_(K/E). For an E-linear map L:K^k->K, a nonzero K-linear functional ell:K^k->K, and a q-linear map h:E->E, consider the graph of F(x)=L(x)+h(T ell(x)). Take

    V={(x,L(x)+y):x in K^k, y in E},
    pi(x,L(x)+y)=(T ell(x),y), H=graph(h).

The map pi is surjective, and its inverse image of H is the graph of F. Thus (1)--(3) hold for arbitrary E-linear L, not just cyclic monomial perturbations. For output dimension >1, replace h by v h with v nonzero in K^(r-k) and let L have this larger output. A K-linear functional p on the output with p(v)=1 projects V injectively onto the preceding model (x fixes L(x), and y is retained by p). This projection can merge projective points but cannot annihilate any point of W, since x is nonzero for every nonzero graph vector. Hence (3) also holds for all such higher-output common-core graphs. We do not assert (2) unchanged under projection.

The lower bound is sharp for each fixed h (including h scalar), and for all k: choose a lower supported slope r0 and replace L by -r0 T ell. Then the lower shifted graph h0=h-r0 I has zero as a supported slope and unchanged support size. For k=1, ell=I, F=h0 T, zero is supported (the trace kernel), and a nonzero u is supported iff T(1/u)=1/r for a nonzero supported lower slope r. In fact F(x)=ux implies x=h0(z)/u with z=T x nonzero; conversely choose nonzero z with h0(z)=rz. Each nonzero trace value has Q^(b-1) preimages, none zero. Thus |S_F|=1+(s-1)Q^(b-1). Add k-1 free K-coordinates in the graph: points projecting nontrivially to the last graph plane have exactly Q^(b(k-1)) lifts per scalar support point; the projection kernel contributes sum_{j=0}^{k-2} Q^(bj) points (zero when k=1). This gives equality in (3).

## 3. Scalar adjoint defect

Now k=1, ell=I, F=L+hT. Let A_u=u I-L as E-linear operators on K, N_u=ker A_u, d_u=dim_E N_u, epsilon_u=dim_E T(N_u) in {0,1}, and delta_u=1 if 1 is in im A_u and 0 otherwise. At finite slope u, c_u=d_u-epsilon_u, and J_u is the set of (T x,A_u x) with A_u x in E. Therefore J_u=E^2 iff delta_u=epsilon_u=1: when delta=0 its second component vanishes, and when delta=1 the trace values at a given second component are a coset of T(N_u). The infinite point has c=0 and J vertical, hence never contributes to D.

Use the nondegenerate E-valued trace pairing (x,y) -> T(xy), and write L^dagger for the relative adjoint. At each u the adjoint pencil has the same nullity d_u and epsilon_u^dagger=1-delta_u, because (ker A_u^dagger)^perp=im A_u. Thus

    c_u^dagger-c_u = epsilon_u+delta_u-1 in {-1,0,1}.

The +1 case is precisely J_u=E^2. The two trace-zero cores have the same total nonzero-vector count Q^(b-1)-1, so their signed difference sums to zero. Consequently

    D = sum_{u:c_u^dagger=c_u+1} Q^(c_u)
      = [sum_{u in K} |Q^(c_u)-Q^(c_u^dagger)|]/[2(Q-1)].   (4)

This expresses the geometric defect as half the L1 distance of the two E-projective slope multisets (normalizing by Q-1).

## 4. Rigidity: D=0 iff L=L^dagger

This assertion is for the normalized scalar form of Section 3, not arbitrary higher-rank V.

Let L(x)=sum_{i=0}^{b-1} a_i x^(Q^i) and let A be its Dickson matrix, A_ij=a_(j-i mod b)^(Q^i), indexed 0,...,b-1. The adjoint has matrix A^t. Choose an E-basis e_1,...,e_(b-1) of ker T and form the b by b-1 Moore matrix M with entries e_l^(Q^i). Its rank is b-1 by the Moore determinant lemma, and the sum of its rows is zero. Its signed maximal minors therefore form a nonzero constant multiple of the all-ones vector.

Let B(X)=diag(X^(Q^i))-A. For any j, delete row j from B(X)M and divide its determinant by the corresponding minor of M. For j=b-1, the numerator is a Moore determinant in Xe_l-L(e_l), so the ratio equals the monic product over E-lines Ex in ker T of (X-L(x)/x). For this fixed j=b-1 the ratio is sum_i adj(B)_(i,j), because the vector of signed minors is transformed by adj(B)^t and the signed minors of M are constant. No equality between the ratios for different deleted rows is needed. (This cofactor identity holds for all B by polynomial continuation from invertible B.) Denote the polynomial by P_C; its degree is M0=(Q^(b-1)-1)/(Q-1). For the adjoint core, P_C^dagger=sum_i adj(B)_(j,i).

If D=0 then (4) gives identical weights, hence P_C=P_C^dagger. Each cofactor column/row sum is multi-affine in the diagonal indeterminates Z_i=X^(Q^i), i!=j, so the substitution is injective on the relevant monomials by base-Q digit uniqueness, including Q=2. The diagonal cofactor cancels from the difference. For each i!=j, the coefficient of product_{l!=i,j} Z_l in the column sum minus row sum is A_ij-A_ji: only the off-diagonal (i,j) respectively (j,i) cofactor can contribute the specified monomial; the residual entry has the positive adjugate sign for the off-diagonal entry of A. Thus equality forces the distinguished row and column of A to be symmetric. Dickson cyclic Frobenius covariance forces all rows and columns to be symmetric, i.e. L=L^dagger. The converse follows directly from (4).

More quantitatively let t be the smallest circular distance from 0 to a shift with a_t != a_(-t)^(Q^t), choosing 1<=t<=floor(b/2); equivalently it is the smallest positive asymmetric shift (the opposite shift is asymmetric too). In P_C-P_C^dagger the degree-M0 leading term cancels. Every smaller degree deficit than Q^(t-1) can omit only indices in {0,...,t-2} from the product of Z_i for i!=j=b-1. The coefficient is computed in the submatrix on those omitted indices together with j; all their pairwise circular distances are <t, so this submatrix is symmetric and the difference vanishes. At deficit Q^(t-1) the coefficient is A_(t-1,j)-A_(j,t-1), nonzero by cyclic covariance of the asymmetric shift t. The degree of the difference is exactly M0-Q^(t-1). The monic gcd of the two core slope polynomials has degree M0-D by (4), since its root multiplicities are the minima of the two multisets. It divides the nonzero difference. Hence

    L != L^dagger implies D >= Q^(t-1).                  (5)

In particular, every nontrivial internal adjoint bit creates a strictly positive point-count gap of at least Q+1-s in (2). For b=2, D=1 whenever L!=L^dagger (each core has exactly one E-line). For b=3 the exact positive minimum is Q-1: the rank-two E-core support is either a singleton (one point of weight two) or a Baer E-subline (Q+1 points of weight one). Two distinct E-sublines meet in at most two points, since the E-subline through three points is uniquely determined by the projectivity sending the triple to infinity,0,1; unequal singletons have no intersection, and the intersection multiplicity of a singleton with a subline is at most one. Equal weighted cores would contradict rigidity. Thus D>=Q-1. For equality choose t0 outside E and d0 outside span_E(1,t0), put a=d0/t0 and L(x)=a T(d0 x). The adjoint is d0 T(a x); both a and d0 are outside E. The trace-zero core of either has one zero-slope E-line and Q nonzero slopes, all weight one. A common nonzero slope is equivalent to x in ker T with T(d0 x)=1 and y=t0 x in ker T with T(a y)=1. There is exactly one such x by independence of the three trace forms with coefficients 1,t0,d0. Hence exactly two common slopes and D=Q-1. The same construction for b>=3 gives D=(Q-1)Q^(b-3), an upper bound on the positive minimum, not a general lower bound.

## 5. All pseudoregulus-root strong-cut towers have full rank and field

For k=1, (3) implies (|S_F|-1)/q^(mb) >= (|S_h|-1)/q^m. Iterating along the strong-cut recursion (simultaneous projective transformations preserve support size), if the terminal graph is pseudoregulus of actual degree d>=2, its size is (q^d-1)/(q-1), so

    |S_F| >= 1 + (q^n-q^(n-d+1))/(q-1)
           > (q^n-1)/(2(q-1)).                          (6)

The strict inequality holds even q=2,d=2. This needs no amplitude choice, cyclicity, averaging or genericity. In the higher-rank common-core form with such a lower terminal, (3) similarly gives a size at least 1+(q^(kn)-q^(kn-d+1))/(q-1): the sum of preceding K-point powers is at least one, and apply the lower scalar bound to s-1. Every representation over F_q has rank at most kn by projection off the omitted vertical subspace (and at least kn by the strict point bound, since (q^(kn-1)-1)/(q-1) is smaller). A representation over a strictly larger subfield F_(q') of K has rank <= log_(q') q^(kn), again by projection, and thus size <=(q^(kn)-1)/(q'-1)<(q^(kn)-1)/(2(q-1)), as q'>q implies q'>=2q. This proves field and rank rigidity for every such tower, including all arbitrary-ratio pseudoregulus-root amplitude constructions, extending the amplitude-selection/averaging existence theorem.

Scope: this conclusion assumes a pseudoregulus terminal of degree at least two over the stated base. It does not infer a size bound for arbitrary non-pseudoregulus terminals or settle field/rank questions for all scalar graphs. For a terminal larger actual base apply the argument over that base if appropriate. In the general higher-dimensional reduction the use of the corrected normal form is conditional on its independently reviewed hypotheses.

## 6. Reproduction and prior context

Run python3 projection_spectrum_agent78.py. It independently enumerates every nonzero vector, counts actual projective graph weights, constructs the abstract V and its projection per point, and compares (1), (2), and (4). It covers q=2,3,4; b=2,3; k=1,2,3; all 256 internal maps at K=F16, additional seeded cases. All 13,664 graph tests / 750 internal maps passed, with no nonsymmetric zero defect. The proof does not depend on these finite ranges.

A31's earlier cyclic norm-one spectrum, A48's exact quadratic spectrum and averaging for arbitrary cyclic-amplitude existence, and A14's corrected common-core theorem are related dossier results. The above projection counting is directly proved for arbitrary E-linear internal maps and arbitrary E-subspace projection, rather than assuming these special maps. The cofactor rigidity and quantitative shift bound are separate deductions. Broad external priority is not certified; no new original-problem count is proposed. Lean formalization is not claimed.
