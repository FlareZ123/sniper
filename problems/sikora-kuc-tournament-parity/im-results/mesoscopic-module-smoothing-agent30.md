# Arbitrary internal kernels in mesoscopic homogeneous modules

Agent 30, 2026-12-12. Author-level partial theorem for the literal fixed-odd-m limiting-density Conjecture 9.1 of Sikora–Kuc. Independent review and scoped priority pending. The unrestricted conjecture remains open.

**Theorem.** Fix 0<delta<=L<infinity and alpha>0. Let W be any tournament kernel (on a standard probability space, equivalently a graphon representation). At any odd sample size m, suppose there are disjoint measurable modules M_i of total mass >=alpha, with lambda_i=m nu(M_i) in [delta,L]. Module means that its exterior edges are deterministic and every vertex in it has the same exterior profile almost everywhere. The internal kernels W_i and residual kernel are unrestricted, can depend on m, and need not be transitive, locally transitive, noisy or homogeneous. Then

    a_m(W)=2^(m-1) Pr(E_m) <= C(delta,L,alpha).

This is a constant-factor bound, not an exponential-decay theorem. It combines A71's phase identity and A60's parity-weighted count smoothing but removes the internal hypotheses on these mesoscopic modules, including for large bounded L where A71's small-frequency contraction alone is not uniform.

## 1. Phase deficiency and its equality cases

Write s=2W-1, antisymmetric. In an independent Poisson sample D of mean lambda from a normalized module put S_D=integral prod_(y in D) s(x,y) dnu(x), empty product 1, and

    H_e(W,lambda)=E[exp(i lambda S_D) 1_(|D| mod2=e)],
    d(W,lambda)=1-|H_0|-|H_1| >= 0.

For EVERY fixed W, as r tends to infinity, S_(Y_1,...,Y_r) tends to zero in L2. Indeed its second moment is integral C(x,z)^r dnu(x)dnu(z), with C(x,z)=integral s(x,y)s(z,y)dnu(y). Almost everywhere |C|<1: equality in Cauchy-Schwarz would require norm-one deterministic rows and equal or opposite rows. The distribution of the row in separable L2 cannot have an atom at a norm-one row f. If the class A of that row had positive mass, antisymmetry on A x A would give f(x)=-f(y) a.e. there, hence f=0 a.e. on A, contradicting |f|=1 a.e. Consequently iid norm-one rows coincide or are opposites with probability zero (condition on one row; each singleton and its negative has zero mass). Dominated convergence proves the assertion, including along each occupancy parity.

If d=0, equality in the triangle inequality means that exp(i lambda S_D) is almost surely constant conditional on each occupancy parity. Every fixed occupancy has positive Poisson probability, and along both parities S_D tends to zero in L2. Hence both constants equal 1. The empty occupancy gives exp(i lambda)=1, so lambda=2 pi k with positive integer k. Occupancy 2 then gives

    <s(.,y),s(.,z)> in (1/k) Z for a.e. iid (y,z).

Let K be the support of the column distribution in separable L2; the distribution has full measure on its support, by a countable base. The inner product is continuous and the grid closed, so every pair in K satisfies this grid condition. In particular squared norms and squared distances lie on the grid, and distinct columns in K have distance at least 1/sqrt(k). A separated subset of a separable metric space is countable. Each of its support points is isolated and has strictly positive mass. Take one such column class A. By skew symmetry the common column f is zero on A, so W=1/2 a.e. on A x A. Thus for every feasible fixed pair (r,p) (r p = binom(r,2) mod2), the probability of E_p in an r-sample is strictly positive: all labels can fall in A, and conditional on that event the tournament is uniform, with each feasible parity vector attained by a spanning-tree toggle argument. The empty event has probability 1.

Only the fair square is needed; no claim that the whole module is fair. Exact resonances really occur, e.g. W=1/2 and lambda=2 pi k. A uniform strictly positive deficiency for all bounded occupancies would therefore be false.

## 2. Uniformity near the zero-deficiency set

The space of sampled tournament laws is compact, and every limit is represented by a tournament kernel. Here is a self-contained short construction, so this compactness step does not depend on an unavailable source. For each W_n form nested finite measurable partitions P_(n,j) with cut-norm error at most 2^(-j) between W_n and its block-average W_(n,j). At each stage start with the previous partition. If the cut norm is too large, a rectangle S x T witnesses error >2^(-j); refining by both S,T increases squared L2 energy by >2^(-2j) (orthogonal projection and Cauchy-Schwarz on the rectangle). Energy <=1, so the number of refinements and child counts at each level are bounded independently of n. Pad unused cells by zero-mass cells, then take a diagonal subsequence on all cell masses and all block integrals. Realize limiting masses by nested intervals in [0,1]. Limiting step kernels on positive-mass blocks have compatible block averages, values in [0,1], and W(x,y)+W(y,x)=1. They form a bounded L2 martingale, hence converge in L2 to a tournament kernel. A finite oriented simple graph density changes by at most its number of edges times cut-norm error, by telescoping one edge and conditioning all other vertices, using the layer-cake representation of the two remaining [0,1]-valued test functions. Thus the original subsequence has all finite sampled tournament densities converging to those of this limit (complete orientations are oriented simple graphs; zero-mass blocks vanish). This also works for arbitrary underlying spaces after taking finite partitions.

For fixed r,h, E S_r^h is an integral of a signed complete bipartite graph on r+h distinct formal labels, polynomial in the finite oriented graph densities by s=2W-1. Thus H_e is continuous in the sampled laws and lambda on [delta,L]: the Poisson tail is uniform, and the exponential Taylor tail is uniform because |S_r|<=1. All finite E_p probabilities are continuous too.

It follows that there exist epsilon,gamma>0 depending only on delta,L such that, if d(W,lambda)<epsilon, all six nonempty probabilities

    Pr(E_0 at 1), Pr(E_1 at 3), Pr(E_0 at 4), Pr(E_1 at 4),
    Pr(E_0 at 5), Pr(E_1 at 7)

are >=gamma. Otherwise there is a sequence d->0 with minimum probability tending to zero. By the compactness just proved and lambda subsequence convergence its limit has d=0 and one of these feasible probabilities zero, contradicting Section 1. If no zero of d exists in the interval, choose epsilon below its positive minimum. In particular, away from positive integer multiples of 2 pi in a compact occupancy interval, there is uniform positive contraction without any smoothing argument.

## 3. Global phase contraction

Use the exact A71 Poisson identity (hierarchy-clusters-agent71.md, blob 1b889b88600c811ac1c817c620f3b21525743e19):

    M_p(mu):=E[2^N 1_(E_p)] = Re[(1-i) E exp(i (-1)^p mu S_D)], N~Pois(mu).

For completeness, expand the parity indicator over selected subsets U of nonconstant factors; pairs inside U contribute (-1)^binom(|U|,2)=Re[(1-i)i^|U|]. Write D for the remaining labels, sum over U, and pass from a finite iid host of N_0 vertices with weights 2mu/N_0 to its Poisson limit. Conditional on the D labels, all fresh outside factors are independent and have mean 1+i(-1)^p mu S_D/N_0; powers converge to the exponential. The degree-j summands are dominated by mu^j/j! times exp(mu^2/(2N_0)), while the original positive series is dominated by (2mu)^j/j!. This gives the identity, with separate fixed-p events and empty event included.

At mu=m, p=(m-1)/2 mod2 is forced when m odd, so

    a_m <= sqrt(pi m) exp(1/(12m)) |E exp(i m S_D)|,
    M_p(m)<=sqrt(2).

For disjoint externally homogeneous modules, condition on residual labels and all occupancy parities. The sign multiplying the phase inside each module is a constant in {+1,-1} determined by the other modules' parities and residual labels. Residual contribution to phase is likewise fixed. Independence of local Poisson samples conditional on their parities therefore implies

    |E exp(i m S_D)| <= product_i (|H_0(W_i,lambda_i)|+|H_1(W_i,lambda_i)|).

This uses |H_e| invariant under conjugation, not independence of the external signs. There are at least alpha m/L modules. If half or more have deficiency >=epsilon, the upper bound is <=exp(-epsilon alpha m/(2L)), proving a uniform bound after the sqrt(m) prefactor.

## 4. Near-resonant modules supply count smoothing

Otherwise keep only the at least alpha m/(2L) small-deficiency modules; absorb all others into the residual. In the Poisson experiment condition on the complete residual sample including edges, and on occupancy parity of each kept module. External parity shifts are then fixed, including every residual vertex's external parity. On any residual-eligible cell of this conditioning, the nonnegative weight 2^N 1_(E_p) factors over modules. The normalized weighted occupancy law in module i is proportional to

    Pr(Pois(lambda_i)=r) 2^r Pr(E_(p_i) at r) 1_(r mod2=e_i),

where p_i is p plus the fixed external shift. The conditional occupancy law is supported on residue r=0 mod4 when e_i=0 and r=1+2p_i mod4 when e_i=1, by the degree-sum identity. The normalizer is <=E 2^Pois(lambda_i)=exp(lambda_i)<=exp(L); the residual term is a constant. For even occupancy, the two atoms r=0,4 both have mass bounded below by a uniform beta>0 from Section 2 and delta<=lambda_i<=L. For odd occupancy the corresponding atoms are r=1,5 if p_i=0 and 3,7 if p_i=1; they have the same uniform lower bound. Reduce beta if necessary to <1/2. This is a true lower bound in each normalized law (not an assumption of conditional uniformity of internal orientations).

For independent integer variables each with atoms b_i,b_i+4 of probabilities >=beta, write each distribution as a mixture of a fair coin on those atoms with probability 2beta and a remaining distribution. Conditional on all mixture marks and remaining samples, at least c m coins are selected except with probability exp(-c' m), by a Bernoulli Chernoff bound. The sum of selected counts is a constant plus 4 Bin(k,1/2), whose maximal atom is O(1/sqrt(k+1)). Therefore every conditional weighted cell has count concentration O_(delta,L,alpha)(1/sqrt(m)), uniformly in all exterior data. Integrate with its nonnegative weighted mass to get

    E[2^N 1_(E_p) 1_(N=m)] <= C/sqrt(m) M_p(m) <= C sqrt(2)/sqrt(m).

The left side is 2 a_m Pr(Pois(m)=m); Stirling gives the stated uniform bound.

The only source-specific input is the exact phase identity, with its derivation recalled; no unrestricted equal-parity conjecture is used. Analytic compactness, resonance and probabilistic smoothing are prose proofs. A60's independently retained residue core gives the finite mod-four feasibility step. This theorem concerns a positive mass of modules of bounded positive scaled occupancy, not arbitrary modules of unbounded expected occupancy and not a universal bound for kernels having no such decomposition. No new original solution count.
