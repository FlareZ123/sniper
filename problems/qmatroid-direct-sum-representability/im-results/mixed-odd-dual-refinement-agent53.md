# Odd mixed endpoint: dual-intersection dichotomy and quotient rank-metric code (Agent 53)

Author-level theorem, 2026-12-08. Companion to [the odd-endpoint normal form](mixed-odd-normal-agent53.md), [the even-endpoint dual formulation](mixed-endpoint-agent53.md), and the [polynomial barrier](polynomial-barrier-agent53.md). Does not claim another original problem or settle unrestricted nonbinary degree nine.

Let F=F_q, K=F_(q^9), r of degree nine, D=F+Fr. Suppose a five-dimensional F-space S in K² represents the mixed rank-two/height-two pair: for every nonzero u in S, the determinant space [u,S] has dimension four and [u,S] ∩ r[u,S]=0. Equivalently S+rS+tS is direct for every t outside D. In particular S is K-scattered. Write [x,y] for the two-by-two determinant, use the alternating nondegenerate pairing Tr_{K/F}[x,y], and write P_j=span_F(1,r,...,r^j). Set R=(S+rS)^perp and A=R∩r^(-1)R=(S+rS+r²S)^perp. Then dim R=8, dim A=3. If η=1/p'(r) for the minimal polynomial p of r, H=(P_2)^perp_scalar=η P_5, since Tr(η r^i)=0 for i≤7 and =1 for i=8 (Lagrange interpolation). For each nonzero z in A, [S,z] is a five-space contained in H; injectivity follows because a K-line through a nonzero u in S meets R in only one F-dimension, whereas z,rz would give two.

The earlier odd normal form proves that A spans K²: if A lies in one K-line, its scalar three-space L has L+rL+r²L of dimension at least five (multiplication by a full-degree r has no proper invariant nonzero subspaces, so two successive additions each increase dimension unless the whole field is already reached). Orthogonality to the five-space [S,z] would force dimension at most four, contradiction. Thus choose two K-independent vectors in A to obtain injective row projections into P_5.

## 1. Non-scattered branch: a forced full progression

Suppose A is not K-scattered. It has a unique K-line of F-weight two, since two two-dimensional subspaces of a three-space have nonzero intersection and distinct K-lines intersect only in zero. Weight three is impossible by the K-span-two conclusion. Choose z,αz independent in A. Then X=η^(-1)[S,z] is a five-space in P_5 and αX⊂P_5. Under the scalar pairing Tr(η xy), the orthogonal of P_5 is P_2. Therefore

    dim(P_5∩α^(-1)P_5)=9−dim(P_2+αP_2) ≥5,

so dim(P_2∩αP_2)≥2. Write α=a(r)/b(r) with coprime a,b in F[T] of degrees ≤2, using any nonzero element of that intersection and cancelling their polynomial gcd; evaluation of the denominator is nonzero. Put d=max(deg a,deg b). If h,k in F[T] have degree ≤2 and αh(r)=k(r), then a h=b k as polynomials (degree at most four, less than nine). Coprimality gives h=b c, k=a c and deg c≤2−d. Hence dim(P_2∩α^(-1)P_2)=3−d. The lower bound two and α outside F force d=1. The independent linear polynomials a,b form a basis of P_1. Similarly, for h,k of degree ≤5, the polynomial identity holds since degree ≤6<9; the whole intersection P_5∩α^(-1)P_5 is b(r) P_4, of dimension five. Consequently X=b(r)P_4.

With z_0=z/b(r), the weight-two line of A has intersection exactly D z_0; also [S,z_0]=η P_4. Choose z' in A outside this K-line and use the invertible K-coordinate transformation ([s,z_0]/η,[s,z']/η). In these coordinates S is the graph of an injective F-linear map f:P_4→P_5. Conversely, if a valid S has this graph form, the scalar-pairing normalization shows that its trace-dual intersection contains a weight-two line: in these coordinates take the annihilator of the three translates with Tr(η[x,y]) (changing pairing by a nonzero scalar merely scales the dual spaces). The vector (0,1) and its r multiple annihilate S+rS+r²S since the first projection is P_4, and its three translates project to P_6 orthogonal to P_1. Thus the graph form characterizes this branch, up to invertible K-coordinate changes.

Write f_i=f(r^i) for 0≤i≤4 and δ_i=f_(i+1)−r f_i for 0≤i≤3. The four δ_i belong to P_6. The eight vectors δ_i,rδ_i are independent: as vertical vectors in S+rS+r²S they are respectively s_(i+1)−r s_i and r s_(i+1)−r² s_i, with s_i=(r^i,f_i). A linear relation first projected to the direct S and r²S components forces all coefficients zero. Their span is P_7, since all eight belong there. In particular

    span_F(δ_0,...,δ_3) ⊕ r span_F(δ_0,...,δ_3)=P_7,
    S+rS+r²S=P_6 × P_7.

The latter follows by dimension and containment (15=7+8). This gives an exact polynomial convolutional normalization: the five graph columns multiplied by 1,T,T² form an F-basis of the polynomial pairs of degrees at most six and seven. No modulus reduction occurs in this triple. The remaining t outside P_2 still require the genuine field-level criterion.

## 2. Scattered branch: three dual translates must be independent

Suppose A is K-scattered. Choose an F-basis z_1,z_2,z_3 with z_1,z_2 K-independent; write z_3=a z_1+b z_2. The unique K-relation has coefficient rank three over F: otherwise an invertible F-basis change makes one coefficient zero, giving a K-dependence between two F-independent vectors of A, impossible.

If A+rA+r²A were not direct, a nonzero relation among this basis would have all coefficients in P_2. Since their F-rank is three, they are a basis of P_2. By an invertible F-basis change arrange the relation to be z_3=r z_1+r² z_2, with the first two vectors K-independent (all three coefficients nonzero and A spans K²). For any s in S put x=[s,z_1]/η, y=[s,z_2]/η. We have x,y and rx+r²y in P_5. All products have degree ≤7<9, so comparing coefficients of T⁷ and T⁶ gives y∈P_4 and x+ry∈P_4. The invertible K-linear coordinate map s↦(x+ry,y) would therefore put S in P_4×P_4. Its three translates by 1,r,r² lie in P_6×P_6, of F-dimension 14, contrary to their required direct dimension 15.

Thus dim(A+rA+r²A)=9 in the scattered branch. In particular S is contained in the nine-dimensional orthogonal (A+rA+r²A)^perp, whereas S+rS+r²S=A^perp. Equivalently, if z_3=a z_1+b z_2, its K-relation coefficient space span_F(1,a,b) cannot be a scalar multiple of P_2. This rules out an entire dual-relation orbit without finite enumeration.

## 3. Quotient rank-metric characterization, including both endpoints

More generally let K=F_(q^m), b≥2, r outside F and let G be the rank-two K-linear map K^b→K² with columns an F-basis of S. Assume the same mixed criterion, now dim_F[u,S]=b−1 and [u,S]∩r[u,S]=0. Let N=ker_K G, and apply the componentwise quotient π:K^b→(K/D)^b. Then π restricted to N is injective (S+rS is direct). Its image C is an F-linear matrix code of (m−2) rows and b columns, dimension m(b−2), with rank at least two for every nonzero word: a rank-one quotient word means its coefficient vector belongs to (D+Ft)^b for some t outside D, violating directness of S+rS+tS. Conversely injectivity and this rank condition imply the directness of all those triples and hence the mixed criterion. Deleting any one column is injective on C, giving the elementary Singleton inequality m(b−2)≤(m−2)(b−1), or m≥2b−2.

At m=2b−2 this is an MRD code (for b≥3); at m=2b−1 its dimension is exactly one below the deletion bound. Under the trace pairing the dual quotient code is

    C^perp = N^perp ∩ (D^perp_scalar)^b
           = { ([z,s_1],...,[z,s_b]) : z∈R },

where R=(S+rS)^perp, since the K-orthogonal of N is the row space of G, which is also its F-trace orthogonal (multiply N by all K-scalars). This identification is injective because the columns K-span K². For every nonzero z the rank is b or b−1, as S is K-scattered. A rank-(b−1) word occurs precisely when z is on a K-line through S. For each such line K u, R∩K u has dimension m−2(b−1) by scalar trace orthogonality to [u,S]+r[u,S]. The different lines are disjoint except zero, so the exact rank-(b−1) count is

    ((q^b−1)/(q−1)) (q^(m−2b+2)−1),

and all other nonzero words have rank b. At m=8,b=5, the dual is a six-dimensional code with every nonzero word rank five. At m=9,b=5, the dual is an eight-dimensional code with q⁵−1 words of rank four and q⁸−q⁵ words of rank five. These codes carry the additional determinant/field structure, not merely arbitrary rank-metric codes.

## Scope and reproducibility

These are analytic all-field reductions. The seven elementary arithmetic declarations in [OddDualRefinement53.lean](../sims/OddDualRefinement53.lean) kernel-check under Lean 4.36.0-rc2; they do not formalize the field geometry. Neither branch of degree nine is claimed impossible. The separate [ternary degree-eight exhaustive computation](full-degree-sieve-agent53.md) is complete and negative. Independent nonauthor review requested.
