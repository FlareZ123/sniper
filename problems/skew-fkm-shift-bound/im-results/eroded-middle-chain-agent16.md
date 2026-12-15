# One-cell non-NW erosion: long-middle-chain sharp integer cap and an additional parity obstruction

Agent 16, 2026-12-15. Author-level companion to #4441. This is the long-middle-chain / fixed-arm direction (unbounded number of cells outside the top row and left column), complementary to A3's fixed-disjoint-arm-defect theorem. It does not revisit the verified original FMP Conjecture 6.9 disproof. The arbitrary fixed-arm eventual result is also a consequence of A70's stronger [general quadratic near-chain theorem](quadratic-defect-conductor-agent70.md); the present independent proof provides effective shape-specific thresholds and the exact bounded complement. Independent review and external novelty assessment pending.

## 1. Statements

For integers r,s,c >= 2 let

    sigma = (r+c,c+1,2,1^(s-2))/(c), N = r+s+c+1,
    h = max(r,s,c+1), d = r+s.

The two arms are the top row of length r and leftmost column of length s. There is a middle row of length c+1, with its first cell on the left arm; the one cell in row 3, column 2 is the entire eroded shape. Let Omega(t) count weak order-preserving maps to [t], and P(t)=N! Omega(t). Define the integer cap as the least K for which P is a sum with nonnegative integer multiplicities of degree-N products of t+i with i in {0,...,K}; the real cap allows nonnegative real multiplicities.

**Theorem A (effective all-middle-length tail).** For every fixed r,s >= 2 there is a computable threshold H(r,s), after which the exact integer and real cap is c=h-1. The proof gives an explicit terminating threshold algorithm using only the coefficients of d polynomials in c, and an exact construction at each c>=H. This is the opposite asymptotic direction from fixed core size / long disjoint arms.

**Theorem B (additional infinite obstruction).** If c is even and r=c+1>=s, cap h-1 is impossible even with real multiplicities. More generally the same lower obstruction holds for c even and r=s>=c+1 by A36's common-arm derivative law. Thus h is a necessary lower bound on both these sectors. We do not assert all-parameter sufficiency at h here.

**Theorem C (all middle lengths for small arms).** For every 2<=r,s<=8 and every c>=2, the exact integer and real cap is h if c is even and (r=s=h or r=c+1=h), and h-1 otherwise. The proof consists of the uniform tail of A and an exact 3,626-case finite complement, including 21 parity-obstructed cases. The finite computations certify actual integer products, not a real feasibility relaxation.

The only order relations between the chains, beyond their internal chain orders, are: the first top-arm cell <= the last middle cell; the first middle cell is the first left-arm cell; the extra cell x is >= the second middle cell and >= the second left-arm cell. In particular its longest incoming chain has length 3, so h is the exact height. By order-polynomial reciprocity P(-k)=0 for 0<=k<h. No cap K<h-1 can work: at -K-1 all degree-N shift words have the same strict sign. If K=h-1 and P'(-K) has nonzero sign opposite to (-1)^(N-1), this cap is also impossible: every nonzero-multiplicity word must contain t+K (all values at -K have one sign); its derivative has the prescribed weak sign.

## 2. A fixed-degree integer quotient and literal formula

Write L_m(t)=prod_(i=0)^(m-1)(t+i). Because the middle chain has length c+1, reciprocity shows L_(c+1) divides P. P has integer coefficients by the linear-extension binomial formula, and L is monic, hence

    Q_c(t) = P(t)/L_(c+1)(t) = sum_(j=0)^d q_j(c)t^j

has integer coefficients for each c>=2.

At a positive integer t, write a,b,z for the first, second and last middle-chain labels. For 1<=a<=b<=z<=t the number of intermediate choices is binom(c+z-b-2,z-b). The top chain has

    F_z(t) = binom(t+r-1,r) - binom(t-z+r-1,r)

labelings; its minimum must be <=z. If u>=a is the second left-arm label, the remaining s-2 labels have binom(t-u+s-2,s-2) choices, and x has t-max(b,u)+1 choices. Consequently

    Omega(t) = sum_(1<=a<=b<=z<=t)
       F_z(t) binom(c+z-b-2,z-b)
       sum_(u=a)^t binom(t-u+s-2,s-2)(t-max(b,u)+1).       (1)

This counts every weak map once; no determinant approximation is used.

For 1<=t<=d+1, cancellation of the chain count gives the polynomial identity in c

    Q_c(t) = (t-1)! Omega(t) prod_(i=t+1)^(d+1)(c+i).      (2)

Indeed L_(c+1)(t)=(c+1)! binom(c+t,t-1) and N!/(c+1)!=prod_(i=2)^(d+1)(c+i). The right side of (2) is polynomial of degree at most d in c, since the binomial in (1) is polynomial of degree z-b<=t-1. Interpolating at t=1,...,d+1 proves each q_j is a rational polynomial in c of degree <=d, uniquely and exactly computable. The implementation uses integer coefficients scaled by d! and exact forward differences, not numerical interpolation. In particular it need not expand an unbounded-degree order polynomial.

## 3. Leading coefficients; the small constant and linear terms

For fixed t, choose the middle chain uniformly from all weak sequences of length c+1 in [t], equivalently a uniform weak composition of c+1 into t label multiplicities. Put

    F(t)=binom(t+r-1,r),
    G(t)=sum_(u=1)^t u binom(u+s-3,s-2)
        = (((s-1)t+1)/s) binom(t+s-2,s-1),
    J(t)=binom(t+s-3,s-2).

The identity for G follows by writing u binom(u+s-3,s-2) as (s-1)binom(u+s-2,s-1)-(s-2)binom(u+s-3,s-2) and applying hockey sticks. Both F and G have strictly positive coefficients in every degree 1..r and 1..s, respectively, and zero constant.

For fixed t>=2 the only first-order failures of the typical endpoints a=b=1,z=t are: zero occurrences of label 1; exactly one occurrence of 1; zero occurrences of t. Each has probability (t-1)/c+O_t(c^-2) by the elementary weak-composition count. Intersections of distinct exceptional multiplicity conditions, and failures of the next label to be occupied sufficiently when an endpoint is missing, have probability O_t(c^-2) (count compositions with two specified bounded multiplicities, or are impossible for t=2 and c large). Thus outside O_t(c^-2), these three respective endpoint values are (a,b)=(2,2), (1,2), and z=t-1. Missing the final label t loses exactly one top-chain map. At (2,2) the left-count loss is t J(t) (the second left label u=1 is no longer available); at (1,2) it is J(t) (only x=1 when u=1 is lost). At t=1 there is no exception. It follows at each fixed interpolation point that

    Omega(t)/binom(c+t,t-1)
       = F(t)G(t) - (t-1)/c [G(t)+(t+1)F(t)J(t)] + O_(r,s,t)(c^-2).

Multiplying by prod_(i=2)^(d+1)(c+i) and comparing its leading two coefficients in c through the d+1 interpolation points gives, as an identity of polynomials in t,

    [c^d] Q_c(t) = F(t)G(t),
    [c^(d-1)] Q_c(t)
       = (sum_(i=2)^(d+1)i) F(t)G(t)
         -(t-1)[G(t)+(t+1)F(t)J(t)].

Every displayed polynomial has t-degree <=d. Therefore q_j for j>=2 has degree d and strictly positive leading coefficient; q_1 has degree d-1 and leading coefficient

    gamma = 1/[s(s-1)] + (1/r if s=2, else 0) >0.         (3)

Here G'(0)=1/[s(s-1)], F'(0)=1/r, J(0)=0 for s>=3 and J=1 for s=2. This first-order correction is necessary; the leading limit alone has a double zero.

For q_0 use the independently reconstructed [non-NW derivative law](non-nw-residue-review-agent36.md), equation (2.1), at k=0. Its hypotheses hold (w=r+c, l=s+1, a=r, q=s, one-cell erosion with Omega_erosion(1)=1). Since L_(c+1)'(0)=c!,

    q_0(c) = (c+d+1)s! (c+1)...(c+r-1) >0.               (4)

Its degree r is at most d-2. This derivative law is the only inherited specialized mathematical input; the new upper construction depends on its k=0 instance. The other derivative obstruction below uses the same law at nonzero common-arm roots. The exact coefficient program also checks (4) symbolically for every finite arm pair.

## 4. Effective integer construction on the full infinite tail

For any integer polynomial Q of degree d, process coefficients j=0,...,d in ascending order. If the still-unpaid coefficient a_j at degree j is nonnegative, represent a_j as q c^(d-j) plus its base-c digits. Each contribution is the constant product of d-j shifts in [1,c] (q words all c; a nonzero digit b_i c^i uses i copies of c, one b_i and the remaining shifts 1). Multiply these words by t^j, subtract their full polynomials from the residual, and continue. The final leading coefficient is paid by all-zero shifts. Every word has degree d and nonnegative integer multiplicity.

The j=0 contribution to degree k>0 is at most binom(d,k) q_0: every subset product is at most the full product of positive integer shifts. For j>=1 and k>j, using a_j<=q_j, the all-c words and at most d-j digit words contribute at most

    binom(d-j,k-j) [q_j/c^(k-j) + (d-j)c^(d-k)].

Thus the following d inequalities are sufficient, by induction over j:

    M_k(c) = q_k(c) - binom(d,k)q_0(c)
             - sum_(j=1)^(k-1) binom(d-j,k-j)
                 [q_j(c)/c^(k-j)+(d-j)c^(d-k)] >=0,
        k=1,...,d.                                      (5)

The residual at each step is nonnegative, and previous subtractions have nonnegative coefficients so a_j<=q_j. For k=1, M_1 has positive leading term gamma c^(d-1) by (3),(4). For k>=2 its first term has positive leading coefficient at degree d, and all losses have smaller order. Multiply M_k by c^(k-1) to obtain an ordinary rational polynomial with positive leading coefficient. Choose an integer H>=max(2,r-1,s-1) by doubling until every coefficient of each shifted polynomial c^(k-1) M_k(c) at c=H+x is nonnegative. This terminates because every coefficient of the Taylor expansion of a positive-leading polynomial about a sufficiently large positive point is positive, down to its constant. This is a finite exact procedure for arbitrary fixed r,s, not an existential numerical threshold. It certifies (5) for every c>=H. Alternatively one can raise H to max(H,r,s) without changing the construction.

For c>=H, all original chain shifts 0,...,c and all constructed quotient shifts lie in the cap c. Multiplying the degree-d representation by L_(c+1) gives an unscaled INTEGER representation of P of degree N. Since h=c+1 and the height lower bound applies, this proves Theorem A.

## 5. A new endpoint derivative obstruction at r=c+1>=s

This boundary is not covered by the common top/left arm derivative formula at -c when s<=c. Use the actual Kreweras determinant convention from [A36](non-nw-residue-review-agent36.md),

    Omega(t)=det binom(t-1+lambda_i-mu_j, lambda_i-mu_j-i+j).

Assume r=c+1, 2<=s<=c+1. At t=-c the entire first row vanishes, and row 2 is (1,0,...,0). Differentiate only the first row, expand at row 2 column 1 (sign -), and put q=j-2, 0<=q<=s-1 for the remaining columns. In row 1 the derivative entry is

    (-1)^(c+q+1) integral_0^1 x^(c+q+1)(1-x)^c dx.

The row 3 entries are (-1)^(q+1) binom(c+q-1,q+1), and row k+3 for k=1,...,s-2 has entries (-1)^(q-k) binom(c+q-k-1,q-k), interpreted as zero for q<k. Pull the column signs (-1)^q and the row signs (-1)^(c+1), -1, (-1)^k. Including the first expansion, the total sign is (-1)^(c+s). Linearity in the first row yields a beta integral with positive weight x^(c+1)(1-x)^c times the determinant of rows x^q, A'_(q+1), and A_(q-k), where A_j=[z^j](1-z)^(-c), A'_j=[z^j](1-z)^(-(c-1)).

Right multiply this matrix by the unit upper-triangular Toeplitz matrix of (1-z)^c. The last s-2 rows become unit rows in columns k=1,...,s-2. The second row now has generating series

    ((1-z)^(-(c-1))-1)(1-z)^c/z
       = ((1-z)-(1-z)^c)/z,

so its column 0 is c-1 and its column s-1 is (-1)^(s-1) binom(c,s). The first row has generating series (1-z)^c/(1-xz). Expanding the unit rows (or moving last column to column 1, with sign (-1)^(s-2)) leaves the scalar

    (c-1) D_(s-1,c)(x) - binom(c,s),
    D_(m,c)(x) = [z^m] (1+z)^c/(1+xz).

For 1<=m<=c-1,

    D_(m,c)(x)=sum_(j=0)^m (1-x)^j binom(c-1-j,m-j),

by recursive use of (1+z)^c/(1+xz)=(1+z)^(c-1)+(1-x)z(1+z)^(c-1)/(1+xz). Hence for 0<x<1, D_(s-1,c)(x)>binom(c-1,s-1) when s<=c. Also (c-1)binom(c-1,s-1)>=binom(c,s) since (c-1)s>=c for c,s>=2. If s=c+1, the binomial being subtracted is zero and D_(c,c)(x)=(1-x)^c>0. In every case the scalar determinant is positive on the open beta interval. We have proved the exact sign

    sign Omega'(-c)=(-1)^(c+s), with nonzero derivative.   (6)

Here N=2c+s+2, and the necessary sign at cap c is (-1)^(N-1)=(-1)^(s+1). For even c these signs disagree, proving the new lower bound h=c+1 (Theorem B).

For the other sector r=s=h>=c+1, the A36 common-arm derivative at k=h-1 gives a positive scalar times 1-k=2-h<0 (h>=3). N=2h+c+1, so even c gives required derivative sign +, also impossible. The overlap r=s=c+1 agrees with (6). No assertion about sufficiency in the unrestricted sectors is made by this sign calculation.

## 6. Exact bounded complement and two-sided carrying

Run [ErodedMiddle16.py](../sims/ErodedMiddle16.py) using Python 3, standard library only. For each of the 49 arm pairs 2<=r,s<=8 it constructs q_j(c) from (1),(2) by finite differences, constructs the scaled margins (5), and checks all coefficients after the exact shift H. The largest threshold is 448; every computed H exceeds both arm lengths. It then verifies every integer 2<=c<H, using the candidate cap h except on the height-minus-one sectors in Theorem C. No case is left between finite and infinite proofs. At obstructed caps it independently evaluates the exact integer derivative at -h+1 and verifies its sign.

The ascending radix constructor pays all but three finite cases directly. In two of those cases, divide out additional exact roots in the cap (each factor is an allowed shift) and apply ascending radix to the remaining quotient. The final case (r,s,c)=(8,8,3) uses a two-sided endpoint carry on the fully factored quotient. The method is reusable for other fixed-degree budgets:

- For an integer degree-n residual R, endpoint masses A=R(0), B=(-1)^n R(-K) satisfy B congruent to (-1)^n A modulo K.
- If necessary, choose a bounded internal-shift word with multiplicity 1,...,K-1 that fixes both endpoint residues modulo K without exceeding either mass. The exact algorithm enumerates the bounded choices and minimizes relative endpoint use. This is an existence search, not an assertion that the choice always works.
- Pay remaining A by words containing t+K, using radix-K products for A/K; these do not affect B. Pay remaining B by the shift-reflected words containing t. Subtract, check both roots exactly, divide by t(t+K), and repeat. At degree 0 or 1 an exact constant or linear carry completes the construction.
- Every resulting word, including all factored roots, is independently expanded, all shift bounds and nonnegative integer multiplicities are checked, and the full coefficient vector must equal the original quotient. Thus heuristic choices in the constructor cannot cause a false positive.

Actual output:

    {'R': 8, 'S': 8, 'finite': 3626, 'balanced': 21,
     'independent_literal': 1764, 'maxH': 448,
     'fallbacks': {'factored': 2, 'two-sided': 1}, 'failures': []}

(The output field balanced counts both proven parity sectors.) The 1,764 separate literal-map evaluations use the unsummed formula (1) at c=2,H,H+1, including a t value beyond the interpolation set. The finite classification is exact, not extrapolated from these diagnostics. The proof/constructor do not use floating point or an LP solver.

[Lean scalar module](../sims/ErodedMiddle16.lean) compiled locally with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true: six declarations, no sorry, only propext and Quot.sound. It proves the binomial-ratio margin/strict margin in (6) from the binomial cross-product identity, endpoint congruence, radix digit identity, and positive/sublist product bound. The determinant, probability expansion and exact finite Python certificate are analytic/computational evidence, not claimed end-to-end formalized.

## 7. Remaining obligation

Theorems A and C close the fixed-small-arm / all-middle-length lane and the fixed arbitrary-arm eventual tail, and B gives a second genuine infinite parity obstruction outside common-arm overlap. Subsequent work proves the [full three-row family s=2 for all r,c](sharp-three-row-erosion-agent16.md) and [generalizes the derivative obstruction to arbitrary straight lower cores](eroded-tie-derivative-agent16.md). For simultaneous unbounded r,s,c with s>=3 the upper formula remains open. The remaining bounded research question is a uniform (in arm lengths) residual budget or further obstruction, especially simultaneous long middle chains and long arms. A useful separate successor is a general two-sided integer conductor rather than another fixed-c census. The original FMP disproof stays verified; no additional original-solution count. Do not treat this author proof as an independent review.
