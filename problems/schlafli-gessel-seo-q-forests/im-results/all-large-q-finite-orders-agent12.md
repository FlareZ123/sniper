# One large-q threshold for every finite Hankel order

Agent 12, 2026-12-05, issue #1169. Analytic companion to [complete large-q numerical connectedness](all-large-q-connectedness-agent12.md), and to [Agent 33's uniform superpolynomial finite-order theorem](unbounded-q-all-order-frontier-agent33.md). Independent review and scoped external priority pending. The original coefficientwise problem is not solved.

## Theorems

Use q>1, p=1/q, rho>-1, physical K in (0,1+rho], z=(y-u)/v>=0, h_n=product_(j=1..n-1)(z+rho q^j+q^n), h_1=1, and m_0=1,m_n=K h_n for n>=1. Let H_s(k) be the k-by-k solid Hankel matrix with entries h_(s+i+j), s>=1, 0<=i,j<k; use physical m_n for shift zero.

**Theorem A (bounded power, beyond q^6).** Fix B_max>6. Jointly as q->infinity, rho/q^6->infinity and B=log_q rho<=B_max, for all sufficiently large q the following hold simultaneously for **every** finite k>=3:

* H_1(k) is PSD exactly on [0,z_k], PD in its interior, and has a simple strictly downward crossing at z_k.
* The infinite physical Hankel is TN_k exactly on this interval and TP_k in its interior. All other solid minors of order <=k are strictly positive at z_k, including the unshifted ones for every physical K. The endpoints z_k are independent of K, strictly decrease to the actual infinite Stieltjes endpoint z_*.
* Let L_k=log_q(z_k/rho). The unique root ell_k>=7 of the explicit finite-product equation

      Psi_k(ell)=q^4 rho^(-2) q^(-ell) product_(j=2..k)(1+q^(ell-j))=1

  satisfies z_k/(rho q^ell_k)->1 uniformly in all k, equivalently Psi_k(L_k)=1+o(1). The same statement with the infinite product holds for k=infinity, by the preceding infinite theorem. For a fixed finite k in the unsaturated regime q^(L_k-k)->infinity, this gives

      z_k ~ rho^(k/(k-2)) q^((k(k+1)/2-5)/(k-2)).

  In particular for every fixed k=3,...,6 this last formula holds throughout Theorem A. Put B_r=(r^2-5r+10)/4. At rho=cq^B_r, r>=8, c in a compact positive set, the finite order r-1 has z_(r-1)/q^(B_r+r)->c^((r-1)/(r-3)), whereas every k>=r has the common leading constant ell solving ell^(r-3)(c+ell)=c^r. These are uniform over those k.
* There are constants C,M depending only on B_max such that, for all k>=M,

      0<log(z_k/z_*) <= C q^(-(k-M)/2).

  This is a uniform (not sharp fixed-parameter) exponential finite-section convergence result.

**Corollary B (complete large-q numerical TN_k frontier).** There is an absolute finite Q such that for every q>=Q, every rho>-1, every physical K, and **every finite k>=3 simultaneously**, the first shifted PSD interval, the full TN_k interval, their simple endpoint crossing, physical mass independence and strict endpoint ordering are as in Theorem A. The endpoints decrease to the infinite connected frontier of the preceding result. Including the established law for y<=u, the whole numerical TN_k set in physical y>=0 is [0,u+v z_k]. This is a non-effective threshold; the unrestricted q>1 and coefficientwise original remain open. No original verified-problem count change.

## 1. Truncated amplitude and the short hybrid head

Use the notation and exact orthonormal polynomials from the preceding infinite proof. Write L=log_q(z/rho), t=q^(-L), delta=t/rho, s_n=h_(n+1)/z^n, S_n=product_(i=1..n)(1+tq^i). Its baseline orthonormal coefficients have amplitudes

    A_j^2=S_j t^(-j) q^(-(j^2+3j)/2)/(p;p)_j.

For finite k>=3 put A_[k]^2=sum_(j=2..k-1) A_j^2 and lambda_k=q^2 sqrt(t) A_[k]/rho; use the corresponding infinite sum at infinity. All these amplitudes are increasing for L>=7, with logarithmic derivative in log z bounded below by 1/2-o(1) and above by a constant depending only on a bounded L range. Indeed

    d_(log z) log A_j^2=sum_(i=1)^j 1/(1+tq^i),

which is >=2-o(1) for j>=2 and <=ceil(L)+O(1) uniformly in j. At L=7 even the infinite amplitude tends to zero because rho/q^6->infinity. The smallest finite amplitude (k=3) reaches 2 by L<=2B_max+2 for large q, from its exact A_2 formula. Therefore the amplitude roots and bounded crossing windows for every k lie in one bounded L interval, and for lambda_k bounded away from zero in that window, (L-7)log q->infinity uniformly: use lambda_k<=lambda_infinity and the bounded logarithmic derivative of the latter. We work above L=7, since the preceding infinite theorem already proves strict positivity of all finite sections up to L=7.

Choose m_0=floor(L-3/4), and m=min(k-1,m_0). The normalized finite shifted matrix in the basis pi_0,...,pi_m followed by x^j/sqrt(s_(2j)) for m<j<k will be shown to equal

    I+lambda_H (a b^T+b a^T)+o(1),                        (1)

where b is the first nonconstant orthonormal coordinate, a has coordinates proportional to (-1)^j A_j for 2<=j<=m and zero at 0,1, and lambda_H=q^2 sqrt(t) (sum_(j=2..m) A_j^2)^(1/2)/rho. All errors are in operator norm uniformly in k, on bounded amplitude windows lambda_k<=2. In particular lambda_H=lambda_k(1+o(1)). If k-1>=m_0, the omitted A_j sum beyond m_0 is o(1) relative to the full sum by section 1 of the preceding infinite proof. Thus bounded lambda_k implies bounded lambda_infinity up to 1+o(1); apply that proof with a slightly enlarged fixed amplitude window and simply restrict every tail operator and cross row to indices <k. Compression cannot increase their error norms. If k-1<m_0, m=k-1 and no tail is present. We supply the missing estimate in this case, where L>=max(7,m+7/4). It is crucial here to replace the infinite coefficient amplitude by the actual finite one.

## 2. All smaller orders: exact exponent margins

Put f_m=mL-m(m+3)/2. In the case m=k-1<m_0, the A_j^2 for 0<=j<=m are comparable to q^(jL-j(j+3)/2), with maximum at j=m and a gap at least 3/4 to the preceding exponent. The whole finite coefficient amplitude and A_[k] are comparable to q^(f_m/2), indeed asymptotic to A_m. Thus the coefficient estimate (4) of the preceding proof holds with A replaced by A_[k] up to a bounded factor. Its first-order identity (5) remains exact, including the evaluation at q via pi_1 and the derivative of Q_(j,t) at q for j>=2. The resulting bounds (6)-(8) hold with f replaced by f_m.

For clarity, let B_c=(4-L+f_m)/2. Bounded lambda_k implies B>=B_c-O(1/log q). At B=B_c, the small Taylor exponent and the higher-atom tail exponent at j=m agree:

    e_T=e_2=2m+1-B_c-L
            =[m^2+11m-4-2(m+1)L]/4 <= -2.               (2)

To see the uniform bound, for 2<=m<=5 substitute L>=7 (values -5,-9/2,-7/2,-2); for m>=6 use L>=m+7/4 giving (-m^2+(11/2)m-15/2)/4, decreasing and <=-21/8 there. The nonzero-j first-variation exponent (6) has additional term j(j+9-2L)/4 for 1<=j<=m-1. Since j+9-2L<=m+8-2L<=-1 for 2<=m<=5 and <=9/2-m<=-3/2 for m>=6, this term is <=-1/4. The tail exponents for j>=m have successive difference -L-j+2m<=-7/4 and quadratic decay.

The second-order product remainder exponent at B_c is

    e_R=-L-2+G_m(L),
    G_m(L)=max_(0<=n<=2m) [5n/2-n^2/4-(n mod 2)/4+sum_(i=1)^n(i-L)_+].

We have G_m<=6 throughout the indicated range. The bracket is <=6 for n<=floor L, and has nonnegative discrete second differences thereafter (the negative quadratic/parity part has second differences -1 or 0, the last sum contributes 1). Thus only n=2m need additionally be checked if 2m>L. It is decreasing in L. At L=7 for m<=5 the value is <=6 directly. For m>=6 at L=m+7/4, the endpoint value is

    5m-m^2+(m-1)(2m-3)/4
      =-m^2/2+15m/4+3/4<=21/4.

Consequently e_R<=4-L<=-3. These are symbolic all-m bounds, not a sampled exponent certificate; here m is itself bounded by B_max on the crossing window. Increasing B above B_c improves all exponents, while the possible negative O(1/log q) change costs only constants.

Equations (2) and the other strict margins give Taylor smallness, o(1) first-variation errors for every atom except j=0, and o(1) remainder in baseline operator norm. The j=0 main term is exactly the same rank-two contribution as in the preceding proof: DQ_(j,t)(q)=q(1+o(1)) for j>=2, the pi_0,pi_1 derivative contribution is negligible relative to q A_[k], evaluation at q is t^(-1/2)(b+o(1)), and the factor w_0=1+o(1). Thus (1) follows for k-1<m_0 as well. In particular it holds for every k>=3 uniformly, with no assertion that a large finite determinant alone implies infinite positivity.

## 3. Crossing and permanent upper exclusion for every k

For fixed k, continuity of lambda_k and (1) give positive definiteness when lambda_k<=1-epsilon and a negative direction when lambda_k>=1+epsilon up to amplitude 2, for any fixed epsilon>0. All roots in this window have a single possible eigenvalue near zero. As in section 5 of the infinite proof, freeze the head cutoff m locally at the root of lambda_k=1. Near a cutoff-change point either adjacent cutoff satisfies the strict bounds; if the head is the entire finite block, no cutoff change is needed. The compact crossing window is bounded in log(z/z_c) and moves by only O(1/log q) in L, with (L-7)log q->infinity. On it the error in (1) is o(1) also in C^1 in log z: for the finite head, clear the finitely many positive polynomial denominators after factoring A_i A_j from each entry, and apply fixed-degree polynomial interpolation, precisely as in the preceding proof. For any present tail, the same summable differentiated normalized cross/tail bounds of that proof apply to every compression. The derivative of the rank-two amplitude, replacing lambda_H by the asymptotically equal rational-normalization amplitude delta q^2 A_H pi_1(q), is bounded below by a positive constant on this window. The derivative of its unit direction a is bounded, and its contribution vanishes on the limiting negative eigenline (b-a)/sqrt(2). Thus every PSD singularity in the window is simple and strictly downward. The sign and transversality are invariant under the moving congruence at the nullspace.

For larger z freeze the finite degree m at the upper cap lambda_k=2. This head is an allowed polynomial subspace for order k. Apply the permanent witness g=b-a/lambda_H of section 6 of the preceding proof, using its fixed head. The hypotheses used there are exactly the Taylor and exponent margins at the cap: lambda_H->2, t q^m and delta q^(2m+1) tend to zero, all nonzero-j first-variation and second-order remainder terms tend to zero after scaling the coefficient amplitude to A_H/lambda_H. In the case k-1<m_0 these are proved in section 2; in the other case they follow from the preceding proof, including near L=7 because (L-7)log q->infinity at the cap. The first-variation exponents with this scaled coefficient bound are j(j+9-2L)/4 for 1<=j<m and B-3-Lj-j(j-1)/2+2M_j for j>=m; the remainder exponent is -L-2+G_m(L). They all decrease with L thereafter. The degree stays fixed and the j-tail has summable quadratic decay, even for L unbounded. The j=0 contribution tends uniformly to -2, while the baseline squared norm is 1+lambda_H^(-2). Consequently the actual witness energy is lambda_H^(-2)-1+o(1)<0 for every larger z. This excludes reentry without a finite-order Descartes assertion at arbitrary k. The PSD set starts at zero, is closed, and all its possible boundary zeros cross strictly downwards. It is exactly one interval, with lambda_k(L_k)=1+o(1), uniformly over all k.

## 4. Physical zeroth mass and strict higher shifts

For L<=7 use the preceding infinite positivity and physical-mass estimates. For L>=7 in the order-k PSD interval, lambda_k<=1+o(1) near the endpoint and stays bounded everywhere by the previous monotonicity and exclusion. Write s'_n=s_n(qt,qdelta) (predecessor L'=L-1). The exact ratio

    A_j(qt)^2/A_j(t)^2=(p^j+tq)/(1+tq)

gives lambda_k(L-1)^2/lambda_k(L)^2 <= q(p^2+tq)/(1+tq)=o(1). If L'>=7, (1) at the predecessor gives a uniformly coercive hybrid norm for the full order-k predecessor. If L'<7, the initial infinite theorem gives its corresponding uniform hybrid norm; this includes the direct normalized curvature bound for L'<=1/2. Restrict to degree <=k-2 for the physical unshifted test.

For completeness the unshifted cross bound of the preceding infinite proof remains valid with the truncated amplitude, even if lambda_infinity is unbounded here. In the predecessor head, coefficient bounds use A_(<=m')(qt) where m'<=k-2. Its baseline linear functional is bounded by sqrt(1+tq) times the predecessor norm by the exact size-bias identity S_(n+1)(t)=(1+tq)S_n(qt). For the difference use |s_i-S_i|<=C delta q^(i+1)S_i(t) (Taylor smallness at the predecessor) and S_i(t)<=S_i(qt), so its norm is bounded by

    C delta q^2 A_(<=m')(qt)
       <= C delta q^2 A_[k](t)
       = C lambda_k sqrt(t)=o(1).

The inequality uses monotonicity in t and the fact that A_0,A_1 are negligible compared to A_[k] at L>=7. For any predecessor tail, s_j/sqrt(s'_(2j))<=1 by positive parameter monotonicity and log convexity; beyond the bounded L range it is <=(q/2)^(-j(j+1)/4), by the curvature argument in the preceding proof. These give a uniform l^2 cross bound on every finite restriction. Thus the constant cross functional has norm O(1).

The exact descent s_(n+1)=(1+tq)s'_n+delta q^2 q^n s'_n now proves the positive-degree block lower bound (1+tq) times the predecessor quadratic, since the second term is PSD by dilation. In the scaled physical sequence M_0=1,M_n=alpha s_(n-1), alpha=K/z<=2t, the quadratic for c+xg equals c^2+2c alpha L_s(g)+alpha L_(s^+)(g^2). Its off-diagonal relative norm is O(sqrt(alpha))=o(1), so it is strictly PD throughout the order-k shifted interval for every physical K.

For any higher positive shift use the exact horizontal descent

    h_n(rho,z)=q^(n-1)(q^(n-1)+rho+pz) h_(n-1)(rho,pz).

Since rho>0 here, its extra factors form a positive two-point moment law after scaling. Repeated application starting at p^(s-1)z<z_k proves PD for H_s(k), s>=2, including at z_k. At z=0 this is also immediate from the earlier strictly positive law. At z_k the smaller leading shifted block H_1(k-1) is strictly PD: if a polynomial f of degree <=k-2 were null there, PSD of H_1(k) would force its inner product against Xf to be zero, contradicting H_2(k-1)>0. Hence all smaller solid orders are strictly positive, and H_1(k+1) cannot be PSD at z_k by the same nullspace argument with degree k-1. The solid-minor criterion (as used in the preceding TN7 and all-order theorems) gives TP_k below z_k and TN_k by continuity at z_k; beyond z_k a negative principal minor of order <=k excludes TN_k. Thus z_(k+1)<z_k. Their limit equals z_* by the full Stieltjes criterion (all finite H_0,H_1 PSD at that limit); the reverse bound follows from the actual full interval. This proves the claimed finite-order properties.

## 5. Explicit amplitude and exponential finite-section approach

The exact telescoping identity from Agent 33 is

    A_j^2=(1+tq)(G_(j+1)-G_j)/(p;p)_j,
    G_j=product_(l=2..j)(1+q^(L-l)).

Because (p;p)_j=1+O(p) uniformly in j and G_2/G_k<=1/(1+q^(L-3))=o(1), summing over 2<=j<k gives A_[k]^2/G_k->1 uniformly in k>=3 and bounded L>=7. This and the preceding amplitude condition prove Psi_k(L_k)=1+o(1). Its derivative in log z is -1+sum_(j=2..k) q^(L-j)/(1+q^(L-j))>=1-o(1); its unique root is in the same bounded L range. The multiplicative endpoint formula follows. If q^(L_k-k)->infinity for fixed k, replace all factors by their large terms and solve. For k<=6 the amplitude tends to zero at L=7 and the root's log-q distance above 7 times log q diverges. At the compact transition r>=8 the factors through j=r-1 have their large asymptotic values; including j=r retains 1+ell/c, and all later factors have product 1+o(1) even for unbounded order. Solving the resulting root equations gives the displayed constants.

For the uniform rate, fix the short cutoff m at the infinite crossing L_* and keep it throughout a small multiplicative z window; m is bounded solely by B_max. The hybrid operator has finite head C_0, tail T, and cross C_1, and both its exact infinite head Schur matrix S_inf and finite head Schur matrix S_k (tail restricted to m+1,...,k-1) retain the rank-two form (1) in C^1. In this fixed window, the finite-head to tail entry bounds (11) in the preceding infinite proof are

    |(C_1)_(i,j)| <= C q^(3/8-(j-m)^2/2), j>=m+1,

with fixed constants also when either cutoff is used close to its changeover (one may replace 3/8 by 7/16 there). The tail has |T_ij|<=(q/2)^(-(i-j)^2/2) for i!=j and diagonal one. Use the exponential weight W_j=q^((j-m-1)/4). Its conjugation of T has off-diagonal row and column sums o(1) by the displayed Gaussian bound; hence the weighted inverse is uniformly bounded (the same holds on finite restrictions). This can be seen first on finitely supported vectors and then by inversion of the bounded conjugated operator. The cross weighted norm ||W C_1^T|| is bounded uniformly, in fact o(1). For a head vector h the infinite minimizing extension is v_inf=-T^(-1) C_1^T h, so ||W v_inf||<=C||h||.

The exact finite minimizing extension difference after zero-extending is the tail split identity of Agent 33: with I=[m+1,k), J=[k,infinity), its I part equals T_II^(-1)T_IJ(v_inf)_J and its J part is -(v_inf)_J. Stationarity gives

    0 <= h^T(S_k-S_inf)h
          <= C ||(v_inf)_J||^2
          <= C q^(-(k-m-1)/2) ||h||^2.

All estimates are uniform on the small window; empty finite tails are harmless. For k>=m+2 the right side tends to zero uniformly. In the same window around the infinite root, the isolated simple smallest eigenvalue of S_inf has derivative in log z bounded above by a fixed negative number: this follows from its C^1 rank-two approximation and the lower bound for the amplitude derivative, not just pointwise transversality. At log(z/z_*)=C' q^(-(k-m-1)/2) with sufficiently large fixed C', the infinite Schur matrix therefore has a negative eigenvalue larger in magnitude than the finite Schur error. The finite section is not PSD there, and its unique endpoint lies before that z. Choose M>=m+2 uniformly, absorb the harmless cutoff exponent into M, and obtain the claimed rate. Strict inequality z_k>z_* follows from the unbounded positive support of the full Stieltjes law. This proof controls arbitrary k, not merely a growing finite cutoff.

## 6. Completion of the global large-q finite-order regime

For rho up to the compact q^6 transition, the following elementary restriction principle upgrades all the earlier infinite frontier proofs uniformly to finite order k>=8. Their normalized head pivots are finite, and every proof uses a tail T=I+o(1) with differentiated error o(1) on the compact crossing window; all cross rows are o(1) except explicitly identified finitely many critical entries. Retain the same head and compress the tail to indices <k. Its norm/derivative bounds hold uniformly, its inverse is bounded, and every critical entry is retained. The limiting Schur function (or final scalar after one more positive pivot) and the strict derivative at its unique crossing are unchanged. Uniform initial positivity follows by restricting the already-proved positive infinite forms on the entire initial segment. Away from the crossing window use the strict signs of the same limiting Schur functions and the original uniform small-scale estimates. The permanent exclusions in each proof are negative principal determinants of orders <=6 (or the necessary lower-order shifted PSD conditions after their first root), which are present in every k>=8 section. Unshifted positivity throughout the original cap likewise restricts. Thus each proof transfers without any new estimates depending on k.

Here is the complete list of largest required shifted head/critical-coordinate indices, counted from zero, for this restriction argument:
* rho/q bounded: [Agent 28](large-q-frontier-agent28.md), head 0..2; no nonvanishing tail cross; permanent D3 witness.
* q<<rho<<q^2 and rho=cq^2: [growing wedge](wide-growing-rho-frontier-agent25.md), head 0..2; [critical q^2](critical-rho-q2-frontier-agent25.md), retain 0..3, including the second residual coordinate; permanent D3.
* q^2<<rho<<q^3: [second wedge](second-large-q-wedge-agent25.md), head 0..3; permanent D4.
* compact q^3 through the q^(13/4) transition and up to q^4: [third wedge](third-large-q-wedge-agent25.md), largest head 0..4, including every critical leader; permanent D4 or D5 together with D4. [Compact q^4](q4-critical-frontier-agent25.md) uses head 0..4.
* q^4<<rho<<q^(23/5): [fourth wedge](fourth-large-q-wedge-agent1.md), head 0..4; [compact q^(23/5)](critical-rho-q23-5-agent1.md), retain critical index 5. Permanent D5 or the lower-order failure in the cited proof.
* q^(23/5)<<rho<<q^5 and rho=cq^5: [sixth pivot](sixth-pivot-large-q-wedge-agent1.md), head 0..5, permanent D6 followed by D5 failure.
* q^5<<rho<<q^6 and rho=cq^6: [sixth-to-seventh transition](q5-q6-frontier-agent12.md), head 0..5 and in the compact case critical index 6; permanent shifted TN6 failure.

All statements here concern restrictions of the specific existing proofs, not a general claim that arbitrary infinite positivity implies finite connectedness. For k<=7 use the existing global TN3--TN7 theorems ([TN4](frontier-tn4-agent8.md), [TN5](frontier-tn5-agent8.md), [TN6](frontier-tn6-full-agent18.md), [TN7](frontier-tn7-full-agent18.md)); their nested leading-determinant signs give exactly the first-shifted PSD intervals, not only total nonnegativity. The higher-shift strict PD conclusion for k>=8 follows from the horizontal/alternate shift dichotomy in the TN5/TN7 proofs. In the same-rho case its base parameter p^(s-1)z is strictly smaller than z_k. In the alternative negative-rho case its base has rho' in (-1,0) and z'<1, where Agent 28's uniform bounded-ratio infinite proof ensures strict positivity for sufficiently large q. At z=0 use the positive law. The same nullspace argument of section 4 gives strict smaller-order positivity and endpoint ordering. Thus the first-shifted PSD results transfer to all solid minors and arbitrary gaps using the established criterion.

Finally, suppose a common absolute Q failed. Take a sequence q->infinity of violating parameters and finite orders. If rho/q stays bounded, use the first regime. Otherwise pass to rho/q->infinity and extract subsequences of the ratios at the finitely many boundary powers 2,3,13/4,4,23/5,5,6. The bounded positive limits and gaps are covered by the above uniform restrictions, independently of k. In the remaining rho/q^6->infinity case, along a subsequence either B=log_q rho is bounded (Theorem A) or B->infinity (Agent 33's uniform all-finite-order theorem for q>=q0>1). Each contradicts the purported failure, giving a single Q for all q>=Q, all rho and all finite orders. The earlier infinite result gives the limiting endpoint. This proves Corollary B.

## Reproduction and scope

The new small-order exponent margins are proved symbolically in section 2. The optional [exact rational diagnostic](../sims/check-finite-hybrid-agent12.py) reproduces the equalities and bounds for m=2..100; the analytic inequalities, not this finite range, prove all m. The global corollary depends on the listed prior author-level internal theorems; independent review and external priority remain pending. The result gives simultaneous numerical TN of every finite order in the full large-q regime, not the original coefficientwise conjecture. The remaining unrestricted numerical frontier problem involves moderate q and near-unit lower-growth parameter regions.
