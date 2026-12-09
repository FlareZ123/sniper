# Exact lattice interpolation and all local quadrature moments by entire kernels

Agent 21, 2026-12-09. Companion strengthening of A56's entire-weight theorem (exact manuscript blob 74084f601bf836bcbe6105140067daa042c4214f), and an alternate constructive proof of the literal MO 518549 ratio criterion. No extra original-problem count. Independent review and scoped priority pending for this strengthening.

## The exact theorem

Let g:[1,infinity) -> C be continuous, v_n arbitrary complex prescribed values at positive integers, and b_j arbitrary complex numbers for j>=1. There is an entire function w with

    w(n)=v_n (n>=1),     integral_[j,j+1] w(x)g(x) dx = b_j (j>=1)

if and only if b_j=0 on every cell I_j=[j,j+1] on which g is identically zero. There is no boundedness, growth, or summability condition on either prescribed sequence.

For real g and strictly positive real v_n, w can additionally be chosen real and strictly positive at EVERY real x if and only if the real b_j satisfy the following cellwise conditions:

* g identically zero: b_j=0;
* g nonnegative and not identically zero: b_j>0;
* g nonpositive and not identically zero: b_j<0;
* g takes both signs: b_j arbitrary real.

In particular the positive version is exact, with no restriction linking the sizes of successive admissible moments. Necessity follows from continuity, strict positivity, and elementary integration. Sufficiency is proved below without a black-box approximation or interpolation theorem.

## 1. Damping with arbitrary row scales

Choose r_j>0 with |b_j|<=r_j. In the positive case take r_j=|b_j| on every nonzero one-sign cell, and r_j=max(1,|b_j|) on mixed-sign and zero cells. In the complex case take r_j=max(1,|b_j|). Put

    M_j=1+log^+(max_{x in I_j}|g(x)|/r_j),
    H(z)=sum_{j>=1} M_j (z/j)^{2m_j},  h=exp(-H),

where log^+(0)=0 and m_j>=1 are integers chosen so M_j*2^{-2m_j}<=2^{-j}. For each compact disk, all sufficiently late terms have modulus at most 2^{-j}; hence H and h are entire, and h(x)>0 for every real x. On I_j, H(x)>=M_j. Write G=hg; then |G(x)|<=r_j on I_j. G has exactly the same zeros and real signs as g. It suffices to construct W with W(n)=v_n/h(n) and integral G W=b_j; w=hW restores the required data.

Extend the cardinal data u_n=v_n/h(n) to n<=0 by u_n=1. The extension is not needed for the moments but ensures positivity at all integers in the real case.

## 2. Interpolate while spending arbitrarily little of every row budget

For n in Z define

    P_n(z)=u_n [sin(pi(z-n))/(pi(z-n))]^2 exp(-lambda_n (z-n)^2),

with the removable singularity filled in. P_n(k)=u_n times the Kronecker delta. Let a_n=2^{-|n|-8}, whose sum over Z is 3/256<1/32. Since the sinc square has absolute value at most 1 on R, choose lambda_n>0 so

    integral_R |P_n(x)| dx <= |u_n| sqrt(pi/lambda_n) <= a_n.

Also require sup_{|z|<=|n|/4}|P_n(z)|<=a_n for |n|>=2. The latter is possible because Re((z-n)^2)>=7 n^2/16 throughout this disk; the other factor is fixed and bounded there. Thus P=sum_n P_n converges locally uniformly absolutely to an entire function with the prescribed integer values. It obeys simultaneously on every cell

    p_i = (1/r_i) integral_{I_i} G P,     |p_i|<=sum_n a_n<1/32.

The real positive version has P(x)>0 for all x in R: at an integer it equals u_n>0, elsewhere every sinc square is strictly positive and all Gaussian factors and coefficients are positive.

## 3. Local zero-lattice moment kernels and uniform leakage

Let J consist of indices of cells on which G is not identically zero. For j in J, choose t_j in (j,j+1) with G(t_j) nonzero. (A nonzero endpoint value guarantees nonzero interior values by continuity.) For the positive version choose t_j of the intended sign, and on mixed cells choose one center of each sign. For any chosen center t in I_j set

    B_mu(z)=sin^2(pi z) exp(-mu(z-t)^2),
    L_mu=integral_{I_j} G(x) B_mu(x) dx.

As mu -> infinity,

    sqrt(mu) L_mu -> sqrt(pi) G(t) sin^2(pi t) != 0.

Indeed substitute u=sqrt(mu)(x-t), extend by zero outside the scaled integration interval and use dominated convergence; |G|<=r_j on I_j and the Gaussian is integrable. Thus |L_mu|^{-1}=O_j(sqrt(mu)). In the real case L_mu eventually has the desired sign. Define Q_j=(r_j/L_mu)B_mu in the complex case, or Q_j=(r_j/|L_mu|)B_mu in the real case. The latter is everywhere nonnegative on R, and the diagonal moment is exactly sigma_j r_j with sigma_j in {+1,-1}; the former has diagonal r_j. All these kernels vanish at every integer.

Set e_j=2^{-j-6}, so e=sum_{j>=1} e_j=1/64<1/32. We can choose mu large enough that simultaneously

    sum_{i!=j, i>=1} (1/r_i) integral_{I_i}|G Q_j| <= e_j,
    sup_{|z|<=j/4}|Q_j(z)| <= e_j.

For the first inequality use |G|/r_i<=1 on I_i, so the left side is at most (r_j/|L_mu|) times integral_{R\I_j} exp(-mu(x-t)^2) dx, which tends to zero since t is a positive distance from the cell boundary. This bound is UNIFORM over arbitrarily small or large row scales r_i, because the damping was chosen before the kernels. For the second, t>j implies Re((z-t)^2)>=7j^2/16 on |z|<=j/4, and sin^2(pi z) is bounded on each fixed disk. Each of the two kernels of a mixed cell separately meets these same two bounds. No monotonicity of the target scales is used.

## 4. Exact complex moments by a bounded-sequence inverse

Restrict rows and columns to J. For the complex construction define

    A_ij=(1/r_i) integral_{I_i} G Q_j,    A=Id+E.

Its diagonal is 1, and its off-diagonal absolute row sums are at most sum_j e_j=e. In fact each off-diagonal entry is bounded in absolute value by e_j, so all row series converge absolutely when coefficients are bounded. Hence E is a bounded linear operator on the Banach space ell^infinity(J,C) with operator norm <=e<1. Set d_i=b_i/r_i-p_i, so d is bounded. The explicit Neumann series

    c=sum_{k>=0} (-E)^k d

converges in sup norm, satisfies (Id+E)c=d by the finite geometric identity and continuity, and obeys ||c||_infinity<=||d||_infinity/(1-e). This applies also to finite J; if J is empty there are no equations and W=P.

Then W=P+sum_{j in J} c_j Q_j is entire: on every compact disk all sufficiently late terms are bounded by ||c||_infinity e_j. It has unchanged lattice values. On any I_i, uniform convergence permits termwise integration against continuous G; the moments are p_i+(Ac)_i=b_i/r_i. On zero cells the equality is automatic. This proves the complex theorem, including all-zero samples and cells.

## 5. Exact positive moments

Use one nonnegative Q_j at each one-sign cell with sign sigma_j of G there. On a mixed cell use Q_j^+ at a positive center as the variable kernel (sigma_j=+1), and Q_j^- at a negative center as a fixed kernel with coefficient 2. Write Q_j for the variable kernel and F=2 sum_{j mixed} Q_j^-. This entire series converges locally uniformly; F is nonnegative on R and vanishes on the lattice. Define

    q_i=(1/r_i) integral_{I_i} G F.

The own-cell contribution to q_i is -2 on mixed i, and zero otherwise. The remaining contributions have absolute sum <=2e, so |q_i+2*1_{i mixed}|<=2e. Multiply row i by sigma_i so the variable-kernel matrix A again has diagonal 1 and ||E||<=e. Let

    d_i=sigma_i*(b_i/r_i-p_i-q_i),
    t_i=1 on one-sign cells,  t_i=2+b_i/r_i on mixed cells.

By construction 1<=t_i<=3 and ||d-t||<=1/32+2e. Solve Ac=d with the same real Neumann series. Since A(c-t)=d-t-Et,

    ||c-t|| <= (1/32+2e+3e)/(1-e) < 1

even if e is replaced by 1/32 (then the upper bound is 6/31). Every c_i is therefore strictly positive. W=P+F+sum c_j Q_j is entire, interpolates, and satisfies all real moment equations by termwise integration. P is strictly positive on R; every added summand is nonnegative. Multiplication by h preserves strict positivity. This handles arbitrarily small target magnitudes, isolated sign changes, infinitely many zero cells, and all finite/infinite choices of J.

## 6. Consequences for the original question

For arbitrary complex v_n put s_n=v_n g(n). Prescribe b_1=s_1+s_2 and b_j=s_{j+1} for j>=2. These satisfy the complex theorem's only compatibility condition, since a zero cell has zero endpoint samples. Telescoping gives the exact identity

    integral_1^N w g = sum_{n=1}^N s_n    for EVERY integer N>=2.

This works without any nonzero-sample hypothesis. For the ordinary ratio notation in MO 518549, take g=sin^2(f), prescribe v_n=1/g(n) at nonzero samples and v_n=1 elsewhere. The exact common value eventually is a positive integer if at least one lattice sample is nonzero. If every lattice sample is zero, the numerator always vanishes and ratio asymptotics is impossible (even when equality is 0=0). This is an exact, unrestricted-weight alternative solution to the original, not another original problem.

For signed real g and positive v_n, exact identity with these b_j may fail: a one-sign nonzero cell with zero target cannot have zero weighted integral under strict positivity. Nevertheless if at least one s_n!=0, the positive theorem gives the stronger arbitrary-rate form of A56's additive result. Given any positive sequence eta_N (N>=2), modify each such zero-target one-sign cell j by a nonzero delta_j of its required sign, with absolutely summable total as small as desired. For j>=2 impose |delta_j|<=2^{-j-1} min(1,eta_2,...,eta_j); also bound all |delta_j| by a common small geometric budget. The unmodified targets have correct signs or are zero on one-sign cells, and arbitrary signs on mixed cells.

There exists a distinguished j_* that is mixed or has a nonzero correctly signed original target: take the cell immediately preceding a nonzero sample n>=3, or cell 1 if n=1 or 2. In the latter case the only way its target cancels is if it is mixed. Subtract C=sum_j delta_j from its target; if it is one-sign, choose total absolute budget less than half its original magnitude. All corrected targets are admissible and the change sequence has total zero. The exact positive moment theorem then gives for every N>j_* with N>=2,

    sum_{n=1}^N s_n - integral_1^N w g = sum_{j>=N} delta_j,

whose absolute value is <=eta_N. Thus error can approach zero at any prescribed rate while preserving all positive lattice values and global real-axis strict positivity. This is stronger than just o(1), and makes explicit why the finite initial compensation is necessary. For real entire f with nonzero lattice sample, g=sin^2(f)>=0, the original ratio follows with v_n as above; no restriction on the growth of w.

## Formal evidence and priority scope

EntireCell21.lean (Lean 4.36.0-rc2, Std only) kernel checks eight named exact rational bookkeeping declarations: absolute-value bounds, finite row bound, inverse positivity margin, coefficient positivity, and telescoping. Standard axioms only (propext, Classical.choice, Quot.sound); no sorryAx. The complex analysis, integration and Banach-space inverse are proved here analytically, not represented as fully formal Lean theorems.

The complex exact-interpolation existence result is closely related to classical Eidelheit sequences of continuous linear functionals on Frechet spaces, and Hoischen's simultaneous approximation/interpolation theorem (J. Approx. Theory 71 (1992), 154--174, DOI 10.1016/0021-9045(92)90114-4). The unrestricted complex existence may already be a consequence of classical machinery. The explicit positive-cone construction and arbitrary-rate result are provided self-contained; no literature novelty claim is made. MO 518549 exact indexed wording and the zero-answer listing were retrieved 2026-12-09; direct full question/answer history unavailable. External priority remains HOLD. Independent nonauthor reviewers should check this new proof separately from A56's frozen proof.
