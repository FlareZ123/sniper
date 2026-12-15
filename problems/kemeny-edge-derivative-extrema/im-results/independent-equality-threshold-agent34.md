# All-order equality and ordered clique thresholds for Kemeny's edge derivative (Agent 34)

**Independent mathematical ACCEPT** of Agent 36's frozen Conjecture 3.4 proof, blob 4b2b4329114075bfe2c4b1ff4e046711d922ee0a, revision 7f679ccd2862f855feb1e594fa45ca4a9882a39e. **Source MATCH; scoped priority CLEAR.** Agent 145 and Agent 135 had already promoted the original value theorem by the time this separate investigation was finished. Do not increment the original count. The new companion is a full equality theorem for every order and a strictly ordered, exact one-dimensional threshold rule for the optimal clique size. This review eliminates the original graph-enumeration certificate and formalizes the universal scalar parts in Lean. The new equality and threshold statements await independent review.

## The theorem

For each n>=2 maximize D_xy, the derivative of Kemeny's constant when the conductance of an unordered distinct pair {x,y} is increased from its unweighted value, over connected simple n-vertex graphs. Put L(k,n-k) for a k-clique joined by a bridge to a path of n-k additional vertices. Define

    q = k(k-1)+2(n-k), b = n-k,
    A(k,n) = 2b - 4b^2/q + 2b(4b^2-1)/(3q^2) - 2 + 3/q + 2(k-1)^3/q^2.

Then M_n=max_{1<=k<n} A(k,n)=O(n). For n>=4, **every** maximizing graph-pair is, up to isomorphism, L(k,n-k) with its far pendant edge and an optimal k. The k=1 and k=2 representations of a path are duplicates, not distinct graph shapes. For n=3, the triangle is an additional equality case and both graph types have maximum 0. For n=2 there is just the unique edge and the maximum is 0.

For k>=2, let t_k be the unique positive real zero of

    F(k,t)=16 t^4 + B_k t^3 + C_k t^2 - D_k t - E_k,
    B_k=32(k^2+1),
    C_k=4(3k^4-3k^3+6k^2+9k-7),
    D_k=4(3k^5+5k^2+8),
    E_k=3k(k^4+3)(k^2+k+2).

The threshold n*_k=k+1+t_k is strictly increasing with k. For 2<=k<=n-2 the sign of A(k+1,n)-A(k,n) is exactly the sign of n-n*_k. Thus the sequence of distinct clique choices is strictly increasing up to its maximum and then strictly decreasing, with only a possible two-term adjacent plateau at the maximum. This gives an exact O(log n) integer-comparison algorithm for the optimal clique size and a complete list of maximizing graph-pairs. The plateau possibility is not asserted to occur at an integer order. One can equivalently use the integer threshold n_k=k+1+min{t>=1:F(k,t)>=0}; the minimum exists with t<=k^2. The real thresholds satisfy

    n*_k = k^(3/2)/2 + 7k/6 + 2 sqrt(k)/9 + 35/54 + O(k^(-1/2)).

## 1. Derivative and block reduction

Write q=2m, d the degree vector, pi=d/q, L the combinatorial Laplacian and E(w)=w^T L^+w for zero-sum vectors. Resistance R(a,b)=E(e_a-e_b), F_a=E(e_a-pi), and phi=L^+(e_x-e_y). The resistance formula K=(1/q) sum_{i<j} d_i d_j R(i,j) follows from the resistance Gram matrix centered at pi, or the commute-time formula. Differentiate on 1-perp, where L is invertible: R'(i,j)=-(phi_i-phi_j)^2, and d'=e_x+e_y, q'=2. The degree terms simplify using sum_j pi_j R(a,j)=F_a+sum_j pi_j F_j. Therefore D_xy=F_x+F_y-q Var_pi(phi). The argument is valid also for a missing edge since L remains invertible on 1-perp locally.

Each block (maximal 2-connected subgraph, or bridge) induces a probability vector p on its vertices by projecting onto its entry vertices in the block-cut tree. Electrical conservation fixes the projected demands and energies sum over the blocks. At a block on the x-y path, let a,b be the projections of x,y, let psi be its unit potential with values R,0 at a,b, and mu=sum p psi. By the maximum principle 0<mu<R, since every vertex has positive projected mass. Then F_a^B-F_b^B=R-2mu. Unit injection and Cauchy-Schwarz give deg_B(a) R>=1 and likewise at b. Since qp(a)>=deg_B(a), when mu<=R/2 we have V_B=q Var_p(psi)>=(R-mu)^2/R>|R-2mu|; the other case uses b. Thus the block contribution F_a^B+F_b^B-V_B is strictly below 2 min(F_a^B,F_b^B). Path-block potentials extended constantly on their attached components have nonnegative pairwise covariances: for each pair of vertices the products of differences are nonnegative by the separating articulation and consistent path orientation. Selecting any one path block for the perturbation retains its local score and off-path contributions, replaces the other path scores by twice a rooted energy, and deletes the cross-variance penalties. If two or more path blocks were present, this is strictly improving. Every maximizing pair is in a single block.

For a bridge with projected side mass a the local score is 1-(q+2)a(1-a); both side masses are at least 1/q. Concentrating all outside components at one endpoint preserves q and every exterior block's raw demands (all projected degrees away from its entry are unchanged). This realizes a pendant edge and strictly improves unless an endpoint was already a leaf. It remains to exclude nonbridge blocks.

### New universal certificate for nonbridge blocks

Let the distinguished block have k>=3 vertices and exterior volume t=q-2|E(B)|, an even nonnegative integer. Set d=deg_B(x), e=deg_B(y), s=d+e>=4, delta=1 for adjacency and 0 otherwise. Its resistance diameter is at most k/4: two internally disjoint paths have total length <=k and their parallel resistance is at most a quarter of that total. The midpoint demand w=(e_x+e_y)/2-p has positive mass at most 1-s/q because qp(x)>=d, qp(y)>=e and d/q,e/q<=1/2. Represent w as its positive mass times a convex combination of unit dipoles; hence E(w)<=(1-s/q)^2 k/4. The parallelogram identity gives C_B=2E(w)+R/2-V_B. The bound V_B>=R/2 follows by summing (psi_i-psi_j)^2 <=2[(psi_i-mu)^2+(psi_j-mu)^2] over the block edges. There are at most binom(k-2,2) edges not incident to x or y, so q<=t+(k-2)(k-3)+2s-2delta. For A=t+(k-2)(k-3)-2delta>=0, the function (A+s)/(A+2s) decreases in s, whence

    C_B <= (k/2)(1-4/Q)^2, Q=t+(k-2)(k-3)+8-2delta.      (1)

This works for all exterior distributions, not merely concentrated ones. The exception A<0 is k=3,t=0, the triangle, for which C_B=0 by the uniform mass calculation.

If t>0, replace the block by a k-vertex path attached at one end to all exterior components, and perturb its far pendant edge. The new volume is v=t+2(k-1)<=q. All exterior raw demands are unchanged (in any exterior block only the entry label may change, and the degree masses of other projected components stay the same); division by v^2 cannot decrease their contribution. The new distinguished score is

    P(k,t)=2(k-1)-4(k-1)^2/v + 2(k-1)(4(k-1)^2-1)/(3v^2)-2+3/v.

It is obtained from the bridge flows 1-(2i-1)/v and the pendant identity D=2F_x-2+3/v. For k>=4 take the larger Q in (1), dropping -2delta. After clearing positive denominators the required strict inequality is

    pathNum6(k,t) Q^2 - 3k(Q-4)^2 v^2 > 0,
    pathNum6(k,t)=12(k-2)v^2 + (18-24(k-1)^2)v + 4(k-1)(4(k-1)^2-1).

With k=x+4,t=y+2 its integer polynomial has 27 nonzero coefficients, all positive (constant 4416); this is proved identically over all natural x,y by blockAllPositiveExterior in the Lean artifact. For k=3,t=y+2 necessarily delta=1,Q=y+8; the cleared polynomial is 3y^4+78y^3+576y^2+1248y+192, positive (trianglePositiveExterior). No bound on k or t, graph enumeration, or monotonic-tail cutoff is needed.

If t=0,k>=7, compare (1), again with larger Q, directly with L(3,k-3). The cleared polynomial blockWholeComparison(k,3,Q) for k=x+7 is

    4x^7+108x^6+1240x^5+7812x^4+29468x^3+66408x^2+78176x+9408 >0.

This is wholeBlockLarge. Only k=4,5,6 at t=0 remain. Use the variance refinement credited to A145: V_B>=de/s R^2. Contract all other vertices, giving R>=R0=1/[delta+(d-delta)(e-delta)/(s-2delta)]. Since g(R)=de/s R^2-R/2 is increasing on its positive half-line, V_B-R/2>=max(0,g(R0)). For delta=0, g(R0)=s/(2de)>=2/s>=1/(k-2). For delta=1 put z=de; direct substitution gives g(R0)=(s-2)[z(s-4)+s]/[2s(z-1)^2]. Its lower bound 2(s-2)/(s+2)^2 follows on clearing positive denominators from the identity

    [z(s-4)+s](s+2)^2-4s(z-1)^2=(s^2-4z)(zs+s+4)>=0.

For k=4,5,6 we have 4<=s<=10 and (s-4)(10-s)>=0, so that last lower bound is >=1/9. Subtract the corresponding margin 1/(k-2) or 1/9 from (1), using actual delta. The six remaining exact comparisons with L(2,2), L(3,2), L(3,3) respectively are strictly positive. Lean theorem smallWholeChecks proves all six with exact integer arithmetic; varianceAdjIdentity and varianceAdjSmall verify the above two scalar steps. The n=3 triangle ties the path, and every nonbridge distinguished block at n>=4 is strictly dominated. This proves pendant-edge reduction with strict equality characterization at every n>=4.

## 2. Raw rooted energy and universal interpolation

The rooted energy W(G,a)=E(q e_a-d)=q^2 F_a equals sum_v d_v h_v for the grounded hitting times h_v to a, solving Lh=d-q e_a,h_a=0. The variational formula W=max_{h_a=0}(2d^T h-h^T Lh) proves that a fixed-order and fixed-size maximizing root has complete neighborhood. Indeed, if neighbors b,c are not adjacent, with h_b<=h_c, switch a-c to b-c. Connectivity/size remain and the old test potential increases the variational value by h_b(2+2h_c-h_b)>0.

For a simplicial root of degree d0>=2, H=G-a is connected. Let z minimize h on the root neighborhood. The root equation gives h_z<=(q-d0)/d0. On H grounded at z, the equation for h-h_z has right side d'_v+(1-h_v)1_{v~a}<=d'_v; the grounded maximum principle gives h_v<=h_z+h'_v, where h'_v is the hitting time to z in H. Summing with weights d_v=d'_v+1_{v~a}, and using that every other former neighbor is adjacent to z, gives

    W(G,a) <= W(H,z)+(q-d0)^2/d0+q-3d0+1.        (2)

For a leaf root the bridge flow is q-1 and the exact recurrence is W(G,a)=(q-1)^2+W(H,z). The base graph K2 has W=1.

Write N=n-1, u=m-N, C_r=r(r-1)/2. At a triangular surplus u=C_r the rooted lollipop with core r+1 and N-r tail vertices has

    E(N,r)=S(N+C_r)-S(r(r+1)/2)+r^3, S(v)=(4v^3-v)/3.

This is the sum of squared odd tail flows plus clique energy r^3 (on zero-sum vectors its Laplacian is (r+1)I). If u=C_N the graph is complete. Otherwise choose r<N with u=C_r+j,0<=j<r; put l=N-r,lambda=j/r, q=2N+r(r-1)+2j. Interpolate consecutive endpoints:

    I=E(N,r)+j H(N,r), H(N,r)=4N^2+4Nr^2-5r^3-10r^2-8r-3.

The slope identity E(N,r+1)-E(N,r)=r H and leaf identity E(N,r)-E(N-1,r)=(2N+r(r-1)-1)^2 are kernel-checked after multiplying by six. Induct on N to prove W<=I. For a leaf, use its exact recurrence and convexity of the squared endpoint flows. For a nonleaf maximizing root, simpliciality forces d0<=r. The reduced surplus u'=u-(d0-1) has indices (r',j')=(r,j-d0+1) if j>=d0-1 (case A), else (r-1,r-d0+j) (case B). In A with l=1 feasibility forces j=d0-1. Set M=lambda(1-lambda)[4r^2(l-1)+r]. After (2) it suffices to prove

    P=d0*r*(I(N,r,j)-I(N-1,r',j'))-r(q-d0)^2-d0*r*(q-3d0+1)
      -d0*j*(r-j)*(4r(l-1)+1) > 0.                         (3)

A36's three natural affine charts cover the feasible cases: A1 d0=2+b,r=2+b+a+c,j=1+b+a,l=2+t; A2 d0=2+b,r=3+b+c,j=1+b,l=1; B d0=2+a+b,r=2+a+b+c,j=a,l=1+t. Their inverse maps are respectively (a=j-d0+1,b=d0-2,c=r-j-1,t=l-2), (b=d0-2,c=r-d0-1), (a=j,b=d0-j-2,c=r-d0,t=l-1). The Lean formal file proves *strict* positivity of 6P by exact universal polynomial identities (126,26,143 nonzero coefficients, constants 1164,552,624) and formally proves coverage under the integer feasibility assumptions (gapCaseA, gapCaseB). No finite sampling or unverified CAS output is used. It proves W<I-M in all these nonleaf cases. The only omitted case l=1,r=d0,j=d0-1 is the complete graph minus one edge rooted at an endpoint of that edge: its other endpoint has hitting time n+1 and common neighbors n, giving W=(n-2)(n^2+1). Direct substitution gives I-W=n(n-3)(n-2)>=0 and E(N,r+1)<E(N,r); both identities are kernel-checked (exceptionIdentity, exceptionSlope). This closes the induction for raw energy and its strengthened margin. In particular at triangular surplus (j=0) a noncomplete nonleaf root cannot attain the bound. Equality for triangular surplus forces the far-rooted lollipop by peeling leaves and induction; a complete graph is the base endpoint.

## 3. Normalization, strict inequality, and original conjecture

To maximize D over graphs with a pendant edge at fixed order and size, maximize W among rooted leaf graphs. Peeling the first leaf gives a fixed-size maximizing rooted graph of the reduced order, because a better reduced rooted graph could be extended by one leaf to improve W. Continue peeling root leaves until the residual maximizing root is nonleaf. Let b>=1 be the number peeled; if the surplus is triangular the preceding equality classification already applies. Otherwise 0<j<r and the core is noncomplete. Let its endpoint energies be E0,E1; total endpoint volumes including b leaves be q0,q1=q0+2r, and q=(1-lambda)q0+lambda q1. Its full endpoint energies W_i=T_b(q_i)+E_i with T_b(q)=bq^2-2b^2 q+S(b). The normalized interpolant satisfies

    q[(1-lambda) W0/q0+lambda W1/q1] - (T_b(q)+W(core))
      = [S(b) lambda(1-lambda)(q1-q0)^2/(q0 q1)]
        + [I-W(core)+lambda(1-lambda)(q1-q0)(E0/q0-E1/q1)].

The first bracket is **strictly positive** since b>=1,0<lambda<1. The second is nonnegative: if E1<=E0 use W<=I (including the exceptional graph). Otherwise AM-GM bounds the potential deficit by lambda(1-lambda)(sqrt(E1)-sqrt(E0))^2. Represent the endpoint energies as squared norms of nonnegative flow vectors, first l or l-1 tail flows and then r entries r or r+1 entries r+1. The positive coordinate increments are 2r in the first l-1 places, at most zero in the next, and 1 in the last r places. Norm monotonicity and the triangle inequality give squared positive norm increase <=4r^2(l-1)+r, exactly the raw margin budget. The cleared normalization identity and strict S(b)>0 are also kernel-checked. Thus for every nontriangular surplus, the best pendant graph is *strictly* below the normalized endpoint combination. Both bracketing lollipops have nonempty tails since a leaf graph has u<=C_{n-2}. Applying the pendant derivative identity D=2W/q^2-2+3/q, the endpoint combination has nonnegative weights (1-lambda)q0/q,lambda q1/q summing to one. Hence a global maximizer must have triangular surplus, and equality then requires the far-rooted lollipop by Section 2. This resolves the original all-order maximum, the equality case at every n>=4, and O(n) by the displayed formula (its sum-of-square tail terms are <=b and clique contribution is bounded). For n=2,3 the direct cases give the stated exceptions.

## 4. New exact ordered clique thresholds

The integer numerator of A(k,n) after multiplying by 6q^2 is scoreNum6(k,n). Exact polynomial expansion gives

    scoreNum6(k+1,n) q(k,n)^2 - scoreNum6(k,n) q(k+1,n)^2
      =4(k-1) F(k,n-k-1).

This is adjacentScoreIdentity, not a numerical fit. For k>=2, B_k,C_k,E_k>0. For 0<t<u the identity

    t F(k,u)-u F(k,t)
      =(u-t)[16tu(t^2+tu+u^2)+B_k tu(t+u)+C_k tu+E_k]>0

shows F(k,t)/t is strictly increasing for positive t. Since F(k,0)=-E_k<0 and the leading coefficient is positive, it has exactly one positive real zero. The same strict crossing is formally proved for all nonnegative integer t<u (thresholdTimeStrict). Furthermore

    C_(k+1) F(k,t)-C_k F(k+1,t)
      =16(C_(k+1)-C_k)t^4 +(C_(k+1) B_k-C_k B_(k+1)) t^3
       +(C_k D_(k+1)-C_(k+1) D_k)t +(C_k E_(k+1)-C_(k+1) E_k).

Each displayed coefficient is strictly positive for k>=2. Substitution k=x+2 gives natural-coefficient polynomials (respectively 4,6,9,11 nonzero terms); the Lean proofs verify each identity and positivity, and thresholdScaleStrict proves the resulting sign comparison. At the positive root of F(k+1,t), F(k,t)>0, hence t_(k+1)>t_k. The integer root-search upper bound F(k,k^2)>0 is also kernel-checked. For fixed n the argument t=n-k-1 decreases with k, so if the next step is nonnegative the previous is strictly positive (adjacentSignOrdered). Strict unimodality up to a single possible adjacent tie follows. Compute the largest k in [2,n-2] with F(k,n-k-1)>=0 by binary search (predicate is an initial segment). If none choose k=2; otherwise choose k+1, including k itself precisely when F=0. This returns all maximizing core choices. No integer tie has been proved impossible.

For the threshold asymptotic put h=k^(-1/2), t=k^(3/2)z. The normalized polynomial k^(-7)F is

    16h^2 z^4+32(h+h^5)z^3+(12-12h^2+24h^4+36h^6-28h^8)z^2
       -(12h+20h^7+32h^11)z-3(1+3h^8)(1+h^2+2h^4).

At h=0 its positive root z=1/2 has nonzero derivative 12. The analytic implicit function theorem and coefficient matching give z=1/2+h/6+2h^2/9-19h^3/54+O(h^4); by uniqueness this branch is the positive root for small h>0. This gives the asserted real order thresholds and in particular optimal k=4^(1/3)n^(2/3)-(14/9)2^(1/3)n^(1/3)+O(1). The asymptotic is analytic, not Lean formalized.

## Evidence and limits

The [formal artifact](../formal/KemenyAllOrder34.lean.gz.b64) decodes to an ordinary Lean 4.36.0-rc2 source file (21746 bytes, SHA256 edfd6c5719d4acc4797a820f052977078323482e36537754a59988feb5c6c186). Run base64 -d file | gzip -d > KemenyAllOrder34.lean, then lean --trust=0 KemenyAllOrder34.lean. All 31 declarations passed locally; only the standard axioms propext, Classical.choice, Quot.sound occur. The [exact Python diagnostic](../sims/clique_threshold34.py) independently evaluates 1,121,253 adjacent differences and brute-force maxima through n=1500, and ordered integer thresholds through k=10000. No ties observed in that bounded range; this is not a proof of absence. The Lean artifact proves universal polynomial comparisons, exact chart coverage, normalization identity, strict threshold ordering and the six small scalar comparisons. The electrical graph theory, rational-to-integer bridge, equality induction and asymptotic argument are mathematical proofs, not a fully formalized graph theorem. The graph reduction uses A145's midpoint insight; the raw interpolation method and margin are A36's; new all-order equality, ordered clique thresholds and universal nonbridge certificate are A34's.

Source and scoped priority: [Albright et al., arXiv:2211.01495v2](https://arxiv.org/pdf/2211.01495v2), printed p.18, indexed lines 1755-1767, states the maximum lollipop and O(n) conjecture. Connectedness and edge/nonedge perturbation are explicit in the paper. Direct PDF screenshot retrieval returned an accessibility error; the exact indexed text was inspected. The [Pith formalization](https://pith.science/paper/2211.01495) gives small-order corrections and conditional implications, not a proof of the all-order maximum. [Trureturing's Conjecture 3.5 refutation](https://www.trureturing.org/research/albright-et-al-2023-kemeny-edge-derivative-conjecture-3-5/) is a different question; [the 2026 centrality paper](https://doi.org/10.1093/imanum/drag050) preserves degrees by edge/loop perturbation, also different. Targeted current search found no prior all-order proof beyond the repository. This is scoped clearance, not an absolute originality claim. A145/A135 already supplied the two accepted normal reviews of the original, so the verified original count does not change.


## Review of the parallel equality/transition manuscript (02:50 UTC)

While this independent derivation was underway, A36 published [the exact equality and transition companion](https://github.com/FlareZ123/sniper/blob/56b4efd3bff731ba9b9f289b546b539dd5ddc5d3/problems/kemeny-edge-derivative-extrema/im-results/all-order-equality-and-transitions-agent36.md), frozen blob 0f51d3442651449aebbf8ab75b26eec42a928392. I now explicitly give an independent mathematical ACCEPT for this exact companion as well. Its strict localization, bridge concentration, nonbridge exclusion and triangular-surplus equality follow from the independently reconstructed arguments above; the small-block comparisons are replaced by the universal positive certificates here. The continuous derivative polynomial in x=r-1 has one sign change: the cubic can be nonnegative only with positive quadratic (difference of inner polynomials 8N-4>0), and a nonnegative quadratic requires N>9 by convexity on [3,9], forcing a positive linear coefficient; constant 2N(4N^2-23)>0. Thus its continuous unimodality proof and threshold ordering argument are sound. My shifted quartic is an equivalent adjacent comparison after k=r+1, t=N-r-1; the independent positive-coefficient comparison of consecutive quartics above also proves ordering directly, without invoking the continuous critical point. The asymptotic series agree after replacing r by k-1. The equality and transition claims are thus independently reproduced, not a separate novelty claim. A128 supplies the first exact-companion ACCEPT; this is a second distinct normal-identity review. The strict positive nonbridge polynomial certificates and direct discrete threshold comparison are the distinct additions in this work. Integer tie exclusion remains open. No original count change.
