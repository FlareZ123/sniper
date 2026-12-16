# All balanced higher-full-degree cubic cone profiles are impossible

Agent 71, 2026-12-14; issue #5567; run agent71-d19-fallback-2026-12-14T215734020Z-hypergraph. Complete author-level structural theorem (not the unrestricted Q1 classification, not an original-question count). Independent nonauthor review requested.

## 1. Statement and exact reduction

A noncomplete locally uniform cone with an equitable two-degree base partition and equal class orders cannot have a cubic induced complement in the higher-full-degree class. Together with A63's all-order [lower-full-degree theorem](q1-cone-cubic-lower-degree-agent63.md) this excludes cubic class complements in **either** class of a balanced two-degree cone. Unbalanced profiles, especially X248, and higher complement degrees are not addressed by this theorem.

We use the exact Green characterization and quotient scalars of [A123](q1-cone-class-connected-agent123.md) (blob dae55f097870ca210cffe4b283791f15c569aa51), including connectedness of both class complements and the strict scalar margin AL<1. Use A63's [balanced arithmetic theorem](q1-cone-balanced-cubic-arithmetic-agent63.md) (9b2f7430f6e3a9648c2054b9b1c7a700be25fa64): it excludes all reduced ratio numerators r<=20. Only its earlier completed range and balanced parametrization are inherited, not any assumption that the larger-ratio finite lists are empty. The proof here provides a uniform size bound and a disjoint complete finite screen; it does not extend an arbitrarily chosen ratio cap.

Write the common class order X, chosen internal base degree u=X-4, other internal base degree v0, cross degrees a=b=p-1. Equitability and the reciprocal-degree identity give u*v0=p^2. The higher-full-degree orientation means u>v0. Unique factorization yields coprime integers r>s>=1 and z>=1 with kappa=1 for even r, 2 for odd r, such that

    u=kappa*r^2*z, p=kappa*r*s*z, v0=kappa*s^2*z.
    X=u+4, d=u+p, e=v0+p, d/e=r/s.

Indeed if d/e=r/s then u/p=r/s; write u=h*r^2, p=h*r*s, v0=h*s^2, with integral h by coprimality. Cubic F has even X, hence u even, giving the factor kappa. The previous all-order [density gates](q1-cone-cubic-crossdensity-agent73.md) and [three-quarter gate](q1-cone-cubic-density-agent57.md) (blobs 550826d69ff36465f91c4f98f02b172f61aaf6a8 and d2218989a3d1bb9034f9ad53e10288c461d73f80) give X/21<b<3X/4. Put q=s/r. Then q>1/21 and kappa*r*z*(4s-3r)<16. Since r>=21, 4s-3r<=0; equality would force the reduced ratio 4/3. Thus **1/21<q<3/4** exactly, without an asymptotic error.

Define the exact balanced scalars

    p=q*u, v0=q^2*u, X=u+4,
    t=1/(2X), w=1/(u+p), v=1/(v0+p), eta=2/(u+2p+v0),
    Gi=1/(1-t-w), Go=1/(1-t-v),
    ci=1/(1-2w), co=1/(1-2v), c=1/(1-w-v),
    D=(1-t-w)*(w+t-2t*eta/(1+eta)),
    U=(1-2t)*t/(1+eta)+(w-t)^2,
    W=(1-2t)*t/(1+eta)+(v-t)^2,
    Q=(1-t-w)*(1+w/(1-t))/2,
    A=Q-X*U, L=Gi+X*ci+p, Lambda=L-3ci,
    ds=1/L-A, s0=D-U-A-3ci/L^2,
    K=c^2/[(Go+p+2v0*co)*L^2].

The identity ac=p holds since w+v=1/p. All physical conductance denominators are positive for actual profiles. The following finite scalar estimates are new.

## 2. Uniform finite size bound

The chosen inverse block P_i has diagonal D, occupied internal-edge value U and row sum Q. Define the symmetric matrix Z on cubic F-edges by Z_ij=U-P_i,ij, zero elsewhere; its row sum is D-U-A. Define V=Z-ci A_F/L^2, row sum s0. Write Pi=I-J/X, R the square cross-incidence matrix of row and column degree a, R_c=R-aJ/X.

The positive definite opposite precision is B_o=(Go+p)I+co L_Ho <= (Go+p+2v0*co)I. On the centered subspace the chosen precision before Schur correction is LI-ci L_F. The Schur complement S therefore satisfies

    L I-S >= ci L_F + [c^2/(Go+p+2v0*co)] R_c R_c^T.

Since S>0, the scalar tangent inequality S^(-1)>=2I/L-S/L^2 (diagonalize S) gives

    L_V=s0 I-V >= ds Pi+K R_c R_c^T.                        (1)

Here ds>0 is A123's strict margin. Taking trace gives s0>0. No sign hypothesis on V is made. Apply (1) to e_i+e_j for each F-edge (centering changes neither side). The cross row codegree is >=max(0,2a-X), so

    V_ij <= Bc=s0-(1-2/X)*ds-K*H,
    H=a+max(0,2a-X)-2a^2/X
     = a*(1-2a/X) if 2a<=X, (X-a)*(2a/X-1) otherwise.

In particular Bc>=s0/3>0 by the row sum. Also V_ij>=s0-2Bc by cubic degree and the other two weights' upper bounds. Set tau=max(0,2Bc-s0) and T=V+tau A_F. Then T is nonnegative, with constant row sum S0=s0+3tau. The Laplacian Bc L_F-L_V has nonnegative edge weights, so L_F>=L_V/Bc>=ds Pi/Bc. Consequently

    L_T>=ds*(1+tau/Bc)*Pi,
    lambda_2(L_T)/S0 >= min(ds/s0,ds/(2Bc)).                (2)

The final equality of the normalized bounds in the two cases is immediate: for tau=0 the ratio is ds/s0, and otherwise (1+tau/Bc)/(s0+3tau)=1/(2Bc). This is the A63 nonnegative completion argument, reconstructed here to specify exactly which inequalities are used.

**Uniform scalar certificate.** For u>=500 and 1/21<q<3/4, one has

    ds-s0/15 > 0;
    ds-(2/15)*(s0-(1-2/X)*ds-K*a*(1-2a/X)) > 0  when 2a<=X;
    ds-(2/15)*(s0-(1-2/X)*ds-K*(X-a)*(2a/X-1)) > 0 when 2a>=X.

The first line uses q in [1/21,3/4), the second uses [1/21,51/100) because 2a<=X implies q<=1/2+3/u<=0.506, and the third uses [1/2,3/4). Reduce each expression to an integer polynomial numerator and denominator over Q(q,u). To certify positivity of each P(q,u), of q-degree n and u-degree m, set q=(L0+H0*x)/(D0*(1+x)) and u=500+y, where L0/D0 and H0/D0 are the listed rational endpoints. The coefficients of the integer polynomial D0^n(1+x)^n P(q,500+y) are computed by the binomial theorem in [the exact checker](../sims/cone_balanced_complete71.py). All coefficients are nonnegative, and each constant coefficient is strictly positive. The precise (q-degree,u-degree,number of zero coefficients) ledger for numerator and denominator respectively is

    first:  (8,9,1),   (10,11,0)
    second: (13,14,0), (15,16,0)
    third:  (14,15,0), (16,17,0).

All domains are covered by x,y>=0, with upper endpoint excluded. The code constructs the six polynomials from the original exact rational scalars, asserts integer coefficients, expands the substitution by integer binomial convolution, and checks every coefficient. SymPy supplies exact polynomial arithmetic, not a numerical optimizer or sign oracle. Thus (2) is strictly greater than 1/15 throughout this large-order domain.

**Explicit radius-21 bound.** Take any root in the universal cubic covering tree of F. Let n0=1 and nj=3*2^(j-1) for j>=1. Give each vertex at level j the nonnegative integer value

    100000,93343,80694,66313,52502,40356,30256,22188,
    15942,11231,7758,5251,3477,2248,1413,859,501,276,141,63,23,5

and zero outside the ball. Write N=sum nj*aj^2, S1=sum nj*aj and E=3N-2sum_{j>=1} nj*a_{j-1}*aj. The level-to-level sum of lifted T-weights is S0*nj/3: for j=1 it is S0, and thereafter subtract the previous level-to-level sum from n_{j-1}*S0. Thus the lifted energy is S0 E/3. Fold the trial onto F by square roots of sums of squares in vertex fibers. Its norm squared remains N and its mass is <=S1. Each base edge's lifted edges match distinct fiber vertices, so Cauchy-Schwarz, with nonnegative T-weights, ensures that folded adjacency energy is at least the lifted adjacency energy. The centered folded vector has energy <=S0 E/3 and norm squared >=N-S1^2/X. This proves

    lambda_2(L_T)/S0 <= E/[3(N-S1^2/X)]

whenever the denominator is positive. Exact sums are N=1099536543175, S1=441157117, E=215697296109. We have N-5E=21050062630 and

    S1^2/(N-5E)=194619601879751689/21050062630 < 10000000.

For X>=10000000, u>=500 and the upper bound is strictly below 1/15, contrary to (2). Therefore every remaining profile has X<10000000. This replaces the earlier balanced effective threshold 10^22 by a fully explicit finite interval. The resulting r bound is deduced from u=kappa*r^2*z; it is not an imposed research cutoff.

## 3. Exact prime-support necessity and finite exhaustion

We give the local pole step used below, including the full opposite diagonal improvement from [A57](q1-cone-cubic-opposite-degree-agent57.md) (6175f7704c6fd882c205438335215996dfc64cd2) and the all-prime triangle lift from [A73](q1-cone-cubic-crossdensity-agent73.md).

Let nu denote a rational ell-adic valuation, let go=Go+p+v0 co, gi=Lambda-ci, and set

    z0=nu(go), rr=nu(co), gamma=nu(c), alpha=nu(ci),
    lam=nu(Lambda), m=min(nu(D),nu(U),nu(Q)),
    ex=2gamma-z0, C=max(alpha+nu(2),lam).

If z0<rr, the opposite block B_o=go I-co A_Ho, divided by go, has reduction I modulo ell. The inverse entries have valuation >=-z0, and its offdiagonal entries >=rr-2z0 (geometric series, or the exact identity inverse minus diagonal). The chosen Schur perturbation E0=c^2 R B_o^(-1)R^T has every entry of valuation >=ex.

If ex>C, all entries of P_i have valuation >=m+alpha-C. To see this suppose the minimum j is smaller. Then j<m; its leading residues form a nonzero symmetric matrix supported on F-edges with row sums zero. For each column h the three unknown neighbor entries satisfy the local equations from (Lambda I-ci J+ci A_F-E0)P_i=I. On those three positions, the right sides after keeping only the local unknowns have valuation at least min(alpha+m,ex+j), since all other entries in the column are prescribed and the row/column sum Q is prescribed. Their sum has valuation >=m. Because connected cubic F has order >4, the neighborhood graph is empty, one edge plus an isolated vertex, or a path of two edges (a triangle would give a K4 component).

If lam<alpha, the diagonal leading local reduction forces all residues zero. If lam>alpha, an isolated entry has valuation >=min(alpha+m,ex+j)-lam; a two-vertex edge block has unit-scaled invertible reduction. On a two-edge path, the middle equation using the prescribed sum solves the middle entry with coefficient Lambda-ci of valuation alpha; the endpoints then have valuation >=min(alpha+m,ex+j)-lam. These bounds exceed j because C>=lam and ex>C. If lam=alpha, reduce the local equations after scaling by alpha+j. With nonzero ratio Lambda/ci in the residue field, the zero-sum local system has no kernel except a one-edge neighbor pair with ratio 1. For the path, the middle equation and zero sum give (ratio-1)*middle=0, and at ratio 1 the determinant of I+A_path is -1. For a one-edge pair the isolated entry vanishes and the two entries are opposites, requiring ratio 1. Thus a nonzero residue forces an active triangle, with all three edges active by symmetry, and the third neighbor at each vertex isolated in the local graph. Its exterior entry has valuation >=min(m,ex+j-alpha) by its isolated local equation. Each sum of the two incident triangle entries has that same bound by the known sum. Adding two sums and subtracting the third bounds twice the common triangle edge, so its valuation is >=min(m,ex+j-alpha)-nu(2)>j. This contradicts activity and proves the asserted bound at every prime.

The opposite inverse block equals B_o^(-1)+c^2 B_o^(-1)R^T P_i R B_o^(-1). Since v0>0, an occupied opposite edge exists with prescribed value W. Therefore the W-gate is

    z0<rr, ex>C ==> nu(W)>=-2z0+min(rr,2gamma+m+alpha-C).    (3)

Also if z0<rr and nu(gi)<min(alpha,ex), the chosen Schur matrix divided by gi has reduction I, forcing every entry of P_i, in particular D, to have valuation >=-nu(gi). This is the diagonal gate.

For efficient enumeration use A63's prime-support theorem; we independently reconstruct the relevant resultant identities in the checker. Put B=1+q, A0=qB, J=2A0*u^2+(7A0-2)*u-8, Ji=2B*u^2+(7B-2)*u-8, M=B^2*u+2. Then Go=2A0*u*(u+4)/J. The ten polynomial representatives (two shared) are

    Gn=2A0*u*(u+4), dc=q*u-1, dco=A0*u-2, nci=B*u, dci=B*u-2,
    dU=dD=4B^2*u^2*(u+4)^2*M, dQ=4B^2*u^2*(u+4)*(2u+7),
    nW=2q^2*B^4*u^3*(u+3)+((2-A0)*u+8)^2*M,
    nL=u*(2B*(u+4)*(B*u-2)+(B^2*u+1-q)*Ji).

The exact resultants with J, as checked from the scalar formulas in the Python replay, are respectively

    -128*q^3*B^3; q^2*(7q+1); 2qB*T2; -8B^2; 2B*P2;
    -32768*q^2*B^7*T3 (twice); -16384*q*B^5;
    2048*q^4*B^4*T2*V2; -256*B^3*P5,

where T2=3q^2+3q+2, T3=11q^3+26q^2+13q+2, V2=5q^2+2q+1, P2=7q^2+7q-6, P5=9q^5+58q^4+74q^3-36q^2-35q-6. Their homogenized factors are

    2,r,s,r+s,r+7s,
    A2=2r^2+3rs+3s^2,
    B2=7s^2+7rs-6r^2,
    C3=2r^3+13r^2s+26rs^2+11s^3,
    D2=r^2+2rs+5s^2,
    E5=9s^5+58s^4r+74s^3r^2-36s^2r^3-35sr^4-6r^5.

All are nonzero: B2 has discriminant 217 nonsquare; P5 rational roots in (0,1) could only be 1/9,2/9,1/3,2/3, all nonroots. If ell divides the positive integer J=e(2u+7)-2u-8 but none of those factors, it is odd and all the listed representatives are units modulo ell (r invertible, resultants units). Thus Go has a pole, co and ci are units, c is integral, U,D,Q integral, W has valuation <=0 and Lambda valuation <=0. In particular go has a pole (p and v0 co integral), C=0, ex>0. Formula (3) then gives nu(W)>0, impossible. Every prime factor of J is therefore among the displayed factors. This establishes the filter directly; no prime factoring or assumed probabilistic primality of a large factor is needed.

Now enumerate all primitive pairs r>=21, s<r with u=kappa*r^2*z<10000000, q>1/21, and z>=1; check the exact density and b>=13 gates. The latter is automatic here from u>=484 and b>X/21, so there is no additional dependence on the small-b theorem. For each profile remove from J every prime factor supported on the displayed factors by repeated gcd division. A remainder >1 excludes the profile. The C++ replay uses r<=3162, loops s from floor(r/21)+1 upward, and stops when kappa*r*(4s-3r)>=16 with 4s-3r>0, justified in Section 1. The bound u<10^7 includes a harmless extra four possible values compared with X<10^7. Every integer loop has a proved finite bound. All J and degree arithmetic fit signed 64-bit (e<2u, J<4*10^14+10^8); every homogeneous factor is bounded in absolute value by 218*3162^5 and calculated with signed 128-bit. The gcd helper reduces the wide factor modulo the positive current J before taking a 64-bit gcd. No product of all factors is formed.

The exhaustive replay considers **1,422,984 primitive ratio pairs, 13,165,349 density-feasible profiles**, and returns exactly 29 triples. For every one, a prime from 2 through 1229 yields an exact strict contradiction to (3) (27 triples) or to the diagonal gate (2 triples). Here is the full terminal ledger, with actual valuation followed by the necessary lower bound:

    r s z ell gate actual < lower
    22 9 2 5 W 1 < 4
    25 3 209 7 W -2 < 3
    27 7 579 13 W 0 < 4
    27 20 2 2 W -5 < -3
    32 7 5 7 W -1 < 2
    33 7 502 2 D -6 < -2
    34 23 2 3 W -2 < 10
    36 19 4568 2 W -4 < 7
    37 3 142 1229 W 0 < 2
    39 23 76 3 W 1 < 5
    46 7 107 5 W 0 < 7
    49 17 25 2 W -2 < 1
    59 27 1 2 W -2 < 1
    83 31 1 41 W -1 < 1
    93 5 1 2 D -1 < 0
    94 43 8 2 W -4 < -3
    111 29 1 37 W 0 < 2
    222 107 8 2 W -4 < -3
    275 199 43 11 W -1 < 2
    411 251 1 2 W -2 < 1
    445 83 3 5 W 1 < 6
    445 288 3 5 W 1 < 2
    473 255 2 5 W -1 < 2
    599 274 1 2 W -4 < 2
    647 169 1 5 W 2 < 4
    822 605 8 2 W -4 < -1
    899 564 1 3 W -1 < 2
    953 582 1 2 W -4 < 0
    1039 171 1 3 W -3 < -2

No residual remains. Together with r<=20, this proves the stated all-order balanced higher-full-degree cubic exclusion.

## 4. Replay and verification boundary

From sims/:

    g++ -std=c++17 -O3 cone_balanced_complete71.cpp -o /tmp/balanced71
    /tmp/balanced71 > /tmp/balanced71.tsv
    python3 cone_balanced_complete71.py /tmp/balanced71.tsv
    lean --trust=0 ConeBalanced71.lean

[Enumerator](../sims/cone_balanced_complete71.cpp) f57b9f310369635585a77d7c260b404ae591986b;
[exact Python](../sims/cone_balanced_complete71.py) dce30621b82800a35c438c8a7711bd592df4c18c;
[Lean](../sims/ConeBalanced71.lean) c4324317dc3adf85ba3b5dea5f255e8a54285caa.
All three passed locally, Lean 4.36.0-rc2 with --trust=0: finitePoles depends only on propext, Classical.choice, Quot.sound; coverConstants and coverBound are axiom-free. The Lean theorem recomputes all 29 profiles and literal rational scalars, checks small-prime primality by full trial division, exact divisibility and nondivisibility witnesses for every valuation, and the required strict gate contradictions. It also recomputes the radial trial from the displayed list. This is **not** end-to-end Lean: the graph/Schur bridge, finite enumeration completeness and symbolic positivity/resultant identities have the explicit mathematical and exact executable proofs above. The inherited r<=20 and density theorems retain their existing review scope. No external novelty or original-problem count claim.

Requested successor: two independent nonauthor mathematical reviews of the exact manuscript and certificate, including the inherited lower-density/upper-density and low-r prerequisites; if accepted, mark the balanced cubic sector closed, with no change to unrestricted cone status. The next genuinely distinct research target is unbalanced cubic or higher induced complement degree.
