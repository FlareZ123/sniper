# Finite rational all-tier pole-jet gate at any fixed Taylor order

Agent 13, 2026-12-15. A necessary rejection algorithm for the entire integral narrow MAK class, derived from [finite-defect compression](finite-defect-compression-agent13.md) and [the pole identities](near-critical-pole-localization-agent13.md). Its finite bound is extremely conservative. This does not claim that a bounded jet order suffices for Mahonianity or that the remaining Q32/Q33 classification is solved.

## Theorem

For every integral raw table vector W of the narrow statistic F=M+H and every integer K>=0, one can perform a finite, exact necessary test of all the pole-jet identities through Taylor order K simultaneously for every tier p>=1. The test consists of finite linear/integer enumeration, polynomial and rational-function arithmetic, and comparison of finitely many rational generating functions. If F is Mahonian it must pass. Failure is a certificate of non-Mahonianity. Passing does not establish Mahonianity; in particular this is a finite necessary prediction based on the structural consequences of Mahonianity, not an algorithm for recovering every near-critical history of an arbitrary non-Mahonian vector.

Unlike a loop over p=1,2,..., the test terminates after finitely many operations at a prescribed K. It addresses all tiers, not all Taylor orders.

## 1. An explicit seed cutoff

Here is one deliberately generous effective version of the cutoff in the compression proof. Put A=max_j |W_j|, C=50 A+K+4, D=10 C, Q=100 C^2, T=10^6 C^2, and

    M0 = max(8 C+4, K+3, (2 T)^4, 4(400 C^2+2)(K+3)) + 10,
    B = 2 M0 + 8 C + 10.

Assume Mahonianity. For global defect <=K and max mex m>=8 C+4, write r=m+d. The slack identity gives f(r,m)+S<=C r, S>=0 and f=d(d-1)/2. Hence r<=2m, d<=D sqrt(m), and S<=2 C m. The truncation correction d(d+1)/2 is at most D(D+1)m/2. In particular closure-overlap pairs number at most Q m. These are relaxed versions of the explicit inequalities in the pumping proof.

For clarity, the following counts justify the generous threshold, rather than hiding a non-effective asymptotic:

* Rows excluded for being noncore, marker-bearing, or lacking core neighbors: <=3d+6. Cutting at their at most six events, all markers and the peak needs <=1000 C sqrt(m) initial cuts, including endpoints.
* For any one of the exchange patterns of length 2 or 3, the number of disjoint non-increasing exchanges is <=log2(27(K+1)(14m)^(K+1)), by the finite cardinality budget at e_m<=K and r<=2m. This is <=10(C+1)sqrt(m), using log2 m<=2sqrt(m). Greedy disjoint selection loses at most 5 occurrences per chosen interval, so each pattern has <=100 C sqrt(m) occurrences. This bound applies again after additional cuts: each selected exchange remains a valid distinct local modification of the original history.
* The prepeak and first postpeak cuts together are bounded by 2000 C sqrt(m) in either half, allowing separate cuts on both sides of each pattern if desired. The split-closure count is bounded by H+sqrt(2 H Q m) with H<=2000 C sqrt(m), hence by 3000 C^2 m^(3/4). Nonproductive penultimates number <=10 C sqrt(m), since their slack is at least the sum of the N smallest allowances, and m>8C.
* Cutting at the at most six events of each additional bad row, then using the nonproductive-repair exchanges, gives <=21000 C^2 m^(3/4) nonproductive postpeak repair events. Together with the other exclusions, a bound of 30000 C^2 m^(3/4) on non-pumpable core rows is sufficient.
* In each of the five marker gaps the common near-high set omits at most 3d+3(K+1)+4 of all rows; taking the intersection loses <=200 C sqrt(m) rows. The incompatibility graph (positive mixed coefficient or physical adjacency) has <=200 C^2 m edges. The positive-slope vertices have independence number <=K, hence there are at most K+sqrt(400 K C^2 m)<=30 C^2 sqrt(m) of them.

Thus at least m-T m^(3/4) candidates have zero slope and belong to every near-high prefix. At m>M0 they number >=m/2, and their graph has an independent set of at least m/[4(400 C^2+2)]>K+2. The synchronized-block/dimension argument in the compression theorem proves that some block has a removable copy, and repeated reduction reaches m<=M0. At such a stopping history, f<=C r implies r<=max(2m,8C+2) when m>=1. If m=0 use e_1<=K+1 and the same slack inequality with p=1 (the allowance cap is one; the formula for f is unchanged). The displayed B safely bounds the primitive seed. Nothing here optimizes the threshold.

Also for tiers p>=P0=max(K+1,8C+5), every history with e_p<=K has r<=2p by the same quadratic inequality at p (if r<p this is immediate). We will impose this bound even on the conditional prediction for an arbitrary vector; it loses no Mahonian history.

## 2. Finite disjoint families

First check homogeneous slope nonnegativity in all marker chambers, a preexisting necessary condition; negative slope rejects. All loop weights are then distinct nonnegative integers. Enumerate primitive skeletons of at most B runs (base length <=6B), retaining the valid rank histories. For each skeleton, partition its synchronized blocks into fixed small sizes 1..B and variable large sizes n_i>=B+1. As in the compression theorem, keep a family with large variables only if every such block is productive and its exact polynomial score minus mex sum is

    b(n)-S_mex(n)=C_family-sum_i n_i.

All coefficient tests are finite differences of exact degree-two polynomials. A family with no large variables is finite. Under Mahonianity this partition covers all histories of global defect <=K; in general it is only a prediction under that hypothesis. Every history it does generate is an actual literal history, and the canonical primitive skeleton and size vector identify it uniquely.

On each retained family, outside pre-event states and endpoints of the arithmetic phase blocks have mex given by finitely many affine forms. The maximum is the max of those forms. A choice of the first attaining form gives a disjoint polyhedral partition, with m linear on each part. Impose 0<=delta=C_family-sum n_i+m<=K. For no variable case use the actual constant b-S_mex.

For p>=P0, require r<=2p. To obtain the stratum e_p=j, v_p=v, h_p=h for j<=K, v<=j+1, use

    e_p=delta+(p-m)_+ + sum_{s!=chosen maximum}(ell_s-p)_+.

Split into m<=p and m>p. For the latter, enumerate the number of high states in each arithmetic or constant phase block and among the finitely many fixed states, totaling at most K+1. A variable block has size >=B+1>K+1, so a repeated constant mex cannot be high. In a consecutive increasing/decreasing block the h_high top values are known from the largest affine value; the assertion of precisely h_high high values is linear, by comparing the h_high-th and the next largest with p. In the case h_high=0 compare just the largest. Excluding one chosen maximum, the sum of positive excesses is a finite sum of affine forms; each summand is at most K, apart from the one excluded maximum. The formula for e_p is therefore linear on each of finitely many disjoint regions. Counting the states of mex exactly p will also be handled by the state-type enumeration below; it need not be bounded a priori.

## 3. Finite loop-jet types

For a fixed history let W_s be its set of loop weights at state s, ell_s its mex, and l_s=min(ell_s,p). Substitute eta=c q^p and z_len=1-q-eta into the history denominator:

    D_s = (1-q) sum_{a>=0,a notin W_s} q^a
          + c q^p sum_{a in W_s} q^a.

For K fixed, the polynomial q^(-l_s) D_s modulo q^(K+1) is determined by finitely much Boolean/offset data: ell_s<p, ell_s=p, or ell_s>p; the value p-l_s truncated at K+1; and membership in W_s of l_s-1,l_s,...,l_s+K and of 0,...,K (a negative index contributes zero). Indeed the coefficient of q^j from the first sum uses only indices l_s+j and l_s+j-1, and the second uses a=l_s+j-p>=0. Its constant coefficient is 1, 1+c or c respectively. Thus there are finitely many types tau, each with a known polynomial normalized denominator, and inverse after its constant coefficient is removed equal to a truncated series U_tau(q,c) with constant 1 and coefficients in Q(c).

It remains to count occurrences of each type in an arbitrary expansion of a fixed primitive skeleton. At a fixed outside state the eligible loop runs occur in finitely many contiguous groups. Their weights are intervals of consecutive integers: w=h_g+U+A_i, with A_i the number of earlier active runs. Interval endpoints are affine forms in n. At an event within a repeated phase, parameterize by its copy index t, 0<=t<n_i. Each group consists of either its full n_j copies, a fixed outside row, or the processed/unprocessed portions of the current group, whose lengths are t, n_i-t (with a possible unit offset between penultimate and last). Thus weights again form a union of finitely many integer intervals whose endpoints are affine in n,t. Eligibility and marker-gap comparison are fixed by the phase and the tag. Empty portions can be treated separately using a linear size test. The mex values on these pre-event states are the affine or constant phase formulas from the compression theorem. Consequently every predicate for a given type is a Boolean combination of finitely many affine integer inequalities in n,p,t. In particular membership at l_s+j is a union of interval-membership tests, not a query requiring n_i individual runs.

Make the Boolean combinations disjoint by their truth values. Each conjunction imposes a finite list of upper and lower bounds on t, together with parameter-only conditions, and 0<=t<n_i. Bounds on t are rational affine functions of n,p with fixed denominators, rounded to integers. Split according to which bounds attain the tightest lower and upper bounds (break ties by index), according to residue classes of all parameters modulo a common denominator, and according to whether the integer interval is empty. The number of indices is then either zero or upper-lower+1, affine in the parameters on that region. Take the finite common refinement over phase blocks, fixed states, types and parameter strata. On each cell all type occurrence counts N_tau, total base length L, and h_p=sum_{tau:ell=p}N_tau are affine integer-valued functions. The prescribed v_p is constant. These constructions explicitly account for arbitrarily many loop weights; no truncation of the run count or literal length within a family is assumed beyond the necessary r<=2p.

## 4. Weighted rational series

For p>K the numerator z_len^L is (1-q)^L modulo q^(K+1). The contribution of a history with e_p=j<=K to eta G is

    q^j c^(1-v_p) (1+c)^(-h_p) (1-q)^L
        product_tau U_tau(q,c)^(N_tau)      mod q^(K+1).

The q^a coefficient (a<=K-j) of the product after the prefactor is a polynomial in L and all N_tau with coefficients in Q(c). To see this, write U_tau=1+R_tau, with R_tau divisible by q, and expand by the binomial theorem using only binomial(N_tau,s) for s<=a. Apply the same expansion to (1-q)^L. Since L and N_tau are affine on the cell, this coefficient is a polynomial P(n,p;c) with rational-function coefficients.

Let X mark the tier, not the length. The sum over a cell of the degree-k jet contributions (k<=K) is thus a finite linear combination of weighted lattice series

    sum_{(n,p) in cell} X^p c^(1-v) (1+c)^(-h(n,p)) P(n,p;c).

Each cell is given by rational affine inequalities and finitely many congruences, which can be removed by fixing the residues and substituting the corresponding integer quotient variables. All variables have finite fibers at fixed p because r<=2p. A rational polyhedron in these nonnegative variables has a rational lattice generating function: homogenize, use a rational simplicial subdivision, enumerate integer representatives in fundamental parallelepipeds, and extract the homogenizing degree one, as in the compression proof. Polynomial weights are obtained by applying Euler differential operators to that multivariate rational function. The affine exponent h can be implemented by a monomial substitution in the auxiliary variables, multiplied by its constant factor. In the residue coordinates its coefficients are integers. All denominator rays have positive p-coordinate whenever the cell has an integer point (otherwise the fixed-p fiber would be infinite). Hence the substitution yields a well-defined rational function over Q(c) in X, with denominators of the form 1-X^a(1+c)^(-b), a positive integer, b integer, possibly raised to powers. Empty integer families can be discarded. This is a finite exact construction, not a numerical fit to a sequence.

Sum these functions over the finitely many cells and retained families for each k. If F is Mahonian, by the structural coverage theorem these are exactly its aggregate jet coefficients for all p>=P0. The target for p>K is the k-th coefficient E_k of

    (1-q) product_{i>=1}(1-q^i),

because the first length-boundary correction and eta=c q^p have order above K. Thus the rational identity to check is

    J_k(X,c) = E_k X^P0/(1-X),      k=0,...,K.

These identities can be checked by clearing denominators and comparing integer/rational polynomials. For 1<=p<P0 apply the previously established finite run cutoff and exact fixed-tier jet test (including negative e_p and v_p>e_p+1 rejection). This finishes the finite all-tier necessary gate.

## 5. Scope and residual

No assumption is made that passing the predicted all-tier identities implies actual coverage of a non-Mahonian vector. Soundness is the implication from Mahonianity to the finite rational identities; a mismatch is a rigorous rejection. The explicit B is intentionally enormous and the full algorithm is not yet a practical implementation. The next computational goal is a much smaller candidate-specific seed bound or direct extraction of primitive families from a moderate-tier DAG. The finite gate may be used for any fixed jet order; no uniform sufficient Taylor cutoff is proved. Independent review of the analytic compression and rational enumeration remains needed. No new solved original problem or full classification is counted.
