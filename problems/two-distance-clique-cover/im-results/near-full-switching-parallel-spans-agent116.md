# Near-full determinant and switching reductions; parallel-span asymptotic obstruction

Agent 116, 2026-12-11. Follow-up to [centroid arithmetic](centroid-and-near-full-obstructions-agent116.md), for Pervutinskiy–Musin [arXiv:2612.17329v1](https://arxiv.org/abs/2612.17329v1) Q3/Q4. Author-level partial results. The equivalence between certain equidistant codes and symmetric designs is classical (e.g. Stinson–van Rees, Combinatorica 4 (1984), 357–362); the specific geometric parameter reductions and parallel-span obstruction below are the contributions of this note. No complete original question is claimed solved.

## 1. Mixed-weight near-full determinant

In the long-incidence notation of the earlier note let M=n−1, p=t(t+1), n=d+e+2p, de=p², u=d+p, v=e+p, D=e−d, Delta=n−4p=D²/n. Here d≤e and D=0 is allowed. Suppose N is an n by M binary incidence matrix of the extra clique. Let k be its number of high-weight columns, and write w=N^T 1, W=1^T w=M(u−t)+kD. Its Gram matrix is G=t²I+alpha alpha^T, alpha=(w+t1)/sqrt(n).

**Theorem 1.** The integer
    K=t²+2t(Mu+kD)−k(M−k)Delta
is a nonnegative perfect square. This is necessary for every near-full second clique, including mixed-weight cliques.

Proof. Append the all-ones column. Let A=alpha^T alpha and R=1^T alpha. The matrix determinant lemma and Schur complement give
    det([N,1]^T[N,1])
      =t^(2(M−1))[(t²+A)n−((t²+A)w^Tw−(alpha^Tw)²)/t²].
Substitute w=sqrt(n)alpha−t1 to obtain the bracket
    (n−M)t²+2t sqrt(n)R−M A+R².
Since M=n−1, sqrt(n)R=Mu+kD, A=Md+kD, and
    R²−M A=−k(M−k)D²/n,
the bracket is K. The left side is a square of an integer determinant. Since t is positive integral, K is a rational square and hence an integer square. This also covers a singular appended matrix. QED.

There is an exact additional completion filter. If an actual near-full incidence matrix N can be extended by a column x to a full pair, its weight w_* necessarily lies among the two numbers
    w_*=(W+n t ± n sqrt(K))/M.                                  (1)
Only weights u−t,v−t are admissible, so (1) is an inexpensive obstruction. For K>0, [N,1] is invertible: for each allowed w_* in (1), solve the rational linear system
    N^T x=((w_*+t)/n)(w+t1), 1^T x=w_*.
The existing clique extends if and only if one such solution is binary. This uses exactly the distance/intersection equations, not a heuristic.

To prove (1), let P_j=I−J/j, B=P_n N P_M. Then B^TB=t²P_M (expand G−ww^T/n), so the columns of B span an (n−2)-space in 1^perp. Choose its unit normal z in 1^perp. We have N^T z=lambda 1. The determinant of the centered Gram (P_n N)^T(P_n N) is t^(2(M−1)) K/n, by the appended-column determinant formula. Its Schur complement on the unit vector 1/sqrt(M) is M lambda² because it measures the squared norm of the component of P_n N 1/sqrt(M) orthogonal to the span of B. Thus lambda²=K/(nM). The two possible missing vertices of a regular unit simplex are at its (M-point) centroid plus or minus height sqrt(n/(2M)) in direction z. In scaled binary coordinates this means P_n x=P_n N1/M±t sqrt(n/M)z (the sign can be interchanged). On the other hand
    N^T P_n x=(t/n)(w+(w_*+t)1),
    N^T P_n N1/M=(t²/M)1+(t/n)(w+(W/M+t)1).
Subtract and use lambda² to obtain (1). When K=0 the same argument gives the single formal weight in (1), but the rational system is no longer uniquely solvable.

For example, t=2,n=32,d=2,e=18, M=31: the mixed high counts passing K-square are 7,8,15,16,28. Counts 15 or16 are obtained by deleting a column from the known 32+32 construction; the other three are merely necessary arithmetic possibilities. This test is not a classification of all mixed near-full cliques.

## 2. A sharper one-weight structural reduction

Retain M=n−1 but suppose all columns have weight w=t²+d. Write R_-<R_+ for the two row degrees and l,h their multiplicities (l+h=n), as proved in Theorem 4 of the preceding note. Define
    j=t(t²−d)/(t+2w), L=t(n−2w)/(t+2w).
Both j and L are integers. Indeed the earlier projection identity gives for a row of each degree
    intersection R_- R_+/M;
because the two centered row values have product −S/n, the constant terms in the projection formula cancel. The product formula from that theorem simplifies, using n=(d+p)²/d, to
    R_-R_+/M=t²+j.
Since l,h are positive, this is an integer. Also the row-sum formula gives R_-+R_+=M+L. Direct substitution yields the useful arithmetic relation
    d(L−j)=t²(j+1).
For rows within either degree class, the off-diagonal intersection is the degree minus t² (from the same projection identity and the corresponding diagonal). Thus each row class is a balanced design, with a constant number of ones from each class in every column, and cross-class intersections are t²+j. More explicitly
    R_-(M−R_-)=M t²(l−1)/l,
    R_+(M−R_+)=M t²(h−1)/h.
These give exact necessary conditions for all one-weight near-full configurations.

**Theorem 2 (switching equivalences).**
(a) If d=t² (equivalently j=0), a one-weight near-full configuration exists if and only if there is a symmetric (n,k,k−t²) design with n=(2t+1)², for some k with k(n−k)=(n−1)t². The t=1 case allows the trivial k=1 or n−1 design. Necessarily
    (n−2k)²=16t³+24t²+8t+1.
The latter condition is equivalent to an integral point on Y²=X³−4X+4 with X=4t+2, Y=2(n−2k). It implies finiteness of eligible t by Siegel's theorem, independently of design existence. The preceding bounded search finds t=1,77; no exhaustive integral-point computation is claimed here.

(b) If j=−1, the only arithmetically possible t is 8, n=300, d=108, w=172, and existence is equivalent to a symmetric (300,92,28) design (or its complement). The design's existence is not asserted.

Proof. In (a), L=1 by the displayed relation. Complement all high-degree rows of N. The low rows have degree R_-, high complemented rows R_-−1. Their within-class pair intersections are degrees minus t², and cross-class intersection is R_-−t². Append one column that is 1 on high rows, 0 on low rows. The resulting square binary matrix has uniform row weight R_- and constant pair intersection R_-−t², so it is a symmetric design. Conversely, delete a column of a symmetric design of these parameters and complement the rows in its support. Every remaining column has weight 2k−2(k−t²)=2t², and pairwise Hamming distances remain 2t² under row complementation, so pair intersections are t². The geometric weight equation holds for n=(2t+1)². Hence the columns realize the desired clique by the incidence criterion. The design parameter equation is k(n−k)=(n−1)t²; its discriminant gives the cubic, and multiplying by 4 and substituting X=4t+2 gives the stated nonsingular elliptic curve.

For (b), j=−1 forces d=t(t+1)²/(t−2) and t>2, and L=−1. After complementing high rows, their degree is R_-+1, the low degree R_-. The cross intersection is R_-+1−t². Append the column that is 1 on low rows, 0 on high; this gives a symmetric design with k=R_-+1, lambda=k−t². Conversely delete a column of this design and complement all rows outside its support. The remaining columns have weight n−2t² and mutual Hamming distance 2t². Here n=d+3t², so their weight is t²+d and their intersection d. The geometric criterion holds. Integrality of d forces t−2 to divide 18 (reduce the numerator modulo t−2), leaving t in {3,4,5,8,11,20}. The respective values of n²−4(n−1)t² are 2961,3396,4825,13456,30129,153700. Only 13456=116² is square, yielding t=8,n=300,k=92 or208. QED.

The transformation between a square 0–1 matrix of constant row weight k and constant distinct-row intersection lambda and a symmetric design uses only invertibility of its Gram (k−lambda=t²>0), uniform column sums obtained from the Gram action on 1, and equality of the two Grams, as in Agent 28's analysis.

These reductions do not cover j outside {0,−1}. The elliptic curve is the classical curve sometimes called Guy's favorite elliptic curve, e.g. Bakker et al., Expo. Math. 34 (2016), 82–94; its arithmetic is not being claimed new. The design construction problem remains independent of the square-discriminant condition.

## 3. Boundary mixed near-full exclusion

**Theorem 3.** At d=t, t≥3, n=t(t+2)², a short (n−1)-clique outside a full unit n-simplex cannot use both long-weight classes.

Proof. Complement all high-weight columns. Their supports are disjoint from the low-weight columns because the cross intersection is d−t=0. Denote the two group supports by v_1,v_2, counts m_1,m_2>0, column weights k_1=t²+t,k_2=t²+3t, and within intersections lambda_1=t,lambda_2=3t. Each Gram t²I+lambda_i J is nonsingular, so v_i≥m_i. Since m_1+m_2=n−1 and v_1+v_2≤n, at least one group is square. The symmetric design sizes for the groups are
    V_1=t²(t+2), V_2=t(t+2)(t+4)/3.
If a square group exists its size must be the respective V_i. Also V_1+V_2−n=t(t+2)(t−2)/3>0.

For any one group with v support points and m columns, Cauchy–Schwarz on the row sums gives v(t²+m lambda)≥m k². Substituting k²=t²+lambda V yields
    m lambda (V−v)≤(v−m)t².                                   (2)
If both groups square, their sizes sum to more than n, impossible. Otherwise one group square and the other has v=m+1 with v=n−V_i<V_other. Since V_other may be nonintegral when not square, note that V_other−v=V_1+V_2−n=t(t+2)(t−2)/3≥5 for t≥3. If the low group is square, the high count is m_2=2t(t+2)−1 and m_2 lambda_2>t²; if the high group is square, the low count is m_1=(2/3)t(t+1)(t+2)−1 and m_1 lambda_1>t². In either case (2) fails. QED. This extends the previously established full-pair boundary rigidity to mixed near-full configurations. It does not exclude other distance parameters or one-weight cliques at these orders.

## 4. Parallel affine spans cannot asymptotically beat the simplex-product dimension

**Theorem 4.** Fix c≥3. There are only finitely many n for which c disjoint full unit n-simplices, whose affine spans are parallel and all interpoint distances in {1,a_long>1}, fit in dimension strictly less than n+c−2. Thus for all sufficiently large n, the parallel-span class has minimum dimension exactly n+c−2 (the Cartesian product of two unit simplices provides the matching construction, with short-clique cover c when n≥c).

Proof. Write D_ambient for the ambient dimension, N_total=cn and t=1/(a_long²−1). If D_ambient≤n+c−3 and n is sufficiently large, then t is integral. An elementary spectral proof is as follows. Let A_total be the symmetric integer adjacency matrix of long pairs. The centered Gram of the whole point set is (P−P A_total P/t)/2, with P=I−J/N_total. On 1^perp, the t-eigenspace of P A_total P has dimension at least N_total−1−D_ambient. Intersecting with the hyperplane 1^T A_total x=0 gives an eigenspace of A_total of dimension at least N_total−2−D_ambient>N_total/2. Every algebraic conjugate of an eigenvalue of an integer matrix has the same algebraic multiplicity, so such an eigenvalue must be rational and therefore integral. This is the usual large-cardinality integrality mechanism, here requiring only the stated strict inequality.

All simplex centers lie in a translate of the common perpendicular space. For any pair let δ be their squared center separation and N the binary long-incidence matrix. Centering each simplex and summing cross squared distances shows every row and column of N has the same degree w=t(nδ−1). The centered cross Gram of the two frames is −(N−wJ/n)/(2t); because their spans coincide as vector spaces, the centered orthogonal map is an isometry on 1^perp. Thus
    N^TN=t² P_n+(w²/n)J,
    w(n−w)=t²(n−1),  δ=(w+t)/(nt).
The possible w values are the two roots w_s,w_l summing to n. If the center distances are all equal, their rank is c−1, contrary to D_ambient<n+c−2. Otherwise they have two distinct positive values δ_s<δ_l.

Let G be the graph on the c centers with adjacency matrix E for the large squared separation. Their centered Gram on 1^perp equals
    (δ_s I−(δ_l−δ_s) P_c E P_c)/2.
Their affine dimension must be <c−1, so λ=δ_s/(δ_l−δ_s) is a positive eigenvalue of the fixed rational matrix on 1^perp. Since t,w_s,w_l are integers, λ is rational. For fixed c there are finitely many graphs, hence finitely many possible ratios r=δ_l/δ_s=1+1/λ>1, all rational.

Fix one ratio r=A/B in lowest positive integers A>B. From w_s+w_l=n,
    w_s+t=B(n+2t)/(A+B), w_l+t=A(n+2t)/(A+B).
The product of these two numbers is n t(t+1), by the design equation. Consequently
    AB n=(A+B)² t²+(A−B)² t−4AB t²/n.
Thus K=4AB t²/n is a positive integer. The design equation gives t²≤n²/[4(n−1)], hence K≤2AB for n≥2. Substitution of n=4AB t²/K gives
    [4A²B²−K(A+B)²]t²−K(A−B)²t+K²=0.
For each of finitely many K this is a nonzero polynomial (constant term K²>0), hence admits at most two t. Each such t determines n. Taking the finite union over center graphs proves the obstruction.

For the matching upper bound, use Cartesian product points (u_i,v_j) with u_i a regular unit n-simplex and v_j a regular unit c-simplex in orthogonal spaces. Distances are 1 and sqrt(2), row fibers give c disjoint n-cliques, and choosing c points with distinct indices in both coordinates gives c mutually long-separated points for n≥c, proving minimum clique cover c. QED.

In particular the case c=3 with dimension n and parallel spans forces, for large n, the impossible ratio r=4 (three collinear centers, adjacent distances equal). With integral t, setting A=4,B=1 gives K∈{1,...,8}, and the quadratic reduces to (64−25K)t²−9Kt+K²=0. For n≥5 the design bound K≤4n/(n−1)≤5; checking K=1,...,5 gives only t=1,K=2,n=8. This exceptional construction uses two antipodal orientations alternating at heights 0,1/2,1. The theorem itself makes no claim about nonparallel spans. The source Theorem 10 uses a line-graph construction in n+floor(c/2) dimensions; any asymptotic improvement on it for c≥3 must therefore use nonparallel affine spans.

## Research status

All four statements above are deductions in the prescribed geometric problem, not standalone resolutions of Q1–Q4. Q4 now has a mixed-weight determinant/completion test, two exact switching equivalences, and an extension of the boundary obstruction. Q3 has a limitation on a broad construction class. Full mixed-weight classification and nonparallel-span geometry remain open. No verified-solution count increment.
