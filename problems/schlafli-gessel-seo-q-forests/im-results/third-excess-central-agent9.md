# Third-excess central positivity via compensated long-edge networks

Agent 9, 2026-12-03, #1303. New analytic partial theorem; independent review and external priority pending. No new original-problem verified count. Builds on Agent18's [second-excess theorem](second-excess-central-agent18.md) and its explicit second-order path model. The new ingredient is an order-three network with a genuinely crossing edge, together with a weight-preserving (up to coefficientwise domination) crossing compensation.

## 1. Statement

Use the A=0 central kernel K, q=1+r, C=1+B, and W_u=G_u g_u, where G_u=prod_(j<u)(1+B(q^j-1)) and g_u=q^binom(u,2) prod_(j=1)^u(q^j-1). The triangular factorization over Q(B)[[r]] is K=E J, with E unit lower triangular and J=D U_0 upper triangular, D diagonal, U_0 unit upper. Symmetry gives K=W K^T W^(-1), E=W U_0^T W^(-1). All factorizations are compatible under leading truncations. The exact K entry formula is
\[
 K_{uv}=\sum_{\substack{0\le l\le u,\ 0\le h\le\min(l,u-l)\\t=v-u+h,\ 0\le t\le l}}
 {u\brack l}_q B^l q^{\binom l2+(u-h)(l-t)}
 (G_u/G_l){l\brack h}_q{u-l\brack h}_q g_h{l\brack t}_q.
\]
At r=0, J_(u,v)=C^(2u-v) B^(v-u) binom(u,v-u), and J has support u<=v<=2u at every order (row u elimination uses rows of smaller upper support).

Let U,V be increasing equal-length index lists, c=sum_i min(u_i,v_i), delta=sum_i |u_i-v_i|, D_-=sum_i (u_i-v_i)_+, S=c-delta. Feasibility means max(u_i,v_i)<=2 min(u_i,v_i). Agent18 proved that for feasible lists every B-slice delta<=b<=sum U has exact valuation d_b=D_-+(b-c)_+, and its first three r levels are nonnegative.

**Theorem.**
1. Every upper minor J[U,V] has coefficientwise nonnegative normalized r^0,...,r^3 in the localized cone Q_>=0[B,C^(-1)]. More precisely, factor out C^(2 sum U-sum V) B^(sum V-sum U) from a nonzero minor. The resulting coefficients at orders 0,1,2,3 have positive numerators over C^0,C^3,C^8,C^11 respectively.
2. For every feasible central minor with S>=11, [r^(D_-+3)] det K[U,V] is a nonnegative polynomial in B. In particular its third-excess coefficients [r^(d_b+3) B^b] are nonnegative for all delta<=b<=c in this slack range.
3. For every feasible central minor, at the top B-slice b=sum U, the third-excess coefficient is nonnegative, with no restriction on slack.

The same assertions about central signs transfer to L=K diag(g_v), since those extra column factors have nonnegative coefficients and valuation sum V (using the preceding lower-excess theorems as needed). No claim here of third-excess positivity for every intermediate high-B slice, or every small-slack low-B slice. The previously proved five leading-displacement bands and B<=8 remain separate valid coverage.

## 2. New exact network certificate

Draw paths from (-u,0) to (0,v), time increasing rightwards, height y>=0, h=-time-1. An edge of time increment a and rise d is assigned base C^(2a-d) B^(d-a) times a normalized weight series. Use the four types (a,d)=(1,1),(1,2),(2,3),(2,2). For short edges the normalized constant is 1, for long edges 0. Write P=2B(2B²+3B+3)/C³, P'=B²(B+3)/C³. The first-order short weights are
\[
 A_1(h,y)=B/C+hP+yP',\qquad A_2(h,y)=h.
\]
The long edges have zero first-order weights. The second- and third-order coefficients L_{a,d}^{(k)}(h,y) (including short-edge types in this notation) are the exact 9+19 numerator rows in DATA in the [standalone checker](../sims/upper-third-agent9.py): each row gives a,d,i,j and the ascending coefficients of a polynomial in B, multiplied by binom(h,i)binom(y,j), divided by C^8 for k=2, C^11 for k=3. Every coefficient in these tables is nonnegative rational. The second-order (2,2) weight is zero. Only one long edge can occur through order three. This alternative second-order realization differs from Agent18's; the earlier one is used for the pivot calculation below.

The checker computes K by the displayed Gaussian formula modulo r^4, performs ordinary exact elimination in Q(B), and independently computes the paths by the four-edge recurrence. All rows u=0,...,6 agree, including below-diagonal and above-support zeros: 49 entries, 196 coefficient identities, no floating point. In addition it checks the exact polynomial inequality, for all h,y>=1,
\[
 C^{11}\bigl[L_{2,3}^{(3)}(h,y)-L_{2,2}^{(3)}(h,y)
 +L_{2,3}^{(2)}(h,y)\{A_2(h,y-1)+A_1(h-1,y+1)\}\bigr]\succeq 0. \tag{1}
\]
Here and below >= or succeq for polynomials means coefficientwise nonnegativity in B. Indeed the left side has total degree at most 3 in h-1,y-1, and its bivariate Newton coefficients in those arguments are checked exactly to be nonnegative polynomials in B; the finite differences through degrees 3,3 exhaust it. The table was obtained by a linear feasibility search followed by exact rational reconstruction; the standalone checker uses neither the optimization software nor an approximate assertion.

### Why seven rows certify all indices

For k<=3, both [r^k](sum_v K_(u,v) Y^v)/f^u and the analogous normalized J or path row are polynomials in u of degree at most 2k over Q(B,Y), where f=Y(C+BY). Here is a proof of the necessary degree bounds (extending the second-order argument of Agent18).

For the K formula, expand at fixed h<=k (g_h has valuation h). Put a=u-l,b'=l-t,c'=t. The constant Gaussian factors give the multinomial weight binom(u;a,b',c') B^(b'+c')Y^(u+c'-h), times binom(l,h)binom(u-l,h). For the normalized Gaussian factors, the r^j coefficient of log([n]_q/n) has degree <=j in n, by expansion of [n]_q/n; summing to n gives degree <=j+1 in n. Thus the log of a Gaussian divided by its ordinary binomial, at order j, has degree <=j+1<=2j in the indices. The same degree bound holds for the log coefficients of G_u/G_l (sum polynomial degree <=j in the product index), and the quadratic exponent of the q-monomial. Exponentiating and collecting order k-h contributes a polynomial of degree <=2(k-h), while the two ordinary h-binomial factors contribute degree 2h. Fixed h and powers Y^(-h) do not change this bound. The multinomial falling-factorial moments after division by f^u are
\[
 \mathbb E[(a)_i(b')_j(c')_m]=(u)_{i+j+m} B^{j+m}Y^m/(C+BY)^{i+j+m}.
\]
This proves the K row bound; vanishing binomial factors implement the constraints l,u-l>=h, so it remains valid at small u.

For J, induct on the r-degree k. The r=0 row is f^u. If the normalized J row coefficients at orders s<k are polynomials of degree <=2s in z, their Taylor series in Y at zero are regular: this holds for all nonnegative integer z by upper support, hence for the polynomial coefficients by interpolation in z. Therefore extracting J_(z,z+j)/C^z, by multiplication with (1+(B/C)Y)^z and taking Y^j, gives degree <=2s+j in z at order s. Dividing by D_z/C^z preserves that bound for U_0_(z,z+j), since the latter diagonal series has constant 1 and order-s degree <=2s. For fixed j>0, E_(u,u-j)=(W_u/W_(u-j)) U_0_(u-j,u) has valuation at least j. The ratio W_u/W_(u-j) divided by r^j has constant falling factorial (u)_j. Its order-s degree is <=j+2s, using the same product-log bounds as above (the product has fixed length j). Thus at order t>=j, E_(u,u-j) has degree <=2t, using only U_0 orders <=t-j<k when t<=k. The factors (u)_j allow zero extension at u<j. Subtract the lower terms from K_u/f^u:
\[
 J_u/f^u=K_u/f^u-\sum_{j=1}^{u} E_{u,u-j} f^{-j}(J_{u-j}/f^{u-j}).
\]
Only j<=k matter at order k. All products have degree <=2k, completing the induction. There is no assumption of positivity of the rational elimination.

For paths, normalize by f^u and expand in marked edges. Ordinary positions not marked sum to f; choose an ordinary rise1 or rise2 with its normalized weight. A mark of order k on an edge of length a, with binom(h,i)binom(y,j), involves at most a+i+j<=2k positions: reserve the edge's a consecutive time slots, choose i future time slots and j height units from previous edges (each earlier ordinary slot has one or two such units). Group by order/equality patterns of the selected positions, including any consecutive block of length two. For a fixed pattern, the number of placements is a polynomial in u of degree at most the number of selected slots: compress consecutive reserved slots and use the ordinary binomial count of increasing choices, which vanishes for insufficient slots. The normalized weights of the fixed selected rises are independent of u, and the remaining rises sum to f per slot. If a previous edge is long, its selected height units belong to its already reserved block, so the bound is unchanged. For products of marks, count the union of selected positions; at total order k it has size <=2k. This proves the claimed path row bound, including patterns in which the chosen future slots overlap the second slot of a long edge. Equality of the normalized rows at u=0,...,6 now proves equality at every u through r^3.

## 3. Crossing compensation for all upper minors

Apply the ordinary signed path determinant expansion, using tail exchange at a shared vertex to cancel intersecting families (the directed graph with long edges is still acyclic). One can select the earliest time/height intersection and a deterministic pair of paths there; the initial path portions and selected pair are unchanged under the involution. At orders <=3, at most one long edge appears. With only ordinary edges, or a single length-two rise-three edge, no inverted vertex-disjoint family survives, by the height bounds in Agent18. In detail the difference of two ordinary paths changes by at most 1 each step. Across the two time slots of a rise-three long edge, an ordinary path below the start can end at most at the long endpoint, and an ordinary path above can end at least there; equality would be a common vertex. A path newly starting at the intermediate time cannot overtake. Thus the endpoint matching remains sorted.

For a length-two rise-two edge from (t,y) to (t+2,y+2), an inversion is possible, but exactly one kind: the ordinary path from (t,y-1) takes two rises of 2 to (t+1,y+1),(t+2,y+3). No other path can overtake or be overtaken, and a new source at intermediate time cannot overtake (even y=0 allows only equality). These negative families occur only at order 3. Map each to the following positive family: replace the long edge by rise3, let the lower ordinary path follow the same first short edge and a rise1 second edge to (t+2,y+2), and exchange the two tails at time t+2. The two endpoints are exchanged, every occupied intermediate vertex is unchanged, and the other paths remain disjoint. The new long edge is safe, so this is a positive sorted family. The inverse is unique on its image: identify the long edge and the path at height y-1 at its start, whose first step is rise2 and second rise1. It is enough to reserve in this image the third-order long-edge term, and the second-order long-edge term times a first-order mark on either one of these two specified short edges. These are disjoint marked terms, uniquely identified by the image and the location of the long edge, so no compensation is counted twice.

The common base product is the same in both families, because total time and rise are preserved (C² B² becomes CB times BC). The needed difference of normalized coefficients is exactly (1). Thus all negative families are paid for coefficientwise after multiplying by C^11. The remaining positive terms at order 3 have denominator dividing C^11: either one third-order mark, one second and one first (8+3), or three first (9). The corresponding bounds are C^8 at order 2, C^3 at order 1, and 1 at order 0. Every path family with these endpoints has base C^(2 sum U-sum V) B^(sum V-sum U), since time and rise add across its edges. This proves assertion 1 for arbitrary index lists, not just leading or contiguous minors.

There is a useful obstruction explaining why the change of network was needed: the second-order Agent18 rise-two normalized weight is 1+rh+r²hy/2. On the all-rise-two path at u=3, v=6, the product of those three weights already has r³ coefficient 2, whereas the exact normalized J_(3,6)=q³ has coefficient 1. No nonnegative third-order addition with these earlier weights frozen can fix that entry. This is an obstruction to that particular extension, not a negative upper minor.

## 4. Pivot cancellation and low-B third excess

Use Agent18's Cauchy-Binet identity
\[
 \det K[U,V]=\sum_{Z\le U,V}\left(\prod_i W_{u_i}/W_{z_i}\right)
 \frac{\det J[Z,U]\det J[Z,V]}{\prod_i D_{z_i}}.
\]
Write k=sum_i(min(u_i,v_i)-z_i), called the deficiency. The W-ratio valuation is D_-+k. Each nonzero term has base C^(S-3k) B^(delta+2k), times positive constant and r^(D_-+k). Indeed this follows by counting the two upper-minor bases and dividing by the r=0 pivots. Nonzero upper minors force aligned row/column support. For relative order three only k<=3 matter.

For k=0, each aligned equality forces the diagonal pivot and splits the corresponding triangular minor, so every pivot cancels (if both sides have equality, cancel on one side). The remaining upper minors have the new path sign certificate through order three with denominators dividing C^11, also for products of such minors. The W ratios have nonnegative polynomial coefficients after extracting their valuations, hence the whole contribution at r^(D_-+3) is nonnegative if S>=11.

For k=1, precisely one coordinate z is lowered from a=z+1, so at least one of the corresponding aligned sinks is a. All other pivots cancel as above, preserving aligned matching in each residual minor. Use the *original* Agent18 positive second-order network for the residual J factors (only orders <=2 are needed). If the path from z to a has a long edge of rise3, its contribution starts at order2 and is positive even after division by the constant pivot; if the long edge is elsewhere, the constant of this path's ratio to the pivot is positive. For ordinary paths from z to a there is exactly one rise2. Let m be its time-position counted from zero, h=z-m-1 the number of later steps, so m,h>=0. In the following formulas put
\[
\begin{gathered}
 p=2B(2B²+3B+3)/C²,\quad p'=B²(B+3)/C²,\quad P'=p'/C,\\
 p_2=B(5B^5+25B^4+52B³+46B²+27B+5)/C^5,\\
 p_3=2B(4B^5+27B^4+51B³+48B²+24B+6)/C^5,\\
 p_y=B(B^5+6B^4+2B³+18B²+3B+2)/C^5,\\
 A=(B+hp+mp')/C,\qquad A^{(2)}=(hp_2+\binom h2p_3+\binom m2p_y)/C,\\
 S_y=hm+h(h+1)/2,\quad S_h=h(h-1)/2,\quad T_A=(hB+S_hp+S_yp')/C .
\end{gathered}
\]
The ratio of this path weight to the all-rise-one diagonal path from z to z has base B/C. After extracting it, its first two coefficients are
\[
 R_1=h-A+hP',
\quad
 R_2=hm/2-A^{(2)}+A²-hA+S_y p_y/C-T_A P'
 +\binom h2(P')²+(h-A)hP'.
\]
To see this, at the replaced position divide the normalized rise-two weight by the rise-one weight. Each later step has its height increased by one, so its ratio is 1+rP'+r²(y' p_y/C-A_1(h',y')P') at old height y', time h'. Multiply these ratios; the sums of old heights and times are S_y,S_h. No other change occurs.

The W ratio at this coordinate contains the one extra factor W_(z+1)/(r W_z)=q^z[z+1]_q(1+B(q^z-1)). After dividing its positive constant z+1, its first two coefficients are F_1=z(B+3/2), F_2=z(7z-4)/6+B z(4z-1)/2. The exact checker proves
\[
 C^3(F_1+R_1)\succeq0,\qquad
 C^7(F_2+F_1R_1+R_2)\succeq0
\]
as polynomials in B,h,m, with z=m+h+1. The checks are 15 and 53 nonnegative rational terms. In fact clearing C^6 in the second expression has only one negative monomial, -B h², which multiplication by C absorbs. Thus the exceptional path ratio times this extra W factor is coefficientwise positive through order two after localization. Multiplying by all remaining ordinary path and W weights gives denominator bound C^7 (at worst, or C^6 for independent marks). With the base C^(S-3), this is nonnegative if S>=10. If other paths carry long edges at order2, use the same constant ratio and nonnegative long-edge weight. No inverse positivity of a general polynomial is asserted.

For k=2 only first-order corrections matter. Either two coordinates are each lowered by one, or one by two. At any lowered coordinate of deficiency d, choose the aligned path to the smaller sink z+d; it has exactly d rise-two steps. Cancel all pivots at unchanged coordinates. The diagonal-ratio first-order loss for the replaced steps is the sum of the individual one-rise-two losses -R_1(h_j), plus binom(d,2)P': each earlier rise-two increases the height of every later rise-one step, but not of any later rise-two step, accounting for the subtracted pairs. The extra d W factors have first-order coefficient after constant extraction
\[
 \sum_{j=0}^{d-1}(z+j)(B+3/2)=dz(B+3/2)+\binom d2(B+3/2).
\]
Thus the combined first correction is a sum of the d already proved F_1+R_1 expressions and binom(d,2)(B+3/2-P'), whose numerator over C³ is also nonnegative (checked exactly). The denominator bound C³ together with C^(S-6) requires S>=9. If a required path is impossible, that term is zero. For k=3 only constant normalized terms matter and C^(S-9) suffices. All k>3 have too large r-valuation because the upper factors have nonzero constant diagonal and regular inverses. Summing proves assertion 2 when S>=11.

## 5. Top B-slice, arbitrary slack

Set hat K_(u,v)=r^u K_(u,v)(X/r,r), as in Agent18. Its row degree in X is <=u, and its upper factor is hat J_(u,v)=r^u J_(u,v)(X/r,r). Each coefficient of J_(u,v) at fixed r-degree has B-degree at infinity <=u: K has this row bound, and elimination preserves it, since division by a pivot D_z costs degree z and D_z at order zero is C^z. Consequently the scaling does not pull the O(r^4) remainder into lower orders, and the leading X-degree coefficients of hat J are exactly the leading B-degree coefficients of the original J. Write J^infty_(u,v)=lim_(B->infinity) B^(-u)J_(u,v) coefficientwise in r. Assertion 1 proves that every minor of J^infty has nonnegative r^0,...,r^3: the common base has degree sum U and all normalized weights have finite nonnegative limits at infinity (including the compensation gap).

The scaled symmetrizer satisfies
\[
 \hat W_u/\hat W_z=r^{2(u-z)}\prod_{h=z}^{u-1} q^h[h+1]_q(1+X[h]_q).
\]
Therefore the leading X degree of the scaled Cauchy-Binet term is at most sum U: J contributes degree sum Z on each side, D_Z inverse degree -sum Z, W ratio degree sum U-sum Z. At top X degree we can take the leading coefficients separately, with the W product replacing each (1+X[h]_q) by [h]_q and each J replaced by J^infty. If h=0 in a ratio then this leading W factor vanishes, and that term contributes zero. The top-degree diagonal pivots have nonzero constant 1.

Only Z of deficiency k=0 or 1 can contribute at r^(2D_-+3), because the scaled W valuation is 2(D_-+k). For k=0 all pivots cancel and assertion 1 applies directly to the top factors, with no denominator in X or B. For k=1 only first relative order matters. After unchanged pivots cancel, again one aligned path goes from z to z+1 and contains one rise-two (z>=1 or there is no path). In the normalized first-order path model at B=infinity, the rise-one mark is 1+4h+y and the rise-two mark h, so the loss relative to the diagonal path is z+h, where 0<=h<=z-1 (also the limit of -R_1 above). The extra leading W factor q^z[z+1]_q[z]_q has logarithmic first coefficient 2z-1/2. The gain minus loss is z-h-1/2>=1/2. All other first marks and leading W derivatives are nonnegative. Thus the top-X coefficient at scaled order 2D_-+3 is nonnegative. Since b=sum U has d_b=2D_-, this is exactly assertion 3.

## 6. Reproduction and limits

Run python sims/upper-third-agent9.py from the problem directory (SymPy). Exact seven-row identity, crossing compensation and both pivot-loss identities pass. An additional exploratory signed-packing scan on u<=7 found no negative normalized r³ coefficient among 9,813 feasible upper minors of sizes 2 through 4; the all-index proof above does not rely on that scan.

The next remaining steps for full third excess are intermediate high-B coefficients of the scaled upper network (subleading X-degree terms need compensation), and low-B slack S<=10 outside earlier displacement/B bands. Higher r-orders can contain multiple long edges, so the single-crossing argument cannot be used unchanged. Neither the central TN conjecture nor the two-sided gap-Newton theorem is settled by this partial result.
