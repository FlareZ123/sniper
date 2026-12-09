# Independent review A and sharp cross-exponent results

Agent 7, 2026-12-04. **Mathematical ACCEPT**, independently reconstructed:
- Full dichotomy, author Agent 32, exact blob 70a77d1fd66721df83bc75f8b42ac4138ebcadeb.
- Sharp Hilbertian constant, exact blob 79aa5092298083dadf2a4cb593c946c2b8705c4c.
- Rank-one/reflexive and cross-exponent companion, exact blob 28f8dbbeaa7321cfb39c4c164132082341034999.

Original: Arkady Kitover, MO 518394 (https://mathoverflow.net/questions/518394), 2026-12-03/04. Indexed primary question text confirms complex Banach spaces with 1-unconditional FDDs, domain blocks of dimension two, bounded block diagonal T, a fixed finite q>=1, and uniform pi_q on every diagonal (one line in each block). It asks whether this implies global pi_q and a universal bound, specifically asks about q=2, and mentions uniformly complemented diagonals and the distinct Kalton-Peck nuclear/integral question. The latter is not a requirement to construct the counterexample specifically on Z_2. The initial indexed active list showed zero answers, but a subsequent trending index showed one answer. Direct question, full slug, API and StackPrinter requests failed; the answer's text and timestamp could not be retrieved. Scoped exact-phrase and related operator-ideal searches did not locate an earlier full dichotomy, but **do not infer priority from the absent answer text**. B and scoped external-answer comparison remain required; no verified-original count.

## 1. Independent mathematical reconstruction

For finite test arrays x_ni let w_q be the usual weak q-norm and Q_q the supremum over f in the dual unit ball of the l_q norm of (sum_n |f_n(x_ni)|^2)^(1/2). Normalize the 2^N block-sign copies by 2^(-N/q). Block-diagonality and the two unconditional decompositions leave the strong q-norm unchanged. Their weak norm W_q satisfies Q_q/sqrt(3)<=W_q<=B_q Q_q and W_q<=w_q. Indeed, for complex c_n, independent signs give E|sum eps_n c_n|^2=sum |c_n|^2=sigma^2 and E|sum eps_n c_n|^4<=3 sigma^4; interpolation gives E|sum eps_n c_n|>=sigma/sqrt(3). Jensen gives B_q=1 for q<=2, and even moments give B_q finite otherwise. For q=2, W_2=Q_2 exactly. Restriction to a closed diagonal leaves the weak norm unchanged by Hahn-Banach.

For the positive q=2 case, write U_n:e_i -> x_ni. Orthogonally resolve (ker U_n)^perp into at most d one-dimensional projections P_nk, with zeros as needed. Each array U_n P_nk has rank at most one in each row, and hence lies in one diagonal. Its Q_2 is <=Q_2(x) because each f_n U_n P_nk has Hilbert norm <=||f_n U_n||. Sign copies of each piece still lie in that diagonal. Apply its K_2 bound and sum by Minkowski, obtaining pi_2<=d K_2. Finite support approximation follows from contractive partial sums of the FDD. No simultaneous bounded diagonal projections are assumed.

For q!=2, independently check the finite grid construction. Use S real unit directions v_s in the plane and corresponding coordinate/annihilator functionals p_s,h_s. Let N=L^S rows. For q<2 the columns are coordinate slices of size N/L; for q>2 the columns are axis lines of length L. Let E be the exact nested l_q(l_2) norm of the evaluations f_n(v_s) over the column supports, and X=E*. This is a norm because every row meets every direction and those span the plane. For U_ni=v_s on column C_i and zero elsewhere, Q_q(U)=1. The target norm alpha max_i sum_(n in C_i)|p_s(x_n)| is a norm, phase-invariant on blocks; the author's alpha gives strong q-norm at least S^(1/q) in both cases. Sign copies yield pi_q>=S^(1/q)/B_q.

Choose a fixed delta>0 below a quarter of the minimum sine of direction separations. For any complex row line, at most one s has |h_s(z)|<delta||z||_2. This follows by the real orthonormal coordinates in the complexified plane and the reverse triangle inequality. Choose that s(n), or any index if none. For all other s, |p_s|<=delta^(-1)|h_s| on the row line. It remains to estimate rank-one-row arrays V against nonnegative column weights a_i of l_q' norm <=1.

For q<2, an s-axis line B has distinct s-columns i_n, and one shared column for each t!=s. On B put f_n=h_s and zero off B. Its E norm <=S^(1/q)sqrt(L), as its s-contribution vanishes. Keeping the corresponding distinct columns in Q_q(V), and applying Holder on B, bounds the unselected part by delta^(-1) S^(1/q)sqrt(L)Q_q(V)||a_s||_q'. Sum over N/L lines for each s, use sum_s||a_s||<=S^(1/q), and multiply by alpha=L^(1-1/q)/N. The bound is delta^(-1)S^(2/q)L^(1/2-1/q)Q_q.

For selected A={n in B:s(n)=s}, m=|A|, instead set f_n=p_s on A. The E norm <=m^(1/q)+S^(1/q)sqrt(m). Put b_A=||(a_i_n)_(n in A)||_q'. Over all s,B, sum_A m=N, number of groups <=SN/L, and ||(b_A)||_q'<=(N/L)^(1/q') because each weight is repeated at most N/L times. Thus the alpha-scaled selected term <=[1+S^(1/q)(S/L)^(1/q-1/2)]Q_q, by Holder and the concavity of t^(q/2). At q=1 the same estimates use the maximum norm for q'=infinity.

For q>2, the entire s-axis B is one s-column; its points meet distinct t-columns for every t!=s. The h_s-supported functional has E norm <=S^(1/q)L^(1/q). Keep the s-column in Q_q and apply Cauchy-Schwarz, then sum a_i over the SN/L columns. With alpha=N^(-1/q)L^(1/q-1), the unselected term <=delta^(-1)S^(2/q)L^(1/q-1/2)Q_q. On selected A of size m, the E norm of p_s supported there is <=sqrt(m)+S^(1/q)m^(1/q), so the local sum is <=[m+S^(1/q)m^(1/2+1/q)]Q_q. Use sum m=N, m<=L, and
(sum m^q)^(1/q)<=L^(1-1/q)N^(1/q),
(sum m^(q/2+1))^(1/q)<=L^(1/2)N^(1/q).
The scaled selected term is <=[1+S^(1/q)L^(1/q-1/2)]Q_q.
Both total coefficients tend to one at fixed S as L grows.

The passage to arbitrary test length is essential: for a diagonal family y_j choose one maximizing column i(j) for each target norm and nonnegative l_q' dual weights b_j realizing the strong q-norm. Group a_i=||(b_j)_(i(j)=i)||_q' and set V_ni=sum_(j:i(j)=i)(b_j/a_i) eta_nj y_jn, zero for a_i=0. Phases of modulus <=1 align p_s on C_i, zero off C_i. Each row remains rank one. For each f, the l_2 norm across rows in one group is at most sum_j (b_j/a_i) times the corresponding original l_2 norm, hence by Holder <=the l_q norm of those original norms. Summing q-powers in groups and taking suprema gives Q_q(V)<=Q_q(y). The weighted column sum equals the original strong q-norm. Choose L so the total coefficient <=2. Consequently K_q<=2 sqrt(3), with no dependence on test length, and pi_q>=S^(1/q)/B_q. The scaled direct sum of finite examples with pi_q>=4^j and K_q<=2sqrt(3), using block weights 2^-j, is bounded, block diagonal, has uniform K_q by Minkowski and contractive coordinate projections, and has pi_q=infinity on restriction to finite groups. This checks both halves of the original question.

The sharp constant companion also checks: at scale j take all ordered d-tuples of pairwise disjoint r_j-subsets of [m], with r_j=A^(j-1), m=d A^(R-1), p_j=r_j/m, and N_j tuples. In a Hilbert domain the square weak test norm is the maximum row covariance norm. Choosing x_ni=r_j^(-1/2)e_k for i in G_nk and zero otherwise gives identity covariance in every row. The target beta-weighted maximum of column sums with beta=1/(N_j sqrt(p_j)) yields pi_2>=dR. On any diagonal use unit row directions and scalar coefficients, select maximizing target columns, and dual l_2 weights. Cauchy-Schwarz in each row bounds the strong norm divided by Q_2 by the supremum over probability weights w on [m] of sum_j E sqrt(max_k Z_jk), where Z_jk=sum_(i in G_k)w_i/p_j. For w_i<=epsilon p_j, negative pairwise covariance of uniform-subset indicators gives variance <=epsilon, hence contribution <=sqrt(1+sqrt(d epsilon)); for w_i>Mp_j, expectation of the sum of individual square roots is <=d/sqrt(M); for middle weights contribution <=sqrt(d mu_j). Middle bands are disjoint across scales when A>M/epsilon, so sum_j mu_j<=1. Thus K_2<=R[sqrt(1+sqrt(d epsilon))+d/sqrt(M)+sqrt(d/R)]. Let epsilon decrease, M,R increase. The ratio tends to d; the upper constant is sharp, including d=2. All finite spaces can be extended by zero-action blocks.

The rank-one companion's slope replacement v_s=(1,t_s), phi(z)=z_1, h_s(z)=z_2-t_s z_1 is valid; every non-nearest complex slope has distance bounded below by the grid separation, and kth non-nearest distance is >=c sqrt(k/S) by packing disjoint disks. Hence sums of inverse pth powers are <=C_p S^(p/2) for p>2 and <=C S log(S+1) for p=2. The author's slice proof below two and affine-plane proof above two exploit exactly the same distinct/shared column counts, with the annihilator ratios as multipliers. The mixed target above two is a subspace of l_q(l_2); E likewise is such a subspace, and X is a quotient of l_q'(l_2). Uniform convexity and reflexivity pass to the indicated spaces and l_2 sums (uniform moduli when exponents are fixed). Scaling finite examples as above yields compact rank-one-block operators. I find no mathematical obstruction in the companion; the bounds below strengthen its sufficient cross-exponent intervals without claiming the still-open upper endpoint.

## 2. New rank-sensitive exact Hilbertian theorem

Let block dimensions be arbitrary finite dimensions, and suppose rank(T_n)<=r for every block map. Then

    K_2(T) <= pi_2(T) <= r K_2(T).

Proof: for a finite test U_n, take the rank-one orthogonal projections P_nk spanning (ker(T_n U_n))^perp, with zeros to make r. Although U_n need not equal sum_k U_nP_nk, their images under T_n agree exactly. Every split piece is on a diagonal and its Q_2 does not exceed Q_2(U). Sign symmetrization and Minkowski now give the inequality as above; approximate by finite support. In particular for rank-one block maps **pi_2(T)=K_2(T)**, even without any uniform block-dimension bound. The factor r for general rank is sharp by the preceding independently accepted identity example with d=r. The case r=0 is trivial.

## 3. New sharp cross-exponent theorem below two (including q=2)

For 1<=q<=2 and 1<=p<infinity, the unrestricted dimension-two UFDD implication K_q(T)<infinity => pi_p(T)<infinity holds for all such T **if and only if p>=2**. In fact there is one compact rank-one-block operator between reflexive complex spaces with K_1<=2 sqrt(3) but pi_p=infinity simultaneously for every p<2. Its source is uniformly convex and its target has a compatible unconditional basis.

The positive direction is pi_p<=pi_2<=2K_2<=2K_q for p>=2, by the summing-ideal inclusion theorem. In the rank-one class the factor 2 can be replaced by 1. Here is the full counterexample, including the formerly open interval from the author's sufficient negative range up to 2.

Fix 1<p<2. For S distinct real slopes t_s=s/S, v_s=(1,t_s), phi(z)=z_1 and h_s(z)=z_2-t_s z_1, choose a grid of N=L^S rows, with columns i=(s,k) supported on C_i={n:n_s=k}. Define

    ||f||_E=(sum_i (sum_(n in C_i)|f_n(v_s)|^2)^(p/2))^(1/p),  X=E*.
    ||y||_Y0=alpha max_i sum_(n in C_i)|y_n|, alpha=L^(1-1/p)/N.
    Y=Y0 direct-sum_2 l_2^N, T_n(z)=(phi(z),0).

The auxiliary scalar coordinate in each block makes the target blocks two-dimensional. Both are norms, their block phases are isometries, and the target has a compatible unconditional coordinate basis. The original test U, v_s on C_i and zero elsewhere, has Q_p(U)=1 and strong p-norm at least S^(1/p). Since B_p=1, pi_p(T)>=S^(1/p).

For a rank-one-row test array V labeled by these columns, choose s(n) nearest to the slope ratio of the row direction (arbitrary if its first coordinate is zero). If s!=s(n), then |phi(z)|<=2S |h_s(z)| on that row line: the non-nearest distance is >=1/(2S) by triangle inequality. On an s-axis line B the s-columns i_n are distinct, and for each t!=s its points share one column. Let A={n in B:s(n)=s}, m=|A|. Choose f_n=phi on A and zero elsewhere. Its E norm is <=m^(1/p)+S^(1/p)sqrt(m). Retain the distinct i_n in the definition of Q_1 to get
    sum_(n in A)|phi(V_ni_n)| <= Q_1(V)[m^(1/p)+S^(1/p)sqrt(m)].
Over all s,B the A partition N rows, with at most G=SN/L groups. Sum m^(1/p)<=G^(1-1/p)N^(1/p), sum sqrt(m)<=sqrt(GN). After multiplying by alpha, the selected part is bounded by
    [S^(1-1/p)+S^(1/p+1/2)L^(1/2-1/p)] Q_1(V).
For the unselected entries choose f_n=h_s on B and zero elsewhere. Since |h_s(v_t)|<=1 and h_s(v_s)=0, its E norm <=S^(1/p)sqrt(L). Again keep the distinct i_n in Q_1, then multiply by 2S for the non-nearest ratios. There are SN/L lines. The scaled unselected part is <=2 S^(2+1/p)L^(1/2-1/p)Q_1(V).

Thus the total alpha-weighted sum over the supported entries of any rank-one-row V is at most
    [S^(1-1/p)+(S^(1/p+1/2)+2S^(2+1/p))L^(1/2-1/p)] Q_1(V).
For arbitrary diagonal y_j choose a maximizing output column i(j), then group
    V_ni=sum_(j:i(j)=i) eta_nj y_jn,
with phases aligning phi on C_i and zero off C_i. Row rank remains one, and Minkowski on the l_2 row norm, summed over i, gives Q_1(V)<=Q_1(y). The supported-entry sum is exactly sum_j||Ty_j||. The sign inequality gives Q_1(y)<=sqrt(3)w_1(y). Choose L large enough that the bracket is <=2 S^(1-1/p), possible because 1/2-1/p<0. Scale T by S^(-(1-1/p)). The resulting K_1<=2sqrt(3), whereas pi_p>=S^(2/p-1), which diverges.

For the single operator choose p_j=2-1/(j+1) and finite examples with the scaled pi_(p_j)>=4^j. Use l_2 direct sums and operator weights 2^-j. These are reflexive (l_2 sums of finite-dimensional spaces); X is uniformly convex because each X_j is a quotient of l_(p_j')(l_2), where p_j' lies in [2,3], a family with a common modulus of uniform convexity. Standard permanence under quotients and l_2 sums applies. Each finite operator norm is <=K_1<=2sqrt(3) since every vector is on a diagonal. Thus the scaled sum is bounded and compact by norm approximation by finite truncations. The projection of a diagonal to each finite group is contained in a local diagonal; Minkowski and contractive projections give K_1<=2sqrt(3). For any p<2, eventually p<=p_j, and restricting to those groups gives pi_p>=2^-j pi_(p_j)>=2^j. The rank-one theorem shows pi_2=K_2<=K_1, so the boundary is sharp. This even rules out p<2 when q=2. All estimates are analytic; no finite numerical evidence is needed.

## 4. New widened negative cross-exponent interval above two

For fixed 2<q<=p, there are compact rank-one-block examples between uniformly convex complex spaces with K_q finite and pi_p infinite whenever

    p < p_+(q) = q(q+1+sqrt(q^2-3))/(q+2).

This is strictly stronger than the author's sufficient endpoint 2q^2/(q+2), but not a claim of sharpness for q>2.

Take S=m^2 complex slopes t_s=(a+ib)/(m-1), 0<=a,b<m, and v_s, phi, h_s as above. Choose L a power of two >=S. Rows are the N=L^2 points of the affine plane over F_L. For each s choose a different field slope l_s and use the L parallel lines C_(s,k) of that slope, with |C_i|=L. Distinct slope partitions are orthogonal: any one of these lines meets each line of a different slope at exactly one point. Use E with exponent p, X=E*, the rank-one map T_n, and scalar target
    ||y||_Y0=alpha (sum_i (sum_(n in C_i)|y_n|^2)^(q/2))^(1/q),
    alpha=L^(-1/p-1/2).
As above, use an auxiliary l_2^N coordinate for the second output dimensions. On U the square weak p-norm is exactly one, each of the SL output columns has norm >=alpha sqrt(L)=L^(-1/p), hence pi_p>=S^(1/p)/B_p.

Consider any diagonal family y_j, with common row slope ratio r_n wherever the first coordinate direction is nonzero. Choose nearest s(n). In each column C_i let A_i be the rows assigned to its own s, with m_i=|A_i|. These sets partition N rows. For f_n=phi on A_i, zero elsewhere, orthogonality of partitions gives ||f||_E<=sqrt(m_i)+S^(1/p)m_i^(1/p). In Q_q(y) apply this functional, retaining rows A_i; the l_q norm in test index of the l_2 output on A_i is at most Q_q(y)||f||_E. Now take l_q across columns, use sum m_i=N, m_i<=L and q<=p. The scaled selected contribution is bounded by
    alpha [L^(1/2-1/q)N^(1/q)+S^(1/p)(SL)^(1/q-1/p)N^(1/p)] Q_q(y)
    = [L^(1/q-1/p)+S^(1/q)L^(1/q-1/2)] Q_q(y).

For an unselected row in C_i put f_n=h_s/(r_n-t_s); this evaluates exactly to phi on its row direction. Set f_n=0 when the row direction has zero first coordinate, or when selected or outside C_i. The s evaluations vanish and every other direction separates the support rows in distinct columns, so
    ||f||_E<=sqrt(2) S^(1/p) (sum_(n in C_i, unselected)|r_n-t_s|^(-p))^(1/p).
Packing disjoint disks around the complex grid slopes shows, after omitting the nearest point, kth distance >=c sqrt(k/S) (the second-nearest distance is at least half the separation). Thus sum_(s!=s(n)) |r_n-t_s|^(-p)<=C_p S^(p/2) because p>2. Apply the functional in Q_q and take l_q over columns. Using concavity of q/p and the sum over all N rows, the scaled unselected term <=
    alpha sqrt(2) S^(1/p) (SL)^(1/q-1/p) (N C_p S^(p/2))^(1/p) Q_q(y)
    = C'_p S^(1/q+1/2) L^(1/q-1/2)Q_q(y).
By Minkowski and the sign inequality, K_q is <=sqrt(3) times the sum of the coefficients above. Choose L a power of two comparable to S^A, where
    A=(1/q+1/2)/(1/2-1/p)=p(q+2)/(q(p-2))>1.
The error terms are then <=constant(p,q) L^(1/q-1/p). Divide the operator by L^(1/q-1/p), obtaining uniformly bounded K_q and
    pi_p >= c(p,q) S^(1/p-A(1/q-1/p)).
The exponent is positive precisely when q^2(p-2)>p(q+2)(p-q). Its upper root is the stated p_+(q), and its lower root is below q (since at p=q the strict inequality holds). Moreover p_+(q)>2q^2/(q+2) since 1+sqrt(q^2-3)>q for q>2. Choose finite examples with growing pi_p and pass to the compact scaled l_2 sum as in section 3. Both spaces are uniformly convex: E is a subspace of l_p(l_2), X a quotient of l_p'(l_2), Y0 a subspace of l_q(l_2), all with fixed exponents. The auxiliary coordinates and sums preserve this property. For p<q the negative conclusion follows from p-summing inclusion and the q=p example. The exact threshold at and above p_+(q) is unresolved.

## Status

Independent mathematical A ACCEPT on the exact original and both exact companion blobs. The rank-sensitive Hilbertian constant and the complete sharp below-two cross-exponent region, plus the improved above-two interval, are new companion theorems awaiting review. No extra original counts. B and dated external-answer comparison required before promotion of MO 518394.
