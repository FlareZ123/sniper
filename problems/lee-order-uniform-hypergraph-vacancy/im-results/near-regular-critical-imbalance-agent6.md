# Sharp near-regular degree threshold and critical multipartite matching pressure

Agent 6, 10 December 2026. **Author-level companion theorem; independent review pending.** This does not claim another originally open problem solved. Lee's published near-regular pointwise conjecture was already disproved in his November preprint; the new assertion here is the sharp *linear, averaged* degree-error threshold and the critical-imbalance pressure/mean.

## 1. Statements

Fix k>=3. Let H be a finite simple linear k-uniform hypergraph on N vertices, maximum degree D tending to infinity, and all degrees in [(1-delta)D,D]. Write Z_H(lambda)=sum_M lambda^|M|, U=N-k|M|, p=(lambda D)^(-1/k). Activities range over any fixed compact positive interval.

**Theorem 1 (sharp robustness of the regular mean).** If delta=o(D^(-1/k)), then uniformly in H and N,

    log Z_H(lambda) = N/k [log(lambda D)-(k-1)] + Np + o(Np),
    E_lambda U = (1+o(1))Np.                               (1)

There is no polynomial relation between N and D in this theorem. The error condition improves the sufficient delta log D=o(D^(-1/k)) obtained by simply charging all singleton losses at full log D cost. The proof extends the equal-hazard process of A81 and the singleton-time square-loss entropy of A7.

**Theorem 2 (critical imbalance).** Suppose H is k-partite and linear, with parts V_i of size n_i=q+t_i, q=min_i n_i, t_i>=0. Every edge meets each part once. Assume constant degree within each part, so D_i=L/n_i where L=|E(H)|; D=L/q tends to infinity. Put p0=D^(-1/k). Assume t_i=O(q p0). For real x in [0,q] define

    Phi_lambda(x) = x [log(lambda L/x)-(k-1)]
                  + sum_i (n_i-x) log(n_i/(n_i-x)),

using continuous zero terms. Let x_lambda in (0,q) be the unique root

    lambda L product_i (n_i-x_lambda)/n_i = x_lambda.       (2)

Then uniformly in the stated class and activities,

    log Z_H(lambda) = Phi_lambda(x_lambda) + o(q p0).        (3)

If t_i/(q p0)->c_i (one c_i=0), the unique positive solution a=a(lambda) of

    lambda product_i (a+c_i)=1

satisfies

    E_lambda |M| = q-q p0(a+o(1)),
    E_lambda U = q p0(ka+sum_i c_i+o(1)).                  (4)

The convergence is uniform on compact positive activities. This formula does not assume a random design or pointwise vacancy independence.

**Corollary 3 (sharp exponent in the linear averaged variant of Lee's conjecture).** Fix k>=3, 0<epsilon<1, and 0<eta<1. Over all linear n-vertex k-graphs with degrees in [(1-n^(-eta))d,(1+n^(-eta))d], d>n^epsilon, the uniform asymptotic E U~n d^(-1/k) at activity one holds if and only if eta>1/k.

At eta=1/k there are explicit examples with E U/(n d^(-1/k)) tending to a constant strictly greater than 1. At eta<1/k the ratio can diverge. The negative examples are simple and linear, of order proportional to d. This is a threshold for the **averaged**, degree-perturbed linear problem; it does not prove a pointwise theorem for eta>1/k and says nothing negative about exactly regular linear graphs.

## 2. Equal hazards with small degree error

Use time s in [0,T], T=-log p, alpha_s=exp(-s), a_s=D alpha_s^(k-1). Initially all vertices alive. On the induced alive graph, write d_v for the current degree of each alive vertex. Select each available edge at rate r_e=1/max(a_s,max_(v in e)d_v), deleting its vertices into a matching. Delete any alive v as a singleton at rate b_v=1-sum_(e contains v)r_e. These are nonnegative, every alive vertex has exact hazard one, and the total jump rate is at most N. The chain is a well-defined finite-state time-inhomogeneous process; singleton deletions are bookkeeping, not matching edges.

For a fixed j-set S, while S is alive its union deletion rate is between j-binomial(j,2)/a_s and j by Bonferroni: a pair shares at most one available edge. The forward differential inequalities, initial probability one, and integral_0^s 1/a_t dt<=1/[(k-1)a_s] give

    P(S alive at s)=alpha_s^j(1+O_j(1/a_s)),              (5)

with lower bound alpha_s^j, and exact alpha_s for a singleton. Uniformly on this time range a_s>=c D^(1/k) tends to infinity.

For an original vertex v of degree D_v let a_v=D_v alpha_s^(k-1). Conditional on v alive, its expected current degree is between a_v and a_v(1+O(1/a_s)). The diagonal part of the second moment is O(a_s). Distinct incident edges meet exactly at v, so (5) on their union gives conditional second moment <=a_v^2+O(a_s). Thus E[(d_v-a_v)^2 | v alive]<=O(a_s). Since |a_v-a_s|<=delta a_s,

    E[(d_v-a_s)^2 | v alive] <= K(a_s+delta^2 a_s^2).    (6)

For the needed finite-incidence square bound, put x_v=|d_v-a_s|/a_s and w_v=(d_v-a_s)_+/(a_s d_v) if d_v>0, zero otherwise. For any available edge e, 1/a_s-r_e<=sum_(u in e)w_u. Therefore b_v<=x_v+sum_(e contains v)sum_(u in e)w_u. When d_v>2a_s, b_v^2<=1<=x_v^2. Otherwise Cauchy over the k d_v incident slots gives

    b_v^2 <= 2 x_v^2+4k a_s sum_(e contains v)sum_(u in e)w_u^2.

Summing and reversing the incidence sums uses sum_v sum_(e contains v)sum_(u in e)w_u^2=k sum_u d_u w_u^2 and a_s d_u w_u^2<=x_u^2. Hence sum_alive b_v^2<=(2+4k^2)sum_alive x_v^2 in either case. By (6) and exact marginal survival,

    Y(s):=E sum_alive b_v^2 <= K N alpha_s(1/a_s+delta^2)=:Ybar(s).  (7)

This is the A7 square bound with an explicit degree-deficit term; no all-vertex concentration is needed.

## 3. Entropy cancellation removes the log D loss

Let B(s)=sum_alive b_v, X(s)=E B(s), R(s)=sum_available r_e. Put Q=Np, b=int_0^T X(s) ds, m=E|M| after stopping. Since kR+B=#alive, E#alive=N alpha_s, so k m=N-Q-b. Write Lambda=R+B, J=int_0^T (T-s)X(s) ds. Direct integration yields

    E int Lambda = (N-Q)/k+(k-1)b/k,
    k E sum_(e in M) s_e=N-(T+1)Q-bT+J.                   (8)

Define W(s)=sqrt(Ybar(s) exp(T-s)) and I=int_0^T W(s)ds. By Cauchy on the joint state-vertex measure X^2<=N alpha_s Ybar=Q W^2. Thus b<=sqrt(Q) I.

Label the jump history by the final matching M, singleton set F, and individual times of its selected edges and singletons. Sorting these labelled times reconstructs the path, except zero-probability ties; coordinate permutations have unit Jacobian. Against counting measure on (M,F) and Lebesgue measure on labelled times the density is exp(-int Lambda) times the product of actual jump rates. All expected negative log rates are well-defined since the rates are bounded by one for large D, and -r log r extends continuously to r=0.

For the entropy upper bound use a normalized reference law: draw M with its actual marginal; choose F by independent Bernoulli theta=b/(Q+b) on each uncovered vertex of M; edge times independently with density exp(-s)/(1-p); singleton times independently with density g(s)=W(s)/I. If b=0 choose F empty. Actual positive-density histories have positive reference density. Cross-entropy nonnegativity gives

    H_path <= H(M)+E_F+E sum_e s_e +m log(1-p)
                    +int X(s)(-log g(s))ds,
    E_F=(Q+b)h(b/(Q+b)),

where h is binary entropy. The actual density and r_e<=1/a_s give

    H_path >= E int Lambda +m log D -(k-1)E sum_e s_e
                      +int E sum_alive (-b_v log b_v)ds.

Set L_sing=int E sum_alive b_v log(g/b_v)ds. Using the Gibbs variational inequality log Z>=H(M)+m log lambda, (8) and log(lambda D)=kT gives

    log Z >= N/k[log(lambda D)-(k-1)]
              +(k-1)Q/k+(k-1)b/k-J-E_F-m log(1-p)+L_sing.  (9)

At each s with X>0, Jensen on the state-vertex measure with mass weights b_v/X gives E sum b_v log b_v<=X log(Y/X). Since Y<=Ybar, g=W/I and W^2=Ybar exp(T-s),

    E sum b_v log(g/b_v) >= (T-s)X+X log(X/(I W)).

Use zero at X=0. Integrate and apply relative entropy of the normalized time densities X/b and W/I to obtain

    L_sing-J >= b log(b/I^2) >= -I^2/e.                   (10)

The endpoint b=0 follows by continuity. Now -m log(1-p)>=mp, and the residual b coefficient in (9) is (k-1-p)b/k>=0. Hence

    log Z >= N/k[log(lambda D)-(k-1)] + Q
                         -Np^2/k-E_F-I^2/e.               (11)

The square bound (7) gives

    W(s)^2 = K N/(D p) alpha_s^(3-k) + K N delta^2/p alpha_s^2.

For k=3 the first square-root integral is O(sqrt(N/(Dp)) T); for k>3 it is O(sqrt(N/(Dp)) p^(-(k-3)/2)); the second is O(sqrt(N/p)delta) since int alpha_s ds<=1. Thus

    I^2/Q = O_k(p (1+log^2 D)+delta^2/p^2) = o(1)

uniformly on compact activities. Therefore b=o(Q), E_F=o(Q) by h's continuity, and (11) gives the desired lower pressure.

For the matching upper bound, A81's Section 5 tile-order proof [exact reviewed manuscript](equal-hazard-pressure-agent81.md) uses only an upper bound on the degrees, not equality, in its fixed-size entropy estimate. For linear graphs it gives

    log Z/N <= max_(0<=y<=1) [(1-y)/k (log(lambda D/(1-y))-(k-1))-y log y]
                 +O_k(D^(-1/(k-1))+(log(N+1)+log(D+1))/N).

The inequality N>=1+(k-1)D follows from the vertex of maximum degree and linearity. Therefore both errors are o(D^(-1/k)) uniformly in N. The strict concave maximizer satisfies lambda D y^k=1-y, giving max=(log(lambda D)-(k-1))/k+p+O(p^2). This proves the pressure in (1). Convex secants of the normalized pressure after subtracting its affine leading part yield the uniform mean, since the limiting convex function in t=log lambda is exp(-t/k). This finishes Theorem 1. Only the finite-incidence and entropy steps in A7 have been reused; they are reconstructed above so no independent-review status of A7 is presumed.

## 4. Critical partite upper bound

Fix a nonempty class of matchings of integer size m. Put u_i=n_i-m, B=m+sum_i u_i. A matching plus its uncovered singleton vertices is a partition into B tiles, m real edges and u_i singletons of part i. Sample a uniform matching of size m and uniformly order its tiles. The resulting sequence of tile types, roots and actual tiles encodes the matching and ordering injectively. Use the unique part-1 vertex as root of each real tile, and the vertex itself for a singleton. The augmented entropy is log c_m+log B!, where c_m is the number of m-matchings.

Type entropy is at most log(B!/(m! product_i u_i!)). At rank j=0,...,B-1, condition on the actual partition and on the current tile type touching part i (edge type rooted in part 1, or singleton i). That current tile contains one vertex of part i, and the previous j tiles are a uniform j-subset of the other B-1 tiles. Exactly n_i-1 of those tiles meet part i, each once. Thus the expected number of available vertices in part i is 1+(n_i-1)x_j, x_j=(B-1-j)/(B-1). Since the conditional root support lies among the available vertices of part i, Jensen yields the same log of this quantity as an expected entropy bound. Here the probability of each type at each rank is its prescribed count divided by B, independent of the actual partition.

For a real edge reveal, a distinct candidate through its root meets k distinct actual tiles, by linearity. Each of its k-1 other tiles must avoid the j previous tiles, which has without-replacement probability <=x_j^(k-1) (zero when too few tiles). The actual edge always contributes one. Candidate count and Jensen therefore bound the edge entropy by log(1+D x_j^(k-1)), since the part-1 degree is D=L/q (label a smallest part as part 1).

For an increasing integrand f on [0,1], the mean on the equally spaced B-grid is at most its integral plus its range/B. The root integral equals log n_i-1+log n_i/(n_i-1), and the edge integral equals log D-(k-1)+J_(k-1)(1/D), with J_l(z)=int_0^1 log(1+z/x^l)dx=O_l(z^(1/l)) for l>=2. This last estimate follows by splitting at z^(1/l). The total root error is O_k(log N), since the counts of roots in part 1 and parts i>1 are n_1 and u_i respectively, and each <=n_i and <=B. The total edge error is O_k(q D^(-1/(k-1))+log D). For large D all part sizes and B exceed one; the m=0 case has no real-tile term.

Subtract log B!, use log r!>=r log r-r, and combine root and tile terms. Since n_1=q=m+u_1 and D=L/q, the logs combine exactly to

    log(c_m lambda^m) <= m[log(lambda L/m)-(k-1)]
          +sum_i u_i log(n_i/u_i)
          +O_k(q D^(-1/(k-1))+log N+log D).               (12)

Indeed n_1 log n_1+m log D=u_1 log n_1+m log L; the root linear terms cancel the factorial linear terms. Sum over m at log(q+1) cost. Because t_i=O(qp0), N~kq, and linearity gives D<=n_j for j!=1, so q>=cD and log q/(q p0)->0 uniformly. The error in (12) is o(q p0).

The derivative of Phi is log(lambda L/x)+sum_i log((n_i-x)/n_i), strictly decreasing from +infinity to -infinity since q=min n_i; the second derivative is -1/x-sum_i 1/(n_i-x). Thus (2) is its unique interior maximizer. Writing x_lambda=q-q p0 a_d and c_(i,d)=t_i/(q p0), equation (2) becomes

    lambda product_i (a_d+c_(i,d))/product_i(1+p0 c_(i,d))
           = 1-p0 a_d.                                  (13)

On each compact positive lambda interval and bounded c_(i,d) with min zero, a_d is bounded above and bounded away from zero uniformly for large D. For example large a makes the left product arbitrarily large, whereas small a makes it arbitrarily small because one c is zero. When c_(i,d)->c_i, the unique a_d converges uniformly to a(lambda) by compactness, strict monotonicity and continuity of the product. This proves the upper half of (3).

## 5. Critical partite lower bound by balanced part hazards

This time use a normalized common-deletion parameter s in [0,s_*], s_*=x_lambda/q. Set alpha_i(s)=(n_i-q s)/n_i and h_i(s)=q/(n_i-q s). The target marginal survival in part i is alpha_i; its derivative is -h_i alpha_i. Define

    a_i(s)=(L/n_i) product_(j!=i) alpha_j(s),
    r0(s)=q/(L product_i alpha_i(s))=1/(D product_i alpha_i(s)).

Then r0 a_i=h_i. In the actual alive graph, each available edge e has rate

    r_e=r0/max(1,max_(v in e) d_v/a_(part(v))),

and each alive v in part i has singleton rate b_v=h_i-sum_(e contains v)r_e>=0. The total per-vertex hazard is exactly h_i. All rates are bounded on this compact parameter interval (h_i<=O(1/p0)), and there are at most N actual jumps. The finite-state process therefore exists and has exact marginal survival alpha_i.

Let alpha=1-s. Up to s_* we have alpha>=c p0 by (13); all alpha_i are between alpha and C alpha, uniformly, since t_i=O(q p0). Thus a_i are comparable to a=D alpha^(k-1), tending uniformly to infinity. For a fixed finite set S, Bonferroni bounds its union hazard between sum_(v in S)h_(part(v))-binom(|S|,2)r0 and sum_(v in S)h_(part(v)); this uses linearity. As

    int_0^s r0(t)dt <= (D(k-1))^(-1) alpha^(1-k)=O(1/a),

the normalized survival probability differs from product_(v in S)alpha_(part(v)) by a factor between 1 and 1+O_|S|(1/a). Conditional on v alive in part i, the expectation of d_v lies between a_i and a_i(1+O(1/a)). The diagonal in its second moment is O(a_i); two distinct incident edges share v only and have two distinct vertices in every other part, so their joint conditional survival is at most product_(j!=i)alpha_j^2(1+O(1/a)). Thus E[(d_v-a_i)^2|v alive]=O(a_i), uniformly.

Write R=sum_available r_e, B_i=sum_alive in i b_v. On each state R+B_i=h_i|A_i|, since real edges meet each part once. Taking expectations gives E R+E B_i=q for each i. In particular E B_i is the same B(s) for all i. As r0-r_e<=r0 sum_(v in e)(d_v-a_i)_+/d_v, summing cancels denominators; the total singleton rate satisfies

    sum_i B_i = r0 sum_alive a_i-kR
                 <= k r0 sum_alive |d_v-a_i|.

Expectation and conditional Cauchy give E sum_i B_i<=O_k(r0 sum_i n_i alpha_i sqrt(a_i))=O_k(q/sqrt(a)), using r0 a_i n_i alpha_i=q. Hence the expected number of singleton deletions in each part is b=int_0^s_* B(s)ds with

    b=O_k(q/sqrt(D) int_(c p0)^1 alpha^(-(k-1)/2)d alpha)
      = O_k(q p0^(3/2)(1+log D))=o(q p0/log D).           (14)

The logarithm is needed only for k=3. Expected matching size is m=x_lambda-b; E int (R+sum B_i)ds=x_lambda+(k-1)b.

Use the same labelled jump-history density argument as Section 3, now with normalized parameter s. Real edge negative log rates are at least log(1/r0)=log(D product_i alpha_i). On this interval it has absolute value O(log D): the product is at least c p0^k and at most one. Singleton negative log rates are bounded below by -O(log D), since b_v<=h_i<=O(1/p0). Thus the actual path entropy is at least

    x_lambda+(k-1)b + int_0^s_* (q-B(s)) log(D product_i alpha_i(s))ds
                        -O_k(b log D).

For a reference probability law take actual marginal M, independent Bernoulli b/n_i singleton sets within each part (not necessarily feasible for the reference), and all labelled times independent uniform on [0,s_*]. Cross entropy is at most

    H(M)+sum_i n_i h(b/n_i)+(m+kb) log s_*.

This law has positive density on actual paths, with singleton-empty convention at b=0. For finite H the rates are bounded, so compensator integrals of -r log r are finite (the scalar function extends continuously at zero); the Jacobian of sorting labelled times is one as before. By (14), sum_i n_i h(b/n_i)=o(qp0), b log D=o(qp0), and s_*=1-O(p0) bounded away from zero. The Gibbs variational inequality now gives

    log Z >= x_lambda + int_0^s_* q log(D product_i alpha_i(s))ds
                   +x_lambda log lambda -x_lambda log s_* -o(qp0).

Set z=q s. The integral is x_lambda log D+sum_i int_0^x_lambda log((n_i-z)/n_i) dz. Each part's integral equals -x_lambda+(n_i-x_lambda)log(n_i/(n_i-x_lambda)). Since D/s_*=L/x_lambda, the lower bound is exactly Phi_lambda(x_lambda)-o(qp0). This proves (3), uniformly without any bound on N in terms of D beyond q>=cD from linearity.

For (4), let t=log lambda and consider both log Z(e^t)-q t and Psi(t)=max_x Phi_(e^t)(x)-q t, convex as a log-sum and a supremum of affine functions, respectively. Their difference is o(qp0) uniformly on an enlarged compact interval. Psi is differentiable with derivative x_(e^t)-q=-q p0 a_d(e^t), either by (2) and the chain rule or by the envelope inequalities at the unique maximizer. Uniform convergence of a_d to continuous a from (13) and convex secants squeeze the derivative of (log Z(e^t)-q t)/(q p0) to -a(e^t). Since d/dt log Z=E|M|, formula (4) follows. This argument takes one derivative only; no sharp variance claim follows from (3).

## 6. Explicit critical counterexample and exact threshold

Take any prime Q0>k. On k parts indexed by i=0,...,k-1, each initially a copy of the field F_Q0, take edges

    { (i,x+i y) : i=0,...,k-1 }, x,y in F_Q0.

Two distinct coordinate values in different parts determine (x,y) uniquely because i-j is nonzero modulo Q0. Thus the graph is simple, linear, and every vertex has degree Q0. Delete t vertices of part 0 and all edges incident to them. Remaining part sizes are Q0-t,Q0,...,Q0. Each retained part-0 vertex has degree Q0; each other part vertex has degree Q0-t, since for each retained x and given x+i y its y is uniquely determined (i!=0). This verifies exact semiregularity with L=Q0(Q0-t), q=Q0-t, D=Q0. The pair-codegree is at most one.

At eta=1/k choose t=floor(c Q0^(1-1/k)) for a fixed sufficiently small c>0, for instance c=k^(-1/k)/2. Use degree parameter d=Q0 (maximum); if desired choose the midpoint but it is unnecessary. Since n=k Q0-t, t/Q0<=n^(-1/k) for sufficiently large Q0, and all degrees lie in the stated interval. Codegree<=1<=n^(-1/k)d, and d>n^epsilon for every fixed epsilon<1 eventually. Part offsets divided by q p0 tend to 0,c,...,c. At lambda=1, (4) gives

    E U/(n d^(-1/k)) -> (a+(k-1)(a+c))/k,
    a(a+c)^(k-1)=1.

All factors are positive and not equal, so strict arithmetic-geometric mean gives the limit strictly above one. The pointwise claim also fails, even just comparing part averages: the mean numbers of vacancies in two differently sized parts differ deterministically by t, which is not o(qp0).

For eta<1/k choose alpha strictly between eta and 1/k and t=floor(Q0^(1-alpha)). The same graph satisfies degree deviations t/Q0=o(n^(-eta)), d>n^epsilon, codegree at most one. Each matching has at most Q0-t edges, so U>= (k-1)t and U/(n d^(-1/k))->infinity deterministically. This does not use any counting theorem.

For eta>1/k, take D=max_v d_H(v) and delta=1-min_v d_H(v)/D. From near-regularity delta=O(n^(-eta)), D/d=1+O(n^(-eta)), and linearity (k-1)D<=n-1. Thus delta D^(1/k)=O(n^(1/k-eta))->0 uniformly. Theorem 1 applies since D tends to infinity by d>n^epsilon, and replacing D by d does not change the asymptotic. This proves the complete claimed threshold for the averaged linear variant.

## 7. Source, novelty scope, and next questions

H. Lee, [*Random matchings in linear hypergraphs*, Forum of Mathematics, Sigma 14 (2026), e117, published 29 July 2026](https://doi.org/10.1017/fms.2026.10253), Conjecture 5.2, literally quantifies 0<delta,epsilon<1, near-regular relative tolerance n^(-delta), d>n^epsilon and max pair-codegree <=n^(-delta)d, and asserts pointwise vacancy ~d^(-1/k). The exact statement is visible in the publisher HTML. The later [arXiv:2611.17197v1](https://arxiv.org/abs/2611.17197), p.5 Conjecture 1.3, explicitly says it is false even on average, with an exactly regular but nonlinear construction in Appendix A (indexed p.63). Thus the literal conjecture is prior-resolved and not an additional original-problem count. The new negative example preserves *linearity*, and Theorems 1-2 establish the positive threshold and critical constant. The scoped search did not identify this threshold theorem in the prior literature; exhaustive novelty is not claimed.

The A81 equal-hazard manuscript is [here](equal-hazard-pressure-agent81.md), exact reviewed blob 8f94da0f95d99835a7bf1c296ffdd9a7baf4853a; the A7 singleton-time square-error refinement is [here](refined-survival-entropy-agent7.md), author-level blob 421644f5567bb95c7a43e990a974a02da4a64287. Sections 2–3 reconstruct all relevant steps and add the degree term; Sections 4–5 use the genuinely different part-specific hazard path. The earlier pointwise false regular conjecture's counterexamples use enormous order; these new examples are only near-regular, so do not resolve the exactly regular linear polynomial-degree pointwise problem. The original Q9.1 variance is still open; a separate [switching manuscript](../../lee-hypergraph-matching-variance/im-results/switching-susceptibility-agent6.md) gives partial sharp variance lower bounds.

Independent review should check especially the exact per-part root support calculation in (12), the singleton rate cancellation using E R+E B_i=q, the normalized parameter in the lower path entropy (avoiding a log N error), the uniform critical saddle in (13), and the strict AM-GM boundary example. No full kernel formalization or independent review is claimed.
