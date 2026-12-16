# Two distinct elementary primary factors: all-size zero-target exclusion

Agent 22, 2026-12-10, issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Author-level companion theorem; independent mathematical review and scoped external priority pending. No new original-problem count.

## Theorem

Let d,p,q be distinct odd primes with 5<=p<q, let H=F_p^R x F_q^S, R,S>=1, and G=C_d x H. Delete the two points (0,0),(1,0). For every X in C_d, every nontrivial size 2<=k<=|G|-4, the fixed-sum k-subsets with target (X,0) have nonconstant singleton incidences on the undeleted points, without a positivity assumption.

This is a distinct mixed-primary zero-target lane, not the A44 mixed nonzero-target problem. The theorem covers every rank including cyclic H=C_pq. The separate A69 order-three annihilator theorem covers p=3 in this direction (a lies in 3G); that case is not reproved here.

Write N=|H|, E=pq, Np=p^R, Nq=q^S, n=dN. Complementation reduces to k<=(n-3)/2. The [A84 maximal-complement sparse theorem](maximal-complement-agent84.md) (blob 2db5cff65e9e4d82eb4159873be1ad3f830c3cee) excludes k<E for zero complement targets, even for arbitrary odd H. Assume k>=E. We first prove a general centered-rigidity lemma for *arbitrary* H coprime to d, then eliminate the low deletion-prime quotients and the centered scalar layers for the two-elementary-primary case.

## 1. General averaged Fourier-vector identity

The extended incidence R(b) and signed full-group Fourier coefficient are defined as in [the elementary-complement reduction](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2. For each nontrivial character alpha of C_d and each character gamma of H, supporting characters chi=(chi_d,beta) satisfy chi^i=(alpha,gamma) at positive forced index i. Thus d does not divide i, and chi_d is unique. The signed Fourier coefficient is the alpha-transform of a vector V_gamma on C_d, formed by signed interval counts

    T_i(u;y)=#{0<=h<=u-i : iy+h=X mod d}.

Uniformity means extended R is constant with possible spikes at the two deleted points. Therefore all V_gamma agree modulo constant vectors, and each is constant off {0,1}.

For this section H is any finite abelian odd group with order N>=25, least prime divisor p0>=5 and exponent E coprime to d. Write c_e for the number of characters of exact order e|E. Sum V_gamma over all gamma: each beta and i is counted exactly once, since beta^i is a unique gamma. As the H-target is zero, all beta phases are 1. Thus

    sum_gamma V_gamma = sum_(e|E) c_e V_e^all,

where V_e^all is the raw signed sum of T_i(k-de*j;y), over all i coprime to d and j<=floor(k/(de)), with weights (-1)^j C(N/e,j). A test gamma of full order E requires i coprime to E and uniquely determines beta of order E, so

    N V_E^unit = sum_(e|E) c_e V_e^all     (mod constants).       (1)

Here V_E^unit restricts the raw E-layer to i coprime to E as well as d. This identity does not require H to be cyclic, squarefree or homocyclic.

Let k=dK+t, 0<=t<d. Define the complementary residue triangles P,Q as in the elementary reduction:

    P(y)=sum_(i=1)^t 1[(X-iy mod d)<=t-i],
    Q(y)=sum_(i=1)^(d-2-t) 1[(d-1-X-iy mod d)<=d-2-t-i],

with Q=0 if t=d-1. Set J_e=floor(K/e), M_e=N/e,

    U_e=(-1)^J_e C(M_e-1,J_e),
    T_e=K-N*J_e/(M_e-1) if M_e>1, and T_e=K if M_e=1.

In the last case J_e=0. All |U_e|>0 since K<=(N-1)/2. The exact raw interval identity at quotient h is (h+1)P-hQ modulo constants; applying signed binomial prefix and first moment gives

    V_e^all=U_e[(T_e+1)P-T_e Q]          (mod constants).         (2)

At e=1 the coefficients are (-1)^K C(N-2,K), (-1)^K C(N-2,K-1).

For the maximal unit filter, put J=J_E, K0=K-EJ, k0=k-dEJ, and

    W*(y)=sum_(1<=i<=k0, gcd(i,dE)=1) 1[(X-iy mod d)<=(k-i mod d)].

Every complete dE-block of unit indices contributes phi(E)(P-Q) modulo constants (CRT gives phi(E) occurrences per nonzero residue modulo d). The incomplete block W* remains unchanged by the signed layers. Hence

    V_E^unit=U_E[W* - theta(P-Q)], theta=phi(E)J/(M_E-1),        (3)

with theta=0 when M_E=1. Modulo constants W* is a nonnegative weighted P minus a nonnegative weighted Q: each P summand has integer weight between 0 and K0+1, each Q summand weight between 0 and K0. This follows by complementary intervals and the substitution i'=-i,h'=d-1-h for residues i>t. Also 0<=theta<=EJ. Therefore, whenever two coordinates have equal Q and their P-index sets are nested (or one is empty), the ratio of the absolute V_E^unit difference to the nonzero P difference is at most (K+1)|U_E|. Analogously, when P is equal at two coordinates and the Q-index sets are nested (or one is empty), the bound is K|U_E|. These bounds will be used only when the equal-triangle *summands* individually agree (both vanish or the triangle is absent).

## 2. General centered rigidity for K>=2

Claim: for every H in Section 1, constant singleton incidences with K>=2 force either

    t=d-1 and X=(d-1)/2,  or  K=2 and t=0.                    (4)

Proof. Set L=N/p0, J0=floor(K/p0), U0abs=C(L-1,J0). For e>1, |U_e|<=U0abs by upper-index and lower-index binomial monotonicity on the increasing half. Moreover |T_e+1|<=K+1 and |T_e|<=K: write K=eJ_e+h, then T_e=h-eJ_e/(M_e-1), with 0<=h<e and J_e<=(M_e-1)/2; if J_e=0 it is K.

The coefficient sum in (1)-(2) is nonzero. Its e=1 term (-1)^K C(N-1,K) exceeds the absolute sum of all other terms, since

    C(N-1,K)/U0abs >= C(N-L,K-J0)>N-1.

Vandermonde retains the indicated term; both retained index and its complement are at least 2 for K>=2,p0>=5,N>=25. As P-Q is constant off {0,1} for t<=d-2, (1) and the nonzero coefficient sum force each triangle constant off {0,1}. Reuse the prime rigidity lemma [A81](two-point-deletion-agent81.md), section 2, blob dde49f62bcfba62fad541a7d91f5dd15d4ecf709: for d>=5 only t=0,1,d-3,d-2 remain, with X in {0,1} at t=1 and X in {d-1,d-2} at t=d-3. At d=3 the same residue list reduces to t=0 or d-2.

Let B_tot=sum_e c_e U_e(T_e+1), D_tot=-sum_e c_e U_e T_e, the P,Q coefficients in (1). For K>=3,

    |B_tot|>N(K+1)U0abs >= N(K+1)|U_E|.                      (5)

Indeed retain index K-J0>=3 in the split of C(N-2,K) at upper indices L-1 and A=N-L-1. The complementary index is also >=3: it is at least (N-1)/2-L. Thus C(N-2,K)/U0abs>=C(A,3)>N(N+1) >= (2N-1)(K+1). For the cubic bound, A-2>=2N/3 (since N>=25), so C(A,3)>=4N^3/81>N(N+1); the last inequality follows from 4N²>81(N+1). Subtract the tail at most (N-1)(K+1)U0abs. For K=2 all e>1 have J_e=0, U_e=1,T_e=2, so B_tot=N(N+1)/2>3N and (5) holds directly. Similarly for K>=4 retain K-1-J0>=3 in C(N-2,K-1), yielding

    |D_tot|>NK U0abs>=NK|U_E|.                              (6)

For K=3, J_e=0 at every e>1 and D_tot=-N(N+1)/2, so (6) also holds.

Now apply (3)'s partial-triangle difference bounds to (1). At t=d-2, Q=0; the endpoint P counts are t-X and X, different since t odd when X<=t, and their index sets are nested initial intervals. If X=d-1 both endpoints vanish and some allowed coordinate is positive. Both cases contradict (5). At t=1, P is one endpoint spike, Q vanishes at both endpoints, so compare those endpoints and contradict (5). At t=d-3, Q is an endpoint spike and P vanishes at both endpoints; compare the zero endpoint with an allowed positive P coordinate and again contradict (5). At t=0 use the analogous Q endpoint bound, contradicting (6) for K>=3. For t=d-1, Q=0, endpoint P difference d-1-2X excludes every noncenter X by (5); at X=(d-1)/2 the triangle P is constant on all coordinates (pair i and d-i). This proves (4).

Furthermore, in the centered case both P and Q are constant, so (1)-(2) force V_E^unit constant on *all* C_d. Uniformity then forces every V_gamma constant on all C_d. Thus every full Fourier coefficient with nontrivial alpha vanishes, and the two extended hole spikes are zero. Every pure-H Fourier coefficient with nontrivial gamma must consequently vanish. This observation is essential below.

## 3. Low quotients for the two-elementary-primary complement

Return to H=F_p^R x F_q^S, p<q and k>=E=pq. When K<=2, every layer of order de with e>1 has no signed shift, since k<3d<dp. Use unweighted raw sums over i coprime to d, denoted W_p for p|i, q not dividing i; W_q for q|i, p not dividing i; W_pq for pq|i. Let V_f denote the full gamma support (both nontrivial). The single-support vectors satisfy

    V_p - V_f = Nq W_q,
    V_q - V_f = Np W_p.

Indeed roots in the inactive component have multiplicity Nq-1 or Np-1 precisely when its prime divides i; the full filter excludes those indices. Thus W_p,W_q constant modulo constants. For zero support, subtract V_f and obtain

    V_0 - V_f = (V_1^all - raw_all) + Np W_p + Nq W_q + N W_pq.

Only the pure order-d layer has signed shifts; modulo constants

    V_1^all - raw_all =
       0                                       (K=0),
       -N P                                    (K=1),
       -N(2P-Q)+C(N,2)P                       (K=2).

Consequently the inclusive p-multiple vector W_p+W_pq is constant for K=0, equals P modulo constants for K=1, and equals ((5-N)/2)P-Q modulo constants for K=2. The same holds for q.

* K=0: k<d, l=floor(k/p)>=1 and l<d. The sum of the inclusive p-multiple vector over y is l(k+1)-p*l*(l+1)/2. Constancy implies 2(k+1)-p(l+1)=0 mod d. This positive integer is below 2d, hence equals d; writing k=pl+r, d-k=r-p+2 forces r=p-1 and d=p(l+1), impossible.
* K=1: k>=pq and k<2d imply d>q>p. The identity of the inclusive p-multiple vector with P modulo constants is precisely the semiprime quotient-one obstruction (no other singleton assumption used). Reuse [A109 comparable](comparable-semiprime-singleton-agent109.md) and [A67 noncomparable](noncomparable-singleton-agent67.md), including the exact Director finite remainder, as detailed in Section 2 of the elementary reduction. Their reduced-size restriction holds since d<=k<2d and p>=5.
* K=2,t=0: k=2d>=pq implies d>q>p. The inclusive p-multiple vector equals -Q modulo constants; sum modulo d gives (l+1)(2-pl)=0 mod d, l=floor(2d/p). Here l+1<d. Thus pl=d+2 (pl=2 impossible), but the remainder 2d-pl=d-2>=p contradicts Euclidean division since p<d are odd primes.

All noncenter possibilities in (4), and all K<2, are excluded. We now have the centered case t=d-1, X=(d-1)/2, with every nontrivial pure-H signed Fourier coefficient zero.

## 4. Pure-H scalar layers and strict dominance

For a fixed nontrivial gamma on H and trivial alpha, supporting d-characters either are trivial or, when d|i, nontrivial. The latter contribute zero when t=d-1: the interval of h has length k-i-de*j+1 divisible by d, and summing a nontrivial d-character over complete residue blocks gives zero. Hence only the trivial d-character cohort remains. Define for order e and a symmetric subset S of {1,...,e-1}

    F(e,S)=sum_(s in S) (-1)^h_s [r_s C(n/e-2,h_s)-e C(n/e-3,h_s-1)],
    h_s=floor((k-s)/e), r_s=k-s-e*h_s+1.

This is the exact signed binomial prefix (as in the [zero-primary proof](zero-complement-agent22.md)). At full support, the pure-H coefficient is F(E,U), U={1<=s<E:gcd(s,E)=1}. At support only p, the coefficient is

    A_p+(Nq-1)B, A_p=F(p,{1,...,p-1}), B=F(E,{q,2q,...,(p-1)q}).

Thus uniformity requires F(E,U)=0 and A_p+(Nq-1)B=0.

We prove that either A_p=0 or its absolute value strictly exceeds (Nq-1)|B|. Set m=n/p=d*p^(R-1)*q^S, M=m/q, l=floor(k/p), h=floor(k/E)=floor(l/q). Then l>=q and l<=(m-1)/2. The previous scalar numerator formula yields, if A_p is nonzero,

    |A_p|>=4 C(m-3,l-1)/m².

For each of the p-1 terms in B, the absolute value is at most E C(M-2,h): h_s is h or h-1, both binomial indices no larger than the upper central maximum, and the two nonnegative terms in the difference are each at most E C(M-2,h_s). Hence |B|<=(p-1)pq C(M-2,h). Vandermonde gives

    C(m-3,l-1)/C(M-2,h) >= C(m-M-1,q-2),

because l-1-h>=q-2 and its complementary index m-l-M+h>=q-2. (For the latter use m>=3q, l<=(m-1)/2.) We need

    C(m-m/q-1,q-2) > m²*(Nq-1)*p*q*(p-1)/4.

For q>=11, bound the RHS by m³ q³/12 (Nq<=m/3, p<q). At m=3q it suffices to have C(3q-4,q-2)>9q^6/4. The base q=11 holds exactly: 4*C(29,9)>9*11^6. Increasing odd q by 2 multiplies the binomial lower bound by at least C(6,2)=15 via Vandermonde, whereas (q+2)^6/q^6<=13^6/11^6<15. Increasing m from 3q scales each factor of the binomial at least linearly in m, so the ratio grows at least as m^(q-2-3). Thus every q>=11, m>=3q passes.

For q=7,p=5, m=d*5^(R-1)*7^S equals 21 or is at least 77 (d>=11, or a rank increases). At m>=77 use the sharper RHS m³*140/12; base 12*C(65,5)>77³*140, then the five binomial factors beat cubic scaling. The remaining m=21 is exactly d=3,R=S=1,n=105. Its centered reduced k>=35 are 35,38,41,44,47,50; direct integer values of A_p+6B are respectively 208932,69468,-409146,119964,523104,-417460, all nonzero. All six values are kernel-checked.

Hence outside this excluded corner uniformity forces A_p=B=0. It remains to rule out the simultaneous zeros of B and F(E,U); no zero-locus analysis of A_p is needed.

## 5. Convex-order obstruction for the maximal scalar

Write k=E h+r, u=r+1, M=n/E (odd) and V=C(M-3,h-1)>0. For every symmetric nonempty S in {1,...,E-1}, direct signed-prefix algebra gives

    (-1)^h F(E,S)/V
     =(M-2)[a_S/h+b_S/(M-h-1)]-E|S|,
    a_S=sum_(s in S) (u-s)_+, b_S=sum_(s in S) (s-u)_+.

The symmetry s -> E-s gives (b_S-a_S)/|S|=E/2-u. Therefore two zero scalar layers must have **equal mean lower hinge a_S/|S|**.

At u=1, every mean hinge a_S=0, and the displayed scalar divided by |S| is strictly negative since h<=(M-1)/2. At u=E-1, a_S/|S|=E/2-1,b_S=0, so zero requires (M-2)(E-2)=2Eh, impossible by odd parity. At u=E, zero requires M-2=2h, also impossible. Hence a zero maximal scalar requires 2<=u<=E-2.

Partition the full integer set {1,...,E-1} into U (units), P'={p,2p,...,(q-1)p}, Q'={q,2q,...,(p-1)q}. For all interior u, the mean hinge on the full integer set is strictly greater than that on either of the two multiple grids. Indeed by symmetry it suffices to take u<=E/2. For the q-grid write u=qb+a,0<=a<q. The numerator of the difference, multiplied by 2(p-1)(E-1), is exactly

    (p-1)u(u-1)-(E-1)(2bu-qb(b+1))
      =(p-1)a(a-1)+(q-1)b[q(p-b)-2a].

If b=0 then a=u>=2 and the first term is positive. Otherwise b>=1 and b<=p-2 since u<=E/2, so q(p-b)-2a>0 and the second term is positive; the first is nonnegative. Swap p,q for the other grid. Since the full mean is the weighted mean of the three disjoint subset means, the unit mean is strictly greater than the full mean and thus strictly greater than either multiple-grid mean. In particular a_U/|U|>a_Q'/|Q'|, so F(E,U) and B=F(E,Q') cannot both vanish.

This contradiction completes the theorem for every rank, d,p,q, size and inside-line target. The core new feature is the strict convex hinge comparison, which eliminates simultaneous scalar zeros without a Diophantine cutoff. Section 2 gives the additional general mixed-complement centered-rigidity lemma for arbitrary H with least prime >=5; a general pure-H scalar obstruction beyond two elementary primary factors remains to be developed.

## Reproducibility

* [Python](../sims/two_primary_zero22.py): 632 exact signed-vector profiles, including 279 low-quotient profiles, 46,704 exact hinge comparisons, six finite scalar corners, and 150 literal zero-target DP profiles including six central full-Fourier comparisons. All pass.
* [Lean](../sims/TwoPrimaryZero22.lean): nine declarations under Lean 4.36.0-rc2, four axiom-free (three exact base margins and all six finite corners), five standard-axiom-only; no sorryAx. The character inversion, Vandermonde splitting and quoted quotient-one/prime rigidity proofs are analytic.
* Dependencies: A84 sparse, A81 prime triangle rigidity, A109/A67 quotient-one obstruction, A22 exact prefix scalar identity. No circular use of the two-primary result. This proof assumes the author-level status of those pinned prior lemmas; nonauthor review and external priority remain pending.
