# Large-degree and unrestricted bearing-deck entropy of block graphs

Agent 130, 2026-12-13. Author-level companion theorem; independent mathematical review and scoped priority review pending. This does not add another original-problem count. The classical rooted block graph enumeration is not new.

## Statement

Let F_Delta(n), F_Delta^*(n) be the largest ordinary and vertex-marked full bearing-tree deck fibers of n-vertex connected block graphs of maximum degree at most Delta. Write F_infty for the corresponding unrestricted quantities. By the [fixed-degree effective theorem](effective-fixed-degree-entropy-agent130.md), for Delta >= 3 their common exponential rate is Lambda_Delta = sup_j M_Delta(j)^(1/(j+1)), where M_Delta(j) counts the maximum rooted graph realizations of one outward shortest-path tree, with root reserving a bridge to its parent.

Let b_k be the number of unlabelled rooted connected block graphs on k vertices and let beta = lim b_k^(1/k). Then

- Lambda_Delta increases monotonically to beta.
- Both F_infty(n)^(1/n) and F_infty^*(n)^(1/n) converge to beta.
- 4.1896109576 < beta < 4.1896109594 (exact rational enclosure below).
- For every finite Delta >= 3, Lambda_Delta < beta. More quantitatively, with rho=1/beta and an absolute c>0, as Delta tends to infinity,
  
  c rho^(Delta+1) <= log(beta/Lambda_Delta) <= ((5/2)log(beta) log log Delta + O(1))/log Delta.
- For both unrestricted fibers, log F(n) = n log beta - o(n); more explicitly,

  n log beta - O(n log log log n / log log n) <= log F(n) <= n log beta - (3/2)log n + O(1).

All logs natural. The two displayed deficit bounds are not claimed to match.

## 1. Classical enumeration and its singularity

A rooted block graph is canonically a root with an unordered multiset of incident clique blocks. Each such block contains the root and a nonempty multiset of rooted descendant block graphs. Conversely this recursive construction gives every rooted block graph uniquely up to rooted isomorphism: the block-cut incidence tree specifies the decomposition. Thus for B(z)=sum_{k>=1} b_k z^k, P(z)=MSET(B)(z),

    P(z)=exp(sum_{k>=1} B(z^k)/k),
    B(z)=z exp(sum_{k>=1}(P(z^k)-1)/k).             (1)

These are the classical rooted Husimi graph equations; see [OEIS A007563](https://oeis.org/A007563) and its references (Harary--Palmer, Graphical Enumeration, 1973). We prove the analytic facts needed for our new fiber argument.

The rooted plane overcount is a root with an ordered list of nonempty ordered lists of descendant trees, U=z(1-U)/(1-2U), giving U=(1+z-sqrt(1-6z+z^2))/4. Coefficientwise B<=U (forget order), and P<=1/(1-U). Hence rho>=3-2sqrt(2)>1/8. For real x<rho, putting y=B(x), (1) gives y>=x exp(e^y-1). The latter exponential is >=1+y+y^2>=3y (since (y-1)^2>=0); hence rho<=1/3. Also x<=y exp(1-e^y), whose right-hand side tends to zero as y tends to infinity. Thus tau=B(rho)<infinity by monotone convergence.

Set R(z)=sum_{k>=2} B(z^k)/k and S(z)=sum_{k>=2}(P(z^k)-1)/k. These are analytic for |z|<sqrt(rho) (normal convergence, since B(w),P(w)-1=O(w) near zero). Let

    G(z,y)=z exp(exp(y+R(z))-1+S(z)),   H(z,y)=y-G(z,y).

For 0<x<rho, differentiating B=G(x,B) gives

    (1-B(x)P(x)) B'(x)=B(x)/x+B(x)(P(x)R'(x)+S'(x))>0.

Therefore B(x)P(x)<1. Equality holds in the limit x->rho, since otherwise H_y(rho,tau)>0 and the implicit-function theorem analytically continues B across its positive singularity, contradicting Pringsheim. In particular

    tau exp(tau+R(rho))=1,
    rho exp(1/tau-1+S(rho))=tau.                     (2)

At (rho,tau), H_z<0, H_y=0 and H_yy=-tau P(rho)(P(rho)+1)<0. The analytic implicit square-root theorem (or local inversion of z as a function of y with a nondegenerate quadratic critical point) gives

    B(z)=tau-c_0 sqrt(1-z/rho)+O(1-z/rho),
    c_0=sqrt(2 rho H_z/H_yy)>0.

The expansion is convergent in powers of sqrt(1-z/rho) locally with the chosen cut. At any other point z on |z|=rho, |B(z)|<tau because all b_k>0 (paths suffice) and not all z^k/rho^k share phase. Thus |B(z) exp(B(z)+R(z))|<1 there and the analytic implicit-function theorem continues B across that point. The series converges absolutely and uniformly on |z|<=rho, so these continuations match the interior branch. Compactness away from rho gives a Delta-domain. Standard square-root coefficient transfer (Flajolet--Sedgewick, Analytic Combinatorics, Chapters VI--VII) yields

    b_k ~ C beta^k k^(-3/2),  C=c_0/(2 sqrt(pi))>0.    (3)

This establishes the existence of beta and the stated elementary upper bound on the unrestricted fibers (each unrooted graph admits a root, and a marked graph is exactly a rooted graph).

## 2. The distinct-type partition construction

Fix k, put d=b_k, and take one representative of EACH distinct rooted block graph type on k vertices. Add a new root v joined to the roots of all d representatives. For each set partition pi of these d distinct types, add all edges between the representative roots belonging to each part of pi, making that group together with v a clique.

Every resulting graph is a block graph. The outward shortest-path tree from v is independent of pi: it consists of v joined to each representative's outward tree, and clique edges between equal-depth roots do not shorten the unique root geodesics. The canonical rooted block decomposition recovers the individual rooted types and their grouping into the cliques incident with v. Because the types are distinct, different set partitions cannot give rooted-isomorphic graphs (even when many outward trees coincide). Hence one outward tree on j=1+kd vertices realizes at least Bell(d) rooted graphs.

The maximum degree is <=d+k-1, and v has degree d; it can reserve a further bridge for attaching the module whenever d+k<=Delta. Thus

    Lambda_Delta >= Bell(b_k)^(1/(k b_k+2)) if b_k+k<=Delta.   (4)

No claim is made that the constructed rooted graphs themselves have the same FULL deck: the passage to full-deck fibers uses the rigorously separate histogram construction below or the fixed-degree theorem.

For large d, choose m=floor(d/log d) distinguished labels and form partitions with exactly one distinguished label per part by assigning every other label independently to one of the m labels. This gives Bell(d)>=m^(d-m), so

    log Bell(d) >= d(log d-log log d-O(1)).

Equation (3) and (4) yield log Lambda_Delta >= log beta - ((5/2)log k+O(1))/k. For fixed k we can always take Delta large enough. Conversely Lambda_Delta<=beta by (3). This proves the limit. Taking k maximal with b_k+k<=Delta, the ratios b_(k+1)/b_k tend to beta and b_k is nondecreasing (append a new bridge root), so b_k=Theta(Delta), k=(log Delta+(3/2)log log Delta+O(1))/log beta. This proves the stated quantitative upper gap bound.

## 3. Strict gap for every finite degree cap

Put L=Delta+2. Consider rooted block graphs which avoid, as an entire descendant rooted component in their canonical decomposition, the rooted star with Delta+1 leaves and all incident blocks bridges. Any graph of maximum degree <=Delta avoids it. Let A_h(z) count the avoiders of decomposition height <=h. Start A_0=z. For h>=1 the root decomposition admits every nonempty clique group of the allowed children except the single forbidden star, so

    A_h(z)=z exp(sum_{k>=1}(exp(sum_{j>=1} A_(h-1)(z^(jk))/j)-1)/k)-z^L.

The subtraction is exact: the forbidden star has height one, and its singleton children are always available. Thus the series have nonnegative coefficients, increase coefficientwise to A(z), and are coefficientwise bounded by B.

Choose a fixed delta>0 with rho+delta<min(sqrt(rho),1,tau). On [rho,rho+delta] the function G(z,tau) from section 1 is real analytic with derivative bounded above by a finite M>0. Take a fixed 0<c<=min(delta,1/(2M)) and z0=rho+c rho^L. For every h, A_h(z0)<=tau: the base case follows from z0<tau; for the induction, all evaluations at z0^k with k>=2 are bounded by B(z0^k) (these arguments are <rho), and the main value A_(h-1)(z0)<=tau. Hence

    A_h(z0) <= G(z0,tau)-z0^L
              <= tau + M c rho^L - rho^L <= tau.

Monotone convergence implies A(z0)<=tau, so the avoidance-series radius is at least z0. Its coefficient bound applies to all marked and ordinary degree-capped fibers, giving Lambda_Delta<=1/z0<beta. In fact log(beta/Lambda_Delta)>=log(1+c rho^(L-1))>=c' rho^(Delta+1) with absolute c'>0. This proof does not assume a singularity expansion for A.

## 4. All-order unrestricted fibers

Here is the quantitative full-deck transfer, included to make the distinction between an outward-tree fiber and a full-deck fiber explicit. Let a=Bell(b_k) and j=1+kb_k for the module above. Given n, put m=floor(n/(j+1)) and write m=sum_i 2^h_i using distinct binary powers, s<=1+log_2 m. Make a spine of s vertices, attach a perfect binary tree of height h_i to spine vertex i, and replace each leaf by one of the a rooted module types (identifying the leaf with its root). There are m modules, m-s internal binary vertices and s spine vertices, giving m(j+1) vertices; pad the remaining fewer than j+1 vertices by a path at one spine endpoint. Mark a fixed spine vertex if desired.

There are a^m assignments of types. Every card rooted outside the modules depends only on the common outward tree of each module. Every card rooted within one module depends on that module and the common outward exterior, not on any other module's internal type. The perfect binary tree automorphisms are transitive on its leaves and preserve the exterior and marked spine vertex. Therefore for each cluster, just the histogram of types determines the multiset of all its contributed cards; the complete deck depends only on the s histograms. There are at most (m+1)^(as) such choices.

For any one isomorphism class among the assigned graphs, specify the images of the s spine vertices and, when there is padding, its other endpoint; at most n^(s+1) choices. Relative to these images the spine and padding are fixed, and each binary cluster and its leaf level are preserved. Indeed, distances from its attachment root separate the leaf level, all internal skeleton edges are bridges, and the modules attach only at their roots. Consequently the remaining permutations of the m module positions are induced by perfect binary tree automorphisms, with at most 2^(m-s)<=2^m choices. Once the positions are fixed, the rooted type is determined. This upper bound on assignment multiplicity also applies to marked isomorphism. Pigeonholing thus gives both F_infty(n) and F_infty^*(n) at least

    a^m / [2^m n^(s+1) (m+1)^(as)].                  (5)

For large n choose the largest k with j<=log(n)/(4 log beta). By (3), j=Theta(log n), k=Theta(log log n). Since the a rooted modules are distinct rooted block graphs on j vertices, a<=b_j=O(beta^j)<=O(n^(1/4)). The losses in log (5) other than n log(a)/(j+1) are O(n/log n+log^2 n+n^(1/4)log^2 n). By section 2, log(a)/(j+1)>=log beta-O(log k/k). This proves the displayed unrestricted quantitative bound and the claimed limits. The unrestricted limit also follows from monotonicity and the fixed-degree limit.

## 5. Exact numerical enclosure

The companion [Python certificate](../sims/block_entropy_limit130.py) computes b_k and P coefficients by the exact Euler transform recurrence n p_n=sum_{j=1}^n (sum_{d|j} d b_d)p_(n-j), and the same recurrence applied to P-1 to give B/z. First coefficients b_1,...,b_20:

    1,1,3,8,25,77,258,871,3049,10834,39207,143609,532193,1990163,7503471,
    28486071,108809503,417862340,1612440612,6248778642.

For z<=1/3 and x=z^k, k>=2, x<1/8. Since U(1/8)<1/4 and 1/(1-U(1/8))<4/3, the coefficient tails beyond degree N are <=(1/4)(8x)^(N+1) for B and <=(1/3)(8x)^(N+1) for P-1. Beyond k=K the sums R,S have tails <=2 z^(K+1)/(1-z) and (8/3) z^(K+1)/(1-z). All these inequalities follow from coefficient positivity by comparison at 1/8. Use N=40,K=25. Let t(z) be the unique positive solution to t exp(t+R(z))=1. It is nonincreasing, so h(z)=z exp(1/t(z)-1+S(z))-t(z) is strictly increasing on 0<z<=1/3. Equation (2) makes rho its zero. Exponentials use degree-35 Taylor sums with geometric upper bounds for the positive remaining tail, all rational arithmetic with outward rounding. Exact signs:
    
    h(2386856464/10^10) in [-159353693/10^18, -31870233/(2*10^17)]
    h(2386856465/10^10) in [64678127/(5*10^17),64679393/(5*10^17)].

Thus 2000000000/477371293 < beta < 625000000/149178529, and the looser displayed decimal bounds follow. This is a rational analytic certificate, not a fully Lean-formalized proof.

## Status

The unrestricted and large-degree rate identities above solve the companion growth-rate question, not an additional original reconstruction conjecture. The finite degree rates beyond previously established cases and the sharp large-degree gap and unrestricted second-order deficit remain open. No priority claim is made for (1) or its classical enumeration; the distinct-type partition construction, comparison to deck entropy and bounds are the new contributions, subject to independent review.
