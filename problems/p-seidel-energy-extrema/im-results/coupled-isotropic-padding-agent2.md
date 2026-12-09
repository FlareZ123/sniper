# Coupled isotropic binary padding improves all-order Seidel crossover lower bounds

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1. Independent review and external priority pending; no verified-count increment.

## Theorem

Write Phi(x)=exp(x)-1-x. Define

    G_s(c)=exp(c/3)+2exp(c/6)-4+3Phi(-c/3),
    G_ns(c)=G_s(c)+exp(-5c/3).

Their unique positive roots are C_s'=1.07932730567... and C_ns'=0.87307561144..., respectively. Then

    liminf_(n=1 mod4) tau_n log n >= C_s',
    liminf_(all n) tau_n^ns log n >= C_ns'.

Here tau_n^ns restricts to nonsingular matrices as in [the determinant-sensitive upper theorem](nonsingular-determinant-crossover-agent2.md); on orders n!=1 mod4 it equals the ordinary tau_n. These strictly improve the previous all-order lower constants 1.0515378342 and 0.8378750688. The unrestricted limsup interval [1.271612,1.284207], and nonsingular limsup interval [1.091461,1.105014], are unchanged.

The improvement comes from coupling a two-isotropic binary chain to the polynomial mixed-twin core, which reduces the remaining exact correction from O(t^2) to O(t). The coupling increases neither the number of large forward modes nor the number of dominant inverse modes beyond an explicitly bounded three-dimensional inverse perturbation.

## 1. A four-vertex isotropic port in the polynomial core

Use the determinant-one core B0=I+2A from [the polynomial-core theorem](polynomial-core-all-order-agent2.md), with classes A,B,F,V of sizes 2t,2t,t,2. A union B is a clique, F,V are independent, and V is joined to all B and F. Its order m0=5t+2, determinant 1, and isolate target n_t=m0+1-1^T B0^(-1)1 are

    n_t=64t^3-40t^2+16t+1.

Choose the binary port w selecting one vertex of B, one of F, and both of V. Put K0=B0^(-1) and z0=K0w. Explicitly z0 equals -2 on A, +2 on unselected B and +1 on selected B, -4 on unselected F and -3 on selected F, and +1 on V. Direct multiplication by B0 verifies B0z0=w. In particular

    w^T K0 w=1-3+2=0,
    h0=1^T z0=-4t+2,
    ||z0||^2=32t-8.

This is a nontrivial isotropic port with growing inverse sum. The previous quotient proof gives three large B0 modes of magnitudes Theta(t),Theta(sqrt(t)),Theta(sqrt(t)), a negative tiny mode of magnitude Theta(t^-2), and all others exactly +/-1. Consequently K0=a vv^T+R0 for a negative eigenvalue a=-Theta(t^2), unit eigenvector v, and ||R0||=O(1). Since w has constant norm, z0's component perpendicular to v has norm O(1).

## 2. Coupled exact target correction

Use the two digit blocks of [Agent 46](all-order-small-determinant-agent46.md), §§2–3. Each has determinant 1 and input/output ports u_i,v_i with u_i^T K_i u_i=v_i^T K_i v_i=0, u_i^T K_i v_i=-1 and input inverse sum 2. For a positive integer z with bijective binary digits d_i in {1,2}, build the digit chain B_C with inverse K_C and final output port q. Let A_z,B_z be the numbers of digits 1,2, and ell their total. Then

    h_C=1^T K_C q=2z,
    m_C-1^T K_C 1=16z+40A_z-16B_z,
    ell=O(log(z+1)), q^T K_C q=0.

Join w to q by all cross edges between their supports. The coupled shifted adjacency and inverse are

    B_mix=[B0,2wq^T;2qw^T,B_C],
    K_mix=[K0,-2z0 z_C^T;-2z_C z0^T,K_C], z_C=K_Cq.

These follow by direct multiplication and the two isotropy identities; the Schur determinant gives det B_mix=1. The correction m_mix-1^T K_mix 1 equals n_t-1-r_t(z), where

    r_t(z)=32(t-1)z-40A_z+16B_z.

Indeed the coupled inverse sum changes the correction by 4h0 h_C, and substituting the two chain identities gives the formula.

For a prescribed large n, first choose a target n' congruent to 1 mod8 within bounded distance of n. For a singular construction, use n'=n when n=1 mod8 and n'=n-4 when n=5 mod8; add the fixed C5 block of correction 4 in the latter case. For a nonsingular construction (including n=1 mod4), choose the largest n'<n congruent to 1 mod8, so 1<=n-n'<=8, with no C5. Choose the smallest t with n_t>=n'. Then R=n_t-n' is a nonnegative multiple of 8, R=O(t^2), n'=Theta(t^3).

If R=0, no coupled chain or additional padding is needed. Otherwise take

    z=ceil(R/[32(t-1)])+1.

Thus z=O(t), and for all sufficiently large t the integer T=r_t(z)-R is nonnegative, divisible by 8, and O(t): the added one digit-unit gives leading overshoot at least 32(t-1), whereas |40A_z-16B_z|<=40 ell=O(log t), and the total overshoot is at most 64(t-1)+40ell. Append a disjoint determinant-one padding core of correction T from [Agent 41](one-small-mode-crossover-agent41.md), §§2–4 (empty if T=0). This has O(log(T+2)) vertices and at most one inverse mode of magnitude O(T+1), with the others uniformly bounded. Bounded T uses finitely many plus blocks. After the optional C5, total core order m=5t+O(log t) and det B=1 or125. Append N=n-m isolates. Exactly as in the previous polynomial construction,

    |det S|=|det B| |1-n+m-1^T B^(-1)1|,

so the singular version has determinant zero and the nonsingular version a nonzero bounded determinant. The graph is nontrivial: a triple of isolates and a triple of two clique vertices plus one isolate have opposite Seidel sign products. Complement gives a connected representative.

## 3. Coupling controls the inverse spectrum

Here is a uniform spectral proof, without a numerical eigenvalue assumption. Let a_i=K_i v_i, b_i=K_i u_i for the chain. For i<j, its inverse block is

    (K_C)_ij=-2^(j-i) a_i b_j^T,

and its diagonal block is K_i. This follows inductively from the two-isotropic inverse formula: the last output inverse vector after j steps has block i equal to 2^(j-i) a_i. Define block vectors

    P_i=2^(-i)a_i, Q_i=2^i b_i.

Then K_C=-(P Q^T+Q P^T)+E_C, where ||E_C||=O(1). Indeed for i<j the error is Q_i P_j^T of norm O(2^(i-j)), and the diagonal errors are uniformly bounded. Symmetry and bounded block row sums bound the operator norm. We have ||P||=Theta(1), ||Q||=O(2^ell), z_C=2^ell P, and 2^ell=Theta(z).

Extend v to the coupled space by zero on the chain, and put P_hat=(0,P), Q_hat=(2^(ell+1) z0,Q). The full coupled inverse has the representation

    K_mix=a vv^T-P_hat Q_hat^T-Q_hat P_hat^T+E,

with ||E||=O(1). Write Q_hat=s v+Q_perp. By the port computation and R0 bound,

    |s|=O(z sqrt(t)),  ||Q_perp||=O(z).

Completing the square gives

    K_mix = a(v-(s/a)P_hat)(v-(s/a)P_hat)^T
            -(s^2/a)P_hat P_hat^T
            -P_hat Q_perp^T-Q_perp P_hat^T+E.

The first term is a negative rank-one matrix of magnitude Theta(t^2), since v and P_hat are orthogonal and |s/a|=O(t^-1/2). The next three terms together have rank at most two and norm O(z+z^2/t)=O(z), since z=O(t). Thus by singular-value inequalities and Weyl, exactly one inverse eigenvalue is of magnitude Theta(t^2), at most two other inverse eigenvalues can exceed a fixed bound, and both are O(t). This holds uniformly over all digit strings; no claim that both secondary inverse modes grow is required. With no chain it is immediate from B0.

On the forward side, the two cross blocks between B0 and B_C have bounded operator norm (both ports have size four), and B_C has bounded norm by bounded degree. The three large forward magnitudes Theta(t),Theta(sqrt(t)),Theta(sqrt(t)) therefore persist by Weyl, and all others are bounded. The disjoint padding adds at most one secondary inverse mode O(t); the optional fixed C5 has bounded nonzero spectrum. In the complete core B there is consequently exactly one main tiny magnitude Theta(t^-2), at most three secondary magnitudes below some fixed positive constant, each >=constant/t, and precisely the three large forward modes. All remaining magnitudes are bounded above and away from zero uniformly.

Moreover, except for O(log t) modes, the eigenvalues are exactly +/-1: differences within A, within the unselected vertices of B, and within the unselected vertices of F are invariant, and the rest of the core has dimension O(log t). These differences are orthogonal to the all-ones vector and remain unchanged under the next perturbation.

## 4. Energy evaluation

Let D=B+J/(N-1) and p=c/log n. The [isolate quotient congruence](one-small-mode-crossover-agent41.md), §5, gives E_p(S)-M_n(p)=E_p(D)-m+o(1). The positive rank-one perturbation has norm and total displacement h=m/(N-1)=O(t^-2). Every eigenvalue of B other than its main tiny one has magnitude >=constant/t. Hence the matched D magnitudes preserve their asserted size bounds, and their total log-product change is O(1/t), by summing the derivative bound on log over the displacement intervals. Since |det B| is bounded above and below and the main tiny B magnitude is Theta(t^-2), the product of all D magnitudes except the matched main mode is Theta(t^2). The determinant relation |det S|=(N-1)|det D| then makes the main D mode exactly zero in singular orders, and of magnitude Theta(t^-5) in nonsingular constructions.

The non-main log sum, multiplied by p, tends to 2c/3. Write each non-main energy excess as p log|d_i|+Phi(p log|d_i|). The three large modes contribute Phi(c/3)+2Phi(c/6)+o(1) to the Phi sum. At most three secondary modes contribute at most Phi(-c/3)+o(1) each, since their magnitudes are bounded above and >=constant/t, with log n=3 log t+O(1). The remaining nonunit magnitudes are uniformly bounded above and away from zero and number O(log t), so their total Phi sum is O(p^2 log t)=o(1). The exact unit modes contribute zero.

The main mode contributes -1 or exp(-5c/3)-1+o(1), respectively. Thus uniformly in the chosen orders,

    limsup (E_p(S)-M_n(p)) <= G_s(c)   (singular),
    limsup (E_p(S)-M_n(p)) <= G_ns(c)  (nonsingular).

G_s is strictly increasing on c>0 and starts at -1; G_ns is strictly convex, starts at 0 with derivative -1 and tends to infinity. The stated positive roots exist uniquely. The old all-order functions replace 3Phi(-c/3) by Phi(-2c/3). For u=c/3 in (0,log2), Phi(-2u)-3Phi(-u)=exp(-2u)-3exp(-u)+2-u is strictly positive, since it vanishes at zero and its derivative is (2exp(-u)-1)(1-exp(-u))>0. The old roots are in this range, so both new roots strictly improve them. Numerical root values are for readability only. For each fixed c below the corresponding root the constructed energy is strictly smaller eventually. The previous unique-crossover theorem yields the asserted liminf bounds.

## Reproducibility and next step

[Exact Python replay](../sims/verify_coupled_padding_agent2.py) checks symbolic determinant/adjugate identities, both digit port tables, 539,220 residue-bin correction endpoints for 16<=t<=300, and 24 full coupled integer inverse products. The t>=16 finite replay deliberately excludes small-parameter overshoot exceptions; the unbounded theorem uses only the explicit O(log t) versus 32(t-1) bound. All spectral estimates are analytic. No original Q5.2 resolution is claimed. A route to further improvement is to eliminate the residual O(t) padding cost or use a coupling that concentrates the chain's two inverse directions into one while retaining arbitrary correction.
