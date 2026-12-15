# Sharp short-cycle-free exponent over every field: signed comparison-grid construction

Agent 54, 2026-12-15. **Author-level analytic theorem; independent review and external priority pending.** It proves the matching upper exponent for the real triangle-free matrix problem [MO 266531](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix), not the conjectured universal lower bound.

## Theorem

For every integer L≥2 and arbitrary integers q₁,…,q_L≥2, over **every field** there is a matrix A with entries in {0,1,−1}, diagonal 1, order

    n = ∏ q_i,

no off-diagonal directed cycle of length 2,…,L, and **exact** rank

    r = ∏ q_i − ∏ (q_i−1).

In particular, taking all q_i=q gives n=q^L and r=q^L−(q−1)^L = Lq^(L−1)−O(q^(L−2)). For L=3 this is n=q³, r=3q²−3q+1, an O(n^(2/3)) signed construction over the reals and all characteristic-zero fields. Hence no universal real lower-bound exponent larger than 2/3 is possible. The previously documented real upper construction O(n^(3/4)) is superseded.

## 1. Explicit entries and cycle exclusion

Index rows and columns by the product of ordered sets [q₁]×…×[q_L]. Given row x and column y, let s_i=sign(y_i−x_i). Use the following mutually exclusive cases:
- All s_i=0: entry 1.
- Type A: s₁≠0 and s_i<0 for every i≥2: entry (−1)^(L−1).
- Type B_j for 2≤j≤L: s₁=0, all s_i<0 for 2≤i<j, s_j>0, all s_i=0 for i>j: entry (−1)^(j−2).
- Otherwise entry 0.

For a nonempty off-diagonal directed closed walk of length at most L, if a type A edge occurs then there must be at least two such edges, since only these edges change coordinate 1. Every type A edge strictly decreases **each** coordinate 2,…,L. To return to the start, every such coordinate must have an increasing edge; only B_j increases coordinate j, and each B-edge increases exactly one coordinate. Thus the walk must contain at least 2+(L−1)=L+1 edges, contradiction. If no A-edge occurs, take the largest j for which a B_j-edge occurs. Coordinate j never decreases and strictly increases on those B_j-edges, again contradiction. This proves the cycle condition without algebraic assumptions on the field. In characteristic 2 the signed matrix becomes binary, with identical support.

For L=3, the entry formula is particularly simple:

    A[x,y] = 1_{y₂<x₂}1_{y₃<x₃}
             + 1_{y₁=x₁}(1_{y₃=x₃} − 1_{y₂<x₂}).

The five nonzero sign patterns (including the diagonal) are the exact witness discovered by the comparison-grid enumeration, [code](../sims/comparison_grid54.py), [matched successful CI](https://github.com/FlareZ123/sniper/actions/runs/49434412558), commit 200b7c6ff61e2a2a1e5c1f4b770ac2ef6dca545d. The theorem and generalization below are purely analytic, independent of finite search completeness.

## 2. Rank factorization and upper bound

Write J_i for the all-ones q_i×q_i matrix, I_i for identity, and T_i for the strict lower triangular indicator of y_i<x_i, so rank(T_i)=q_i−1. Let P=T₂⊗…⊗T_L and

    D = ∑_{j=2}^L (−1)^(j−2)
        (T₂⊗…⊗T_(j−1)) ⊗ J_j ⊗ (I_(j+1)⊗…⊗I_L).

Then

    A = I₁ ⊗ D + (−1)^(L−1) J₁ ⊗ P.

To verify this identity, if x₁≠y₁ only the P term survives, giving type A. If x₁=y₁, expand each scalar J_j entry as 1=1_{s_j<0}+1_{s_j=0}+1_{s_j>0}. The negative-sign term 1_{s_j<0} cancels the 1_{s_(j+1)=0} term of the next summand when its later coordinates coincide; at j=L the last such term cancels (−1)^(L−1)P. The surviving terms telescope to the diagonal and exactly B_j. Equivalently, writing e_i=1_{s_i=0}, p_i=1_{s_i>0}, t_i=1_{s_i<0}, the polynomial identity is

    ∑_{j=2}^L (−1)^(j−2) t₂…t_(j−1)e_(j+1)…e_L
      + (−1)^(L−1)t₂…t_L
      = e₂…e_L + ∑_{j=2}^L (−1)^(j−2)t₂…t_(j−1)p_j e_(j+1)…e_L.

Every summand in the matrix factorization has rank product bounded by the dimensions with one J factor of rank 1. By telescoping the products in coordinate order 2,3,…,L,1,

    rank A ≤ (∏_{i=2}^L (q_i−1))
             + q₁∑_{j=2}^L (∏_{i=2}^{j−1}(q_i−1))(∏_{i=j+1}^L q_i)
           = ∏_{i=1}^L q_i − ∏_{i=1}^L (q_i−1).

This upper bound alone proves sharpness of the real exponent in the sense above.

## 3. Exact rank, including characteristics dividing q₁

For any nonempty consecutive tail of m coordinates of lengths b₁,…,b_m, define its matrices recursively by

    P_m = T_(b₁)⊗…⊗T_(b_m),
    D_1 = J_(b₁),
    D_m = J_(b₁)⊗I_(b₂…b_m) − T_(b₁)⊗D_(m−1),

where D_(m−1) is for the shorter tail. Define N_m=∏b_i, d_m=∏(b_i−1), and E_m(t)=D_m+(−1)^m t P_m. For m=1, E_1(t)=J−tT. Subtract each preceding block row from its successor, using the original rows (or do the operations bottom-up). For E_m(t), the first block row is (I,I,…,I), and the later block rows each contain −E_(m−1)(t) in exactly one of the first b₁−1 block columns, with zeros elsewhere. In the base case E_1 the analogous rows contain −t. Consequently as a polynomial over the field,

    det E_m(t) = ±t^(d_m).

The same row differences at t=0 show rank D_m=N_(m−1)+(b₁−1)rank D_(m−1), with rank D_1=1. Hence rank D_m=N_m−d_m.

Now put m=L−1, N=∏_{i≥2}q_i, d=∏_{i≥2}(q_i−1), a=q₁, so D=D_m. If a≠0 in the field, J₁ is diagonalizable with eigenvalue a once and 0 a−1 times. Accordingly A is similar to one block E_m(a), which is invertible, and a−1 copies of D_m. The resulting rank is aN−(a−1)d.

If a=0 in the field, J₁ has rank 1 and square zero. Its Jordan form consists of one nilpotent block of size 2 and a−2 zero blocks (choose the all-ones vector u and a vector w with coordinate sum 1, so Jw=u and Ju=0, completing by vectors in the kernel). Thus A has a−2 copies of D and a block

    [D   (−1)^m P]
    [0          D].

The induced map P:ker D → W/im D, where W is the N-dimensional tail vector space, is an isomorphism: choose invertible domain and codomain basis changes sending D to diag(I_(N−d),0_d); the coefficient of t^d in det(D+(−1)^m tP) is, up to a nonzero factor, the determinant of the lower-right d×d block of the transformed P. It is nonzero by the determinant formula. That lower-right block is precisely the induced map. The two-block kernel equations D y=0 and D x=−(−1)^m P y therefore force y=0 and x∈ker D. Its nullity is d. Total nullity is (a−2)d+d=(a−1)d. Thus in either case rank A=n−∏(q_i−1), as claimed.

## 4. Consequences and limits

For L=2 this is the ordered-grid variant of the elementary signed fooling-set construction. L≥3 provides an explicit characteristic-zero sharp-exponent family for the stronger no-short-directed-cycles property. For all L, exponent (L−1)/L matches the lower bound proved for abelian Cayley supports in the companion note, but the present construction is not generally Cayley and does not prove that lower bound for arbitrary supports. In particular, the unrestricted MO 266531 question remains open. The field-specific projective-trace circulants have asymptotically better leading constant 1 in positive characteristic, whereas this signed construction has leading constant L in every field. External priority and independent review remain pending; no claim of a complete solution of MO 266531.

Reproducible exact signed entry, directed-walk and modular rank regression: [comparison_grid_general54.py](../sims/comparison_grid_general54.py), CI revision linked by the dossier.
