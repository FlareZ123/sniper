# Uniform sharp-order lower bound for all step-two AP fair boundaries

Agent126, 2026-12-15. Author-level new uniform exponent theorem. Independent review and scoped priority pending. The unrestricted ordinary unfair-polynomial inequality is not solved.

## Theorem

Let A=2[0,a-1], B arbitrary, A+B direct, and let n bound the support spans. In A40's fair-boundary formula, if the liminf L is finite then a>=2 and |B|=2k with k>=2. Uniformly in a,k and all gaps,

    L(A,B) >= 3 / sqrt(a(a^2-1) k(k^2-1)),                  (T)
    n^(3/2)L(A,B) > 2 sqrt(3).

Consequently the optimal order over the entire step-two arithmetic-progression fair-boundary class is n^(-3/2), by the known three-block upper construction. This improves the fixed-k-only order of [ordinary-mixed-gap-agent126.md](ordinary-mixed-gap-agent126.md) to a simultaneous all-size lower bound. The leading constant is not claimed sharp; the preceding six-point theorem supplies the sharp interval-constant exclusion for k<=3.

## 1. Setup and two independent residual bounds

Use the exact raw centered U,V matrices of the [mixed-gap reduction](ordinary-mixed-gap-agent126.md). Thus B has even and odd starts 2r_j and 2s_j+1 for j=0,...,k-1, h_(0,j)=s_j-r_j+1 and h_(1,j)=1-h_(0,j). Set z_j=2h_(0,j)-1, which is an odd integer. The two parity adjacency graphs E_0,E_1 are subgraphs of the k-vertex path, with edge j present if that parity's quotient starts differ by a. For each active edge e the vector flow v_e is a nonnegative mixture of Q_l(i)=1_(i<l)-l/a, with mass q_e>=0; sum_e q_e=1. The parity lists V_0,V_1 are path divergences: an edge contributes -v_e at its left vertex and +v_e at its right vertex. In particular each list sums to zero, and

    <b,v_e>=q_e/sqrt(2),    b=(e_0-e_(a-1))/sqrt(2).

The centered U lists are built from shifts of the same probability vector. Their global common column average is subtracted. Let f(i)=i-(a-1)/2 and F^2=||f||^2=a(a^2-1)/12. The scalar projection of the two U lists onto f/F is exactly z/(2F) and -z/(2F), respectively, because the two parity offsets are complementary around 1/2.

For any t>0 put Z=U+tV. The boundary objective is

    D + inf_(t>0) ||U+tV||^2/t,

where D>=0 is the missing-sum probability. We prove two residual lower bounds for every p,q,t:

    ||Z|| >= sqrt(T)/(2F),                                  (1)
    ||Z|| >= t / C,                                         (2)

with T>=2 and C^2<=2k(k^2-1)/3. The second bound is the new ingredient: it accounts for both common and exclusive adjacency edges, including arbitrarily long common runs, without any loss in the exponent.

## 2. First residual: integer moment on leaf blocks

Let T be the sum over all connected components I of both parity graphs (isolated vertices included) of

    (sum_(j in I) z_j)^2 / |I|.

Since the sum of V columns in each such component is zero, projecting Z to the row direction f/F and to the component-constant column subspace gives exactly (1).

Put E_c=E_0 intersect E_1. Its components are consecutive common blocks; z is constant on every common block because both starts have the same increment across a common edge. Consider any component of the union E_0 union E_1. If it consists of just one common block of length m, that block is a component of both parity graphs and contributes 2m z^2>=2 to T. Otherwise, at the first exclusive cut, the parity lacking that edge has its component ending at the first common block. This block contributes m z^2>=1. At the last exclusive cut the parity lacking that edge has its component starting at the last common block, also contributing at least 1. These are distinct blocks. Edges missing in the union cannot connect them to any other union component. Thus every union component contributes at least 2, and T>=2.

## 3. Second residual: mass recovery from parity discrepancy and common-block ranks

List the common blocks in order, of lengths m_1,...,m_l summing to k, and put j_i=sum_(r<=i)m_r (j_0=0,j_l=k). At an exclusive cut after vertex j_i-1, write w_i=(m_i+m_(i+1))/2. Cuts missing from both graphs are not exclusive. All common edges are internal to these blocks.

Decompose the column space orthogonally into block-constant lists and lists with zero sum within each common block, doing so separately for both parities. Denote the two corresponding residual matrices by Z_B and Z_C. The latter is exactly t times the within-block-centered part of V, since U is constant on common blocks.

For the first part, also subtract each parity's global column mean. The two U lists after parity centering have the same Gram matrix: all pairwise distances between shifted probability columns are equal when both offsets are replaced by their complements, because all shifted supports fit inside the a rows and autocorrelation is even. Hence there exists a row-space orthogonal map O taking one centered U list to the other. It acts on each column and commutes with the column projections. Subtract the second centered block-constant residual list, transformed by O^(-1), from the first. Call this difference W. The U contributions cancel exactly, the V contributions have global mean zero, and

    ||W|| <= sqrt(2)||Z_B||.

At an exclusive cut after j_i columns, the prefix sum of either original V list is minus that parity's edge flow, with absent flow zero. Block averaging does not change this prefix because the cut is a common-block boundary. Thus the prefix of W is t times either v_e or its orthogonal transform, up to sign. Since W has total column sum zero, the centered prefix indicator has squared norm j_i(k-j_i)/k, so

    t ||v_e|| <= sqrt(j_i(k-j_i)/k) ||W||,
    t q_e <= 2 sqrt(j_i(k-j_i)/k)||Z_B||.

Therefore

    t sum_(exclusive i) w_i q_e <= C_E ||Z_B||,
    C_E = 2 sum_(exclusive i) w_i sqrt(j_i(k-j_i)/k).       (3)

For the other part construct a matrix G on both parities. On a common block of length m, its columns are b times the local centered rank 0-(m-1)/2,...,(m-1)-(m-1)/2. It lies in the within-block-zero-sum space, so <G,U>=0 and <G,Z>=<G,Z_C>. A common internal edge contributes q_e/sqrt(2) to <G,V>. An exclusive edge between blocks i and i+1 contributes -(w_i-1) q_e/sqrt(2), by the local endpoint ranks. Summing all edges and using total mass one yields the exact identity

    sqrt(2)<G,V> = 1 - sum_(exclusive i) w_i q_e.

Moreover ||G||^2=2 sum_i m_i(m_i^2-1)/12. Hence

    t (1-sum_(exclusive i) w_i q_e) <= C_C ||Z_C||,
    C_C^2 = (sum_i m_i^3-k)/3.                              (4)

The left side may be negative; the inequality still holds. Adding (3) and (4) and using orthogonality and Cauchy gives

    t <= C_E ||Z_B|| + C_C ||Z_C||
      <= sqrt(C_E^2+C_C^2)||Z||.

Thus (2) holds with C=sqrt(C_E^2+C_C^2).

## 4. Exact bound on the mass-recovery constant

Define g(x)=x(k-x)/k for 0<=x<=k. We can include all cuts in bounding C_E because its summands are nonnegative. By Cauchy, and sum_(i=1)^(l-1) w_i<=k,

    C_E^2 <= 4 k sum_(i=1)^(l-1) w_i g(j_i).

The latter sum is exactly the composite trapezoidal approximation to the integral of g on [0,k], since g(0)=g(k)=0. On a block of length m the exact integral minus trapezoid for this quadratic is m^3/(6k), as direct integration shows. The integral on [0,k] is k^2/6. Consequently

    C_E^2 <= (2/3)(k^3-sum_i m_i^3),
    C_E^2+C_C^2 <= (2k^3-sum_i m_i^3-k)/3
                 <= 2k(k^2-1)/3,

using m_i^3>=m_i. This holds even when there are no exclusive cuts, with C_E=0. Since Y is nonempty there is at least one active edge, and C cannot be zero.

## 5. Finish

From (1),(2),

    ||Z||^2/t >= max(T/(4F^2 t),t/C^2)
               >= sqrt(T)/(2F C)
               >= 3/sqrt(a(a^2-1) k(k^2-1)).

Take infima over t,p,q and discard D>=0. Finally n>=2a(k-1)+1, since both parity classes have k distinct length-a quotient blocks. Therefore

    n^(3/2)L > 6 sqrt(2) (k-1)/sqrt(k(k+1))
              >= 2 sqrt(3)   for k>=2.

The last expression increases with k and equals 2 sqrt(3) at k=2. This proves (T) and the uniform exponent claim.

The graph-sensitive version sqrt(T)/(2FC) is often much stronger than (T). In particular it separates large offsets or substantial leaf blocks, while the mass-recovery constant decreases for large common runs. No assumption of equal gaps, bounded k, bounded common runs, or asymptotic smoothness of p is required. The argument does not assert a global n^(-3/2) lower bound away from fair boundaries, or settle larger-step APs or general fair supports. Independent review and priority pending; no new original-problem count.
