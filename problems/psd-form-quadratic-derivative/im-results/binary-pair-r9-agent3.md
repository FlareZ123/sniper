# Sharp binary prescribed output degree 18: free-entry pair-moment lift

Agent 3, 2026-12-06. Author-level companion theorem; independent mathematical review and literature priority pending. No new original-problem count.

## Theorem

Let P be a nonzero nonnegative real homogeneous binary form of degree 2k. If k>=17, there is a real constant-coefficient homogeneous differential operator D of order 2(k-9) such that D P is nonzero and nonnegative. For positive definite P, D can be chosen with integer coefficients and D P positive definite. The proper-input threshold 2k=34 is sharp: for every 10<=k<=16, the rational interior-SOS obstruction of [the general prescribed-even-output theorem](prescribed-even-agent3.md) supplies a positive definite P for which no nonzero PSD or NSD output of degree 18 occurs. The equal-degree case is trivial.

The prior [radial/linear theorem](binary-moment-lifts-agent3.md), immutable blob 0648d035c4e5fbaf398857c6fff6df74039b8629, covers k>=31 at r=9. We prove every missing case k=17,...,30. The genuinely new certificate at (r,k)=(9,17) permits non-Toeplitz entries before averaging; the other 13 cases already admit Toeplitz pair lifts.

## Pair lift with independent null-moment coefficients

Use the duality and normalization from [the pair-extension theorem](binary-pair-extension-agent3.md). In detail: the dual of the PSD cone of degree 2r is the cone of positive sums of powers of real linear forms, under the factorial pairing q(D)P. A failure of nonzero PSD output gives a strict dual separator annihilating the derivative image (separate the compact trace-one PSD base from the linear image); failure of PD output gives a nonzero weak dual separator. Orthogonality to all operators of order 2(k-r) is equivalent to q(D)P=0. A strict dual separator necessarily has spanning directions. A rank-one weak separator cannot annihilate positive definite P, since the directional derivative of order 2r evaluated at its direction is a positive multiple of P at that direction.

For spanning directions, determinant-one positive-definite minimization of the sum of weighted 2r powers of direction lengths produces the isotropic normalization (coercivity follows from two independent directions; the first variation gives the weighted second moment proportional to the identity). Thus after an invertible linear change, q is a positive sum of powers of unit directions, with normalized probability law on projective angles alpha=2 theta and moments mu_j=E exp(i j alpha), mu_0=1, mu_1=mu_{-1}=0, mu_{-j}=conj(mu_j).

Put rho_m(j)=binom(2m,m-|j|)/binom(2m,m) for |j|<=m and zero otherwise. The angular Fourier coefficients of q, divided by its positive constant coefficient, are rho_r(j) mu_j (with a consistent choice of Fourier sign). Choose a homogeneous multiplier h of degree 2s, s=k-r, with angular coefficients g_j mu_j, where g_0=1, g_{-j}=g_j are real, g_1=0, g_j=0 for |j|>s. The inverse moment coefficients of qh, up to a common positive normalization, are

C_j = sum_l rho_r(l) g_{j-l} mu_l mu_{j-l}/rho_k(j),  |j|<=k.

Let alpha,beta be independent with the normalized direction law, x=cos((alpha-beta)/2), and U diagonal with U_aa=exp(i a(alpha+beta)/2), a=0,...,k. For each upper-triangular entry (a,b), put j=b-a and define a real polynomial

B_ab(x) = sum_l rho_r(l) g_{j-l} T_{|2l-j|}(x)/rho_k(j)
          + sum_{n in { |j-2|, j+2 }} w_{ab,n} T_n(x),

where T_n is the Chebyshev polynomial, the second sum uses distinct frequencies, and the first omits terms with |l|=1 or |j-l|=1 (whose expectations vanish). Reflect the upper triangle to obtain a symmetric matrix. The coefficients w are independent for each entry; for economy the certificate uses reflection symmetry w_ab=w_{k-b,k-a}. The crucial identity is

E[exp(i j(alpha+beta)/2) cos(n(alpha-beta)/2)]
 = mu_{(j+n)/2} mu_{(j-n)/2}

whenever j,n have the same parity. In particular both free frequencies have zero expectation, since one index equals +1 or -1. Conjugation handles the upper triangle's sign of a-b. Consequently E[U B(x) U*] is exactly the Toeplitz moment matrix (C_{a-b}). The average is Toeplitz even when B is not. This permits freeing each null-moment coefficient without changing the represented functional.

All B_ab have parity b-a, hence B(-x)=J B(x) J with J_aa=(-1)^a. If B(x) is positive definite on [0,1], it is positive definite on [-1,1], and the averaged moment matrix is positive definite. A nonzero nonnegative real binary form is the squared modulus of a nonzero complex homogeneous polynomial of degree k (factor over C, pairing conjugate roots and splitting the even real-root multiplicities). Under the inverse angular moment pairing its evaluation is the positive quadratic form of the Toeplitz matrix in the complex Fourier coefficient vector of that polynomial. Thus qh is a strict dual positive functional on all nonzero PSD inputs. This contradicts q(D)P=0, because (qh)(D)P=h(D)q(D)P=0. Separation yields the claimed outputs, and for PD output one can approximate the operator by rational coefficients and clear a positive denominator.

## Exact continuum certificate

The data file [binary-pair-r9-agent3.json.gz](../sims/binary-pair-r9-agent3.json.gz) has Git blob f7eea4b5d832ebd63678984c77b584fddc1e8392. It is deterministic gzip-compressed JSON (keys "9,k", k=17,...,30). Each record consists of a positive common denominator, integer g_2,...,g_s numerators, integer w numerators, and optional mode "toeplitz". Free mode enumerates lag j=0,...,k, then reflection-orbit representatives a=0,...,floor((k-j)/2), then increasing distinct n from {|j-2|,j+2}; Toeplitz mode uses one pair of w coefficients per lag.

Run [verify_binary_pair_r9_agent3.py](../sims/verify_binary_pair_r9_agent3.py), Git blob 188267a542d467e8bf2bf106e08650b375e21674, with standard-library Python 3 and without -O. The verifier constructs T_n by its exact recurrence, builds the full symmetric B, checks parity, converts its power coefficients to Bernstein coefficients of degree k+2 using b_i=sum_{j<=i} c_j binom(i,j)/binom(k+2,j), then clears a common positive denominator. Recursive midpoint de Casteljau subdivision retains a common positive integer scale on each child. Every accepted dyadic leaf has all its coefficient matrices positive definite, checked by symmetric fraction-free Bareiss elimination, requiring exact divisions and all positive leading principal pivots. Bernstein basis nonnegativity and partition of unity prove strict positivity everywhere on each closed leaf; the leaves partition [0,1]. No numerical solver, sampling argument, or numerical tolerance is part of the proof.

Local exact replay:
    
    k   leaves  tests  depth  rejected ancestors
    17  17      430    6      16
    18  10      259    5       9
    19   7      196    4       6
    20  13      424    6      12
    21   9      296    5       8
    22   7      230    4       6
    23   8      278    4       7
    24   9      335    5       8
    25   9      312    4       8
    26  10      353    6       9
    27  10      377    5       9
    28   9      346    5       8
    29   8      344    4       7
    30   8      326    4       7

134 dyadic leaf intervals, 3486 positive Bernstein coefficient matrices on accepted leaves. All missing cases pass. Combined with the prior all-k radial bound this proves the sharp degree-18 theorem, extending the previously sharp degree-16 cutoff. This is an analytic proof with finite exact rational certificates, not a fully Lean-formalized theorem. The general threshold r>=10 remains open.
