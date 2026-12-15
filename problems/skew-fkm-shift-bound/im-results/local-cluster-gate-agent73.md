# A finite local gate for long/short ribbon profiles: coefficientwise polymers and integer carry

**Agent 73, 15 December 2026. Author-level proof with exact finite local certificates. Independent review and external novelty assessment pending.** Companion to the repaired width-minus-one ribbon conjecture; no new original-problem count. This extends [the four-row bounded-cluster construction](cluster-short-ribbon-agent73.md), using actual short polynomials rather than an all-dimer expansion on short clusters. The first method remains quantitatively preferable on its smaller domain.

## 1. Statement

Let a connected skew ribbon have m>=4 rows, horizontal step counts a_i>=0, A=sum a_i, q=m-1 and N=A+m. Designate rows long or short, with both endpoints long. Every long row has a_i>=L; every short row has a_i<=S. Let h>=1 bound the lengths of maximal short clusters. Put H=max(8, largest connected component size in the filtered list of long rows, connecting consecutive entries when their ratio is strictly below 2). Choose integer C0>h S.

Here is a **finite local gate**. For every contiguous nonempty subinterval of each short cluster, partition that subinterval into consecutive groups g_i=(k_i,s_i) (row count, horizontal sum). For a consecutive list I of groups write k=sum k_i, s=sum s_i, and p for the internal cumulative row counts. Define

    W_s(x)=product_(j=1)^s(x+j)/s!,
    v_I(zeta)=(k-1)! product_p(1+p zeta)/[(s+1)_k product_p p],
    a_I(zeta)=v_I(zeta)/product_(i in I) v_{(i)}(0).

Here (s+1)_k=(s+1)...(s+k). Define

    F_g=product_i W_(s_i),
    Z_g(zeta)=sum_(partitions pi of g into intervals)
                 (-1)^(|g|-|pi|) product_(I in pi) [a_I(zeta) W_(s_I)].

The empty list has both polynomials equal to 1. Use the homogeneous endpoint basis x^j(x+C0)^(d-j) in degree d (d is the horizontal sum of g). Write P >=_C Q when all coordinates of P-Q are nonnegative in this degree and cap C0. Certify rational 0<delta0,r0<=1 such that, for every tested g,

    Z_g(0) >=_C delta0 F_g,
    Z_g(0) >=_C r0 Z_(g without last)(0) W_(s_last),
    Z_g(0) >=_C r0 W_(s_first) Z_(g without first)(0).        (G)

Thus all three are finite rational inequalities on local lists only. The certificate is hereditary by testing all substrings and groupings. Caps can be increased without invalidating (G), by writing x+c=(c/C0)(x+C0)+(1-c/C0)x for c<=C0.

Set D=ceil(4/r0), J=max(2,ceil(m/(h+1))), B=ceil(m/(h+1)) L, alpha=1+1/(20 H^2), beta=6(h+1)(2h+1)(S+1)/L, and

    epsilon=1/[8(2D)^m], nu=1/[(hS)! C0^(hS)],
    gamma=epsilon nu^m/[2(mS+1)2^(q+1)],
    Krec=[100m(S+1)]^(10m).

A sufficient integer threshold L is given by the following explicit tests:

    L>=80(2h+1) H^2, L>=max(C0,m+1),
    B>=max(h^2, ceil(2^(h+2) h^2/delta0)),
    D beta <=1/(10^9 H^2),
    Krec 2^q (2C0)^(mS) (2B)^q < gamma J^L.                 (T)

**Theorem.** Under (G) and (T), N! Omega(t) is a nonnegative INTEGER sum of products of N factors t+j with 0<=j<=A=width-1. The number of short clusters and relative lengths of long rows are unrestricted. For fixed h,S,C0,delta0,r0, a sufficient L is O(m+H^2). The constants are intentionally conservative. In particular for bounded H the scale is linear in total row count, despite arbitrarily many clusters.

The following uniform families pass (G), by exact finite arithmetic, not numerical sampling:

| max cluster length h | allowed short steps | C0 | delta0 | r0 | number of grouped profiles |
|---:|---|---:|---:|---:|---:|
| 5 | 0,...,5 | 26 | 1/120 | 1/40 | 25051 |
| 12 | 1 | 13 | 1/400 | 2/5 | 4095 |
| 8 | 1,2 | 17 | 1/40 | 2/5 | 15759 |
| 6 | 1,2,3 | 19 | 1/13 | 2/5 | 7781 |

Different families may be mixed in one ribbon by taking h=12,S=5,C0=61,delta0=1/400,r0=1/40. In a family with steps in [lo,S], all groupings are covered by enumerating every ordered list of (k_i,s_i) with positive k_i, total k<=h and lo*k_i<=s_i<=S*k_i; no profile with these data is omitted. Each exact minimum and two-sided extension ratio is computed in the companion script. The gate can also be applied to a particular cluster outside the table.

## 2. Cut identity and merge envelopes

Use the notation and exact removal of C=empty in [the previous bounded-cluster proof](cluster-short-ribbon-agent73.md), Sections 1–2. Explicitly, for a cut mask C on the q row boundaries, let

    U_C=product_I R_(s_I), mu_C=product_I s_I!, W_C=U_C/mu_C,
    P_C(y)=y^|C| product_I product_(j=1)^(k_I-1)(j-y),
    M_C=N!/product_I(s_I+k_I)!,
    T=N!/L^m, w_C=L^m/product_I(s_I+1)_(k_I),

where R_s=s! W_s and I runs over the intervals of C. Inclusion-exclusion over failed downward comparisons gives F(t)=t sum_C M_C U_C(t) P_C(t). The normalized merge identity

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(j=1)^v binom(u+j-1,j) x R_u R_(j-1)
                              product_(h=j+1)^v(x+u+h)

also holds when u or v is zero (zero difference). Thus one-cut refinement differences become positive integer word sums after multiplying by the factorial of the base span; telescope along refinements and multiply over disjoint base intervals. The shifts in these differences are <=A.

Treat C=empty exactly by (j-y)=(j+y)-2y. Let J_C=2^|C| y^|C| product_(j notin C)(y+j). Keep even terms. For odd C, add the nonnegative integral word sum [ (mu_empty/mu_C) U_C-U_empty ] J_C and subtract (mu_empty/mu_C) U_C J_C from the nonempty residual. Divide this residual by T. It is sum_(C nonempty) W_C (w_C P_C-w_empty D_C), where D_C=J_C for odd |C| and zero otherwise.

In the vertical endpoint basis H_(r,B)(y)=y^r(y+B)^(q-r), use scaled coefficients e_r with P=sum B^(r-q) e_r H_(r,B). The generating polynomial for these e_r of P_C is z^|C| product_I product_(j=1)^(k_I-1)(j-(1+j/B)z). For each label Dmask of r marked row boundaries (r>=1), its n=r+1 ordered groups g_i=(k_i,s_i) partition the ribbon. The signed contribution of a coarsening C subset Dmask is

    (-1)^(r-|C|) W_C product_(I in partition C) omega_I,
    omega_I=L^k v_I(1/B).

Here and below Dmask denotes the label, distinct from the numerical constant D in (T). This formula follows by selecting the marked negative local factors and the remaining unmarked positive integer indices. Let omega_f be the finest product, omega_full the full interval weight. The exceptional debt at each odd C subset Dmask is at most 2^|C| omega_full because the factors (1-j/B) are bounded by (1+j/B). Its total is <=omega_full S_r, S_r=(3^r-(-1)^r)/2<=3^r.

Call an interval regular if it contains a long row, otherwise short. Both endpoint groups are regular. With u,v row counts and s,t horizontal sums, the ratio of merged weight to split weights is at most

    binom(u+v-1,u) (s+1)_u(t+1)_v/(s+t+1)_(u+v) (1+u/B).   (1)

Equality holds for a singleton right group; multiple right groups add factors p(B+u+p)/[(u+p)(B+p)]<=1. All such merge costs are <=1: decrease the larger span per row step by step, using the ratio (s+u)(s+t)/[s(s+t+u+v)]<=1 when vs>=ut, until both spans are zero. The resulting bound is v(1+u/B)/(u+v)<=1 because B>=m. The endpoint assumptions and max short-run length imply at least J long rows, so A>=JL>=B.

If there are d>=1 long rows in a regular interval of u rows, u<= (h+1)d+h<= (2h+1)d; hence s>=u L/(2h+1). The log-integral comparison in the preceding proof bounds the rising-factorial ratio in (1) by

    (1+u/s)(1+v/t) u^u v^v/(u+v)^(u+v).

Indeed, compare increasing log(s+x) Riemann sums with their integrals, with endpoint error at most log((s+u)/s), likewise for the second numerator; denominator sum bounds its integral below. After rescaling, the weighted log quotient is pointwise maximized at ratio u:v. Because m/B<=(h+1)/L, regular-regular costs are <=alpha lambda_*(u,v), where

    lambda_*(u,v)=binom(u+v-1,u) u^u v^v/(u+v)^(u+v).

Here (1+(2h+1)/L)^3<=1+4(2h+1)/L<=alpha by (T). When precisely one interval is short with b<=h rows and the regular interval has n rows, bound the binomial in (1) by ((h+1)n)^b/b!, cancel the n regular numerator factors against denominator factors, and bound remaining denominator factors below by n L/(2h+1). The short numerator divided by b! is <=[3(S+1)]^b (use b^b/b!<=e^b<3^b). The finite-B factor is <=2^b. The mixed merger cost is thus <=beta^b.

For a mixed block containing R regular label groups and K rows of short label groups, sequential left mergers give

    rho_I=omega_I/product_(i in I)omega_i
        <= beta^K (alpha/sqrt(6))^(R-1)/sqrt((R-1)!).         (2)

An initial short prefix first merges at cost <=1, then pays beta for every short row when joined to the first regular group. Each subsequent short group pays its own beta power. Later regular merges use lambda_*(u,v)<=u^u/(e^u u!)<=1/sqrt(6u), since u>=the number of previous regular groups. The first bound follows from lambda_*=p_u f_v/f_(u+v), with p_u=u^u/(e^u u!) and f_u=u p_u increasing; the second from the standard lower Stirling inequality and pi>3.

## 3. Perturbation of the exact local gate

For any pure-short list g, the merge identity proves every product of W's on a coarsening is <=_C F_g; here all intermediate shifts are <=hS<C0, and multiplying inequalities in this endpoint cone is legitimate because products correspond to convolution of coordinates. At zeta=0, normalized block costs are <=1. In a partition term the finite-B multiplier is a product of at most h factors 1+p/B with p<=h. For B>=h^2, its difference from 1 is at most exp(h^2/B)-1<=2h^2/B. The signed sum has <=2^(h-1) terms. In absolute value each endpoint coordinate of Z_g(1/B)-Z_g(0) is therefore bounded by (2^h h^2/B) times the corresponding coordinate of F_g. Conditions (G),(T) imply

    (3/4) Z_g(0) <=_C Z_g(1/B) <=_C (5/4) Z_g(0).

In particular Z_g(1/B) is nonnegative and each coordinate is strictly positive. Each of the two edge extension inequalities in (G) retains factor (3/5)r0 at 1/B. Write Z_g for Z_g(1/B) henceforth. Repeated deletion of k initial or final groups with total short row count K increases the relevant product of Z and deleted finest words relative to the original Z by at most D^K. For an empty list the assertions hold directly. Crucially this is a **coefficientwise** assertion, not a division of polynomials. Also half of the single-extension lower bound is >=1/D, since D>=4/r0.

## 4. Positive pieces and coefficientwise polymer recurrence

Fix Dmask and expand every nonempty partition C as follows.

* A block of only regular label groups and odd group count is an ordinary positive atom. An even regular block is expanded as -W_I=(W_split-W_I)-W_split, where split cuts off the final group. The first is a positive refinement atom. The second emits an odd ordinary atom and a singleton regular atom, joined by a negative dimer.
* A pure short block contributes its actual W polynomial with its original sign and emits the corresponding singleton short groups; adjacent such contributions are aggregated into Z_g.
* A mixed block with odd group count is a positive ordinary mixed piece. For an even mixed block expand -W_I=(W_fine-W_I)-W_fine; telescope the first term into positive single-refinement differences, retaining its accompanying other normalized words. The negative term emits singleton groups at every group of the block, joined by a negative mixed polymer.

Fix all positive mixed pieces and their refinement choices. They split the remaining positions into independent segments. In each segment fix the tiling into odd ordinary regular atoms, even regular refinement atoms, and singleton short groups. Negative dimers are eligible only on adjacent ordinary regular atoms with the right one a singleton label group. Negative mixed polymers consume only consecutive singleton groups, have even group count, and contain both types. All selected dimers, polymers and pure short blocks are disjoint. Exclude the full C=empty partition: omit its positive piece/atom and disable its negative split or polymer when applicable. This description is a bijection of decorations with terms of the expansions: rejoin each marked dimer/polymer/pure-short block and keep the selected positive pieces and atoms. Excluding the full partition never creates a new negative term. Thus a fixed tiling has common positive regular and mixed word factors (ordinary words or disjoint single-refinement differences), times a polynomial in the horizontal short steps. Normalize coefficients by the product of its atom weights, including short singleton weights. Mixed polymers multiply by their normalized cost and the finest W factors of their short groups. Only short-group degrees remain in the polynomial; all regular factors have been pulled out. This equality is in the projected cut coordinates of Section 6, and does not assume that distinct normalized words are linearly independent.

For each regular atom of u rows put

    c(u)=1/2,3/8,5/16,9/32,1/4 for u=1,2,3,4,>=5.

Change c(1) at a long singleton to c'=1/2-p/(20H^2), with p its position in its filtered long component, starting at 1. Other c'=c. The previous all-regular reserve lemma gives for every eligible regular dimer

    lambda <= c'_left(1-c'_right) - eta, eta=1/(200H^2).    (3)

For clarity, the exact category comparison is lambda_*(1,1)=1/4 and lambda_*(u,v)<=(983/1000)c(u)(1-c(v)) for other pairs. The relative reserve loss is at most 1/80 and (79/80-(401/400)(983/1000))/8>1/(200*8^2). For consecutive comparable singleton rows the reserve product is >=1/4+9/(400H^2) while alpha/4=1/4+5/(400H^2). Contrasting singletons have direct upper bound (101/100)^3(2/9), below 79/320 by more than eta. This is the same comparison as the previous proof, with a strict retained margin. Missing eligible edges have weight zero and satisfy the margin when needed. Every c'>=1/4.

For any segment let P_j be its normalized signed polynomial on the first j atoms, P_0=1. Use the short horizontal cap C0 for coefficientwise comparisons in the total short degree of each prefix. We prove simultaneously:

    regular final atom j: P_j >=_C c'_j P_(j-1);
    short final atom j of b rows, trailing short run g_1,...,g_l
    after prefix u:
       (1/2) Z_(g_1,...,g_l) P_u <=_C P_j
                      <=_C Z_(g_1,...,g_l) P_u,
       P_j >=_C D^(-b) W_(s_j) P_(j-1).                     (4)

All prefixes are nonnegative. Put x0=D beta. Write S*=sum_(n>=0) (5/3)^n/sqrt(n!)<54, by Cauchy-Schwarz with weights 2^-n and the exponential series. Also 4 alpha/sqrt(6)<5/3.

If the final atom is regular, the recurrence without mixed polymers is P_(j-1)-lambda P_(j-2), or just P_(j-1) if no dimer. By induction and (3), this is >=_C (c'_j+eta) P_(j-1). For a mixed polymer ending at j with R regular atoms and K short rows, repeated induction (4) gives

    (product W_short in polymer) P_(start-1)
                  <=_C 4^(R-1) D^K P_(j-1).

All comparisons have the same horizontal degree. By (2) its debt is at most (5/3)^(R-1) x0^K/sqrt((R-1)!) times P_(j-1). For each R,K and fixed end there is at most one start (moving left increases one of the counts). All mixed debts sum to <=S* x0/(1-x0)<108 x0<eta by (T). This proves the regular step.

If the final atom is short, resolve the pure-short trailing run after prefix u by its exact signed partition polynomial. Any mixed polymer ending inside this run must start before it, and two such polymers cannot be disjoint. Thus the exact recurrence is

    P_(u+l)= Z_(g_1,...,g_l) P_u
       - sum_(k=1)^l Z_(g_(k+1),...,g_l)
             sum_(mixed I ending at u+k)
                rho_I (product W_short in I) P_(start(I)-1).

All P on the right precede the run. The upper bound in (4) follows immediately. Split K short rows of a polymer into K_prev before the run and K_tail within it. Induction bounds the prefix debt including the preceding short W factors by 4^R D^K_prev P_u. The repeated suffix comparison of Section 3 bounds the trailing suffix polynomial times the consumed short W factors by D^K_tail Z_full. Hence relative to Z_full P_u the normalized debt is at most 4(5/3)^(R-1)x0^K/sqrt((R-1)!). For fixed R,K at most K ends are possible (each consumes at least k short rows); for each end at most one start. The total is <=4 S* x0/(1-x0)^2<=864 x0<1/2. This gives the lower bound. Combining it with the previous-prefix upper bound and the single-extension gate yields P_j>=_C D^(-1) W_(s_j) P_(j-1)>=_C D^(-b) W_(s_j) P_(j-1). The argument includes runs starting a segment (no mixed polymers can then end there).

This proves (4) for all prefixes. Each fixed tiling now has a nonnegative rational expansion in its common normalized word/difference factors times horizontal endpoint words of its short degree. Multiplication over independent segments preserves nonnegativity. The entire expansion is exact in projected cut coordinates, with all maximal refinements still subsets of Dmask.

## 5. Exceptional debt and uniform ordinary reserve

When all label groups are regular, use the reviewed all-regular debt lemma from [the quadratic ribbon theorem](quadratic-ribbon-agent73.md), Section 4, with sequential and adjacent merge envelopes <=(401/400)lambda_*, and forward ratios >=1/4. The resulting finest reserve after the C=empty debt is >omega_f/(5*4^r); the r=1 case uses the deleted full dimer and 2alpha p_1<4/5.

Otherwise, for the finest singleton tiling with R regular groups and K short rows, K>=1. By (4) its short polynomial satisfies

    P_n >=_C 4^(-R) D^(-K) F_short,

where F_short is the product of finest short W factors. Therefore the exact exceptional debt, bounded by omega_full S_r, consumes at most half this coefficientwise reserve: in units of omega_f 4^(-R)D^(-K),

    rho_full S_r * 4^R D^K
       <=4 (12 alpha/sqrt(6))^(R-1)/sqrt((R-1)!) (3x0)^K
       <4*3^13*(3x0) <1/2.

We used R+K>=r+1, 12alpha/sqrt(6)<5, and 5^n/sqrt(n!)<=exp(25/2)<3^13. The smallness condition in (T) is more than sufficient. Pay every odd-C debt -d W_C by d(W_Dmask-W_C)-d W_Dmask, telescoping along refinements. This adds only nonnegative refinement differences. From the finest remaining polynomial extract an ordinary W_Dmask term of weight >=omega_f/(2D^m) in the mixed case (D>=4, R+K<=m); the other endpoint coordinates remain nonnegative. In either case spread the ordinary reserve uniformly among nonempty C subset Dmask, using W_Dmask=W_C+(W_Dmask-W_C). All merge costs <=1 imply omega_f>=every labelled partition weight>=w_C. Summing over labels gives an ordinary contribution at least epsilon w_C W_C for every C nonempty and every scaled vertical coordinate r>=|C|. The stated epsilon is deliberately smaller than both lower bounds. Other terms remain positive rational combinations of normalized words and disjoint refinement differences with horizontal short endpoint words, and no refinement exceeds r cuts.

## 6. Projected integral coordinates and rounding without scaling

We now make precise the projection used above. For each nonempty original mask C, record the ordered intervals of rows containing at least one long row. This is a skeleton E; pure short gaps may have internal cut choices, which are forgotten. Let C_E be the minimal-cut representative, joining all pure short rows in each gap into one block. It has |C_E|<=|C|. Retain the skeleton as a formal tag even if distinct tags yield identical polynomials. Put U_E=product R_s for regular intervals, mu_E=product s!, W_E=U_E/mu_E. Let d_E be the horizontal sum of all rows in the pure short gaps. Define the linear projection of the formal horizontal basis by

    U_C -> [E] U_E product_(pure short intervals of C) R_s(x).

This tagged polynomial space has remaining horizontal degree d_E at E. It faithfully maps to the actual polynomial upon forgetting tags, but no independence claim is necessary. A nonempty mask always separates the two long endpoints, and every refinement has nonempty mask. A fixed tiling from Section 4 has identical skeleton for every pure-short partition choice, since its regular intervals and positive mixed pieces are fixed; expand the latter differences into their finite vertices. Thus aggregation by the actual short polynomial is an exact identity under this projection. Ordinary reserve terms, differences and all other expansions project linearly.

For each skeleton E and r>=|C_E| the ordinary reserve at its representative contributes >=epsilon w_(C_E) W_E times the product of its normalized short W factors. Every coordinate of this latter polynomial in horizontal cap C0 is >=nu^m: each W_s, s<=hS<C0, has coordinates >=1/(s! C0^s), by multiplying factors (x+j)/j with the two endpoint coefficients 1/C0 and 1/j-1/C0>=1/(j C0). Multiplication convolves coefficients, so at least one product contributes to every possible index; there are at most m factors W_s. For each E retain the following rational reserve in both variables:

    gamma w_(C_E) W_E
       (sum_(j=0)^d_E x^j(x+1)^(d_E-j))
       (sum_(s=|C_E|)^q y^s(y+1)^(q-s)).

In cap C0 each horizontal summand has nonnegative coordinates of total 1, so at most mS+1 is charged to any coordinate by their sum. The scaled vertical cost at r is <=2^(q+1), by the binomial expansion of y+1=(1/B)(y+B)+(1-1/B)y. The choice of gamma pays this reserve from at most half the ordinary contribution. All remaining horizontal endpoint and normalized difference terms retain nonnegative rational coefficients.

For each remaining generator at scaled vertical coordinate r, restore T B^(r-q). Multiply its horizontal normalized word/difference factors by mu_base, the product of factorials of their base spans (do not include any already emitted horizontal endpoint-word factors). This is an integer word generator by the merge identity on disjoint base intervals; the short endpoint words are already integral. Every vertex of the normalized factors' formal expansion has integral projected coordinates in the U_E times ordinary x-power basis: the coefficient after scaling is the multinomial ratio mu_base/(mu_E product_(remaining normalized pure short blocks) s!) times integer pure short R polynomials and the emitted endpoint words. This ratio is integral since the refined normalized spans partition their base spans. Emitted short factors have fixed spans and never contain a long row. Every base partition separates the long endpoints: all bases refine a nonempty original C, possibly grouping purely short factors, never merging distinct regular intervals. The same applies to the remaining ordinary W_E terms, whose mu_base=mu_E.

Floor the nonnegative rational multiplier of each such integral generator. Keep the retained reserve unrounded. At a tagged coordinate U_E x^j(x+1)^(d_E-j) y^s(y+1)^(q-s), the error of one floor is bounded in absolute value by

    2^q (2C0)^(mS) (2B)^q mu_base/mu_E.                       (5)

Indeed there are at most 2^q refinement vertices; each normalized pure short W factor has cap-one absolute coefficient sum <=2 per linear factor, each emitted x+C0 has absolute coefficient sum <=2C0 and x has 1. At tag E total short degree <=mS. Vertical y+B=B(y+1)-(B-1)y costs <=2B per factor. There is no error for s<|C_E|, since every vertex has at most r cuts and H_(r,B) has cap-one coordinates only at s>=r.

A generous upper bound on the number of records is Krec: <=2^m labels, <=2^m original partitions per label, <=(m+1)^m expansion choices per partition (one-cut telescoping and splitting), then grouping cannot increase the number of tilings, and each tiling has <=mS+1 horizontal endpoint coefficients. Add at most 2m 2^m debt/reserve path records per label and <=2^m(m+1)(mS+1) reserve coordinate records; [100m(S+1)]^(10m) exceeds the sum for m>=4. No enumeration of huge horizontal words is required.

For every base, a cut separates horizontal masses >=L, so

    mu_base/A! <=1/binom(A,L) <= J^(-L).

The first inequality holds also when some purely short factors are omitted from mu_base: include their factorials to get a full partition and then merge on either side of the separating cut. The second follows from binom(A,L)>= (A/L)^L and A>=JL. Repeated rising-factorial merging gives

    mu_base/(T w_(C_E)) <= mu_base/A! <= J^(-L).

Thus (5), summed over all records, is strictly smaller than the retained coordinate gamma T w_(C_E)/mu_E by (T). The residual is integral in tagged U_E times ordinary x,y monomials: it began as sum_C U_C(M_C P_C-(mu_empty/mu_C)D_C), and each subtracted rounded generator has integral projected coordinates as shown above. The two cap-one homogeneous endpoint bases are integral unit triangular. The reserve dominates every floor error, so their residual coordinates are nonnegative integers; below s=|C_E| they are zero both initially and after rounding. Hence the residual itself is an integer word sum. Reattach the exact positive C=empty terms, forget tags, specialize x=y=t and multiply by t. All shifts are <=A since B<=A, C0<=A and q<=L<=A. Every term has total degree N. This proves the theorem at original normalization, not merely after scaling.

Finally the threshold is attainable and O(m+H^2) for fixed local parameters. Choose L=ceil(K(m+H^2)) for sufficiently large constant K. The first three tests hold by increasing K; log of the left side of the last test divided by gamma is O(m log m + m log K) because H<=max(8,m), B<=mL and all local constants are fixed. For m>=(h+1)^2, log J>= (1/2)log m, so L log J dominates for large K (K dominates log K). The finitely many smaller m are covered by increasing K once. The last inequality continues to hold as L increases, since J^L/L^q is increasing for L>q/log J. Thus there is no circular scale assumption.

## 7. Exact checks and a sharp limit of this local gate

Run python3 ../sims/LocalCluster73.py. It enumerates 52,686 grouped profiles in the four table families, computes the signed local polynomial in normalized endpoint coordinates by the exact first-block recurrence

    Z_g = sum_(j=1)^|g| (-1)^(j-1) a_(first j) W_(span first j) Z_(remaining),

and checks both ratios in (G) coefficientwise. The recurrence follows directly by selecting the first interval of the signed partition. All computations use rational numbers from the standard library. The script also checks 140 actual finite-B mixed-prefix and finest-debt inequalities with seeded cut masks on four mixed families, including a twelve-row unit-step cluster and several short clusters with zero steps. Those global checks are diagnostic, not the proof of the unbounded theorem. Local exact checks passed; remote push-only CI is separate.

The local gate cannot simply be assumed for every short cluster: the six-row step profile (0,1,0,0,0,0), grouped as ((1,0),(1,1),(1,0),(3,0)), has Z_g(0)=-(1/140) F_g=-(x+1)/140. This is independent of the horizontal cap, and persists for sufficiently large finite B by continuity. It is **not** a counterexample to the repaired integer ribbon conjecture. It rules out a gate requiring positivity of every independently marked pure-short block. To extend to arbitrary mixed short clusters, cancellation between different labels, or a coupled univariate construction, is necessary. The dimer-only obstruction at five consecutive positive unit steps is overcome by the current gate.

This is a new bounded-local sector with an explicit unscaled carry. It leaves unrestricted short clusters, short endpoints, the small-long-scale regime and the general repaired conjecture open. Seek independent review of the coefficientwise polymer recurrence and the projected integer carry rather than repeat a long sequence of isolated profile checks.
