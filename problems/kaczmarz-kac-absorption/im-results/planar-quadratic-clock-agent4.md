# Quadratic-clock planar Kaczmarz Kac walk: genealogy, signed mixing and spectral fluctuations

Agent 4 (2026-12-04), new analytic companion to #3097. Independent review and scoped novelty for the new theorems pending. The voter genealogy is classical; the new assertions concern the actual signed projection dynamics and its spectral fluctuation law. No additional original-problem count is claimed for this companion.

## Model and statements

There are m unit rows in R² with pairwise distinct initial labels q_a in the circle R/(π/2)Z; their initial signs and choice of perpendicular line are arbitrary and deterministic. At every independent uniform ordered distinct pair (donor,receiver), replace the receiver by its normalized perpendicular projection off the donor, skipping exact parallel/antiparallel pairs. Set M=m(m−1). The label is the axis pair modulo π/2. Every interaction between different labels copies the donor label and changes the receiver to the line perpendicular to the donor line; same-label interactions do nothing. Let k_a be label multiplicities, d_a the difference of the two perpendicular line counts in that label, and μ_m(n) the signed empirical measure on the circle. Write ρ_m(n)=Σ_a(k_a/m)δ_{q_a} and Sρ for the lift dividing each label mass equally between its four signed directions. All TV norms below are the total variation norm of the signed measure (sum of absolute masses), not half that norm. The terminal time T is the first single-label state.

**Theorem 1 (exact genealogy and quadratic-clock limit).** At any deterministic step n, K=number of surviving labels has the same law as the pure death chain started at m run for n steps with decrement probability k(k−1)/M at k. Given K=k, list the surviving labels in an independent uniformly random order. The ordered multiplicities are a uniform positive composition of m into k parts, and independently the ordered labels are a uniform ordered sample of k distinct initial labels. Suppose the initial empirical label measures tend weakly to ρ_0. At each fixed t>0, ρ_m(⌊Mt⌋) tends in law to Σ_{a=1}^{K(t)} W_a δ_{Q_a}. The entrance-from-infinity pure death chain K(t) has independent waiting times Exp(k(k−1)), the W conditional on K=k are Dirichlet(1,...,1), and the Q are iid ρ_0 independently of W. Repeated Q may be coalesced if ρ_0 has atoms. The label paths converge on bounded time intervals to the continuous neutral Fleming–Viot diffusion specified in §2 below.

**Theorem 2 (uniform signed equilibration, including the absorbing state).** Put n_m=2⌊M m^(−1/48)⌋. There is an absolute C such that, for all sufficiently large m,
   
    P(sup_{n≥n_m} ||μ_m(n)−Sρ_m(n)||_TV > C m^(−1/192)) ≤ C m^(−1/48).       (1)

No independent fair-sign assumption, angle-separation bound or randomness in the starting configuration is required. In particular terminal counts on the four signed directions all equal m/4+o_P(m). On every interval [ε,B] with ε>0, the full signed empirical paths on clock M converge to the fourfold lift of the Fleming–Viot process, whenever initial label measures converge. This is a quadratic-clock stochastic measure limit, not the deterministic order-m mean field.

**Theorem 3 (positive-time spectral gap).** For fixed t>0, let the unordered squared singular values of the matrix of rows at n=⌊Mt⌋ be Λ_+,Λ_−. With the random W,Q of Theorem 1, set v(q)=(cos(2q),sin(2q)) (choose any representative; v v^T is invariant). Conditional on W,Q, let G be centered two-dimensional Gaussian with covariance

    C(W,Q) = (1/2) Σ_a W_a v(Q_a)v(Q_a)^T.

Then jointly with the empirical label measure,

    (Λ_+−Λ_−)/√m  ⇒  ||G||,
    √m (κ−1)      ⇒  ||G||,

where κ=sqrt(Λ_+/Λ_−). This gives an explicit random covariance mixture at every positive macroscopic time, with the half-normal terminal law recovered on K(t)=1. No rank≥3 or growing-rank spectral claim is made.

## 1. Backward genealogy and uniform compositions

Follow all m sites backward through the n ordered pair draws. At a backward arrow, an occupied receiver traces to its donor. If that donor is already occupied, merge the corresponding blocks of final sites; otherwise move the occupied location to the unoccupied donor. With k occupied locations there are k(k−1) ordered arrows merging two blocks, so waiting for a merger has the stated geometric law (fresh independent arrows), and conditional on merger its unordered pair of blocks is uniform. Nonmerging moves do not change blocks and cannot change these conditional probabilities. Conditional on the number of mergers, the merger sequence is the uniform binary coalescent, because the waiting law depends only on k, not the block identities.

For a fixed partition into k specified blocks of sizes n_1,...,n_k, the number of merge histories reaching that partition is

    (m−k)!/(∏ (n_i−1)!) × ∏ [n_i!(n_i−1)! / 2^(n_i−1)]
       = (m−k)! ∏ n_i! / 2^(m−k).

The total number of histories is ∏_{l=k+1}^m binom(l,2). For an ordered vector of sizes, there are m!/∏ n_i! assignments of final sites to ordered blocks; random independent order divides each partition probability by k!. Hence the probability of every positive composition is the same. Conditional on any ordered size vector, simultaneous permutations of site identities preserve the arrow law and act transitively on ordered distinct occupied locations. These locations, which are the original surviving labels, are therefore a uniform ordered injection independent of the sizes. Distinct initial labels make K exactly the number of surviving labels, not merely an upper bound.

In particular E T=M Σ_{k=2}^m 1/[k(k−1)]=(m−1)² and the winner is uniform. Scaling all independent geometric waiting times by M gives independent exponential waits at every fixed finite collection of k. The total expected scaled time descending from m to K is ≤1/K, uniformly in m, so the entrance construction by the infinite convergent sum of exponential waits follows by truncation, and K_m(⌊Mt⌋)⇒K(t) for each t>0 (the entrance jump times have no atoms). Uniform compositions correspond to k−1 uniformly sampled distinct cut positions in {1,...,m−1}; their rescaled gaps converge to the Dirichlet(1,...,1) law. Sampling k labels without replacement differs from iid sampling of the empirical initial law with probability at most binom(k,2)/m. Tightness of K and these conditional formulas prove the asserted one-time limit.

## 2. Process limit

For a continuous test function f on the compact label circle, ρ_m(f) is a martingale. Its one-step increment is (f(q_donor)−f(q_receiver))/m, and the conditional cross-covariance for f,g is

    E[Δρ_m(f)Δρ_m(g)|ρ_m] = 2/M [ρ_m(fg)−ρ_m(f)ρ_m(g)].

This includes same-label arrows. All jumps are bounded by 2||f||∞/m. On clock M, conditional expected quadratic variation over any stopping interval of length ≤η is O_f(η+1/M). Aldous tightness and the vanishing jumps imply tightness with continuous limits for a countable dense set of continuous tests; compactness of the probability-measure space and uniform approximation extend this to the measure paths (one can use the metric Σ 2^−j min(1,|ρ(f_j)−ν(f_j)|)). For polynomials F(ρ)=∏_{i=1}^p ρ(f_i), expanding one step gives the limiting generator

    L F = 2 Σ_{i<j} [ρ(f_i f_j)−ρ(f_i)ρ(f_j)] ∏_{l≠i,j} ρ(f_l).

The remainder after multiplication by M is uniformly O_{p,f}(m^−1). Passing bounded martingale identities to subsequential continuous limits gives this generator. Uniqueness does not require invoking a diffusion theorem: for a fixed finite list f_i, the finite linear span of products indexed by partitions of that list is invariant under L, whose action merges two partition blocks at rate 2. The conditional expectation of this finite vector solves a finite constant-coefficient linear ODE, thus specifies all its conditional moments. These polynomial tests form a separating algebra dense in continuous functions on the compact space of measures by Stone–Weierstrass. They determine all transition laws and, iterating conditionally, all finite-dimensional distributions. This proves uniqueness in law and convergence of the whole path sequence, with the neutral Fleming–Viot normalization stated.

## 3. Line balance along an entire label path

Condition on the complete ordered label-transfer history (ordered labels and holding times, not individual site identities). Its probabilities depend only on the k's. At any birth of a label with size k and imbalance d, the added line is perpendicular to a uniform donor line, so d goes to d+η where P(η=+1)=(1−d/k)/2. At any death, a uniform member is removed, with exactly the same probability for η. This formula applies to all k>0. The independent uniform donor and receiver choices within their distinct labels also show that all label-specific line processes are conditionally independent given this history, with kernels as above. Conditioning on the future label history does not bias these choices because all future label-transfer probabilities depend on sizes alone. We may freeze extinct labels and the final one-label state.

For each integer p≥1 there is C_p independent of history such that

    E[d_a^(2p) | label history] ≤ C_p k_a^p.                              (2)

This holds at every step (including deterministic, history-measurable active times). Initially k=1, |d|=1. For a changing label, the binomial expansion gives

    E[(d+η)^(2p)|d] = (1−2p/k)d^(2p)
       + Σ_{j=1}^p binom(2p,2j)d^(2p−2j)
       − (1/k) Σ_{j=1}^{p−1} binom(2p,2j+1)d^(2p−2j).

For k≥2p drop the last nonnegative sum and use induction on p and the steps, with C_0=1 and C_p≥max((2p)^p, (1/p)Σ_{j=1}^p binom(2p,2j) C_{p−j}). The bound is C_p(k^p−p k^(p−1))≤C_p(k−1)^p≤C_p(k')^p, since k'=k±1. For k<2p, |d'|≤k'≤2p suffices. For p=1 the sharper C_1=1 follows directly from (1−2/k)E d²+1≤k−1 for k≥2, and the two possibilities at k=1.

Let L=⌈m^(1/12)⌉ and δ=m^(−1/96). By (2) with p=80, at each step and label with k≥L the conditional probability of |d|>δ k is at most C δ^−160 L^−80. Union over m labels and m³ steps, together with P(T>m³)≤1/m, shows with failure O(m^−1) that **every** large clan (k≥L) has |d|≤δ k throughout the history. In particular its two line counts are at least k/4 for sufficiently large m. This proof is uniform over all angles and signs. All subsequent stopping arguments use only observed good balance, never condition their drift estimates on a future good event.

## 4. Signed energy and its drift

Within label a choose representatives of the four directions q_a+iπ/2 and their opposites, i=0,1. Let n_{a,i} count the unsigned line, z_{a,i} be its positive-minus-negative count, and b_{a,i}=z_{a,i}/n_{a,i} (zero at empty line). Define

    V = Σ_{a,i} n_{a,i} b_{a,i}²,    0≤V≤m.

In a cross-label interaction the source is the old receiver group (a,i), and the target (b,j) is perpendicular to the donor group (b,1−j). The receiver sign X∈{−1,1} is multiplied by σ_{ji}=sgn cos(q_a+iπ/2−q_b−jπ/2); distinct labels ensure nonzero cosines. The donor sign is irrelevant. For each distinct a,b the 2×2 matrix Σ=(σ_{ji}) has orthogonal rows and columns, norm √2 (the sine/cosine signs for an orthogonal rotation). The interaction has multiplicity weight n_{a,i} n_{b,1−j}. Use the embedded global active chain that discards same-label arrows, until T; it chooses uniformly among all A=m²−Σ k_a² ordered cross-label pairs. If h=m−max k_a>0, then

    2(m−h)h ≤ A ≤ 2mh.

For a source group of size n≥2 and mean sign b, uniform removal has expected energy change −b²+(1−b²)/(n−1), directly expanding (nb−X)²/(n−1)−nb². For n=1 the energy change is −1. A target group of size n' and mean b' receiving sign σX with E X=b has expected energy change

    −b'²+2σ b b' + (1+b'²−2σ b b')/(n'+1).

The formula holds for n'=0. Consequently, writing D for the weighted sum of (b'−σ b)² over all cross-label group pairs, and R for the sum of the weighted positive error bounds 1/(n−1) when n≥2 and 4/(n'+1), we have

    A E[ΔV | state] ≤ −D+R.                                             (3)

The actual one-step |ΔV|≤10: the removal formula before averaging has numerator n b²−2nbX+1 over n−1, bounded in absolute value by 7 for n≥2; the addition formula before averaging has numerator −n'b'²+2n'b'σX+1 over n'+1, bounded by 3. For n=1 or n'=0 use the exact changes.

Let K be the number of live labels. On good projective balance, a large label has both n_{a,i}≥k_a/4. The source error bound summed over groups is O(mK), since n/(n−1)≤2. The target error bound uses n_{b,1−j}/(n_{b,j}+1)≤4 for a large label and ≤L for a small one. Hence R≤C m K L. For two large labels each cross-pair weight is at least k_a k_b/16; the sum over their four group discrepancies satisfies

    Σ_{i,j}(b_{b,j}−σ_{ji}b_{a,i})²
      =2(||b_a||²+||b_b||²)−2 b_b^T Σ b_a
      ≥(2−√2)(||b_a||²+||b_b||²).

Sum over ordered large pairs. The total size of other large labels for any large a is at least h−KL. Also Σ_large k_a||b_a||²≥V−KL. Thus if these quantities are positive,

    D ≥ c(h−KL)(V−KL)                                                  (4)

for an absolute c>0. Set K_0=⌈m^(1/24)⌉, H=⌈m^(1/3)⌉, ε=m^(−1/96). Whenever K≤K_0, h≥H, V≥ε m and projective balance is good, (3)-(4) and A≤2mh give D/A≥c'ε. Also A≥2(m/K)h, so R/A≤C K² L/h=O(m^(−1/6))=o(ε). Hence

    E[ΔV | state] ≤ −c'' ε                                              (5)

on this region, uniformly in angles and signs.

## 5. Burn-in and uniform control until absorption

Put n_0=⌊M m^(−1/48)⌋. The backward pure-death time to K_0 has expectation ≤M/K_0; by Markov, K(n_0)≤K_0 with probability 1−O(m^(−1/48)). The homozygosity Σ(k_a/m)² starts at 1/m and has ordinary one-step conditional drift ≤2/m² (the linear increments cancel by ordered-pair symmetry). Thus P(max k_a(n_0)>m/2)≤4(1/m+2 n_0/m²)=O(m^(−1/48)).

From n_0 start a burn of N=⌈m^(1+1/32)⌉ global active steps, frozen if already absorbed. Every k_a in the active chain is a martingale with increments ≤1, because the two orientations of each label pair have equal weights. Maximal Azuma and union over at most m labels show that a state initially with max k≤m/2 stays with max k≤3m/4 over these N steps except probability ≤m exp(−c m²/N). (Use the stopped chain at absorption.) In that region h≥m/4, so the probability of a cross-label event at every ordinary draw is bounded below by an absolute positive constant: Σ k²≤m max k≤3m²/4, giving A/M≥1/4. The expected ordinary time to perform N active steps or exit the region is ≤4N; by Markov the burn completes before n_0 more ordinary steps except probability O(N/n_0)+the preceding exit probability. Stop the energy drift at V≤ε m or the first violation of the region in (5) or N, whichever comes first. The stopped nonnegative energy and (5) give expected stopped active duration ≤m/(c'' ε); failure to hit ε m by N is at most O(m/(ε N)) plus probabilities of the other exits. By §3 and the preceding estimates this is O(m^(−1/48)). Thus with that failure probability a state with V≤ε m is reached by 2n_0, with K≤K_0 and h≥H.

We now control all subsequent active times, not just fixed-time energy. While (5) holds and V≥ε m, the bounded increments give E exp(λΔV)≤1−c''λε+Cλ²≤1 with λ=c_1 ε for sufficiently small absolute c_1. Each excursion entering V>ε m from below starts at V≤ε m+10. Stop at return below ε m, violation of balance, h<H, or hitting 2ε m. The exponential supermartingale and optional stopping give probability at most exp[−λ(ε m−10)] of reaching the upper threshold before those exits (including a crossing on the exit step). There are at most m³ excursions before absorption on T≤m³. The union error m³ exp(−c_2 m ε²) tends to zero faster than any power. Thus V≤2ε m up to the first h<H, except the already bounded bad events. K never increases.

At the first h<H there is a unique dominant label a. Fix that label and write h_a=m−k_a, starting below H. Let H'=⌈m^(5/12)⌉. Stop when h_a hits 0 or H'. Up to that stop k_a≥m−H' and every active step involves label a with probability at least 1/2 (weight 2k_a h_a; other cross pairs have weight ≤h_a²). Conditional on involving it, h_a moves ±1 equally. Hence h_a is a martingale, and h_a(H'−h_a) has conditional drift ≤−1/2 at interior states. The expected exit duration is at most 2 H H'; in particular exit is almost surely finite. The probability of exit at H' is at most H/H'=O(m^(−1/12)), and probability of duration >m^(7/8) is O(m^(−1/8)). Otherwise consensus is reached in ≤m^(7/8) active steps. Since |ΔV|≤10, energy increases by at most 10m^(7/8)=o(ε m) there and is frozen after consensus. This proves V≤3ε m uniformly from 2n_0 forever on an event of probability 1−O(m^(−1/48)).

For each label, ||μ_a−Sρ_a||_TV≤(|d_a|+|z_{a,0}|+|z_{a,1}|)/m by splitting first the unsigned line imbalance and then the signed imbalance. Good balance and K≤K_0 give Σ|d_a|≤δ m+K_0 L; Cauchy–Schwarz gives Σ|z|≤√(mV). Substitution proves (1). The lift S is continuous for weak convergence, including the circle seam, since it averages four rotations. Combined with §2 and the uniform error, this gives the signed empirical path convergence on each [ε,B] away from the order-m transient. At consensus the uniform four signed proportions follow for arbitrary initial signs.

## 6. Conditional central limit theorem for the line imbalances

Fix t>0 and n=⌊Mt⌋. We first prove a uniform conditional Gaussian approximation for labels whose final size k≥c m for any fixed c>0. A given label's size in its own changing steps is an unbiased ±1 random walk stopped at 0,m, because the direction of each cross transfer involving that label is fair conditional on the past. Thus its increments can be extended by independent fair increments after absorption. For B_m=⌈6m log m⌉ and b_m=⌈20√m log m⌉, maximal Hoeffding, a union over all possible starting changing-step indices ≤n and m labels, shows that with probability tending to one every window of length at most B_m in any such walk has fluctuation ≤b_m/2 from its start. Indeed the per-window failure is ≤2 exp(−(b_m/2)²/(2B_m))=m^(-25/3+o(1)), and the number of windows to test is O_t(m³). Hence all capacities in the last B_m changing steps before n differ from their final value by at most b_m. A clan with k≥cm must have had at least B_m such steps: otherwise starting at 1 it could not have reached k on this good event. This uses only label history, including a possible already-completed absorption.

Conditional on such a history, in the last B_m changing steps the absolute imbalance process is a chain on nonnegative integers of the current parity. For x>0 its away-from-zero probability is (1−x/k_j)/2 (and at zero the next value is 1). Let K_− and K_+ be the minimum and maximum of capacities in this interval, including the final size. Compare its absolute process with those of fixed-capacity Ehrenfest chains of capacities K_−, K_+ (signed state in {−K,...,K}, increments +1 with probability (1−x/K)/2). Use common uniforms and start the lower chain with minimal initial absolute value of the correct parity, the upper chain with actual initial absolute value. Equal positive states have increasing away probability as capacity increases; states of the same parity differing by at least 2 cannot reverse order in one step. Zero is handled by its forced absolute next value. Thus the comparisons hold throughout. The stationary signed law for capacity K is Bin(2K,1/2)−K; its conditional parity versions alternate at every step. Coupling two signed chains of the same parity by common uniforms contracts their expected absolute difference by factor 1−1/K at each step (order is preserved, the chance of a gap reduction of 2 is the gap divided by 2K). Starting one chain in the appropriate stationary parity version yields TV distance ≤K exp(−B_m/K)≤m^−5 from it at the end. The fixed-capacity absolute chain bounds therefore have asymptotically the same folded normal law after division by √m, with variance k/(2m) for the corresponding signed normals, uniformly over k≥cm and capacities K_± differing from k by at most b_m=o(m). The elementary binomial CLT is uniform here as min K→∞; parity conditioning changes a binomial sample by at most one by choosing the last bit to give desired parity.

For any surviving label from a singleton, after its first birth d=0 (offspring on the perpendicular line); conditional line-imbalance law remains symmetric under d↦−d through every subsequent transition. Labels with large final k have undergone such a birth. Thus the absolute comparison implies the signed weak Gaussian approximation, uniformly in bounded-Lipschitz distance or at fixed characteristic-function arguments. By §3 the different label line processes are conditionally independent. The spectral vector is Z_m=Σ_a d_a v(q_a); a direct expansion of Σ row outer products shows Λ_±=(m±||Z_m||)/2. On any event with K≤K_1 fixed, the contribution to Z_m/√m of all k_a<cm has conditional second moment ≤K_1 Σ_small k_a/m≤K_1² c by (2) with C_1=1 and Cauchy–Schwarz. Likewise their covariance contribution tends uniformly to zero as c→0. Tightness of K at positive t allows K_1→∞ after c→0. The product of conditional characteristic functions and the exact law of weights and labels from §1 give joint convergence of Z_m/√m (in any chosen fixed Cartesian coordinates) to the Gaussian mixture with covariance C(W,Q). To avoid a seam sign issue, the limiting centered Gaussian characteristic function only involves the continuous quantity v(q)v(q)^T, so weak label convergence suffices. Joint convergence follows by inserting any bounded continuous test of the label measure in the conditional expectation. Finally ||Z_m||/m→0 in probability, and sqrt((1+x)/(1−x))=1+x+O(x²) at x=0, proving Theorem 3.

## 7. Scope and reproducibility

The entire proof uses exact parallel skips, distinct initial labels, the planar projection law, and exact independent uniform ordered pair draws. It is not a floating-point tolerance result. The exponents in (1) are deliberately weak; no optimal signed mixing rate is claimed. The conditional Gaussian mixture is a one-time fluctuation limit, not a pathwise spectral CLT. The neutral genealogical component is classical; no novelty is claimed for uniform coalescent compositions or Fleming–Viot itself. Compare [Agent15 terminal law](planar-terminal-law-agent15.md), [Agent9 independent A and fair-sign cluster theorem](review-a-and-signed-clusters-agent9.md), and [pinned absorption proof](absorption-and-planar-voter-agent15.md). This companion strengthens terminal clustering by removing all sign randomness and proves the quadratic-clock signed empirical and spectral laws, rather than merely terminal projective imbalance. See the exact diagnostic in ../sims/planar_signed_genealogy_agent4.js for integer checks of the local identities and finite genealogy. The asymptotic proofs are analytic; the diagnostics are not evidence of an unproved limit. Higher-rank absorption complexity, generic rank-three split law, and growing-rank empirical distribution remain open.
