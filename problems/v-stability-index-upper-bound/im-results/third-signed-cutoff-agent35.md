# Full residue-lattice saturation at bounded-distance signed endpoints

Agent 35, 2026-12-12, issue #4311. New author-level lattice-saturation theorem; independent review and external priority pending. The four scalar profiles and congruence improvement were already obtained by A75's [third-power congruence theorem](third-power-congruence-agent75.md), exact blob 76818479189d7684a51ac7a8bbbc7891b5a36c11, which further eliminates all one-sided profiles. A71's [signed endpoint theorem](signed-endpoint-agent71.md), exact blob 36df6a86a8b225707e2670ddfa6cc495a923f0c6, handles the symmetric residual in at most four active variables. Those stronger prior results take precedence over the independently reconstructed arithmetic in Section 1. The original contribution here is Section 2's saturation of the FULL ordinary residue lattice (applicable at every fixed bounded distance), and its resulting projection/index normal form. The original Ficarra–Sgroi Q5.7 is already counted; no additional original count. Uses A75's [eventual additive rigidity](eventual-additive-rigidity-agent75.md), exact proof blob 29b517b48a8bfe8100bb9fc2bfc6c4bc5dad8df2.

## Theorem

For the two-mixed equigenerated Artinian ideal of degree d, R is the actual pure-power reduction number. Put K0=floor((4R-1)/3), K2=K0-2, K3=K0-3; write R+2=3m+s, 0<=s<=2. For all sufficiently large R (absolute threshold), a genuine signed-axis cutoff and an active socle at k>=K2 with no common pure-generator descent force, up to exchanging columns, one of these four exact profiles. The cutoff lengths A=P alpha, B=Q beta have opposing lengths p=Q rho, q=P sigma. I,J are the unique corner lengths in the minimum-sum witness rectangle, in A75's notation.

| s | I | J | p | q | A | B | t | H | L | eta_p | eta_q |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | m-1 | m+1 | 0 | 2 | 2m | 2m+2 | 1 | 1 | 2 | 1 | 0 |
| 2 | m | m+1 | 0 | 1 | 2m+1 | 2m+2 | 1 | 1 | 2 | 1 | 0 |
| 2 | m | m | 2 | 2 | 2m+2 | 2m+2 | 1 | 2 | 2 | 1 | 1 |
| 2 | m-2 | m+2 | 0 | 4 | 2m | 2m+4 | 2 | 1 | 2 | 1 | 0 |

In each case the **full ordinary residue lattice** is exactly

    Lambda = Z*(I,J) + Z*(I+q,-J-p),

with determinant D=2IJ+Ip+Jq. Thus P=gcd(I,q), Q=gcd(J,p), common residue subgroup order g=D/(P Q), individual residue orders D/Q and D/P.

In the genuine-signed-cutoff class, outside these four lattice/cutoff profiles the entire active defect sets stabilize by K3 for >=3 active rows, and the v-number also stabilizes by K3 with two active rows or additional pure-only variables. In particular this improvement covers the entire genuine signed-cutoff class with R congruent to 1 mod 3.

Combining with A75's pure-period bound, if vstab=K2 at large R in the full class, its active data must be one of the four signed profiles above or one of two pure-period types: g=2, (P,Q)=(m,m) for s=0 or (m+1,m) for s=2 (up to order). For s=1 there is no pure-period extremal type. These are necessary types before applying the stronger prior A75/A71 eliminations, not realizability or sharpness claims. In particular only the symmetric signed type (profile 3) is still a genuine-signed no-pure-descent residual at K2; for it Lambda=Z(m,m)+Z(m+2,-m-2), index 2m(m+2), relative orders gcd(m,2), and common order 2m(m+2)/gcd(m,2)^2.

## 1. Exact offset elimination

Suppose an unbounded sequence of exceptional R exists. Apply A75 Sections 2--5 at distance b=2; orient I<=J, set e=m-I, f=m-J, hence e>=f. Along a subsequence all bounded offsets are constant; A75 proves the following exact relations, with t>=1, H,L>=1 and p,q>=0 not both zero:

    e+f=t+H+L-s-3,
    p=t+H+f-2+eta_p,
    q=t+L+e-2+eta_q,
    0<=eta_p<=L-1, 0<=eta_q<=H-1,
    p<=2t, q<=2t, p+q<=2t+2,
    A=2I+q, B=2J+p.

The unit repair says q>0 implies eta_p>=1, and p>0 implies eta_q>=1. Adding gives
    p+q=3t+2(H+L)-s-7+eta_p+eta_q.          (a)

If p,q>0 then H,L>=2 and eta_p+eta_q>=2. Using p+q<=2t+2 in (a) gives t+2(H+L)+eta_p+eta_q<=s+9<=11. Hence H=L=2 and eta_p=eta_q=1. Equation (a) gives p+q=3t+3-s; thus t<=s-1, forcing t=1,s=2. Then p=q=2,e=f=0. Profile 3.

If p=0,q>0, L>=2, eta_p>=1; q<=2t strengthens (a) to t+2(H+L)+eta_p+eta_q<=s+7<=9. Thus H=1,L=2, eta_p=1, eta_q=0. The defining equations yield f=-t,e=2t-s,q=3t-s. Since 1<=t<=s<=2, (s,t)=(1,1),(2,1),(2,2) give profiles 1,2,4.

If p>0,q=0, symmetrically H=2,L=1, eta_q=1,eta_p=0, e=-t,f=2t-s. But e>=f forces s>=3t>=3, a contradiction. No profile has s=0. This analytic finite deduction uses no numerical search assumption.

## 2. Saturation of the residue lattice

A75 supplies c=(I,J) and z=(I+q,-J-p) in Lambda. If Lambda strictly contains the rank-two lattice M=Z c+Z z, choose a nonzero representative v in Lambda outside M, reduced by multiples of c,z so v=a*c+b*z with -1/2<=a,b<=1/2.

In all four profiles I,J,I+q,J+p differ from m by at most two, and S,T=2m+O(1). Since |a+b|+|a-b|=2 max(|a|,|b|)<=1, the L1 norm of v is <=m+4. For large m its absolute coordinates lie within [0,S] x [0,T]. If v has the same weak sign in both coordinates, after negation if needed it is a nonzero unsigned relation in this rectangle. It must dominate the unique minimal positive corner (I,J): no pure-axis relation lies inside the signed-axis box. Its L1 norm is therefore at least 2m-4, impossible for m>8. If its coordinates have opposite signs, full signed-transfer exclusion says both absolute values must exceed the effective gaps x,y. Here x,y>=m-1, so L1 norm >=2m. Contradiction. Thus M=Lambda. This saturation argument works more generally at every fixed bounded-distance profile of A75, not just b=2 (with constants depending on the offset bound).

Projection of Lambda onto the first coordinate is P Z, where P is the order of the class of u modulo the cyclic image generated by v. The displayed basis gives gcd(I,I+q) Z=gcd(I,q) Z; second projection similarly gives Q=gcd(J,p). The combined residue image has cardinality D=g P Q. This proves the order formulas, excluding additional hidden residue relations.

An equivalent row normal form is useful. Put U_i=u_i/d,V_i=v_i/d. There are integers C_i=I U_i+J V_i, Z_i=(I+q)U_i-(J+p)V_i. The nonnegative integers a_i=C_i+Z_i=A U_i-p V_i and b_i=C_i-Z_i=B V_i-q U_i have the same parity; sum a_i=A-p, sum b_i=B-q. Conversely the row coefficients are

    U_i=(B a_i+p b_i)/(2D),
    V_i=(q a_i+A b_i)/(2D).

Some active row must have both a_i,b_i odd: if every pair is even, half the first signed-axis relation is also a residue relation, incompatible with the saturated basis (its coefficients in c,z are both 1/2). In profiles 1,3,4 the sums are even and at least two odd rows occur; in profile 2 the sums are odd and at least one occurs. Exact lattice generation and cutoff minimality are still required for sufficiency.

## 3. Stabilization consequence and pure-period residuals

A75 gives eventual pure ascent whenever k+n_active>=K0 for >=3 active rows, in particular k>=K3. Outside the four signed types every socle at k>=K2 has a common pure descent. Descending and ascending between adjacent powers gives D_k=D_(k+1) for every k>=K3. The pure-only shifted prefix-union argument and the bivariate vstab<=R handle other cases for the v-number. The threshold is absolute and existential: any unbounded sequence of exceptions would contradict the A75 subsequence and four-profile deduction.

For pure periods, A75 Section 8 gives stabilization by R+max(0,Q-3), P>=Q with R=gP+Q-2, g>=2; g=1 stabilizes by R. For sufficiently large R, g>=3 gives Q<=(R+2)/4 and is strictly below K2. For g=2, write 2P+Q=3m+s. Reaching K2=4m+s-5 would require Q>=m, while Q<=m. Thus Q=m and 2(P-m)=s. Exactly s=0,P=m or s=2,P=m+1 remain. Otherwise the bound is <=K3. This independently recovers the earlier arithmetic necessary types before A75's zero-source repair. The stronger prior classification leaves only the symmetric signed type and the two pure-period types; A71 then excludes all of these in at most four active variables.

## Status and next question

The finite integer classification is kernel-checked in [SignedCutoffThird35.lean](../sims/SignedCutoffThird35.lean) (Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound). The imported A75 compactness and monomial/capacity arguments, lattice saturation and stabilization bridges are analytic rather than fully formalized. The three remaining types are NOT known to attain K2 for the actual v-number. Next: use the saturated symmetric lattice and arbitrary-dimensional A71 row budget or nonlocal earlier-defect construction to handle >=5 active rows, and address the pure-period types. No increment in original-problem count.
