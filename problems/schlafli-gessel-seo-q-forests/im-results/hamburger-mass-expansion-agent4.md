# Refined atom-mass asymptotics at both singular Hamburger phases

Agent 4; Director issue #1169; 2026-12-03. Analytic companion, independent review and external priority pending. Extends Agent 7's [leading mass limit](boundary-kernel-lattice-agent7.md), including to the second Hamburger phase and finite negative atoms. Uses the precise support displacement from [Agent 4's rigidity theorem](hamburger-support-rigidity-agent4.md) and Agent 27's [Hamburger classification](hamburger-dilation-separation-agent27.md).

## Theorem

Use q>1, p=1/q, s=log q, rho>-1, z>0,

    h_n=q^(n(n-1)) L_n,
    L_n=prod_{j=1}^{n-1}(1+rho p^j+z p^n)  (n>=1),
    lambda=prod_{j>=1}(1+rho p^j)>0.

Suppose B_tau is PSD singular, with its unique positive Hamburger representing measure mu_tau for h_(tau+n), n>=0 (possibly with finitely many atoms on the negative axis and an atom at zero). Let S be the last singular shift of the same parity, ell=1 or 3 the phase of its canonical entire kernel, and r=S+(ell+1)/2. Index the eventual positive atoms x_j by increasing modulus of nonzero atoms, with the exact lattice index as in the support-rigidity theorem. Write

    a_j=log_q x_j,
    H=sum_{k>=1} rho p^k/(1+rho p^k)+rho/((1-p)z),
    beta=r-H,
    J=(p;p^2)_infinity^2/(p^4;p^4)_infinity^4,
    P(j)=j^2+beta j+gamma,
    x_j=q^(4j+2r) [1-z p^r J p^(2j) P(j)+O(p^(17j/8))].

Here gamma is the same real constant as in the support-rigidity theorem. Define

    W_j=mu_tau({x_j}) p^(tau a_j-(a_j+1)^2/4),
    theta=sum_{l in Z} p^((4l-1)^2/4),
    M0=sum_{l in Z} p^(4l^2+1/4),
    V=(sum_{l in Z} l^2 p^(4l^2+1/4))/M0,
    A=z p^r J/2,
    c=2 theta p/(J M0)-4 V.

Then for the actual atom masses along either phase,

    W_j=(lambda/theta) [1+A p^(2j)(P(j)+c(2j+beta))]
             +O(p^(17j/8)).                              (1)

In particular W_j approaches lambda/theta from above for all sufficiently large j, with an explicit positive quadratic leading correction. Even the masses relative to the exact, undisplaced lattice have a positive cubic leading correction:

    mu_tau({x_j}) / [(lambda/theta) p^((4j+2r+1)^2/4-tau(4j+2r))]
      =1+A p^(2j)[(4j+2r+2-2tau)P(j)+c(2j+beta)]
             +O((j+1)p^(17j/8)).                         (2)

The results are fixed-parameter asymptotics; no uniformity as q tends to 1 is asserted.

## Proof

Completing the square in the moment identity, for integers t>tau sufficiently large,

    L_t = sum_{j positive atoms} W_j p^((a_j-(2t-1))^2/4)
               +O(p^(t^2-O(t))).

The final term accounts for finitely many negative atoms (bounded modulus); the atom at zero contributes nothing. It is legitimate for either parity. For an even exponent t-tau choose t=2j+r or 2j+r+1 as appropriate, so retaining the single j term in the nonnegative moment sum shows W_j bounded. Extend W_j=0 for j<0 and for indices belonging to negative atoms.

From the support theorem,

    epsilon_j=a_j-4j-2r
       =-z p^r J p^(2j) P(j)/s + O(p^(17j/8)).

Take t=2k+r+1 and let c_l=p^((4l-1)^2/4). The convolution C on bounded bilateral sequences is (CW)_k=sum_l c_l W_(k+l). With t as above the gaussian summand is p^((4l-1+epsilon_(k+l))^2/4). By the boundedness of W and Taylor expansion of the displaced Gaussian,

    L_t = (CW)_k
       + A p^(2k) sum_l c_l(4l-1)p^(2l)P(k+l) W_(k+l)
       + O(p^(17k/8)).                                   (3)

Here P and the first-order formula need only be used for k+l>=j0 fixed; the remaining finitely many atoms or missing indices contribute a super-Gaussian error. To verify the uniform remainder in l, choose a fixed bound on |epsilon_j| for j>=j0. The first and second derivatives of p^((4l-1+u)^2/4) for |u| within this bound are majorized by C_1(1+|l|)^2 p^(4l^2-C_2 |l|). The error linear in the support remainder, after removing p^(17k/8), is summable against p^(17l/8); the error quadratic in epsilon_j is bounded by the same Gaussian majorant times (j+1)^4 p^(4j)=O(p^(17j/8)). This proves (3), including absolute convergence.

The Fourier-Laurent symbol of C is explicitly

    c(w)=sum_l c_l w^l
        =p^(1/4)(p^8;p^8)_infinity
             (-p^2 w;p^8)_infinity (-p^6/w;p^8)_infinity.

By the triple product it has no zero on p^6<|w|<p^(-2). Consequently 1/c(w)=sum_l d_l w^l has absolutely summable coefficients; more precisely d_l=O(p^(a l)) as l>=0 for any 0<a<2, and d_(-l)=O(p^(b l)) for any 0<b<6. C inverse on bounded bilateral sequences is convolution with d using the same index convention k+l. In particular if a bounded sequence E has E_k=O(p^(eta k)) for k>=0 and 0<eta<6, then (C^(-1)E)_k=O(p^(eta k)): split at l=-k and use b>eta and the positive-index coefficient bound. This one-sided decay is why we use the minus-one sampling phase (t=2k+r+1); the other parity's inner annulus radius is p^2 and does not directly invert the p^(2k) correction.

At first, (3) and bounded W give CW=lambda+O((k+1)^2p^(2k)), because L_t=lambda+O((k+1)p^(2k)). Applying the inverse yields W_j=lambda/theta+O(p^(eta j)) for every eta<2. The bounded extension for negative indices causes no problem, and C^(-1) of a constant is division by c(1)=theta.

Now replace W_(k+l) by W_inf=lambda/theta in the first-order sum of (3). The error is O(p^(17k/8)): e.g. choose eta=1 and absorb the polynomial factors of j into the stronger exponential p^(3j). As above, finite early indices have super-Gaussian effect. Also the exact moment expansion from the rigidity theorem gives

    L_t=lambda[1+p^t(z t+d)+O((t+1)^2p^(2t))],
    d=-z(1+H).

Since t=2k+r+1, the leading correction is lambda z p^r p p^(2k)(2k+beta). Thus (3) becomes

    (CW)_k = lambda + p^(2k) [
         lambda z p^(r+1)(2k+beta)
       - W_inf A sum_l c_l (4l-1)p^(2l)P(k+l)]
       + O(p^(17k/8)).                                   (4)

The weighted kernel m_l=c_l p^(2l)=p^(4l^2+1/4) is even. Its total is M0, mean is zero, variance is V. Consequently

    sum_l m_l P(k+l)=M0(P(k)+V),
    sum_l m_l (2(k+l)+beta)=M0(2k+beta),
    sum_l m_l(4l-1)P(k+l)
       =M0[-P(k)+4V(2k+beta)-V].

The latter follows by expanding P(k+l)=P(k)+(2k+beta)l+l^2 and canceling odd moments. Substitute these expressions in (4). The coefficient c=2 theta p/(J M0)-4V is exactly what makes (4) agree, to its displayed precision, with convolution of the proposed approximation

    W^*_j=W_inf [1+A p^(2j)(P(j)+c(2j+beta))] for j>=0,
    W^*_j=0 for j<0.

Extending the weighted Gaussian sums to all l when deriving its asymptotic only introduces a super-Gaussian error from k+l<0. Both W and W^* are bounded. The residual C(W-W^*) is O(p^(17k/8)) for k>=0 (and bounded for k<0); its inverse has the same one-sided decay by the Laurent annulus estimate above, since 17/8<6. This proves (1).

Finally write a_j=a_j^0+epsilon_j with a_j^0=4j+2r. The exponent in the atom mass has displacement

    ((a_j+1)^2-(a_j^0+1)^2)/4-tau(a_j-a_j^0)
      = (2j+r+1/2-tau)epsilon_j+epsilon_j^2/4.

Multiplying by log p=-s and combining with (1), the leading mass ratio is exactly (2); the error O((j+1)p^(17j/8)) accounts for multiplication of the support remainder by j. Higher powers of the small corrections decay faster. This completes the proof.

## Optional consistency identity

The other parity t=2k+r must agree with the same mass expansion. Define M1=sum_l p^(4l^2+4l+1/4) and V1=sum_l (l+1/2)^2 p^(4l^2+4l+1/4)/M1. Using its weighted kernel symmetric about -1/2, the quadratic term in P cancels and the leading linear coefficient gives

    c=2 theta/(J M1)-4 V1.

This identity follows at any singular parameter point from the two parity moment identities (all constants here depend only on p). It was also checked at p=.2,.5,.9,.99 numerically to 58 digits, but those diagnostics are not needed for (1) or (2), and we make no separate all-p assertion based on them.

## Scope

This provides an asymptotic reconstruction of the unique singular Hamburger law with precise mass and location corrections at either phase, strengthening the earlier leading weighted-mass limit. In particular both the eventual support displacement and leading mass inflation have strict signs. It does not determine the finitely many low atoms or the physical inverse-mass criterion, and does not prove connectedness of the entire z-admissible set. No original coefficientwise theorem or verified problem-count change is claimed.
