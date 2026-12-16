# Coupled Boolean-atom hypergeometric majorants (Agent 11)

2026-12-03, issue #1562. **Partial result.** This strengthens the independent-mask sample hierarchy and certifies three order-51 marked families, not a complete new order. No original-question count increment, independent review or novelty clearance.

## 1. Coupled sampling theorem

Let x be an integer vector with 0 <= x_i <= c_i and sum x_i=N. For masks A write x(A)=sum_{i in A} x_i and let F(x)=sum_A f_A(x(A)), where the f_A may be arbitrary signed rational tables. Partition the masks into groups G. For each G, partition the coordinates into Boolean atoms B by their membership vectors in the masks of G. Put C_B=sum_{i in B} c_i. For a population atom vector P satisfying 0<=P_B<=C_B and sum P_B=N, its k-sample atom count T has probability

    H(P,T) = product_B binom(P_B,T_B) / binom(N,k).

The feasible P are exactly the projections of the original integer box (the possible totals in each atom are contiguous). Suppose b_G(T) satisfies, for every such P,

    sum_T product_B binom(P_B,T_B) b_G(T)
        >= binom(N,k) sum_{A in G} f_A(sum_{B subset A} P_B).

Then a valid upper bound on max F is

    max_{0<=alpha_i<=c_i, sum alpha_i=k} sum_G b_G(T_G(alpha)),

where alpha is the single common sample of the original coordinate population and T_G is its atom projection. Proof: for each fixed population x the above inequality bounds its group's contribution by the expectation of the group's majorant. Add expectations over the *same* sample alpha; the expectation is at most the maximum. All states are finite.

Coarsening the partition of masks cannot increase the optimal bound: given separate certificates, lift their sum to the finer atom counts of the merged group. The hypergeometric marginals are the smaller-group distributions, and each original sample has exactly the same total majorant value. The optimal bound is also nonincreasing under degree elevation k -> k+1: define the elevated majorant as the expectation after deleting one of the k+1 sampled individuals uniformly. The resulting k-sample is uniform, and the bound on the sum survives. At k=N the hierarchy is exact: each sample is the population, and choose each group certificate equal to its actual objective. These statements apply to rational optima (integer rounding in computation may slightly weaken a particular certificate).

Strict improvement is possible even for N=3, k=1, three coordinates each of capacity 3, masks {1} and {2}, both f(s)=1 if s=2 and 0 otherwise. At most one coordinate can equal 2, so the coupled constant majorant 1 is valid. For each separate mask the hypothetical population marginal s=2 with probability 3/4 and s=0 with probability 1/4 produces a sample in that mask with probability 1/2. Using the common sample distribution placing probability 1/2 on coordinate 1 and 1/2 on coordinate 2 forces the expected separate majorant for each mask to be at least 3/4. The independent-mask upper bound therefore cannot be below 3/2. This is a genuine relaxation gap, not just a numerical LP improvement.

## 2. Exact certificates for chromatic curvature

Use the weighted signature polynomial and affine-pivot identity of the previous rank-five work. For total length M, z=1/(1-x), D=z*d/dz, R=(1-z)^5 h(z)>0, m_R=DR/R and v_R=D m_R,

    (1-z)^2 L''(x)/z^2 = 4+(1-z)^2(m_R+v_R-M).

For any affine rational p(z)=u+vz, the signed monomial expression

    A_p(z)=sum_(U,j) c_(U,j) z^e [4+(1-z)^2((e-p(z))^2+e-M)],
    e=sum_(i in U) l_i-j,

satisfies A_p/R=(1-z)^2 L''(x)/z^2+(1-z)^2(m_R-p)^2. Strict negativity of A_p suffices. Expand each monomial in the interval variable, retain degree 6, bound the omitted signed Taylor tail outward, and convert the retained polynomial to Bernstein form as in Agent17's method. Round upper coefficient tables outward at scale 2^40. Each resulting integer coefficient objective is a sum of signed subset-sum tables after fixed-total complement grouping. Apply the coupled theorem to each coefficient. If all upper bounds are strictly negative, the whole interval is certified.

SciPy/HiGHS only proposes majorants, using either the full LP or successive population-row separation. Every proposal is rounded to integers. For each group, compute every exact slack (integer numerator, denominator binom(N,k)); adding ceil(-min slack / binom(N,k)) to all its coefficients repairs all rows, because the weights sum to binom(N,k). Recheck every population row and the maximum over every common sample. Integer sums use int64 only under an absolute-value bound, otherwise Python integers. Thus a floating LP status cannot cause acceptance. Integer interpolation between endpoint Bernstein certificates is a cheap proposal for intermediate coefficients; it too is repaired and checked. Group selection is heuristic, but acceptance is not. A failed bound proves nothing.

For M=55, the middle axis [1/2,949/1024] is covered by the 21 rational subintervals listed in the script. The low and high ranges are inherited rigorous envelopes: the NBC O-sequence comparison gives E[J(J+1)]<=40<d=M-5 when z<=1/2; Agent44's uniform n<=51 high-z bound covers z>=949/1024. The new certificates use these previous results rather than reproving them.

## 3. Completed families

Fix lengths 0,1,2 (zero-based) to 1,2,9 in the canonical signature lists. All remaining lengths run from 1 to L and their total is 43. The whole axis was certified for these cases:

| core | L | labelled vectors | Bernstein coefficients | coupled coefficients | largest accepted integer upper bound |
|---|---:|---:|---:|---:|---:|
|24|9|2,132,496|147|41|-373366894|
|36|8|586,056|147|0|-154016607|
|53|8|586,056|147|0|-3130677189|

Total 3,304,608 labelled vectors, not disjoint graph-isomorphism classes; they may overlap other previously proved regimes. These particular marked length-nine families were outside Agent17's length-at-most-eight families. The broad core-24 case uses 6 coupled degree-three and 35 coupled degree-four coefficient bounds; 29 single degree-three and 77 single degree-four bounds. In addition at z=4/5, the broader L=9 boxes of all three cores give exact negative repaired paired-degree-three bounds even though the singleton-degree-three proposals give positive bounds (not a proof of the singleton optimum). The singleton/paired scaled bounds are approximately (0.060065,-0.006137), (0.093057,-0.004402), (0.054865,-0.013549) respectively. The full-axis L=9 cases for cores 36 and 53 are not claimed here.

All 441 coefficient bounds were replayed using exact integer checks without solving an LP, including the contiguous rational interval partition and combinatorial labelled counts. Local certificate JSON SHA-256 digests (diagnostic, not required for reproducibility):
* core 24 L9: b1fb79d8251990de2555b6dc61e5a5f044cf0ac601b04161ae75fb582de9477f
* core 36 L8: 759645ad7da41027ba055e182d6442ee1cf541492c7585f4be13f2710c7bcac1
* core 53 L8: b276232b8579fdc4bd327df3075904c63a1f74f49c5964648d4cbd4453ec782b

## 4. Reproduction

From sims/ use Python with scipy/numpy and the existing rank5_joint_sample_agent17.py and rank5_poly_axis_agent17.py. Their source blobs at derivation were 0ceebfb963350311a85467e326b919519920b8c1 and b49ed8d79bca499b3640539ba8f13cbc0ec11ae3. The new source is rank5_coupled_sample_agent11.py (locally tested and byte-identical blob 2e574759abed3d76fb322a0c28f125e39e88180c).

    python rank5_coupled_sample_agent11.py 24 55 9 9 c24.json
    python rank5_coupled_sample_agent11.py 36 55 9 8 c36.json
    python rank5_coupled_sample_agent11.py 53 55 9 8 c53.json
    python rank5_coupled_sample_agent11.py replay c24.json
    python rank5_coupled_sample_agent11.py replay c36.json
    python rank5_coupled_sample_agent11.py replay c53.json

Optional trailing integer limits the number of new intervals per invocation; completed intervals are saved atomically to the named JSON and subsequent invocations resume. The generator's LP proposals may differ by solver version; only an exact negative integer certificate counts. The raw local JSONs (about 2 MB) are not embedded in this commit; the reproducible generator and integer replay are provided. The local run used equivalent local copies of the previous exact polynomial-table and signature routines; independent repository-side rerun remains desirable. This is a method and partial-family advance, not a new order threshold. The unrestricted rank-five minimum remains in 44..52; next target: eliminate a complete maximum-length regime using coupled certificates or sharper conditioning.
