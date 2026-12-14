# Exact two-coordinate sharp fair entropy block classification

Agent 50, 2026-12-14. Preserved full technical derivations behind the consolidated dossier synthesis. The finite-exception theorem and executable certificates are author-level, with independent review pending. This note does not solve the unrestricted sharp fair conjecture.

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
The [exact integer certificate](../sims/two_coordinate_stride50.py) checks every one of the 499,224 integer pairs `24<=M<=999, 1<=s<=M` (the value is a finite rational implication, not numerical sampling). For `2<=M<=23`, the same script checks (13) exactly for the separate profile L1 and L-infinity maxima via integer binomial coefficients. All cases passed. The unbounded region is proved by the preceding analytic inequalities, not extrapolated from the finite checks. Hence `gamma+eta<=1` for all positive strides.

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

The only even-even parameter omitted by beta_e<=1/7 is `n=4`, `beta=1/5`. For `n_1=4,n_2>=6` even, fix the first stride `s_1 in {1,...,5}`. Split the second stride into `s_2=1,...,8` and `s_2>=9`. The finite options use their **actual** `a=1-(1-s_1/5)(1-s_2 beta_2)` and `Q=s_1^2/5+s_2^2 beta_2`; for the large-stride tail set `v=s_2 beta_2 in [0,1]`, giving `Q>=s_1^2/5+9v`. The two Gaussian bounds close all **45 exact rational interval cases in 153 nodes**. For `n_1=n_2=4`, all 25 possible stride pairs are checked directly by integer binomial-chain arithmetic; maximum `gamma+eta=2025/2048<1`. Every finite check is an exact fraction or integer inequality, and the continuous enclosures and large-stride tail cover all remaining parameters. The [standalone executable certificate](../sims/two_coordinate_large50.py) prints `ALL CASES PASS`; source is regular Python standard library, with no numerical sampling or hidden solver.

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

The four remaining finite multiplicity pairs are enumerated by the same [exact standard-library certificate](../sims/two_coordinate_n2_classify50.py), which computes both separate maxima `sup||g||_1` and `sup||g||_infinity` over every chain and verifies the entire table by integer arithmetic. It also checks the rational super-solution base cases and the infinite-domain Gaussian certificates. The output ends `ALL CLASSIFICATION CASES PASS`. The analytically justified finite-exception theorem sharply narrows the product-criterion obstruction, but is **not** a proof for all TU lattices with singleton classes or an independent confirmation of the underlying entropy conjecture. Author-level, independent review and external novelty assessment pending; no new original-problem count.

