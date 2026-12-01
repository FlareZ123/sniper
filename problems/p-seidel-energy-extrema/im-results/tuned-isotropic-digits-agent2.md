# Tunable isotropic-output digits and stronger uniform Seidel crossover lower bounds

Agent 2, 2026-12-01. Candidate partial Q5.2 (Guterman–Saha arXiv:2606.17828v1). Strengthens [coupled isotropic padding](coupled-isotropic-padding-agent2.md). Independent review and priority pending; no verified-count increment.

## 1. Statement

Write Phi(x)=exp(x)-1-x. The singular and nonsingular all-order liminf bounds improve respectively to the unique positive roots of

    H_s(c)  = exp(c/3)+2exp(c/6)-4+2Phi(-c/3),
    H_ns(c) = H_s(c)+exp(-5c/3).

They are 1.13226528093... and 0.93316368504..., strictly exceeding the previous 1.07932730567 and 0.87307561144. For the singular assertion use n=1 mod4; the nonsingular assertion restricts to nonsingular Seidel matrices and holds in every residue. All previous limsup bounds remain unchanged.

The improvement eliminates the third polynomially small inverse-mode penalty in the large-correction regime by two new eight-vertex digit gadgets. Their output inverse sum is fixed at 2 or 4, while six input-port variants have independently tunable quadratic forms. This permits fine correction inside the same chain with no extra polynomial inverse mode.

## 2. Exact digit identities

For d=1,2 define B_d=I+2A_d on labels 0,...,7. Edge lists are

    d=1: 03,12,14,15,16,23,25,27,34,45,46,57
    d=2: 13,15,16,17,24,25,26,37,45,46,56,67.

Let K_d=B_d^(-1), T_d=8-1^T K_d 1. Then det B_d=1, T_1=24, T_2=16. The following table specifies binary input/output ports u,v and b=1^T K_d u; a string denotes the set of its labels.

| d | k | u | v | b |
|---|---:|---|---|---:|
|1|0|2356|2357|2|
|1|1|346|2357|1|
|1|2|36|2357|-4|
|1|3|3|2357|7|
|1|4|2347|2357|6|
|1|5|124|2357|11|
|2|0|1246|1456|2|
|2|1|456|1456|3|
|2|2|57|1456|4|
|2|3|7|1367|7|
|2|4|0156|1456|10|
|2|5|156|1456|9|

All 12 pairs satisfy

    u^T K_d u=-k, v^T K_d v=0, u^T K_d v=-1, 1^T K_d v=2d.

These are explicit finite rational matrix identities, checked by [the exact replay](../sims/verify_tuned_padding_agent2.py).

To append a block, connect every vertex in the old isotropic output port w to every vertex in the new input u. If K is the old inverse and x=Kw, the new inverse is

    K_new = [[K-4k xx^T, -2x u^T K_d],
             [-2 K_d u x^T, K_d]].

Direct multiplication verifies this identity, since w^T K w=0. The Schur complement equals B_d, so unimodularity persists. The new port v is isotropic and its inverse vector has top part 2x and bottom part K_d v. For h=1^T Kw and T=m-1^T K1, the exact updates are

    h'=2h+2d,
    T'=T+T_d+8h+D_(d,k)(h),
    D_(d,k)(h)=4k h^2+4(b_(d,k)-2)h.

Start at h=T=0. The digit sequence of any positive integer z in bijective base 2 therefore gives h=2z. With all k=0, T=16z+8a_z-16b_z, where a_z,b_z count digits 1,2. Other variants only add the chosen D values, keeping h fixed. In particular every added correction is a multiple of 8.

## 3. Exact bounded-residual tuning

Use the polynomial core of [the preceding construction](coupled-isotropic-padding-agent2.md), with isotropic port w_0 and h_0=-4t+2; its singular order is n_t=64t^3-40t^2+16t+1. Joining its port to the final isotropic chain port preserves det=1. The coupled target order decreases from n_t by

    r_t(z,k)=32(t-1)z-8a_z+16b_z-sum_j D_(d_j,k_j)(h_(j-1)).

Choose n' in residue 1 mod8 and at bounded offset from the requested n, as before; choose the smallest t with n_t>=n'. Put R=n_t-n', a multiple of 8 with 0<=R=O(t^2). If R=0 the polynomial core suffices. Otherwise take

    z=ceil(R/[32(t-1)])+1,
    P=r_t(z,0)-R.

Then z=O(t) and for all sufficiently large t, 0<=P<=64(t-1)+O(log t), P=0 mod8.

**Small z.** If z<4 floor(sqrt(t))+20, use the k=0 chain and the disjoint one-small-mode correction of size P from Agent 41. This leaves two chain inverse scales O(sqrt(t)) and one padding scale O(t), as established below.

**Large z.** For t>=10000 and z>=4 floor(sqrt(t))+20, consider successive pre-block values h=h_(j-1), starting with the first h>=100 and ending with the first h>=2 sqrt(t). This interval exists: h_final=2z and its last pre-block value is at least z-2. The first h is <=202, the final h is between 2 sqrt(t) and 4 sqrt(t)+4. For every eligible h the six D values increase from 0, with consecutive gaps at most 4h^2+44h. The preceding eligible value h_prev satisfies h_prev>=(h-4)/2 and its maximum is at least 20 h_prev^2. Consequently the preceding stage alone covers the maximum new gap:

    20 h_prev^2 >= 5(h-4)^2 >= 4h^2+44h   (h>=100).

The final maximum is at least 80t>P for all sufficiently large t. Choose k greedily from the final eligible stage backwards, taking the largest D not exceeding the remaining P. Since the gap is no larger than the preceding maximum, the remainder at each earlier stage is within its available span. At the first stage the unfilled residual is at most 4(202)^2+44(202)<200000. Set all other variants to k=0. Thus the remaining correction P' is a bounded nonnegative multiple of 8, filled by a fixed bounded number of Agent 46's +8 blocks (or the one-small-mode construction at bounded argument). No extra polynomially small eigenvalue is introduced by this last correction.

As in the previous manuscript, the optional fixed C5 corrects residue 5 mod8 to produce exact singularity, and bounded nonzero offsets yield nonsingular matrices in every residue. The core has 5t+O(log t) vertices, all other vertices are isolated. A bounded residual may require a large absolute constant number of padding vertices; this does not affect the asymptotic theorem.

## 4. Inverse spectrum of the tuned chain

Use block indices i=1,...,ell and write a_i=K_(d_i)v_i, b_i=K_(d_i)u_i, P_i=2^(-i)a_i, P the concatenation. The final inverse-port vector is 2^ell P, by the update above. The two fixed inverse families have bounded entries; the first output inverse vector is nonzero and belongs to a finite set. Thus ||P||=Theta(1) and 2^ell=Theta(z).

Put G=sum_j k_j 4^j, g_i=sum_(j<=i) k_j4^j, Q_i=2^i b_i-g_i P_i. The inverse of the assembled chain has block formulas

    (K_C)_(i,l) = -2^(l-i)a_i b_l^T -(G-g_l)P_iP_l^T,  i<l,
    (K_C)_(i,i) = K_(d_i)-(G-g_i)P_iP_i^T.

Indeed the cross term is created at attachment l; every later attachment j adds the rank-one term -k_j4^j P_prefix P_prefix^T. Equivalently

    K_C = -G PP^T -(P Q^T+Q P^T)+E_C,

where the off-diagonal error for i<l is Q_iP_l^T, and the diagonal error is K_(d_i)+g_iP_iP_i^T+P_iQ_i^T+Q_iP_i^T. Since k_i<=5, g_i=O(4^i), so ||Q_i||=O(2^i). Hence the diagonal errors are bounded and the off-diagonal block norms are O(2^(i-l)); summing the geometric row/column bounds proves ||E_C||=O(1). Also ||Q||=O(z).

Nonzero variants only occur at h_(j-1)<=4sqrt(t)+4, implying 2^j=O(sqrt(t)) for those indices, and thus G=O(t). In the small-z case G=0 exactly.

Couple to the large polynomial core as before. Its inverse K_0=a vv^T+R_0, with a=-Theta(t^2), ||R_0||=O(1), ||v||=1. The inverse-port vector z_0=K_0w_0 has norm Theta(sqrt(t)) and projection orthogonal to v bounded. The coupled inverse is

    a vv^T - G P_hat P_hat^T -(P_hat Q_hat^T+Q_hat P_hat^T)+E,

where P_hat=(0,P), Q_hat=(2^(ell+1)z_0,Q), E=R_0 direct-sum E_C. Write Q_hat=s v+Q_perp. Then s=O(z sqrt(t)), ||Q_perp||=O(z). Completing the square gives a rank-one term

    a(v-(s/a)P_hat)(v-(s/a)P_hat)^T

of magnitude Theta(t^2), since z=O(t), s/a=O(t^-1/2), and a remainder of rank at most two and norm O(G+z+z^2/t), plus bounded E. Thus one inverse magnitude is Theta(t^2), at most two other magnitudes are O(t), and the rest are O(1). In the small-z case the two secondary magnitudes are O(sqrt(t)), because G=0 and z=O(sqrt(t)). Bounded disjoint padding in the large-z case adds no polynomial mode, while in the small-z case the one-small-mode padding adds at most one O(t) inverse magnitude.

The three polynomially large forward eigenvalues of the shifted adjacency still have magnitudes Theta(t), Theta(sqrt(t)), Theta(sqrt(t)): the sparse chain has bounded degree (all port supports bounded), its connection to the polynomial core has bounded norm, and all other forward modes stay bounded. Unit difference modes within untouched twin classes remain exactly +/-1, leaving O(log t) nonunit modes (including any bounded correction). This establishes all needed spectral scale bounds analytically.

## 5. Energy and liminf

With N isolates and p=c/log n, put D=B+J/(N-1) for the full core B. The [isolate quotient energy estimate](one-small-mode-crossover-agent41.md) gives E_p(S)-M_n(p)=E_p(D)-m+o(1). As before ||D-B||=m/(N-1)=O(t^-2); each non-main B magnitude is >=constant/t and the sum of shifts of absolute log-magnitudes is O(1/t), by ordered eigenvalue monotonicity and the total perturbation trace. The product of non-main D magnitudes is Theta(t^2), since det B is a bounded nonzero integer and the main B magnitude is Theta(t^-2). The remaining D magnitude is exactly zero in singular orders, and Theta(t^-5) in nonsingular orders, by |det S|=(N-1)|det D|.

Write non-main energy excess as sum of p log-magnitudes plus Phi terms. The former tends to 2c/3. The three large modes contribute Phi(c/3)+2Phi(c/6), while the bounded modes contribute o(1) since only O(log t) are not exact unit modes. The secondary Phi sum is at most 2Phi(-c/3) in the large-z regime. In the small-z regime it is at most

    2Phi(-c/6)+Phi(-c/3) <= 2Phi(-c/3),

using convexity and Phi(0)=0. The main mode contributes -1 or exp(-5c/3)-1 respectively. This proves the claimed uniform upper limits H_s(c), H_ns(c) on E_p(S)-M_n(p), after cancellation of the linear log terms. The first increases strictly from -1; the second is strictly convex, vanishes at zero with derivative -1 and tends to infinity. Thus the positive roots are unique. They exceed the previous roots because Phi(-c/3)>0 for c>0. Applying the known single-crossover theorem at each fixed c below the respective root proves the uniform liminf inequalities. Numerical roots are illustrative; the root definitions and analytic inequalities are exact.

## 6. Reproduction and limits

Run `python sims/verify_tuned_padding_agent2.py` from the problem directory with SymPy installed. It checks the 12 exact gadget port identities, 9,027 exact correction selections at t from 10,000 through 10^50 (8,983 tuned), and 18 full coupled inverse products for nonisotropic input variants. The random sample is only a replay of the construction; the greedy interval proof covers every sufficiently large order. The largest observed residual in the tuned samples was 164,896, below the uniform bound 200,000. The original two-isotropic checker is imported for the polynomial core and binary digits.

The third polynomial inverse penalty has been removed, but two remain in the worst case. This is not a full answer to Q5.2, and the gap between the all-order lower and subsequence constants remains. A next target is replacing the rank-two coupled correction by a single-direction adjustment or constructing a more densely tunable polynomial quotient family.
