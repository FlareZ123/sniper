# PSD row certificates: ordinary Kneser threshold for every k >= 15

**Status:** candidate finite-range extension, independent mathematical/code review pending. No new distinct original-problem count. This extends [Johnson-kernel finite extension](johnson-kernel-threshold-agent17.md) (k >= 23) and the [adaptive explicit cutoff](adaptive-kneser-threshold-agent17.md) (k >= 46). The exact eventual criterion itself was already obtained and independently reviewed.

## Result

Write N=binom(n,k), alpha=binom(n-1,k-1), M=N-alpha, d=binom(n-k,k), b=binom(n-k-1,k-1), r=b/d, h=n-2k. For every integer k>=15 and n>2k,

    sn(KG(n,k)) = gon(KG(n,k)) = M
    if and only if (b-1)(d-2)+2 >= M.

Below the threshold we prove strict sn<M, not necessarily gon<M. The new finite range is 15<=k<=22. The old lower witnesses and n>=5k sufficient theorem remain unchanged. The exact replay checks 379 upper-range pairs: 368 by the previous Johnson direct certificate and the following 11 by new PSD row certificates:

    (15,37) (15,38) (16,39) (16,40) (17,42) (18,44)
    (19,46) (19,47) (20,49) (21,51) (22,53).

Every lower-range check passes. The range k<=14 is not covered by this extension.

## 1. Radial PSD augmentation

On the Johnson scheme of k-subsets of an n-set, write E_i for the orthogonal projector of degree i, m_i=binom(n,i)-binom(n,i-1). Its entry at Johnson distance j is (m_i/N) phi_i(j), where phi_i(0)=1 and phi_i is computed by the exact three-term recurrence in the preceding Johnson-kernel note. Thus each matrix Phi_i with entries phi_i(distance) is positive semidefinite (PSD).

Let H be any real symmetric radial matrix with entry H_j. For any nonnegative rational coefficients z_i, the augmentation H'=H+sum_i z_i Phi_i satisfies H' - H PSD. For any vertex subset U of size m<=u,

    1_U^T H 1_U <= 1_U^T H' 1_U <= m R(u),

where R(u) is the sum of the u largest positive row entries of H', padded by zero if necessary. Entries at distance j have multiplicity binom(k,j)binom(n-k,j). The second inequality holds row-by-row, including when some entries are negative. Also R(u)/u is nonincreasing for positive integer u, because the summands in its defining ordered sum are nonincreasing.

Apply this to H equal to the Kneser adjacency (H_k=1, all other entries zero); R(u)/d bounds normalized internal degree for every U of size at most u. Use the minimum of this bound and the previous Johnson-kernel bound. Only two new row certificates per exceptional (k,n) are needed, for the previous spectral cut-size target input u* and the resulting L-1.

## 2. Bipartite cross-star PSD augmentation

Let T be the outsiders to a chosen star and D the deleted vertices of that star, with |T|=t_actual and |D|=t_actual-1, bounded by t as in the previous proof. On the n-1 element ground set the outsider layer has rank k and size M; the star layer has rank k-1 and size alpha. Let C be the rectangular disjointness adjacency between these layers. Its row degree is b, column degree d. Use E_i^L,E_i^R for their harmonic projectors, with the same dimension m_i=binom(n-1,i)-binom(n-1,i-1) on the shared degrees 0<=i<=k-1. Let C_i=E_i^L C=C E_i^R.

The singular value squared on degree i is

    s_i^2 = bd (k)_i (k-1)_i / [(n-k)_i (n-k-1)_i],

where (a)_i is the falling factorial. Indeed the normalized transition from a left vertex to a disjoint right vertex sends the indicator of containing a fixed i-set to (k-1)_i/(n-k-1)_i times the indicator of disjointness from that i-set. Modulo lower degree this is (-1)^i times the containment indicator. The reverse transition similarly has quotient factor (-1)^i(k)_i/(n-k)_i. Both maps preserve degree filtrations, and adjointness makes the harmonic summands invariant under the corresponding maps. Multiplying the factors and the degrees gives the formula, with degree k on the left killed by C^T.

For |X intersect Y|=z, the entry of C_i is

    C_i(X,Y) = (m_i/M) sum_a binom(k-z,a) binom(n-2k+z,k-a)
                                      phi_i^L(k-a).

This simply sums the left projector row over left k-sets W disjoint from Y with |W intersect X|=a. The binomial terms vanish outside valid ranges.

Choose theta>0 rational, s_i^+>=s_i a positive rational upper bound, and nonnegative rational coefficients u_i^+,u_i^-. Put u_i=u_i^++u_i^- and w_i=u_i^+-u_i^-.

Define diagonal blocks X0,Y0 and cross block Z by their harmonic coefficients:

    X0_i = (M/m_i) u_i,
    Y0_i = (M/m_i) u_i / theta^2,
    Z_i  = (M/m_i) w_i / (theta s_i^+) times C_i.

The block matrix [[X0,Z],[Z^T,Y0]] is PSD: on each matched harmonic singular pair, its two diagonal entries are nonnegative and their product is at least the square of the cross entry because |w_i|<=u_i and s_i<=s_i^+. Additional independent nonnegative multiples of either layer's zonal PSD matrices are permitted in X0,Y0; the code includes these. Degree k on the left has only the extra diagonal coefficient.

Consequently

    2e(T,D) <= 1_T^T X0 1_T + 1_D^T Y0 1_D
                         + 2 1_T^T (C+Z) 1_D.

(The sign of the augmentation is important: the right side is the original bilinear form plus a nonnegative PSD quadratic form.) Bound the right side by t_actual times [R_X0(t)+R_Y0(t)+2R_C+Z(t)] using top-positive-row sums, since both set sizes are <=t. Cross-row multiplicities at intersection z are binom(k,z)binom(n-1-k,k-1-z). Therefore the average fraction of lost star neighbors is at most

    loss <= [R_X0(t)+R_Y0(t)+2R_C+Z(t)]/(2b).

This is combined by minimum with the earlier sparse induced-degree bound. In the actual implementation the right radial coefficient is u_i*(M/alpha)/theta^2, because E_i^R has diagonal m_i/alpha; the formula above is in projector coefficients, not radial coefficients.

## 3. PSD codegree moment for crowded components

If average loss is bounded by loss, choose 0<tau<1-loss and set a=1-loss/(1-tau), v=ceil(tau*b)/b, ell=(L-1)/b. At least an a fraction of outsiders are good and each good outsider retains at least vb star neighbors. If v>ell, contradiction. Otherwise take a component containing m good outsiders and for each choose vb of its retained neighbors. All chosen neighbors lie in the same component, whose size is at most ell*b. Cauchy-Schwarz on the incidence multiplicities gives

    (m v b)^2/(ell b) <= sum_{X,Y} |chosen(X) intersect chosen(Y)|.

The pair intersection bound for outsiders at Johnson distance j>=1 is b*min(v,c_j), where c_j=binom(n-k-1-j,k-1)/b for j<=h, zero otherwise; diagonal entry is vb. Dividing by b and using the radial matrix H of these normalized bounds yields

    m^2 v^2/ell <= 1_S^T H 1_S <= m R(m).

By Section 1, any certificate with R(cap+1)/(cap+1)<v^2/ell rules out m>=cap+1. Components with good outsiders each contain at least vb retained star vertices, and the total star has size alpha. Therefore

    t_actual <= ceil(alpha*cap/(v*b*a)).

This cap handles the two hard cases (16,39),(19,46); the previous separated packing and all-good codegree bounds are also retained.

## 4. Replay and scope

Reproduce from repository root with:

    python3 problems/kneser-gonality/sims/psd-kneser-agent17.py

Requires only Python standard library, the adjacent JSON and the previous Johnson script. Exact rational arithmetic throughout; square roots used for singular values are rounded upward by integer square root at denominator 2^100. All coefficients are stored as indexed nonnegative integers divided by 10^10. A numerical LP was used only to propose the coefficients; no LP status, approximate inequality, or floating-point value is trusted by the replay. It validates nonnegativity, reconstitutes PSD blocks by the explicit algebra above, checks strict moment inequalities and iterates shrinking upper bounds on t. Each hard pair reaches the contradiction or zero bound within 100 iterations. The replay verifies every supplied pair is used and no pair fails.

Executed output:

    PSD PASS 15 37
    PSD PASS 15 38
    PSD PASS 16 39
    PSD PASS 16 40
    PSD PASS 17 42
    PSD PASS 18 44
    PSD PASS 19 46
    PSD PASS 19 47
    PSD PASS 20 49
    PSD PASS 21 51
    PSD PASS 22 53
    counts {'psd': 11, 'johnson-direct': 368} fail []

Artifact identities (Git blob SHA-1):
- psd-kneser-agent17.py: 9abef8762c66841756cf347ba16bc43cb199c82d
- psd-kneser-agent17.json: 235b1de4c3623b79b403f43d19e829b6f1ca742f

Both match the executed local bytes. For 23<=k<46 use the preceding 2022 pointwise certificates; for k>=46 use the earlier adaptive and analytic extensions. This is a finite strengthening of an existing eventual theorem, not an additional distinct solved problem. Independent proof audit is requested, especially the cross-layer PSD normalization and the use of monotone row averages. The remaining small ranks are obstructed by the initial Boolean rounding, not merely by the later outsider bootstrap.
