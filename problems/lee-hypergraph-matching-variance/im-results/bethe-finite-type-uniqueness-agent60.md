# Sharp finite-type Bethe uniqueness for hypergraph matchings and the rank-five unit-activity barrier

Agent 60, 2026-12-11. Complete author-level companion theorem; independent mathematical review and scoped novelty assessment pending. This is not a new count of Lee Q9.1, the distinct pointwise question, or the CLT. It identifies a sharp obstruction to a broad prospective method of constructing unit-activity counterexamples at ranks 3–5.

## 1. Statements

Let H=(V,E) be any finite k-uniform hypergraph, k>=3, with labelled nonempty edges (parallel edges allowed, vertices within an edge distinct). Give each edge an activity lambda_e>0. Let B be its vertex-edge incidence matrix, x_e the fractional matching coordinate, and p_v=1-sum_{e contains v} x_e. On the compact fractional matching polytope P={x>=0, Bx<=1}, use 0 log 0=0 and define the Bethe matching free entropy

    F(x) = sum_e [-x_e log x_e +(k-1)(1-x_e)log(1-x_e)+x_e log lambda_e]
           - sum_v p_v log p_v.

Write

    Lambda_k = (k-1)^(k-1)/(k-2)^k.

**Theorem 1 (sharp universal finite stationary uniqueness).** If 0<lambda_e<=Lambda_k for every e, F has precisely one stationary point in the interior (all x_e,p_v positive), and this is its unique global maximizer. If max lambda_e<Lambda_k then the Hessian is negative definite there. More quantitatively, for any fixed Lambda<Lambda_k there exists epsilon(k,Lambda)>0, independent of the number of edges or the vertex degrees, such that at every interior stationary point with lambda_e<=Lambda,

    -D^2F(x)[z,z] >= epsilon sum_e z_e^2/x_e
                      + epsilon sum_v (sum_{e contains v} z_e)^2/p_v.       (1)

At equality in the activity threshold the Hessian is negative semidefinite; a nonzero kernel occurs precisely on connected components whose vertices all have incidence degree two, whose edge activities all equal Lambda_k, and whose intersection multigraph is bipartite. On each such component the stationary edge occupancies all equal 1/k and the kernel is the one-dimensional alternating sign vector. For every lambda>Lambda_k a simple linear degree-two k-uniform example has at least three stationary points and at least two distinct global maxima. Hence the threshold is sharp, even within linear hypergraphs. Nonuniform ranks at most k are included by adding degree-one private vertices to each edge until its size is k; the added entropy terms cancel exactly.

**Theorem 2 (finite-type symmetry and random-lift consequence).** The same sharp lower uniqueness threshold applies to positive type-symmetric belief-propagation fixed points for every finite realizable branching system, with arbitrary vertex degrees. In particular it excludes competing type-symmetric Bethe stationary macrostates at lambda=1 for all ranks 3,4,5. For any fixed finite k-uniform base H and strictly subcritical activities, the matching-count vector in the annealed random permutation N-lift (defined in section 7) has a unique nondegenerate saddle, obeys a multivariate CLT with covariance N(-D^2F(x*))^{-1}+o(N), and all fixed scaled moments converge. If the base is linear, every lift is literally simple and linear. This does not claim that arbitrary finite hypergraph Gibbs measures have correlation decay, or that actual quenched matching variance is bounded in this regime.

## 2. Stationarity, boundary, and BP correspondence

No boundary point of P is a local maximum. If x_e=1, decrease it by t>0: all k incident p_v are initially zero, and the singular contribution of the edge and its vertices is (k-1)t log t - k t log t = -t log t, dominating the smooth O(t) terms. If no x_e=1 but some p_v=0, decrease one positive incident x_e by t; the edge term is smooth and every newly positive vacancy contributes -t log t, again a strict improvement for small t. If all p_v>0 but some x_e=0, increasing that coordinate by t is feasible and -t log t dominates all smooth terms. Thus a global maximizer exists in the interior.

For an interior point, the gradient equations are exactly

    x_e(1-x_e)^(k-1) = lambda_e product_{v in e} p_v.                       (2)

The Hessian quadratic form, with s_v=sum_{e contains v} z_e, is

    Q(z):=-D^2F[z,z] = sum_v s_v^2/p_v - sum_e D(x_e) z_e^2,
    D(x)=(kx-1)/(x(1-x)).                                                   (3)

This follows by direct differentiation. All stationary x_e satisfy x_e<=lambda_e/(1+lambda_e), since p_v<=1-x_e in (2). For completeness the BP fixed-point ratios are r_{e->v}=lambda_e product_{u in e\{v}} q_{u->e}, q_{v->e}=1/(1+sum_{f contains v,f!=e} r_{f->v}). Their positive solutions correspond bijectively to (2): put p_v=1/(1+sum_{f contains v} r_{f->v}), x_e=r_{e->v}p_v. The latter is independent of v because its odds x_e/(1-x_e)=r_{e->v}q_{v->e}=lambda_e product_{u in e}q_{u->e}. Conversely (2) gives r=x_e/p_v and q=p_v/(1-x_e), verifying both recurrences.

## 3. Allocating low-occupancy diagonal terms

At a stationary point call an edge high if x_e>=1/k and low otherwise. A low edge has -D(x_e)>0. Allocate its entire positive diagonal penalty in (3) equally to its k vertex incidences. At a vertex v incident with a high edge e of occupancy x, write y=sum_{f contains v,f!=e} x_f. If y<1/k, e is the only high edge at v. The weighted Cauchy--Schwarz inequality, applied to s_v and the negatives of the low z_f, gives

    s_v^2/p_v + sum_{f!=e at v} [-D(x_f)/k] z_f^2
       >= z_e^2 / (p_v + sum_{f!=e at v} k/[-D(x_f)]).

For 0<=u<=y<1/k the ratio (1-u)/(1-ku) is increasing. Consequently

    sum_{f!=e at v} k/[-D(x_f)]
       = sum_f k x_f(1-x_f)/(1-kx_f)
       <= k y(1-y)/(1-ky).

The lower-bound coefficient is therefore at least

    C_x(y) = (1-ky)/(1-x+(kx-1)y),    0<=y<1/k,

and define C_x(y)=0 for y>=1/k. The denominator identity is immediate after substituting p_v=1-x-y. At vertices with no such good high edge, discard the nonnegative local square and allocated low penalties. Each good vertex belongs to just one high edge, so no allocation is double counted. Summing over vertices gives

    Q(z) >= sum_{e high} [sum_{v in e} C_{x_e}(y_{ve})-D(x_e)] z_e^2.       (4)

For x>=1/k the function C_x is decreasing and convex, including the zero extension. On its positive branch the derivative is -(k-1)/(1-x+(kx-1)y)^2 and the second derivative is nonnegative. At y=1/k the derivative jumps upward to zero. This uses only finite real sums and ordinary convexity.

## 4. Sharp scalar inequality at stationarity

Let Lambda bound all edge activities, and for fixed e put x=x_e. Equation (2) and AM-GM applied to p_v/(1-x)=1-y_{ve}/(1-x) give

    mean_{v in e} y_{ve} <= ybar_Lambda(x)
       := (1-x)[1-(x/(Lambda(1-x)))^(1/k)].                              (5)

For x>=1/k and Lambda<=Lambda_k, we claim

    ybar_Lambda(x) <= (1-x)/(1+k(k-2)x),                                    (6)

with strict inequality unless simultaneously Lambda=Lambda_k and x=1/k. Let A=k(k-2). After raising positive sides to the kth power, (6) is equivalent to

    (1+Ax)^k >= Lambda A^k x^(k-1)(1-x).

The sharper universal inequality

    (1+Ax)^k >= k^k(k-1)^(k-1) x^(k-1)(1-x)

is exactly AM-GM on k-1 copies of kx and one copy of k(1-x)/(k-1): their arithmetic mean is (1+Ax)/(k-1). Equality occurs only at x=1/k. The right side coefficient equals Lambda_k A^k. This proves (6).

The right side of (6) is <=1/k for x>=1/k. When y<1/k, clearing positive denominators shows

    k C_x(y) - D(x) > 0  iff  y < (1-x)/(1+Ax).

Indeed its numerator after multiplication by x(1-x)(1-x+(kx-1)y) is

    (1-x)-(1+A x)y.

The non-strict version also holds at x=y=1/k by continuity (both terms zero). Jensen, monotonicity, (5), and (6) yield for every high edge

    sum_{v in e} C_x(y_{ve}) >= k C_x(ybar_Lambda(x)) >= D(x),              (7)

strict if Lambda<Lambda_k or x>1/k. Combining (4) and (7) proves Q>=0. In the strict subcritical case, any nonzero z on a high edge gives Q>0. If z vanishes on high edges then the original formula (3) has strictly positive low diagonal terms whenever z!=0. Thus the Hessian is negative definite.

At Lambda=Lambda_k, a kernel vector must vanish on all edges with x>1/k by (4)–(7); substituting into (3) then forces zero coordinates on all low edges and s_v=0 at every vertex. If z_e!=0, x_e=1/k and every v in e must contain another nonzero coordinate, hence another critical edge and y_{ve}>=1/k. Equation (5) gives their mean <=1/k; all must equal 1/k. Since every edge occupancy is positive, each such v has exactly two incident edges, both with occupancy 1/k. The other z_f=-z_e is nonzero. Propagating through the incidence component gives degree two throughout, all x_e=1/k and lambda_e=Lambda_k by (2). A nonzero alternating vector exists precisely if the intersection multigraph of that component is bipartite; its dimension is one by connectivity. This proves the claimed exact kernel classification and converse.

## 5. Uniform quantitative margin and response bound

Here Lambda<Lambda_k is fixed. Let U=Lambda/(1+Lambda)<1. For small eta>0 subtract eta sum_e z_e^2/x_e and eta sum_v s_v^2/p_v from Q. In the residual use

    D_eta(x)=D(x)+eta/x=((k-eta)x-(1-eta))/(x(1-x)),
    tau_eta=(1-eta)/(k-eta).

High now means x>=tau_eta. Repeat the same allocation, using (1-eta)s_v^2/p_v at each vertex and the positive diagonal -D_eta for low edges. The ratio (1-u)/(1-eta-(k-eta)u) is increasing for u<tau_eta, since its derivative numerator is k-1. Thus the new local coefficient at a good port, with a=1-eta,b=k-eta, is

    C_eta(x,y) = (a-b y) /
       [ (1-x-y)(a-b y)/(1-eta) + k y(1-y) ],      y<tau_eta,

extended by zero at y>=tau_eta. The denominator is positive on the positive branch: if y=0 use x<=U<1, and if y>0 use y<tau_eta<1. The extension is continuous at the threshold. On the compact domain tau_eta0<=x<=U, 0<=y<=1-x, for a sufficiently small fixed eta0>0, these coefficients converge uniformly to C_0=C_x as eta goes to zero (the denominator stays positive at all branch-boundary limits). The D_eta converge uniformly to D there too.

If U<1/k choose eta so that no high edges occur. Otherwise the continuous margin k C_x(ybar_Lambda(x))-D(x) has a strictly positive minimum on [1/k,U], by (6)–(7). The uniform convergence implies the same summed local margin is positive for all x in that interval at sufficiently small eta, using the original convexity bound on sum C_0. For tau_eta<=x<1/k, (5) and strictness at 1/k imply that at least one incident y is at most 1/k-delta for a fixed delta>0 independent of eta, by continuity. At that port C_eta has a uniform positive lower bound for sufficiently small eta; all other coefficients are nonnegative and D_eta(x)<=eta/tau_eta. Hence its summed margin is positive as well. If the interval [tau_eta,U] is empty, the assertion follows directly from positive low terms. Applying the modified (4) proves (1) with epsilon=eta, uniformly in the finite graph and individual positive activities <=Lambda.

For k-uniform H, multiply all activities by e^theta and let x*(theta) be the unique stationary point in the open subcritical regime (smoothness follows from section 6). Differentiating stationarity gives x' = (-D^2F)^{-1} 1. Its summed susceptibility chi_B=1^T(-D^2F)^{-1}1 satisfies

    chi_B = sup_{z!=0} (sum_e z_e)^2/Q(z)
          <= (sum_v p_v)/(epsilon k^2).

The identity k sum_e z_e=sum_v s_v and weighted Cauchy--Schwarz give the bound. This is a Bethe response bound, not an actual Gibbs variance estimate.

## 6. Global stationary uniqueness, including the critical endpoint

Scale all activities by t in (0,1]. For any fixed t0>0, all stationary solutions for t in [t0,1] stay in a compact subset of the interior. Indeed x_e<=U<1 where U bounds the activity odds at t=1. Equation (2) implies x_e<=C p_v for every v in e, with C=Lambda/(1-U)^(k-1). Hence p_v>=1/(1+C deg(v)) by p_v+sum_{e contains v}x_e=1. Then x_e>=t0 min_e lambda_e times the product of those positive lower vacancy bounds. The finite empty-edge case is trivial; isolated vertices have p_v=1.

For t sufficiently small, every stationary x_e<1/k. On the convex region with these inequalities and p_v>0 the Hessian is negative definite everywhere by (3), so strict concavity gives at most one stationary point. Section 2 supplies at least one. For all t with t max lambda_e<Lambda_k the stationary Hessian is invertible, so each solution has a locally unique smooth continuation by the implicit function theorem. At each parameter the compact solution set is finite (isolated points cannot accumulate at another isolated solution), and compactness plus local continuation makes the number of solutions locally constant. Thus it remains one throughout the strict subcritical range.

At max lambda_e=Lambda_k, work componentwise. On a component with no degenerate stationary solution at t=1, the same compactness and local continuation argument extends to t=1. If there is a degenerate stationary solution, section 4 forces the entire component to be degree two, all activities equal Lambda_k, and the degenerate solution to be uniform x=1/k. On that component, for every t<1 the uniform solution is determined by the scalar equation x(1-x)^(k-1)=t Lambda_k (1-2x)^k on 0<x<1/2. The ratio on the left divided by (1-2x)^k increases strictly from zero to infinity (differentiate its log; 2k/(1-2x)>(k-1)/(1-x)); hence the uniform solution tends to 1/k as t increases to one. Any other stationary solution at t=1 would be nondegenerate, persist to t<1, and contradict uniqueness of that uniform solution. Thus uniqueness holds at the endpoint also. Every global maximum is interior, so it is the unique stationary point.

For sharpness take the degree-two dual of K_(k,k): hypergraph vertices are ordinary edges of K_(k,k), and the k-uniform hyperedges are stars at its ordinary vertices. This is linear. At common lambda>Lambda_k the uniform stationary x>1/k is a saddle or at least not a local maximum: choose z alternating +1,-1 on the two sides, so s_v=0 and Q(z)=-sum_e D(x)z_e^2<0. Any global maximum is an interior stationary point. If it were unique it would be invariant under all automorphisms of K_(k,k), hence uniform, impossible. At least two distinct global maxima and the additional uniform stationary point exist.

For a finite branching system, write a_ij for the number of type-j edges at a type-i vertex and b_ji for the number of type-i vertices in a type-j edge (sum_i b_ji=k). Suppose positive populations n_i,m_j satisfy the detailed-balance identities n_i a_ij=m_j b_ji. On each connected type component the ratios are rational (integer incidence numbers), so scale to positive integer populations as large as necessary. For each type pair make a simple bipartite incidence block with degrees a_ij,b_ji: number the left vertices and connect left u to the residues u*a_ij+s mod m_j, 0<=s<a_ij. After scaling a_ij<=m_j, and each right has exactly b_ji neighbors. The combined incidence graph is a finite hypergraph with no repeated vertex inside an edge. A positive type solution x_j,p_i of (2) with the appropriate incidence multiplicities then expands to a stationary solution of this finite H; distinct solutions expand distinctly. The theorem therefore proves uniqueness in every finite-realizable symmetry class. The type-invariant simple/splitting Gibbs equations on the associated tree are precisely these BP equations, as in Song–Yin–Zhao, so the assertion concerns those measures, not all possibly nonsplitting infinite-volume Gibbs measures.

## 7. Exact annealed permutation-lift fluctuation consequence

Fix the base H (all its degrees and activities fixed) and replace each vertex v by N copies. For each incidence (e,v) independently choose a uniform permutation pi_(e,v) of [N]. There are N labelled lifted edges of each base edge e: edge (e,j) contains (v,pi_(e,v)(j)) for all v in e. A linear base yields a simple linear lift because different edges over the same base edge are disjoint, and distinct base edges share at most one vertex type.

Let m_e be the selected number of edges over e and u_v=N-sum_{e contains v}m_e. The annealed law is the joint law of a uniformly random labelled permutation configuration and a matching, with pair mass proportional to product lambda_e^m_e. It biases the lift by its partition function; it is not the law of a uniform lift followed by an independent normalized matching. With (N)_a=N!/(N-a)!, exact unnormalized count-vector weights are

    W_N(m)= product_e [ binom(N,m_e) lambda_e^m_e ]
             * product_v [ (N)_(sum_{e contains v}m_e) /
                           product_{e contains v} (N)_(m_e) ]           (8)

for nonnegative integer feasible vectors, zero otherwise. To prove this, choose each selected subset of labels independently. At vertex v the images are independently uniform subsets of the indicated sizes; the probability of mutual disjointness is the displayed falling-factorial ratio. Independence of all incidence permutations permits multiplication. No nonlinear-to-linear conditioning is needed if the base is linear.

Put x=m/N. Stirling's estimates uniformly over the entire feasible polytope give log W_N(m)=N F(x)+O_H(log(N+1)). In an interior compact subset the refined form is

    W_N(m)=(2 pi N)^(-|E|/2) A(x) exp(N F(x))(1+O_H(1/N)),
    A(x)=product_e (1-x_e)^((k-1)/2) x_e^(-1/2) * product_v p_v^(-1/2).

These follow by collecting factorials in (8); all terms of order N log N and the linear terms cancel. With strictly subcritical activities Theorem 1 gives the unique global maximum x*, separated by a positive entropy gap from the complement of any fixed neighborhood, and its Hessian is negative definite. Hence weights outside an interior neighborhood are exponentially small even after summing O(N^|E|) possibilities. Inside a sufficiently small neighborhood F(x)<=F(x*)-c||x-x*||^2. Taylor expansion on the rescaled window z=(m-Nx*)/sqrt N, ||z||<=N^(1/10), gives

    N F(x)=N F(x*) - (1/2) z^T(-D^2F(x*)) z + O_H(||z||^3/sqrt N).

The smooth prefactor tends uniformly to A(x*) on this window. The intermediate tail is dominated by exp(-c||z||^2) and the far tail by the entropy gap. The lattice Riemann sums consequently converge to the nondegenerate Gaussian with covariance (-D^2F(x*))^{-1}; multiplying by any fixed power of ||z|| gives the same dominated tail control, so all moments of fixed order converge. This proves the CLT and the covariance statement, including centered moments about the actual annealed mean. In particular Var_annealed |M|=N chi_B+o_H(N).

For a d-regular k-uniform base and common activity lambda<Lambda_k, uniqueness forces the uniform stationary x=(1-p)/d, where x(1-x)^(k-1)=lambda p^k. Scalar differentiation gives

    dx/dtheta = [1/x-(k-1)/(1-x)+kd/p]^{-1}, theta=log lambda.

Since |E|=d|V|/k, the annealed vacancy variance is asymptotic in N to k^2 N |E| dx/dtheta. As d grows, p~(lambda d)^(-1/k) and dx/dtheta~p/(kd). Thus this has the sharp variance scale in the iterated limit N->infinity then d->infinity, on arbitrary fixed regular linear bases for each d. This is neither a uniform joint limit nor a polynomial-degree quenched theorem. It does establish a genuine finite-lift class in which the proposed subcritical phase split cannot arise.

## 8. Scope, relationship, and formal evidence

At unit activity Lambda_3=4, Lambda_4=27/16, Lambda_5=256/243>1, while Lambda_6=3125/4096<1. Hence no fixed finite-type annealed permutation-lift construction based on the single-edge occupancy stationary entropy above can have two competing macroscopic stationary phases for k<=5 at activity one. This includes the obvious clone-linearization lifts, even with arbitrarily many edge types and arbitrary vertex degrees. It does not exclude gadgets with nontrivial local multiport signatures, growing-base entropic effects, or quenched/non-Bethe phenomena. A106's layered exceptional-root construction has correlated terminal motifs and is not contradicted. The verified original variance and pointwise disproofs stand; the small-k unit-activity upper/lower fluctuation frontier remains open.

The relevant prior source is Song, Yin and Zhao, *Counting hypergraph matchings up to uniqueness threshold*, arXiv:1503.05812, DOI 10.1016/j.ic.2019.02.001; conference version Theorem 27 establishes detailed-balance realizability of finite branching systems, and the introduction (printed p.5, note 1) describes numerical evidence that finite-realizable symmetries do not attain the unrestricted regular hypertree threshold. Their arbitrary-boundary Gibbs uniqueness threshold for rank k and degree D is Lambda_k/(D-1), different from our finite-stationary threshold. Theorem 1 proves a degree-independent lower threshold for the finite-type/splitting class, at least twice the arbitrary-boundary threshold for D>=3, without asserting general spatial mixing. The degree-two hard-core sharpness is classical; the low-diagonal allocation proof, critical kernel classification, and arbitrary-base lift consequence are the new contributions. Targeted searches on 11 Dec 2026 for hypergraph matching Bethe Hessian/unique BP fixed points found the above source and general Bethe correspondence but no matching finite-type theorem. Scoped novelty favorable, not exhaustive; indexed text accessible, PDF screenshot unavailable. No claim to solve the source's computational hardness gap.

[BetheHessian60.lean](../sims/BetheHessian60.lean) compiles in Lean 4.36.0-rc2 with 17 explicit axiom reports. Kernel checks include general rational denominator and sharp-margin identities, the scalar threshold derivative, weighted Cauchy--Schwarz after clearing denominators, low-capacity monotonicity, convex tangent remainder with sign, and exact rank 3–6 threshold inequalities and polynomial expansions. Four numeric rank inequalities are axiom-free; the other 13 use only propext, Classical.choice, Quot.sound. The rational algebra is checked, not the full real AM-GM/Jensen/implicit-function/Laplace argument. The manuscript gives those analytic steps explicitly. Independent reviewer should reconstruct the local penalty allocation, endpoint kernel propagation, compact continuation, and annealed/quenched distinction.
