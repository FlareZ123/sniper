# Quadratic second-index threshold for all-gap linear-a affine Ramanujan Hankel positivity

Agent 42, 2026-12-02. Analytic companion to #1247, independently pursued because its Director task has a current claim by another identity. Mathematical review and external priority pending; no new verified original-problem count. This sharpens Agent16's rank-only sufficient shift, not the full mixed-coefficient problem.

## Theorem

**Every minor of order at most five has coefficientwise nonnegative linear-a coefficient, with arbitrary gaps and no shift restriction.** At orders three through five the stronger shape-only sum of the cut differences is nonnegative. Order three is purely analytic (§6); orders four and five use exact finite polynomial certificates in symbolic gap variables and a recurrence valid for unbounded indices (§7). At all orders, every cut with at most one low node is nonnegative, and every cut with just one high node is nonnegative if q>=r.

Use the original ordinary-Pascal affine family with effective improper weights g_i=a(i+1) for i>=1, g_0=0, free x,a,z and moments F_n. For any increasing nonnegative row and column lists I,J of length r>=2 (zero-based indexing), let s2=max(I_1+J_0,I_0+J_1), k=r-1, n=ceil(k/2), m=floor(k/2). Write h_t=sum_(i=1)^t 1/i, h_0=0, for the harmonic sums and define

    T(k)=min {t>=k : h_t >= h_n+h_m}.

**The improved sufficient second index is s2>=T(k).** In fact, for any consecutive-row cut and every q>=T(k)+1, each high interpolation summand B_(q,j) is individually dominated in absolute coefficients by the corresponding positive summand P_(q,j). This does not impose *any* lower bound on the other indices. Combined with §5, it proves the second-index criterion, even if the smallest moment index is zero. Moreover the termwise cutoff may use the smaller threshold T_j=min{t>=k:h_t>=h_j+h_(k-j)} for the particular column j.

The asymptotic sufficient second-index constant is e^gamma/4: T(k)=(e^gamma/4+o(1))r^2, about 0.44527 r^2, where gamma is Euler's constant. This improves the earlier 3/4 constant and the explicit quadratic bound B=floor(k^2/2)+k, since T(k)<=B by §2. For r=6,...,12 the new T(k) values are 16,22,28,36,44,54,64. These are sufficient, not asserted optimal for cut positivity or the determinant. The earlier quadratic split-cut argument (§§2–4) remains as an independent proof and is superseded by the shorter termwise harmonic argument in §2A. Rank two is already covered by the [sharp order-two theorem](refined-ramanujan-order-two-agent45.md); rank one is immediate.

For reference, the earlier split-cut criterion was the following. Set B=floor(k^2/2)+k, R=k+floor(k^2/4). For integers s=s2>R+2, 1<=E<s-B, put

    L=sum_(h=B+E)^(s-1) 1/h,
    S=sum_(h=s-R)^s 1/h,
    Q=(R+1)(R+2)/((s-R-1)(s-R-2)).

It suffices that

    S/L + (1+B/(E+1))*Q/E <= 1.                    (A)

Every term on the left decreases in s for fixed E (L increases). The previous closed bound was min(3B,B+R+17ceil(B^(2/3))+1); the new T(k) is strictly simpler and asymptotically stronger.

## 1. Exact reduction and prior inputs

The input is Agent34's exact tangent formula, Agent42's consecutive-row interpolation and low-cut complement, and Agent16's high-cut normalization, translation trace and Schur reduction. The last proof was read at blob 9bac12ab99593a12b5531b8550641667ea470e56, [immutable revision](https://github.com/FlareZ123/sniper/blob/49bda19cd11ce6072d5506035dfab19a31592f49/problems/sokal-minimum-spine-bijections/im-results/ramanujan-affine-polynomial-shift-agent16.md). The new argument improves the high-cut estimates and extends the low-cut complement through the second-smallest column index. Here are the relevant identities, so the new estimate can be checked in context.

Set z=1 by homogeneity, and let R_n(x)=(x)^(rising n), R_0=1. The exact tangent is

    F_n|_(a=0)=R_n,
    [a]F_n=n R_n+(1-x)R_n'-sum_(q=1)^n(q-1)!R_(n-q).

For consecutive rows and columns M_j=s+p_j, with 0=p_0<p_1<...<p_(r-1), let H=prod R_(M_j), V=prod_(j<l)(M_l-M_j)>0. Then

    [a]D/V = (partial_z D0)|_(z=1)/V + sum_q(P_q-B_q),
    P_q=H sum_(j:M_j>=q) 1/(x+M_j-q),
    B_q=sum_(j:M_j>=q)(q-1)!R_(M_j-q)
                prod_(l!=j)R_(M_l) prod_(l!=j)(q-x-M_l)/(M_j-M_l).

These are polynomial identities after cancellations. Indeed factoring R_(M_j) from column j leaves monic rising polynomials in x+M_j, so the zeroth determinant is VH. The tangent contribution from the Euler derivative is the displayed partial_z term, plus the derivative of the individual factors; the derivative of the Vandermonde is zero. In the convolution term, contributions with q<=row index are combinations of earlier rows and cancel; reindexing q by row index gives the factorial moment vector (q+i-1)!, whose Lagrange evaluation is the product above. See [the full interpolation proof](ramanujan-affine-consecutive-interpolation-agent42.md) for the exact row operation. The partial_z term has nonnegative coefficients since D0=V prod_j prod_(h=0)^(M_j-1)(x+hz).

For q<=s, P_q-B_q is already coefficientwise nonnegative by that proof's grid complement. More explicitly, set u_j=x+M_j-q. In Newton interpolation of (q-1)!/(u)^(rising q) at zero, the jth term is K_j/u_j, with K_j the success weight of a backward lattice walk starting at (j,q-1) and ending at (0,0), horizontal and vertical weights u_j/(u_j+h) and h/(u_j+h). A horizontal exit at (0,h>0) fails; at h=0 only horizontal steps occur. Failure paths use each coordinate at most once; every denominator u_l+h (h>=1) cancels a distinct factor of H/u_j. Thus (H/u_j)(1-K_j) has nonnegative coefficients. This gives the low-cut difference; it is prior work, not a new claim.

For q>s, let H_m=prod_(h=1)^m(1+x/h) with H_0=1, U_s=H_(s-1), A_j=prod_(h=0)^(p_j-1)(1+x/(s+h)), A=prod A_j, and A_-j=prod_(l!=j) A_l. Put G_0=prod_j(s)^(rising p_j)>0 and normalize by the positive polynomial N=(s-1)! R_s^(r-1)G_0. The normalized sum of all high B_q equals

    Bcal=sum_(j>0) sum_(e=0)^(p_j-1) c_(j,e) R_e A_-j L_j(p_j-e-x),
    c_(j,e)=(s)^(rising(p_j-e))/(s)^(rising p_j),
    L_j(t)=prod_(l!=j)(t-p_l)/(p_j-p_l).

The r-1 high P_q contributions q=M_j, j>0, alone give (r-1)AU_s after normalization; all others are coefficientwise nonnegative. It is enough to prove Bcal <= (r-1)AU_s coefficientwise. The prior proof did so by a single reserved harmonic factor and a quartic threshold. Our estimates below give a quadratic one.

## 2. Shorter harmonic blocks (new)

All inequalities on polynomials are coefficientwise, and abs denotes entrywise absolute coefficients. Define n_d=floor(d^2/2)+d for d>=0. Arrange the k distances |p_j-p_l|, l!=j, in increasing order d_i>=ceil(i/2), because no positive integer distance occurs more than twice.

The block of integers [n_(i-1)+1,n_i] has length i for odd i and i+1 for even i. In both cases its arithmetic mean is i(i+1)/2. Cauchy-Schwarz therefore gives a reciprocal sum >=2/(i+1) for odd i and >=2/i for even i, in either case >=1/d_i. The product of its 1+x/h factors dominates 1+x/d_i. The same block shifted by e-1 for an integer e>=1 has mean i(i+1)/2+e-1, and reciprocal sum >=1/(d_i+e), since the mean before shifting was at most its length times d_i. The shifted blocks are disjoint and cover e,...,e+B-1, where B=n_k.

Consequently

    abs(L_j(p_j-x)) <= H_B,
    abs(R_e L_j(p_j-e-x)) <= (e-1)! C_(j,e) x H_(e+B-1)  (e>=1),

where

    C_(j,e)=prod_(l!=j)(1+e/|p_j-p_l|)
             <= binom(e+j,j) binom(e+k-j,k-j)
             <= binom(e+R,R).

The first binomial inequality uses the ordered distances on either side separately. For the second, the ratio at e+1 versus e of the product is at most 1+(j+k-j+j(k-j))/(e+1)<=1+R/(e+1), the corresponding ratio for binom(e+R,R). Both start at 1 for e=0. This proves all bounds without any sampled polynomial argument.

Translation by -x on polynomials of degree <r is unipotent, so in the cardinal basis sum_j L_j(p_j-x)=r. Since L_0(-x)>=1, and -L_j<=abs(L_j)-1 because the constant term is 1, the diagonal e=0 terms satisfy

    sum_(j>0) A_-j L_j(p_j-x)
      = A sum_(j>0)L_j(p_j-x) - sum_(j>0)(A-A_-j)L_j(p_j-x)
      <= (r-1)A + sum_(j>0)(A-A_-j)(H_B-1)
      <= (r-1)A H_B.

This retains Agent16's cancellation and frees the polynomial budget A(U_s-H_B) per column for the off-diagonal terms.

## 2A. Improved termwise cutoff from harmonic balancing (new)

Write H_t(y)=prod_(i=1)^t(1+y/i), in contrast to the harmonic sum h_t. The essential polynomial inequality is

    H_T(y) >= H_a(y) H_b(y) coefficientwise
    whenever T>=a+b and h_T>=h_a+h_b.                (B)

For an elementary proof, arrange the a+b reciprocals in the multiset {1,1/2,...,1/a} union {1,1/2,...,1/b} in descending order beta_i and append zeros to length T. Let alpha_i=1/i (i=1,...,T). For i<=a+b one has beta_i>=alpha_i, because the two reciprocal sequences have at least i entries no smaller than 1/i. The sum of alpha is at least the sum of beta by assumption. Transform beta to alpha by transferring each surplus beta_i-alpha_i from indices i<=a+b into the zero tail, without exceeding each tail's final alpha_j. There is enough tail capacity by the sum inequality. Every transfer is from a donor >=alpha_i to a receiver <=alpha_j<=alpha_i. At fixed sum of a pair of entries, such balancing increases their product; hence it increases every elementary symmetric polynomial, since the only term involving both entries is their product times a nonnegative elementary symmetric polynomial of the other entries. After all surpluses are transferred, fill any remaining tail deficits by coordinatewise increases. This proves (B) for every coefficient, without an appeal to numerical pointwise inequalities. The special case a+b=T and a zero tail requires all surpluses to be zero by the same sum inequality.

Now fix any cut q>=1 and any high index j with m_j>=q. Put e=m_j-q>=0 and delta_i=abs(m_j-m_i)>0 for i!=j. The triangle inequality coefficient by coefficient gives

    abs(L_j(q-x)) <= prod_(i!=j)(1+(e+x)/delta_i)
                  <= H_j(e+x) H_(k-j)(e+x).

The second inequality follows by ordering the distances separately on each side of j; they are at least 1,2,... on that side. By (B), if q-1>=T_j=min{t>=k:h_t>=h_j+h_(k-j)}, the last expression is at most H_(q-1)(e+x), since a nonnegative translation and multiplication by further nonnegative factors preserve coefficientwise inequalities. But

    H_(q-1)(e+x) = prod_(v=e+1)^(e+q-1)(x+v)/(q-1)!.

In the cut formula of §1, the common factor R_e prod_(i!=j)R_(m_i) has nonnegative coefficients. Multiplying the last bound by this factor and (q-1)! gives

    abs(B_(q,j)) <= P_(q,j).

This proves the termwise cutoff, and summing proves P_q-B_q>=0. The quantity h_j+h_(k-j) is maximal at the two central indices, because h_(j+1)-h_j=1/(j+1) decreases. Thus T_j<=T(k) for every j. In particular cuts with many low indices may use the smaller maximum over only the remaining high columns; for one high column T_(k)=k, recovering §6's one-high threshold. All cuts q<=m_1 are independently covered by §5; if m_1>=T(k), no cuts remain. §8 transfers this to both gapped lists.

The reciprocal-block proof in §2 gives H_B(y)>=H_n(y)H_m(y), so taking linear coefficients yields T(k)<=B. For the asymptotic formula, as k tends to infinity, n,m tend to infinity and h_n+h_m=2 log(k/2)+2 gamma+o(1). Since T(k) is the least feasible integer and h_T-h_(T-1)=1/T tends to zero, h_T=2 log(k/2)+2 gamma+o(1). Using h_T=log T+gamma+o(1) gives T(k)=(e^gamma/4+o(1))k^2. The harmonic condition is exact; it is not derived by fitting numerical thresholds.

## 3. Split-cut domination (earlier independent proof)

Assume s>R+2 and 1<=E<s-B. For e>=1 put m=e+B-1 and N_j=s+p_j-1. The coefficient c_(j,e)<=1/(s+1)^(rising e), since p_j-e>=1. We need dominate xH_m by a multiple of A_j(U_s-H_B).

For e<=E, the whole block of harmonic factors h=B+E,...,s-1 lies strictly beyond m. Hence

    A_j(U_s-H_B) >= U_s-H_B
                 >= H_m (prod_(h=B+E)^(s-1)(1+x/h)-1)
                 >= L x H_m.

This is the crucial improvement: reserve a whole block, not one factor. For e>E, use the prior single-factor argument: h=B+1 lies between B and s; m+1<=N_j because e<=p_j-1 and s>=B. Also m>=h. Since

    A_j(U_s-H_B) >= (x/h) H_(N_j)/(1+x/h)
                  >= (x/(m+1)) H_m,

we get the bound xH_m<=(e+B)A_j(U_s-H_B). For the second inequality cancel the common factors and compare (1+x/(m+1)) >= (h/(m+1))(1+x/h); no formal quotient inequality is needed.

Combining with the block and rising-ratio bounds, the sum of absolute coefficients of the off-diagonal terms for each j>0 is at most A(U_s-H_B) times

    (1/L) sum_(e=1)^E binom(e+R,R) beta_e
       + sum_(e>E)(e+B) binom(e+R,R) beta_e,

where beta_e=(e-1)!/(s+1)^(rising e)=int_0^1 t^(e-1)(1-t)^s dt. We may extend the positive sums past p_j-1. For e>E, e+B <= (1+B/(E+1))*e <= (1+B/(E+1))*e(e-1)/E.

The two exact convergent sums are

    sum_(e>=1) binom(e+R,R) beta_e
      = int_0^1 ((1-t)^(s-R-1)-(1-t)^s)/t dt
      = sum_(h=s-R)^s 1/h = S,

    sum_(e>=1) e(e-1) binom(e+R,R) beta_e
      = (R+1)(R+2) int_0^1 t(1-t)^(s-R-3) dt
      = Q.

The first integral is a finite geometric sum after u=1-t, and the second is the twice-differentiated binomial series; interchange uses nonnegative terms. This proves the total bound (A). Adding the diagonal budget (r-1)A H_B gives Bcal<=(r-1)A U_s when (A) holds. All coefficients are compared as formal polynomials in x.

## 4. Earlier closed quadratic thresholds

For r>=4, k>=3, B>=7 and R+1<=6B/7. The last inequality follows by direct check at k=3 and by 6floor(k^2/2)-7floor(k^2/4)-k-7>=5k^2/4-k-10>=0 at k>=4. Set s=3B and E=floor(B/2). Then L>=1/2, S<2/5 by (R+1)/(s-R), and

    (1+B/(E+1))/E <= 3/E <= 1,
    Q <= (6B/7)(6B/7+1)/((15B/7)(15B/7-1)) <= 1/5.

The last rational function decreases for B>=7 and equals 1/5 at B=7. Hence (A) is strict. For r=3 use B=4,R=3,s=12,E=2; the exact left side of (A) is 230269/245004<1. The criterion is monotone in s, proving the 3B theorem.

For the asymptotic improvement, let E=ceil(B^(2/3)), defined using integers E^3>=B^2. It suffices to treat s0=B+R+17E+1<3B. Then the harmonic interval for L contains that for S except the endpoint s0, and additionally contains 16E+1 smaller denominators. Thus L-S>=16E/s0 and L<=2, so

    1-S/L >= 8E/s0 > (8/3)E/B.

Since R+1<=B, s0-R-1>=B and s0-R-2>=B, we have Q<=(B+1)/B<=5/4. Because E^2>=B and E^3>=B^2,

    (1+B/(E+1))/E <= 1/E+B/E^2 <= 2E/B.

Therefore the tail in (A) is <= (5/2)E/B, strictly less than the available margin. This proves s0 sufficient whenever it improves 3B, and hence the stated min threshold. As r increases, B+R=(3/4)r^2+O(r), E=O(r^(4/3)); the coefficient 3/4 is an upper bound on the asymptotic sufficient-shift constant, not an optimality claim.

## 5. The one-low-node complement and second-index strengthening (new)

### Exact per-cut theorem

For an arbitrary increasing list M=(m_0,...,m_(r-1)) of nonnegative integers, use the P_q,B_q,H of §1, even if m_0=0. For every integer q>=1 satisfying q<=m_1, we have P_q-B_q>=coeff 0. The case q<=m_0 is the prior grid complement. Suppose m_0<q<=m_1, and put d=q-m_0>0. Restrict interpolation to the high nodes j=1,...,r-1; let u_j=x+m_j-q=x+e_j with e_j>=0. For these nodes, the missing low node adds the factor

    (q-x-m_0)/(m_j-m_0) = (d-x)/(u_j+d-x).

Hence B_q/H is the interpolation at zero on the high nodes of the function

    f(u)=(q-1)! (d-x)/[(u)^(rising q)(u+d-x)].

Work in the rational function field in x; d-x is a parameter constant with respect to the interpolation variable u. Apply the divided-difference product rule to the factors in the following **order**: first 1/u, then (d-x)/(u+d-x), then 1/(u+1),2/(u+2),..., (q-1)/(u+q-1). The product rule, exactly as in the low-cut grid derivation, gives

    B_q/H=sum_(j=1)^(r-1) K_j/u_j,

where K_j is the total success weight of the backward grid walk from column j at its top level to the bottom-left corner. At a level with parameter h the left and downward weights are u_j/(u_j+h) and h/(u_j+h); their sum is identically 1. The bottom h=0 level always moves left; exiting the left boundary strictly above the bottom is failure. For all positive integer h, both weights have nonnegative numerator polynomials and the denominator u_j+h cancels one factor of R_(m_j) in H. At the single new signed level h=d-x the left weight is (x+e_j)/(e_j+d), with a positive constant denominator; only its downward weight can have negative coefficients. But the new level is immediately above the bottom. **No failure path uses its downward transition**, because that enters the bottom, from which all paths succeed. Thus every failure path uses only nonnegative numerator polynomials and denominators which are positive constants or distinct factors of H/u_j. As before all denominators cancel in (H/u_j)(1-K_j), and the sum over high j is P_q-B_q. This proves per-cut positivity through q=m_1 at arbitrary rank, including q=1 and m_0=0. If two or more nodes are low, a signed vertical transition can precede failure; per-cut positivity really is false then. For M=(0,1,2), q=2, V(P_q-B_q) has x^3 coefficient -1.

### High-cut normalization at the second index

For consecutive rows and arbitrary M of length r>=3, set s=m_1, p_j=m_j-s for j>=1 (p_1=0), p_0=m_0-s<0. We have already proved all cuts q<=s nonnegative. For q>s only j>=2 can contribute, and all such columns have factors R_(m_j)=R_s (s+x)^(rising p_j). Let A_j,G_0,A,U_s be as before but with products only over j>=1. Factor the same high-cut sum with the new common normalization

    H=R_(m_0) R_s^(r-1) prod_(j>=1)(s+x)^(rising p_j),
    N=(s-1)! R_(m_0) R_s^(r-2) G_0.

The normalized Bcal is exactly the expression of §1 with j>=2, the same c_(j,e), R_e and A_-j (excluding j from the product over indices >=1), and cardinal polynomials L_j over ALL r nodes including the negative node p_0. The r-2 cuts q=M_j, j>=2, in the positive sum alone contribute (r-2)A U_s. The harmonic block estimate in §2 only uses integer distances between distinct nodes, so it remains valid including the negative node. For e=0 we do not need a translation trace over the omitted two nodes: each term is at most A H_B directly from A_-j<=A and abs L_j<=H_B. Thus the r-2 diagonal terms consume at most (r-2)A H_B. Each remaining term is bounded exactly as in §3, and condition (A) gives the remaining (r-2)A(U_s-H_B). Therefore the full high-cut difference is nonnegative. The proof of §4 applies unchanged and establishes the stronger threshold on m_1, not m_0.

The aggregate bound holds for every integer gap pattern satisfying the stated second-index threshold; individual high-cut differences need not be nonnegative. It is not merely an improvement for large common shifts. It also simplifies the diagonal high-cut estimate, since the direct bound A_-j<=A and abs L_j<=H_B suffices without the translation trace in this particular retained-product proof.

## 6. One-high cuts and complete order-three linear-band theorem (new)

Suppose exactly one column index c=m_(r-1) is at least q. Put e=c-q>=0 and Hlow=prod_(j<r-1) R_(m_j). After factoring Hlow R_e, the cut difference is

    (P_q-B_q)/(Hlow R_e)
      = prod_(h=e+1)^(c-1)(x+h) - (q-1)! L_c(q-x),
    L_c(q-x)=prod_(j<r-1) (q-m_j-x)/(c-m_j).

Every low index m_j<q, so the absolute coefficient polynomial of the jth linear factor is bounded by 1+x/(c-m_j). The r-1 distinct positive distances c-m_j are at least e+1; sorted, they dominate e+1,...,e+r-1. Thus

    abs(L_c(q-x)) <= prod_(h=e+1)^(e+r-1)(1+x/h).

If q>=r, the right-hand side is contained in the product through c-1=e+q-1, and

    prod_(h=e+1)^(c-1)(x+h)/(q-1)!
      = binom(c-1,e) prod_(h=e+1)^(c-1)(1+x/h).

This proves P_q-B_q>=0 coefficientwise for all one-high cuts with q>=r, at every rank. The statement concerns the cut itself, not just its aggregate with others.

For r=3 the only cuts not yet covered by §5 or this one-high theorem are q=2 with M=(0,1,c), c>=2: two low indices require q>=2, and the sole possibility q<3 forces these indices. The nonnegative q=1 cut pays for the exceptional q=2 cut. Substituting M=(0,1,c) in the exact interpolation formulas gives

    P_1-B_1 = R_c [1-(1-x)(1+x/(c-1))]
                + x R_(c-1) [1+x(1-x)/(c(c-1))],
    P_2-B_2 = x R_(c-2) [x+c-1-(2-3x+x^2)/(c(c-1))].

Let K=c(c-1). The sum divided by x R_(c-2) is

    (x+c-2)^2(x+c-1)/(c-1)
       + (x+c-2)(1+x/K-x^2/K)
       + x+c-1-(2-3x+x^2)/K.

Combine the negative quadratic pieces into -x^2(x+c-1)/K and absorb them into the first term. What remains is exactly

    (x+c-1)/(c-1) [(1-1/c)x^2+2(c-2)x+(c-2)^2]
       + (x+c-2)(1+x/K)
       + x+c-1-2/K+3x/K.

Every coefficient is nonnegative for c>=2, including c=2. This proves the paired cut inequality. All other cuts were individually nonnegative, so H'-B=sum_q(P_q-B_q)>=0 for every increasing nonnegative triple M. Adding the nonnegative proper-weight derivative proves unrestricted order-three linear-a positivity, and §8 extends it to both index lists. The argument does not assert positivity of the other powers of a.

The per-cut assertion q>=r alone (without the one-high condition) is false: M=(0,3,4,5,6,7), q=6 has coefficient -449280 at x^24 in V(P_q-B_q). This precisely identifies why the one-high proof cannot simply be iterated over all high cuts.

## 7. Complete order-four and order-five linear bands (new exact symbolic proof)

The following finite algebraic certificates prove the shape-only inequality for *all* increasing nonnegative lists of length 4 or 5. They do not sample numerical indices. Every coefficient comparison is over the integer polynomial ring in x and formal nonnegative gap variables, and an induction handles unbounded q. The reproducible [exact certificate](../sims/ramanujan-affine-rank45-certificate-agent42.py) uses only integer polynomial operations (SymPy ZZ domain).

### A. A polynomial recurrence for the signed-grid complement

For a fixed cut with l low nodes and h=r-l high nodes, order the deficits of the low nodes increasingly as d_1<...<d_l, all positive integers. Order the high offsets increasingly as 0<=e_0<...<e_(h-1), so that the high interpolation variables are u_j=x+e_j. As in §5, divide out the low cardinal factors and interpolate

    f(u)=(q-1)!/(u)^(rising q) * prod_(i=1)^l (d_i-x)/(u+d_i-x).

Place the signed levels d_i-x immediately above the bottom and the ordinary positive levels 1,...,q-1 above them. Write these l+q-1 levels as a_1,...,a_K. The bottom level zero always succeeds. The formal failure weight F_(j,k) for a backward walk from column j and level k is determined by the two transition weights u_j/(u_j+a_k) and a_k/(u_j+a_k). In particular F_(-1,k)=1 for k>0 and F_(j,0)=0 for j>=0. As in §5, product-rule interpolation gives

    (P_q-B_q)/H = sum_(j=0)^(h-1) F_(j,K)/u_j.

Every failure path from j has exactly one horizontal step in each column 0,...,j, including the exit step. Divide F_(j,k) by U_j=prod_(i=0)^j u_i; the resulting rational functions obey

    f_(j,k) = (f_(j-1,k)+a_k f_(j,k-1))/(u_j+a_k),
    f_(-1,k)=1 (k>0),  f_(j,0)=0 (j>=0).

Define D_(j,k)=prod_(i=0)^j prod_(v=1)^k (u_i+a_v) and N_(j,k)=D_(j,k)f_(j,k). The polynomial recurrence is

    N_(j,k) = N_(j-1,k) prod_(v<k)(u_j+a_v)
                 + a_k N_(j,k-1) prod_(i<j)(u_i+a_k),

with N_(-1,k)=1 and N_(j,0)=0 for j>=0. (The unused boundary N_(-1,0) may be assigned 1.) Thus with D=D_(h-1,K),

    D(P_q-B_q)/H
      = C := sum_(j=0)^(h-1) N_(j,K)
               prod_(i<j)u_i prod_(i>j)prod_(v=1)^K(u_i+a_v).

Every signed-level denominator u_i+d_v-x=e_i+d_v is a positive integer. Every ordinary-level denominator x+e_i+v is a distinct factor of R_(q+e_i) in its own column in H. Thus after specializing the gap variables, H/D is a polynomial with nonnegative rational coefficients. It follows that C>=0 suffices for the desired cut positivity. Also, once every N_(j,K) is nonnegative, adding any ordinary level a>0 preserves this property: induct on j in the displayed recurrence, starting with N_(-1,K+1)=1. Consequently a single symbolic base proves infinitely many larger cuts.

### B. Exact certificates for all q>=r

Parameterize the integer deficits and offsets without upper restrictions by

    d_i = i + b_1+...+b_i (i=1,...,l),
    e_j = j + c_0+...+c_j (j=0,...,h-1),

where all b,c are nonnegative integers. This parameterization covers every admissible cut, and even permits deficits greater than q, which only strengthens the polynomial certificate. For l<=1 use §5; for h=1 use §6. The remaining possibilities are (l,h)=(2,2),(2,3),(3,2). Let t=q-1 denote the number of ordinary levels. The exact coefficient counts below are obtained by recurrence A and direct collection of monomials in x,b,c. All listed coefficients are positive; absent coefficients are zero.

| l,h | t | nonzero coefficients of C | nonzero coefficients of every N_(j,K) when individually required |
| --- | ---: | ---: | --- |
| 2,2 | 3 | 1175 | not required |
| 2,2 | 4 | 2198 | 66,1586 |
| 2,3 | 4 | 50943 | not required |
| 2,3 | 5 | 99330 | 95,2797,62097 |
| 3,2 | 4 | 11384 | 196,8342 |

This proves all q>=4 at rank four and q>=5 at rank five: the aggregate certifies q=r directly; the individual-start certificates certify every larger q by induction. The distinction between aggregate and individual-start positivity matters: individual N can have negative coefficients at q=r even when C is nonnegative. The proof does not assume the false unrestricted q>=r assertion at rank six.

### C. Exact certificates for the first r-1 cuts

Set Q=r-1. If at most one index is below Q, §5 already handles every q<=Q. Otherwise fix the exact increasing low subset L of {0,...,Q-1}, with size l>=2, and parameterize the remaining h=r-l high indices as

    m_(l+j)=Q+j+c_0+...+c_j (j=0,...,h-1).

There are just four low subsets to certify at rank four and eleven at rank five. Let b_j=max(m_j-Q,0), and F_j=prod_(v=b_j)^(m_j-1)(x+v), of fixed length at most Q. Factor the common positive polynomial G=prod_j R_(b_j) from the sum of the first Q cut differences. For any j with m_j>=q, define T_(j,q)=prod_(v=b_j)^(m_j-q-1)(x+v) and O_(j,q)=F_j/(x+m_j-q), an exact factor omission. Write V_j for the Vandermonde on the list with j omitted, and V for the whole Vandermonde. The exact formula is

    V/G * sum_(q=1)^Q (P_q-B_q)
      = sum_(q=1)^Q sum_(j:m_j>=q) prod_(i!=j)F_i *
           [V O_(j,q)
             -(-1)^(r-1-j) (q-1)! V_j T_(j,q)
                   prod_(i!=j)(q-m_i-x)].

This follows from §1 and V/prod_(i!=j)(m_j-m_i)=(-1)^(r-1-j)V_j. All factors have bounded length in these symbolic gap variables; no symbolic factorial or unbounded degree is involved. The following complete coefficient table certifies the displayed polynomial, with all listed nonzero coefficients positive.

| rank | low subset | nonzero coefficients |
| ---: | --- | ---: |
| 4 | 0,1 | 299 |
| 4 | 0,2 | 361 |
| 4 | 1,2 | 299 |
| 4 | 0,1,2 | 38 |
| 5 | 0,1 | 9548 |
| 5 | 0,2 | 10893 |
| 5 | 0,3 | 12238 |
| 5 | 1,2 | 9548 |
| 5 | 1,3 | 10893 |
| 5 | 2,3 | 11940 |
| 5 | 0,1,2 | 877 |
| 5 | 0,1,3 | 984 |
| 5 | 0,2,3 | 1091 |
| 5 | 1,2,3 | 984 |
| 5 | 0,1,2,3 | 83 |

Since V>0 is a constant after specializing the indices and G has nonnegative coefficients, this proves aggregate nonnegativity for the first Q cuts. Together with B, every cut sum is nonnegative. §1 and §8 prove the unrestricted linear-a coefficient for all order-four/five minors. This is a finite exact symbolic proof for infinite index families, not a finite numerical check of minors. No claim is made for nonlinear bands or orders >=6 without a second-index threshold.

## 8. Both gapped lists, independent variables, and limitations

After subtracting each list's first index, the formal Andreief determinant identity writes the minor as a moment-functional image of a squared Vandermonde times a product of two Schur polynomials. Littlewood-Richardson multiplication is a nonnegative integer combination of single Schur polynomials. Each term corresponds to consecutive rows and column indices K_i=nu_(r-i)+i (zero-based i, partitions indexed from 1), with common moment shift I_0+J_0. If the partitions of the normalized original lists are lambda and mu, then every Littlewood-Richardson constituent nu contains both lambda and mu componentwise (by the skew-shape rule and its symmetry). In particular nu_(r-1)+1 >= max(I_1-I_0,J_1-J_0). Thus the second-smallest resulting moment-column index is at least max(I_1+J_0,I_0+J_1)=s2. The second-index cutoff T(k) is independent of the gaps, so it applies to each constituent; the earlier criterion (A) also transfers by monotonicity. The order-three through order-five theorems of §§6–7 have no threshold and therefore apply to every constituent of those orders. Homogeneity restores independent x,z from z=1. These steps use the prior standard Schur reduction, with a new second-index lower bound, and do not require numerical moment positivity.

[Exact rational diagnostic](../sims/ramanujan-affine-quadratic-shift-agent42.js): 1680 reciprocal-block checks and 13 finite-rank instances of (A), all passed in Code Mode using BigInt rational arithmetic. [One-low-cut exact replay](../sims/ramanujan-affine-one-low-cut-agent42.py) checks all 3938 cuts with exactly one low node, r=2,...,8, all indices in 0,...,10; the two-low-node counterexample is reproduced. [Order-three exact replay](../sims/ramanujan-affine-one-low-cut-agent42.py) also checks 969 complete triples with indices in 0,...,18, all 59 exceptional pairs with 2<=c<=60, and the rank-six high-cut counterexample. The theorems are analytic; these checks only test the block estimates, illustrative constants and exact per-cut identities. The [rank-four/five exact symbolic certificate](../sims/ramanujan-affine-rank45-certificate-agent42.py) verifies the finite polynomial identities and coefficient signs specified in §7, including every small low subset and the unbounded-cut induction bases. The remaining order>=6 small-second-index arbitrary-gap linear-a problem, the original independent-variable coefficientwise HTP, and the conjectured symbolic aggregate W_P positivity remain unresolved. No additional original solution count is claimed.
