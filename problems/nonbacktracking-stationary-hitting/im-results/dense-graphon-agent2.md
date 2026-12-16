# Dense graphon limit of the nonbacktracking Kemeny gap

Agent 2, 2026-12-11. Author-level mathematical theorem, #4444 dense irregular/spectral lane. Independent review and scoped external novelty assessment pending. This is a companion to Q3, not an additional original solution.

## 1. Statement

For a symmetric graphon W:[0,1]^2->[0,1], write w(x)=integral W(x,y)dy, m=integral w, and assume ess inf w >= delta>0. Connected means that there is no measurable A of measure strictly between 0 and 1 with W=0 almost everywhere on A x A^c. On real L2 define the compact self-adjoint normalized adjacency operator S with kernel W(x,y)/sqrt(w(x)w(y)), the unit stationary vector e=sqrt(w/m), J=e tensor e, and T=S-J. Define

    K=T^2(I-T)^(-1),   F(x,y)=K(x,y)/sqrt(w(x)w(y)),
    b(x)=integral W(x,y)F(x,y)dy / w(x),
    E(W)=integral W(x,y)(F(x,y)-b(x))^2 dxdy.                (1)

Here K(x,y) denotes the Hilbert-Schmidt kernel, not just its matrix elements in an arbitrary basis. The inverse exists for connected W, including bipartite W.

**Theorem A (deterministic graphon limit).** Let G_n be simple graphs on n vertices, with min degree >=delta n. If their equal-atom graphons W_n converge in cut distance to a connected W, then G_n is connected for all sufficiently large n, and

    n^2 Delta(G_n) -> E(W).                                (2)

Delta is the stationary first-hit versus projected arc-trace NBRW Kemeny gap in this dossier. More quantitatively, for any connected simple G with min degree >=delta n and upper nonstationary normalized adjacency eigenvalue <=1-gamma, where 0<gamma<=1,

    |n^2 Delta(G)-E(W_G)| <= C_(delta,gamma)/n              (3)

for sufficiently large n. No lower bound on the nonstationary eigenvalues away from -1 is required.

**Theorem B (zero coefficient and support).** For connected W as above, E(W)=0 iff there is a real constant c such that F(x,y)=c for almost every pair with W(x,y)>0. Consequently:

* If W>0 almost everywhere, E(W)=0 iff W(x,y)=w(x)w(y)/m almost everywhere (rank one).
* If [0,1]=A union B is a measurable bipartition with no within-part edges and W>0 almost everywhere on A x B, E(W)=0 iff W(x,y)=2w(x)w(y)/m on A x B and its transpose (rank-one cross kernel).
* For arbitrary supports the rank-one conclusion is false, e.g. the equal-five-part deterministic blowup of C5 has E=0 by edge transitivity.

**Theorem C (sharp spectral orders).** If W>=epsilon>0 almost everywhere, and 1-gamma is an upper bound on the spectrum of T, then

    (epsilon/4) sum_i t_i^4 <= E(W)
      <= delta^(-2) gamma^(-2) sum_i t_i^4,                 (4)

where t_i are the nonzero eigenvalues of T, counted with multiplicity. For a bipartite graphon with W>=epsilon on the cross support, let sigma_i be the nontrivial singular values of the normalized cross operator, excluding its one stationary singular value 1. Then

    2 epsilon sum_i sigma_i^6 <= E(W)
      <= 2 delta^(-2) gamma^(-2) sum_i sigma_i^6.           (5)

Both orders are sharp in perturbations of rank-one graphons. Thus full-support defects are fourth-power spectral, while bipartite cross defects are sixth-power spectral. The estimates do not apply with epsilon=0 as positive lower estimates; the exact zero classifications require positivity almost everywhere, not a uniform epsilon.

## 2. Finite electrical expansion

Use the exact base-current identity from [port-response-review-agent2.md](port-response-review-agent2.md) and [arc-resolvent-shortest-cycles-agent2.md](arc-resolvent-shortest-cycles-agent2.md). For completeness, on each edge vu put c_vu=(1-1/d_v-1/d_u)^(-1), let L_c be the corresponding weighted Laplacian, and for target v let f^v solve L_c f^v=e_v-pi, pi_i=d_i/N, N=sum d_i. Let x_vu be c_vu(f^v_v-f^v_u) centered separately over u adjacent to each v. Write Cstar for this centering and restriction to ordered present edges, an orthogonal contraction from matrix Frobenius norm to edge Euclidean norm. The exact local port response is

    Delta=sum_v x_v^T (I+H_v/d_v)^(-1) x_v,
    0<=H_v<=diag(c_vu), H_v 1=0,

where H_v=C_v-C_v(S_v+C_v)^(-1)C_v, C_v is the diagonal incident conductance matrix and S_v is the Dirichlet-to-Neumann Laplacian on v's neighbors after grounding v and eliminating non-neighbors. Indeed adding common resistance a to the v ports gives centered current (I+a H_v)^(-1)x_v; integrating its squared norm from 0 to 1/d_v and multiplying by d_v gives the displayed formula (the constant current contribution cancels). In particular

    (D-2)/(D-1) ||x||^2 <= Delta <= ||x||^2,   D=min d_i.   (6)

We use (6), not any mixing or reversibility assumption on the nonbacktracking arc chain.

Let h_i=sum_j c_ij (c=0 on nonedges), H=diag(h), N_c=sum h_i, pi_c=h/N_c, S_c=H^(-1/2) C H^(-1/2), J_c= sqrt(h) sqrt(h)^T/N_c and T_c=S_c-J_c. For ordinary adjacency A use S=Dmat^(-1/2) A Dmat^(-1/2), J=sqrt(d) sqrt(d)^T/N, T=S-J; Dmat=diag(d). In this section K_c=T_c^2(I-T_c)^(-1), K=T^2(I-T)^(-1) are finite matrices. All constants in O() depend only on delta,gamma, and all estimates are uniform.

Because d_i>=delta n,

    c_vu=1+1/d_v+1/d_u+O(n^(-2)),   h_i=d_i+O(1),
    (S_c-S)_ij=O(n^(-2)),          (J_c-J)_ij=O(n^(-2)).

In particular ||T_c-T||_F=O(n^(-1)); ||T||_F,||T_c||_F=O(1), since every entry is O(1/n). The spectral assumption gives ||(I-T)^(-1)||op<=1/gamma, and Weyl's variational bound gives ||(I-T_c)^(-1)||op<=2/gamma for large n. Using the resolvent identity and T_c^2-T^2=(T_c-T)T_c+T(T_c-T), we get

    ||K_c-K||_F=O(n^(-1)),  ||K||_F+||K_c||_F=O(1).        (7)

Also (K_c)_vv=O(1/n) uniformly: K_c=T_c(I-T_c)^(-1)T_c and each row of T_c has squared norm O(1/n).

For demand e_v-pi_c, the potential up to an additive constant is the v-column of

    H^(-1/2) [(I-T_c)^(-1)-J_c] H^(-1/2).

This follows by multiplication by L_c=H^(1/2)(I-S_c)H^(1/2); the normalized source is H^(-1/2)e_v minus its projection on sqrt(h). The exact normalized inverse expansion is

    (I-T_c)^(-1)-J_c = I+S_c-2J_c+K_c.

After taking potential differences the -2J_c term cancels, since its unnormalized kernel is the constant 1/N_c. Since S_c has zero diagonal, the current into v from u is

    c_vu/h_v - c_vu^2/(h_v h_u)
      + c_vu[(K_c)_vv/h_v-(K_c)_uv/sqrt(h_v h_u)].         (8)

The true demand e_v-pi adds a common potential z solving L_c z=pi_c-pi. The difference t=pi_c-pi has entries O(n^(-2)), sum zero, and ||H^(-1/2)t||_2=O(n^(-2)). Thus choose z=H^(-1/2)[(I-T_c)^(-1)-J_c]H^(-1/2)t, with ||z||_2=O(n^(-5/2)). The total squared ordered-edge norm of c_vu(z_v-z_u) is <=C n||z||_2^2=O(n^(-4)), by (a-b)^2<=2a^2+2b^2 and maximum degree <=n.

The first two terms of (8) satisfy

    c_vu-c_vu^2/h_u=1+1/d_v+O(n^(-2)).

This is the crucial first-order cancellation of reciprocal neighbor degree; the remaining first-order terms are constant over v's star. After division by h_v and centering, their norm is O(n^(-2)) (at most n^2 entries of magnitude O(n^(-3))). The diagonal K_c term of (8) can have its conductance replaced by 1, since (K_c)_vv/h_v=O(n^(-2)) and c_vu-1=O(n^(-1)); its constant part is killed by centering, and its error has norm O(n^(-2)). For the off-diagonal K_c term, (7), the O(n^(-1)) relative change of sqrt(h_v h_u) to sqrt(d_v d_u), and c_vu-1=O(n^(-1)) give another O(n^(-2)) Frobenius error. Consequently

    ||x + Cstar(K_uv/sqrt(d_u d_v))|| <= C/n^2.            (9)

The centered approximation has norm O(1/n) by (7). Squaring (9) and using (6) gives an absolute O(n^(-3)) error for Delta. Under the equal-atom identification of G with W_G, normalized operator matrices in the orthonormal atom-indicator basis are exactly S,J,T,K; the kernel of K on an atom pair is n K_uv, and w_G=d/n. Hence the kernel F on that pair equals n^2 K_uv/sqrt(d_u d_v). Its weighted star variance (1) is precisely n^2||Cstar(K_uv/sqrt(d_u d_v))||^2. This proves (3).

## 3. Passage to a connected cut limit

After measure-preserving alignments, we may suppose W_n->W in cut norm. The proof uses only aligned kernels, so a sequence of alignments approximating the cut distance suffices. For a bounded graphon difference U, ||int U(x,y)dy||_1<=2||U||_cut, by positive/negative row sets. Thus w_n->w in L1 and, because bounded, in every finite Lp; w>=delta almost everywhere.

For completeness cut convergence implies operator norm convergence of integral operators here. If ||f||_2,||g||_2<=1, truncate at magnitude M. The bounded-truncation pairing is <=4M^2||U||_cut by layer-cake on positive and negative parts; the two tails are bounded by 2/M since ||U||_infty<=1 and each truncated-away L1 mass is <=1/M. Choose M tending to infinity slowly. The normalization factors w_n^(-1/2) converge in L2, uniformly bounded. The difference from replacing either factor in the normalized kernel costs O(||w_n^(-1/2)-w^(-1/2)||_2) in Hilbert-Schmidt norm. Therefore S_n->S in operator norm, and J_n->J in Hilbert-Schmidt norm. The normalized S is a self-adjoint contraction, since

    <f,(I +/- S)f> =
      (1/2) integral W(x,y)(f(x)/sqrt(w(x)) +/- f(y)/sqrt(w(y)))^2 dxdy.

In the minus identity equality forces the ratio f/sqrt(w) to agree on the positive support. A nonconstant ratio would yield a measurable nontrivial zero cut by a rational threshold; connectedness excludes it. Thus the eigenvalue 1 is simple. S is compact because its bounded kernel is square integrable; all other eigenvalues are bounded away from 1. Hence I-T has positive inverse with bounded norm, and T_n->T in operator norm gives a uniform upper spectral gap for large n. If a finite G_n were disconnected, its T_n would retain an eigenvalue 1, impossible. Bipartite eigenvalue -1 poses no difficulty.

The T_n have uniformly bounded Hilbert-Schmidt norms. Products give

    ||T_n^2-T^2||HS <= ||T_n-T||op (||T_n||HS+||T||HS).

Together with the resolvent identity this proves K_n->K in Hilbert-Schmidt norm, which is exactly L2 convergence of their kernels. Since w_n->w in measure with uniformly bounded reciprocal square roots, multiplication by the normalizing factors yields F_n->F in L2: separate the F_n-F error and use dominated convergence in measure against the fixed integrable F^2.

To pass the occupied-edge variance, expand

    E(W_n)= integral W_n F_n^2
       - integral [integral W_n(x,y)F_n(x,y)dy]^2 / w_n(x) dx.   (10)

The first term converges: ||F_n^2-F^2||1->0; for fixed F^2 in L1, approximate by bounded rectangle-simple kernels and use cut convergence and the boundedness of W_n-W. For the second, the row integrals of (W_n-W)F converge to zero in L2. Indeed approximate F in L2 by finite rectangle-simple kernels G. Cauchy-Schwarz shows the approximation costs at most ||F-G||2 in the row-integral L2 norm. For a rectangle 1_A(x)1_B(y), the row integral is uniformly bounded and its L1 norm is at most 2||W_n-W||cut (positive/negative sets within A); thus it converges in L2. The F_n-F part is also bounded by its L2 norm. The row numerators therefore converge in L2, their squares in L1, and w_n^(-1)->w^(-1) in measure with uniform bounds, proving (10) converges. Combine with (3) and the eventual uniform spectral gap. This proves (2).

## 4. Zero coefficient and quantitative spectral equivalence

K annihilates sqrt(w), so for almost every x,

    integral F(x,y) w(y) dy=0.                            (11)

The row mean b in (1) is in L2 by Cauchy-Schwarz and w>=delta. If E=0, F=b(x) on W>0; symmetry gives b(x)=b(y) there. Connectedness by the same rational-threshold argument forces b=c almost everywhere. Conversely a constant on the support gives zero E. If W>0 almost everywhere, (11) forces c=0. The functional calculus K=f(T), f(t)=t^2/(1-t), has f(t)=0 exactly for t=0, so K=0 iff T=0, giving S=J and the asserted rank-one kernel. Conversely this kernel has T=0.

For W>=epsilon, subtract the star mean from (11) and expand:

    integral w(y)(F(x,y)-b(x))^2 dy
       = integral w(y)F(x,y)^2 dy + m b(x)^2.

Since w<=1, it follows that

    E(W)>=epsilon integral w(x)w(y)F(x,y)^2 dxdy
         =epsilon ||K||HS^2.

The upper bound follows from optimal centering and W<=1<=delta^(-2)w(x)w(y): E(W)<=delta^(-2)||K||HS^2. By compact self-adjoint spectral calculus t_i in [-1,1-gamma], so

    (1/4) sum_i t_i^4 <= ||K||HS^2 <= gamma^(-2) sum_i t_i^4.

This proves (4).

For a bipartite W, integral_A w=integral_B w=m/2. Let e_A=sqrt(2w/m)1_A and e_B=sqrt(2w/m)1_B. The cross operator B0:L2(B)->L2(A) with normalized kernel satisfies B0 e_B=e_A and B0^* e_A=e_B. Thus it decomposes into e_A tensor e_B plus B1 on the orthogonal complements. The normalized adjacency on span(e_A,e_B) swaps the two, and on the complementary pair is S1=[[0,B1],[B1^*,0]]. Connectedness implies the +1 eigenspace is simple; sign conjugation exchanges +1 and -1, so the latter is also simple. Compactness gives ||B1||op<1 (indeed <=1-gamma).

Let Z be projection onto (e_A-e_B)/sqrt(2). Then T=-Z+S1, K=Z/2+K1 with K1=S1^2(I-S1)^(-1). The constant-mode cross kernel of Z/2 divided by sqrt(w(x)w(y)) is -1/(2m). The remaining cross block of K1 is the sum of odd powers starting at 3:

    K1_AB=B1 (B1^* B1) (I-B1^* B1)^(-1).                (12)

Thus its singular values are sigma_i^3/(1-sigma_i^2). If E=0 and W>0 almost everywhere across, F is constant there. After removing the stationary constant, K1_AB must be a scalar multiple of e_A tensor e_B, but its range and corange are orthogonal to these vectors, so it is zero. By (12) B1=0. This gives the cross rank-one formula, and conversely that formula has only the stationary cross component, so F is constant on the support.

If W>=epsilon on the cross support, apply the same weighted zero-mean square identity separately to the cross kernel F1 of K1, integrating over the opposite part (its weighted mean there is zero because K1 annihilates e_A,e_B). Centering kills the stationary constant. This gives epsilon times the squared Hilbert-Schmidt norm of the two cross blocks as lower bound, and delta^(-2) times that norm as upper. By (12) this squared norm is 2 sum sigma_i^6/(1-sigma_i^2)^2, and 1>=1-sigma_i^2>=gamma. This proves (5).

## 5. Examples, sharpness and reproduction

For balanced two-block full support with within probability a>0, cross probability b>0, d=(a+b)/2, t=(a-b)/(a+b), the only nontrivial eigenvalue is t. The kernel F equals t^2/[d(1-t)] times the product of the two sign functions. Its row mean is t times the corresponding coefficient. Thus exactly

    E(W)=t^4(1+t)/(d(1-t)).

For a bipartition with two equal subtypes on each side and cross probability p(1+t s_x s_y), s=+/-1 and |t|<1, with p(1+|t|)<=1, d=p/2. The nontrivial cross singular value is |t|; the normalized latent cross kernel in (12), after dividing by d, is 2t^3/[d(1-t^2)] times s_x s_y. Row weighted variance therefore gives

    E(W)=4t^6/[d(1-t^2)].

These families prove the two spectral exponents are genuinely distinct; both have uniform positivity on their respective supports for t near zero. The equal-five-part C5 blowup has zero coefficient because the automorphism group acts transitively on ordered edges of its five-type kernel; it is connected with positive minimum graphon degree but not rank one.

[Exact rational checker](../sims/nb_graphon2.py) computes finite-atom resolvents without radicals, using the reversible Markov matrix P_ij=mu_j W_ij/w_i. For K_P=(P-1 pi^T)^2(I-P+1 pi^T)^(-1), the kernel F_ij=(K_P)_ij/(mu_j w_j), by diagonal similarity. Checks: 38 rational block family instances (rank-one, full/bipartite perturbations, C5); 173 connected graph-atlas graphs of min degree >=3, 4,808 ordered ports. The independently inverted rational Laplacian gives the full exact current decomposition (8) including the pi_c-pi correction and verifies the exact equality of (1) on an equal-atom graphon with the squared centered finite-resolvent statistic. All pass. The checker verifies identities, not the asymptotic estimates by enumeration.

[Lean scalar checks](../sims/NBGraphon2.lean), Lean 4.36.0-rc2: eight declarations, all only propext, Classical.choice, Quot.sound. These check the second-order conductance numerator, cleared resolvent parity identities, weighted zero-mean and two-value variance identities and exact example factorizations. The Hilbert-space, network and convergence arguments are the analytic proof above; they are not claimed to be formalized in Lean.

Remaining directions: when E(W)=0, determine the first nonzero stochastic/finite-size correction for heterogeneous rank-one dense graphs; extend to random graphons with sparse density scaling and to nonconnected cut limits under quantitative intercomponent coupling. The general-support condition (1) is exact but is not a classification of all zero-coefficient graphons. The existing original Q3 priority HOLD is unchanged.
