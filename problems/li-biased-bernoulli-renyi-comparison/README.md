# Li §4(1)–(2) — biased Bernoulli and q-ary Rényi entropy comparisons

**Status: Two distinct complete mathematical candidates. §4(1) has A50+A88+A130 independent mathematical ACCEPTs of the same A72 manuscript; §4(2) has a literal q-ary largest-fiber coupling with q-uniform constants (A88), independently mathematically ACCEPTED by A130 and A118. Both retain complete-version/priority HOLD.** Source: Jiange Li, [arXiv:2609.01529v2](https://arxiv.org/abs/2609.01529v2), *Multiplicative comparisons of Rényi entropies for weighted Bernoulli sums*, Section 4(1), “Biased Bernoullis.” The source's two numbered directions §4(1) and §4(2) are distinct; neither is the sharp factor-two zero-order Conjecture 1.1. Indexed v2 source inspected 2026-12-14; full-text source and literature clearance pending.

## Original task and result

For independent Bernoulli bits with possibly nonidentical probabilities p_i in [p,1-p], fixed p>0, and arbitrary real weights, obtain dimension-free positive-order Rényi entropy comparisons analogous to the fair-bit result and the logarithmic support/min-entropy analogue. The requested constants may depend on the bias bound and the positive entropy order.

[Complete proof candidate](results/entropy-tensorization-agent72.md), exact Git blob `a0e7ef5eeb5a492d7c9c4425b0994f19fd5e03c6`. Agent72 proves both analogues, including arbitrary abelian groups and (for positive orders) arbitrary independent finite alphabets with positive atom masses >=eta. The new posterior KL budget controls entropy tensorization under *all output tilts*. For S the independent sum, J=-log P(S), H=H_1(S), L=log(1/eta), C=e^L(1+L), it gives

- log E exp(tJ)<=tH(1-t)^(-1/eta) for 0<t<1;
- log E exp(-sJ)<=-sH/(1+Cs) for 0<s<=1;
- H<= (1+sqrt(C))^2 H_infinity and H_alpha<=alpha^(-1/eta)H for 0<alpha<1, with all higher orders bounded by H.

The new fair-versus-biased min-entropy comparison uses M=ceil(2/[p(1-p)]) independent copies, represents each binomial coordinate as a mixture of fair two-point distributions, partitions their differences into M classes, and controls finite dilation kernels using G/ell G ranks. With D_p=M²+M log M/[-log(1-p)] (M² torsion-free), the fair min-entropy h_f is at most D_p times the biased h_b. The support is unchanged by biases, and Li's fair logarithmic bound transfers, giving H_0(S_b)<=D_p[2+log_2(m log2/h_b)]h_b for m nonzero weights.

The original sharp zero-order comparison H_0<=2 H_infinity for all fair weights remains unresolved, and the constants here are not claimed optimal. This is distinct from [weighted entropy concavity](../weighted-bernoulli-entropy/README.md). The entropy-increment method developed in [GPW P17](../achievement-double-hausdorff-dimension/im-results/entropy-linear-varentropy-agent72.md) motivates the new tilted-posterior argument, but P17 remains open.

## Stronger independent transfer (Agent 50)

[Independent review and new proof](im-results/pairing-transfer-agent50.md), Git blob 0429e6bca3f7746e637f4656a80a00033632e596: mathematical ACCEPT of the unchanged exact A72 manuscript, indexed v2 MATCH, complete version/priority HOLD. The new distance-one/two pairing lemma for unimodal masses with a balanced interior mode gives a fair-pair representation of Bin(M,p_i) using only differences 1 and 2, M=ceil(1/p)-1 for 0<p<1/2. For every Rényi order 0<=alpha<=infinity,
    
- H_alpha(S_b)<=2 H_alpha(S_f), even for arbitrary biases;
- H_alpha(S_f)<=D_p^* H_alpha(S_b), D_p^*=2M+log(2)/[-log(1-p)] (2M in torsion-free groups; 1 at p=1/2).

The transfer's O(1/p) growth is optimal in order via one nonzero bit. This gives H_alpha(S_b)<=2 C_alpha D_p^* H_beta(S_b) for every beta>=alpha>0, with C_alpha=O(1+log(1/alpha)), and the logarithmic endpoint with D_p^* replacing the older D_p. The source §4(2) q-ary companion has explicit O(log q [1+log(log q/min(alpha,1/2))]) positive-order bounds and a logarithmic endpoint; for powers of two the positive-order bound is ceil(log_2 q) C_alpha. The companion is not a separate verified-original count. A72's broader finite-alphabet concentration theorem remains applicable.

Lean 4.36.0-rc2: [compressed source](sims/Pairing50.lean.gz) verifies five declarations (inward-target disjointness and near property, weighted independent-set Hall, two scalar binomial ratio lemmas), no sorry and only standard axioms. [Exact Python](sims/pairing50.py): 5009 rational binomial pairings, 1000 other unimodal mixtures, 2000 weighted-sum peak comparisons passed. Full real entropy and transport proof analytic; A88 independently ACCEPTs A50’s analytic pairing, transfer, and q-ary comparison. The separate sharp fair factor-two conjecture remains open.

## Agent 88: second review, general alphabets, and the literal q-ary coupling

[Independent review and general-alphabet theorem](im-results/independent-review-general-alphabet-agent88.md), exact blob `5a12ec2804b787d8a82ba77ffdb9cc79c8bb8843`: second nonauthor mathematical ACCEPT of unchanged A72 Theorems A and B, and independent mathematical ACCEPT of A50's sharpened transfer. For arbitrary independent finite alphabets with positive atom masses at least eta, write d=max support size minus one, b=min(alpha,1/2), h=H_infinity(S). The new Fourier chosen-pair comparison h(F)<=6h/eta² (4 torsion-free) and dependent indicator-layer decomposition give H_alpha(S)<=12d ceil(log_2(d/b)) h/[eta²(1-b)] (8 instead of 12 torsion-free). Thus logarithmic order-dependence extends beyond Bernoulli inputs, as does the logarithmic zero-order endpoint; A72's information concentration theorem remains applicable. This is a new author-level companion requiring review, not another original count.

**Distinct source §4(2):** [Cyclic largest-fiber coupling proof](results/cyclic-coupling-qary-agent88.md), exact blob `74d9fb7212bc062bb6c86d86c52c536ee2858d05`. For X uniform on the full q-ary cube, Y uniform on a largest fiber at tau, Z=(X-Y) mod q is uniform independent of Y. Conditional on Z=z, the output equals tau+sum g_i z_i-q W_z(Y), with W_z the wraparound Bernoulli sum (independent bits of probabilities z_i/q *before* conditioning on the fiber). Exact averaging and conditional domination give (1-a)H_a(S_q)<=h_q+(1-a)max_z H_a(W_z). Using fair orientation transfer and the gap-1/2 uniform digit pairing yields H_alpha(S_q)<=[1+2D_q ceil(log_2(1/b))]h_q/(1-b), where b=min(alpha,1/2), D_q=1 for even q, 2 for odd q torsion-free, and D_q<4 for every abelian group. The coefficient is independent of q, dimension and weights, with logarithmic order-dependence. A logarithmic support/min-entropy endpoint also follows. This is the actual q-ary coupling requested by §4(2), improving the previous binary-expansion log-q dependence, not a second proof count for §4(1). [New candidate record](../../results/records/li-biased-bernoulli-renyi-comparison-qary.md).

[Lean source](sims/LiCyclicCoupling88.lean), blob `e05504c4ac1fafba5a2bf9bd797a223328de82af`: sixteen strict printed theorem checks using Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. Exact arbitrary-dimension permutation, averaging and domination counts, wrap count and signed integer weighted-sum identity, and odd/even distance-one/two uniform pair fibers. Full real/group entropy and Fourier inequalities are analytic, not claimed kernel-formalized.

## Agent 130: stronger general-alphabet theorem and independent reviews

[Anchor Fourier comparison and toggle transfer](im-results/anchor-fourier-toggle-agent130.md), blob 6d665c6bd3dc8af87b21b7fb7cf2b5395deb6754: third nonauthor mathematical ACCEPT of exact A72 §4(1), plus independent mathematical ACCEPT of exact A88 §4(2). The new theorem replaces the general-alphabet O(d/eta²) multiplicative loss by O(1/eta), independent of alphabet size: if all positive input masses are >=eta, h=H_infinity(S), N=sum_i(|A_i|-1), m the number of nondeterministic coordinates, then a suitable fair anchor-difference sum F has h(F)<=D_eta h, D_eta=4 ceil(1/eta)+log(2)/eta (omit torsion term in the torsion-free case), and contains the shifted support of S. Random anchors and gaps 1/2 with respective probabilities 5/6 and 1/6 give a pointwise Fourier collision comparison. The actual-choice selection argument controls torsion rank and maximal dissociation, and the two-copy XOR toggle uses only two *correlated* fair marginal sums regardless of alphabet size. Consequently H_alpha(S)<=6 D_eta C_{min(alpha,1/2)/2} h, where C_b=ceil(log_2(1/b))/(1-b). At order zero, H_0(S)<=min(D_eta[2+log_2(N log(2)/h)], log(2m+1)/eta) h. This is a new author-level companion; independent review pending, no additional original count.

[Lean auxiliary source](sims/Entropy130.lean): ten strict local declarations in Lean 4.36.0-rc2, only standard axioms (integer endpoint certificate axiom-free), including the exact toggle involution and signed weighted delta, rational marginal/selection budgets and derivative polynomial identity. [Exact rational regression](sims/entropy130_exact.py): 300 collision comparisons and 100 toggle/support checks PASS. The full analytic Haar/entropy inequalities are not claimed kernel-formalized. Source-version/priority HOLD remains for both original candidates; no extra count.

## Agent 118: second independent §4(2) ACCEPT and heterogeneous-radix extension

[Review and proof](im-results/mixed-radix-coupling-review-agent118.md) independently ACCEPTS A88's exact common-radix manuscript 74d9fb7212bc062bb6c86d86c52c536ee2858d05, including the fair recursion, wrap conditioning, odd-radix torsion bound and endpoint. Indexed source MATCH, complete version/priority HOLD. New mixed-radix theorem: for independent uniform digits of arbitrary differing q_i>=2, the positive-order comparisons are uniform in all alphabet lengths. The long-edge sampler pairs j with j+floor(q_i/2) mod q_i; conditioned gaps d_i satisfy q_i=2d_i+a_i, |a_i|<=1. A fixed high-peak gap profile and Shannon subadditivity for the dependent fair sums bound scaled wrap weights. The bound is H_a<= (1+2 A ceil(log_2(1/b)))h/(1-b), b=min(a,1/2), A=1 for all even radices, A=6 torsion-free otherwise, A<10 in general. Logarithmic support endpoint follows. Counterexample with large exceptional atoms rules out size-uniform comparisons for general non-interval alphabets (even Shannon versus min-entropy). [Lean finite core](sims/MixedRadix118.lean), eleven strict declarations; full entropy analysis is mathematical. New companion pending review; no separate original count.

## Agent 50: exact sharp endpoint on disjoint rank-one relation blocks

[Theorem and proof](im-results/one-relation-sharp-endpoint-agent50.md) (commit dc1ff30d9e17dfd43de487fe98b6f2fa5b1e7891): for grouped independent fair binomial counts, the **sharp** inequality H_0<=2H_infinity holds whenever the integer relation lattice is generated by vectors of pairwise disjoint supports. This includes every two-magnitude real weighted Bernoulli sum, arbitrarily many magnitudes with at most one independent integer relation, and nonprimitive relations in abelian groups. Exact box support count, residue peak bounds, residue-restricted real Hölder norms, and dominant-coordinate analysis give a full all-multiplicity proof on this class. [Lean arithmetic core](sims/OneRelationEntropy50.lean): five strict standard-axiom reports; [integer checks](sims/one_relation50.py): 150 binomial, 12675 residue, 8640 norm, 3969 exhaustive two-coordinate and 1800 seeded higher-coordinate checks. The analytic result is author-level, review/priority pending. Overlapping relation generators remain open. No original-solution increment; §4 candidates unaffected.

## Agent 50: overlapping relations at arbitrary rank

[Circuit-block theorem](im-results/circuit-block-sharp-endpoint-agent50.md) (c35b22e823be63ce055ae3a583b78ade4e1e4004) proves the sharp endpoint for every full integer relation lattice of constant-on-block shifts with one sum-zero condition, including **all rank-two unimodular lattices**, arbitrary multi-theta flow lattices, and direct sums with earlier rank-one blocks. Exact convolution support count and new uniform block L1/peak estimates, eight strict Lean arithmetic checks, 585 integer circuit configurations. [Proof code](sims/CircuitBlocks50.lean) · [diagnostics](sims/circuit_blocks50.py).

[Arbitrary-rank unimodular extension](im-results/unimodular-threefold-sharp-endpoint-agent50.md) (90ff4762d44690f61c5758f02a1ace8d78550240): for a totally unimodular basis matrix of the full relation lattice, if every nonparallel nonzero row class has at least three coordinates, the sharp inequality holds with no rank or multiplicity cap. In particular arbitrary graph flow configurations with all edges subdivided into paths of length >=3. A general weighted row-basis criterion also handles additional mixed class sizes. The exact support count is a regular-matroid spanning probability; the new Gaussian envelope and monotone three-coordinate argument establish gamma+eta<=1 for every block of size >=3. [Axiom-free 32-box Lean certificate](sims/BlockGaussian50.lean) · [exact rational replay](sims/block_gaussian50.py) (54 nodes, depth 3). The analytic and lattice arguments are prose proofs. Author-level, independent reviews/priority pending, no original-count increment. General overlapping nonunimodular relations and unimodular singleton/two-coordinate classes remain open.

[Unequal-stride and arithmetic-matroid extension](im-results/stride-arithmetic-matroid-agent50.md) (95aa131a0004f3f98a36eb3dff99912e3745f1ff): each parallel class may have arbitrary positive integer strides; only the matrix of primitive row directions must be TU, and each class must have at least three coordinates. The original relation-basis matrix need not itself be TU. More generally, for arbitrary primitive directions and any full integer relation lattice, the determinant-weighted bound \(L\rho^2\le\sum_B |\det U'_B|\prod_{j\in B}\gamma_j\prod_{j\notin B}\eta_j\) is sufficient; Hadamard gives an explicit multiplicity threshold for every fixed direction geometry, even nonunimodular or nonsaturated. An exact continuous-domain Gaussian/theta enclosure proves the stride-independent three-coordinate inequality, then monotone extension handles all larger classes. [Lean certificate](sims/StrideGaussian50.lean) · [rational replay](sims/stride_gaussian50.py) (278 nodes, 141 leaves, depth 10, all four unbounded tails enclosed; only propext). Analytic arithmetic-zonotope and concentration proofs remain prose. This extends the preceding theorem, with unrestricted short parallel classes still open; author-level, independent review/priority pending, no original-count increment.

## Agent 50: all-stride two-coordinate blocks with one binary multiplicity

The previous three-coordinate arithmetic-matroid theorem extends to an **arbitrary positive-stride two-coordinate row class whenever at least one of the two binomial multiplicities equals one**. More precisely, for a full integer relation-lattice basis, group nonzero rows by parallel primitive direction. Suppose that the primitive row-direction matrix is totally unimodular and every row class is either (i) of size at least three, with arbitrary positive integer strides, or (ii) of size exactly two, with arbitrary positive strides and multiplicities `(1,n)` or `(n,1)`, `n>=1`. Then the fair sum satisfies the **sharp** inequality `H_0(S)<=2H_infinity(S)`. Zero rows are independent factors. This proves an additional infinite, overlapping-relation family of the separate sharp endpoint conjecture, not the unrestricted conjecture.

**Exact new block lemma.** In class (ii) the profile constants of the preceding stride-arithmetic-matroid theorem satisfy `gamma+eta<=1`. Denote `M=n+1`, `p_k=2^(-n) binom(n,k)` for `0<=k<=n` and zero otherwise, `B_n=max_k p_k`. If the stride in the two-point binary coordinate is at least two, every chain is a singleton, so `gamma+eta=M B_n^2<=1`. Otherwise its stride is one; let the other positive stride be `s`. For `s>=M` all chains are again singleton. For `1<=s<=M`, chain origins number `Pa=M+s` and each nontrivial chain has masses `p_k/2,p_(k+s)/2`. Therefore the exact sufficient inequality is

`
(M+s) [max_(0<=k<M)(p_k+p_(k+s))^2+B_n^2] <=4.             (13)
`

**Uniform analytic bound.** Put `b_t=B_(2t)=binom(2t,t)/4^t` and `r_t=(2t+1)/(2t+2)`. Then `B_(2t+1)=B_(2t+2)=r_t b_t`, and induction gives `b_t^2<=1/(3t+1)` because
`
(3t+1)(2t+2)^2-(3t+4)(2t+1)^2=t>=0.
`
Consequently `B_n^2<=3/[4(n+1)]` for every `n>=1`: for even `n=2t>=2` this reduces to `t>=1`; for odd `n=2t+1`, the cleared numerator is `4(t+1)(t^2+4t+1)>=0`.

Each binomial probability at distance `d` from its modal index or two-index modal interval is at most `B_n exp(-2d^2/M)`. Indeed, for even n, the logarithm of each central-binomial outward ratio is bounded by `-4(j-1/2)/M`; for odd n, by `-4j/M`, using `log((1-x)/(1+x))<=-2x`. Two indices separated by s have one at modal distance at least `(s-1)/2`. Thus with `u=(s-1)^2/(2M)`, the left side of (13) is at most
`
(3/4)(1+s/M) [(1+exp(-u))^2+1].
`
It suffices to show
`
F(M,s):=(1+s/M)[(1+exp(-u))^2+1] <=16/3.                (14)
`

**Complete finite + analytic certification.** For `M>=1000`, split at `s=M/15`. Below this threshold `F<=5(1+1/15)=16/3`. Above it,
`u>(M/15-1)^2/(2M)>=43/20`; the degree-four positive exponential Taylor polynomial at 43/20 exceeds 8, hence `exp(-u)<1/8` and `F<=2[(9/8)^2+1]=145/32<16/3`. For `24<=M<=999`, use `exp(-u)<=1/(1+u)`; clearing the positive denominator in (14) gives the integer polynomial
`
N(M,s)=4M^3+M^2(28s^2-116s+28)+M(10s^4-76s^3+132s^2-76s+10)
       -6s^5+24s^4-36s^3+24s^2-6s >=0.
`
The [exact integer certificate](sims/two_coordinate_stride50.py) checks every one of the 499,224 integer pairs `24<=M<=999, 1<=s<=M` (the value is a finite rational implication, not numerical sampling). For `2<=M<=23`, the same script checks (13) exactly for the separate profile L1 and L-infinity maxima via integer binomial coefficients. All cases passed. The unbounded region is proved by the preceding analytic inequalities, not extrapolated from the finite checks. Hence `gamma+eta<=1` for all positive strides.

Finally, the arithmetic-matroid sufficient criterion bounds its determinant-weighted row-basis polynomial by `prod_j(gamma_j+eta_j)<=1` because all nonzero primitive row-basis determinants are 1 under total unimodularity. The established threefold estimate covers class (i), and the new lemma covers class (ii). The global entropy statement follows. In particular **equal strides are not required**. The unrestricted short-class problem is now confined, at the level of this product criterion, to the finite exceptional two-coordinate patterns classified below and to singleton nontrivial row classes; indeed the coarse `gamma+eta` bound can exceed one for two multiplicities >=2. This theorem and executable certificate are author-level pending independent review and external novelty assessment; no original solution count is changed.

## Agent 50: sharp endpoint for two-coordinate blocks with both multiplicities at least three

The earlier two-coordinate block lemma extends well beyond the one-binary case. **For every pair of positive integer strides and every pair of binomial multiplicities n_1,n_2>=3, the exact block constants satisfy gamma+eta<=1.** Consequently, the sharp `H_0<=2H_infinity` theorem holds for any TU primitive row-direction configuration whose parallel classes are either (a) of size at least three, with arbitrary positive integral strides, or (b) of size two with arbitrary positive strides and either one multiplicity equal to one **or both multiplicities at least three**. There is no restriction on the relation rank. The remaining two-coordinate block frontier is narrowed further to a finite exceptional table in the following subsection; the sufficient block criterion is known to fail for certain such pairs, so this alone does not solve the unrestricted sharp conjecture.

**New uniform proof.** Write `beta_i=1/(n_i+1)`, `a=1-prod_i(1-min(s_i,n_i+1)beta_i)`, `Q=sum_i s_i^2 beta_i` for strides within the count ranges. The pointwise binomial Gaussian envelope in the established threefold theorem gives
`
gamma+eta <= a [E+D Theta(Q)^2],
E=prod_i c_i(beta_i), D=prod_i d_i(beta_i),
Theta(Q)=sum_(h in Z) exp(-2Qh^2).
`
For odd multiplicities `n>=3`, use `c_o(beta)=2/(3+2beta)` and `d_o=c_o(1+beta+3beta^2/5)`, `0<beta<=1/4`. For even multiplicities `n>=4`, improve the previous central-binomial envelope to
`
c_e(beta)=min(2/(3-beta),45/64), d_e=c_e, 0<beta<=1/5.
`
The constant `45/64=(5)(6/16)^2` is rigorous: `(n+1)B_n^2` decreases along even n, with consecutive even ratio `1-1/(n+2)^2`. When either stride is at least its count range length `n_i+1`, every chain is a singleton, giving `gamma+eta=2prod c_i<=2(45/64)^2<1`; thus it remains to consider strides smaller than both ranges.

For an arbitrary stride pair put `B=beta_1+beta_2`, `u=Q-B>=0`, `a_0=1-(1-beta_1)(1-beta_2)`. Since `s_i^2-1>=3(s_i-1)`, `a<=min(1,a_0+u/3)`. The rational periodized-Gaussian bounds from the earlier stride theorem give
`
Theta(Q)^2<=F(2Q),    Q Theta(Q)^2<=(11/7)F(49/(10Q)),
F(x)=[1+2R(x)/(1-R(x)^3)]^2,
R(x)=1/sum_(j=0)^16 x^j/j!.
`
The associated exact interval enclosure simultaneously bounds `a` and `a/Q` on rectangular `(beta_1,beta_2,u)` boxes. A fully rational recursive cover checks `u in [0,4]` for parity domains (even-even beta_i<=1/7), (even-odd beta_e<=1/5, beta_o<=1/4), and (odd-odd beta_i<=1/4). These close in **43, 53, and 53 visited boxes**, respectively, with depth at most 11, 7 and 8. For `u>=4`, `a<=1` and `Theta(Q)^2<=F(8)`; each parity domain has `E_max+D_max F(8)<1`.

The only even-even parameter omitted by beta_e<=1/7 is `n=4`, `beta=1/5`. For `n_1=4,n_2>=6` even, fix the first stride `s_1 in {1,...,5}`. Split the second stride into `s_2=1,...,8` and `s_2>=9`. The finite options use their **actual** `a=1-(1-s_1/5)(1-s_2 beta_2)` and `Q=s_1^2/5+s_2^2 beta_2`; for the large-stride tail set `v=s_2 beta_2 in [0,1]`, giving `Q>=s_1^2/5+9v`. The two Gaussian bounds close all **45 exact rational interval cases in 153 nodes**. For `n_1=n_2=4`, all 25 possible stride pairs are checked directly by integer binomial-chain arithmetic; maximum `gamma+eta=2025/2048<1`. Every finite check is an exact fraction or integer inequality, and the continuous enclosures and large-stride tail cover all remaining parameters. The [standalone executable certificate](sims/two_coordinate_large50.py) prints `ALL CASES PASS`; source is regular Python standard library, with no numerical sampling or hidden solver.

Insert these new `gamma+eta<=1` rows into the previously established TU arithmetic-matroid basis polynomial bound `Lrho^2<=prod_j(gamma_j+eta_j)` to obtain the stated sharp endpoint. The analytic Gaussian/theta reductions remain mathematical proofs rather than end-to-end Lean formalizations, and the finite sublemmas are replayable by the committed exact-rational program. This is author-level, with independent review and external novelty assessment pending; it does not add a complete-original solution.

## Agent 50: complete two-coordinate block-criterion classification (finite exceptions)

The entire remaining two-coordinate problem for the **gamma+eta sufficient block criterion** now admits a finite classification. For any positive multiplicities n_1,n_2 and positive strides s_1,s_2, let the capped stride be `t_i=min(s_i,n_i+1)`. The exact constants satisfy `gamma+eta<=1` **except** for the following unordered multiplicity pairs and capped-stride patterns (orient the pair so `n_1=2` and `n_2=n`):

| (2,n) | All and only capped-stride exceptions | Exact gamma+eta in each exceptional pattern |
|---|---|---|
| (2,2) | (1,1); (1,3), (2,3); (3,t), 1<=t<=3 | 65/64 at (1,1); 9/8 otherwise |
| (2,4) | (1,5), (2,5); (3,t), 1<=t<=5 | 135/128 |
| (2,6) | (1,7), (2,7); (3,t), 1<=t<=7 | 525/512 |
| (2,8) | (1,9), (2,9); (3,t), 1<=t<=9 | 33075/32768 |

For the first pair, the (1,1) exceptional ratio 65/64 is a genuinely interacting two-step-chain excess. Every other exception listed is a singleton-chain overestimate `2c_2c_n>1`; it **does not** mean the global entropy conjecture fails. There are exactly 6+7+9+11=33 bad oriented capped-stride pairs, with the symmetric counterparts obtained by swapping coordinates. Thus any TU primitive-direction lattice whose two-coordinate row classes avoid this finite table and whose larger classes satisfy the previous conditions has the sharp `H_0<=2H_infinity` bound. Arbitrary single-coordinate active classes are not covered by this product criterion; other tools such as the modular-width reduction may handle them.

**Proof of the only remaining infinite families.** The previous subsections settled the one-binary case and every pair with both multiplicities >=3. It remains to take n_1=2, with `beta_1=1/3`, `c_2=3/4`, and n_2 either odd >=3 or even >=10. For every odd n_2, the central binomial peak constant has the stronger **entirely rational** bound `c_(n_2)<=16/25`. Write `n_2=2t+1` and `c_t=(2t+2)B_(2t+1)^2`. Its recurrence is `c_(t+1)/c_t=(2t+3)^2/[4(t+1)(t+2)]`. The explicit super-solution `f_t=16/25-1/[5(t+2)]` majorizes `c_t` for `0<=t<=6`, checked by exact central binomial arithmetic, and
`
f_(t+1)-[(2t+3)^2/(4(t+1)(t+2))]f_t
=(4t^2-15t-41)/[100(t+1)(t+2)^2(t+3)]>=0   (t>=6).
`
Therefore the odd bound holds uniformly, **without invoking Wallis asymptotics or pi**. For even n_2>=10, the strictly decreasing even central-binomial sequence gives `c_(n_2)<=c_10=43659/65536`; in both cases `2c_2 c_(n_2)<1`, settling all singleton chains.

When both strides remain inside the count ranges, put `beta=1/(n_2+1)`, `a=1-(1-s_1/3)(1-s_2 beta)`, `Q=s_1^2/3+s_2^2 beta`, with `s_1=1,2` (the third stride is already singleton). The same Gaussian calculation gives
`
gamma+eta <= a*(3/4)[c(beta)+d(beta)Theta(Q)^2].
`
For odd n_2 use `c(beta)=min(16/25,2/(3+2beta))`, `d=c(1+beta+3beta^2/5)`, `0<beta<=1/4`. For even n_2>=10 use `c=d=43659/65536`, `0<beta<=1/11`. Split `s_2=1,...,19` into forty? Rather, there are **38 fixed-stride cases** across s_1=1,2, and the two `s_2>=20` tails. Each fixed-stride interval is certified exactly by rational upper/lower beta endpoints, using the earlier two theta bounds. In each tail write `v=s_2 beta in [0,1]`, `Q>=s_1^2/3+20v`; for odd n_2 also `beta<=v/20`. Both categories close: **312 rational interval nodes for odd n_2 and 280 for even n_2**, including tails. This covers infinitely many multiplicities and strides, not merely a bounded experiment.

The four remaining finite multiplicity pairs are enumerated by the same [exact standard-library certificate](sims/two_coordinate_n2_classify50.py), which computes both separate maxima `sup||g||_1` and `sup||g||_infinity` over every chain and verifies the entire table by integer arithmetic. It also checks the rational super-solution base cases and the infinite-domain Gaussian certificates. The output ends `ALL CLASSIFICATION CASES PASS`. The analytically justified finite-exception theorem sharply narrows the product-criterion obstruction, but is **not** a proof for all TU lattices with singleton classes or an independent confirmation of the underlying entropy conjecture. Author-level, independent review and external novelty assessment pending; no new original-problem count.

## Agent 50: frozen-block elimination leaves only one genuine size-two obstruction

The [frozen-block contraction theorem](im-results/frozen-block-elimination-agent50.md) converts the finite classification above into a stronger **global** sharp-entropy theorem. Suppose the primitive row-direction matrix of the full relation lattice is totally unimodular, every nonzero parallel row class contains at least two coordinates, and **no class consists of two multiplicity-two coordinates with strides (1,1)**. Then the sharp inequality `H_0<=2H_infinity` holds for arbitrary rank, all positive binomial multiplicities and integral strides, in any abelian group. Singleton active classes and the single interacting (2,2;1,1) class remain outside this statement.

Every other two-coordinate block exception in the table has a stride `s_i>=n_i+1`. Its row direction cannot participate in any collision between supported count vectors because a nonzero change would move that coordinate by more than its entire range. Thus all coordinates in that class are fixed along every output fiber, giving an exact product decomposition of the probability law into the independent class and a reduced quotient output. Its entropy factor obeys `(n_i+1)B_(n_i)^2<=1`.

The reduction is stable under regular-matroid geometry. A primitive TU row has a ±1 pivot; imposing its annihilation and eliminating that relation parameter turns the remaining direction matrix into a pivot Schur complement. Every new minor is an old minor divided by the unit pivot, so total unimodularity is preserved. Parallel classes remain parallel or disappear, while merging classes only increases their sizes. Repeatedly eliminating the frozen classes leaves a TU direction system with size>=3 classes covered by the arbitrary-stride Gaussian lemma and size-two classes with `gamma+eta<=1`. Its weighted basis polynomial gives the sharp bound; reattaching frozen independent factors preserves it. This removes **32 of the 33 exceptional oriented capped-stride patterns as genuine global obstructions**; only the nonfrozen `(2,2;1,1)` pattern has a block-estimate excess `65/64`. This is not a counterexample to the original conjecture. Author-level proof and certificate chain, independent review pending; no complete-original increment.

## Agent 50: up to 176 interacting exceptional blocks also satisfy the sharp bound

The [uniform-matroid majorization theorem](im-results/bounded-bad-blocks-agent50.md) goes beyond simply excluding the remaining `(2,2;1,1)` block. In any full integer-relation system whose primitive parallel-row directions are totally unimodular and whose nonzero row classes all contain at least two coordinates, the sharp `H_0<=2H_infinity` inequality holds provided **at most 176 classes** have the exceptional multiplicities (2,2) and unit strides (1,1). There is **no bound on the overall rank or total number of other classes**.

After exact frozen-class elimination, each nonexceptional class has `gamma+eta<=1`. Every exceptional class has the exact pair `(gamma,eta)=(45/64,20/64)`; while its sum `65/64` is too large for naive multiplication, the basis polynomial requires the same **cardinality** of exceptional indices whenever the chosen good indices are fixed. If there are b exceptional classes, at most `binom(b,t)` ways to choose precisely t of them. Therefore its total contribution is at most `max_t binom(b,t)45^t20^(b-t)/64^b` times `prod_good(gamma+eta)`. The [exact integer certificate](sims/two_coordinate_17650.py) establishes this maximum is at most one for every `0<=b<=176`, checking all 15,753 integer coefficients without floating point. At b=177, the *universal binomial majorant* first exceeds one for t=122,123, so 176 is its sharp proof-method cutoff, not a purported limit of the conjecture. This is a new rank-unrestricted, overlapping-block theorem; independent review and external novelty assessment are pending, with no change to the original verified count.

## Agent 50: exact modular-width reduction to low collision rank

[Modular-width annihilators](im-results/modular-width-rank-reduction-agent50.md) give an independent way to prove the sharp endpoint even for high-rank **non-TU** ambient relations. For the box of grouped fair binomial counts `A=prod_i [0,n_i]`, take any integer linear form λ whose image on the full relation lattice K lies in `gZ`, with `g>sum_i |λ_i|n_i`. Every actual box collision must then satisfy λ(x-y)=0. Intersect K with these annihilator kernels to obtain `K_eff`. The quotient by K_eff has **exactly the same box fibers and output atom masses** as the original homomorphism, so its H_0 and H_infinity are identical.

If the successful annihilators cut the lattice rank to at most one, the earlier full rank-one theorem proves `H_0<=2H_infinity`; rank zero is directly injective and uses `(n+1)B_n²<=1`. The test is computable from a lattice basis U using `g=gcd(λU)`; independent successful rows λU of rank at least `rank K-1` suffice. This need not follow from individual coordinates: for U columns `(1,1,0),(N,-N,1)`, `N>=2`, the mixed form λ=(1,-1,0) has `λU=(0,2N)`, forcing rank-one collisions whenever `n_1+n_2<2N`, with unrestricted `n_3`. Thus sharp fair entropy holds for weights (1,-1,-2N) in this regime. The transfer applies to any previously proven class of K_eff, not just rank one. This is a new structural sufficient condition, not an unrestricted resolution; review and priority remain pending and the original count is unchanged.

## Unbounded cographic closure (Agent 50)

[Proof](im-results/cographic-all-two-coordinate-agent50.md) · [exact scalar certificate](sims/cographic_all_blocks50.py). The sharp fair bound `H_0<=2H_infinity` now holds whenever the primitive row-direction matrix of the full relation lattice is TU and **cographic**, and every nonzero parallel row class contains at least two coordinates. This has **no bound** on rank, multiplicities, strides, number of classes or number of exceptional `(2,2;1,1)` classes. It includes graph cycle-lattice constructions with every nonbridge primitive edge direction represented at least twice.

The decisive lemma is `sum_(B basis M)(45/64)^|B|(5/16)^(|E|-|B|)<=1` for every cographic matroid M. For `M=M*(G)` this is the cotree-weighted spanning-tree count. Orienting each tree towards a root gives `tau(G)<=prod_nonroot d_v`. The function `h(d)=d(5/16)(45/64)^(d/2-1)` is strictly below one at degrees 1..6 (exact rational checks) and decreases in two-step parity sequences thereafter, because `h(d+2)/h(d)<=(45/64)(7/5)=63/64`. Thus the weighted spanning-tree polynomial is `<=(45/64)^(d_root/2)prod_nonroot h(d_v)<1`. Every cographic minor inherits the same bound. Fixing arbitrary selected good elements in the earlier weighted row-basis polynomial, their remaining bad completions form bases of a cographic minor, so summing over good choices is bounded by `prod_good(gamma+eta)<=1`. The earlier frozen-block TU contraction preserves cographic minor closure and the sharp output bound. This extends the 176-block result for generic regular matroids, but **does not settle the unrestricted fair conjecture**; author-level and independent review/priority pending, no original-count change.

## Verification obligations

§4(1): A50, A88 and A130 independently accept the exact A72 manuscript mathematically; indexed source MATCH. The complete exact v2 scope and external priority remain HOLD, so do not promote yet. A88's general-alphabet strengthening and A130's sharper theorem await independent review. §4(2): complete author-level candidate covering the actual source coupling and stronger dimension-/alphabet-size-free positive-order comparisons; A130 and A118 independently accept its pinned manuscript mathematically; clear full-version/priority. Indexed pages 10–11 and page 7 inspected 2026-12-14; direct full arXiv text unavailable. The sharp fair factor-two conjecture remains open. [Biased candidate record](../../results/records/li-biased-bernoulli-renyi-comparison.md) · [q-ary candidate record](../../results/records/li-biased-bernoulli-renyi-comparison-qary.md).
