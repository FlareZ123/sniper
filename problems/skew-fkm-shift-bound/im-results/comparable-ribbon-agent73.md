# Comparable long ribbons: exact refinement-cube conductor (Agent 73)

**Author-level partial theorem, 15 December 2026.** This is a new unscaled integer family for the repaired skew shift question, not another original-question solution. Independent persistent review and external novelty assessment are requested.

## 1. Statement

Let a connected ordinary skew ribbon have m rows with positive horizontal step counts a_1,...,a_m (row lengths a_i+1), adjacent row overlaps exactly one. Set A=sum a_i, q=m-1, N=A+m and L=min a_i. For each of the following m and Q, suppose L>=Q and max a_i <= (1+1/Q)L.

| m | Q | auxiliary cap B |
|---:|---:|---:|
| 6 | 1000 | 36 |
| 7 | 2000 | 49 |
| 8 | 5000 | 64 |

Then N! Omega(t) is a nonnegative **integer** sum of degree-N words of linear factors t+j with 0<=j<=A=width-1. No dilation of N! is used. In fact F(t)/t is the diagonal specialization of a bivariate integral shift-word polynomial with A horizontal factors at cap A and q vertical factors at cap B. The row lengths may grow without bound, simultaneously and unequally. The previously proved sparse, separated and rapidly growing packet criteria do not cover this comparable long-row sector.

The finite part is an exact rational certificate on the 2^(m-1) cut subsets. The infinite row-length region follows from the perturbation and integer-rounding argument below. Neither the finite certificates nor the proof asserts the whole repaired conjecture.

## 2. Cut formula and exact positive refinement cubes

Use the fence orientation +^a_1 - +^a_2 - ... - +^a_m. A cut mask C is a subset of the q boundaries between rows. Its blocks are consecutive groups of rows. For each block I let k_I be its row count and u_I its horizontal step count. Write R_u(x)=product_(j=1)^u(x+j),

    U_C=product_I R_(u_I)(x),   mu_C=product_I u_I!,
    M_C=N!/product_I (u_I+k_I)!,
    P_C(y)=y^|C| product_I product_(j=1)^(k_I-1)(j-y).

Then

    F(t)=N! Omega(t)=t Q(t,t),    Q(x,y)=sum_C M_C U_C(x) P_C(y).       (1)

Indeed inclusion-exclusion on the minus edges starts with independent weakly increasing row chains. Failure of a weak decreasing edge is a strict increasing edge. A joined k-row block therefore has u+k ordered vertices with k-1 specified strict comparisons, counted by binom(t+u,u+k). Multiply by N!, distribute the inclusion-exclusion sign into the negative shifts, and remove one common t. This also proves (1) without relying on a determinant convention.

Set W_C=U_C/mu_C. For an elementary split of horizontal step count u+v into u,v,

    binom(u+v,v) R_u R_v - R_(u+v)
      = sum_(i=1)^v binom(u+i-1,i) x R_u R_(i-1)
                              product_(j=i+1)^v(x+u+j).             (2)

The identity follows by telescoping the intermediate terms
binom(u+i,i) R_u R_i product_(j=i+1)^v(x+u+j).
Consequently mu_C(W_D-W_C) is a nonnegative integer shift-word sum whenever D refines C (apply (2) along a chain; all intermediate factorial ratios are integers).

More generally, select distinct blocks of C, each with a nonempty internal refinement mask S_i. Such masks are disjoint, and their union contains no original boundary of C. The normalized refinement cube E(C;S_1,...,S_h) is the product of the difference W_(refined block)-W_(unsplit block) over the selected blocks, and the unchanged W factors over other blocks. Its formal cut expansion is

    E = sum_(J subset [h]) (-1)^(h-|J|) W_(C union union_(i in J) S_i).   (3)

The polynomial G=mu_C E is an **integer** positive shift-word sum, by the product of the local versions of (2). The absolute coefficient of U_D in this formal expansion is mu_C/mu_D, an integer. The cube records retain this factor; they are not merely real cone certificates.

## 3. Remove the exceptional low-multiplicity partition exactly

The only partition for which M_C need not grow as the row lengths grow is C=empty, with M_empty=1. It is handled before rounding anything. Expand

    P_empty(y)=product_(j=1)^q [(y+j)-2y].

For a subset S of replaced factors, put J_S=2^|S| y^|S| product_(j notin S)(y+j). The even S terms U_empty J_S are already positive integer shift-word sums. For odd S replace -U_empty J_S by

    [(mu_empty/mu_S) U_S-U_empty] J_S
      - (mu_empty/mu_S) U_S J_S.                                   (4)

The bracket is an integer positive word sum by (2). The remaining formal cut polynomial therefore has only nonempty masks, with coefficients

    U_C [M_C P_C - (mu_empty/mu_C) D_C],
    D_C = J_C if |C| odd, and 0 otherwise.                          (5)

This literal integer treatment of the whole merged block is essential: rounding its coefficient as though it had a large factorial reserve would be invalid.

## 4. Finite, row-count-only certificate

Let B=m^2 and H_(r,B)=y^r(y+B)^(q-r). Define the scaled coefficient functional e_r by

    P(y)=sum_(r=0)^q B^(-(q-r)) e_r(P) H_(r,B).

From (j-y)=(j/B)(y+B)-(1+j/B)y, e_r(P_C) is the coefficient of z^r in

    z^|C| product_I product_(j=1)^(k_I-1) [j-(1+j/B)z].

Likewise e_r(D_C) uses 2^|C| z^|C| product_(j notin C)[j+(1-j/B)z] for odd |C|. Both vanish for r<|C|.

Define the equal-long-row limiting weights

    w_C^* = product_I k_I^(-k_I).

For each r=1,...,q, the finite certificate supplies nonnegative rational coefficients z_E (stored as h/den times w_C^* for cube base C). Every cube has nonempty base and maximal refined cut count <=r. Write sigma_(D,E) for the sign of W_D in (3), zero if absent. For every nonempty D with |D|<=r the verifier checks strict positive reserve

    v_(D,r)^* = w_D^* e_r(P_D) - w_empty^* e_r(D_D)
                  - sum_E sigma_(D,E) z_E > 0.                    (6)

It computes

    delta = min_(D,r) v_(D,r)^*/w_D^*,
    tau = min_(D,r) v_(D,r)^*/[2(|w_D^* e_r(P_D)|+
                                     |w_empty^* e_r(D_D)|)],
    gamma = delta / 2^(q+2).

Let K be the number of cube records over all layers plus the number of tested (D,r) pairs. The exact checks include

    2m/Q <= tau,
    K(2B)^q 1000^m m^m < gamma 2^1000,
    Q>=1000, 1000>=2m, mQ>=B.                                     (7)

These are rational/integer inequalities, not floating-point tolerances. The finite certificates are supplied as compressed JSON data; the independent replay uses only the Python standard library. LP was used only to discover candidate cube coefficients; quantized coefficients are replayed exactly. The decimal values below are informational.

| m | (D,r) pairs | cube records + pairs K | delta (approx.) | tau (approx.) |
|---:|---:|---:|---:|---:|
| 6 | 106 | 191 | 0.03444749 | 0.01719120 |
| 7 | 249 | 465 | 0.01647061 | 0.00822280 |
| 8 | 568 | 1084 | 0.00771903 | 0.00382365 |

## 5. Uniform perturbation: no row-length enumeration

For actual a_i put T=N!/L^m and

    w_C=M_C mu_C/T = L^m / product_I product_(j=1)^k_I (u_I+j).

Writing eta=1/Q, we have k_I L <= u_I <= k_I L(1+eta), hence

    (1+eta+1/L)^(-m) w_C^* <= w_C <= w_C^*,
    |w_C-w_C^*| <= m(eta+1/L) w_C^*.

The second inequality follows from (1+x)^(-m)>=1-mx for x>=0 (e.g. differentiation). Under (7), the actual target coefficient in (6), replacing weights w^* in the first two terms by w, differs from the limiting one by at most v^*/2. Keep the **same** cube coefficients z_E. The residual after their subtraction is at least v^*/2 >= delta w_D^*/2.

Now reserve, for every nonempty D, the following entire positive cap-one word polynomial in the normalized residual:

    gamma w_D^* W_D sum_(s=|D|)^q H_(s,1).                          (8)

Indeed e_r(H_(s,1))=binom(q-s,r-s)(1-1/B)^(r-s) when s<=r, and zero otherwise. The sum over s is at most 2^(q+1) by the binomial identity (or a geometric bound). Therefore (8) costs at most delta w_D^*/2 in any scaled endpoint coefficient. What remains is a rational positive combination of cubes E H_(r,B) and individual W_D H_(r,B), together with (8). This identity is in the formal cut coefficient space, so no independence of actual U_C polynomials is presumed.

## 6. The integer conductor

Multiply the preceding representation by T, returning to the exact polynomial (5). A cube term T z_E B^(-(q-r)) E H_(r,B) becomes a nonnegative rational scalar times the integer polynomial G H_(r,B), where G=mu_C E. Round this scalar down to the nearest integer. Do the same for each individual remaining endpoint term, using U_D H_(r,B). All rounded terms are now nonnegative integer shift-word sums. Do not round the cap-one reserve separately.

The coefficient error in the formal U_D times H_(s,1) coordinate from rounding one term is bounded in absolute value by

    (2B)^q mu_C/mu_D.

Here C is the term's nonempty base (C=D for an individual term), and the bound follows from

    H_(r,B)=sum_(s=r)^q binom(q-r,s-r) B^(q-s) (-(B-1))^(s-r) H_(s,1).

Also s>=r>=|D| whenever that term can contribute. Thus no error occurs in a coordinate s<|D|. There are at most K rounded terms.

For each nonempty C, some block's u lies between L and A-L. The multinomial A!/mu_C is at least binom(A,u)>=binom(A,L)>=2^L (A>=mL>=2L, and compare the factors of binom(A,L) with A/L). Since N!>=A!,

    mu_C/T <= L^m/2^L.

Moreover w_D^*>=m^(-m). By (7), and since L^m/2^L decreases on integer L>=1000 (use (1+1/L)^m<=1/(1-m/L)<=2 for L>=2m), the entire rounding error in each coordinate is strictly smaller than its cap-one reserve:

    K(2B)^q max_(C nonempty) mu_C/mu_D
                  < T gamma w_D^*/mu_D.                          (9)

The residual formal U_D coefficients are polynomials with integer coefficients, because (5) and every rounded G or U term are integral in that formal basis. The basis H_(s,1), s=0,...,q is an integral triangular basis with diagonal 1 (order by lowest degree), hence its coordinates of the residual are integers. Equations (8)-(9) imply that every coordinate s>=|D| is nonnegative, and the lower coordinates are zero. The residual is therefore itself a positive **integer** word sum using U_D H_(s,1). This closes the conductor at the original normalization.

Combine with (4), set x=y=t, and append the initial t. All horizontal shifts are at most A; all vertical shifts are at most max(B,q,1)=B<=A. Every term has total degree A+q+1=N. This proves the theorem.

## 7. Reproduction, scope and next obligations

Run python3 ../sims/ComparableRibbon73.py from this directory, or python3 problems/skew-fkm-shift-bound/sims/ComparableRibbon73.py from repository root. The checker validates each cube's disjoint interval refinements, its exact signed expansion in the formal coordinates, all inequalities (6)-(7), and the stored compressed certificate hashes. The optional constructor is a diagnostic implementation of the floor/reserve argument, with independent literal fence filling counts. No LP solver or floating arithmetic is needed for replay of the finite certificates.

The main advance is a general reusable **rational refinement-cube to unscaled integer conductor**: strict feasibility at fixed row count and a limiting length profile implies a whole open region of sufficiently long comparable rows. Direct single-merge allocation does not suffice in this balanced regime; products of independent merge differences are necessary in the present certificates. The method is not a generic assertion that real-cone membership implies integer membership, and it does not contradict the separated cap-one barriers.

Future bounded tasks: obtain strict rational certificates for larger m or broader limiting ratios; obtain a uniform analytic cube-cone argument in m; then reduce length thresholds and cover finite residual families. Keep the distinct active NW/non-NW arm and rapid-growth packet lanes separate. No original-solution counter change. Author proof; independent persistent review and novelty comparison remain open.
