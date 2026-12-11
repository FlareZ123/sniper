# Arbitrarily long exterior grids from the isolated maximum order

Agent 57, 2026-12-11, #4081. New author-level partial theorem, conditional on the A75 exact boundary reduction, A32 face and trilinear lemmas, A74 isolated maximal-component residues, and the [joint isolated spectrum](joint-isolated-spectrum-agent57.md). It builds on the [arbitrary-exterior transfer](multi-exterior-transit-agent57.md). No independent review or original-solution count is claimed.

## 1. Statement

Every weighted two-source merge Y with sinks precisely its three terminal leaves, total mass supported on at most two primes, exactly two nonempty exterior transit arms, and exactly one transit on at least one of those two arms is noncancelling for every prime-power field and rank n>=2. Both inward paths may have arbitrary lengths and positive integral weights. The other exterior arm may be arbitrarily long, and no divisibility of terminal leaf masses is assumed.

Indeed a putative zero must be in the joint-spectrum exception q=n=2, M=3^i5^j (i,j>=1), S=M/5, total exterior transit mass delta=2S/3. The only allowed uniquely represented maximal-component complement masses are S and M/3. Write theta for the singleton exterior transit weight and P(Y) for the monomial-sum polynomial of the other arm's shifted suffixes. The complement-mass multiplicities, after subtracting S, are the coefficients of (1+Y^theta)P(Y). Every internal coefficient is 0 or 2, not 1. For 0<u<deg P+theta this means the indicators of u and u-theta in P agree. Starting at 0, the entire theta-grid up to the maximum is forced, and a first term of any other residue class would give coefficient 1. Thus P=1+Y^theta+...+Y^(r theta) with r>=1. The r=1 case is already closed by the preceding once-subdivided theorem. We prove all r>=2, with m=r+1 total transits and m theta=delta.

The proof below works at the exceptional ratio whenever 5 is the primitive witness of the maximum isolated order, in particular on the whole indicated two-prime family. A more general lower-tie exclusion in section 2 applies without assuming the two exterior arms are grids.

## 2. Lower tie closed at arbitrary exterior lengths

Use the preceding [arbitrary-exterior four-term transfer](multi-exterior-transit-agent57.md), notation a,b,d for leaf weights, A=(A_1<...<A_l), B=(B_1<...<B_k) for inward suffixes, P=sum A,Q=sum B,D=a+b,h=b+d. Denote the exterior suffix shifts from the leaf by O_A^0,O_B^0,O_C^0. Write x=2^(1/M). At q=n=2 only P=Q<D or P=D<Q (after reflection) can cancel at the first valuation.

If P=Q<D, then P>max(a,b), so D-P<min(a,b). In the low model of the arbitrary-exterior transfer, T_a and T_b have constant 1 and no nonconstant term before a+d and b+d respectively: this is the complete homogeneous moment identity, not a claim about individual Lagrange coefficients. Likewise VA,VB have no correction before their first inward cuts, and the high factors and inward-ratio corrections are beyond D-P, since A_l,B_k<D<S and max exterior suffix <=S+delta<M-S. Divide by x^P. The two positive terms agree in parity at their constant and have no odd correction through degree D-P; the negative term has its unique odd coefficient at D-P. The all-zero-private term begins much later. As D-P<M, the 2-adic valuation gives noncancellation. This excludes the lower tie for **arbitrary exterior lengths and weights** in the M=5S,delta=2S/3 profile.

From now on P=D<Q. Write Delta=Q-D. The tied difference is eps_A VA T_b-T_D, reduced mod 2. The remaining positive term starts at Delta with odd coefficient. The F0/x^D term begins beyond the first gaps used here (if common is direct, its exponent is M-d+Q>4S; otherwise >M). If the tied difference has first odd degree g<M, a zero requires Delta=g, by the same valuation argument as the previous proofs.

## 3. Exact isolated-maximum discount, independent of grid length

The unique minimum junction-hull ideal J contains both inward paths, the two sources and the common junction, but no outward transit or terminal leaf. Its complement mass is W=S+delta=M/3. The isolated order is K=M+W=4M/3. Its primitive witness is 5, of order 4 on 2, with V=v_5(2^4-1)=1 and u=v_5(M)=v_5(K)>=1. Use the exact A74/A75 residue at this unique order. Put R_j=K/5^j, omega_j=5^(-j) for j<u, omega_u=1/(4*5^(u-1)). A zero requires

    1 <= sum_j omega_j (d_(R_j)-1-e_j),    sum_j omega_j=1/4,

where e_j counts the divisible internal tail cuts in J and exterior prefix factors. R_j does not divide 2M, so A32's face bound gives d_R<=G for a maximizing good face with G positive connected blocks.

Mark the two private sources and the central junction. A good block containing none of the marks is either (i) an interval of inward transits, (ii) an interval of exterior transits not containing a leaf, or (iii) a terminal exterior interval containing a leaf (possibly just that leaf). In (ii) the mass is a multiple of R, and the transit weights are constant theta. Its length is a multiple of R/gcd(R,theta). The exterior residue counts each prefix of transits with exponent i theta divisible by R; such prefix indices occur every R/gcd(R,theta) vertices, regardless of terminal leaf weight. Therefore every interval (ii) contains a different counted prefix index, by disjointness. A direct exterior leaf of type (iii) is exactly its singleton residue denominator when good. On each of the two active exterior arms there is at most one type (iii) block, so allow two extra blocks without claiming any discount for them. The type (ii) discount never uses the full leaf-containing prefix of a direct arm. This proves

    d_R-1-e <= J_R+1+C_R,

where J_R counts good blocks meeting a mark (at most three), and C_R counts pure inward-transit good blocks. This is a conservative upper bound: unused residue factors can only improve it.

For an inward-transit block in A, charge it to the edge at its end nearer the center. The associated cut A_i is strictly above A_1; the block mass, divisible by R, is at most A_i-A_1. Distinct blocks use different cuts. Similarly B. For each cut with span L>0 the sum of weights over scales where L>=K/5^j is at most 5L/(4K). Consequently

    sum_j omega_j C_(R_j) <= (3/(16S)) T,
    T = sum_i(A_i-A_1)+sum_i(B_i-B_1).

At the coarsest scale R_1=4S/3, a connected block containing a private source but not the common junction has outdegree 1 or 2, depending on whether its exterior leaf is included. Its good mass must be at least R_1 for outdegree 1, or congruent to M=S mod R_1 for outdegree 2, hence at least S. But the entire A arm has mass A_l<=P=D<S. No such block of A is good; if the A source merges with the central mark it does not add a separate block. Thus J_(R_1)<=2. If B_k<S, the same argument gives J_(R_1)<=1. Since omega_1>=1/5, the two sufficient contradictions are

    T<S:                  sum <= 1-1/5+3T/(16S) <1;
    B_k<S and T<2S:       sum <= 1-2/5+3T/(16S) <1.

If k=1 then T=P-l A_1<S, so we are done without any second-gap classification. Below assume k>=2. If a gap g forces Delta=g and g<=h+delta_B, where delta_B is the total exterior transit mass on B, then

    B_k < Q-(b+delta_B) = a+g-delta_B <= S.

Also T=P+Q-l A_1-k B_1 < D+g-delta_A-delta_B <= D+g, so g<=S gives T<2S. The one dyadic gap above S will retain delta_B=theta and still give T<2S. This reduces the problem to a short exact low-gap calculation, rather than a bound on the number of grid transits.

## 4. Low grid formulas

Write y=x^theta. For a shifted exterior grid (1,y,...,y^r) let H_i=h_i(1,y,...,y^r), L_r(z)=prod_(j=0..r)(1+z y^j)^(-1) over characteristic 2. For the one-step grid, h_i(1,y)=(1+y^(i+1))/(1+y). The complete homogeneous product identity gives

    B_r(z) := sum_i H_i h_i(1,y) z^i
       = [L_r(z)+y L_r(zy)]/(1+y)
       = (1+z(y+...+y^r))/prod_(j=0..m)(1+z y^j),

where m=r+1. If either grid is direct the diagonal product is simply L_r or L_1. For T_b^low substitute z=x^h in the appropriate product; for T_D^low use (product(x^D)+1)/x^D.

For g<=S the low model is exact: A_l<=D<S, all exterior suffixes <=S+delta, and the earliest inward-ratio correction in the B coefficients has exponent M+b-B_k>A_l+b+max O_C>S, before its positive shift. All other high factors have exponents >S. For the two possible gaps above S we check the longer error window separately.

## 5. Both private exterior arms active (common direct)

The first coefficient polynomial of the negative tied term is h_1(A)h_1(B)=(1+y+...+y^r)(1+y)=1+y^m. Its first nonconstant degree is delta=m theta=2S/3. If l>=2, s=A_1<D/2, s<h, so the first gap is s<delta,S. Terms with homogeneous degree >=2 in the negative series start at D>s. Thus g<=S and g<=h+delta_B.

For l=1 multiply the tied difference by 1+x^D; the A inward factor cancels the low denominator. Put z=x^D and Q0(z)=prod_(j=1..m)(1+z y^j). The negative series becomes

    (1+z)T_D^low = 1 + (y^m+z e_2+z^2 e_3+...)/Q0(z),

where e_j is the j-th elementary symmetric polynomial of y,y^2,...,y^m. The positive series is L_1(x^h) if A is long, L_r(x^h) if A is short. Both start 1+x^h, and when needed below their next single-factor terms are x^(h+i theta).

* A long: b>r theta=delta-theta. The first negative correction is at delta (D+3theta>delta+2theta). If h!=delta the gap is min(h,delta); if equal the positive term at delta+theta is unmatched. In either case g<=S and g<=h+delta_B.
* A short: b>theta, D>theta. Put e=D+3theta. The negative correction starts at rho=min(delta,e) if e!=delta, otherwise rho=delta+theta. Indeed e_2 starts y^3+y^4, with zero coefficients at y^5,y^6 when those terms are needed (the latter checks use m>=5 or larger as below). Higher e_j terms and Q0 corrections are later at the stated degrees. If h!=rho the first gap is min(h,rho).

For clarity the remaining equal-gap cases when A is short have the following exact table.

    e=delta, h=delta+theta:                       g=delta+2theta.
    e>delta, h=delta, e!=delta+theta:              g=min(e,delta+theta).
    e=delta+theta, h=delta:                       g=delta+3theta.
    e<delta, h=e, delta<h+2theta:                 g=delta.
    e<delta, h=e, delta=h+2theta:                 g=h+3theta.
    e<delta, h=e, delta>h+2theta:                 g=h+2theta.

Here is a direct coefficient justification. In the first row the y^m term cancels z y^3; z y^4 is matched by the positive term at h, and z y^5 has coefficient zero, so h+theta is unmatched. In the second and third rows the next terms are e and h+theta. If equal, the positive and negative terms at h+theta and h+2theta cancel (the latter uses z y^4), and z y^5 has coefficient zero. In the last three rows, z y^3 and the positive term at h cancel; z y^4 is matched at h+theta unless y^m contributes there, in which case that degree is the gap. If y^m is strictly between the compared degrees it is unmatched. At h+2theta the z y^5 coefficient is zero, so the positive term is unmatched unless y^m occurs there, in which case h+3theta is unmatched because the z y^6 coefficient is zero. In these longer rows Q0 corrections start at least rho+D+theta; D>theta suffices through h+2theta. In the row delta=h+2theta, h=D+3theta and a<D-theta imply S=a+h<2D+2theta, and delta=D+5theta=2S/3 gives D>2theta. Thus the denominator corrections are later than h+3theta. In the third row D=delta-2theta, a=S/3, b>theta force m>6, so again denominator corrections are later. The first row, if feasible, has D=delta-3theta>theta and h=delta+theta, a=delta/2-theta, b>theta, giving m>6. The coefficient assertions are therefore within the available elementary-symmetric index range. Higher homogeneous degrees and positive repeated-factor terms at >=2h are later at the relevant degrees.

The table gives g<=S: delta+theta<=8S/9, and the rows with delta+2theta or delta+3theta require m>6, while h+3theta=delta+theta in the penultimate row. It also gives g<=h+delta_B: any correction past h is at most 3theta, with the 3theta cases requiring m>6 (so r>=6); otherwise delta_B=r theta>=2theta suffices. Thus section 3 excludes all both-private cases.

## 6. One private exterior arm and the common exterior arm active

If A is active, B is direct. Then the first negative correction (after removing 1+x^D for l=1) is at theta, whereas all A inward cuts are >a+theta and h>b>delta_A>=theta for a singleton tied path. For l>=2 we also have h>A_1. The first gap is theta; section 3 applies.

It remains A direct, with B and C the long and short arms in either order. Here T_b^low=B_r(x^h), and T_D^low=(L_(r_B)(x^D)+1)/x^D, where r_B is 1 or r.

### Singleton A

Multiply by 1+x^D. The negative series first correction is at theta (it equals h_1(B) through degrees below D+2theta). If h!=theta, g=min(h,theta). Otherwise a=S-theta, D>S-theta. If B is short, T_b has its unmatched second-degree term at 2theta. If B is long, evaluate B_r(y); its first difference from 1+y+...+y^r is given by the following finite coefficient table:

    r=2: 3 theta; r=3: 4 theta; r=4: 7 theta; r>=5: 5 theta.

Indeed B_r(y)=(1+y^2+...+y^(r+1))/prod_(i=1..r+2)(1+y^i). Its supports through degree 7 for r=2,3,4,5 are respectively {0,1,2,3,5,6}, {0,1,2,3,4,5}, {0,1,2,3,4,7}, {0,1,2,3,4,6,7}; for r>=5 the coefficients through degree 5 are fixed. The negative higher terms start no earlier than D+2theta>(3m/2+1)theta, beyond every table gap. These gaps are <=S. All satisfy g<=h+delta_B except r=4, where g=7theta. In that case Q=D+7theta, B_1>b+4theta and k>=2 imply T=Q-k B_1 < a-b-theta=S-b-2theta<S. The first sufficient contradiction of section 3 applies, without requiring B_k<S.

### Longer A, B long

If s=A_1!=theta then g=min(s,theta), since s<h,D. If s=theta, a<theta and h>S-theta>delta. Multiply the tied difference by the inward polynomial Aprod=prod_(v in A)(1+x^v). Its low form is

    B_r(x^h) + Aprod * (L_r(x^D)+1)/x^D.

The constant homogeneous term in the second product is Aprod(1+y+...+y^r)=(1+x^delta) prod_(v in A, v!=theta)(1+x^v). If A_2!=delta the first gap is min(A_2,delta)<h,D. If equal, no further inward cut can fit in P=D<S<2delta, so A=(theta,delta), D=theta+delta. That constant homogeneous product is now 1+x^(2delta). The first gap is min(h,D) unless h=D. The equality requires m=3: for m>=4, D=delta+theta<=S-theta<h. At m=3 the forced parameters are a=d=theta/2, b=7theta/2, D=h=4theta. In units y=x^theta the multiplied tied difference is exactly

    B_2(y^4) + (1+y)(1+y^3)*(L_2(y^4)+1)/y^4.

Its support through degree 10 is {7}, by the displayed finite products. This gives g=7theta>S. The only possible B-ratio high correction starts at M+b+theta-B_k>A_l+b+max O_C+theta=9theta, beyond 7theta; all other high factors are also later. Thus Delta=7theta, Q=11theta. But k>=2 needs Q>2(b+2theta)=11theta, contradiction. All other cases have g<=S and g<=h+delta_B and are excluded by section 3.

### Longer A, B short

Again only s=theta can be tied at the first gap. The constant homogeneous term in the multiplied difference is Aprod(1+y). Peel the initial dyadic inward cuts theta,2theta,...,2^(j-1)theta; their product times (1+y) is 1+x^R where R=2^j theta. If an inward cut remains and its smallest value is u!=R, the first gap is min(u,R). This is <D, and also <h: otherwise R,u>=h>S-theta would imply D>=R-theta+u>2S-3theta>S. If no cut remains, then A is exactly this dyadic list and D=R-theta. The first gap is min(D,h) unless D=h. In that equality case Aprod=(1+x^D+x^(D-theta)+...+x^theta) (all grid powers from 0 to D), and the constant homogeneous product is 1+x^(D+theta). The next negative term is x^D Aprod*(1+y+y^2), whose coefficient at D+theta is zero; the next positive term of B_r(x^h) is later (at least min(h+delta,2h)). Hence g=D+theta. The high B-ratio correction starts no earlier than M+b-B_k+theta, which is >A_l+b+max O_C+theta>S+delta, so the gap, possibly above S, is exact. The other omitted high factors exceed this gap as well. In this last case g=h+delta_B and T<D+g-delta_B=2D<2S. Section 3 gives the contradiction. This completes all six placements and proves the theorem.

## 7. Evidence and remaining work

[Python](../sims/forest_grid57.py) uses the independent exact parity transfer in forest_multi57.py: 20,430 private-grid gap tests (seed 571213; run `python -c 'from forest_grid57 import diagnostic; diagnostic()'` from sims), then 33,538 first-gap checks over all six placements (`python forest_grid57.py`) and 18,651 forced-tie checks (seed 571214), including ten cases using the stronger single-mark budget. Max observed first gap/S=14/9; max observed exact conservative valuation cap=369/380<1. The finite low polynomials in section 6 are directly reproducible by the product formula. [Lean](../sims/ForestGrid57.lean): 12 scalar declarations kernel-checked under Lean 4.36.0-rc2 with standard axioms only. No finite sample is used as evidence for an unbounded classification; the coefficient and graph arguments above are the proof.

The remaining two-prime exterior-subdivided merge Ys now require either all three exterior arms active with a longer arm, or two exterior arms each with at least two transits. The arbitrary-exterior lower tie exclusion and the isolated maximum-order discount are available for these extensions; constant exterior grids incur no unbounded residue-count cost. No complete 5.3 claim or new original count.
