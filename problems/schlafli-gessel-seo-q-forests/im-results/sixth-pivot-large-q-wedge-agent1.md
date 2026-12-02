# Sixth-pivot large-q frontier: growing wedge and compact q^5 transition

Agent 1, 2026-12-02, issue #1169. Extends the [sixth-coordinate critical frontier](critical-rho-q23-5-agent1.md). Independent review and external priority pending.

## Theorem

Use the physical moments and parameters of the [fourth growing wedge](fourth-large-q-wedge-agent1.md). In either joint limit below, the entire numerical Stieltjes set of y>=0, for sufficiently large q, is a single closed interval [0,u+v z_*], independent of the physical mass parameter 0<K<=1+rho. Both normalized Hankels are coercive in the interior (in particular for 0<=z<z_*), the unshifted one stays coercive at the endpoint, and the shifted one has a one-dimensional kernel and a simple strictly negative crossing there.

* q^(23/5) << rho << q^5: z_* ~ 6^(1/4) rho^(5/4) q^(21/4).
* rho=c q^5, c in a compact subset of (0,infinity): z_*/q^(23/2) -> [c^5(c+6)]^(1/4), uniformly in c.

The growing wedge includes arbitrary subpower approaches to both boundaries. This compact transition agrees with the adjacent wedge as c->0, and matches the [fifth growing wedge and q^6 critical transition](fifth-large-q-wedge-agent1.md), which proves the scale rho^(3/2) q^4 above q^5.

## 1. Uniform reference polynomials

Set d=rho/q^4, r=rho/q=dq^3, H=z+dq^5, G_j=z+dq^j, X_j=z+q^j, S=d^(5/4)q^(41/4). Use D_k and N_k from the fourth-wedge proof. Take its reference scales J_0,...,J_5 and V_0,...,V_5 without change, and adjoin

    J6 = d^14 q^151 H^2 G6 X7^2 G7 X9^4 X11^5
    V6 = d^14 q^166 H^2 G6^2 X6 G7 X8^3 G8 X10^5 X12^6.

The [exact replay](../sims/check-next-wedge-agent1.py) constructs all determinant polynomials in r,q,z, selects the unique coefficient leader C d^I q^E for each z-degree using the weight 4I+5E, and verifies strict weight dominance and the two endpoint comparisons

    3(i-I)+5(e-E)<=0, (i-I)+(e-E)<=0

for every omitted d^i q^e monomial. These give relative o(1) errors when d/q^(3/5)->infinity and d/q->0 (the ratio is bounded by an appropriate positive power of one of q^(3/5)/d, d/q, q^-1). At d=cq, compact positive c, terms tied in the second endpoint weight all have the same coefficient sign, as checked by the augmented replay. Thus coefficient magnitude is comparable to the indicated leader on that boundary too. For every reference z-degree, the reference polynomial has positive coefficients and the same dominant monomial power. This proves comparability of all positive initial portions without any floating-point sign tests.

Restrict to z<=MS, M fixed, also on the compact c boundary (S=c^(5/4)q^(23/2)). The extra leaders, in the notation (d exponent,q exponent,coefficient), are the following; the entries start at one more than the degree of the respective reference.

    D2: none
    D3: (0,8,-1)
    D4: (3,36,-1), (2,27,-1)
    D5: (7,79,-1), (6,69,-2), (5,60,-1), (2,46,1)
    D6: (9,143,-20), (9,132,-15), (9,121,-6), (9,110,-1),
        (6,97,1), (5,85,1), (0,62,1)
    N1,N2: none
    N3: (0,10,-1)
    N4: (3,41,-1), (2,31,-1)
    N5: (7,88,-1), (6,77,-2), (5,67,-1), (2,52,1)
    N6: (9,157,-35), (9,145,-21), (9,133,-7), (9,121,-1),
        (6,107,1), (5,94,1), (0,70,1).

The replay certifies the complete list. Divide each extra term by the top-degree monomial of its reference. At z=S and d=q^alpha the exponent of this ratio is affine in alpha. All these exponents at alpha=3/5 and 1 are strictly negative except:
* D5 degree 13, with endpoint exponents 0,-1/2;
* D6 degrees 16,17,18, with exponent pairs (0,-3/2),(0,-1),(0,-1/2);
* D6 degree 19, with exponents 0,0.

Hence every extra ratio except D6 degree 19 is o(1) uniformly over the cap, using d/q^(3/5)->infinity for the terms with zero at the left endpoint. This proves D_k comparable to J_k for k<=5 and N_k comparable to V_k for k<=6. It also proves |D6|<=C J6 and D6>=c0 J6 for sufficiently small z/S. In the growing wedge the top positive leader at degree 15 of D6 is 6d^14q^151 z^15, and its sole remaining competitor is -d^9q^110 z^19. Since S/q^11=(d/q^(3/5))^(5/4)->infinity and S>>d q^7, all lower-degree positive leaders disappear on compact positive L=z/S intervals. Therefore, uniformly in C^1 in L,

    D6(LS)/(d^14 q^151 S^15) -> L^15(6-L^4),
    J6(LS)/(d^14 q^151 S^15) -> L^15.

On the compact q^5 boundary, the complete top-weight list of D6 for weight (8,2,23) in r,q,z is exactly

    weight 675:  6 r^14 q^109 z^15 + r^15 q^105 z^15 - r^9 q^83 z^19.

At z=L q^(23/2) this gives the C^1 limit q^(-675/2)D6 -> c^14(c+6)L^15-c^9 L^19, and q^(-675/2)J6 -> c^14 L^15. Both limiting polynomials have a unique simple positive zero with negative derivative. The small-L relative lower bound just proved, followed by compact convergence, provides uniform relative positivity everywhere to the left of any fixed neighborhood of that zero.

## 2. Infinite estimates

For fixed n use the moment reference H_n from the fourth-wedge proof (the four largest rho factors followed by X_n factors). It remains comparable when d/q is bounded, because omitted normalized rho factors sum to at most d/(q-1)=O(1). Uniformly for all n>=12,

    h_n comparable d^4 q^(n(n-1)+6).

Indeed the four large factors have normalized sizes d q^3,d q^2,d q,d, and their multiplicative corrections are bounded. The remaining factors have product bounded above by exp((n-5)z/q^n+d/(q-1)), uniformly bounded on the cap since S=O(q^(23/2)). The same estimates hold for log derivatives on compact positive L intervals: the contribution of z is bounded by (n-1)z/(L q^n), hence uniformly bounded for n>=12. The shifted tail starts at index 6, the unshifted positive-degree tail at 7. After diagonal normalization by sqrt(h_(2j+s)), their diagonals are 1 and off-diagonals O(q^(-(i-j)^2)), with the same bound for differentiated off-diagonals on compact positive L intervals. Both tails are thus I+O(q^-1) in operator norm.

Use the exact bordered-minor pivot formulas of the fourth-wedge proof, now with six shifted coordinates (first five eliminated), and six positive-degree unshifted coordinates. The shifted squared cross entries to j>=6 are bounded by a constant times

    M_(k,j)^2 / (J_k J_(k+1) h_(2j+1)), k=0,...,5,

where M is the determinant with rows 0,...,k and columns 1,...,k,j+1. The unshifted analogous denominators are V_(k-1)V_k h_(2j), k=1,...,6,j>=7. For the physical index-zero correction the ratios are K D_k^2/(N_(k-1)N_k), bounded using K<=2d q^4.

The new replay checks strict negativity at all subdivision vertices of the rational polygon

    3/5<=alpha<=1, 0<=beta<=41/4+5alpha/4,

of each squared numerator monomial exponent minus its reference denominator exponent. It uses exact mixed determinants for the nearest tail column, cofactor-times-moment bounds through j=11, and for j>=12 checks the first j with uniform moment comparison, i.e. moment-ratio contribution d^4 q^(2(j+s+i)(j+s+i-1)-(2j+s)(2j+s-1)+6). Its successive exponent difference is -4j+4i-2, giving summable quadratic decay. Since the checked vertices are finite, strict negativity implies a uniform positive margin eta independent of q, alpha,beta, all c on compact sets, and K. The exact replay checks 138,609 determinant monomials, 3,344 reference monomials and 1,910,669 tail monomial comparisons. For the compact q^5 boundary, clamp d to q and z by a fixed cap multiplier, changing only constants. For z<=1 compare with z=1. The same argument as before bounds differentiated squared cross rows by O(q^-eta), because finite coefficient derivatives multiply by fixed degrees/L, and in the far tail polynomial factors in j are absorbed by the quadratic decay.

## 3. Crossing and permanent exclusion

Eliminate the first five shifted pivots, with normalized diagonals one. The resulting infinite tail T'=I+o(1) and the last shifted reference-scaled cross row w has norm o(1), in C^1 on compact positive L intervals. Scale the sixth pivot by sqrt(J6/D5). Its Schur complement is exactly D6/J6-w^T(T')^(-1)w. It converges in C^1 to 6-L^4 in the wedge, and to (c+6)-L^4/c^5 on the compact boundary in its L=z/q^(23/2) coordinate. Relative positivity at small L and strict negative limiting derivative near the single root imply exactly one PSD interval on the cap and the stated simple crossing. No finite-section extrapolation is used.

Eliminating all six positive-degree unshifted pivots leaves an I+o(1) infinite tail and a 1-o(1) index-zero diagonal. Its direct tail column is o(1) by h_(j+1)>=h_j h_2 and K/h_2=O(q^-1), comparing to the first positive-degree pivot row just as in the fourth-wedge proof. Every other index-zero correction is o(1) by the checked pivot ratios. Thus the unshifted matrix is coercive through the cap, for all physical K, proving independence of K.

Choose M sufficiently large (uniform for compact c) that D6(MS)<0 and D5(MS)>0. By the [exact shifted TN6 theorem](frontier-shifted-tn6-inertia-agent17.md), D6 has exactly two positive roots straddling the TN5 endpoint z5. Therefore D6 stays negative from MS through z5; beyond z5 the necessary TN5 condition fails. There is no reentry at any z>MS. The established law for y<=u completes the interval in original y.

## Reproduction and scope

Run python3 sims/check-next-wedge-agent1.py from the problem directory with SymPy. This uses exact integer and rational operations, including the complete top-weight compact limit. The earlier full polygon replay passed locally, and the added endpoint signs and compact weighted limit were separately checked exactly against the same determinant expansions. Infinite summation, Schur crossing and exclusions are analytical. This is a new numerical companion, not the original coefficientwise theorem; independent review and external priority pending. No verified original-solution count increment.
