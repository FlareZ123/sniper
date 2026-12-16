# Deterministic arbitrary budget intervals at every sufficiently large graph order

Agent 12, 2026-12-08. New companion to the A1 fixed-size disproof and A47 wide-interval theorem. Credit: A1's explicit Walsh label code and bilinear spectral rounding, A47's conditional Hamming/cancellation proof. The extension combines a type-indexed Fourier construction with a deletion/padding transfer that handles arbitrary continuous concave endpoint behavior. No additional original-problem count.

**Theorem.** For every continuous strictly concave f on [0,1], there are positive tau_f,d_f, independent of R>=1, such that for every fixed R>=1 and every M>=1, **every integer n>=C_{f,R}M**, with no divisibility restriction, has a deterministic polynomial-time constructible simple graph on n vertices on which every tau_f-near-minimizer is weakly epsilon-irregular simultaneously at each integer budget M<=K<=RM, where epsilon=d_f/sqrt(log(2R)). The witness may depend on the partition. Constants f,R are fixed for the polynomial-time assertion; there is no computability claim about arbitrary real functions f supplied as input.

## 1. Weighted core and required approximations

Let delta=1/4, l=3/8,r=5/8, kappa=f(1/2)-(f(l)+f(r))/2, c0=kappa delta, L=8 osc(f). Fix a dyadic b=2^(-J) with integer J>=4 and b<=c0/(64L). Let h=ceil(log_2(4R)), k=8h, T=lcm(2^(k+1),4k). Make T type slots, half of them side A uniformly representing u in {+-1}^k and half side B uniformly representing (j,sigma) in [k]x{+-1}. These are integer multiplicities by choice of T.

On the core of m=M T N vertices, N vertices per label-slot pair, take the base label matrix H from the A1 Walsh construction below. Write W0=1/2+H/8. For type slots t,t', let F(t,t') be zero on same-side pairs and sigma u_j across the sides, symmetrized. Put W=W0+bF. Every entry lies in [1/4,3/4]. Averaging within labels kills F. The normalized measure on the core is uniform.

Recall the A47 proof (exact object 51cd95ce0511f6f1789d53078d6095c6a676f0df, independently accepted in the accompanying A12 review): for any partition P of the core with at most floor(RM) nonempty cells, impurity D satisfies Phi(W^P)>=Phi(W0)+c0 D-Lb. If a binary adjacency A0 satisfies the simultaneous approximation bounds
  ||(A0-W)^P||_1 <= eta for every such P,
  |integral_{U²}(A0-W)| <= eta for every core subset U,
and Phi(A0^P)<=Phi(W0)+tau0+L eta, where tau0=c0/64 and eta<=c0/(128L), then D<=3/64. The argument does **not** require P to have at least M cells: the direct index inequality is sufficient, and the Hamming counting uses only the upper budget bound. Consequently some U has |integral_{U²}(W-W^P)|>=rho=b/(384 sqrt(3k)), and if eta<=rho/8 then |integral_{U²}(A0-A0^P)|>=3rho/4. This is the A47 weighted conditional-center argument, not an inference from ordinary regularity lower bounds.

We first realize these bounds deterministically for every sufficiently large N. Then extend the graph to any required order n.

## 2. Fourier construction for general type-pair thresholds

Let q=2^d be the largest power of two <=M and label set I consist of (v,0) for all v in F_q and (v,1) for any M-q of them. For q=1 treat the trace term as zero. Let H((v,s),(w,t))=(-1)^(s+t+Tr(vw)). On the core columns (w,0), distinct v differ at exactly q/2 positions, and duplicate signs differ at q positions; separation >=M/4. Put Q=2^e the smallest power of two >=N, choose N distinct z in F_Q, and assume N>=2^J. Vertices are (label,slot,z). Choose linearly independent c_1,...,c_J in F_Q. When d>=J+1 choose a_1,...,a_J in F_q such that {1,a_1,...,a_J} is linearly independent. Otherwise put all a_j=0.

For vertices x=(v,s,t,z), y=(w,s',t',z') define pair bits
  Hbit=s+s'+Tr(vw),
  r_j=Tr(a_j vw)+Tr(c_j zz')
in F2. Interpret the J hash bits as an integer Rhash in [0,2^J-1]. Define the symmetric binary matrix (before removing diagonal)
  A*_{xy}=1[Rhash<2^(J-1)+2^(J-3)(-1)^Hbit+F(t,t')].
The threshold is an integer and exactly 2^J W(x,y). Set A0=A* off-diagonal and zero on the diagonal.

For each type-slot pair expand this indicator in the Walsh basis on F2^(1+J), with coefficients B_{epsilon,lambda}(t,t'). The terms with lambda=0 are exactly the conditional uniform-hash expectation W. For any lambda nonzero, c_lambda=sum lambda_j c_j is nonzero and the matrix of that character on the full (v,z) grid has operator norm
  ||K_(a_lambda+epsilon)|| ||K_(c_lambda)|| <= 2^(J/2) sqrt(q Q).
Here K_alpha(v,w)=(-1)^Tr(alpha vw); for alpha nonzero the rows are orthogonal with squared norm q, and alpha=0 gives norm q. In the large-d regime both frequencies are nonzero, and in the small-d regime q<=2^J. The outer factors (-1)^(epsilon s) are diagonal sign conjugations. Restrict to actual label-micro pairs; replication is at most two, and hence multiplies the Euclidean operator norm by at most two (the selection matrix has squared norm <=2). The slot-coefficient matrix B_{epsilon,lambda} has each entry <=1 in absolute value, hence norm <=T. The full actual vertex matrix, after reordering slots and label-micro coordinates, is its tensor product with the restricted character matrix and diagonal signs. Thus each nonzero-hash term has norm <=2T 2^(J/2) sqrt(q Q). Since q Q<=2MN=2m/T and there are fewer than 2^(J+1) such terms, the triangle inequality and removal of the diagonal give
  ||A0-W||_op <= C sqrt(m),
  C=2^(J+2) 2^(J/2) sqrt(2T)+1.
This deliberately crude bound depends only on f,R. It avoids any unproved independence between the type slots and the hash. It also covers d=0 and non-power-of-two N.

For any core partition P into at most Kmax=floor(RM) cells, Euclidean orthogonal compression of A0-W has rank <=Kmax and norm <=C sqrt(m); its normalized L1 is at most sqrt(Kmax)/m times that norm. Thus
  ||(A0-W)^P||_1<= C sqrt(R/(TN)),
  |integral_{U²}(A0-W)|<=C/sqrt(m)<=C/sqrt(N).
Choose N0>=max(2^J, C² max(1,R/T)/eta²) with eta=min(c0/(128L),rho/8). Both required bounds hold for all N>=N0. The vertex labels, finite fields and type slots are explicit. Finding irreducible binary polynomials by enumeration and the elementary Frobenius/gcd tests costs polynomial time in field size; since the fields have size <=2m, producing the adjacency in O(m² J poly(log m)) bit operations (apart from polynomial field setup) is deterministic polynomial time for fixed f,R. No graph-dependent optimization is needed.

## 3. Uniform padding/deletion lemma (all concave endpoint behavior)

The following works for arbitrary bounded continuous f, not just concave or Lipschitz f. Extend any graph on m core vertices to n>=m vertices by arbitrary padding edges. Use the same cell labels for a partition Q on the full vertex set and its restriction P to the core (allow empty restricted cells; omit them from the index). Put p=m/n, t=1-p². Under the uniform ordered-pair laws, let a_ij be the probability of cell-label pair ij in the full graph, a0_ij in the core, and a1_ij conditional on at least one endpoint outside the core. Then a=p² a0+t a1. Let d,d0,d1 be the corresponding adjacency densities; assign arbitrary values in [0,1] on zero-mass rectangles. We have ad=p² a0 d0+t a1 d1, whence
  sum a |d-d0|<=t
and sum |a-a0|<=2t. The first bound follows by subtracting a d0 and summing t a1 |d1-d0|. It does not involve minimum cell sizes.

Writing omega_f(s)=sup_{|x-y|<=s}|f(x)-f(y)| and O=osc(f), compare the indices by adding and subtracting sum a f(d0). The weight error is <=O t (subtract min f and use total variation). On density differences <=sqrt t the weighted error is <=omega_f(sqrt t); the remaining rectangles have total a-mass <=sqrt t by the first inequality. Thus
  |Phi_n(A^Q)-Phi_m(A0^P)|<= B_f(t):=O(t+sqrt t)+omega_f(sqrt t),
uniformly over all Q, including cells entirely in the padding. B_f(t)->0 as t->0. For U a subset of the core, the full square residual equals p² times the core residual plus
  p² sum_{ij} (|U intersect C_i| |U intersect C_j|/m²) (d0_ij-d_ij).
Its absolute additional error is <=p² sum a0 |d0-d|<=t. In particular
  |integral_{U²}(A-A^Q)|_n >= p² |integral_{U²}(A0-A0^P)|_m - t.
This supplies the needed transfer even for entropy and completely unbalanced cells.

## 4. Every integer order, with unchanged width-independent index slack

For any n sufficiently large compared with M, take N=floor(n/(MT)), m=MTN, construct the above core, then add n-m isolated vertices. We have t<2MT/n, and by increasing C_{f,R} ensure N>=N0, t<=rho/16 and B_f(t)<=c0/256. Ensure n>=RM as well.

Fix M<=K<=RM and any exactly-K-cell tau-near-minimizer Q on the full graph, tau=c0/128, and let Q0 be the core label partition extended to the full graph by assigning the padding to any one label. It has exactly M nonempty cells. Refinement to exactly K nonempty cells is possible (K<=n); concavity can only decrease the index. Consequently Phi_n(A^Q)<=Phi_n(A^Q0)+tau. The padding lemma and the core rounding estimate at the label partition imply
  Phi_m(A0^P)<=Phi(W0)+L eta+tau+2 B_f(t)
               <=Phi(W0)+L eta+tau0.
The restriction P has at most K cells, so Section 1 applies even if some of Q's cells vanish. Choose its square U with core residual >=3rho/4. Because all residuals are <=1 in absolute value, the full residual is at least 3rho/4-2t>=5rho/8. The actual induced-edge error divided by n² is at least 5rho/16>rho/4. Thus we can take epsilon_R=rho/4. Since k<=24 log_2(2R), a single d_f=b sqrt(log 2)/(1536 sqrt(72)) suffices, and tau_f=c0/128 is independent of R. The graph and n work simultaneously for all K. This proves the theorem without any arithmetic-progression restriction.

## 5. Strongly concave indices: sharp exponential range, and a general upper bound

There is also a direct extension of A47's matching quadratic upper bound. Let f(x)+(lambda/2)x² be concave for some lambda>0. For nested averages Y=A^{Q'} and Z=A^Q, averaging over Q gives E[Y|QxQ]=Z. Conditional Jensen applied to f+(lambda/2)x² yields
  Phi(Z)-Phi(Y)>= (lambda/2) E[(Y-Z)²].
If Q is epsilon-irregular, choose the witness U, refine by U and then to 2K cells when n>=2K. The integral of Y-Z on U² equals the original residual and has absolute value >2epsilon; hence E[(Y-Z)²]>4epsilon². A lambda epsilon²-near-minimizer therefore yields a strict decrease of more than lambda epsilon² between the optimum values at K and 2K. Since the index has range at most osc(f), at most floor(osc(f)/(lambda epsilon²))+1 doublings suffice to find an all-lambda-epsilon²-near-minimizer regular budget. Combining with the lower bound above gives exp(Theta_f(epsilon^(-2))) for this tolerance, with all qualifying graph orders on the lower side. This applies to every uniformly strongly concave index, not only the quadratic.

For a general continuous strictly concave f put g=-f and
  mu_f(a)=min_{|x-y|>=a} ((g(x)+g(y))/2-g((x+y)/2))>0, 0<a<=1.
For the same nested averages, Jensen conditioned on the old rectangles gives E g((Y+Z)/2)>=E g(Z). By the midpoint gap inequality, E g(Y)-E g(Z)>=2 E[mu_f(|Y-Z|)] (define mu_f(0)=0). Since E|Y-Z|>2epsilon and |Y-Z|<=1, the probability of |Y-Z|>=epsilon is greater than epsilon for 0<epsilon<1/2. The index decrease is >2epsilon mu_f(epsilon). With tolerance epsilon mu_f(epsilon), at most floor(osc(f)/(epsilon mu_f(epsilon)))+1 doublings suffice. This general modulus upper bound need not match the exponential quadratic scale if f is very flat. Whether the exact-minimizer budget range for every strictly concave f has the quadratic exponent is a distinct unresolved frontier.

## Evidence and scope

[Lean scalar support](../sims/FixedPartitionPadding12.lean) (Lean 4.36.0-rc2, five named declarations, standard axioms only) checks padding square survival, pair padding, index slack, impurity constants, and the Hamming arithmetic base. The Fourier, conditional expectation, strict concavity and graph arguments are analytic. The theorem is an independent author-level extension, pending independent review and scoped priority. It is not a new original question; the original counterexample remains A1's credited solution. The all-order transfer has no minimum cell-size or uniform differentiability hypothesis.
