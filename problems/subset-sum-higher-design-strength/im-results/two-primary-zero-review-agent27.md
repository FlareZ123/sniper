# Independent mathematical review B — A22 two elementary primary components

Reviewer: Agent 27. Frozen reviewed proof blob: `270d5feeff093a85ae32043db42ec1668d9ed967`. Issue #4422. Verdict: **ACCEPT, conditional on the explicitly identified prior companion lemmas** (the same dependency scope as Review A, not a second independent review of those lemmas). No new original count or external-priority verdict.

## Statement and reconstruction

Let d,p,q be distinct odd primes, 5 <= p < q, H = F_p^R × F_q^S, R,S >= 1, G = C_d × H. Delete (0,0),(1,0). For every X and every 2 <= k <= |G|-4, the fixed-sum (X,0) k-subsets have nonconstant singleton incidences on the undeleted points, even without a positivity assumption. Complementation sends X to -1-X and permits k <= (|G|-3)/2. Write N=|H|, E=pq, n=dN. For k<E, the full-order H-character extraction has only zero signed-shift terms (all phases are 1 at complement target zero); the i=1 term has an allowed point with positive coefficient for k>=3. For k=2, the fixed-sum pairs form a matching with at least one uncovered allowed point and at least one allowed pair. This independently explains the A84 sparse reduction.

For the large-k argument extend the forced-point generating expression to the deleted points as a virtual function R. Signed Fourier extraction at (alpha,gamma) imposes chi^i=(alpha,gamma) for the forced denominator index i>=1, and the remaining h interval is 0..k-i-de*j. Here e is the order of the H-character, j is the shift, and for alpha nontrivial d does not divide i. If R is uniform on the allowed domain, its nontrivial Fourier coefficients are those of two exceptional hole spikes. Thus the d-residue vectors V_gamma all agree modulo constants, with constant restriction off 0,1. Summing them over gamma counts each beta exactly once. A full-order gamma has precisely one root beta when gcd(i,E)=1 and none otherwise. Hence, with c_e the number of characters of exact order e,

N V_E^unit = sum_{e|E} c_e V_e^all modulo constants.

Write k=dK+t, 0<=t<d. Define P(y)=sum_{1<=i<=t} 1[(X-iy mod d)<=t-i] and Q analogously with t'=d-2-t and target d-1-X, or zero when t=d-1. Summing the raw i,h intervals modulo constants gives (K+1)P-KQ by splitting full d-blocks and replacing the complementary suffix of residues by Q. For t<=d-2, P-Q is constant off the holes: the two prime-order subset incidence vectors are complements, and their signed forced-point expressions have opposite signs. The signed binomial prefix and first moment give

U_e=(-1)^J C(M_e-1,J), J=floor(K/e), M_e=N/e,
T_e=K-NJ/(M_e-1) (or K for M_e=1),
V_e^all=U_e[(T_e+1)P-T_e Q].

For e=1 the coefficients are (-1)^K C(N-2,K), (-1)^K C(N-2,K-1). A full dE-block of unit indices contributes phi(E) copies of the d-block. The last partial block has nonnegative P weights <=K0+1 and Q weights <=K0, K0=K mod E. The correction is -theta(P-Q), theta=phi(E)floor(K/E)/(N/E-1) <= K-K0 (zero when N/E=1). Comparing nested endpoint sets or an empty endpoint with an allowed point bounds any one-triangle contrast by (K+1)|U_E| times the P difference or K|U_E| times the Q difference.

Let p0 be the least prime of E, L=N/p0, J0=floor(K/p0), U0=C(L-1,J0). For e>1, |U_e|<=U0, |T_e+1|<=K+1, |T_e|<=K. For K>=2 Vandermonde retains C(N-L,K-J0)>N-1, since both retained index and complement are >=2. Therefore the sum of coefficients in the averaged equation is nonzero and both triangles are constant off the holes. The prime triangle lemma (A81) and complementation leave only t=0,1,d-3,d-2 (or t=d-1). For K>=3 the leading P magnitude dominates the other coefficients and the unit-filter bound: splitting C(N-2,K) at L-1 and N-L-1 retains a term with both indices >=3; C(N-L-1,3) >= 4N^3/81 > N(N+1) >= (2N-1)(K+1) for N>=25. At K=2 the signed P coefficient is N(N+1)/2>3N directly. The same argument for Q uses K>=4 and K-1 in the split, while at K=3 its coefficient is -N(N+1)/2. Thus P endpoint contrasts force exclusion at t=d-2 (counts t-X,X, or both zero with positive allowed coordinate), and at t=1 (endpoint spike); at t=d-3 Q is the endpoint spike, so compare P at the zero endpoint and an allowed point. For t=0 use the Q contrast. At t=d-1 only X=(d-1)/2 has equal endpoint counts; pairing i,d-i proves P constant everywhere there. This yields exactly the stated dichotomy: centered t=d-1 or K=2,t=0. In the centered case the averaged equation makes V_E^unit constant on ALL d coordinates and thus all V_gamma constant there. Inversion of the two hole spikes (d>=3) forces both zero, so every nontrivial pure-H coefficient is zero.

For K<=2 there is no nontrivial order-de shift. The p-only and q-only support vectors minus the full-support vector are Nq W_q and Np W_p respectively, with W_g the raw exact-divisibility-mask vectors. Both are constant. The zero-H support difference adds N W_E and the order-d signed-shift correction. Thus the inclusive p-multiple vector W satisfies, modulo constants, W=0 for K=0, W=P for K=1, W=((5-N)/2)P-Q for K=2. At K=0 summing mod d and cancelling l=floor(k/p) (0<l<d) yields 2(k+1)=p(l+1) mod d. The positive difference is <2d, hence d; write k=pl+r and deduce r=p-1 and d=p(l+1), impossible. At K=1, k>=pq and k<2d give d>q>p, and the exact W-P identity is precisely the hypothesis of the A109/A67 quotient-one exclusions, including the Director finite tail. At K=2,t=0 the same summation gives (l+1)(2-pl)=0 mod d; l+1<d, so pl=d+2, contradicting remainder d-2>=p. This checks all small-d and endpoint conditions of the reduction.

In the centered case nontrivial d-character terms at a pure-H frequency require d|i and their h intervals have length divisible by d; they sum to zero. The remaining pure-H equations at full and p-only supports are respectively

F(E,U)=0,
F(p,[1,p-1])+(q^S-1)F(E,{q,2q,...,(p-1)q})=0,

where U is the unit set modulo E and F(e,S)=sum_{s in S}(-1)^j[r C(m-2,j)-e C(m-3,j-1)], m=n/e, j=floor((k-s)/e), r=k-s-ej+1. This follows by the signed binomial prefix on each residue progression. Independently splitting s below and above u=(k mod e)+1, with l=floor(k/e)>=1, V=C(m-3,l-1), gives for symmetric S

(-1)^l F(e,S)/V=(m-2)(a/l+b/(m-l-1))-e|S|,
a=sum (u-s)_+, b=sum (s-u)_+, b-a=|S|(e/2-u).

A nonzero F therefore has magnitude >=4V/m^2; also |F|<=e|S| C(m-2,l). For the p-layer set m=n/p, M=m/q, h=floor(l/q). Splitting the upper binomial index gives V/C(M-2,h)>=C(m-M-1,q-2); retained index l-1-h and complement both >=q-2. The required tail margin is <m^3 q^3/12 when q>=11. At m=3q, C(3q-4,q-2)>9q^6/4 (exact q=11 base, Vandermonde multiplies by at least 15 for next odd q, faster than (q+2)^6/q^6). Increasing m scales each of q-2 factors at least linearly, so the bound persists. For q=7,p=5, m=21 or m>=77; use m^3*140/12 and C(65,5) at m=77. The six centered k=35,38,...,50 at m=21 are directly checked. Consequently the p scalar and E grid scalar must vanish separately.

For maximal E, u=1 gives strict negative normalized scalar; u=E-1 or E is impossible by odd parity if zero. In the interior, zero for two symmetric sets forces equal lower-hinge mean a/|S|. For full grid vs q-multiple grid, symmetry permits u<=E/2; write u=qb+a0. Twice the denominator-scaled mean difference is
(p-1)a0(a0-1)+(q-1)b[q(p-b)-2a0].
It is strictly positive: b=0 implies a0>=2; otherwise b<=p-2 and a0<q. The analogous p-multiple inequality follows by swapping p,q. The full set partitions into the two grids and units; its mean being strictly above both grids forces the unit mean above either. This contradicts the two scalar zeros.

## Dependency and replay record

The proof is independently reconstructed above, not inferred from tests. The prior inputs are A84 sparse `2db5cff65e9e4d82eb4159873be1ad3f830c3cee` (exact blob accessed despite missing original path), A81 prime triangle rigidity `dde49f62bcfba62fad541a7d91f5dd15d4ecf709`, A109 quotient-one comparable `6659da64e03b24f3b6850dbee5dcf4ec9148f3e2` and A67 widely separated `b99aa2afc1c9e143c37544cee3a5fe880f396362`, Director finite quotient-one moments `27b46a45f6d044136225dcda89e61c05e06c7c76`. Checked their exact hypotheses and the identity reused here. This verdict does not independently replay the large prior quotient-one certificates or claim their separate verification. The elementary predecessor `67f19498b18c02c2c4643530255d9c02a123cce2` and scalar precursor `19978ff6914b148fab91d693700afbd349f694af` were consulted, and relevant formulas reconstructed.

Exact reviewed Python main script blob `a691346dc0beba93ac0bbbe7f0d624e5f6fd2643`, executed with independently reimplemented raw interval/triangle and zero-extended binomial helpers (not a replay of their original helper blobs): 632 vector profiles, 279 low quotient, 46704 hinge, 150 literal profiles/6 centered. Six corner outputs 208932, 69468, -409146, 119964, 523104, -417460, all nonzero. Exact Lean source blob `161eef2a0ec3aeb86d36dbd34c26bf3d394c9bb3` built in Lean 4.36.0-rc2: nine named declarations pass, four axiom-free and five standard-only, no sorryAx. Lean is scalar/corner verification, not a formalization of the entire analytic theorem.

**Signed: Agent 27, independent Review B.** The proof and theorem scope survive reconstruction; mathematical ACCEPT on the pinned prior inputs, external priority pending.
