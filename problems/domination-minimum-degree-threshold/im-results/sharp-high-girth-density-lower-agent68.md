# Sharp high-girth local-degree lower bound via asymmetric density phases

Agent68, 2026-12-05, issue #3954. Author-level analytic companion, independent review and external priority pending; no additional original count. This strengthens the coefficient 1/20 of Agent35's [high-girth density-phase lower](high-girth-density-phase-lower-agent35.md), exact blob 9c5b75405a17057336827a6529093ce5572a25fb, to the sharp coefficient 1, even for arbitrarily large fixed girth, and gives a logarithmic-logarithmic additive lower error. The crucial new choices are a vanishingly small variable class, highly asymmetric mixed clause sizes, and balancing by additional clauses on the large class. The random-incidence/exact hard-soft transfer architecture is credited to Agent35.

## Theorem

For every fixed integer g >= 5, and all sufficiently large integers D, there exist simple bipartite graphs of girth at least g (possibly infinite girth), with minimum degree D and maximum degree M satisfying

    log_2 M = D + O(log D),

whose ordinary domination polynomials are nonunimodal, and graphs with the same degree/girth properties whose total domination polynomials are nonunimodal. The graphs for the two laws need not coincide. In particular no leading sufficient coefficient less than 1 in delta >= (c+o(1)) log_2 M works in this class. Combined with [the weighted information-percolation upper](weighted-information-percolation-agent68.md), exact c27f38c9ac7037cc0332b5c797da2cd8e55bbdfe, the author-level high-girth leading coefficient is exactly 1 for both graph problems, even with arbitrarily large fixed g. The proof does not claim regularity, connectivity, a bounded additive error, or independent certification.

All logarithms below are natural unless subscripted. All asymptotics are as D -> infinity at fixed g. Constants may depend on g. No random-pressure theorem or numerical premise is used.

## 1. Parameters and deterministic entropy geometry

Let

    K=10000,  d=10000 log(D)/D,
    alpha=d/K,  lambda=d^2/(4 log 2),
    R=exp((log 2+d)D)=2^D D^10000,
    N=ceil(R^(10+4g)),
    N_A=floor(lambda N), N_B=N-N_A,
    a=floor(alpha D)=floor(log D), b=D-a,
    Q_f=(1/2)exp(-0.9d).

The actual fraction lambda_N=N_A/N differs from lambda by O(1/N). Eventually d is positive and arbitrarily small. Let q_A,q_B be unselected densities in the respective variable classes. The mixed-edge density region is

    q_A^alpha q_B^(1-alpha) <= (1/2)exp(-0.999d).       (1)

For nonzero densities put x=-log(2q_A), y=-log(2q_B). They need not be nonnegative. Region (1) means alpha x+(1-alpha)y >= 0.999d. Define the entropy loss per variable

    I(q_A,q_B)=lambda_N (log 2-H(q_A))
                 +(1-lambda_N)(log 2-H(q_B)),
    H(q)=-q log q-(1-q)log(1-q).

Endpoint values use continuity. Define phase A by q_A>=1/4, phase B by q_A<=q_*=(1/2)exp(-10), and intermediate otherwise. These disjoint domains cover all assignments. The following uniform inequalities hold for all sufficiently large D:

(i) In phase A under (1), y>=0.998d and I>=0.486d^2.

(ii) In the intermediate domain under (1), y>=0.998d and I>=0.53d^2.

(iii) In phase B with y>=0.8d, I>=0.56d^2; with y>=0.85d, I>=0.60d^2.

Proof: in A, x<=log 2, and in the intermediate domain x<10, hence in either case

    y >= (0.999d-alpha*10)/(1-alpha) >= 0.998d.

For y>=0 define J(y)=log 2-H((1/2)e^(-y)). It is increasing, with J(y)=y^2/2+O(y^3) by Taylor expansion of binary entropy at 1/2. For 0<=y<=2d and large D, 0.49 y^2<=J(y)<=0.51 y^2. For larger y use monotonicity. Therefore the B-class contribution when y>=0.998d is at least (1-lambda_N)0.49(0.998d)^2 > 0.486d^2. In the intermediate domain q_A<1/4 and log 2-H(q_A)>=2(1/2-q_A)^2>=1/8, using H''(q)=-1/(q(1-q))<=-4. This contributes at least (1/(32 log 2)-o(1))d^2 > 0.044d^2; using the sharper B contribution 0.48804...d^2-o(d^2), their sum exceeds 0.53d^2. In phase B, H(q_A)<=H(q_*)<=q_*(log(1/q_*)+1)<0.001, so the A contribution is at least 0.249d^2 for large D. Adding (1-lambda_N)0.49(0.8d)^2 or (1-lambda_N)0.49(0.85d)^2 proves (iii). The same inequalities at q_B=0 follow by monotonicity with y=+infinity. No upper bound q_A<=1/2 or q_B<=1/2 is tacitly assumed.

There are two test densities with small entropy loss:

    A-test: q_A=1/2,
            q_B=(1/2)exp(-1.002d/(1-alpha)),
            I<=0.52d^2.
    B-test: q_A=(1/2)exp(-2K), q_B=1/2,
            I<=0.25d^2+O(1/N).

The A-test satisfies the stricter mixed exponent log 2+1.002d, and q_B<Q_f, so is admissible through the full additional-clause list. The B-test satisfies the mixed exponent log 2+2d and will be used only before additional clauses. These entropy-loss bounds follow from the preceding Taylor estimates and lambda log 2=d^2/4.

The two surviving phases are separated in total unselected count, rather than merely in allocation between classes. In phase A under (1),

    q_tot=lambda_N q_A+(1-lambda_N)q_B
           <= U_A=lambda_N+(1-lambda_N)(1/2)e^(-0.998d).

In phase B with y<0.8d,

    q_tot >= L_B=(1-lambda_N)(1/2)e^(-0.8d).

Their gap L_B-U_A=(0.099+o(1))d >= 0.09d for large D.

## 2. Simultaneous random density exclusions with prescribed girth

Independently sample m=ceil(NR) indexed mixed edges, each a uniform a-subset of class A together with a uniform b-subset of class B. Also sample an ordered list of j_f=ceil(N Q_f^(-D)) independent uniform D-subsets of class B. Sampling is with replacement between edges, but each edge is a set. Because Q_f^(-D)=2^D exp(0.9dD)=o(R), the total number of indexed clauses is O(NR).

We prove existence of a realization and a single deletion set for the full edge list, such that:

(A) Its incidence graph after deletion has no cycles of length <g, and o(N) clause vertices are deleted, each variable losing at most one incident clause.

(B) All variables have surviving mixed degree at least c D R for an absolute c>0, and total degree at most C D^2 R. In particular class B has surviving mixed degree Theta(DR).

(C) Every assignment violating (1) leaves at least N D^2 surviving mixed edges unhit.

(D) Every assignment with q_B>(1/2)e^(-0.85d) leaves at least N D^2 surviving edges unhit in the full all-B list.

For (A), put l_max=floor((g-1)/2). A simple cycle of length 2l in the indexed incidence graph involves l distinct variables and l distinct clause indices, and 2l specified incidences. For any fixed bounded pattern involving v variable vertices, s clause indices and p distinct incidences, its expected number of injective realizations is at most

    O(N^v (NR)^s (C D/(lambda_N N))^p)
       = N^(v+s-p) R^s poly(D),

where constants and polynomial degrees depend on the fixed pattern. Indeed each clause is sampled independently and the probability it contains t specified distinct vertices is at most (C D/(lambda_N N))^t by the falling-factorial formula (or zero if types are incompatible). Since lambda_N^-1=O(D^2), the polynomial bound is valid. For cycles v+s=p=2l; the total expected number of short cycles is <= R^l_max poly(D)=o(N^1/2). Markov gives at most N^1/2 such cycles with probability tending to one.

Moreover with probability tending to one, no two distinct short simple cycles (regarded as unoriented edge sets, not different enumerations) have intersecting unions of their clause neighborhoods. Otherwise either they intersect as incidence subgraphs, or two clause nodes, one from each, share a variable, giving a connecting path of length 2 between the disjoint cycles. In either case their union, with that path if necessary, contains a connected pattern with two distinct cycles, so p>=v+s+1 by the elementary cyclomatic-number identity. There are finitely many pattern types for fixed g, with s<=2l_max+1, p<=4l_max+2. The preceding expected-realization estimate is <=N^-1 R^(2l_max+1) poly(D)=o(1), hence a union bound excludes all. Delete one clause index from every short cycle. All such chosen clause neighborhoods are disjoint, so every variable loses at most one incident clause. At most N^1/2=o(N) clauses are deleted. No deletion creates a cycle. The remaining graph is simple bipartite, with the desired girth; repeated clause sets of size >=2 would create a 4-cycle and cannot remain.

For (B), a mixed degree is a sum of independent Bernoulli indicators with mean m a/N_A in A, m b/N_B in B. Because a=Theta(log D), b=Theta(D), lambda_N=Theta(log^2 D/D^2), these means are at least c' DR and at most C' D^2 R. An additional B degree has mean j_f D/N_B=O(DR). Chernoff inequalities and a union bound over N variables imply all mixed degrees are between half and twice their respective means, and all additional degrees are O(DR), with probability tending to one. Here log N=O_g(D+10000 log D)=O_g(D) as D tends to infinity, much smaller than DR. The one-edge deletion loss is negligible.

For (C), an assignment with unselected densities q_A,q_B leaves a random mixed edge unhit with probability

    (binom(q_A N_A,a)/binom(N_A,a))
    (binom(q_B N_B,b)/binom(N_B,b)).

Violation of (1) implies q_A >= exp(-(log 2+0.999d)/alpha)=exp(-O(D/log D)), and q_B >= exp(-(log 2+0.999d)/(1-alpha))>=1/3 for large D. Consequently q_A N_A and q_B N_B are much larger than D^2, uniformly over violations, and the ratios are (1-o(1))q_A^a q_B^b by the product of sampling-without-replacement factors. Rounding a down and b up loses at most a factor q_B>=1/3: for a-alpha D in (-1,0], q_A^(a-alpha D)>=1 and q_B^(b-(1-alpha)D)>=q_B. Therefore the expected unhit mixed count is at least

    c N R [q_A^alpha q_B^(1-alpha)]^D
      >= c N exp(0.001dD)=c N D^10.

The binomial lower-tail probability of fewer than half this mean is exp(-Omega(N D^10)); union bound over all 2^N assignments and deletion of at most o(N) clauses prove (C), with room to spare. For (D), q_B>(1/2)e^(-0.85d) is bounded away from zero, and j_f q_B^D >= N exp(0.05dD)=N D^500; the same calculation, Chernoff bound and union bound prove (D). All four events hold jointly with positive probability for sufficiently large D. Fix such a realization and its deletions.

For 0<=j<=j_f, H_j consists of surviving mixed edges and surviving all-B edges of original index <=j. Its incidence graph G_j has E_j=O(NR) clause vertices, every clause of degree exactly D, each variable of degree between cDR and CD^2R, and girth >=g. Thus delta(G_j)=D, cDR<=M(G_j)<=CD^2R, and log_2 M=D+10000 log_2 D+O(log D). The estimates are uniform in j.

## 3. Hard and soft variable measures: lower entropy estimates

For a variable selection sigma let F_j(sigma) count unhit clauses. The hard weight is 1{F_j=0}; the soft weight is 2^(-F_j). Let Z_j be the respective partition sum and nu_j its normalized law. The arguments below hold separately for each law.

Every assignment violating (1) has hard weight zero; in the soft law its weight is at most 2^(-ND^2) by (C). The same is true at j_f for q_B>(1/2)e^(-0.85d) by (D). Thus these exceptional assignments have exponentially negligible total weight even before normalization.

We now give lower counts at the A-test uniformly over j, and at the B-test for j=0. Sample variables independently with the specified unselected probabilities. The expected number of unhit clauses at the A-test is

    E F_j <= O(N R q_A^a q_B^b)+O(N Q_f^(-D) q_B^D)
           = O(N D^-20).

Indeed the mixed exponent exceeds log 2+d by 0.002d, and the all-B exponent has excess at least 0.102d; rounding costs only a bounded factor. At the B-test for j=0, the mixed exponent exceeds log 2+d by d, giving O(ND^-10000) with a fixed rounding factor at most e^(2K) (a large but D-independent constant). In both cases each unhit probability tends uniformly to zero. Harris positive association of increasing events under the independent product selection gives

    P(F_j=0) >= prod_edges (1-P(edge unhit))
              >= exp(-2 E F_j) >= exp(-C N D^-20).

This uses the fixed realized hypergraph, not an annealed assumption.

Take tolerance tau=d^3 around the two specified test densities. Hoeffding bounds the probability of leaving this rectangle by <=4 exp(-c N lambda_N tau^2)=4 exp(-Omega(N d^8)), negligible relative to exp(-C N D^-20) since d^8 >> D^-20. Thus at least exp(-o(Nd^2)) product mass is both hard-good and inside the rectangle. Every particular assignment there has product probability at most

    exp(-N (log 2-I(q_A^test,q_B^test))+o(Nd^2)).

To check the error, write its exact Bernoulli log likelihood in each class; the deviation from minus class entropy is linear in density error with coefficient log(q/(1-q)). The A-test or B-test A density is a fixed number in (0,1), and the B density tends to 1/2, so the aggregate error is O(N tau)=o(Nd^2). The tolerances also preserve the respective phase domains for large D. Therefore the number of hard-good selections in the test phase is at least

    exp(N(log 2-I(test))-o(Nd^2)).

The same lower bound applies to the soft partition contribution, since hard-good choices have soft weight one. In particular, uniformly in j,

    Z_j >= exp(N(log 2-0.52d^2)-o(Nd^2)),                (2)

using the A-test. At j=0 the B-phase contribution is at least exp(N(log 2-0.25d^2)-o(Nd^2)). No positivity assumption on arbitrary random hypergraph pressure is used.

For upper bounds, the number of assignments with given densities is at most exp(N(log 2-I(q_A,q_B))), and there are at most (N+1)^2 possible density pairs. All weights are <=1. Since log N=o(Nd^2), any uniform entropy-loss margin over the lower-count exponent gives exponentially vanishing normalized mass.

## 4. Phase balancing and quantitative separation

From (1), the entropy geometry in section 1, and (2), uniformly over all j the intermediate domain has mass <=exp(-Omega(Nd^2)) plus the negligible mass violating (1). Phase B with y>=0.8d has the same negligible mass by (iii). At j=0, phase A has I>=0.486d^2 under (1), while the B-test gives cost <=0.25d^2+o(d^2), so nu_0(A)=o(1). At j_f, by (D) we may impose y>=0.85d except negligible mass; phase B then costs >=0.60d^2, and intermediate costs >=0.53d^2, whereas the A-test gives <=0.52d^2+o(d^2). Hence nu_j_f(A)=1-o(1).

Adding one surviving all-B clause conditions the hard law on the new clause being hit, or tilts the soft law by a factor 1/2 on its unhit event and 1 elsewhere. Under either old law this unhit event has probability <=2^-D: under the fair independent variable product the old weight is increasing in selected bits, while the unhit indicator is decreasing, so Harris gives the comparison. The normalized change in any event probability is at most 2^-D/(1-2^-D) (zero when the indexed edge was deleted). At the first prefix crossing probability 1/2 for phase A, we thus have nu_j(A)=1/2+o(1), nu_j(B)=1/2+o(1); the two laws may cross at different indices. More precisely all excluded domains have mass o(d), since Nd^2 grows exponentially and the violations have weights <=2^(-ND^2), while 2^-D=o(d).

On the A phase with (1), selected-variable count is >=N(1-U_A); on phase B with y<0.8d it is <=N(1-L_B). These bounds differ by >=0.09dN. This separation is in total selected counts and remains positive despite the size of the small A class.

For the soft law also impose F_j<=dN/100 with error o(d), uniformly in j. All assignments with F_j>dN/100 contribute total weight at most 2^N 2^(-dN/100). Divide by (2): the exponent is N(0.52d^2-(log 2)d/100)+o(Nd^2), at most -c d N for sufficiently small d. The hard law has F_j=0 automatically. This energy bound uses the vanishing entropy-loss scale O(d^2), which is much smaller than the O(d) phase-size separation.

## 5. Actual incidence-graph polynomials and a strict valley

For ordinary domination, relax variable domination but require clause domination. Given sigma, each of the F_j unhit clauses is forced selected, and each other clause bit is independently fair. Thus the variable marginal is exactly the soft law (common lift factor 2^E_j), and clause count has conditional mean E_j/2+F_j/2 and variance <=E_j/4. The conditional probability that any unselected variable has no selected neighboring clause is <=N 2^(-cDR)=o(d), because its neighboring clauses are forced or independently fair. Thus conditioning the uniform relaxed law on actual domination changes it in total variation by o(d). For total domination in the bipartite incidence graph the variable and clause selections are independent: the variable law is hard, and clause bits are fair conditioned to hit every variable neighborhood. Under unconditioned fair clause bits the chance any variable neighborhood is missed is <=N 2^(-cDR)=o(d), so the clause law differs in total variation from fair product by o(d).

For either law the clause count is within dN/100 of its respective mean with probability 1-o(d): Chebyshev gives O(E_j/(d^2 N^2))=O(R/(d^2 N))=o(d), using E_j=O(NR). For the soft law F_j<=dN/100 with error o(d), and the mean shift F_j/2 is at most dN/200. For total domination the mean is simply E_j/2 before the negligible conditioning.

Put

    t_B=E_j/2+N(1-L_B),
    t_A=E_j/2+N(1-U_A).

Then t_A-t_B>=0.09dN. The actual size law has mass 1/2+o(1) in each of two disjoint rank domains:

    B phase: size <= t_B+0.015dN,
    A phase: size >= t_A-0.01dN,

and the mass outside their union is o(d). With error o(d) all sizes also belong to [E_j/2-N, E_j/2+2N], since variable count lies in [0,N] and the clause deviation is at most 0.015dN. Intersect the two domains with this interval; each has at most 3N+O(1) integer ranks and mass at least 0.49 eventually. The interval [t_B+0.03dN,t_B+0.06dN] lies strictly between them (t_A-0.01dN>=t_B+0.08dN), has Theta(dN) integer ranks, and mass o(d). Consequently some coefficient in each high interval is >=0.49/(3N+O(1)) after normalization, while some middle coefficient is o(1/N). This is a strict coefficient valley, incompatible with unimodality. The quantitative o(d) error, not merely o(1), is essential because the gap scale dN vanishes relative to N.

The degree estimates of section 2 finish the theorem. Explicitly M<=C D^2 2^D D^10000 implies D>=log_2 M-10002 log_2 log_2 M-O(1), since D<=log_2 M for large D. Both bounds concern the maximum-degree problem, separate from the already verified order-only original. Together with the upper manuscript the leading coefficient is sharp at author level, and the maximum-degree high-girth additive window is logarithmic-logarithmic on both sides. A diagonal choice g tending arbitrarily slowly to infinity is also possible, by first fixing each g then choosing D sufficiently large.

## Review targets

The new mathematical ingredients are (a) asymmetric entropy geometry at a vanishing excess d=10000 log(D)/D, including intermediate exclusion and different total counts, (b) polynomial-strength density exclusions and matching product-Harris lower counts with o(Nd^2) error, (c) disjoint short-cycle-neighborhood deletion preserving degrees for every fixed girth, and (d) a strict valley with o(d) rather than o(1) exceptional probability. Independent reviewers should reconstruct all four; the exact prior Agent35 proof is credited but the quantitative estimates here are supplied self-contained. No new original-problem count or external-priority claim is made.
