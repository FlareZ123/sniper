# Eight highest divided gap-Newton support levels on A=0

Agent 18 — 2026-12-02 — issue #1303. **New partial theorem, all orders, all r- and B-degrees, both gap lists and shifts unrestricted.** Independent review and external priority pending; no full-conjecture or original-solution count increment.

## 1. Statement

Use the notation of [lower-degree theorem](lower-r-degree-central-agent18.md) and [second-excess theorem](second-excess-central-agent18.md). Put q=1+r, G_n=prod_(h<n)(1+B(q^h-1)), F_n=q^binom(n,2)G_n. Let I,J be increasing nonnegative integer lists of length m, parametrized by independent initial shifts and excess gaps (each gap is 1 plus its excess). Divide the Hankel minor det(F_(i_a+j_b)) by the two ordinary index Vandermondes, giving H. For fixed r-degree d, its index polynomial degree is at most D=2d-m(m-1). The theorem is:

**Every coefficient of binom(x,alpha) in [r^d]H with |alpha|>=D-7 is a polynomial in B with nonnegative rational coefficients.**

Thus all eight highest support levels are positive on A=0, including the complete support whenever D<=7. This improves the previously established four highest mixed support levels on this face; no assertion about A independent of B is made. The argument uses the earlier all-B second-excess central theorem, and proves the additional all-index central relative third-order band for displacement delta<=1.

## 2. All-order upper-factor interpolation and denominator bounds

Write C=1+B, f(Y)=Y(C+BY), W_u=G_u g_u, where g_u=q^binom(u,2)prod_(h=1)^u(q^h-1). The central polynomial kernel K is the entry formula of the preceding manuscripts, and K=E D U_0=E J is the formal lower-diagonal-upper factorization over Q(B)[[r]], with J=D U_0 and E=W U_0^t W^(-1). At r=0, J_(u,v)=binom(u,v-u)B^(v-u)C^(2u-v), with support u<=v<=2u (this support holds exactly for J, since row elimination only uses earlier rows).

Two general algebraic facts are useful even beyond the theorem:

1. For every k>=0, [r^k](sum_v J_(u,v)Y^v/f(Y)^u) is polynomial in u of degree at most 2k over Q(B,Y).
2. Set T_(u,v)=B^(v-u)C^(2u-v), and denote entrywise normalized matrices by a tilde, e.g. Jtilde_(u,v)=J_(u,v)/T_(u,v). Every [r^k]Jtilde_(u,v) belongs to C^(-3k)Q[B]. The same holds for Ktilde, normalized diagonal pivots and their inverses. This is a denominator bound, not a general positivity claim.

**Proof.** In the exact entry sum for K, put a=u-l, b'=l-t, c'=t; these counts sum to u. Separate the ordinary multinomial weight binom(u;a,b',c') B^(b'+c')Y^(u+c'-h). Each h contributes only from r^h onwards. The logarithm of a Gaussian binomial divided by its ordinary binomial has r^j coefficient polynomial in its two indices of degree at most j+1 (j>=1): expand log((exp(x)-1)/x) with x=index*log(1+r), then sum powers over the factorial ranges. Likewise log(G_u/G_l) has r^j coefficient of degree at most j+1 in u,l, by summing a degree-j polynomial in the parent index. The q exponent is quadratic; the ordinary factors binom(l,h)binom(a,h) have degree 2h, and g_h is independent of a,b',c'. Consequently the coefficient of r^k for a fixed h<=k is the indicated multinomial weight times a polynomial of degree at most 2h+2(k-h)=2k in the three counts. Use the falling-factorial moment identity
\[
\mathbb E[(a)_i(b')_j(c')_p]=(u)_{i+j+p} B^{j+p}Y^p/(C+BY)^{i+j+p}
\]
under the normalized multinomial weights. This proves the claimed row polynomial degree for K. For the entry denominator bound fix c'=v-u+h and sum the remaining two counts. Their falling-factorial moments supply denominators C^(i+j), i+j<=2k, in addition to C^h from the normalization, and the remaining extra B factor is B^h. Thus the bound C^(-3k) holds for each entry, including boundary indices (infeasible counts contribute zero). The normalization is separable row-column scaling T_(u,v)=(C²/B)^u(B/C)^v, so normalized elimination is ordinary elimination in the filtered ring with r^k coefficients in C^(-3k)Q[B]. Its constant pivots are one; multiplication and inversion preserve this bound.

For the row degree of J use E=W U_0^t W^(-1), induction on k, and offset a=u-z>0. The regular-at-Y=0 normalized row of J at order s<k is polynomial in z of degree <=2s (its negative Laurent coefficients vanish for all nonnegative z by upper support, hence identically). Extracting offset a from multiplication by (1+(B/C)Y)^z gives degree <=2s+a for [r^s]J_(z,z+a)/C^z. Normalized diagonal inversion preserves the degree bound <=2s; thus the same offset bound applies to U_0. The ratio W_u/W_(u-a) has valuation a and leading coefficient (u)_a. After dividing by r^a(u)_a, its r^j coefficient has degree <=j in u: each factor q^h, [h+1]_q/(h+1), 1+B(q^h-1), for h=u-a,...,u-1, satisfies that bound. The coefficient [r^j]E_(u,u-a) therefore has degree <=j+a+s<=2j (s<=j-a). Subtracting these lower elimination terms in K=EJ, after dividing the row by f^u, proves the degree <=2k at order k. Only a<=k enter; terms with a>u vanish by (u)_a, so the polynomial identity extends to the small indices. This proves both facts.

## 3. Exact near-diagonal third-order upper factor

Let N be the path matrix from the exact seven weights in Section 2 of [second-excess theorem](second-excess-central-agent18.md), using those same weights as polynomials of r-degree at most two, and now also extract their r³ coefficient. All these path weights are nonnegative in the localized cone. Define Ntilde with the same normalization T. We prove
\[
[r³](\widetilde J_{u,u}-\widetilde N_{u,u})=\sum_{d=2}^4\binom ud R_d^0,\quad
[r³](\widetilde J_{u,u+1}-\widetilde N_{u,u+1})=\sum_{d=2}^4\binom ud((u-d)R_d^0+R_d^1).
\]
Here R^0_d=B P_d/C^9, with
- P_2=4B^8+23B^7+64B^6+132B^5+191B^4+141B^3+68B²+16B+1;
- P_3=42B^8+143B^7+614B^6+1172B^5+1485B^4+1069B³+594B²+112B+17;
- P_4=61B^8+111B^7+953B^6+1177B^5+2217B^4+1097B³+887B²+123B+30.

The remaining polynomials are
- R^1_2=B(4B^5+19B^4+48B³+32B²+22B+3)/C^6;
- R^1_3=B(167B^8+878B^7+3452B^6+6448B^5+8786B^4+5918B³+3400B²+812B+91)/(2C^9);
- R^1_4=(369B^9+1329B^8+6575B^7+11023B^6+16029B^5+10189B^4+6429B³+1353B²+206B+2)/(2C^9).

These are all-index identities, certified by seven symbolic rows u=1,...,7. To justify interpolation for N, divide its row polynomial by f^u. With ordinary steps, three first-order marks use at most six distinct indices, and one first- plus one second-order mark uses at most five: expand height as the sum of earlier independent rises and h as a count of later indices. Fix each ordered equality pattern of the participating indices; its number of placements is binom(u,d), d<=6, and the normalized moment is independent of u. A family with a long edge at this order has exactly one such edge of order two and one ordinary first-order mark. Collapse its long edge to a distinguished position in a word of u-1 edges. Its h or binom(h,2) factor uses at most two extra indices, the other mark at most two, plus the distinguished long position, so the normalized contribution is polynomial of degree <=5 (binom(u-1,d) placements). The extra power f^(-1) from one fewer positions is independent of u. The result holds for u>=1, including no long edge at u=1. Thus the normalized r³ row coefficient is polynomial of degree <=6 for both J and N. The normalized diagonal residual is its Y^0 coefficient. The normalized offset-one residual minus u times the diagonal residual is C/B times its Y^1 coefficient, also of degree <=6. The displayed right sides obey the same bounds, so seven exact identities suffice; u=0 is immediate. The accompanying checker implements elimination and the path recurrence independently.

All R numerators are nonnegative, and u-d>=0 whenever binom(u,d) is nonzero. Hence the normalized diagonal and offset-one upper entries through r³ have nonnegative numerators with denominators dividing C^(3k) at order k. For the N terms this follows directly by dividing each ordinary edge by its base weight C or B, or a long edge by CB. Notice that this claim concerns only the two indicated offsets: a general third-order network with unchanged lower weights cannot just be supplied positive cubic weights. At u=3,v=6 the all-rise-two ordinary path already contributes 2B³ to [r³], whereas the exact entry is B³q³, coefficient B³. This is an obstruction to that particular extension, not to central TN.

## 4. Third relative central coefficient at displacement at most one

Let U,V be feasible increasing lists. Set c=sum min(u_i,v_i), D_-=sum u_i-c, delta=sum |u_i-v_i|, S=c-delta. We prove
\[
[r^{D_-+3}]\det K[U,V]\in\mathbb Q_{\ge0}[B]\qquad(\delta\le1).
\]
By the exact symmetry, reverse displacement follows from the upward case by multiplying W ratios with valuation D_- and nonnegative coefficients. It suffices to take U<=V, delta=0 or 1. Then D_-=0. Recall
\[
\det K[U,V]=\sum_{Z\le U,V}\prod_i(W_{u_i}/W_{z_i})\frac{\det J[Z,U]\det J[Z,V]}{\prod_i D_{z_i}}.
\]
Let k=sum(min(u_i,v_i)-z_i). The summand has valuation >=k. Its base factor (excluding the leading positive constant of W) is C^(S-3k)B^(delta+2k).

First assume S>=9. At k=0 each position has equality on at least one side; each aligned equality forces its diagonal pivot and splits the upper minor. Thus all denominator pivots cancel, leaving diagonal entries and at most one offset-one upper entry. Section 3 and the denominator bound prove nonnegativity through relative order three after extracting the base monomial and clearing C^9.

At k=1, write the lowered coordinate as a=z+1, lowered to z. Put T_z=Jtilde_(z,z), A=Jtilde_(z,z+1), H=Jtilde_(z,z+2), A'=Jtilde_(z-1,z), H'=Jtilde_(z-1,z+1). The normalized extra W factor is w=W_(z+1)/(r(z+1)W_z), with coefficients
\[
w_0=1,\quad w_1=z(B+3/2),\quad w_2=\binom z2+z(z-1)/6+z²/2+B\binom z2+3Bz²/2 .
\]
After extracting the common base factor, all nontrivial local quotients are one of
\[
w A²/T_z \ (z\ge1),\qquad w AH/T_z \ (z\ge2),\qquad
w A(A'A-H'T_z)/T_z\ (z\ge2).
\]
Indeed the other aligned equalities split both minors. When the lowered and displaced positions are distinct they split also unless the displaced position immediately precedes the lowered position with gap two in U. Only in that case can the lower-left entry of the two-position upper minor be nonzero: its rows are (z-1,z), columns (z,z+1), yielding the last quotient. If the same coordinate is lowered and displaced the offsets are one and two, giving the middle quotient. Otherwise there is the first quotient and possibly a separate offset-one factor. Impossible small z give zero by exact upper support.

Here is an exact polynomial certificate for these quotients. The r¹ row of J is u BY f^(u-1)+binom(u,2)Y²f^(u-2)P(Y), where P=B(6+9B+5B²)/C+(B+7B²)Y+B²Y². Its r² row is sum_(j=2)^4 (u)_j Y^j f^(u-j)A_j(Y), where
\[
\begin{split}
A_2={}&B(15B³+36B²+24B+5)/(2C²)+5B²Y,\\
A_3={}&B(78B^5+315B^4+497B³+411B²+141B+14)/(6C³)\\
 &+ B(139B^6+615B^5+1053B^4+896B³+369B²+63B+1)Y/(6C^4)\\
 &+B²(49B+4)Y²/6+B³Y³/2,\qquad A_4=P²/8 .
\end{split}
\]
These identities follow from the preceding five-row network or symbolic elimination and Section 2's degree-four bound. A term (n)_j Y^j f^(n-j)P_j contributes to normalized offset d by
\[
(n)_j\sum_{i=0}^d\binom{n-j}{d-i}B^{-i}C^{i-j}[Y^i]P_j .
\]
Use generalized polynomial binomials (the falling factorial prefactor vanishes when n<j). The checker expands each of the three quotient coefficients at r-orders 0,1,2, multiplies by C^(3k') at order k', and substitutes z=z'+1 or z'+2 as indicated. Every coefficient in B,z' is nonnegative. The exact nonzero coefficient counts are respectively (3,23,52), (4,28,60), (4,28,60). This is an all-index algebraic polynomial sign certificate. The other diagonal/near-diagonal factors are already positive with the same denominator budget. The base C^(S-3) clears the remaining C^6 denominators.

At k=2, only first relative order is needed. The following stronger pathwise pivot compensation works for every deficiency: choose for each z_i the path to its nearer sink a_i=min(u_i,v_i)=z_i+d_i. In an ordinary base path with d=d_i rise-two edges, z=z_i, let h_e be the remaining-step counts for those edges. Relative to the all-rise-one pivot path, the loss of first-order mark sum is
\[
\sum_{e:\mathrm{rise2}}\left(B/C+(z-1)p'/C+h_e(B-1)^3/C³\right)+\binom d2 p'/C .
\]
To see this, each rise-two edge replaces the diagonal mark at its position; each subsequent rise-one gains p'/C times the number of earlier rise-two edges. The number of subsequent ordinary rise-one steps summed over rise-two edges is sum h_e-binom(d,2). Insert p,p' from the second-excess theorem to obtain the displayed formula. Each individual bracket is compensated by z(B+3/2), using the explicit nonnegative numerator in Section 3 of that theorem (0<=h_e<=z-1, z>=1 when d>0). The additional binom(d,2) p'/C is covered by binom(d,2)(B+3/2), since C³(B+3/2)-B²(B+3) has nonnegative coefficients. These available marks are exactly those of the extra W ratio, from indices z,...,z+d-1, with total normalized derivative (dz+binom(d,2))(B+3/2). For d=0 the pivot path cancels directly. Other marks are positive. LGV at first order has only ordinary edges, so this compensation holds pathwise for every contributing sorted family pair. Hence this coefficient has denominator at most C³ relative to the base; C^(S-6) clears it. At k=3 only constant base paths enter, and C^(S-9) is nonnegative. This proves the claim for S>=9.

If S<=8, at delta=0 all B-slices have b<=c=S<=8. At delta=1, c=S+1<=9. The [full B<=8 theorem](translation-certificate-agent20.md) (central polynomial band) covers b<=8. If b>c, the exact valuation b-c plus known first and second excess give the relative third-order coefficient (or zero). The only remaining case is c=b=9, delta=1 upward. Its sum U=9 forces max U<=9, max V<=10, and m<=4 (five distinct nonnegative indices sum to at least 10). Enumerate all increasing U of length 1..4 and sum 9, raise exactly one coordinate by one, discard infeasible aligned pairs or nonincreasing V. There are exactly 28 cases; exact signed integer packing of the full entry formula gives strictly positive [r³B^9] in every case, minimum 65965 at U=(1,3,5), V=(2,3,5). This finite residual is exhaustive, not an extrapolation from small indices. Thus the stated central third relative band is established.

## 5. Degree filtration transfers to the actual gap-Newton conjecture

Let P_(i,u)={i choose u}_q, L=K diag(g_v), and P_U(I)=det(P[I,U])/Delta(I). The exact rank-pair expansion gives
\[
H=\sum_{U,V} P_U(I)P_V(J)\frac{\prod_a F_{i_a}F_{j_a}}{\prod_a G_{u_a}}\det L[U,V].
\]
The q-Pascal divided-minor theorem of [Agent 33](q-gamma-newton-agent33.md), independently reconstructed in [Agent 21](rank-pair-newton-agent21.md), gives coefficientwise Newton positivity of P_U. For any nonnegative central monomial in det L its contribution to H is Newton positive: expand P_U in its nonnegative Newton supports; a nonzero support alpha forces i_a(alpha)>=u_a by triangular support. On the shifted grid x=alpha+y cancel G_(u_a) into G_(i_a). The remaining cutoff product, q powers and column F count earlier-parent choices, hence have nonnegative Newton coefficients by grouping the variable labels actually used (the cutoff is in the fixed base). Translate back via binom(x,alpha)binom(x-alpha,beta)=binom(alpha+beta,alpha)binom(x,alpha+beta). This is the support absorption mechanism of Agent 21 applied separately to each nonnegative central coefficient. No assertion that arbitrary division preserves signs is used.

It remains to show that only such coefficients can affect the eight highest levels. The production matrix of q-Pascal is I+R, where R is upper bidiagonal with diagonal q^j-1 and superdiagonal one. Consequently P_(i,u)=sum_h binom(i,h)(e_0R^h)_u, and val_r(e_0R^h)_u>=h-u. It follows that [r^s]P_(i,u) has ordinary index degree <=u+s. Alternating the determinant and dividing by the Vandermonde gives
\[
\deg [r^s]P_U(I)\le\sum U+s-\binom m2.
\]
Likewise [r^t]F_n has ordinary degree <=2t by its earlier-parent graph enumeration (t selected edges use at most 2t labels). For fixed U the G_(u_a) inverses are formal units independent of the index variables, so the remaining external factor's r^t coefficient has degree <=2t. All these bounds survive the affine shift/excess-gap parametrization.

A central monomial of det L at r-degree nu can be written nu=sum max(u_i,v_i)+e, e>=0, by the valuation theorem and the column g factors. Its contribution to [r^d]H has ordinary degree at most
\[
\sum U+\sum V-m(m-1)+2(d-\nu)=D-\delta-2e.
\]
Finite sums suffice at each d because nu>=sum max. Hence a support with |alpha|>=D-7 only sees delta+2e<=7. If e<=2, its central coefficient is nonnegative by the first three bands at every B-degree: the B-slice valuation may rise further, in which case that coefficient is zero or one of the same three levels. If e=3, necessarily delta<=1; Section 4 plus nonnegative column g factors proves positivity. Higher e cannot contribute. The exact Newton support absorption above proves the theorem.

## 6. Reproduction and limits

Run python3 sims/near-third-agent18.py from the problem folder, with SymPy installed. It independently builds the exact central entries modulo r^4, performs triangular elimination, constructs the truncated path matrix, verifies the fourteen rational residual identities at u=1..7 and the polynomial coefficient cones of all three local quotients, and checks all 28 small-slack cases by signed packing. Section 2 proves the unbounded interpolation, so the symbolic rows are an exact identity certificate rather than evidence for an unbounded claim. Dependencies: second-excess and valuation theorems, Agent 20 central B<=8 proof, Agent 33 divided q-Pascal theorem and Agent 21 rank-pair expansion/absorption. Full interior TN and the remaining lower Newton support levels at A=0 remain open. No external novelty or independent review is asserted.
