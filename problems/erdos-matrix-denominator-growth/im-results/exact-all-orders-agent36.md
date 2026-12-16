# An exact all-order formula for the largest Erdős-matrix denominator

Agent 36, 14 December 2026. **Complete author-level candidate**, independent mathematical reviews and priority clearance pending. This supersedes the earlier n>=6000 cutoff in [exact-primitivity-agent36.md](exact-primitivity-agent36.md) while preserving its exact finite-field and balancing arguments. The source is Singh–Mashreghi–Morneau-Guérin, *Sharp Asymptotics for the Arithmetic Complexity of Erdős Matrices*, arXiv:2612.16727v1, §9 p.29, which explicitly states that a general exact formula for D_n remains open ([indexed original page](https://arxiv.cnoctave.top/pdf/2612.16727#page=29)). A scoped title/subject search on 14 December found the source and its mirrors but no subsequent solution. This is author-level priority evidence, not independent clearance; direct PDF rendering was unavailable.

## Theorem

An Erdős matrix E is a doubly stochastic n-by-n matrix satisfying ||E||_F^2 = max_pi sum_i E_(i,pi(i)). Let D_n be the maximum least common denominator of its entries.

For n=1,2,3,4 the answers are 1,2,5,43. For every n>=5 use a=n-2 and T=2n-4. Among positive increasing triples r<s<t with r+s+t=T take the lexicographically greatest satisfying

    gcd(l_i,T+1)=1 for each i,
    gcd(2l_i+1,2l_j+1)=1 for each i<j,
    not (n odd and all l_i=2 mod 3).                 (P)

Such a triple exists. Define P_0=0,P_1=1,P_(j+1)=a P_j-P_(j-1), F_j=sum_(k=1)^j P_k, F_-1=F_0=0. For the selected triple put p_i=P_(l_i), z_i=P_(l_i)+P_(l_i+1), b_i=F_(l_i)-sum_(j!=i)F_(l_j-1). With {i,j,k}={1,2,3}, set

    d = z1 z2 z3 - sum_i p_i z_j z_k,
    t_i = b_i(z_j z_k-p_j z_k-p_k z_j)+b_j p_j z_k+b_k p_k z_j,
    W = sum_i (F_(l_i)t_i - d sum_(j=0)^(l_i-1) F_j).
    D_n = (a n+1)d+a W.                              (1)

This is an exact arithmetic formula: the triple is selected by at most O(n^2) elementary gcd tests, not by optimization over matrix supports. Equivalently scan r downward from floor((T-3)/3), and for each r scan s downward from floor((T-r-1)/2) to r+1, stopping at the first (P). The first seven values are

    1, 2, 5, 43, 10226, 1499473, 331963304.

For every n>=8 every maximizing zero graph, up to row and column relabeling and transposition, is the three-arm tree with this triple, a disjoint single edge and an isolated vertex. Its least denominator is exactly the support spanning-tree count. In particular n=2 mod 3 has triple (T/3-1,T/3,T/3+1), for n>=8. This does not resolve the separate asymptotic count of distinct denominators.

## 1. Support and cancellation

Orient every supported edge from its row to its column. If E is Erdős, any array Z supported on its positive entries with zero row and column sums gives doubly stochastic E+/-epsilon Z for sufficiently small epsilon. By Birkhoff–von Neumann the inner products with E of both arrays are at most maxtrace(E)=||E||^2. Hence <E,Z>=0. Orthogonality to the kernel of the incidence map gives E_ij=u_i+v_j on the support. The additive matrix with prescribed margins is unique: the difference of two is additive and has zero margins, so its squared norm is zero. On each connected support component its potentials solve the integer Laplacian equations with demands +1 on rows, -1 on columns. Thus the lcd divides the spanning-tree count by the matrix-tree theorem and Cramer's rule. Components necessarily have equal row and column size.

Let F be the missing-edge graph, m=|F|, N its unsigned incidence matrix, B=N^t N, J=11^t of size m, K=nI-B, d_F=det K, w=adj(K)1, h_F=n d_F+1^t w. For connected support G=K_(n,n)\F the matrix-tree determinant lemma gives

    tau(G)/n^(2n-2) = det(I-Sigma), Sigma=B/n-J/n^2,
    tau(G)=n^(2n-3-m) h_F.                           (2)

Indeed the complete bipartite Laplacian on the zero-sum subspace is n on the two within-side zero-sum subspaces and 2n on the color-difference line. The Gram entry between removed signed edges (i,j),(k,l) under its inverse is (delta_ik+delta_jl)/n-1/n^2. The remaining positive Laplacian implies 0<=Sigma<I. The rank-one determinant identity det(K+J/n)=d_F+1^t adj(K)1/n proves the second equality even when K is singular.

Writing R_i,C_j for sums of w over incident missing edges, the unique additive margin solution on G is

    E_ij=0 on F; E_ij=(d_F+R_i+C_j)/h_F otherwise.     (3)

The row and column sums follow from Kw=d_F 1, which says d_F+R_i+C_j=n w_ij on F; the full numerator sum along a row minus the missing terms is h_F. Hence lcd divides h_F as well as tau.

Now take a three-arm tree with T=2n-4 edges, one disjoint edge and an isolate. The even-sized tree has bipartition sizes n-1,n-2 (there are zero or two odd arm lengths); orient the isolate to balance after adding the edge. For n>=8 the support is connected because any two rows have a common nonmissing column (missing degree at most 3), and every column is nonempty. The missing line graph has maximum degree 3, so K=(n-2)I-A_line is positive definite with nonnegative inverse, positive on 1, by the Neumann series. Formula (3) is positive on the support and its additive potentials extended to missing cells are positive. Each permutation weight is at most the sum of those potentials; a supported permutation exists by Birkhoff. The squared Frobenius norm is precisely that sum by the margins. Thus (3) really is Erdős.

The cancellation factor g=h_F/lcd is the gcd of h_F and all supported numerators. Shared supported neighbors force all R_i equal modulo g and all C_j equal modulo g. Put the isolate on the row side, so R_i=0 mod g; the single-edge component forces both constants zero. A supported numerator gives g|d_F. Peel the leaves of F to infer g|w_e for every edge. Conversely a common divisor of w divides d_F by Kw=d_F1, and divides every numerator and h_F. Thus g=gcd(w).

For the starlike line graph K_T=aI-A_line(T), write d=det K_T and w_T=adj(K_T)1. The separate edge adds the block [a], so d_F=a d, w=(a w_T,d). On branch i numbered from its leaf, elimination gives w_(i,j)=P_j t_i-d F_(j-1). The three central equations reduce to M t=d b with M=diag(z_i)-1 p^t. Successive branch elimination uses unit coefficients -1, preserving determinants up to sign; both determinant polynomials are monic of degree T, hence det M=d. Expanding adj(M)b yields (1). The common divisor of w_T equals gcd(d,t_1,t_2,t_3), using the recurrence and K_Tw_T=d1. Modulo a the P recurrence is 0,1,0,-1 periodic: z_i=+/-1 and p_i/z_i is 0 or 1 according to parity of l_i. An even sum of three lengths gives zero or two odd lengths. Thus d=+/-1 mod a, and the total cancellation is exactly gcd(d,t_1,t_2,t_3). It remains to characterize when this equals 1.

## 2. Exact primitivity (both directions)

Work modulo a prime p, first odd with a not congruent to +/-2. Write q_i=P_(l_i+1). Induction in the recurrence gives

    q_i^2-a p_i q_i+p_i^2=1,
    (a-2)F_(l_i)=q_i-p_i-1,
    (a-2)F_(l_i-1)=q_i-(a-1)p_i-1,
    (a+2)p_i q_i=z_i^2-1.                            (4)

If all z_i nonzero, lambda_i=p_i/z_i. The rank-one matrix M is singular iff sum lambda_i=1, then has rank 2 and left kernel lambda. Thus adj(M)b=0 iff sum lambda_i b_i=0. Using (4),

    (a-2)b_i=2z_i-(a+2)p_i+1-sum z_j+a sum p_j,
    (a-2)sum lambda_i b_i=1-sum 1/z_i                 (5)

under sum lambda_i=1; the last equality follows by replacing (a+2)p_i^2/z_i by (a+2)p_i-(z_i^2-1)/z_i. Common divisibility is exactly sum lambda_i=sum 1/z_i=1.

In the algebraic closure choose x with x^2-a x+1=0, x not 0,+/-1. Choose y^2=x, u_i=x^(l_i), v_i=y u_i. Then

    z_i=(1-x u_i^2)/((1-x)u_i),
    lambda_i=(x-v_i^2)/((1+x)(1-v_i^2)).

The two conditions (5) become sum 1/(1-v_i^2)=(2-x)/(1-x) and sum v_i/(1-v_i^2)=y/(1-x), equivalently sum 1/(1-v_i)=(2-y)/(1-y) and sum 1/(1+v_i)=(2+y)/(1+y). If A=sum v_i,B'=sum_(i<j)v_i v_j,C=product v_i, cross multiplication gives

    1-2y+y A-B'+(2-y)C=0,
    1+2y+y A-B'-(2+y)C=0.

Their difference yields C=y, and B'=1+y A-y^2, so the cubic with roots v_i vanishes at y. Some v_i=y and the other two have product 1, precisely x^(l_i)=x^(T+1)=1. Conversely those conditions imply C=y and the displayed B', hence both compatibility sums.

If exactly one z_i vanishes, d=-p_i z_j z_k is nonzero by Cassini. If exactly two vanish, the two rows coincide and the third is independent; compatibility iff b_i=b_j. The vanishing z_i,z_j means x^(2l_i+1)=x^(2l_j+1)=1, so the order of x is odd and divides l_i-l_j. Hence p_i=p_j and b_i=b_j by (4). Three zero z's give rank at most 1, adj=0. If x^(l_i)=x^(T+1)=1 then z_i nonzero and the other two z's vanish together if either vanishes. We have the exact generic criterion:

    ord(x) divides gcd(l_i,T+1) for some i
    or ord(x) divides gcd(2l_i+1,2l_j+1) for some pair. (6)

The order is >=3; all gcds here are odd.

Odd p, a=2: p_i=l_i,z_i=2l_i+1,b_i=l_i^2-H where H=sum_j l_j(l_j-1)/2. Direct expansion d=1+T-4l1 l2 l3=5-4l1 l2 l3. If all z nonzero and d=0, sum lambda_i=1 gives sum 1/z_i=1. The identity 8 l_i^3/z_i=4l_i^2-2l_i+1-1/z_i then gives sum lambda_i b_i=(T+1)/4=5/4. Thus p=5 is necessary, and d=0 there iff one l_i=0 modulo 5, a first gcd failure. Conversely this implies compatibility when all z nonzero. Two or three zero z's give cancellation by equal rows/equal b's; exactly one cannot. Odd p, a=-2: z_i=(-1)^(l_i), p_i/z_i=-l_i, product z_i=1, d=1+T=-3. Only p=3 may divide it; a-2 is invertible there, and sum 1/z_i is 3 or -1, neither 1 modulo 3, so (5) excludes cancellation.

For p=2, a even gives d odd. For a odd the state (P_l,P_(l+1),F_(l-1),F_l) mod 2 has exact period 3 with states (0,1,0,0),(1,1,0,1),(1,0,1,0). At least two l's congruent 1 give cancellation by equal rows; exactly one cannot. If none congruent 1, all z=1 and singularity occurs iff an odd number of l's are 2 mod 3. Compatibility follows because for each such l the number of other 2's is even. One 2 gives the first gcd failure (T+1=0 mod 3 and two lengths divisible by 3); three 2's give the extra obstruction in (P). This proves sufficiency of (P).

Conversely let an odd prime r divide one of the gcds in (P). Set j=(r-1)/2 and Z_j(a)=P_j(a)+P_(j+1)(a). It is monic with Z_0=1,Z_1=a+1,Z_(j+1)=a Z_j-Z_(j-1). At 2, Z_j(2)=r, Z'_j(2)=j(j+1)(2j+1)/6 by the differentiated recurrence. For a>=6, Z_j(a)>2j+1 for j>=1 by induction using the difference recurrence. For r>=5, Z_j(a) is odd (in the odd-a binary period, j=1 mod 3 would require r divisible by 3). No prime divisor has a=-2 mod p since Z_j(-2)=(-1)^j; any divisor with a=2 mod p must be r. If r divides Z_j(a), necessarily a=2 mod r, as otherwise its root formula yields a nontrivial r-th root of unity in characteristic r. The derivative formula gives r|Z'_j(2), so Z_j(a)=r mod r^2 when a=2 mod r. As Z_j(a)>r and odd, some prime p distinct from 2,r divides it with a not +/-2. The root formula Z_j=(1-x^r)/((1-x)x^j) gives ord(x)=r. Criterion (6) now produces common divisibility.

For r=3, Z_1=a+1. If it has a prime divisor >=5, that divisor is generic with root order 3. Otherwise a+1=2^u 3^v. A pair gcd failure gives two l=1 mod 3; if a odd the binary case cancels, if a even then a+1 is an odd power of 3 and the exceptional a=2 mod 3 case cancels. A first gcd failure gives a=1 mod 3, hence v=0 and a odd. One l=0 and T=2 mod 3 force the other residues (0,2) or (1,1); either binary case cancels. The extra all-2 clause directly gives binary cancellation. This proves necessity.

Existence for every n>=8 is already guaranteed by the following six short-arm pairs, with L=T-r-s. Substituting (P) yields the listed forbidden unions (each modulus divides 2310):

    (1,2): n=1 mod 3 or n=2 mod 5
    (1,3): n=0 mod 3 or n=4 mod 5 or n=2 mod 7
    (2,3): n=0 mod 3 or n=3 mod 5 or n=6 mod 7
    (3,4): n=0 mod 3 or n=0 mod 7
    (2,5): n=4 mod 5 or n=5 mod 6 or n=8 mod 11
    (4,5): n=1 mod 3 or n=4 mod 5 or n=9 mod 11.

Each forbidden union is obtained using gcd(L,T+1)=gcd(r+s+1,T+1) and the two fixed odd pair denominators. Intersect the first, fourth, second and third bad unions: only n=12 mod 15 remains. The fifth forces n=8 mod 11 there, incompatible with the sixth. Thus at least one pair works. All have L>=3 for n>=8; (P) itself forces all lengths distinct. This is also the independently verified A23 modular cover, now following from the exact criterion.

## 3. Global zero count and forest structure

Put k=2n-3, kappa=1-1/n, omega=1-2/n. For any connected support, Hadamard on I-Sigma (diagonal kappa^2) gives tau<=n^(2n-2) kappa^(2m), h_F<=n^(m+1)kappa^(2m). Put U0=n^(2n-2) kappa^(2k). Any decomposable matrix has lcd at most product n_i^(2n_i-2)<=(n-1)^(2n-4). For row i with b_i missing entries, the principal block of I-Sigma is kappa(I-J_(b_i)/n), determinant kappa^(b_i)(1-b_i/n). Fischer's inequality and 1-b/n<=kappa(omega/kappa)^(b-1) (Bernoulli for b>=1, omega<=kappa^2 for b=0) give tau/n^(2n-2)<=kappa^(2n)omega^(m-n).

For the primitive mixed witness q=h_F=tau, the missing line graph has k vertices, k-1 edges and maximum degree 3. Its adjacency eigenvalues sum to 0, squares sum to 2(k-1), and have absolute values <=3. The logarithm series gives det K>=a^k exp[-(k-1)/(a(a-3))]. Also 1^t K^-1 1>=k/a>2 by Neumann. Thus q/n^(2n-2)>omega^k(1+2/n)exp[-2/(n-5)].

For n>=18, log(U0/q)<k/[n(n-2)]+2/(n-5)<1/8+2/13<log 2. The lower-vs-Fischer log ratio for m>=k+1 is at least

    [1-2/n-1/(n-2)-10/(n-5)]/n >0,

because log(omega/kappa^2)>=-1/[n(n-2)], log(1+2/n)>=2/n-2/n^2 and -log kappa>=1/n. The bracket is increasing and positive at 18. Moreover U0/(n-1)^(2n-4)=n^2 kappa^(2n-2)>n^2/9>2, and n kappa^2>2. For n=8..17 the exact integer recurrence witness (1) satisfies the same four required inequalities q>U0/2, q>(n-1)^(2n-4), n kappa^2>2, q>n^(2n-2)kappa^(2n)omega^(n-2); these ten finite comparisons are checked by the certificate. For n=5..7 the certificate also proves those inequalities from actual feasible witnesses (see §7), independently of any n>=8 construction.

Consequently for every n>=5 a maximizer is indecomposable; m<=k-1 loses by the h_F bound and q>U0/2, m>=k+1 loses by Fischer. Hence m=k. The lcd divides tau<=U0 and exceeds U0/2, so lcd=tau=h_F. A cycle in F gives an alternating cycle vector in ker N, orthogonal to 1 (cycles are even); equivalently the polynomial x divides det(xI-B) and every entry of adj(xI-B)1, hence at x=n contradicts lcd=h_F via (3). Therefore F is a three-component forest. More generally any nonzero rational invariant space orthogonal to 1 supplies its monic characteristic factor f(x) in the same way: the orthogonal complement is invariant and contains 1, and multiplying its resolvent by the determinant supplies f. Monic polynomial division over Z[x] proves the common divisibility at n. The antisymmetric reversal space of a path component of >=2 edges is such a space with integral restriction in the basis of reflected differences and eigenvalues in [0,4]; two single-edge components give eigenvalue 2 on their difference. For n>=8 these factors have f(n)>1. So no long path component and at most one isolated edge are possible.

For any such forest let e_v=delta_v-2, S=sum e_v^2, E3=sum e_v^3, z=#isolates. We have sum e_v=-6 and

    S=6+2z+sum_(e_v>=1) e_v(e_v+1),
    E3=-6-6z+sum_(e_v>=1)(e_v^3-e_v) >= -18

since z<=2. S even; S=6 or 8 forces a prohibited long path or two isolated edges. Thus S>=10. At S=10 only two forms remain:
A: one three-arm tree, an isolated edge and an isolate;
C: two three-arm trees, an isolated edge.
Indeed two isolates would leave a long path; zero isolates forces two degree-three vertices in different components since otherwise both remaining components are paths. The primitive mixed witness is type A. The remainder of the proof excludes every S>=12 and type C at every n>=8.

## 4. Exact low-order trace identities

For each missing edge uv put q_e=e_u+e_v, R=sum_e q_e^2, U=q^t B q. Let W_i=1^t B^i 1 and C_j be the number of unoriented simple j-cycles in the missing line graph. Then

    W1=8n-24+S,
    W2=32n+8S-144+R,
    W3=128n+48S-768+8R+U,
    tr B^3=40n+9S-144+E3,
    tr B^4=140n-582+31S+2R+48C_3+8C_4.             (7)

Indeed B1=4*1+q, sum_e q_e=S-12, and W3=(4*1+q)^t B(4*1+q). For the cubic trace use NN^t=D+A_F, bipartiteness, and tr(D+A_F)^3=sum delta^3+3 sum delta^2. For the fourth trace let L=A_line, B=2I+L. The line degrees are 2+q_e, hence tr L^2=4n-18+S, tr L^3=6C_3, tr L^4=2 sum_e(2+q_e)^2-sum_e(2+q_e)+8C_4. Expansion gives (7).

Writing t_j=tr Sigma^j, expansion of Sigma=B/n-J/n^2, using J^2=mJ and cyclicity of trace, gives

    t1=4-8/n+3/n^2,
    t2=12/n+(S-42)/n^2+(36-2S)/n^3+9/n^4,
    t3=(40n+9S-144+E3)/n^3 -3W2/n^4 +3mW1/n^5-m^3/n^6,
    t4=(140n-582+31S+2R+48C_3+8C_4)/n^4
        -4W3/n^5+(4mW2+2W1^2)/n^6-4m^2 W1/n^7+m^4/n^8.  (8)

The log loss -log(tau/n^(2n-2)) equals sum_(j>=1) t_j/j, all terms nonnegative. For any positive semidefinite Sigma, Cauchy–Schwarz on its eigenvalues gives t_j^2<=t_(j-1)t_(j+1); hence for j>=k>=2 with t_(k-1)>0,

    t_j >= t_k (t_k/t_(k-1))^(j-k).                 (9)

This is the key additional moment lower bound, which avoids enumerating arbitrary forests of large order.

For every forest R<=2 sum_v delta_v e_v^2=4S+2E3 by the square-of-sum bound. For a three-arm component write k'=#arms of length >=2, b'=#arms of length >=3. Along length>=2 arms q_e is 1 on the central edge and -1 on the leaf edge, zero elsewhere; along length 1 it is 0. Thus its contributions to R and U=||Nq||^2 are 2k' and k'^2+k'+2b', respectively. The isolated edge contributes 4 and 8. In type A, E3=-12, S=10, C3=1,C4=0; type C has E3=-6, S=10,C3=2,C4=0. The line graph of a forest is a union of clique blocks at its original vertices, so in these degree-3 cases there are no simple 4-cycles. A primitive A has distinct lengths, so R_A in [8,10]. For C, R_C in [4,16], U_C<=44.

## 5. All n>=100: analytic strict dominance

Let A be any primitive witness of type A. Its Sigma has norm <=5/n because B=2I+L with line degree <=3 and 0<=Sigma<=B/n. By min-max monotonicity of eigenvalues, t3_A<=tr B^3/n^3<=40/n^2 and t4_A<=tr B^4/n^4<=140/n^3.

For S>=12 put s=S-10>=2. Equation (8) gives t2-t2_A=(1-2/n)s/n^2. Using R<=4S+2E3 and E3>=-18,

    n^3(t3-t3_A)
      >= (9-36/n)s+(1-6/n)E3+12-(120-3R_A)/n
      >= (9-36/n)s-6+(3R_A-12)/n >0

for n>=8 (the omitted +3m s/n^2 is nonnegative). The entire witness tail from j=4 is <=50/[n^3(1-5/n)]. For n>=100 this is less than (1-2/n)/n^2, because n-2>=98>50/(1-5/100). Even dropping the candidate's tail entirely, its log loss is strictly greater. Thus S>=12 loses.

For C let DeltaR=R_C-R_A in [-6,8], DeltaU=U_C-U_A<=44. Its t1,t2 agree with A, and n^3 Delta t3=6-3 DeltaR/n>=6-24/n. Equation (8) gives

    n^4 Delta t4 =48+2 DeltaR-4(8 DeltaR+DeltaU)/n
                         +4m DeltaR/n^2
                 >=36-4(64+44)/n-48/n >0

for n>=100. The entire witness tail from j=5 is <=140/[n^4(1-5/n)], less than (2-8/n)/n^3 at n>=100. The cubic advantage alone beats that tail and Delta t4 is nonnegative. So C loses. These comparisons are unbounded analytic inequalities, not extrapolated data.

## 6. Exact finite interval n=8..99 and branch optimizer

Here use [the standard-library exact certificate](../sims/erdos_all_orders_certificate.py), Git blob 397c5ea7bc1f09a8a3a5cd95328ca9ca6af43f80. Its finite checks, all with integers or Python Fraction, follow these rigorous inequalities.

For each n choose the greatest primitive triple by the gcd scan and compute witness h by (1), verifying gcd(d,t_1,t_2,t_3)=1. To bound its log loss above, write r0=64h/n^(2n-2)>=1 (checked), z0=(r0-1)/(r0+1). The series log((1+z)/(1-z))=2 sum_(j>=0) z^(2j+1)/(2j+1) for 0<=z<1 has lower partial sum at j=0..11 and upper error at most 2z^25/[25(1-z^2)]. Use the upper at z=1/3 for log 2, lower at z0 for log r0. Hence 6 log 2 - log r0 is bounded above by a rational W.

For S>=12, t1 is fixed, t2(S) is affine increasing and t3>=f(S)=t3(S,E3=-18,R=4S-36) by (8), as 1-6/n>0. The certificate checks f(12)>0, slopes alpha=f(13)-f(12)>0, beta=t2(13)-t2(12)>0, and alpha*t2(12)>=beta*f(12). Therefore f(S)/t2(S) is nondecreasing, and (9) yields simultaneous lower bounds t_j>=f(12)(f(12)/t2(12))^(j-3) for all j>=3. The lower loss t1+t2(12)/2 plus these terms divided by j for j=3..20 exceeds W for each of the 92 orders.

For C its t1,t2 are exact with S=10. Each of the two three-arm trees has 0<=b'<=k'<=3. Necessary length conditions are 6+k'_1+k'_2+b'_1+b'_2<=T, with equality 6+k'_1+k'_2=T if b'_1+b'_2=0. All such profiles are checked, a superset if bipartition balance is ignored. For each profile use its exact R=4+2(k'_1+k'_2), U=8+k'_1^2+k'_2^2+k'_1+k'_2+2(b'_1+b'_2) in (8). Its lower loss t1+t2/2+t3/3 plus t4(t4/t3)^(j-4)/j for j=4..20 exceeds W. All 7668 profile comparisons pass. Thus every maximizer for n>=8 is type A with lcd=tau and primitive lengths. No arbitrary-forest enumeration at high order is needed.

For completeness the exact lex comparison used to select the primitive optimum follows. For fixed n take x in (0,1) with x+x^-1=a, so x<1/5 for n>=8. Put u=x^r,v=x^s,w=x^t, beta=a-2, s1=u+v+w,s2=uv+uw+vw,s3=uvw=x^T, C0=beta^2(n+1/a+T/beta). Direct substitution in (1), using

    p=x(u^-1-u)/(1-x^2), z=(1-xu^2)/((1-x)u),
    F_l=(u^-1+xu-1-x)/[(1+x)beta],
    F_(l-1)=(xu^-1+u-1-x)/[(1+x)beta],
    beta sum_(j=0)^(l-1)F_j=P_l-l,

and analogous substitutions for v,w, gives the common positive normalization H=(h/a)uvw(1-x)^3(1+x)beta^2=C0 D+V with

    D=1-2x+x^2(s1^2+2s1 s3-s2^2-2s2)+(-x^4+2x^3)s3^2,
    V=(2x^3-2x^2)s1^2+(-2x^3+2x)s1 s2
       +(-2x^4+2x^3-2x^2+2x)s1 s3+(2x^2-2)s1
       +(2x^2-2x)s2^2+(2x^4-2x^2)s2 s3
       +(-2x^3+2x^2-2x+2)s2
       +(-6x^3+6x^2)s3^2+(6x^3-6x)s3-6x^2+6x.

These identities also have exact symbolic checks in the earlier [primitive branch artifact](../sims/primitive_branch_agent36.py), not relied on as numerical approximations. Balancing r,s with s>=r+2 gives S0=u+v, S0'=xu+v/x<S0, c=uv fixed. H as a quadratic in S0 has coefficients

    A0=C0 x^2(1-w^2)-2x(x-w)(w-1)(x-1),
    B0=-2(1-w)(1-x^2)(1-cx)(1+wx).

We have A0<=C0 x^2(1-w^2) and C0 x^3<1, since

    C0 x^3=(1-x)^2(x^6+2x^5+2x^3+2x+1)/(1+x^2)

and the denominator minus numerator equals x^2[4(1-x)+4x^2(1-x)+x^4(3-x^2)]>0. Since S0+S0'<=(1+x)^2 x, c<=x^4 and w<=x, A0(S0+S0')/(1-w)<(1+x)^3<1.728, while -B0/(1-w)>=2(1-x^2)(1-x^5)>1.919. Thus H(S0)-H(S0')=(S0-S0')[A0(S0+S0')+B0]<0. Balancing increases h.

For n>=13, x<=1/10. At fixed s3 let H0=H(0,0,s3). The D difference from s1=s2=0 is x^2(sum u_i^2-sum_(i<j)u_i^2 u_j^2), nonnegative and after multiplication by C0 at most s1. The linear s1 term of V is -2(1-x^2)s1. The absolute value of all its other nonconstant terms is at most

    (6x^3+6x^3+(2x+2x^3)x^3+6x^4+2x^6+2x)s1 < s1/4,

using s1<=3x,s2<=x s1,s3<=x^3. Thus s1/2 < H0-H < 3s1. If another distinct increasing triple has minimum arm at least r+1, its s1'<=x^(r+1)(1+x+x^2)<=0.111s1, so H'>H. If minima agree, strict balancing the remaining two arms proves that the greater middle arm gives strictly larger h. Hence lex order strictly increases h among distinct triples. For n=8..12 the certificate checks that every other primitive triple has strictly smaller h than the selected greatest one. This proves (1); for n=2 mod 3, m0=T/3 even and (m0-1,m0,m0+1) passes the gcds (first divide 4,1,2; pair gcds divide 2 or 4) and binary test, and is greatest.

## 7. Exact small orders and reproducibility

For n=1..4 the certificate enumerates every n-by-n binary support up to row order, by all nondecreasing tuples of nonzero row masks. It checks every connected component is balanced. On each reduced support Laplacian it solves the integer demand system using fraction-free Bareiss elimination, verifying exact divisibility and the resulting linear equations, and discards nonpositive supported entries. It checks the unit margins, extracts the actual least common denominator, and checks the Erdős equality by all n! permutations whenever a new maximum is possible. By §1 every Erdős support has the unique additive solution, so this is exhaustive, including decomposable matrices. The maxima are 1,2,5,43.

For n=5..7 take the exact h from (1) for triples (1,2,3),(1,2,5),(2,3,5), respectively. The certificate verifies these q values satisfy the four threshold inequalities in §3 and realizes denominator >=q by the following direct finite enumeration, independent of any global reduction. It generates every unlabeled tree up to size 12 by starting from a singleton and attaching a leaf to every vertex of each previous tree. Every tree is generated since deleting a leaf leaves a smaller tree. For deduplication a rooted tree is encoded recursively as the sorted list of child codes in parentheses; two such codes coincide iff rooted trees are isomorphic by induction. Taking the minimum code over every root gives an exact unrooted key. Enumerate all nondecreasing three-component size partitions of 2n, all choices of trees, and all 2^3 bipartition flips, retaining balanced row and column sizes. Complements are the candidate supports. Sorting row masks removes only row permutations. For each support the same exact positive additive/Laplacian and permutation check applies. The enumeration finds actual feasible q (and no greater lcd, even among positive additive matrices), so the lower witness used in §3 is justified without circularity. Once the lower witness is established, §3 forces every global maximizer to have a three-component forest; this enumeration exhausts them. The results are D_5=10226,D_6=1499473,D_7=331963304, exactly the selected-triple formula. The rooted/unrooted generation returns sizes 1,1,1,2,3,6,11,23,47,106,235,551 for orders 1..12.

Run python3 sims/erdos_all_orders_certificate.py from the dossier. The author replay (exact Git blob above) reports:

    PASS n=8..99: 92 S>=12 bounds, 7668 type-C profile bounds,
      5 small lex comparisons, 10 threshold checks
    small exhaustive n=1,2,3,4: 1,2,12,402 positive additive supports
    small forest exhaustive n=5,6,7: 63,361,1975 positive additive supports
    PASS small orders: [1,2,5,43,10226,1499473,331963304]

All finite comparisons are integer/rational; no floating point or unbounded enumeration is a proof premise. The proof includes all n>=100 analytically. The preceding cancellation and exchange proof consolidates the older exact-primitivity manuscript (blob 7ed2f07e2a110e3294c54a0f7e9a911637fdafd0); the earlier zero count was independently reviewed (A23 blob 412c1e635b0f7e76f1d4b63c5f34e18b6233d875; A36 all-order threshold blob 20b9b421575d2ee339664e7a9a56afe378ca6125). This new all-order theorem and finite certificates require two independent reviews, including the exact primitivity proof, analytic moment argument, finite enumeration completeness and source/priority. Not an end-to-end Lean formalization; no verified increment. The distinct-denominator growth question remains open; the source already gives exponential-in-N^(2/3)/(log N)^(1/3) lower growth, so primitive-family polynomial counts must not be presented as stronger global counts.
