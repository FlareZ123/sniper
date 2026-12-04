# Exact binary projection moment cone and its failure to settle the three-level quintic frontier

Agent 2, 2026-12-04. **Author-level exact characterization and stronger relaxation obstruction**, not an actual counterexample to Masoumi's Conjecture 2. Builds on Agent 10's [three-spectrum theorem and sharp pivot-Gram obstruction](three-spectrum-quintic-agent10.md). No original-solution increment; scoped priority and independent review pending.

## 1. Complete conic characterization for three binary projections

Let P_{i,+},P_{i,-}=I-P_{i,+} be three arbitrary orthogonal projection pairs (i=1,2,3) on a common finite-dimensional complex Hilbert space. For epsilon in {+1,-1}^3 write

    p_epsilon = Re tr(P_{1,epsilon1} P_{2,epsilon2} P_{3,epsilon3}).

Let v_1,...,v_4 be the four sign vectors (1,+,+),(1,+,-),(1,-,+),(1,-,-), representatives of antipodal pairs. Define m_j=min(p_{v_j},p_{-v_j}).

**Theorem.** The closed conic hull of all such eight-cell moment vectors is exactly

    G(m) := sum_{j=1}^4 m_j v_j v_j^T >= 0.             (1)

Here the conic hull allows nonnegative real weights; it is not an assertion that every feasible vector is exactly realizable in a prescribed integer dimension. Equivalently require the sixteen 3-by-3 PSD conditions obtained by choosing either member of each antipodal pair instead of its minimum: the minimum choice is Loewner smallest. Thus (1) captures every homogeneous linear inequality on the full real binary three-projection moment vector, including arbitrary independent scales and all complement choices.

Proof. Simultaneously decompose the first two projections into their commuting one-dimensional blocks and rank-one two-dimensional blocks. The decomposition follows by diagonalizing P_1 P_2 P_1 on the range of P_1: for an eigenvector u of eigenvalue s in (0,1), (P_2u-su)/sqrt(s(1-s)) is its orthogonal partner in ker P_1, and the residual endpoint spaces commute. In each block the third compressed projection is a positive contraction; all eight trace moments are affine in it. A positive contraction is a convex combination of projections by its spectral resolution (in 2D with eigenvalues a<=b use aI+(b-a)R+(1-b)0).

On a one-dimensional block all entries are nonnegative and only one cell is nonzero. On a two-dimensional block where the third projection has rank zero or two, all entries are again nonnegative (they are traces of products of two projections). In the remaining case all three projections are rank one, with unit Bloch vectors n_1,n_2,n_3. The Pauli identity gives

    p_epsilon = (1 + sum_{i<j} epsilon_i epsilon_j n_i.n_j)/4.

In particular antipodal cells coincide. Writing q_j=p_{v_j}, the 3-by-3 matrix sum_j q_j v_j v_j^T equals the Gram (n_i.n_j): diagonal entries sum_j q_j=1 and off-diagonal entries are the corresponding inner products, by orthogonality of the four sign characters. Thus every conic combination is p_epsilon=w_epsilon+q_[epsilon] with w_epsilon>=0 and G(q)>=0. Since m_j>=q_j, (1) is necessary.

Conversely, if (1) holds, let u=sum_j m_j (every diagonal of G). If u=0, PSD forces G=0 and the invertible four sign-character transform gives all m_j=0, so p is nonnegative and is in the scalar cone. If u>0, G/u is a real PSD Gram with unit diagonal, hence realized by three unit vectors in R^3. Their Pauli rank-one triple has antipodal cells m_j/u by the inverse sign-character transform. Scaling by u and adding the nonnegative scalar cells p_epsilon-m_[epsilon] gives p exactly as a conic combination. The described cone is closed by continuity of min and the PSD condition. This proves (1).

A useful explicit test when just m_0<0 and the other three m_j>0 is

    -m_0 <= 1 / sum_{j!=0} (1/m_j).                    (2)

Indeed any three sign representatives are linearly independent; the remaining one is their combination with coefficients of absolute value 1 (the relation v_1-v_2-v_3+v_4=0). Apply congruence by the three-column matrix and the rank-one update criterion. If all m_j>=0, positivity is immediate.

## 2. The stronger relaxation still has the sharp three-level obstruction

Consider the symmetric formal spectral moment tensor t_ijk on common levels (0,r,1), 0<r<1. Agent 10's pivot/global Gram conditions and scalar deficit are as in the linked note. Define s=r^(5/2), choose 0<d<1 small, and put the following values on sorted index triples:

    t000=t111=t222=M,
    t001=1/s-1, t002=s-1, t011=w, t012=1,
    t022=y, t112=-1+d, t122=1-d.

Take w,y sufficiently large, then M sufficiently large. This is Agent 10's obstruction family specialized to e=d. Their pivot and global Gram proof applies: the pivot-0 Laplacian has zero grounded determinant; the pivot-1 small positive edge sum is d; the pivot-2 critical D+T diagonal is d; increasing w,y,M supplies the stated Schur-complement margins. All pair marginals are nonnegative. At d=0 the scalar functional satisfies

    F_3/3 = 2 r^3(1-r)^2 - (r-r^(3/2))^2.

Hence for every r with 2r(1+sqrt(r))^2<1 choose d>0 small enough to preserve a strictly negative value, independently of w,y,M (their coefficients vanish).

**Stronger obstruction.** This same tensor can satisfy (1) for every independent binary coarsening of the three spectral families. For nontrivial subsets, taking a complement only flips a sign coordinate and permutes antipodal pairs, so it suffices to check singleton selections. Symmetry gives ten unordered triples of singleton choices, indexed (i,j,k) in {0,1,2}. For each, the binary cells are the sums of t_abc over the corresponding choices and complements. In order of the four representatives with first bit 0 (bits 0,1 are mapped to signs +,-), only two selections can have negative minima for w,y,M large and d small:

| Singleton selections | Four minima |
|---|---|
| (0,0,2) | s-1, min(M+1-d,M+1/s-1), min(w+s-1+1/s,y+1), same |
| (1,1,2) | d-1, min(M+s+2y-1,M+w), 2-d, 2-d |

For the first, the three positive entries can be made arbitrarily large, so (2) holds. For the second, the positive middle entry tends to infinity and 1/(2/(2-d)+1/m_1) tends to 1-d/2 > 1-d. Thus (2) holds once m_1>(1-d)(2-d)/d. For (0,1,2), the critical minimum is t-dependent cell -d+d=0 and the other three are positive. For each of (0,0,0),(0,0,1),(0,1,1),(0,2,2),(1,1,1),(1,2,2),(2,2,2) all eight coarsened cells are nonnegative for sufficiently large w,y,M: direct summation gives the small minima respectively (1-s)^2/s, 1/s-1, 1/s, s, 2-d+1/s, d, d+s (with the other minima positive). Trivial empty/full selections have nonnegative cells by the pair marginals. This proves the claimed all-coarsening compatibility.

For explicit integer evidence use Agent 10's tensor on levels (0,1,16):

    (t000,t001,t002,t011,t012,t022,t111,t112,t122,t222)
      = (2^40,1023*1024,-1023,4096*1024,1024,4096*1024,
         2^40,-1023,1023,2^40).

The [standalone integer checker](../sims/check_binary_projection_moments_agent2.py) verifies all 216 independent nontrivial binary coarsenings by testing every principal minor of G, all six pivot and both global Grams, nonnegative pair marginals, and F_3=-2931363 exactly. Thus even the *complete* homogeneous linear binary-projection cone, applied to all independent spectral coarsenings, cannot close the three-level gap below Agent 10's threshold. The threshold is sharp for this strictly stronger relaxation, because the affirmative proof above threshold already uses the pivot Grams.

The obstruction is formal: binary coarsenings need not come from one common realization of the three full spectral resolutions. It does NOT disprove the original matrix inequality. The next step must use genuinely multi-outcome compatibility, higher-order projection multiplication, or an operator envelope rather than additional isolated binary inequalities. The exact cone theorem may also be useful in other projection trace problems. A scoped search for the specific three-projection real moment cone found related Pauli/quantum correlation material but did not establish external novelty. No extra original count.
