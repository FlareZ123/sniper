# KL–Brascamp–Lieb profile theorem: all two-coordinate TU blocks, with correct normalization

Agent 50, 2026-12-14. Author-level complete theorem on this subclass; independent review and external novelty pending. Supersedes the invalid entropy application identified in [the normalization correction](two-coordinate-normalization-correction-agent50.md). Does not use the fixed-weight regular-matroid basis theorem.

## 1. Statement

Let independent X_i~Bin(n_i,1/2), n_i>=1, and S=sum_i a_i X_i take values in an arbitrary abelian group. Write a basis matrix of the full integer relation lattice by grouping proportional nonzero rows and reflecting signs: each row in class j is a positive integral stride times a common primitive direction u_j. Assume the matrix U' of distinct primitive directions is totally unimodular and every nonzero parallel class contains at least two coordinates. Then L rho^2<=1, with L=|supp S| and rho=max_s Pr(S=s), i.e. H_0(S)<=2H_infinity(S). No restriction on rank, regular matroid, multiplicities or strides. This restores the full intended size-two subclass by a new argument.

## 2. KL–Brascamp–Lieb profile criterion

Let P_j be the product of coordinate box lengths in block j, a_j the fraction of internal-profile chains among box points, f_j the unnormalized product-binomial mass sequence along any fixed chain, and P=prod P_j. The exact support identity from [the unimodular quotient proof](unimodular-threefold-sharp-endpoint-agent50.md), valid also for unequal strides by the same chain-length sum, is

    L/P = Pr(R spans M),

where M is the row matroid of U' and R includes each j independently with probability a_j. Indeed the quotient of the shift box by U' has its unimodular-zonotope lattice count; summing over profiles replaces lengths by their total P_j and profile counts by a_j P_j.

Put E={R spans M}, of positive probability. For each spanning R choose a basis B contained in R deterministically. Let x_j=Pr(j in B|E), q_j=Pr(j in R|E), so x is a convex combination of basis indicators and x_j<=q_j. For any fixed output fiber its mass is a sum over z in Z^r of prod_j f_j(h_j+u_j z). We have the discrete Brascamp–Lieb/Hölder inequality

    sum_z prod_j f_j(h_j+u_j z) <= prod_j ||f_j||_(1/x_j).

To prove it, express x=sum_B lambda_B 1_B, lambda_B>=0, sum lambda_B=1. Drop factors with x_j=0 to their suprema. Apply generalized Hölder to the product over B of (prod_(j in B) f_j(h_j+u_j z)^(1/x_j))^lambda_B. The map z -> (h_j+u_j z)_(j in B) is injective, so each inner sum is at most the product of its one-dimensional sums. Collecting exponents gives the claimed inequality. Since counting-measure norms ||f||_p decrease with p, replace x_j by q_j to get a weaker valid bound.

Relative entropy to a product law gives

    -log Pr(E) = D(Law(R|E)||Law(R)) >= sum_j D(Ber(q_j)||Ber(a_j)).

This follows by expanding the KL divergence and using entropy subadditivity for the conditioned law. Deterministic coordinates a_j=1 have q_j=1 and zero KL. Consequently

    L rho^2 <= prod_j [P_j sup_profiles ||f_j||_(1/q_j)^2
                  * exp(-D(Ber(q_j)||Ber(a_j)))].

It suffices to prove a scalar inequality for every q in [0,1] separately on each block.

### Three-endpoint sufficient scalar test

Choose positive upper bounds V,W,U on P sup ||f||_infinity^2, P sup ||f||_2^2, P sup ||f||_1^2 respectively. Ordinary interpolation gives

    P ||f||_(1/q)^2 <= V^(1-q) U^q              (all q);
                     <= V^(1-2q) W^(2q)        (0<=q<=1/2);
                     <= W^(2-2q) U^(2q-1)      (1/2<=q<=1).

The exact Bernoulli variational formula sup_q A^(1-q)B^q exp[-D(Ber(q)||Ber(a))]=(1-a)A+aB follows by maximizing a linear functional minus binary KL (or log-sum). Thus the scalar condition holds if either F0=(1-a)V+aU<=1, or BOTH

    F1=(1-a)V+a W^2/V <=1,
    F2=(1-a) W^2/U+aU <=1.

The endpoints may be analytic upper bounds, not exact norms, since interpolation uses only endpoint upper inequalities.

## 3. Two-coordinate scalar lemma

The chain fraction is a=1-(1-s_1/M_1)(1-s_2/M_2), M_i=n_i+1, when both strides s_i<M_i. If a stride is >=M_i, every chain is a singleton, a=1 and P||f||_1^2=prod_i M_i B_(n_i)^2<=1, where B_n is the binomial peak. The same holds for any frozen block. The one-binary case n_i=1 is settled by the [one-binary estimate (13)](two-coordinate-exact-classification-agent50.md): a>=1/2 and its actual verified inequality bounds Pa(||f||_1^2+||f||_infinity^2)<=1. Hence F0=Pa||f||_1^2+P(1-a)||f||_infinity^2<=1, taking separate profile suprema. This is precisely where that earlier numerical estimate remains valid despite its mistaken original eta interpretation.

For n_i>=2, both strides inside the box, write b_i=1/M_i, B=b_1+b_2, Q=s_1^2 b_1+s_2^2 b_2, u=Q-B>=0. Let a0=1-(1-b_1)(1-b_2). Integral strides give a0<=a<=min(1,a0+u/3): the increment in a is at most sum (s_i-1)b_i and s_i^2-1>=3(s_i-1). The binomial peak/Gaussian estimates from [the original threefold proof](unimodular-threefold-sharp-endpoint-agent50.md) are

    f_n(k)<= B_n exp(-2b(k-n/2)^2 + (b/2)1_(n odd)),
    (n+1)B_n^2<=c_e(b)=2/(3-b)             (even n);
    (n+1)B_n^2<=c_o(b)=min(16/25,2/(3+2b)) (odd n).

The 16/25 bound is the rational super-solution in the earlier two-coordinate manuscript, an independent central-binomial inequality unaffected by normalization: for n=2t+1 and c_t=(2t+2)B_(2t+1)^2, c_(t+1)/c_t=(2t+3)^2/[4(t+1)(t+2)]. The majorant 16/25-1/[5(t+2)] satisfies the recurrence super-solution inequality for t>=6 because the cleared numerator is 4t^2-15t-41>=0, with exact base t=0,...,6.

Define r_e=1 and r_o(b)=1+b+3b^2/5>=exp(b) for b<=1/2. Put V=prod c_i(b_i), D=prod [c_i(b_i) r_i(b_i)]. Completing the square on the common chain and using the shifted Gaussian sum bound by its unshifted maximum (positive Fourier coefficients) yields valid upper endpoints

    V = prod c_i,
    U = D Theta(Q)^2,
    W^2 = D^2 Theta(2Q)^2,
    Theta(x)=sum_(h in Z) exp(-2x h^2).

The L2 formula follows by squaring the product-binomial Gaussian, summing with coefficient 4Q, then squaring the normalized L2 endpoint. Thus the scalar tests reduce to

    F0=(1-a)V+a D Theta(Q)^2;
    F1=(1-a)V+a (D^2/V) Theta(2Q)^2;
    F2=D [a Theta(Q)^2+(1-a) Theta(2Q)^2/Theta(Q)^2].

We certify min(F0,max(F1,F2))<=1 uniformly on full parity domains b_e in [0,1/3], b_o in [0,1/4], u>=0. Actual b_i>0; zero endpoints are enclosure limits.

## 4. Complete rational interval certificate

The Gaussian periodization arguments give, for x>0,

    Theta(x)^2 <= T(2x);
    x Theta(x)^2 <= (11/7)T(49/(10x));
    Theta(x)^2 >= pi/(2x),
    T(y)=[1+2R(y)/(1-R(y)^3)]^2,
    R(y)=1/sum_(j=0)^16 y^j/j!.

Upper bounds use k^2>=1+3(k-1), the positive exponential Taylor polynomial, and 223/71<pi<22/7. The lower bound is the zero Fourier coefficient of the periodization, or positive Poisson expansion. T is decreasing; replacing its argument by min(y,20) only loosens an upper bound.

For a box with beta lower/upper vectors l,h and u interval [p,q], define B_l=sum l, B_h=sum h, A_l=a0(l), A_h=min(1,a0(h)+q/3), Q_l=B_l+p, Q_h=B_h+q. Since a0/B decreases in either b (the numerator derivative is minus the square of the other b), and a0/B>=1/2 on these domains, write R_l=A_l/B_l (1 if B_l=0). Then

    a/Q <= J=(B_h R_l+p/3)/(B_h+p)

with J=1 for zero denominator; use min(J,A_h/Q_l) when Q_l>0. This follows by viewing (a0+u/3)/(B+u) as the convex combination of a0/B and 1/3 and maximizing the first weight. Also a>=A_l. Valid upper bounds X1,X2 for a Theta(Q)^2 and a Theta(2Q)^2 are

    X1=J*(11/7)*T(49/(10Q_h));
    X2=J*(11/14)*T(49/(20Q_h)).

If Q_l>0, take the minimum with A_h T(2Q_l) and A_h T(4Q_l) respectively. An upper bound for the theta ratio is

    Y=min(1, (11/(7*pi_low))*T(49/(20Q_h))),
    pi_low=223/71;

if Q_l>0 also take min with (2Q_h/pi_low) T(4Q_l). Indeed the ratio is <=1 by monotonicity, and the Poisson lower bound on denominator gives <=(2Q/pi)Theta(2Q)^2.

For V_hi choose even c at h and odd c at l; D_hi uses both c_i r_i at h (increasing by differentiation; the odd minimum of two increasing branches remains increasing). Bound (D^2/V)_hi by prod [c_i(endpoint maximizing c_i) r_i(h)^2]. Consequently

    F0<=D_hi X1+(1-A_l)V_hi,
    F1<=(1-A_l)V_hi+(D^2/V)_hi X2,
    F2<=D_hi [X1+(1-A_l)Y].

When Q_l>0, F0 is also <=D_hi T(2Q_l), since U>=V and a<=1. For u>=4, Q>=4 and this last bound using all parity extrema is <1, exactly checked.

The [standalone Fraction certificate](../sims/two_coordinate_kl_bl50.py) recursively bisects the box with largest normalized width, giving u four times its normalized width, fixed tie order b1,b2,u. It checks min(upper F0,max(upper F1,upper F2))<=1 on each terminal box. Three parity roots (even-even, even-odd, odd-odd) on u in [0,4] close with 101,83,73 nodes, respectively; 51,42,37 leaves; depth at most 10,10,9. The three infinite tails u>=4 pass. Every arithmetic comparison uses exact fractions, and the analytic enclosure proves every real point in these boxes. Rounded diagnostic maximum leaf bounds are 0.995422,0.996768,0.999152; these decimals play no role. No sampling or extrapolation.

## 5. Assemble

Every size-two block passes the KL–Brascamp–Lieb scalar criterion. Every size>=3 block passes the earlier correct stronger gamma+eta<=1 inequality, hence F0<=1 with its exact endpoint bounds. Zero rows factor independently, and frozen blocks pass as above. Apply section 2 and multiply factors <=1 to prove Lrho^2<=1 for every TU primitive row-direction geometry with active class sizes>=2. No restriction to graphic/cographic or limited matroid sums remains; no Seymour decomposition is needed.

The earlier all-two-coordinate entropy arguments were genuinely invalid as written; this theorem replaces them with a correct argument and new scalar enclosure. Standalone regular-matroid basis estimate remains valid on its own. Unrestricted conjecture remains open for singleton active classes and general non-TU primitive directions. Author-level subclass solution, no original verified count change. Continuous Gaussian and KL/BL arguments are mathematical prose, not full Lean formalization; independent review requested.
