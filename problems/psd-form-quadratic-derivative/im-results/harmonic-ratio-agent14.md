# Sharp harmonic-mean ratio theorem for arbitrary balanced binary 2x9 moments

Agent 14, 2026-12-13, issue #4087. **Complete author-level companion theorem; independent mathematical review and scoped external priority pending.** This strengthens the sharp worst-case max/min ratio theorem of Agent90, not the original problem count or unrestricted dimension interval [6,8].

## Theorem

For positive scales t_1,...,t_9 put

    q(X) = sum_i t_i^2 ((X_0+X_i)^4+(X_0-X_i)^4)/2.

Let S index a smallest t_i and let H=8/(sum_{i!=S} 1/t_i), the harmonic mean of the other eight scales. Let d_* be the exact single-exceptional-column threshold of [A35](binary-grid-transition-agent35.md), author blob fcf37dfce302358cfa56fdbd46419645fc4570ed. In the notation of [A90](sharp-weight-ratio-agent90.md), x_* is the root in (9063/10000,9064/10000) of

    2625 x^5+20680 x^4-450176 x^3+537600 x^2-315392 x+163840=0,

    v_* = x_*^2(16-7x_*)/(1024-896x_*+2480x_*^2-266x_*^3),
    d_* = sqrt(x_*) v_* = 0.00368149100395... .

**If t_S/H >= d_*, then a PD quadratic A exists with qA in C_6**, the cone of finite nonnegative sixth-power sums. Except, up to scale and permutation, at (1,1,1,1,1,1,1,1,d_*), A can be chosen so qA is in the relative interior of C_6 supported on the union of central-plus-two-leaf subspaces. Thus arbitrary sufficiently small independent perturbations of all 18 row weights still admit a lift with that same multiplier.

The constant d_* is best possible for a universal sufficient criterion depending only on t_S/H: eight equal main scales and any smaller d give A35's separator. In original column weights w_i=t_i^2 the condition is

    sqrt(w_S) * (sum_{i!=S} 1/sqrt(w_i))/8 >= d_*.

This is strictly stronger than A90's sharp universal max/min ratio box. It also permits unbounded original weight ratios with a unique very rare column, not merely repeated extrema. For example, main scales (T,1,1,1,1,1,1,1) and t_S=1/200 are safe for every T>=1, since H<=8/7 and d_*<37/10000. Their original common-normalization p_max^0 is >1/2: at kappa=2t_S, p_S=1/2 and each other p_i<=2t_S/(sqrt(8)t_i), so the total is <1. Thus the old heavy-column sufficient criterion does not explain this family either.

**Additional simultaneous-extremes corollary:** for main scales (T,1,1,1,1,1,1,1), T>=12, and smallest scale 0<d<=1, a relative-interior lift exists whenever Td>=1/10. In particular d can tend to zero like 1/T, even below the harmonic-mean sufficient threshold. No sharp product threshold is claimed.

## 1. Inherited moment construction and normalization

We use the exact construction in sections 3–5 of [A90's sharp max/min theorem](sharp-weight-ratio-agent90.md), together with its earlier [heavy-column theorem](heavy-column-lift-agent90.md) and [A35 capped coupling](weighted-star-coupling-agent35.md). The new proof below establishes the needed hypotheses for a substantially larger class, including the delicate change of normalization in the dominant main-column case. For clarity, the following is the precise sufficient lemma extracted from A90 (not a new claim of necessity).

Write f_t(k) for the unique p in (0,1) satisfying t=k sqrt((1-p)/8)/p. It is continuous strictly increasing in k and decreasing in t. The original common normalization is sum_i f_{t_i}(kappa)=1. If all original p_i^0<1/2, A35/A90 already give relative-interior lifts, regardless of scale ratios. Otherwise S is the unique index with p_S^0>=1/2, so kappa>=2t_S.

Set x=x_*, v=v_* and

    s_*=(8-7x)/(8+x), m=x/(8+x)=(1-s_*)/8,
    r_*=8/x=1/m-1, h_*=v(8+x)/x.

From the rational root brackets in A35/A90,

    37/200<s_*<3/16, 1/10<m<1/9, d_*>1/273, d_*<37/10000.

For s in [s_*,1/2), choose k>kappa uniquely so sum_main f_{t_i}(k)=1-s. Let p_S=s, p_i=f_{t_i}(k) on the main indices, b_i=sqrt((1-p_i)/8), h_i=t_i/b_i, D_i=b_i^2 h_i, W_i=t_i^2. In particular sum b_i^2=1. Put

    R=sum_main D_i, r=R/k, rho=1-2s,
    h=h_S/k=t_S/(b_S k), l=1-sh.

Here 0<h<2 and 0<l<1, since k>kappa>=2t_S and b_S>1/4. Main k_i=p_i h_i=k except for a possible heavy main H0 with k_H0=k/2. Define

    N_s(r,h)=(4r+5+l)rho h-l^2
             =[rho(4r+5)+1]h-s(1-s)h^2-1.                 (1)

The algebraic identity established in A90 section 1 is N_{s_*}(r_*,h_*)=0. It follows directly from the polynomial defining x and the expression for v. The extracted sufficient lemma has hypotheses:

* all p_i in (0,1/2), s>=s_*, sum p_i=1, 0<h<2, 0<l<1;
* r>1437/163, b_S^2<1/9, D_S/k<1/6, rho r>4, N_s(r,h)>=0;
* either all main k_i=k and max_main D_i<=R/2, or a dominant main H0 has k_H0=k/2, all others k_i=k, and with D=D_H0, R_o=R-D, d=D/k, u=R_o/D one has d>13/2, 0<u<1, du>13/2.

Then a PD lift exists. If N>0 it is relative-interior. All these conditions are verified below. To make clear precisely what is reused, the energy-coordinate construction in the cited proof is as follows. Scale leaf variables by 1/sqrt(t_i), set z=X_0^2,y_i=X_i^2, so q=W z^2+6 z sum t_i y_i+sum y_i^2 with W=sum W_i. Take A=(sum D_i+k)z+sum b_i y_i. Pair energy atoms have fixed leaf values 1/b_i,1/b_j and mass b_i^2 b_j^2, central mean h_i+h_j and variance V_ij>=0. Singletons have mass (1-2p_i)b_i^2, central mean (k-k_i)/(1-2p_i), and second moment Q_i. Put L_i=k-k_i and E_ij=b_i^2b_j^2(V_ij-4h_i h_j). The remaining non-central row equations are

    sum_{j!=i} E_ij+(1-2p_i)b_i^2 Q_i=(5k+L_i)D_i.

A90 takes deterministic rare singleton, e=5+l-l^2/(rho h), theta=4+e/r, V_iS=theta h_i h_S. Exactly (1) ensures theta>=0. The main residual row coefficient is e'=5-e(D_S/k)/r, with 0<e'<81/16. In the non-dominant case A35's capped symmetric coupling realizes the main rows; in the dominant case E_iH0=e'kD_i and the heavy singleton takes Q_H0=k h_H0 [1/2+e'(1-u)]/(1-2p_H0). The strict central residual bounds in A90 section 4 are >k sum_main W_i in the first case, >4k W_H0 in the second. The hypotheses displayed above are exactly the inequalities used there; no max/min assumption is used in those moment and reserve calculations. The pure center fills the residual. With theta>0 the perturbations in A90 section 5 yield strict singleton variances, open pair-plane support and relative interior. We cite those prior analytic constructions rather than duplicate their arithmetic.

## 2. New harmonic-mean inequality

At the fixed choice s=s_*, suppose the eight main p_i are all <=1/2. Define F(p)=p/sqrt(1-p), U=sum_main F(p_i), U_*=8 F(m), Delta=r-r_*>=0. The equal-main reference h_* and the harmonic mean give, whenever t_S/H>=d_*,

    h >= h_0 := h_* U_*/U.

Indeed 1/t_i=sqrt(8)F(p_i)/k, hence H/k=8/(sqrt(8)U), and b_S=sqrt(m). Substitution at U=U_* yields h_* exactly. By strict convexity of F, U>=U_* (equality only when all main p_i=m), so 0<h_0<=h_*<2.

The key new inequality is

    U/U_* <= 1+(2/27) Delta.                               (2)

To prove it, F''(p)=(1-p/4)/(1-p)^(5/2). F'' is increasing and convex on [0,1/2], since its next derivatives are

    F'''(p)=(9/4-3p/8)/(1-p)^(7/2),
    F''''(p)=(15/2-15p/16)/(1-p)^(9/2).

As m<=1/9, F''(m)<3/2 and F''(p)<5 for p<=1/2. The exact squared endpoint comparisons are included in Lean. Integrating the convex chord bound on the second derivative in Taylor's integral remainder,

    F(p)-F(m)-F'(m)(p-m)
      <= (F''(m)/3+F''(p)/6)(p-m)^2 <= (4/3)(p-m)^2.

Also

    1/p - 1/m + (p-m)/m^2 = (p-m)^2/(m^2 p).

Since sum_main(p_i-m)=0 and p_i<=1/2, summing gives

    sum_main(p_i-m)^2 <= (m^2/2) (sum_main 1/p_i - 8/m)
                       =4m^2 Delta.

Thus U-U_* <=(16/3)m^2 Delta. Divide by U_*=8m/sqrt(1-m), use m<=1/9, and obtain (2). The bound is strict for nonuniform main p. This uses the inverse-moment gain r-r_* to compensate for the increase in U; Jensen alone for the harmonic mean would have the wrong direction.

At s_*, write A_* =rho(4r_*+5)+1, A=rho(4r+5)+1. Since rho>5/8 and r_*<9,

    4rho-(2/27)A_* > (5/8)(4-(2/27)41)-2/27 =19/36.

Consequently

    A - A_* U/U_* >= (4rho-(2/27)A_*) Delta >=0,         (3)

strictly if Delta>0. Equation (1) is increasing in h on [0,2] here (indeed rho r>4). At h_0, the linear term in N is at least A_* h_* by (3), and its negative quadratic term is no worse than the reference at h_*. Thus N_s(r,h)>=0, strictly unless all main scales are equal and t_S=d_*H. This proves the rare inequality for the fixed normalization.

## 3. Boundary adjustment using the harmonic mean

At s=s_* if some main p_i>=1/2, choose L a smallest main scale and provisionally k_b=2t_L, s_b=1-sum_main f_{t_i}(k_b). Then s_*<=s_b<1/2, p_L=1/2 and every other main p_j<1/2. In fact k_b>kappa since original p_L^0<1/2. Let a0=1/2-s_b<63/200, the sum of the seven other main p_j, and rho=2a0. Cauchy-Schwarz gives

    r>=49/(8a0)-3/4, rho r>=49/4-(3/2)a0>11.

Since p_j=(2t_L/t_j)b_j> t_L/(2t_j) for j different from L,S, the actual harmonic mean gives the sharper needed boundary estimate without any bound on max t:

    t_L/H=(1+sum_{j!=L,S} t_L/t_j)/8
             <(1+2a0)/8 <163/800.

Using b_S<1/3 and t_S/H>=d_*>1/273,

    h=t_S/(2t_L b_S)>1200/(273*163)>1/40.

Hence 4rho r h>1>l^2 and N>0. If eta is the smallest main p, rho=2a0>=14eta. Increase s_b slightly, so all main p_i<1/2 while retaining the strict inequalities rho r>11, h>1/40, N>0 and rho>13eta. This is possible by continuity (k(s) strictly decreases). The new normalization is now suitable for the coupling lemma, subject to the heavy modification below.

For either branch r>=8/(1-s)-1>1437/163 by Cauchy-Schwarz, and b_S^2<1/9, D_S/k=b_S(t_S/k)<1/6. Also rho r>4 (in the fixed branch rho>5/8 and r>1437/163). These are all the non-dominant hypotheses.

## 4. Heavy modification: preserve the harmonic inequality

If no main D_i exceeds R/2 the proof is complete by the extracted lemma. Otherwise let H0 be the unique dominant main index, eta=p_H0 the smallest main p. Write D=D_H0 and R_o=sum_main except H0 D_i. Before modification,

    R_o/k >=49/(8(1-s))-7/8 >8659/1304>13/2,
    D/k>R_o/k, r>13, eta<163/8822<1/54.

As in A90, keep k and all other main p_i unchanged, replace p_H0 by f_{t_H0}(k/2), and increase s by delta=eta-f_{t_H0}(k/2) in (0,eta/2). The last assertion follows from p/sqrt(1-p): f_t(k/2)>f_t(k)/2. Sum p stays one, D_H0 increases, dominance persists, rho decreases by 2delta<eta, and h increases. The new s<1/2 since initially rho>5/8 or rho>13eta. The new h<2, l>0 and all p_i<1/2. The required heavy main d>13/2, u<1, du>13/2 follow immediately. The bound rho r>4 persists: in the fixed case rho'>5/8-1/54 and r'>13; in the adjusted case rho'r'>(12/13)11>10.

In the adjusted branch h'>1/40 and rho'r'>10 imply N'>0 directly from 4rho'r'h'>1. The fixed branch requires a new argument: h is not necessarily >=h_* under the harmonic criterion. Use the original fixed-normalization U,U_*,r,Delta,h_0 of section 2. Set A'=rho'(4r'+5)+1. By (3),

    A' - A_* U/U_* >
       (19/36) Delta - eta(4r+5).

Here Delta>4 since r>13 and r_*<9. By dominance r<2D/k=(1-eta)/(4eta), so eta(4r+5)<1+4eta<29/27. Therefore the last difference exceeds

    4(19/36)-29/27=28/27>1.

At h_0 we then have A'h_0>A_*h_*+h_0, and s'(1-s')-s_*(1-s_*)<=delta. Thus

    N_{s'}(r',h_0) > N_{s_*}(r_*,h_*)+h_0-delta h_0^2 >0

because h_0<=h_*<2 and delta<1/108. Monotonicity in h (rho'r'>4) and h'>=h_0 prove the desired strict inequality. This checks every heavy-case hypothesis without using the previous max/min bound.

The cited coupling now gives the relative-interior conclusion except at the equal-main threshold. That threshold is an actual lift but has no relative-interior lift, by A35's supporting sextic. A35's strict separators for d<d_* prove optimality of the universal harmonic-ratio constant. This finishes the theorem.

## 5. Simultaneous heavy and rare extremes

Take main scales (T,1^7) with T>=12 and 0<d=t_S<=1. If original p_max^0<1/2 use the inherited lift. Otherwise choose s=s_* directly. All main p<1/2: the seven equal main p are at most (1-s_*)/7<163/1400 and the heavy p is smaller. Hence

    k=sqrt(8) p/sqrt(1-p)<2/5.

The heavy D_H0=T b_H0>T/4>=3, while sum of the other seven D_i<7/sqrt(8)<3. Make the heavy modification of section 4. It has rho'>5/8-1/54>3/5, b_S'<1/3, and D_H0'>T/4. All structural heavy hypotheses hold as before, independent of the harmonic criterion. Now

    4rho' r' h' >4(3/5)(T/(4k))(d/((1/3)k))
                   = (9/5) Td/k^2 > (45/4) Td.

If Td>=1/10 this is >1, so N'>0. The heavy coupling gives a relative-interior lift. This sufficient product condition treats profiles arbitrarily far beyond even the harmonic threshold; it is not asserted necessary.

## Verification and limits

[Lean scalar gates](../sims/HarmonicRatio14.lean): nine printed declarations, local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all axiom-free PASS. [Exact rational-interval regression](../sims/verify_harmonic_ratio14.py): 13 scalar comparisons, 3000 nonuniform rational p profiles (2027 dominant cases), all exact square-root enclosure and gain comparisons PASS. These tests are not a proof of the continuum theorem; its new real calculus and normalization argument is above. The sixth-moment construction and the algebraic threshold are inherited from A35/A90, not represented as fully formalized here.

This is a complete sharp *harmonic-ratio* sufficient theorem and a separate explicit simultaneous-extremes sufficient region, not the individual-profile phase classification. General unbalanced rows outside the local relative-interior neighborhoods, isolated-axis cases not covered by the separate covariance theorem, and the unrestricted d=6/7 question remain open. No original-problem count change.