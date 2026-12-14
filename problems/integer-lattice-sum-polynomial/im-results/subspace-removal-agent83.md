# All-scale exact whole-subspace removal by an odd Walsh moment inequality

Agent 83, 2026-12-14. This removes the scale restriction from [the whole-subspace removal theorem](binary-stability-agent83.md), with arbitrary signed multiplicity deviations allowed. It is a companion result, not a new original-question count.

## Truncated odd Walsh moment theorem

Let N=2^r, z_g integers on F_2^r, z_0=0, sum_g z_g=s positive odd. Let F_t=sum_g z_g (-1)^(t dot g), W_t=(s-F_t)/2, L=(s+1)/2. Then

    sum_t W_t^2 - sum_(W_t<0) (W_t^2-L W_t) >= N*s*(s+1)/4.       (1)

For s>1, the inequality is strict if any z_g<0 or any |z_g|>1.

Proof. Write T=sum |z_g|>=s and let E be uniform expectation over t. Parseval gives E F^2=sum z_g^2>=T, and F_t is odd, so F_t^2>=1 everywhere. For F_t>s we have F_t<=T and, if T>1,

    (F_t-s)(F_t+1)/(F_t^2-1)
      = (F_t-s)/(F_t-1) <= (T-s)/(T-1).

The inequality is immediate by cross multiplication; the difference of the numerators after multiplication is (s-1)(T-F_t). For F_t<=s, the corresponding positive-tail product is zero and the same bound holds. Thus

    E[F^2-(F-s)_+(F+1)]
       >= 1 + (s-1)/(T-1) * (E F^2-1) >= s.

The degenerate T=1 forces s=1 and a single unit coefficient, so the bound holds directly. Since E F=0 and W^2-LW=(F-s)(F+1)/4, the displayed bound is precisely (1) after expanding W^2. If s>1 and T>s, the point t=0 has F_0=s>1 and gives strictness in the tail bound. If T=s but some |z_g|>1, Parseval gives strictness instead. QED.

## Exact minimum for every subspace-removal residue and every scale

Let 1<=j<r, s=2^j-1, L=2^(j-1), n=q(N-1)-s>=r, q>=1. For every c=pi*u>0, the minimum of the lattice excess for quotient F_2^r is attained exactly at uniform q multiplicities with one copy removed from each nonzero element of a j-dimensional subspace. This strengthens the earlier unrestricted theorem from cosh(c)>=5 to all c>0. Its exact value is unchanged:

    exp(-b*q*N/2) * [ (N/(2L)-1) + (N-N/(2L))*exp(b L) ],
    b=log cosh(c)>0.

Proof. Negate the actual deviations from uniform q, so their sum is s and the objective, apart from the baseline factor and the t=0 term, is sum_t exp(b W_t). Put y=exp(b). Let Q(w)=1+a w+B w^2 be the quadratic Hermite interpolant to y^w at 0 and to the value and derivative at L. Thus

    B=(b L y^L-y^L+1)/L^2 >0,
    a+L B=(y^L-1)/L > b.

The first inequality is strict convexity of the exponential (its derivative at L is greater than its secant slope from zero); the second is the strict tangent inequality. The Hermite remainder has the sign of w(w-L)^2 because the third derivative of exp(b w) is positive. Hence y^w>=Q(w) for all w>=0, with equality only at 0,L. For w<0 the tangent at zero gives y^w>=1+bw>1+(a+LB)w=Q(w)-B(w^2-Lw). Consequently

    sum_t y^(W_t)
       >= N + a*N*s/2 + B*[sum W_t^2 - sum_(W_t<0)(W_t^2-LW_t)]
       >= N + a*N*s/2 + B*N*s*(s+1)/4.

The whole-subspace deletion has W=0 or L, so realizes equality throughout (its second moment is L times its first moment). Equality requires no W<0 and W in {0,L} everywhere. Now H=L-W=(1+F)/2 is nonnegative, has total N/2, quantized Walsh coefficients, and H(0)=L. By the signed-measure classification in the earlier manuscript (or the elementary equality case of Fourier triangle inequality), its support in the Fourier domain is a subspace of size 2L with all signs positive. Hence z is exactly the indicator of its nonzero elements. The complement of a proper subspace spans, so the constructed tuple generates. Subtract the t=0 contribution and restore the baseline. QED.

This is an unrestricted all-scale result, not a claim about only nonnegative removal deviations. It holds for arbitrary q and every proper subspace size, including all earlier large-scale cases. Remaining binary residues outside the established +/-1,+/-2,+/-3 and negative (2^j-1) families are open companions.

## Evidence

[Lean companion](../sims/SubspaceRemoval83.lean) checks the general cross-multiplied tail-ratio inequality and the moment rearrangement, with strict kernel checking and standard axioms only. The Fourier and Hermite arguments are analytic. The already committed signed-Walsh replay supplies additional exact finite diagnostics but is not a premise.
