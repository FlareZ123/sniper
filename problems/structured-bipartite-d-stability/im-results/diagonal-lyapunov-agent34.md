# Diagonal Lyapunov stability is strictly stronger, and an exact two-dimensional test

Agent 34, 30 November 2026. Candidate theorem; independent review and external priority pending. The matrix family is defined in [the dossier](../README.md). Diagonal stability here means there exists positive diagonal H with HB+B^T H positive definite. It implies D-stability: for each positive D, use the Lyapunov multiplier H D^{-1}. The converse fails even in the present family and already at order three.

## 1. Minimal separation, for every positive rho

Fix 0<r=rho<1 and c=1-r. For p=1,a=2, all-ones incidence and absorbed gamma, set w=1 and v=(1-e,r), where e>0 is small. This is

    B=[[1,-1,-1],[-(1-e),1,r],[-r,r,1]].

The rank-one gain of the singleton is 1, and that of the other group is

    K(v)=max(1-e,r,(1-e+r)/(1+r))=(1-e+r)/(1+r)<1

for 0<e<1-r^2. In particular B is a strict P-matrix and D-stable by the [singleton theorem](rank-one-dichotomy-agent34.md). Nevertheless for sufficiently small e there is no positive diagonal Lyapunov multiplier.

Normalize H=diag(1,h_1,h_2). If S=(HB+B^T H)/2 is positive definite, its pair (0,1) requires

    1+(1-e)h_1<2 sqrt(h_1),

so (sqrt(h_1)-1)^2<e h_1 and h_1<(1-sqrt(e))^{-2}. Its pair (0,2) requires 1+r h_2<2 sqrt(h_2), so h_2<4/r^2. With x=(1,1,0) and y=(0,0,1),

    x^T S x=e h_1,
    y^T S y=h_2,
    x^T S y=(r h_1-1)/2.

Positive definiteness on span{x,y} requires

    (1-r h_1)^2/4 < e h_1 h_2.                       (1)

Take for instance e=c^2*r^2/192. Then sqrt(e)<c/8<=1/8; on 0<=z<=1/8 the elementary inequality (1-z)^{-2}<=1+3z holds, since (1+3z)(1-z)^2-1=z(1-5z+3z^2)>=0. Consequently h_1<1+c/2<3/2 and 1-r h_1>c/2. The left side of (1) is >c^2/16, whereas the right side is <6 e/r^2=c^2/32. Contradiction.

An explicit rational example at r=1/2 uses e=1/1000 (larger than the preceding universally sufficient bound). From sqrt(e)<1/30 we get h_1<(30/29)^2<6/5, and h_2<16. Then (1) would require a number >1/25 to be less than (1/1000)*(6/5)*16=12/625<1/25. Thus

    B=[[1,-1,-1],[-999/1000,1,1/2],[-1/2,1/2,1]]

is a strict P-matrix, D-stable, but not diagonally stable. It cannot have positive-definite unweighted symmetric part either.

Order two is impossible for this separation in the source family: the only p=a=1 matrix is diagonally similar to a symmetric matrix, so positive stability, D-stability, strict P and diagonal Lyapunov stability are equivalent. Thus order three is minimal.

The separation holds for all sizes p,a with p+a>=3 and all r>0, even for complete bipartite incidence. If a>=2, set one plant weight to 1, all remaining plant weights to r, one animal weight to 1-e, and all remaining animal weights to r (swap the groups if necessary). The full plant set is maximizing with K(w)=1; the full animal set is maximizing with K(v)=1-e/(c+r*a)<1, provided e is as small as above. Both groups have all weights >=r K, hence the matrix is strict P and D-stable by the full-group-maximizing sufficiency theorem in the rank-one dichotomy. Its three-vertex principal submatrix above is not diagonally stable. Since a positive diagonal Lyapunov certificate restricts to every principal submatrix, no such certificate exists for the larger matrix.

## 2. Exact diagonal-stability criterion involving only a two-by-two PSD variable

For rank-one incidence Y=J_{p,a} in arbitrary sizes, the following characterization reduces diagonal stability to a two-dimensional convex minimization, regardless of p+a. This gives a sufficient D-stability test stronger than the unweighted symmetric-part criterion, but not a necessary D-stability criterion by Section 1.

Let w_i,v_j>0 be the absorbed weights, W=sum_i w_i, V=sum_j v_j. Write the matrix as B=cI+U L^T where L's rows are (1,0) in the plant group and (0,1) in the animal group, and the respective rows of U are

    u_i=(r,-w_i),    z_j=(-v_j,r).

Define row vectors

    n_1=(2c+r*p,-W),     n_2=(-V,2c+r*a).

For a real symmetric 2-by-2 matrix Q>=0 of trace 1 put

    phi_1(Q)= n_1 Q n_1^T - (sum_i sqrt(u_i Q u_i^T))^2,
    phi_2(Q)= n_2 Q n_2^T - (sum_j sqrt(z_j Q z_j^T))^2.

**Theorem.** B is diagonally stable iff

    min_{Q>=0, tr Q=1} max(phi_1(Q),phi_2(Q)) > 0.      (2)

The PSD trace-one set is the closed disk in coordinates Q=[[x,y],[y,1-x]] with (x-1/2)^2+y^2<=1/4. Both phi_i are continuous convex functions: a square of a sum of square roots of nonnegative linear forms is a sum of linear forms and twice their pairwise geometric means, hence concave. Consequently the minimum in (2) is a two-real-variable convex optimization with explicit objective (each function evaluation uses a linear number of square roots in group size). It is exact for diagonal stability; strict positivity is essential.

**Proof.** For H>0 diagonal let A=H^{1/2}U and C=H^{-1/2}L. Congruence converts the symmetric part into

    cI+(A C^T+C A^T)/2.

Put R=C^T C=diag(sum_i 1/h_i,sum_j 1/h_j) and M=C^T A=L^T U=[[r*p,-W],[-V,r*a]]. Decompose into the orthonormal columns of C R^{-1/2} and their orthogonal complement. The complement block is cI. The Schur complement, followed by congruence by R^{-1/2} and multiplication by 4c, shows that positive definiteness is equivalent to

    (M+2cI)^T R^{-1}(M+2cI)-A^T A >0.               (3)

For clarity the Schur complement before that congruence is

    cI+(R^{-1/2} M R^{1/2}+R^{1/2} M^T R^{-1/2})/2
       -R^{1/2}(A^T A-M^T R^{-1} M)R^{1/2}/(4c),

so (3) follows by expansion.

Write t_1=1/(sum_i 1/h_i), t_2=1/(sum_j 1/h_j). By homogeneous scaling of H take t_1+t_2=1. Set alpha_i=t_1^2/h_i, beta_j=t_2^2/h_j. These are positive, with group sums t_1,t_2; conversely any positive alpha,beta of total sum 1 defines H in this way. Thus (3) asks whether the following matrix is positive definite for some such alpha,beta:

    N(alpha,beta)=t_1 n_1^T n_1 + t_2 n_2^T n_2
                -sum_i (t_1^2/alpha_i) u_i^T u_i
                -sum_j (t_2^2/beta_j) z_j^T z_j.

This is concave in the Loewner order because the scalar quadratic-over-linear function t^2/s is convex for s>0. Its downward image C0={X symmetric: X<=N(alpha,beta) for some positive alpha,beta} is convex. If C0 is disjoint from the open positive-definite cone, finite-dimensional convex separation gives a nonzero symmetric Q with tr(Q X)<=tr(Q P) for all X in C0, P>0. Downward closure forces Q>=0 (otherwise take X minus an arbitrary multiple of a PSD rank-one matrix). Letting P tend to zero and normalizing tr Q=1 yields sup_{alpha,beta} tr(Q N)<=0. Conversely such a Q rules out positive definite N. Hence diagonal stability holds iff for every trace-one PSD Q, sup tr(Q N)>0.

For fixed t_1,t_2 and Q, minimizing the plant contribution gives

    inf_{alpha_i>0, sum alpha_i=t_1}
      sum_i t_1^2 (u_i Q u_i^T)/alpha_i
       = t_1*(sum_i sqrt(u_i Q u_i^T))^2.

This is Cauchy-Schwarz, with equality at alpha_i proportional to the square roots; zero square roots can be approached by positive alpha. The analogous formula holds for the animal group. Taking the supremum over t_1,t_2>0 with sum 1 gives max(phi_1,phi_2). Thus the separation criterion is positivity of this maximum for every Q. Compactness of the trace-one PSD set and continuity convert pointwise strict positivity into (2). QED.

The same Schur complement and separation argument applies to arbitrary rank-two updates cI+U L^T with this two-group indicator L, even when U has general real entries. It also generalizes to k groups, with an exact test over k-by-k PSD trace-one Q and a maximum of k explicit convex functions, by using the k-column group indicator and its positive diagonal R. This dimension reduction may be useful for other block-constant-column models.

## Scope and comparison

The classical positive diagonal Lyapunov test is standard; a rank-one-update diagonal-stability theorem appears in J. W. Simpson-Porco and N. Monshizadeh, *Diagonal Stability of Systems with Rank-1 Interconnections and Application to Automatic Generation Control in Power Systems*, IEEE Trans. Control of Network Systems 9 (2022), 1518-1530 (https://www.control.utoronto.ca/~jwsimpson/papers/2020m/). Here rank-one incidence produces a rank-two update, and the group-indicator structure gives the exact low-dimensional dual criterion. The separation theorem explicitly shows that even this exact diagonal-stability criterion cannot decide all D-stable matrices. The new exact order-four D-stability rule is given separately in [rank-four-individual-agent34.md](rank-four-individual-agent34.md). Priority of the dual reduction and separation within the specific family remains to be established independently.
