# Zero clusters at both endpoints: all zero/long profiles at a polynomial scale

Agent 73, 2026-12-15. **Author-level proof; independent review and external novelty assessment pending.** Extends the [zero-cluster theorem](zero-cluster-ribbon-agent73.md) by exactly eliminating all cuts which detach only endpoint zero rows. The primary obstruction was the failure of the factorial conductor on these cuts. No original-problem count change.

## Theorem

Let m>=4 and a_1,...,a_m be the horizontal step counts of a connected ribbon. Set

    H=max(8,m), L=10^9 H^2 m^2, A=sum a_i, q=m-1.

Assume at least one a_i is positive and each a_i is zero or >=L. Then N! Omega(t), N=A+m, is a nonnegative **integer** sum of degree-N products with shifts 0,...,A=width-1. There is no condition on the number, positions or lengths of zero clusters, including both endpoints. No comparability assumption on positive counts. The sufficient scale is quartic in the row count. The previous isolated-short-row result remains stronger in its own sector and also allows small positive short rows, which are not covered by this theorem.

Set B=L<=A. We reuse the exact cut formula, normalized horizontal words W_C=U_C/mu_C, label weights omega, refinement cubes and integer carry of the zero-cluster proof. The new parts are the grouped bad-cut transport (Sections 1--2) and the good-only recurrence and debt comparison (Sections 3--5).

## 1. Group all bad cuts before expanding negative factors

Let ell and r0 be the numbers of initial and terminal zero rows, respectively. Call a boundary good if it lies between the first and last positive rows, so a good cut separates positive horizontal mass. A cut mask is good if it includes at least one good boundary, bad otherwise. (With exactly one positive row every mask is bad.)

For a bad mask all positive mass is in one main block; all other blocks are in the initial/trailing zero runs. Group bad masks by the numbers i,j of detached zero rows at the left and right, 0<=i<=ell, 0<=j<=r0. Put n=m-i-j, N=A+m,

    V_(i,j)(y)=(y)_(rising i)(y)_(rising j),
    M_(i,j)=N!/[i! j! (N-i-j)!].

Sum the internal cuts of each detached zero run exactly. Indeed for a pure zero run of d rows the cut formula divided by t gives sum P_C(y)/product k_I! = (y)_(rising d)/(d! y), since its order polynomial is the chain binomial. The additional cut separating that run from the main block supplies y, including the empty-run convention. Thus the entire bad sector before the final factor t is exactly

    R_A(x) sum_(i,j) M_(i,j) V_(i,j)(y) product_(h=1)^(n-1)(h-y).     (1)

Here R_A=product_(h=1)^A(x+h). Expand each main factor (h-y)=(h+y)-2y. For S a subset of its internal boundary positions {1,...,n-1}, write s=|S| and

    Q_(i,j,S)=V_(i,j)(y) y^s product_(h notin S)(y+h).

Each term of (1) is (-1)^s 2^s M_(i,j) R_A Q. Even terms are positive integer words. We treat odd S differently according as S contains a good boundary in the original ribbon or not.

## 2. Exact word transport pays every bad S

Suppose s is odd and all selected boundaries are bad. Detach u further left zero rows and v further right zero rows, where u is the greatest selected left-cut distance from the left end of the main block (zero if none), and v is the greatest selected right-cut distance from its right end. Put h=u+v>=s>=1. These detachment counts are within ell,r0. We will pay this negative Q from copies of the positive S=empty word at (i+u,j+v).

After factoring out V_(i,j), the donor P and debtor Q' have degree n-1 and shifts

    P = (y+i)_u (y+j)_v R_(n-h-1)(y),
    Q'= y^s product_(k notin S)(y+k).

There exists an integer K<= (m+1)^(3h) such that K P-Q' is a nonnegative integer sum of degree-(n-1) words with shifts <=m+1. Here is a constructive proof. Pair the consecutive shifts a=1,...,n-h-1 in R with the smallest n-h-1 positive shifts b of Q'. These satisfy a<=b<=a+s. Pair each remaining zero shift of P with a distinct zero shift of Q' (there are at most two such P shifts, one per newly detached side with no old detached rows; each requires at least one selected boundary). Pair the remaining h shifts arbitrarily.

Start with multiplicity M=1 and convert the debtor factors to the donor factors one at a time, keeping multiplicities. For a=b leave M unchanged. For the consecutive pairs with b>a, set M'=ceil(M b/a). Then

    M'(y+a)-M(y+b)=(M'-M)y+(M'a-Mb)

has nonnegative integral coefficients and constant <a<=m. If the leading coefficient is positive, it is a sum of M'-M linear words with shifts at most m+1 by quotient/remainder allocation. For any remaining pair with a>0, take M'=(m+1)M; the constant is nonnegative and at most (m+1)(M'-M), again allowing the allocation. Matched zeros require no change. Multiply each such identity by the unchanged factors and sum the telescoping differences. The resulting integer K P-Q' is positive with shifts <=m+1. The multiplicity after the consecutive pairs is at most (n-h) product(b/a) <= m binom(n-h-1+s,s) <=m^(s+1), since ceilings add at most 1 each and all ratios >=1. The remaining h pairs multiply by at most (m+1)^h; hence K<= (m+1)^(2h+1)<=(m+1)^(3h).

For the debtor multiplicity 2^s M_(i,j), spend exactly 2^s M_(i,j) K copies from the S=empty donor at (i+u,j+v), retaining the positive transport difference. All budgets are integers. The donor/parent multinomial ratio is

    M_(i+u,j+v)/M_(i,j)
      = (N-i-j)_(falling h)/[(i+1)_u (j+1)_v] >= (A/m)^h.

For a fixed donor and h, there are at most h+1 parent pairs and at most 2^h possible S for each (all selections lie in the detached endpoint boundary ranges). The total fraction of its positive multiplicity spent is bounded by

    sum_(h>=1)(h+1) [4m(m+1)^3/A]^h < 1,

because m>=4, A>=L and 4m(m+1)^3<=8m^4. Thus all negative bad S terms are absorbed exactly, with positive donor leftovers. Multiplication by the common V factors and R_A preserves degree and cap. No factorial rounding on a bad mask occurs.

For an odd S with a good boundary, let Cdest be the corresponding original boundary mask, also including the two detachment cuts at i and m-j when present. Its horizontal effective partition is nonempty. Use

    -R_A = [(A!/mu_Cdest) U_Cdest - R_A] - (A!/mu_Cdest)U_Cdest.

The bracket is a positive integer refinement difference (by the merge identity); retain it exactly with multiplier 2^s M_(i,j) Q. The remaining negative good debt is assigned to W_Cdest, with coefficient after division by T=N!/L^m

    - 2^s w_(i,j) Q_(i,j,S),
    w_(i,j)=L^m/[i! j! (A+1)_n].                                (2)

Thus the original good cut expression is now the only sector needing a conductor. If there is just one positive row, no good debts exist and the exact bad-sector construction has already proved the theorem.

## 3. Good-only labelled partitions

Fix any good label D of r>=1 boundaries. It has at least two regular D-groups, i.e. groups containing positive horizontal mass. A nonempty original C subset D is good exactly when no one of its blocks contains every regular D-group. In the decorated tiling of the zero-cluster proof, simply exclude all positive pieces from such forbidden blocks; disable any negative regular dimer or mixed polymer that would rejoin a block containing every regular D-group. Pure-zero blocks are never forbidden. The same bijection holds between good original partitions and these decorated tilings: the reconstructed partition is good precisely when no such block is used. In particular any tile key arising from a good original partition has a good base mask after its refinements.

The zero-cluster scalar recurrence works verbatim with these arbitrary disabled dimers and polymers. Its proof uses only upper bounds on negative weights, the unchanged pure-zero run identity, and the same reserves. With H=max(8,m), alpha=1+1/(20H^2), the larger L satisfies all estimates there. For any mixed interval with R regular groups and K zero rows, normalized weight

    rho <= (2m/L)^K (alpha/sqrt(6))^(R-1)/sqrt((R-1)!).          (3)

For every segment coefficient, all prefix ratios on regular atoms are >=1/4; zero group of b rows has ratio >=(4m)^(-b). Moreover the final prefix within a trailing zero run of groups b_1,...,b_l, starting at prefix h, lies between (1/2) Z^0(b_1,...,b_l) Z_h and Z^0(b_1,...,b_l) Z_h. Here Z^0 is the exact positive zero-run product from the earlier proof. All decorated coefficients are therefore positive. Let Z_good denote the scalar for the all-singleton tiling with no positive mixed pieces; its ordinary finest coefficient is omega_f Z_good.

Let LZ and RZ denote the leading and trailing pure-zero D-group runs, with exact normalized factors Z_L,Z_R (empty run value 1). Let K_int be the total number of rows of the internal pure-zero D-groups and R the number of regular groups. The initial pure-zero run is unperturbed (no mixed polymer yet); the final zero run costs at most the factor 1/2 in the preceding lower bound. Consequently

    Z_good >= (1/2) Z_L Z_R 4^(-R)(4m)^(-K_int).                (4)

When K_int=0, we need a sharper bound retaining the regular core matching scalar. Let Z_core' be the regular-core matching scalar with the full-core dimer disabled if R=2 (otherwise the all-singleton core is unaffected by excluding the full block). We claim

    Z_good >= (99/100) Z_L Z_R Z_core'.                          (5)

Indeed every mixed polymer crosses the boundary between the core and one of the endpoint zero runs. A polymer crossing both would consume all regular groups, forbidden. Thus at most one per side, and two disjoint polymers give a nonnegative contribution (the remaining regular matching and zero-run factors are positive). The sum with no mixed polymers is exactly Z_L Z_R Z_core'. A single polymer on either side consumes k>=1 regular groups and b>=1 zero rows. The ratio of the shortened core matching to Z_core' is <=4^k, by forward or reverse matching ratios (reverse reserves are 1-c' in reversed order). The ratio of the shortened zero run to its original factor is <=(2m)^b by the pure-zero append and prefix-removal estimates. Its normalized debt in baseline units is therefore <=4 (5/3)^(k-1)/sqrt((k-1)!) (4m^2/L)^b, by (3). For fixed side,k,b there is at most one such polymer. Sum over both sides; using S0=sum (5/3)^n/sqrt(n!)<54 gives total <=8 S0 z/(1-z)<1/100 for z=4m^2/L. This proves (5).

## 4. Exact labels for the grouped good debts

For each debt (2), assign the y factor of each nonempty detached zero run to its detachment boundary. Assign its remaining rising factors in REVERSED local order: at internal boundary t of a detached run of d rows, use y+(d-t). At each central main boundary use its own factor y+h, or y if selected in S. This assigns all q factors to distinct original boundaries; the forced y positions are exactly Cdest.

A vertical factor y+k contributes k if unmarked in the scaled endpoint coordinate, and 1-k/B if marked (forced y must be marked). For any label D containing Cdest, the pure-zero detached prefix with D-group counts b_1,...,b_l, total i, contributes normalized weight relative to its own finest product exactly

    [product b_l / i] product_(t internal marked)(1/(i-t)-1/B)
    = Z^0(b_1,...,b_l),

where t are the partial prefix row counts. This follows by cancellation of (i-1)! in the unmarked factors of L^i/i!. The reversed order is the reason the suffix sums of Z^0 occur here. The same argument applies to the detached suffix. For the main interval, use the same local constants h as in omega_main; its marked factors 1-h/B (or 1 for selected S) are no larger than the corresponding 1+h/B. Thus for fixed i,j the sum of its odd-S good debts in units of omega_f is at most

    Z^0_detached_left Z^0_detached_right * rho_main * S_(r_main),
    S_d=(3^d-(-1)^d)/2 <=3^d,

where r_main is the number of marked boundaries within the main interval and rho_main is the normalized full merge weight of those groups. The detachment cuts must belong to D (or i,j=0); thus the detached runs consist of entire zero D-groups. All label coefficients are nonnegative, and the label assignment sums exactly to (2) in endpoint coordinates.

## 5. All grouped debts fit the good reserve

For fixed i,j, let K be the number of zero rows in the zero D-groups remaining in the main interval. They include K_int, plus the endpoint zero groups not detached. By the append and removal estimates for Z^0, the ratio of the two detached factors to Z_L Z_R is <=(2m)^(K-K_int): compare a leading prefix to the whole leading run by appending, and a trailing suffix to the whole trailing run by removing the prefix. Combining with (4), for K>=1 the debt in units of omega_f Z_good is at most

    2 * 4^R (4m)^K rho_main S_(r_main)
      <= 8 * 3^13 * (24m^2/L)^K.

Indeed r_main<=R+K-1, and use (3), 12 alpha/sqrt(6)<5 and 5^n/sqrt(n!)<=exp(25/2)<3^13 as before. For fixed K there are at most K+1 admissible detachment pairs: the remaining left and right zero-row counts sum to K-K_int, and each count determines its unique position in the D-groups. Summing over all K>=1, with y0=24m^2/L<=1/2, gives at most

    8*3^13 sum_(K>=1)(K+1)y0^K <=64*3^13*y0 <1/20.

If K=0 is possible, there are no internal zero groups and both endpoint zero D-group runs are fully detached; this is one pair. Its main interval is entirely regular. The old all-regular exceptional debt estimate gives rho_main S_(R-1)<(4/5) Z_core', under exactly the regular merger and matching hypotheses already verified. By (5), its fraction of omega_f Z_good is <80/99. Total debt is thus <9/10 of the good finest coefficient in all cases.

Pay each good debt at Cdest by positive refinement differences d(W_D-W_Cdest) and subtract d W_D from the finest coefficient. All bases remain good. There is a remaining reserve >omega_f/[16(4m)^m] by the per-step lower bounds. Spread it uniformly to all good original C subset D via the same refinement difference identity. Every good C receives an ordinary scaled-coordinate coefficient >epsilon w_C, epsilon=1/[16(8m)^m], because there are <=2^m destinations, all merger ratios <=1, and its own absolute labelled weight >=w_C.

## 6. Collapse only good cuts, then round

Use the effective mask between consecutive positive rows exactly as in the zero-cluster proof. All masks in one class have identical horizontal U,mu,W; now the effective empty class has been treated exactly in Sections 1--2 and does not participate in rounding. For each nonempty effective E choose C_E with one cut in each selected gap (|C_E|=|E|). For every endpoint layer r>=|E| choose D containing C_E of size r, which is good; the reserve just established provides >epsilon w_(C_E) ordinary coefficient.

Reserve gamma w_(C_E) W_E sum_{s=|E|}^q H_(s,1), gamma=epsilon/2^(q+2), and floor each remaining positive rational multiplier in the integral refinement basis after scaling by T and B^(r-q). Every original base and refinement is good, so A!/mu_C>=binom(A,L)>=2^L (if good masks exist, there are at least two positive rows). Each rounded term has effective-coordinate error <=(4B)^q mu_C/mu_E, and none below |E|. Also mu_C/(T w_(C_E))<=mu_C/A! as before.

The record bound K_records<=(100m)^(10m) still holds: the partition expansion is unchanged except for exclusions, and for each label there are at most m^2 detachment pairs, 2^m subsets S, and m refinement steps per debt, in addition to the spread terms. Now 4B<=1.6*10^10 m^4<=(100m)^6, gamma^(-1)<=(100m)^(3m). Thus log_2(K_records (4B)^q/gamma)<=19m log_2(100m)<=1900m^2<L. The integer residual in effective U_E times H_(s,1) has nonnegative coefficients by the reserve; integrality follows from the original cut coefficients, the exact integral treatment of bad terms (including the transported good debts), the integer rounded terms and the unit-triangular cap-one basis. All exact bad-sector words have cap <=A as well (m+1<=A). Specialize x=y=t and restore the initial t. This completes the proof at the original normalization.

## Reproduction and remaining scope

Run python3 sims/EndpointZeroCluster73.py --max-rows 8. This imports the standalone interior-zero checker and independently reconstructs the grouped bad-mask polynomial, integer shift-transport telescopes and donor budgets, the reversed-factor debt labels, good-only decorated tilings and their recurrence, the sharper endpoint/core scalar, effective-coordinate identities and actual integer carry. Local replay passed 82 equal/unequal large-scale profiles through eight rows (including one positive row with all others zero), seven actual integer carries at diagnostic L=6000, and the small literal weak-map comparisons. These are diagnostics, not an all-profile finite census.

This closes the zero/long scale-separated sector for arbitrary endpoint and interior zero clusters. The large constant is deliberately conservative. Arbitrary positive short clusters, the dense comparable regime at small lengths, and the general repaired ribbon conjecture remain open.
