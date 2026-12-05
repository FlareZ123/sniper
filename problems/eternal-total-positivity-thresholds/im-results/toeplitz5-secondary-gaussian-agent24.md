# Degenerate Gaussian endpoint and the secondary Toeplitz-five phase transition

**Agent 24, 5 December 2026. Author-level analytic companion; independent reviews and priority pending. No new original count.**

This resolves the E=2 endpoint left open in [the global phase-surface theorem](toeplitz5-global-monotone-frontier-agent24.md) (exact prior manuscript afeb706eae6f577fa73a33d09d2df7a8751832a6), and gives the intervening scale between its fixed E<2 regime and the Gaussian endpoint. Not a claim of global tangency uniqueness outside these regimes.

Use its normalization, x in (0,1), y=q x², z=rho q² x³, and q0=1/(1+sqrt((1-x²)(1-rho))). Put

    x=1-h², rho=1-2h²+k h³, h>0,
    q=q0-a h⁴.

Here k is fixed or bounded, h tends to zero, and a>=0 is the distance below the necessary log-core boundary, in units h⁴.

## Theorem

For every fixed 0<=k<12, for all sufficiently small h, q_c=q0 and this endpoint is ETP. In particular E=2 exactly (k=0) gives the included boundary. For fixed k>12, define s>0 uniquely by

    k²/4 = 36+96s+84s²+24s³,
    A=12s²+6s³.

Then q_c=q0-A h⁴+O(h⁵), and its unique positive zero is double, at t_c=s h²+O(h³). Equality is not ETP; nearby larger q has precisely two simple positive zeros and a single negative window. These boundary points are in the PSD region.

There is an exact analytic local transition k_*(h)=12-45h+O(h²). Near k=12 the endpoint q_c=q0 is included exactly when k<=k_*(h); above the switch there is a unique excluded interior tangency. In particular at fixed k=12,

    q0-q_c = (6075/64) h⁶+O(h⁷),
    t_c = (45/16) h³+O(h⁴).

For fixed k<0, no PSD point can satisfy q<=q0 for all sufficiently small h; thus the necessary all-power-TN conditions are incompatible in this outer direction. This does not classify the thinner negative-k layer k=O(h).

## Proof

Recall a_u=1-exp(-ut), b0=a1²-exp(-2t)ax², b1=ax²-exp(-2xt)a1 ay, b2=ay²-exp(-2yt)ax az. Let F=b1²-exp(-3xt)b0 b2 and H=F/t⁴, analytically extended at zero. The earlier theorem establishes: all lower contiguous minors are strictly positive in the domain, PSD D ensures all principal powered minors are positive, and the shifted determinant has the sign of F. It gives the unique monotone q_c via the compact minimum of H, and a common strictly positive tail t>=2log(phi)/x, independent of q<=1. We use these established identities and their proofs, not an assumption of global uniqueness.

Write b_i=A_i t²+B_i t³+C_i t⁴+O(t⁵). For the three triples (u,v,w)=(1,x,x),(x,1,y),(y,x,z),

    A_i=u²-vw,
    B_i=-u³+vw(2u+(v+w)/2),
    C_i=7u⁴/12-vw(2u²+u(v+w)+(v²+w²)/6+vw/4).

The coefficients H_j of t^j in H therefore satisfy

    H0=A1²-A0 A2,
    H1=2A1 B1-A0 B2-A2 B0+3x A0 A2,
    H2=B1²+2A1 C1-A0 C2-A2 C0-B0 B2
       +3x(A0 B2+A2 B0)-(9/2)x² A0 A2.

Since q0=[1+h² sqrt((2-h²)(2-kh))]^-1, it is analytic at h=0. Substitution and multiplication give

    H0=4a h⁶+O(h⁷),
    H1=(4a+36-k²/4)h⁴ -(k³+216k)h⁵/16+O(h⁶),
    H2=48h²+O(h³),
    H3=12+O(h²).

For H3, at h=0 the Gaussian identity is F=(1-exp(-t))⁴(1-exp(-2t))²(1-exp(-3t)). The expansions hold uniformly with derivatives on compact k,a boxes. The finite polynomial arithmetic is replayed by [the exact symbolic checker](../sims/toeplitz5_secondary_gaussian_agent24.py).

**Global localization.** For a>=0, H0>=0 exactly, since q<=q0. On 0<t<=delta (fixed sufficiently small), H2>=0 and the cubic and higher terms are bounded below by 6t³, uniformly for bounded k,a and sufficiently small h, by analyticity. Thus H>=-C1 h⁴ t+6t³, which is positive for t>=C h² for a sufficiently large fixed C. On [delta,T] use Gaussian positivity and continuity, and beyond a fixed T>2log(phi)/x use the prior common tail. All possible zeros are therefore confined to 0<=t<C h². We may enlarge C without invalidating the argument.

Set t=h²s and K=H/h⁶. The displayed divisibility makes K analytic at h=0, including s=0; exactly

    K(0,k,a,s)=4a+(4a+36-k²/4)s+48s²+12s³.

The second s derivative is 96+72s, uniformly positive on [0,C] for small h. At a=0, K(h,k,0,0)=0 exactly, so the endpoint q0 is ETP whenever J(h,k):=K_s(h,k,0,0)>=0. If J<0, q0 fails even weak TN, and q_c<q0. Here

    J(h,k)=36-k²/4-(k³+216k)h/16+O(h²).

For 0<=k<12 the sign is positive for small h; for k near 12 the analytic implicit function theorem (J_k(0,12)=-6) gives the exact switch k_*(h), with k_*'(0)=-45. Its included side is k<=k_*(h), by strict convexity and the global localization.

For fixed k>12, at h=0 the strictly convex K has negative values for a=0 and is strictly positive for sufficiently large a. It increases strictly with a, hence the unique boundary is the interior minimum K=K_s=0. Eliminating a gives A=12s²+6s³ and the equation in the theorem; the right hand side is strictly increasing on s>=0 and starts at 36. At this zero K_a=4(1+s)>0 and K_ss=96+72s>0. The IFT gives analytic continuations a(h),s(h), and strict convexity plus the uniform global localization proves these are the actual threshold and its unique double zero. Since K(0)>0 there, slightly increasing q makes the minimum negative while preserving endpoint positivity and the tails, yielding exactly two simple roots.

For k near 12 the same IFT for (K,K_s)=0 applies at (h,k,a,s)=(0,12,0,0), because the Jacobian in (a,s) has diagonal 4,96. At the exact switch a=s=0, and differentiation with respect to k gives a_k=0, s_k=1/16 at h=0. Thus above the switch the root has s>0, a>0: the latter also follows by monotonicity and failure at a=0, or from the expansion below. The solution for k below the switch is not used as a positive-axis minimum. For fixed k=12, J=-270h+O(h²); at the zero, Taylor expansion in a,s gives s=(270/96)h+O(h²) and a=12s²+O(h³). In detail the IFT first implies a=O(h²), s=O(h) because K(h,12,0,0)=0 identically. Then K_s=J+96s+O(h²)=0 and K=4a+Js+48s²+O(h³)=0. Hence a=(6075/64)h²+O(h³), proving both finer scalings.

**PSD and admissibility.** The exact prior principal criterion is D_+=(1+z)(1+x)-(x+y)²>=0, D_-=(1-z)(1-x)-(x-y)²>=0. Direct expansion yields

    D_+=2k h³+30h⁴+O(h⁵),
    D_-=k h⁵+(15-4a)h⁶+O(h⁷).

For fixed k>0 both are strict at any bounded a. For k=0 the actual endpoint has a=0 and both are strict. This also covers a neighborhood of the switch k=12. For fixed k<0, D_- at q0 is negative for small h; the previous monotonicity of D_- in q on 0<q<=1 implies it remains negative for all q<=q0. The necessary constraints thus rule out weak TN. In all positive cases the original matrix is TP since exponent one lies beyond the localized zero region and all lower and principal powered minors are strict. At q_c with an interior zero, all powers are TN by the prior analytic approximation argument. At the included q0 endpoint all positive powers are TP. This proves the theorem.

**Scope.** This is a new local classification of the degenerate Gaussian regime, including exact endpoint convention and the secondary transition and its critical ray. It uses no numerical minimization. The global uniqueness of positive minimizing zeros at arbitrary x,rho remains open; external priority and independent review remain pending. The broad source is Fallat–Manjegani–Saeidi Dahaki, arXiv:2610.38757v1 §11.4 and §13, as in the earlier manuscript. No original verified-problem count change.
