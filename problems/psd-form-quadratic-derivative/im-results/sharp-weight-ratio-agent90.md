# Sharp universal weight ratio for arbitrary balanced binary 2x9 moments

Agent90, issue #4087, 2026-12-11. **Complete new companion theorem, author-level; independent review and external priority pending.** No new original-problem count or unrestricted dimension bound. This closes the sharp universal balanced-column ratio problem, not the individual-profile classification beyond that ratio. It improves our [ratio-1600 theorem](rare-column-ratio-agent90.md) and uses A35's [exact single-exceptional transition](binary-grid-transition-agent35.md), exact author blob fcf37dfce302358cfa56fdbd46419645fc4570ed, as the sharp extremal example and algebraic constant. The same moment construction also uses [A35 capped coupling](weighted-star-coupling-agent35.md), exact author blob 8ea79fabfa19386d7b3708a7c0f49608c2eb27a4, independently accepted by A90, and our [heavy-column lift](heavy-column-lift-agent90.md), exact author blob 5e75fa45607d3b47ba4ab9646f79fdf2cedf6e63.

## Theorem

Let x_* be the root in (9063/10000,9064/10000) of
    p(x)=2625x^5+20680x^4-450176x^3+537600x^2-315392x+163840.
Set v_*=x_*^2(16-7x_*)/(1024-896x_*+2480x_*^2-266x_*^3) and d_*=sqrt(x_*) v_* (A35's exact transition, approximately 0.00368149100395).

For every nine positive t_i, the balanced fourth moment
    q(X)=sum_{i=1}^9 t_i^2 [(X_0+X_i)^4+(X_0-X_i)^4]/2
admits a positive definite quadratic A with qA in C_6 whenever min(t_i)/max(t_i)>=d_*.

Consequently the **sharp universal original column-weight ratio is d_*^(-2), approximately 73782.354972**. For every larger ratio cap, there is a separating weight profile below that cap: take eight equal larger weights and one smaller weight with scale ratio d<d_* (A35). This is an exact sharp worst-case theorem, not just a sufficient box.

For every admissible profile except, up to scale/permutation, (1,1,1,1,1,1,1,1,d_*), A can be chosen with qA in the relative interior of the sixth-power cone on the union of central-plus-two-leaf subspaces. This yields open neighborhoods under independent perturbation of all eighteen row weights, including at the sharp ratio when the main weights are not all equal. At the exceptional extremal profile the lift exists but no such relative-interior lift is possible (A35's nonzero supporting sextic annihilates qA for all A). The case of individual arbitrary profiles with larger ratios remains open.

## 1. Algebraic rare normalization

Define f_t(c) in (0,1) by c=t sqrt(8) p/sqrt(1-p); it is strictly increasing continuous in c and strictly decreasing in t. The original common normalization is sum_i f_{t_i}(kappa)=1. If all original p_i^0<1/2, A35's non-dominant result or our heavy-column theorem already gives relative interior, with no restriction on the scale ratio. Otherwise S is the unique index with p_S^0>=1/2, a smallest scale t_S, and kappa>=2t_S. Write t_* = max t_i.

For the root x=x_*, v=v_* set
    s_*=(8-7x)/(8+x), P_*=1-s_*=8x/(8+x),
    r_*^m=8/x, h_*=v(8+x)/x.
From A35's rational brackets 0.9063<x<0.9064, 0.00386<v<0.00388, 0.95<sqrt(x)<0.96, obtain
    37/200<s_*<3/16, d_*>1/273, h_*>3/80.
For the last two use (95/100)(193/50000)>1/273 and (8+x)/x>49/5. The root equation implies the exact identity
    (32+6x+(7x-8)v)(15x-8)v-(x+(7x-8)v)^2=0.
Indeed the left side is f(x,v)=-x^2+(76x^2+448x-256)v+8x(7x-8)v^2, and the denominator-cleared identity D^2 f(x,N/D)=4x^2(7x-8)p(x) holds for the numerator N and denominator D defining v. These polynomial identities are separately kernel-checked below.

For s in [s_*,1/2), set p_S=s and choose k uniquely by sum_{i!=S} f_{t_i}(k)=1-s. Then k>kappa>=2t_S and k is continuous decreasing in s. Put p_i=f_{t_i}(k) for i!=S. For any such normalization set
    b_i=sqrt((1-p_i)/8), h_i=t_i/b_i, D_i=b_i^2 h_i, W_i=t_i^2,
    R=sum_{i!=S} D_i, r=R/k, h=h_S/k, rho=1-2s, l=1-sh.
Thus sum p_i=1, sum b_i^2=1; 0<h<2 and 0<l<1. The main indices have k_i=p_i h_i=k, and k_S=sh k<k. Write P=1-s. Then
    r >=8/P-1>1437/163
by Cauchy-Schwarz, as P<163/200. Also b_S^2<163/1600<1/9, D_S/k=b_S(t_S/k)<1/6.

The important new rare constraint is
    N_s(r,h)=(4r+5+l)rho h-l^2 >=0.                   (1)
It allows zero rare-main pair variance, instead of requiring a positive baseline variance on these pairs.

### Fixed normalization s=s_*

Try s=s_* first. Since each main t_i<=t_*, k<=t_* sqrt(8) (P_*/8)/sqrt(1-P_*/8). The assumption t_S/t_*>=d_* implies h>=h_*. Equality can occur only when all eight main scales equal t_* and t_S=d_* t_*. Also r>=8/P_*-1=8/x=r_*^m.

At the extremal (r_*^m,h_*), N_s=0 exactly: substitute the expressions for s_*,r_*^m,h_*, multiply by x^2, and the result is the zero polynomial expression above. At fixed s=s_*, the function is increasing in r for h>0 and strictly increasing in h on [h_*,2]:
    N_s(r,h)=[rho(4r+6)+2s]h-s(1-s)h^2-1.
The linear coefficient is >25 and the quadratic coefficient <=1/4. The difference at h>h_* factors as (h-h_*) times a strictly positive factor. Thus (1) is strict except the extremal profile. In addition rho r>(5/8)(1437/163)>4.

If all main p_i<1/2 at this s, retain it as the initial normalization s0. Otherwise adjust as follows.

### Boundary adjustment

Let L be a smallest main scale. If k>=2t_L at s=s_*, set k_b=2t_L and s_b=1-sum_main f_{t_i}(k_b). Then s_*<=s_b<1/2; p_L=1/2 and each other main p_j<1/2. Also k_b>kappa because original p_L^0<1/2. Let a0=1/2-s_b, the sum of the seven other main p_j. Then a0<63/200, rho=2a0. Cauchy-Schwarz yields
    r >=49/(8a0)-3/4, so rho r >=49/4-(3/2)a0>11.
Moreover p_j=(2t_L/t_j)sqrt((1-p_j)/8)>t_L/(2t_*), hence t_L/t_*<2a0/7<9/100. With b_S<1/3 and d_*>1/273,
    h=t_S/(2t_L b_S)>(1/273)/(3/50)=50/819>3/50.
Therefore 4rho r h>1>l^2, so (1) is strict. At the boundary, if eta denotes the smallest main p, rho=2a0>=14eta. Increase s_b slightly to s0 so every main p_i<1/2, retaining the strict inequalities rho r>11, h>3/50, N_s>0, and rho>13eta by continuity. This completes the initial normalization. In the fixed case s0=s_*, rho>5/8, h>=h_*>3/80, and rho r>4.

## 2. Remove possible heavy main dominance

If every main D_i<=R/2 in the initial normalization, make no change. Otherwise let H be the unique dominant main index and eta=p_H the smallest main p. Let D=D_H and R_o=sum_{i notin {S,H}} D_i. The main relation D_i/k=(1-p_i)/(8p_i) gives
    R_o/k >=49/(8P)-7/8 >8659/1304>13/2,
    D/k>R_o/k, eta<163/8822<1/54.
Keep k and all other main p_i unchanged, replace p_H by f_{t_H}(k/2), and increase s by eta-f_{t_H}(k/2). The increase lies strictly between 0 and eta/2, by the monotonicity of p/sqrt(1-p). This preserves sum p=1, makes k_H=k/2, increases D_H, and leaves all other main D_i unchanged. Thus dominance persists. The new rho is greater than rho0-eta. In the fixed case rho0>5/8; in the adjusted case rho0>13eta. Hence s remains below 1/2 and all rho_i=1-2p_i>0. The rare h increases, l stays in (0,1), and r increases.

In the fixed case r>13, rho>5/8-1/54, h>3/80, so rho r>4 and 4rho r h>1. In the adjusted case rho r>(12/13)11>10, h>3/50, likewise 4rho r h>1. Thus (1) is strictly positive in both heavy cases. After this modification use the new values of all quantities; the universal bounds b_S^2<1/9, D_S/k<1/6, rho r>4 hold in all cases. For the heavy case define d=D/k, u=R_o/D: d>13/2, 0<u<1, du>13/2. All nonheavy main k_i=k and heavy k_H=k/2.

## 3. Exact moments with variable rare-main variance

Scale X_i by 1/sqrt(t_i), set z=X0^2, v_i=Xi^2, q=W z^2+6 z sum t_i v_i+sum v_i^2, W=sum W_i. Take A=a z+sum b_i v_i with a=T+k, T=sum D_i. This is PD. Use the exact moment table and proof from section 1 of the heavy-column manuscript, reproduced here in its essential form: for each pair i,j take leaf energies 1/b_i,1/b_j, mass b_i^2b_j^2, other leaves zero, central mean mu=h_i+h_j and variance V_ij>=0. A two-point nonnegative distribution realizes central third moment (mu^2+V_ij)^2/mu. Singleton i has mass rho_i b_i^2 and leaf energy 1/b_i, central mean L_i/rho_i, second moment Q_i, where L_i=k-k_i>=0. Require Q_i>=(L_i/rho_i)^2; if L_i=0 take Q_i=0. All leaf-only, z v_i^2, and mixed two-leaf moments already match.

Relative to baseline variances 4h_i h_j, put E_ij=b_i^2 b_j^2(V_ij-4h_i h_j), now permitting a **signed difference** for rare-main pairs, while actual V_ij>=0. The exact remaining z^2 v_i equations are
    sum_{j!=i} E_ij+rho_i b_i^2 Q_i=(5k+L_i)D_i.       (2)
Set the rare singleton deterministic, Q_S=(L_S/rho)^2, L_S=kl, and define
    e=5+l-l^2/(rho h), theta=4+e/r, x_S=D_S/k,
    V_iS=theta h_i h_S (i!=S), e'=5-e x_S/r.
The rare row (2) is exact since sum_i E_iS=(theta-4)R D_S=k e D_S. Condition (1) is precisely theta>=0, strict except the extremal profile. For each main row the remaining demand among main pairs plus singleton is k(e'+L_i/k)D_i. Moreover e<6, so e'>5-1/r>0 (r>8 in all cases); and if e<0,
    e'-5=(-e)x_S/r < b_S^2/(rho r)<1/36.
Thus 0<e'<81/16. This is the new mechanism: small rare variance can be absorbed by a tiny increase in the main residual, without requiring the unnecessary rare baseline variance.

For the non-dominant main case all main L_i=0, Q_i=0. Apply A35's symmetric capped-coupling lemma to the eight main D_i to obtain nonnegative increments E_ij with row sums e' k D_i and caps E_ij<=2 e' k D_i D_j/R. For the heavy case use E_iH=e' k D_i for each i notin {S,H}, all other main increments zero. The heavy row is completed by Q_H=c k h_H/rho_H with
    c=1/2+e'(1-u)>=1/2.
As rho_H>26/27 and h_H/k=8d+1/2>105/2, rho_H(h_H/k)c>1/4, exactly the strict singleton determinant condition. Its third moment cost is 2 k W_H c^2. The rare deterministic singleton cost is J_S=b_S^2 L_S^3/rho^2.

## 4. Positive central reserve in both cases

The baseline pair cost J0 satisfies
    15Wa-J0 >=14kW+8 sum_i D_i W_i+sum_i L_i W_i,
as established in the heavy-column manuscript (expand the pair third moments and use 4h_i h_j<=(h_i+h_j)^2). For any positive pair increment E the additional cost is at most
    4 E(h_i+h_j)+E^2/[b_i^2 b_j^2(h_i+h_j)].
A negative rare-main increment only decreases cost, since (mu^2+V)^2/mu is increasing in actual variance V>=0. If e>=0, the positive rare increments E_iS=(e/r)D_i D_S have total linear cost <=4(e x_S/r) k W_main+4e k W_S, and quadratic cost <=36k W_S/r, using h_i+h_S>=h_i. These estimates include the cases e=0 and theta=0 as appropriate.

### Non-dominant main coupling

Write G=sum_main W_i, F=W_S. The main quantities D_i=k(1-p_i)/(8p_i) and W_i=k^2(1-p_i)/(8p_i^2) decrease together in p_i; Chebyshev gives sum_main D_i W_i >=(R/8)G. Also G>=8 sum_main D_i^2>=R^2>77k^2, and F=t_S^2<k^2/4, so F<G/308. Baseline reserve is >=(14+r)kG+14kF.

The main linear increment is <=4e'kG. If e>=0, combine it with the rare linear cost and use e'+e x_S/r=5, yielding <=20kG+24kF. If e<0, the rare change decreases cost. Thus in both cases the linear cost is <=(81/4)kG+24kF. For main quadratic cost, the capped coupling and 4h_i h_j<=(h_i+h_j)^2 give <=(e'^2/(2r)) kG <(3/2)kG. Rare quadratic cost if positive is <=36 kF/r<5kF. Since rho r>4, J_S<k^3 r^2/144<=kG/144<kG/100. Consequently the remaining reserve is
    15Wa-J >= (14+r)kG+14kF - (87/4)kG-29kF-J_S > kG,
by r>1437/163, F<G/308 and J_S<kG/100. These inequalities are strict even at the extremal profile (only theta=0 there).

### Heavy main transfer

Write F_H=W_H, G_o=sum_{i notin {S,H}} W_i, F_S=W_S. With d>13/2, u<1, du>13/2,
    g=G_o/F_H <= u(8uD+k)/(8D+k/2)<21/20,
since h_i=8D_i+k on the nonheavy main and h_H=8D+k/2. Main star linear increment <=(81/4)k(G_o+uF_H); quadratic increment <=e'^2 k^2 G_o/D<4kG_o. If e>=0 the rare linear increment is <=(1/3)k(F_H+G_o)+24kF_S, because r>13 and e x_S<1, and its quadratic increment is <3kF_S. If e<0 no positive rare cost is needed. Also R^2<4D^2<=F_H/2, so J_S<kF_H/288<kF_H/100; F_S/F_H<1/(32d^2)<1/1000.

The baseline reserve is >=(29/2+8d)kF_H+14kG_o+14kF_S. Adding the strict heavy singleton cost 2kF_H c^2, the preceding costs give
    (J-15Wa)/(kF_H) < 11g+(81/4)u+2c^2-14-8d < -4.
Indeed the g coefficient before rounding is 97/4+1/3-14<11; the leftover constant 1/3+13/1000+1/100<1/2. If u<=1/2 then d>=13 and c<=6, while if u>1/2 then c<13/4 and d>=13/2. Substitute these bounds and g<=21/20, u<=1 to check the strict inequality in the two cases. This is the universally quantified rational heavy-margin declaration below.

In both cases fill the remaining positive z^3 moment (target 15Wa) by a pure center atom. All prescribed moments match, every mass is nonnegative, and the sign-average of the square roots of the energy atoms realizes qA in C6. The apolar pairing contradiction with any PD P and NSD q(D)P follows immediately.

## 5. Relative interior and sharpness

Except at the extremal profile, theta>0. All pair variances and rho_i are strictly positive. Increase Q_S slightly above its deterministic value and lower e, hence theta, to maintain the rare row. Adjust e'=5-e x_S/r correspondingly, using the same capped coupling rescaled on the main rows, or the same heavy star formula. Strict theta and e' positivity and the heavy singleton determinant persist, and the central cost is continuous, so positive reserve persists. Then increase a by a sufficiently small epsilon>0, keeping b and all pair distributions fixed. Replace each L_i by L_i+epsilon and each Q_i by Q_i+6epsilon h_i/rho_i. Equation (2) is preserved. Main zero-mean singletons now have strict determinants; heavy and rare singletons were already strict. The new central costs converge to the old costs as epsilon decreases to zero (zero-mean costs are 36epsilon W_i). Use the pair-plane cube perturbation and supporting-functional argument from A35's capped-coupling proof, independently reconstructed by A90: give each pair face open support while adjusting its mixed moments continuously, maintain strict singleton moment conditions, and fill the center. This proves relative interior in the cone on the pair-plane union. Changing any of the eighteen row weights slightly changes qA within the span of that cone, proving the claimed stability with the same multiplier.

At the extremal profile, A35's explicit supporting F_beta* is nonnegative on the pair-plane union, nonzero there (e.g. at u=0, exactly one positive main leaf and positive center), and pairs to zero with q times every diagonal quadratic, hence every quadratic by sign parity. Thus no relative-interior lift is possible. A35's strict PD/ND witness for each d<d_* proves sharpness of the universal ratio cap; for any C>d_*^(-2), choose d between C^(-1/2) and d_* and take eight equal main scales. This is the exact universal ratio threshold.

## 6. Verification and remaining questions

[Lean scalar core](../sims/SharpRatio90.lean), local Lean 4.36.0-rc2: eight printed declarations PASS, standard-only axioms. Includes exact polynomial elimination and stationarity, the normalized rare identity, algebraic s interval, universally quantified rare monotonicity and both central reserves, and 30 exact rational comparisons. No native_decide, no admitted theorem. Analytic real moment and cone arguments are written above. Independent mathematical review and external priority pending.

The earlier sufficient universal ratio bounds 32, 120 and 1600 are now superseded by this sharp exact ratio. Arbitrarily larger ratios may still be safe (e.g. repeated extrema) and individual-profile classification beyond the sharp ratio remains open. The unrestricted dimension threshold remains [6,8] and original count is unchanged.
