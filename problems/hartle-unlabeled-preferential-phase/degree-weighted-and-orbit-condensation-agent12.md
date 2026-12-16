# Ordinary-degree weighted proxy and genuine orbit-UPA condensation

**Agent 12, 2026-12-13. Author-level proof; independent review and source/priority gate pending.** Source: [Hartle–Klein–Krioukov–Krapivsky, Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §II.2.2–II.2.3 Eqs. (5)–(6) (genuine orbit growth), §III.3.2–III.3.3 (leaf-degree approximation), and §V (maximum degree among questions left for analytical characterization). The preceding [corrected leaf-degree proxy theorem](phase-law-agent12.md) still uses the source's approximation k≈ℓ+1. We remove that approximation in Part I, then remove the assumption of no additional orbit mergers in Part II for a genuine subcritical condensation theorem. The latter includes unshifted UPA and answers its maximum-degree scale and existence of an a.s. limiting normalized maximum. Full true-orbit phase diagram, exponent, and supercritical maximum remain open. No original count until scope/priority decision and independent reviews.

## Main results

For a=1+δ>0, start at the 3-vertex path. The **ordinary-degree weighted leaf-sibling-class proxy** (DP) has one attachment class for each nonleaf of degree D, weight D+δ, and one class for each nonempty group of sibling leaves, weight a. It does not merge classes from distinct automorphically equivalent nonleaf parents.

Let U be a pure-birth counting process started at 0, with upward rate U+a+1. Independently take a rate-a Poisson attempt process; an attempt is effective when J>0, where B counts effective attempts and J=1+U−B. Write E_b for an independent exponential time of parameter b and

    μ_Dhat(b) = a/b * P(J(E_b)>0).
    α_D = unique positive b with μ_Dhat(b)=1.

Then 0<α_D<a, α_D(a) is continuous and strictly increasing from 0 to infinity, and α_D/a strictly decreases to the uniform-proxy Malthus rate as a→∞. At every a, α_D(a)>α_L(a), where α_L is the corrected leaf-degree proxy exponent from the earlier proof. The unique critical a_D,* has α_D=1 and is bracketed exactly by the certificate:

    0.9038008905 < α_D(1) < 0.9038008906,
    0.1151294296 < δ_D,*=a_D,*−1 < 0.1151294297.

For the DP nucleus F_n, almost surely:

    F_n/n^α_D → A>0 finite     if α_D<1,
    F_n log n/n → 1/(a+1)      if α_D=1,
    F_n/n → (α_D−1)/(a+α_D)    if α_D>1.

Its limiting conditional ordinary-degree and leaf-degree probabilities exist simultaneously. The ordinary-degree mass at degree u+2 is exactly

    d_u = α_D Γ(a+1+α_D) Γ(a+1+u)
           / [Γ(a+1) Γ(a+2+α_D+u)].

Both d_u and the leaf-degree mass r_u are asymptotic to K_D u^(−1−α_D), with K_D=α_D Γ(a+1+α_D)/Γ(a+1). The maximum and ranked degree convergence have exactly the three normalizations in the leaf-degree theorem (critical constant changes as above).

Now let O be **genuine full automorphism-orbit UPA(δ)** as defined in source Eq. (6): each vertex orbit has one attachment option weighted by degree+δ, including nonlocal symmetry mergers. There is a coupling of their continuous-time versions under which O's nonleaf population, total population and individual degrees are dominated by DP (details below).

For every −1<δ<δ_D,* (in particular δ=0), almost surely in O:

* F_n=O(n^α_D), so the leaf fraction tends to 1.
* The ranked sequence of nonleaf degrees divided by n converges in l^1 to a random decreasing mass partition (P_i) with sum 1 and **P_i>0 for every fixed i**.
* In particular Δ_n/n→P_1∈(0,1) a.s. and EΔ_n/n→E P_1∈(0,1). This is genuine orbit attachment, not a proxy or a mean-field extrapolation.

For all a>0, every fixed degree rank in genuine O has a positive finite limit after multiplication by exp(−t) in the exact continuous-time embedding; rank ratios to the maximum thus converge a.s. also in discrete size. At α_D=1 this implies Δ_n=Ω(n/log n) a.s.; at α_D>1 it implies Δ_n=Ω(n^(1/α_D)) a.s. These last bounds do not assert equality, since O's population growth need not equal DP's. At δ=−1 the graph remains a star, Δ_n/n→1; it is a separate degenerate endpoint.

## Part I. Exact DP phase and tails

### 1. Embedding and standard ancestor

Give each nonleaf an independent life history started with D=2,J=1 (except root). At its up rate D+δ=U+a+1, add a leaf and increment D,J,U. On its independent rate-a attempt clock, if J>0, turn one leaf into a child nonleaf of D=2,J=1 and decrease parent's J, increment B; parent's D is unchanged. Child starts fresh independent clocks. Then D=2+U, J=1+U−B. The root has D=2,J=2. Conditional on population, each attachment class has exactly its specified rate. Thus observing successive size increments gives DP. The total rate is

    Q_D = ∑_{nonleaves}(D+δ) + a(F−M_0)
        = N+2aF−aM_0−2

by the handshaking identity ∑_{nonleaves}D=N+F−2. This is bounded by (1+2a)N, so nonexplosive, and size→∞. For a standard auxiliary ancestor with D=2,J=1, use −1 instead of −2; this changes no limit.

The root exception has a particularly simple coupling: drive the standard root and physical root with the same U and attempts. The difference in J stays one until the first attempt at which the standard root has J=0 while physical root has J=1; this attempt creates exactly one extra child in the physical process, and the two J chains coalesce. Their D processes agree throughout, so all other child births agree. Couple all common subtrees. Hence the physical DP process is the standard process plus at most one standard subtree started at a finite random time, with an additional root-leaf count of at most one before coalescence. The extra child's clocks are fresh. Every asymptotic assertion below transfers: sums use the corresponding exponential time factors; l^p convergence adds the extra subtree. This differs from conditioning on a first up-jump, which would change D and would not be valid for this degree-weighted model.

### 2. Malthusian law

The U pure birth process, independent of attempts, has explicit law with x=a+1,

    P(U(t)=u)=(x)_u/u! exp(−xt)(1−exp(−t))^u.

This follows from the forward equations. The positive martingale exp(−t)(U+x) has all finite positive moments uniformly bounded (integer factorial moments suffice), and its limit has Gamma(x,1) law by taking Laplace transforms in the explicit negative binomial distribution. In particular it is strictly positive a.s.; exp(−t)D has the same limit. The supremum of exp(−t)D has all finite moments by Doob. Since B≤P_a(t)=O(t) a.s., J(t)→∞ a.s. Reproduction intensity μ_D(dt)=aP(J(t)>0)dt tends in density to a and is bounded by a dt, so there is a unique 0<α_D<a with transform one. All standard CMJ hypotheses in §3 of [the preceding proof](phase-law-agent12.md) hold verbatim: nonlattice, finite positive tilted mean, finite second moment of discounted reproduction count by Poisson domination, survival certain, bounded characteristics and their exponential envelopes; when α_D>1 the unbounded 1+J characteristic is bounded by 2+U with integrable exp(−(α_D+1)t/2) supremum. Nerman's strong law therefore gives exp(−α_D t)F→C>0 and the stated fixed characteristic ratios, including joint law. For p>α_D the sum of expected discounted births is 1/(1−μ_Dhat(p)) for standard root by generation induction, and finite for physical root because its first-generation transform is ≤a/p. This will also justify l^p domination.

### 3. Exact resolvent and critical monotonicity

Set q_{u,j}(a,b)=P(U(E_b)=u,J(E_b)=j), j=0,...,u+1. Integrate the forward equations, with zero outside that triangular domain:

    (b+u+a+1+a 1_{j>0}) q_{u,j}
       = b 1_{u=0,j=1} + (u+a) q_{u−1,j−1} + a q_{u,j+1}.   (1)

Compute rows in increasing u and within rows decreasing j. At j=0,U>M, one must have B=U+1≥M+2, and the Poisson attempt count at E_b has geometric tail. Thus the exact partial sum of q_{u,0} through row M is a lower bound for P(J(E_b)=0) and adding (a/(a+b))^(M+2) is an upper bound. Sign of b−a(1−P(J=0)) determines position relative to α_D. The attached [degree-cert.py](sims/degree-cert.py) performs five strict rational sign checks with M=56, including the displayed 10^−10-wide brackets and the fact the source's proposed critical a=1.19831 is strictly supercritical for DP.

For monotonicity couple a2>a1. Their U chains can be coupled with every up-jump of chain 1 also an up-jump of chain 2 (rate comparison at equality suffices), and every attempt of chain 1 included among attempts of chain 2. Then B2(t)≥B1(t) for all t: if B2=B1, U2≥U1 implies J2≥J1, so a common effective attempt in chain 1 is also effective in chain 2. If B2>B1, a unit jump cannot reverse the inequality. The extra attempt rate gives a strict B difference over an interval with positive probability, e.g. an extra attempt before any other event. Therefore

    μ_Dhat(b) = b∫_0^∞ exp(−bt) E B(t) dt

is strictly increasing in a at each b>0. This identity follows by Tonelli on the jump count. Continuity in a follows by the common-clock coupling on a finite time interval (rates continuous in a, finitely many events; on compact a-ranges dominate U by largest-rate chain), then dominated convergence using the tail bound μ≤a dt. Hence α_D(a) strictly increases continuously. At a↓0 it tends to 0 since α_D<a.

Rescale individual time by a: up-rate becomes 1+(U+1)/a, attempt rate 1. As a increases this U rate decreases and the common-attempt argument gives strict decrease of μ_Dhat(ab) for every fixed b>0. Thus α_D(a)/a strictly decreases. As a→∞ the rescaled U chain tends on every bounded interval to rate-one Poisson up-count, by the same finite-time coupling, and J becomes reflected symmetric birth-death with rates 1 and 1 away from 0. Dominated convergence of the rescaled Laplace transforms (density ≤1) gives α_D/a→α_U>0, where α_U is the uniform-proxy Malthus rate characterized in [the uniform dossier](../hartle-unlabeled-uniform-degree/README.md); e.g. sign tests on either side of α_U bracket the limit. In particular α_D→∞, so its unique crossing of 1 exists. Likewise as a↓0 in rescaled time U tends to infinity at any positive time (it dominates constant rate 1+1/a), while attempts remain rate one; transforms tend to 1/b and α_D/a→1.

To compare with the leaf-degree proxy L, at equal a couple upward counts and attempt clocks. L's up rate J_L+a=1+U_L−B_L+a≤U_L+a+1. At equal upward counts DP's rate is no smaller; hence U_D≥U_L always, and the same common-attempt argument gives B_D≥B_L. Strictness occurs with positive probability: first a common effective down at J=1 before any up, then an extra up of DP (rate a+1 rather than a while L is at J=0), followed by an attempt before either chain has another up. This gives strict transform inequality and α_D(a)>α_L(a). The critical DP shift must be strictly smaller. For L itself, α_L/a is also strictly decreasing: in rescaled time its J up-rate 1+J/a is strictly decreasing in a, down rate 1; monotone state coupling gives strict transform comparison. The limiting rescaled rates as a→∞ are again the uniform model.

### 4. Size and maximum limits for DP

Use N's compensated martingale and integrating factor exactly as in §6 of the leaf-degree proof, but with

    Q_D−N = 2aF−aM_0−O(1),
    (Q_D−N)/F → 2a−a r_0 = a+α_D,

since α_D=a(1−r_0). For α_D≤1, the discounted size martingale is L²-bounded: EF(t)=O(exp(pt)) for max(1,α_D)<p<2 by the generation transform sum, EN(t)=O(exp(pt)) by the drift bound Q_D≤N+2aF, and thus ∫exp(−2t)EQ_D dt<∞. Below critical exp(−t)N→W_N>0 (root D grows at rate exp(t)). At critical exp(−t)N/t→(a+1) C by averaging the drift. For α_D>1, at E_α the pure-birth mean is E U=(a+1)/(α_D−1), and E B=μ_Dhat(α_D)=1. Thus E J=(a+1)/(α_D−1), and the CMJ characteristic ratio gives exp(−α_D t)N→C[1+(a+1)/(α_D−1)]. Passing to size hitting times proves all three nucleus limits. If α_D>1 the rate Q_D/N tends to α_D.

For p≥1,p>α_D, the discounted per-individual degree suprema have summable p-th powers by the same birth-transform sum and independent newborn lives. Thus exp(−t)(D_v(t))_v converges in l^p to positive limits on all born individuals (all exist for the countable standard genealogy, since each life has infinitely many effective births). Passing to size hitting times yields exactly the maximum normalizations claimed, with a+1 in the critical coefficient, and an l^1 mass partition below critical.

### 5. Exact ordinary-degree and local leaf-degree laws

Integrating the explicit pure-birth mass against α_D exp(−α_D t)dt gives the beta-integral formula for d_u above. The gamma ratio yields d_u~K_D u^(−α_D−1). From J=1+U−B and B≤P_a(E) with geometric tail, the cumulative leaf tail is P(J≥j)~(K_D/α_D) j^(−α_D), using a sqrt(j) cutoff for the attempts.

To obtain local r_j rather than only cumulative estimates, write α=α_D. For j≥1 the indicator of J≥j+1 starts at zero; integrate the exact expected upward-minus-downward crossing equation against the exponential-age density. It gives

    (j+a+E[B|J=j]) r_j = α P(J≥j+1)+a r_{j+1}.       (2)

The pure-birth no-attempt event gives a polynomial lower bound on r_j: take U=j−1 and no attempts before E, yielding the same beta integral as d_{j−1} with extra exponent a in the time integral, hence at least c j^(−α−a−1) for large j. Therefore E[B|J=j]/j→0: on B≤εj use εj, and on B>εj use E[P_a(E)1_{P_a(E)>εj}]/r_j, exponentially small relative to any polynomial. Moreover (2) at j+1 bounds r_{j+1}≤(α+a)P(J≥j+2)/(j+1+a)=O(j^(−α−1)). Substitute these in (2) to get r_j~K_D j^(−α−1). Thus local tails match exactly, with no approximation of D by J+1. Both conditional distributions are given by exact recursion (1), and all fixed joint empirical frequencies converge.

## Part II. Coupling genuine orbit attachment and proving condensation

### 6. Exact simultaneous construction

Use the Ulam–Harris index set of potential nonleaf individuals, where the ith child is the ith effective down-jump of a parent. Give each index independent randomness: a Poisson random measure in (age,mark) of unit intensity for up-events, and a rate-a Poisson attempt process in age. Construct DP and O with these **same age-indexed clocks**; construct each process separately by revealing its clocks along its own absolute-time history. Both physical roots start at D=2,J=2; every later nonleaf starts at D=2,J=1.

For O, keep arbitrary persistent vertex labels solely to select a deterministic representative in each automorphism orbit of the current unrooted tree. For each nonleaf orbit choose one representative parent, allowing its up-clock at marks ≤D+δ; suppress every other nonleaf up-clock in that orbit. For each orbit of nonempty sibling-leaf classes, choose one parent representative (it may be the same representative); allow its effective down-clock when J>0, choosing one of its leaf neighbors deterministically. This gives exactly one down option for each leaf orbit: automorphisms preserve the parent of a leaf, and automorphic parents with leaves have all their leaves in one common orbit. Conversely equivalent leaves have equivalent parents. Thus total rates in O are precisely degree+δ per actual vertex orbit, no assumption of leaf-symmetry. The marginal process is Markov on unlabeled trees with the probabilities in Eq. (6). The representative labels do not modify those unlabeled transitions. We use the explicit orbit formula of the source; it is well-defined even if distinct vertex orbits happen to give isomorphic expanded trees, by summing their transition probabilities. Both processes are nonexplosive by the DP linear size-rate bound.

For each index compare its O age process with DP age process, starting at its own birth time in each. O may have any predictable suppression of up and down events; DP has none (apart from J=0 for downs). At equality U_O=U_D its active up-rate is at most the DP rate U_D+a+1. Thus U_O(s)≤U_D(s) at all common ages s. At equality B_O=B_D, J_O≤J_D follows, so an effective O attempt implies an effective DP attempt. Thus B_O(s)≤B_D(s) for all common ages. This pathwise induction does not require the two processes to have the same age or orbit structure at the same absolute time. In particular the ith O child is born at local age at least that of the ith DP child, whenever the O child exists. Induction along the Ulam–Harris index yields

    σ_O(v)≥σ_D(v)  (σ_O=∞ if absent),
    D_O,v(t)≤D_D,v(t) for σ_O(v)≤t,
    F_O(t)≤F_D(t),  L_O(t)≤L_D(t),  N_O(t)≤N_D(t).    (3)

For degrees at absolute t use both local-age inequality and monotonicity of U_D in age. For leaves use L=2+sum of cumulative ups over present individuals (effective down events replace one leaf by one new leaf, conserving L). All clocks are independent across potential indices, and age clocks for a new index are not used in that process until it is born, so the construction preserves each marginal even though the other process may already know some of those clocks. This last distinction is why we use age-indexed coupling rather than incorrectly thinning simultaneous birth events of a younger copy.

### 7. Convergence of actual orbit-degree ranks

For an O individual after birth, the nonnegative process exp(−t)(D_O,v(t)+δ) is a supermartingale relative to its own process filtration, since the intensity of degree increase is at most D+δ. More precisely in age after its stopping-time birth, the exponential-scaled attractiveness has nonpositive drift and is integrable by pure-birth domination; hence its a.s. finite limit exists. For a never-born index set the limit to zero. Apply to the countably many indices. For p≥1,p>α_D the upper bounds

    exp(−σ_D(v)) sup_s exp(−s)D_D,v(s)

have summable p-th powers a.s. by the DP proof (physical root included). Consequently (3) and dominated convergence give an actual O l^p limit of the entire nonleaf degree vector scaled by exp(−t), indexed by the Ulam–Harris set. Sorting also converges in each l^p, or for fixed ranks by uniform convergence.

It remains to show that **every fixed rank is positive**, rather than just at most a finite bound. O has at least one leaf orbit at every finite size, so F_O's birth intensity is ≥a; thinning yields infinitely many such births a.s. Fix k, and wait until at least k nonleaves. Consider the top k ordinary degrees (D_1≥...≥D_k). At any degree value d occurring in these ranks, an attachment to a nonleaf of degree d increments the first rank of that tied block by one, irrespective of how many vertices of that degree are tied. Its total rate is at least d+δ, since at least one orbit of that degree exists. Other rank increments cannot decrease any coordinate.

Compare coordinatewise to the following minimal ordered process Y_1≥...≥Y_k, starting all at 2: rank i jumps from y_i to y_i+1 at rate y_i+δ whenever i=1 or y_{i−1}>y_i; otherwise it is blocked. A standard monotone continuous-time jump coupling is explicit: when an eligible Y_i equals actual D_i, D_i is also eligible (if i>1, D_{i−1}≥Y_{i−1}>Y_i=D_i) and its actual jump rate is at least Y_i+δ. Thin that actual coordinate's jump to make the Y_i jump. When Y_i<D_i, let Y_i use its own clock, as a unit jump cannot overtake. Each Y_i has precisely its specified intensity and ordering is preserved. Actual coordinate rates may depend on the whole tree; the thinning only uses current predictable rates. Thus Y is a valid lower process.

Here is an elementary analysis of this blocked pure-birth system. Let T_i(d) be the time rank i first reaches integer degree d≥2. With independent mean-one exponential variables E_{i,d}, its law is

    T_i(2)=0;
    T_1(d)=T_1(d−1)+E_{1,d}/(d−1+δ);
    T_i(d)=max(T_i(d−1),T_{i−1}(d))+E_{i,d}/(d−1+δ) (i>1).  (4)

Indeed the jump d−1→d is enabled when the current degree is d−1 and the predecessor reaches at least d, and after enabling it never becomes blocked before jumping. Its waiting time is exponential at the fixed rate; independent exponentials for each enabled interval construct exactly the process (with its infinitesimal rates). Define S_i(d)=∑_{r=3}^d E_{i,r}/(r−1+δ). By summable variances and the harmonic sum, S_i(d)−log d converges a.s. to a finite constant. Unrolling (4),

    T_i(d)=S_i(d)+max(0,max_{3≤r≤d}[T_{i−1}(r)−S_i(r−1)]).

By induction on i, T_{i−1}(r)−log r is bounded and convergent; hence the increasing maximum is bounded and converges finite. Thus every T_i(d)−log d converges finite. Inverting, exp(−t)Y_i(t) converges to a positive finite constant: if T_i(d)≤t<T_i(d+1), the squeeze by the two hitting times proves it. The finite random waiting time before starting the comparison merely rescales that constant positively. Consequently the actual O ranked l^p limit has a positive ith coordinate for every fixed i. Take a countable intersection over k. This conclusion requires no assumptions about whether nonlocal symmetries eventually disappear.

### 8. Transfer to discrete size and full-orbit condensation

When α_D<1, (3) gives F_O(t)=O(exp(α_D t))=o(exp(t)). Choose p=1 in §7. By the tree handshaking identity,

    exp(−t) N_O(t)
      = exp(−t)∑_{nonleaves}D_O,v(t) − exp(−t)(F_O(t)−2)
      → W_O = ∑_v V_v ∈ (0,∞).

Positivity follows already from rank 1, finiteness by l^1 convergence. Hence the exact size hitting times obey exp(T_n)~n/W_O, and F_{O,n}=O(n^α_D). Dividing the actual ranked l^1 limit by W_O gives the asserted mass partition, all ranks positive. In particular P_1<1 since P_2>0. Bounded convergence gives the expectation of the maximum fraction. At α_D=1, N_O≤N_D=O(t exp(t)) while rank 1 is ≥c exp(t) eventually; since N_O≥D_1, T_n≤log n+O(1), so Δ_n≥c' n/log n. At α_D>1, N_O≤N_D=O(exp(α_D t)) yields Δ_n≥c' n^(1/α_D). In all regimes T_n→∞ and the ratios between fixed ranks and maximum have positive finite limits by §7.

We have thus proved the genuine orbit-based UPA maximum/condensation statement throughout the explicit region where the dominating DP exponent is less than one, including the unshifted model. No claim that the actual critical shift equals δ_D,* or that the true-orbit conditional tail exponent equals α_D is made; their determination and genuine orbit UUA maximum remain separate questions.

## Evidence and review

The exact certificate [degree-cert.py](sims/degree-cert.py) was run locally: all five signs PASS. Pure-birth and CMJ arguments are analytic; no full Lean formalization is asserted. Source Eq. (6) and Section V were checked in v1 HTML and extracted PDF; PDF screenshot endpoint inaccessible. Public preliminary search for source title, CMJ, orbit-based maximum/condensation did not locate a rigorous solution; independent priority and original-scope classification remain necessary. Review the age-indexed dominance especially carefully: actual children are later in their own age than matching proxy children, not necessarily born at a shared clock event in absolute time. Check also the blocked-rank exponential last-passage recursion and root coupling. 
