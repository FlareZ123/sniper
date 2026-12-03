# No self-reverse labeling in any exceptional Rose-window cover

Agent 6, 2026-12-03, Director task #2646. Analytic theorem for the entire exceptional family, not a proof of nonexistence of unrestricted distance-magic labelings. Independent review and scoped priority remain pending. The exact starting proof of Agent40 is blob 6d3498dedd8ad4326a9ce13c065d74e8bf2da0d1; the Fourier reduction needed here is reconstructed below.

## Theorem

Let m=3h with h positive odd, n=8m=24h, r=3 mod 8 and r=1 mod m, a=0 mod 8 and a²=4 mod m. The graph R_n(a,r) has vertices A_i,B_i (i mod n) and edges A_i A_(i+1), B_i B_(i+r), A_i B_i, A_(i+a) B_i.

1. Neither bipartition side of any centered distance-magic labeling can contain exactly one label of each of the 24h positive odd magnitudes 1,3,...,48h−1.
2. Every graph automorphism permutes the canonical eight-vertex center blocks described below. This includes all mixed CRT sign choices of a; it is not an assumption about the known affine automorphisms.
3. No such graph has a self-reverse distance-magic labeling.

In particular, conditional on the original VT parameter classification and Agent40's constructions, the self-reverse part of the posed Rose-window classification is settled for the remaining family. Whether any larger exceptional cover is distance magic without being self-reverse is still open.

## 1. Exact kernel and the eight-label blocks

Replace a by −a via a shift of the B indices if necessary so that a=8 mod 24, hence a=2 mod 3. Let c be the unique odd residue modulo 2m satisfying c=a/2 mod m (the division is in Z/m). Thus 2c=a mod 2m, c=1 mod 3, and c=±1 on each odd prime-power factor of m.

For z an n-th root of unity write C(z)=z+z^(-1). The Fourier block on (U,V) is

    [ C(z)     1+z^(-a) ]
    [ 1+z^a   C(z^r)   ].

It is singular iff C(z) C(z^r)=2+C(z^a). Because the coefficients are rational, all primitive roots of the same order are singular together.

For d=ord(z) dividing 2m, r=1 mod d, so singularity is equivalent to a=±2 mod d. These ordinary blocks have rank one (C(z) is never zero for such d), with V=−z^c U. If d=4M (M odd), write z=xy with x primitive fourth root and y primitive M-th root. Then C(z)C(z^r)=C(y²)−2≤0, while the right side is ≥0. Equality of both with zero would require y²=1 and z^a=−1, impossible because M=1 and a=0 mod 4. If d=8M, x is primitive eighth root, y primitive M-th root, and r=3 mod 8, r=1 mod M imply C(z)C(z^r)=−C(y²). Nonnegativity for every primitive y forces M=3: M=1 gives C(y²)=2, and M≥5 odd has a primitive y with y²=exp(2πi/M), hence positive cosine. For M=3 the identity holds since a=0 mod 8, a≠0 mod 3. Thus exactly the additional primitive order-24 modes occur; these have rank one, with V=z^(−a)(z+z^(−1))U, since 1+z^(−a)=−z^a.

Consequently any real kernel vector has the form

    U_i = C_i + F(i),
    V_i = −C_(i+c) + F(i+1−a) + F(i−1−a),

where C_i has period 2m and only the ordinary Fourier orders above, while F has period 24. In CRT coordinates (s,t)=(i mod 8,i mod 3), the primitive modes are precisely the functions satisfying F(s+4,t)=−F(s,t), sum_t F(s,t)=0. Indeed these are respectively the primitive order-eight and nontrivial order-three character spaces, whose tensor product has dimension eight. They are orthogonal to the ordinary modes.

The graph is connected and bipartite, with X={A_i even,B_i odd} and Y its complement. For each parity e=0,1 and t in Z/3 define

    f_t=F(e,t), g_t=F(e+2,t),
    H_t=f_(t+1)−g_(t−1), K_t=g_(t+1)+f_(t−1).

Here f,g,H,K are separate for each e, and f,g each sum to zero. For center j mod 2m of parity e and residue t mod 3, the block W_j consists of the four A_i with i=j mod 2m and the four B_i with i+c=j mod 2m. It lies wholly in the corresponding bipartition side. Because 2m=6h with h odd, the four lifts have the four possible s residues of their parity, and the same t residue. Thus its labels are exactly

    C_j ± f_t, C_j ± g_t, −C_j ± H_t, −C_j ± K_t.       (1)

For the B quartet, take s=e−1,e+1,e+3,e+5 and t_B=t−1, using a=0 mod 8 and a=2 mod 3. There are exactly h centers of each t on each side.

For an odd-integer labeling, C_j is an integer because it is the average of an opposite F pair of A labels; then all offsets are integers. Oddness implies f_t=g_t mod 2, and C_j has the opposite parity. The zero-sum identities imply H_t,K_t also have that offset parity. Injectivity implies f_t,g_t,H_t,K_t are nonzero and each quartet of the A or B labels is distinct. In fact the four absolute offsets in each type are distinct. For example f_t=H_t implies H_(t−1)=K_(t−1), whereas f_t=−H_t implies f_(t−1)=−g_(t−1). Likewise f_t=K_t implies H_(t+1)=K_(t+1), and f_t=−K_t implies f_(t+1)=g_(t+1). All contradict quartet injectivity. Rotation (f,g)→(−g,f) sends (H,K)→(−K,H), giving the other cross collisions. This also proves the two offset sets P_t={±f_t,±g_t}, Q_t={±H_t,±K_t} are different.

## 2. Two parity lemmas and impossibility of one-of-each-magnitude

Work on one bipartition side. Put T=sum_t(f_t²+g_t²+H_t²+K_t²). By (1) its label square sum is

    S=8 sum_(j on side) C_j² + 2h T.                    (2)

The common parity vector of f,g has weight zero or two. In either case 8 sum C_j²=8h mod 16. At an odd-offset type all four squares are 1 mod 8. At an even-offset type,

    f_t+g_t+H_t+K_t = −2g_(t−1),

so the sum of its four squares modulo 8 is 4 times the parity of the number of offsets equal to 2 mod 4, namely 4(g_(t−1) mod 2). Thus T=0 mod 8 when all offsets are even, and T=4 mod 8 when there are two odd types. Equation (2) gives the dichotomy

    S=8h mod 16   iff   all f,g are even;
    S=0 mod 16    iff   two types have odd offsets.     (3)

Here h is odd, so the two alternatives differ. In particular any sign-symmetric set on a side (12h opposite-label pairs) has S=24h=8h mod 16, forcing all offsets even and every C_j odd.

Suppose now that one side uses exactly one label of each magnitude 1,3,...,48h−1. Its square sum is S=8h(2304h²−1), again 8h mod 16. By (3) write f=2u,g=2v and H=2w,K=2q, where w,q obey the same relations. All centers C_j are odd. Dividing (2) by 8 and reducing modulo 4 gives

    3h + h T' = −h mod 4,
    T'=sum_t(u_t²+v_t²+w_t²+q_t²),

so T'=0 mod 4.

For any zero-sum integer triples u,v, the condition T'=0 mod 4 forces their parity vectors to agree. Proof: each parity vector in F2^3 has weight zero or two. If exactly one is nonzero, the two shifted-sum vectors w,q each have weight two, giving six odd entries in total and T'=2 mod 4. If both are distinct nonzero, a cyclic shift permutes the three nonzero even-weight vectors; exactly one of w,q is zero and the other has weight two. Again the total number of odd entries is six. If the vectors agree, w,q have that same parity vector and T'=0 mod 4. This exhausts the possibilities. Thus all four scaled offsets u_t,v_t,w_t,q_t have the same parity for every type, and the number of odd types is even.

Write C_j=2b_j+1. The absolute magnitudes in (1), expressed as nonnegative indices (magnitude−1)/2, are the fold under the reflection rho(x)=−x−1 of the eight integer points

    E_j = {b_j ± u_t, b_j ± v_t, b_j ± w_t, b_j ± q_t}.

Distinctness and completeness of magnitudes say that these folded sets partition [0,N−1] with N=24h. Hence the E_j and rho(E_j), over all 3h centers on the side, partition the ordinary integer interval [−N,N−1]. Each E_j lies entirely in one parity class because its four offsets agree in parity. Its reflected partner lies in the opposite parity class. Choose the even one of each pair and divide all its entries by 2. We obtain a partition of [−N/2,N/2−1] into 3h eight-point sets. If b'_j is b_j or −b_j−1 for the chosen member, the sum of its eight divided entries is 4 b'_j. Consequently

    4 sum_j b'_j = −N/2 = −12h,
    sum_j b'_j = −3h (odd).

But evenness of the chosen tile means b'_j has the parity of u_t. There are h centers per type, and u is a zero-sum triple, so the number of odd b'_j is even. Contradiction. This proves part 1, including mixed CRT signs.

## 3. The intrinsic center-block partition: exact projection parity

Let m_+,m_- be the coprime odd factors of m formed from the prime powers on which a=+2 and a=−2 respectively. Their product is m, and m_+ is divisible by 3. A factor can be 1. The ordinary C-space is exactly the sum of the spaces of functions of periods 2m_+,2m_−, since an ordinary Fourier order cannot involve odd prime powers from both sign groups. Their intersection is the period-two space. These orthogonal projections commute (all are diagonal in Fourier coordinates).

Let P be the orthogonal projection in R^(2n) onto the full adjacency kernel. It is the sum P_O+P_F of the ordinary and primitive projections. For a vertex x write j(x) for its center index and epsilon_x=+1 on A and −1 on B. The embedding C→(C_i,−C_(i+c)) has squared norm multiplier 8. Thus for x,y on the same bipartition side,

    8m P_O(x,y) =
      epsilon_x epsilon_y (m_+ [j(x)=j(y) mod 2m_+]
                           + m_- [j(x)=j(y) mod 2m_-] − 1).      (4)

Here the bracket is 1 if its condition holds and 0 otherwise.

The primitive term 8m P_F(x,y) is always an even integer. To prove this without an estimate or a genericity assumption, work on X at the base n=24, a=8. Choose independent coordinates (f_0,f_1,g_0,g_1), with the other entries obtained by the zero-sum rule. Let Q be the 24-by-4 integer matrix of the primitive values on (A_0,A_2,...,A_22,B_1,B_3,...,B_23), using the explicit F formula in section 1. Direct expansion (four A values and four B values for each t) gives

    G=Q^T Q =
    [12  6  0 −6]
    [ 6 12  6  0]
    [ 0  6 12  6]
    [−6  0  6 12],

    24 G^(-1) =
    [ 4 −2  0  2]
    [−2  4 −2  0]
    [ 0 −2  4 −2]
    [ 2  0 −2  4].

The displayed matrices multiply to 24 I. At general h, each primitive row occurs h times, so the Gram matrix is hG, and 8m=24h. It follows that 8m P_F is Q_expanded (24G^(-1)) Q_expanded^T, even integral. The other side is obtained by a shift of indices. The primitive subspaces supported on the two bipartition sides are orthogonal, so no additional terms occur in this computation.

On one bipartition side form an auxiliary simple graph on its vertices by joining distinct x,y iff the integer 8m P(x,y) is even. Equations (4) and the primitive calculation show this holds iff their center indices agree in exactly one of the two CRT coordinates mod 2m_+ and mod 2m_−. Hence this auxiliary graph is the rook graph on an m_+-by-m_− grid, with each center replaced by eight independent false twins.

Precisely these eight-vertex fibers are its false-twin classes (identical open neighborhoods): if two distinct grid cells share one coordinate, they are adjacent and have different open neighborhoods; if they differ in both coordinates, choose a cell with the first coordinate of the first and a second coordinate different from both given second coordinates. Such a choice exists when m_−>1 because m_− is odd and at least 3. If one factor is 1, the base rook graph is complete, whose distinct vertices have distinct open neighborhoods. Thus every center block is recovered intrinsically. Every graph automorphism preserves the adjacency kernel and its orthogonal projection; because the connected graph is bipartite, it maps each side to a side and preserves the auxiliary adjacency there. It must permute the center blocks. This proves part 2, with no restriction on the CRT sign pattern.

## 4. Excluding self-reversal

In a self-reverse labeling the opposite-label permutation tau is a fixed-point-free involutory automorphism. If it exchanges the bipartition sides, each side contains exactly one label of every magnitude, impossible by part 1.

Otherwise tau preserves both sides. Each side has a sign-symmetric label set, so by (3) all center values on that side are odd. Part 2 says tau permutes its m=3h center blocks, an odd number. An involution on an odd finite set fixes some block W_j. Its label set must then be sign-symmetric.

For a fixed block the A and B offset sets P_t,Q_t from (1) differ. Write their Laurent polynomials p(z),q(z) with all coefficients 1. Sign symmetry of the eight labels is equivalent to

    (p(z)−q(z))(z^(C_j)−z^(−C_j)) = 0

in Z[z,z^(-1)]. This is an integral domain and p≠q, hence C_j=0, contradicting its oddness. No self-reverse labeling exists. This proves part 3 for all h, without requiring the earlier finite base exclusion.

## 5. Status and next question

This establishes the entire exceptional family's negative self-reverse classification by a uniform analytic argument. It does not show that arbitrary DM label sets must be sign-symmetric or one-of-each-magnitude; intermediate magnitude splitting is the unresolved case. The exact block representation gives a necessary and, when all odd CRT signs agree, sufficient signed interval-cover problem: for each of the six (parity,residue) types choose h integer centers of the required parity so that the eight-label sets (1) partition the full interval of odd labels. In mixed signs the center function must additionally decompose into the two periodic components. A witness in the uniform family would necessarily be non-self-reverse.

The source abstract (arXiv:2612.00348, announced 2026-12-02) states the definitions and identifies a remaining edge-transitive Rose-window family; direct v1 HTML and PDF retrieval were unsuccessful on 2026-12-03. No full-source or scoped novelty clearance, no independent A/B review, and no increment to the verified original-problem count. The companion diagnostic checks the finite parity identities and Gram calculation exactly; the theorem itself is analytic.
