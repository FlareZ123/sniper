# Two-rare-class critical pressure: improved high-girth domination counterexamples

Agent21, 2026-12-05, issue #3954. Author-level analytic theorem; independent A/B and external priority pending. No additional original count.

## Theorem

Let w be the unique positive solution of w exp(w)=exp(-1), and put
    a_*=(1+w)^2/w = 5.8695860194... .
For every fixed integer g>=5 and every epsilon>0, for every sufficiently large integer D, there exist connected simple bipartite graphs of girth at least g and minimum degree exactly D with nonunimodal ordinary domination polynomial and maximum degree <=(a_*/2+epsilon)2^D. There also exist such graphs for the total-domination polynomial with maximum degree <=(a_*/4+epsilon)2^D.

Thus the author-level high-girth lower constants improve from 5.5 and 2.75 in [one-rare-class pressure](explicit-high-girth-pressure-agent21.md) to 2.93479301... and 1.46739651..., respectively (additive losses 1.55325876... and .55325876... in D-log_2(maxdegree)). These decimals are illustrative, not premises. All existence and inequalities below are analytic. The upper correction +2 loglog remains open; this is not a new original solution. We use the previous independent-clause pressure architecture, with a different two-rare-class instability and an analytic symmetry-breaking argument that makes the total size phases distinct.

## 1. Exact two-cycle threshold

Write phi(x)=log 2+x log x+(1-x)log(1-x), continuously on [0,1], and L(t)=1/(1+exp(t)). Consider
    f_a(x,z)=phi(x)+phi(z)+a*x*z, a>0.
No minimizer is on the boundary, since the one-sided entropy derivative diverges there whereas the interaction derivative is bounded. Stationarity gives x=L(a z), z=L(a x). Put T(x)=L(a x); its unique fixed point q lies in (0,1/2), and if U=a q then a=U(1+exp(U)). The symmetric stationary point has negative Hessian eigenvalue iff a q(1-q)>1, equivalent to U>1+w. Thus for a>a_* the symmetric point is not a local minimum.

There are exactly two other stationary points (u,v),(v,u), u<q<v, and both are nondegenerate minima. Here is a proof of the required global count, not just a local bifurcation. For a smooth map h with h' nonzero, its Schwarzian S(h)=h'''/h'-(3/2)(h''/h')^2 satisfies S(h o k)=(S(h) o k)(k')^2+S(k), by differentiation. Since L(a x) is a fractional-linear transform of exp(a x), S(T)=-a^2/2 (also by direct differentiation). Hence G=T o T is increasing with S(G)<0; (1/sqrt(G'))''=-(1/2) S(G)/sqrt(G')>0. A strictly convex function takes the value 1 at at most two points. Thus G'=1 has at most two roots and G(x)=x at most three by Rolle. But G(0)>0, G(1)<1, and G'(q)=(a q(1-q))^2>1. The intermediate value theorem supplies one root on each side of q; these are all three. At the outer roots G'<1: the crossing signs give G'<=1, and equality would give three distinct points of G'=1 including the two Rolle points between consecutive fixed points. The outer Hessian has positive diagonal entries and determinant positive exactly when a^2 u(1-u)v(1-v)=G'(u)<1. Both are therefore strict minima, the only global minima by compactness, symmetry and boundary exclusion. The functions u(a),v(a) are real analytic for all a>a_* by the implicit function theorem and uniqueness of the ordered pair.

## 2. An analytic asymmetry with different interaction energies

Define the positive analytic function
    R(a)=[phi(u(a))-phi(v(a))]/[v(a)-u(a)].
The quotient R(a)/a is not constant on any open subinterval of (a_*,infinity). Indeed q(a)->0 as a->infinity, so u(a)->0. For fixed 0<x<1/2, T(T(x))->1/2>x; eventually x>q(a), and the sign of G(x)-x then forces x<v(a). Thus v(a)->1/2 and R(a)->2 log 2, whereas R(a)>0 everywhere (phi strictly decreases on (0,1/2)). The quotient tends to zero, and real analyticity and the identity theorem give the claim.

In particular arbitrarily close above a_* we can choose a satisfying
    R(a)-a R'(a) != 0.                                    (1)
Fix such a, and write u,v for its two outer roots. This argument avoids any numerical root or derivative test.

For small c>=0, eta>=0 and b near R(a)>0, consider the pressure
    F_b(x,z,y)=y^2/2+c[(1+eta)phi(x)+phi(z)
                      +exp(-y)(a*x*z+eta*b*x)].
For c>0 and fixed x,z, its unique y minimizer satisfies
    y exp(y)=c P,  P=a*x*z+eta*b*x>=0.
It lies in [0,c max P]. Dividing the reduced pressure by c gives an analytic extension at c=0 in neighborhoods of the two interior minima: use y/c=exp(-y)P and y^2/(2c)=c(exp(-y)P)^2/2. Uniform convergence on the compact square to f_a holds as (c,eta)->(0,0), uniformly for bounded b. The two nondegenerate minima therefore extend analytically in the parameters (allow a signed open neighborhood for IFT locally). All global minima are on these two branches for small parameters: the base has a positive gap on the compact complement of neighborhoods of its two minima, and the IFT gives a unique interior stationary point near each. Their reduced heights have difference H(c,eta,b), first branch (u,v) minus second (v,u). At eta=0 the branches are exchanged by x,z symmetry for every small c, so H is divisible by eta analytically. At (c,eta)=(0,0) its quotient is
    H/eta=phi(u)-phi(v)+b(u-v)=(u-v)(b-R(a)).
The b derivative is u-v !=0. The IFT gives a positive b_*(c,eta) near R(a) making the two global minima exactly equal.

We show that at this coexistence the y coordinates are different for sufficiently small positive c,eta. First take c=0 and insert a common interaction multiplier t near 1 in the reduced pressure:
    (1+eta)phi(x)+phi(z)+t(a*x*z+eta*b*x).
At eta=0 the two minima use u(ta),v(ta). The first eta derivative of their height difference is, by stationarity,
    (u(ta)-v(ta))(t*b-R(ta)).
Its t derivative at t=1, b=R(a), is (u-v)(R(a)-a R'(a)) !=0 by (1). By equality of mixed derivatives and the envelope identity, this is precisely the eta derivative of the difference of P between the two branches at c=0. Substituting b_*(c,eta) does not change this derivative at (0,0), since b occurs only in eta*b. For c>0 the difference of y/c is the difference of exp(-y)P; analytically extended to c=0 this is the same P difference. It vanishes identically at eta=0 by symmetry. Its eta derivative at c=0 is nonzero as just established, so for some sufficiently small fixed c>0 the eta derivative remains nonzero, and for all sufficiently small fixed eta>0 the y values at coexistence differ.

Fix such c,eta, small enough for the degree bounds in section 3. By continuity and the nonzero derivative of H/eta with respect to b, there are b_-<b_*<b_+, both positive, such that at the endpoints opposite branches are uniquely globally minimizing. Moreover one can choose l<h with one entire minimizing branch having y<l and the other y>h throughout [b_-,b_+]. There is a uniform strictly positive pressure gap on l<=y<=h. These claims follow by choosing small neighborhoods of the two distinct y values at coexistence, continuity of the branches, and compactness (the pressure is uniformly coercive in y). At each endpoint there is a uniform positive gap on the opposite phase and the intervening band, including tails. This establishes all needed phase claims without numerical certificates or an assumption that a symmetric split implies a size gap.

## 3. Random high-girth incidence graph with the claimed degree

Let theta=1/2 for ordinary domination and theta=1 for total domination; the soft weight is lambda=1-theta. Fix g>=5. Take D large, N=ceil((2^D)^(10+4g)), K=N/D^2, and disjoint variable classes A1,A2,B of sizes floor(c(1+eta)K), floor(cK), and the remaining N minus these. Independently sample
    m=ceil(c*a*K*2^D/(4*theta))
labelled clauses, each one uniformly random A1 vertex, one uniformly random A2 vertex, and D-2 uniformly random distinct B vertices. Sample an independent list of
    j_+=ceil(c*eta*b_+*K*2^D/(2*theta))
single-rare clauses, each one uniform A1 and D-1 distinct uniform B. For each integer prefix j between the approximations to b_- and b_+, set b_j=2*theta*j/(c*eta*K*2^D). Rounding changes b_j by o(1), so all strict phase claims persist.

The degrees of A1 variables in the full list have mean [(a/4+eta*b_+/2)/(theta*(1+eta))+o(1)]2^D; A2 mean [a/(4*theta)+o(1)]2^D; B mean Theta(2^D/D). Pair clauses alone give all variables mean at least a positive constant times 2^D/D. Chernoff with relative tolerance 1/D and a union bound over N=exp(O_g(D)) give simultaneous degree concentration for pair and full single lists, with probability 1-o(1). Since a can be chosen arbitrarily close above a_* and eta arbitrarily small, with b_+ bounded, these means give the desired maximum <=(a_*/(4*theta)+epsilon)2^D, for all prefixes. Each clause vertex has degree D.

For clarity we include the graph-cleanup proof. Put M=m+j_+=O(N2^D/D^2). Any bounded incidence pattern on v distinct variables and s distinct labelled clause occurrences requiring p distinct incidences has expected embedding count
    O_g(N^(v+s-p) (2^D)^s poly_g(D)).
Indeed there are at most N^v M^s choices and probability at most (O(D^2/N))^p for a prescribed incidence pattern, using falling factorials for each class and independence across clauses. Incompatible repeated rare-class requests have probability zero. Short cycles (<g) have v+s=p, s<=g; their total expectation O_g((2^D)^g poly(D)) is o(sqrt N). Two distinct short cycles with intersecting unions of clause neighborhoods give a connected pattern with cycle rank at least two, s<=2g, v+s-p<=-1 (join through the shared variable if necessary). The expected number of these finitely many pattern types is O_g(N^-1 (2^D)^(2g) poly(D))=o(1). Thus with probability 1-o(1) there are <=sqrt N short cycles, and their clause-neighborhood unions are pairwise disjoint. Delete one clause on each such cycle of the full graph, retaining the same deletion list at all prefixes. Every variable loses at most one incidence, all retained clauses have D distinct neighbors, no short cycles or duplicate neighborhoods survive.

Connectivity holds simultaneously. For a variable cut with smaller side of size k<=N/2, write x,z,p for its fractions in A1,A2,B. A pair clause contains independent uniformly sampled A1,A2 and a designated uniform B vertex. Its crossing probability is at least max(x+p-2xp,z+p-2zp). If p<=1/4 this is >=p+max(x,z)/2>=k/(2N); if p>1/4 then p<=N/(2|B|)<3/5 and the crossing probability is at least min(p,1-p)>=1/4>=k/(2N). A weaker k/(4N) bound suffices. The count of crossing pair clauses dominates Bin(m,k/(4N)). Chernoff and sum_{k>=1} N^k exp(-Omega(k*2^D/D^2))=o(1) show every such cut has >k crossing pair clauses. Disjoint deletion neighborhoods remove at most k crossing clauses. Thus pair clauses retained connect all variables and their incidence graph, and adding any single-rare clauses preserves connectivity. All variables retain degrees much larger than D, so min degree is exactly D.

## 4. Annealed pressure and concentration, including adaptive deletion

For a variable subset X write x,z for the unselected fractions in A1,A2, and y=-D log(2q_B), where q_B is the unselected fraction in B (y=+infinity at q_B=0). Let W(X)=lambda^F(X), where F counts unhit clauses, with 0^0=1. The normalized measure is well-defined (all variables selected has positive weight).

Uniformly on compact y intervals and x,z in [0,1], entropy bounds for binomial coefficients and Taylor expansion around q_B=1/2 yield
    log(number of selections at a feasible count triple)
      =N log 2-K[c(1+eta)phi(x)+c phi(z)+y^2/2]+o(K).
A random pair clause is unhit with probability
    x*z*binom(q_B |B|,D-2)/binom(|B|,D-2)
      =(4*x*z*exp(-y)+o(1))*2^-D,
and a single-rare clause with probability
    x*binom(q_B |B|,D-1)/binom(|B|,D-1)
      =(2*x*exp(-y)+o(1))*2^-D.
The errors are uniform (falling-factorial correction O(D^2/|B|) for compact y); zero rare counts are exact. Independence of clauses gives the product of (1-theta*p) for the expected weight. Using log(1-theta*p)=-theta*p+O(p^2) and M=O(K2^D), the log expected aggregate count weight equals
    N log 2-K F_{b_j}(x,z,y)+o(K)
uniformly over prefixes and count triples on compact y. For large |y|, the B entropy alone loses at least 2|B|(q_B-1/2)^2 >= K Y^2/3 for |y|>=Y, fixed Y and large D, by monotonicity on each side. All weights <=1. There are at most (N+1)^3 count triples, log count o(K); grid meshes approximate any fixed x,z,y, and all pressures have bounded minima on this compact parameter family. Thus
    log E Z_j=N log 2-K min F_{b_j}+o(K)
uniformly, where Z_j=sum_X W(X), before deletion.

Here are the concentration details needed to lower-bound actual Z_j. For any deterministic other clauses the unhit indicator of a D-clause is decreasing, and W(X) is increasing in X. Harris's product-measure inequality bounds its normalized unhit probability by 2^-D. Hence adding one clause multiplies Z by a factor in [1-theta*2^-D,1]; replacing one independent clause changes log Z by at most d_D=-log(1-theta*2^-D)<=2*2^-D. Conditional Hoeffding for the Doob martingale gives
    0<=log E Z-E log Z<=M d_D^2/8,
    P(|log Z-E log Z|>=u)<=2 exp(-2u^2/(M d_D^2)).
Choose u=K/D. The first loss is o(K) and the failure probability is exp(-Omega(K2^D/D^2)), so the lower bound log Z_j>=N log 2-K min F_{b_j}-o(K) holds simultaneously at all exp(O_g(D)) prefixes with probability 1-o(1). Deletion only increases Z.

For the matching restricted upper bound after deletion, apply Markov to each count triple and prefix before deletion, using the soft weight for theta=1/2, and proxy lambda_D=1/D for the hard case theta=1. The latter has the same limiting pressure since 1-lambda_D->1. With probability 1-o(1) all aggregate weights are <= their expectations times exp(K/D): the union bound uses at most (M+1)(N+1)^3 events. Deleting <=sqrt N clauses increases soft weights by at most 2^sqrt N. Any post-deletion hard-valid X has at most sqrt N originally unhit clauses, so its indicator is at most D^sqrt N times its original proxy weight. These penalties have log o(K). This explicitly handles assignments newly made hard-valid by deletion. Thus the annealed upper exponent holds for post-deletion restricted weights; tails use the direct entropy estimate. Any closed region with uniform positive pressure gap has probability exp(-Omega(K)) after normalization. All the graph and pressure events hold jointly, so fix one outcome with all these properties.

## 5. Discrete balance and strict rank valley

Throughout the prefix interval the band l<=y<=h has exponentially small probability. At the two endpoints opposite phases have mass 1-o(1). Adding a surviving single-rare clause multiplies the measure by 1-theta*1_unhit; Harris gives old unhit probability <=2^-D, so the probability of any event changes by at most 2^-D/(1-2^-D). Deleted steps do nothing. Consequently some prefix has both phase probabilities 1/2+o(1), irrespective of which phase occurs first (take the first crossing of 1/2).

Let V=|X|. On y<=l,
    V<=N-|B| exp(-l/D)/2,
and on y>=h,
    V>=|B|(1-exp(-h/D)/2).
The latter minus the former is ((h-l)/2+o(1))N/D, because both rare classes have size O(N/D^2). Write v_l,v_h for the bounds, and choose a fixed kappa>0 sufficiently small compared with h-l.

Let E be the number of retained clause vertices. For ordinary domination, initially enforce domination of clause vertices only. Conditioned on X, F(X) unhit clauses must be selected and the other E-F(X) are independent fair bits. Summing over these choices gives exactly the soft variable law. Its probability F(X)>kappa N/D is <=2^N 2^(-kappa N/D)/Z=exp(-Omega(N/D)), since log Z>=N log 2-O(K). Hence the conditional mean of selected clause count differs from E/2 by <=kappa N/(2D) except with exponentially small probability, and its conditional variance is <=E/4. Chebyshev at tolerance kappa N/(2D) gives failure O(E D^2/N^2)=o(1/D). Each variable has degree Omega(2^D/D); conditioned on X, if it is not already dominated by itself, the probability of no selected clause neighbor is zero if any is forced, otherwise <=2^(-Omega(2^D/D)). Union over N variables is o(1/D). Enforcing variable domination as well therefore changes the relaxed rank law by o(1/D) in total variation.

For total domination, the choices in the two bipartite parts are independent under the uniform valid law, because each part must hit the neighborhoods of the other. The variable choice is exactly the hard law; the clause choice is fair bits conditioned on hitting every variable neighborhood. The same degree union bound changes the clause law by o(1/D) in TV, and Chebyshev gives selected clause count within kappa N/D of E/2 except with probability o(1/D).

In either case, two disjoint rank intervals of length O(N) ending at E/2+v_l+kappa N/D and beginning at E/2+v_h-kappa N/D have mass 1/2+o(1) each (outer endpoints can be E/2-N and E/2+2N). An intervening integer rank interval of length Omega(N/D) has mass o(1/D). By averaging there are ordered ranks i<j<k with normalized coefficients at i and k Omega(1/N) and at j o(1/N). This strict valley proves nonunimodality of the actual graph polynomial. All estimates were for fixed parameters and every sufficiently large integer D. The maximum degree in section 3 is at most (a_*/(4 theta)+epsilon)2^D, as asserted.

## 6. Scope and frontier

The construction uses a two-rare-class bilinear entropy instability, analytic global two-cycle count, and a coexistence perturbation that produces different BULK densities, not just swapped rare-class counts. The threshold a_* is exact for the unperturbed bilinear pressure, but no universal optimality claim is made for all high-girth graphs or more general rare-class interaction types. The earlier one-class rational certificate and concentration proof remain valid; this theorem strictly strengthens its numerical constants. The sharp leading coefficient original has already been counted; independent review and external priority of this companion are pending. The high-girth upper correction +2 loglog and the optimal additive constant remain open.
