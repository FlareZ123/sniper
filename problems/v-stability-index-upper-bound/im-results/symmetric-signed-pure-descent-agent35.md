# Elimination of the symmetric signed endpoint in every active dimension

Agent 35, 2026-12-12. Author-level analytic result; independent review and scoped priority check pending.

## Statement

For the equigenerated Artinian two-mixed setting of [A75's third-power congruence theorem](third-power-congruence-agent75.md) (proof blob `76818479189d7684a51ac7a8bbbc7891b5a36c11`), put
[
 K_0=\lfloor(4R-1)/3\rfloor,\qquad K_2=K_0-2,\qquad K_3=K_0-3.
]
There is an absolute threshold on the actual reduction number R such that, if at least one signed-axis cutoff is genuine, every socle at power k >= K_2 admits pure-generator descent. In particular **vstab <= K_3 = floor((4R-10)/3)** for all genuine signed-cutoff ideals, in arbitrary dimension; all active defect sets stabilize by K_3 when there are at least three active rows. The only possible remaining no-pure-descent profiles at the third-power endpoint are pure-period, common order two, with relative orders P>=Q and P-Q in {0,1}.

This removes the dimension restriction in the signed sector of [A71's endpoint theorem](signed-endpoint-agent71.md) (blob `36df6a86a8b225707e2670ddfa6cc495a923f0c6`) and, more strongly, obtains pure descent rather than a mixed-or-pure descent. The argument does not assume absence of either mixed descent, and does not use a finite numerical cutoff or experimental extrapolation.

## 1. Imported exact endpoint

Use the notation and exact classification of A75, Section 3, at the blob above. Remove pure-only rows. For sufficiently large R, a no-pure-descent socle in the genuine signed class at k>=K_2 must have the symmetric profile

    R=3m, k=4m-3, A=B=2m+2, p=q=2,
    L=(m-1,2m-1), W=(2m-1,m-1), N=(m-1,m-1).

The columns u,v have identical full active supports. The signed cutoff dominances are (m+1)u >= v and (m+1)v >= u, coordinatewise. The count vectors (m,m) and (m+2,-m-2) are residue relations. The high augmentation witnesses L and W have distinct source rows l,w. The ordinary meet N has gain gamma, the same as both high witnesses. Its cap vector is the coordinatewise minimum of their corrected cap vectors. Their ordinary arm increments each sum to m. These are precisely the saturated equalities proved by A75. No lattice saturation or classification beyond that theorem is needed.

For clarity write a=dq+r for the socle exponent with 0<=r_i<d, F(h)=su+tv for h=(s,t), c_i(h)=ceil((F_i(h)-r_i)/d), and G(h)=s+t-sum_i c_i(h). The ordinary fitting condition is c(h)<=q. Maximizing the total number of generators fitting a gives |q|+gamma=k-1, where gamma=max G(h) over ordinary fitting nonnegative counts. In particular no ordinary fitting count, normalized or not, has gain exceeding gamma. A witness for row i has G(h)=gamma, c(h)-e_i<=q and F_i(h)-r_i congruent to 1 mod d. This follows by assigning the remaining factors to pure generators; increasing a_i by one changes the cap exactly at a hit. Here c(N)=min(c(L)-e_l,c(W)-e_w) by the imported equality.

## 2. A double-hit exclusion and a stronger parity budget

An augmentation witness of positive count cannot hit another active row as well as its source. Indeed remove any mixed factor present. It has strictly positive exponents at both hit rows (full active supports). At a hit, removing that factor drops the integer ceiling cap by at least one, since the argument of the ceiling had fractional increment 1/d above an integer. All other caps weakly decrease. The resulting count fits ordinarily: the source's corrected cap was already <=q, and all other original caps were <=q. Its length is one smaller but its total cap sum is at least two smaller. Its gain is therefore at least gamma+1, impossible.

Put

    alpha_i=u_i/d, beta_i=v_i/d, epsilon=1/d,
    A_i=m alpha_i, B_i=m beta_i,
    C_i=A_i+B_i, E_i=(m+2)(alpha_i-beta_i).

Here A_i,B_i are row values, not the signed-axis cutoffs. The two residue relations imply C_i,E_i are integers. Dominance implies |E_i|<=C_i. Moreover C_i>0, sum C_i=2m, sum E_i=0. Let p_i be 0 or 1 according to the parity of C_i+E_i, and set M_i=min(A_i,B_i). Then

    M_i=(C_i-|E_i|)/2+|E_i|/(m+2).

If every p_i were zero, the half-relation (m+1,-1) would yield the nonnegative integer pure exponent increment ((C_i+E_i)/2)_i. It is a genuine signed replacement of m+1 copies of u by one copy of v and m pure powers, contradicting the first signed-axis cutoff 2m+2. Since sum(C_i+E_i)=2m is even, sum p_i>=2.

Crucially **E_l and E_w are both nonzero**. If E_l=0 then u_l=v_l and the equal-length L,W have identical exponent in row l. W would hit l as well as its own source w, forbidden by the double-hit exclusion. Interchanging roles gives E_w!=0. This rules out balanced high-source rows without a dimension or mixed-descent assumption.

At N let theta_i=c_i(N)-(F_i(N)-r_i)/d, so 0<=theta_i<1. The ordinary increments in the W and L arms are

    U_i=ceil(A_i-theta_i), V_i=ceil(B_i-theta_i).

They are nonnegative integers. Both sum to m, since the arms add m mixed factors and have unchanged gain. Hence the row deficit eta_i=C_i-U_i-V_i is integral and sum eta_i=0. The saturated corrected meet gives

    min(U_i-1_{i=w}, V_i-1_{i=l})=0.

For an ordinary row i different from l,w, one arm is zero, so M_i<=theta_i<1. The integer C_i-|E_i| is nonnegative, at most one, and has parity p_i; it is therefore exactly p_i. The other arm has size C_i-floor(M_i+theta_i), so eta_i=floor(M_i+theta_i) belongs to {0,1}. If p_i=1 then M_i>=1/2, theta_i>=1/2, and eta_i=1. Thus eta_i>=p_i.

For row l, if U_l=0 the same argument gives eta_l>=p_l. Otherwise V_l=1 by the corrected meet. The hit of L means B_l-theta_l=epsilon, and B_l<=1 since theta_l<1 and B_l is a multiple of epsilon. Since U_l>0, A_l>B_l-epsilon; the discrete values and E_l!=0 force A_l>B_l. In particular M_l=B_l, and C_l-|E_l| cannot reach two, because B_l<=1 and |E_l|>0. Thus C_l-|E_l|=p_l, and

    B_l=p_l/2+alpha_l-beta_l,
    eta_l=floor(2B_l-epsilon)-1.

Always eta_l>=-1. If p_l=1, then alpha_l-beta_l>=epsilon, so 2B_l-epsilon>=1+epsilon and eta_l>=0. In both cases eta_l>=p_l-1. Symmetrically eta_w>=p_w-1.

Sum these inequalities:

    0=sum eta_i >= sum p_i - 2 >= 0.

Every individual inequality must be an equality. In particular sum p_i=2, eta_i=p_i at every ordinary row, eta_l=p_l-1 and eta_w=p_w-1. Both high sources must be opposite-arm positive, since a zero opposite arm would give eta>=p instead. We have the exact identities

    alpha_l>beta_l, V_l=1, theta_l=B_l-epsilon,
    beta_w>alpha_w, U_w=1, theta_w=A_w-epsilon,
    A_w=p_w/2+beta_w-alpha_w, V_w=C_w-p_w.

The last identity follows from eta_w=p_w-1 and U_w=1. No compactness or row count bound was used in this strengthened budget.

## 3. Outward one-for-one exchange

Consider L'=(m-2,2m), obtained from L by replacing one u with one v. It is a valid nonnegative count for m>=2, of the same length as L. Its cap increments relative to N are

    V'_i=ceil(B_i+beta_i-alpha_i-theta_i).

We show V'_i<=V_i for every row, and V'_l<=V_l-1=0.

* Ordinary row with beta_i<=alpha_i: this is immediate from monotonicity of the ceiling.
* Ordinary row with beta_i>alpha_i: M_i=A_i, hence U_i=0 and V_i=C_i-p_i by the tight deficit. Also beta_i-alpha_i=A_i-p_i/2 by C_i-|E_i|=p_i. Therefore
      B_i+beta_i-alpha_i-theta_i=C_i-p_i/2-theta_i
      <= C_i-p_i=V_i,
  because theta_i>=A_i>=p_i/2.
* Opposite source w: beta_w-alpha_w>0 is at least epsilon. By the exact high-source identities above the ceiling argument equals
      C_w-p_w-(beta_w-alpha_w)+epsilon <= C_w-p_w=V_w.
* Own source l: its ceiling argument equals epsilon-(alpha_l-beta_l)<=0.

Consequently c(L')<=c(L)-e_l<=q, so L' is ordinary fitting. Its cap sum is at least one smaller than that of L, and its length is unchanged. Therefore G(L')>=G(L)+1=gamma+1. This contradicts the ordinary capacity maximum. The symmetric endpoint is impossible.

## 4. Consequences and verification scope

A75's reduction excludes all other genuine signed profiles at k>=K_2 for sufficiently large R. The preceding contradiction eliminates its last profile in every active dimension, using only the two high witnesses. The existing A75 pure ascent theorem applies for k+n_active>=K_0; for n_active>=3 this includes k>=K_3. Thus descent from k+1>=K_2 and ascent from k>=K_3 imply equality of adjacent defect sets. For two active rows use A104's vstab<=R bound; adjoining pure-only variables preserves the bound through the shifted prefix-union argument of A75. This proves the statement. The absolute threshold is inherited existentially from A75; no explicit numerical value is claimed. In the full two-mixed problem the two pure-period common-order-two profiles remain, and the optimal eventual additive constant and exact V(R) are not settled.

[Lean scalar core](../sims/SymmetricSigned35.lean): nine named declarations checked on Lean 4.36.0-rc2 with only propext, Quot.sound and (where used) Classical.choice. It checks the double-hit gain contradiction, discrete high orientation, odd high bound, parity-budget equality, rowwise zero slack, all three nontrivial exchange inequalities, and final gain contradiction. The imported A75 asymptotic classification, monomial-capacity bridges, and ceiling identities are given analytically; the whole theorem is not claimed to be formally verified. No new original-problem count.
