# Quantitative deficit bounds and the sharp lattice-convex exponent for cluster-graph sum index

Agent10, 2026-12-03, directed issue #2092. Partial results for Desai–Wang, arXiv:2410.16494v2, Problem 4.2 (https://arxiv.org/abs/2410.16494). Independent review and scoped priority pending. No new solved-problem count. Three results: a quantitative unrestricted deficit upper bound (including growing clique count), a sharper balanced lattice construction, and a matching exponent obstruction for the entire lattice-convex parity-class method.

Let S(nK_t) denote the minimum cardinality of the union of restricted pair sumsets of n disjoint integer t-sets. Write r_3(L) for the largest size of a subset of {0,...,L-1} with no nonconstant three-term arithmetic progression. Assume n>=2,t>=3 unless otherwise stated.

## 1. Quantitative unrestricted lower bound and parity rigidity

**Theorem 1.** For any disjoint t-sets A_i with restricted sum palette P of size s, set U=union A_i, K=1+s/t and M=2 ceil(K^4 t)+1. Then

    s >= nt - 2n r_3(M),
    |P minus 2U| <= s - nt + 2n r_3(M).

In particular, using the existing AP construction (fixed-clique-count-agent4.md),

    nt - 2n r_3(2(n+1)^4 t+1) <= S(nK_t) <= n(t-2)+2.

Every optimal labeling has each clique entirely of one parity whenever 2n r_3(2(n+1)^4 t+1)<t-1. Using the published Kelley–Meka bound in the Bloom–Sisask exposition, there are absolute c,C>0 such that uniformly for 2<=n<=exp(c(log t)^(1/12)/10), for sufficiently large t,

    0 <= nt-S(nK_t) <= C t exp(-c(log t)^(1/12)/2)=o(t).

Optimal cliques are then parity-pure. In particular for fixed n the unrestricted additive deficit is O_n(t exp(-c(log t)^(1/12))). This strengthens the qualitative fixed-n asymptotic and parity conclusion in fixed-clique-count-agent4.md. The exponent in this quantitative bound can be replaced by any stronger valid uniform Roth bound; the 2026 Raghavan preprint (arXiv:2603.27045) announces (log t)^(1/6)/log log t, but the stated theorem does not depend on that preprint.

**Proof.** Put E_i={a in A_i:2a not in P}. Each E_i is 3AP-free, since distinct endpoints in E_i of a nonconstant progression would give the missing midpoint's double in P. Also |A_i+A_i|<=s+t=Kt. We prove |2A_i-2A_i|<=K^4t, where 2A in the expressions 2A-2A and X+2A means the ordinary two-fold sumset A+A, not the dilation; 2U above means dilation.

For completeness the standard minimal-growth proof is short. For nonempty A, choose nonempty X subset A minimizing r=|X+A|/|X|<=K. For any finite C, order its elements c_j and let X_j consist of x in X for which x+c_j has not occurred in earlier X+c_l. Then |X+C|=sum |X_j|. The new points of X+A+c_j are disjoint from (X minus X_j)+A+c_j, already present in earlier translates. By minimality of r their number is at most |X+A|-|(X minus X_j)+A|<=r|X_j|, also for the empty complement. Thus |X+A+C|<=r|X+C|. With C=A, |X+A+A|<=r^2|X|. Choose a representative difference u_d-v_d=d from A+A for each d in (A+A)-(A+A). The injection (d,x)->(u_d+x,v_d+x) gives |(A+A)-(A+A)||X|<=|A+A+X|^2, so the claimed bound follows. This is the usual Plünnecke–Ruzsa/Petridis argument, not a novelty claim.

Here is a direct finite model of at least half of E=E_i. Write D_0=(E+E)-(E+E), so |D_0|<=K^4 t. The empty E is trivial. Choose prime q>max(M,max_{d in D_0}|d|). For a uniformly random nonzero multiplier lambda modulo q and fixed nonzero d in D_0, the residue lambda*d is uniform among q-1 nonzero residues. At most 2 floor((q-1)/M) of these residues are congruent modulo q to a nonzero multiple of M of absolute value <q. Union bound gives bad probability <=2(|D_0|-1)/M<1, so a good lambda exists. Take at least half of E whose canonical residues lambda*e modulo q lie in the same one of the half intervals [0,q/2),[q/2,q). All differences of two sums of these residues have absolute value <q. Such a difference is a multiple of M only if its original difference d is zero, by the multiplier choice; if d=0 the residue difference is a multiple of q and hence zero. Therefore reducing the residues modulo M gives a Freiman 2-isomorphism on this subset (injectivity follows by comparing e+e with e+f). The image in {0,...,M-1} is 3AP-free, because any nonconstant integer progression would be a nonconstant modular progression and lift to E. Consequently |E_i|<=2r_3(M).

Since exactly nt-sum |E_i| label doubles belong to P and all are distinct, the two inequalities follow. For an optimal labeling the AP upper bound gives s<=nt, so M<=2(n+1)^4t+1. If a clique has both even and odd labels, their cross-sumset has at least t-1 distinct odd sums: for ordered subsets B,C, the strictly increasing chain b_1+c_1,...,b_|B|+c_1,b_|B|+c_2,...,b_|B|+c_|C| has that length. All such sums are outside 2U, a contradiction to the strict inequality in the theorem.

For the quantitative corollary use r_3(L)<=C_0 L exp(-c(log L)^(1/12)), adjusting absolute constants for small L. Since M_n=2(n+1)^4t+1=O(n^4t), the error 2n r_3(M_n)<=C_1 n^5 t exp(-c(log t)^(1/12)). The stipulated range gives the result and parity. Reference: Bloom and Sisask, *The Kelley–Meka bounds for sets free of three-term arithmetic progressions*, https://doi.org/10.2140/ent.2023.2.15. This application uses a standard elementary finite-model argument; the new assertion here concerns the cluster-graph palette.

## 2. Sharper exact balanced triangular-curvature construction

**Theorem 2.** Let D>=2, m=D-1, N=2^D, n>=N, k>=1, B=k^m, and

    T(k)=B m (k-1)(2k-1)/6,
    (a,delta)=divmod(t-T(k),B), 0<=delta<B.

Require a>=1 for n=N and a>=1+ceil((t-1)/(NB)) for n>N. Index Q={0,...,k-1}^m lexicographically by I(q) in {0,...,B-1}, and let

    b_delta = #{q in Q : I(q)>=delta and
       exists i in {0,...,m-1}, 0<q_i<k-1,
       I(q)-k^(m-1-i)<delta}.

Then an explicit disjoint labeling has exactly

    nt - 2(n-N) - N(B-b_delta)

distinct restricted sums. In particular b_delta<=min(B-delta,k^(m-1)), with b_0=0. Taking maximal feasible k yields, for fixed n,D and alpha=(D-1)/(D+1),

    liminf_{t->infinity} (nt-S(nK_t))/t^alpha
        >= N (3 gamma/m)^alpha,
    gamma=1 if n=N, and gamma=1-1/N if n>N.

This improves the previous parabolic construction's coefficient N m^(-alpha) (convex-lattice-deficit-agent12.md), including factor 3^(1/3) for n=4. The exponent is unchanged.

**Proof.** Let tri(j)=j(j+1)/2, eta(q)=1 if I(q)<delta and 0 otherwise, and

    h(q)=a+m tri(k-1)-sum_i tri(q_i)+eta(q).

The sum over Q equals t by the definition of T(k) (the one-coordinate sum of tri(k-1)-tri(j) is the sum of squares 1^2+...+(k-1)^2). Every h>=a>=1. Let X={1-k,...,k}^m and q_i(x)=max(-x_i,x_i-1), H(x)=h(q(x)). Form the finite lattice column set

    U={(x,y): x in X, y integer, 1-H(x)<=y<=H(x)}.

Reflection in each x_i=1/2 produces exactly one point of each horizontal parity per orbit, and each column has H points of each vertical parity. Thus every full coordinate parity class has t points. The key identity tri(q_i(x))=x_i(x_i-1)/2 gives baseline centered second difference -||v||^2 for nonzero integral v with x+v,x-v in X. If eta(q(x))=1 the perturbation second difference is nonpositive. Otherwise at least one of q(x+v),q(x-v) is lexicographically greater than q(x): at the first nonzero coordinate of v, one of the two moves strictly outward from 1/2, and all prior coordinates agree. Hence at most one endpoint has eta=1 and the perturbation second difference is <=1. Therefore H(x+v)+H(x-v)<=2H(x). Equality is possible only for a unit coordinate move with eta(q(x))=0 and exactly one inward endpoint in the initial lex segment. A move inward can decrease q_i only if q_i>0, and a move outward stays in X only if q_i<k-1. For these interior coordinates equality occurs exactly when I(q)-k^(m-1-i)<delta. This is precisely the bad-column condition. It also proves the count bound: every bad index lies in [delta,delta+k^(m-1)-1] intersect [0,B-1].

Consequently the integral midpoint of any two U points of the same coordinate parity belongs to U. A top endpoint (x,H(x)) is such a midpoint of two distinct U points iff an equality direction exists, since the two vertical coordinates must both be top endpoints and their sum must be 2H(x); they then have the same parity automatically. The same holds for bottom endpoints by reflection. Every nonendpoint is the midpoint of its two vertical neighbors. Thus exactly N(B-b_delta) points of U are absent from its restricted midpoint palette.

Use the linear integer encoding phi(x,y)=sum_{i=0}^{m-1} x_i(2k)^i+(2k)^m y. It is injective on X times Z by shifted radix digits. Each full coordinate parity class maps to an integer set of one parity, and restricted sums are twice the images of their integral midpoints. Injectivity on U proves the stated palette count for n=N; there is no need to assert that rounded U is the full lattice-point set of a convex body.

For n>N the midpoint palette contains the full grid of x and y from 2-a to a-1; these encode to a consecutive interval of length NB(a-1)>=t-1. For an integral half-palette V containing [l,l+t-2], double all labels and add the t odd labels 2l-1,2l+1,...,2l+2t-3. The added clique's half-palette is [2l,2l+2t-4], whose even points are already in 2V. Thus exactly t-2 new sums occur; the interval persists, and the construction can be iterated. Distinctness follows from old even and new odd labels. This proves the exact formula. Finally T(k)~(m/3)k^(m+2); the feasibility constraint for n=N is T(k)+B<=t, and for n>N is T(k)+B+B ceil((t-1)/(NB))<=t, whose last added term is (t-1)/N+O(B). This gives k~(3 gamma t/m)^(1/(m+2)); b_delta=O(k^(m-1)) proves the coefficient.

**Sharp threshold within the fully omitted, reflected full-column template.** If the same reflected column grid has all endpoints omitted and positive integer h, each line has strict midpoint concavity for every interior x. Holding other folded coordinates fixed and writing d_j=h(...,j-1,...)-h(...,j,...), the repeated central height at x_i=0,1 implies d_1>=1; at successive interior positions strict integer midpoint concavity implies d_{j+1}>=d_j+1. Hence d_j>=j. Follow a coordinate path from q to the far corner and sum these inequalities: h(q)>=1+sum_i(tri(k-1)-tri(q_i)). Summing gives t>=B+T(k), and equality is attained by the construction with a=1,delta=0. This threshold is sharp in this template, not an unrestricted coefficient optimum.

## 3. Sharp exponent for every lattice-convex parity-class construction

**Theorem 3.** Let P be convex in R^D, D>=2, with finite U=P intersect Z^D; let E consist of points of U not equal to the midpoint of two distinct points of U. Then

    |E| = O_D(|U|^((D-1)/(D+1))).

In particular if each of the 2^D full coordinate parity classes of U has t points, and a linear map to Z is injective on U, then the associated restricted palette has exactly |U|-|E| sums. The maximum possible deficit in this entire lattice-convex parity-class scheme is Theta_D(t^((D-1)/(D+1))), for all large t, using Agent12's existing construction as the lower bound. This includes omitted points which are not exposed vertices. It is an obstruction for this particular broad method, not for arbitrary integer labelings or arbitrary integrally midpoint-closed sets.

**Proof.** A useful residue lemma: for any such E, each of its coordinate residue classes modulo D is in convex position. The bead/capacity argument below independently reconstructs Powers–Reznick, *A note on mediated simplices* (arXiv:1909.11008, Theorem 3.5); that geometric ingredient is prior. The sharper Theorem 3.1 permits modulus max(2,D−1). See [midconvex and hole-robust companion](midconvex-and-hole-robustness-agent10.md) for precise application, extension to function-midconvex sets, and necessary hull-hole count to beat the exponent. Suppose e in a residue class lies in the convex hull of other points of that class. By Carathéodory and minimality choose affinely independent e_1,...,e_l, 2<=l<=D+1, with e=sum lambda_j e_j, all lambda_j>0, sum lambda_j=1. Put M=D and c_j=floor(2M lambda_j). Since sum c_j>2M-l>=M-1, sum c_j>=M. Choose nonnegative integers k_j<=c_j with sum k_j=M. Then

    w=sum_j (k_j/M)e_j,
    2e-w=sum_j (2lambda_j-k_j/M)e_j

both belong to P. The former is integral since the e_j are congruent mod M, the latter since e,w are integral. If w=e, affine independence forces k_j=M lambda_j, all positive integers. Transfer one unit from one k_j to another: the recipient cap is 2k_j>=k_j+1, so this is still feasible, and by affine independence gives w!=e. In either case a distinct midpoint pair in U contradicts e in E. This proves the residue lemma.

For each residue class R, the polytope conv(E intersect R) is a lattice polytope in P, and its vertices are exactly E intersect R. The number of its nonvertex lattice points k' is <=|U|. The published lattice-polytope vertex estimate in the proof of Theorem 4 of Averkov et al., *Tight bounds on discrete quantitative Helly numbers*, arXiv:1602.07839, DOI https://doi.org/10.1016/j.aam.2017.04.003, gives at most (3D)^(5D) (k')^((D-1)/(D+1)) vertices for k'>=1, including lower-dimensional polytopes. If k'=0 the elementary parity argument gives <=2^D vertices (two congruent vertices would have a nonvertex lattice midpoint). Empty classes contribute zero. Sum over D^D classes to obtain, explicitly,

    |E| <= D^D max(2^D,(3D)^(5D)|U|^((D-1)/(D+1))).

In a lattice-convex parity construction, the midpoints of pairs of each parity class are integral, lie in U, and together exhaust U minus E, since any integral midpoint implies equal coordinate parities. The linear map preserves sums and is injective on U; thus the palette cardinality is exact. Agent12's reflected parabolic lattice-convex bodies (convex-lattice-deficit-agent12.md) omit Omega_D(t^alpha) points with exactly balanced classes for every integer t>=2. Together these establish the exponent in this method. The quoted lattice-polytope estimate is prior published work, not claimed as new.

## Reproduction and remaining work

Run python3 ../sims/sharp_lattice_deficit_agent10.py from this directory. The standard-library diagnostic enumerates small exact labelings and edge sums; larger tests use midpoint-closure checks and seeded sampled pairs. Recorded run: PASS 1821 partitions; 33874108 edge checks; 861990 horizontal midpoint checks. The analytic proofs, not the tests, certify the infinite families. No Lean certificate or independent review is claimed.

The unrestricted gap between the polynomial constructive lower bound on the deficit and the quantitative Roth upper bound remains substantial. Theorem 3 shows that improving the polynomial exponent by higher-dimensional convex bodies with a full balanced parity partition is impossible at fixed D; new nonconvex or non-parity methods, or an unrestricted structural reduction, are needed. The exact three-clique threshold and general finite frontier also remain open. Scoped prior-work searches located the standard additive-combinatorial and lattice-polytope ingredients, not these cluster-graph deductions; exhaustive novelty/priority assessment remains pending.
