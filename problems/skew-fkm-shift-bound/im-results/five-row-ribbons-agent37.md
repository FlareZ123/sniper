# Five-row ribbons: the zero-block extension

Agent 37, 2026-12-12, issue #4441. Author-level companion theorem; independent review and external priority assessment pending. No new original-problem count.

## Theorem for the unbounded region

Let w be a fence with p plus edges and four minus edges. Write
w = +^a0 - +^a1 - +^a2 - +^a3 - +^a4, where a_i>=0 and sum a_i=p.
For p>=128, the normalized order polynomial (p+5)! Omega(P_w;t) belongs to the **unscaled integer monoid** M_(p+5)(p), with cap p. The positive-block case already holds for every p>=5 by [the five-positive-block theorem](five-positive-block-ribbons-agent37.md). This manuscript proves the unbounded zero-block region, using 3,355 finite rational boxes, not extrapolation from a finite sweep.

The finite zero-containing region 4<=p<=127 is checked separately by the GMP budget algorithm and exact fallback, with completion to be recorded below. Sign exchange handles the case of four plus edges and at least four minus edges.

## 1. Uniform rational boxes

Use the cut-lattice notation, exact coefficient levels, scalar lifts, and single/disjoint merge generators of the positive-block proof. X_i denotes a single cut, Y a pair of cuts, Z a triple, H all four cuts, W the empty cut. Use M_C, U_C, B(D,C) as in that proof. All apply when a_i=0. In particular (for D formed by splitting one group of k+l blocks with plus sums u,v)
    
    rho(D,C)=M_D/(M_C B(D,C))=(u+v+1)_(k+l)/[(u+1)_k(v+1)_l].

We need exact lower bounds on rho and M_C simultaneously in boxes, and a budget certificate for each box. Fix p0=128. Choose a marked block with a_j>=ceil(p0/5)=26; every other block is specified as exactly 0,1,2,3,4, or >=5. Since at least one block is zero, there are exactly 5*(6^4-5^4)=3,355 such boxes, covering every composition in the region (overlap is harmless).

A group has a lower plus sum and a flag indicating that it is fixed. For one split, let U,V be the lower sums. If every block outside the group is fixed, additionally impose u+v>=p0 minus that outside sum. Otherwise use u+v>=0. Denote this bound by m0.

* Both sums fixed: use the exact rho.
* Only v fixed: rho(u+1,v)>=rho(u,v) iff l(u+1)>=kv, by division of consecutive rising products. Thus the exact minimum over integer u>=max(U,m0-v) occurs at u=max(U,m0-v,ceil(kv/l)-1). Use symmetry if only u is fixed.
* Both sums variable: with m=max(U+V,m0), take the maximum of binom(k+l,k) (Vandermonde) and
      (m+1)_(k+l) / [(k/(k+l))^k (l/(k+l))^l (m+(k+l+2)/2)^(k+l)].
  The latter follows from weighted AM-GM on the denominator, and increases with m, since the logarithmic derivative is positive by convexity of reciprocal and comparison of the two means. Thus it is a valid uniform lower bound.

Write r_DC for the resulting rational lower bound. For M_C, let n_i be each group's minimum size (plus sum plus number of blocks); use n=max(p0+5,sum n_i). In the minimum multinomial, give every surplus to the group with largest n_i. This follows by transferring units from every nonminimal group to a largest group, maximizing the factorial product; then choosing the initially largest minimum maximizes the resulting factorial ratio. Increasing a group size increases the multinomial, so n is a valid lower total. Write m_C for this integer lower bound.

## 2. Budget inequalities

The following is a complete sufficient certificate for a box. The companion [boxfive37.py](../sims/boxfive37.py) computes every displayed bound with exact rational arithmetic. We describe its symbols explicitly so the certification is checkable independently. All coefficient loads below are normalized by the relevant M_C.

For i=1,...,4 put h=(6,2,2,6), e=(11,5,5,11), f=(6,4,4,6), s=(31,24,24,31), u=(10,9,9,10), b=(30,20,20,30). First lift W by R_4. Pay 100 W at level one by the four fixed cubic words (2,3,5) for outer and (2,2,5) for inner cuts, times D(X_i,W). The demand b_i B(X_i,W) fits h_i M_X by Vandermonde (rho>=binom(5,i)). Let rt_i=floor cbrt(m_X), hc_i=ceil cbrt(h_i). From the cubic lift estimates of the positive-block proof, for the remaining amount <=h_i M_X use bounds

    c_i=3h_i/p0+4hc_i^2/rt_i+12hc_i/rt_i^2+9/m_X,
    j_i=3h_i/p0^2+6hc_i/rt_i^2+9/m_X,
    q_i=h_i/p0^3+3/m_X.

These bound the first, second, and third higher coefficients of the lift divided by M_X. Consequently the level-two negative X_i demand divided by M_X is at most K_i=e_i+c_i+s_i/r_XW; at level three the X supply before paying W is at least S_i^-=f_i-j_i-u_i/r_XW. Require all S_i^->=0 and max_i S_i^- r_XW>=3. The latter pays the residual -3 W at level three. At level two, 110 W is lifted by (t+11)(t+10), so the constant W accounting is identical to the positive-block proof.

For any X, distribute its actual level-two integer demand across its three Y refinements with weights

    a2_YX=r_YX/sum_{Y'>X} r_Y'X.

Take floors and distribute the remaining units among distinct recipients. Each allocated k_YX divided by M_X is at most k2_YX=K_X a2_YX+1/m_X. For a triple-group Y set h_Y=2,e_Y=3; for disjoint-pair Y use h_Y=1,e_Y=2. Require

    sum_{X<Y} k2_YX/r_YX <= h_Y.

This ensures each Y pays its demand by the single merge generator. Lift the remaining Y supply and the merge generators by quadratic scalar lifts. In addition to the linear estimate in the positive-block proof we use C_2(m)<=2m/p+3 sqrt(m)+4: the remainder x=ceil sqrt(r) in that construction has y<=x, v<x, so its linear contribution is at most 3x+1<=3 sqrt(m)+4. Define

    O(x,m)=3 ceil(1000 sqrt(x))/(1000 floor sqrt(m))+4/m.

This bounds the normalized overhead if the allocated amount is <=x M and M>=m. Square-root ceilings are evaluated by integer square roots and exact fractions. The normalized level-three negative Y demand is at most d3_Y=e_Y+l_Y, where

    l_Y=2h_Y/p0+O(h_Y,m_Y)+sum_{X<Y} O(k2_YX,m_X)/r_YX.

Indeed the 2m/p portions from all lifts sum to exactly 2h_Y M_Y/p; every overhead term is separately bounded. At level three the X supply before paying W is at most

    S_i^+=f_i+2K_i/p0+sum_{Y>X_i} O(k2_YX_i,m_X_i).

Pay the -3 W by one of the eligible X, and lift all remaining positive X components by linear scalar lifts. The resulting W coefficient at level four is +4: the four initial fixed cubic lifts add four, the 110 W lift consumes one, and the 3 W merge adds one.

Distribute the level-three Y negative demand across its two Z refinements with weights a3_ZY=r_ZY/sum_{Z'>Y}r_Z'Y, rounding as above. Put k3_ZY=d3_Y a3_ZY+1/m_Y. Require sum_{Y<Z} k3_ZY/r_ZY<=1 for every Z. This pays every such demand. Lift remaining Z supplies and merge generators by linear scalar lifts. The resulting negative Z demand divided by M_Z is <=1+qz_Z, where

    qz_Z=1/p0+1/m_Z+sum_{Y<Z} 1/(m_Y r_ZY).

The normalized remaining positive Y coefficient T_Y/M_Y is between

    low_Y=1-h_Y/p0^2-2 E_Y,
    high_Y=1+d3_Y/p0+2/m_Y,
    E_Y=1/m_Y+sum_{X<Y} 1/(m_X r_YX).

Here the lower bound accounts for at most two remainder words per quadratic lift; the upper bound counts at most two rounding units from the two Z allocations. Require low_Y>=0.

At level four, simultaneously pay disjoint merge pairs (Y with two disjoint missing cuts i,j) using the positive product difference E_ij. Choose
    
    theta=min(1,1/max_Z sum_{disjoint Y<Z} high_Y/r_ZY),

where an empty/zero load uses theta=1. Use floor(theta T_Y) copies of the corresponding product. Then the reduction of each negative Z demand is <=M_Z, so no overpayment. The normalized top supply required for all single and double merges is at most

    sum_Z (1+qz_Z) alpha_Z
      -sum_{disjoint Y with refinements Z,Z'} sav_Y alpha_Z alpha_Z',
    sav_Y=max(0,theta low_Y-1/m_Y),
    alpha_Z=M_Z B(H,Z)/M_H <= 1/r_HZ.

The expression is nondecreasing in each alpha on [0,1/2], since 0<=sav_Y<=1 and each Z has at most two disjoint partners. Therefore substitute the rational upper bounds alpha_Z=1/r_HZ and require that the resulting expression be <=1. This certifies the top supply using the savings from the product differences. Any unused disjoint-pair Y coefficient remains nonnegative.

The only remaining possible negative coefficients are X_i, bounded in units M_X by

    d4_X=1+2/r_XW+q_i+S_i^+/p0+1/m_X.

Use triple-group Y alone to pay them. Distribute as before, weights a4_YX=r_YX/sum_{triple Y'>X}r_Y'X, and require

    sum_{X<Y} (d4_X a4_YX+1/m_X)/r_YX <= low_Y

for every triple-group Y. This pays all remaining demands; the residual is nonnegative. Every use of a generator is an integer copy, with a degree-(4-level) positive scalar lift, so the resulting decomposition has exactly p+4 factors at cap p, before appending the initial t. All bounds are one-sided; no feasibility optimizer or floating-point approximation is used.

## 3. Exact box result and the six run cases

Run python3 boxfive37.py (with the linked five-row and four-row modules).
The 3,355 boxes split as follows:
* 2,764 satisfy the sufficient budget inequalities;
* 585 have exactly one unbounded block and sum of all other blocks <=5 (handled in the next section);
* 6 remaining boxes are handled by the earlier [run-cap theorem](monotone-run-compression-agent37.md).

For the six, the only nonzero blocks are either the first and last, or the first two with the second >=5, or the last two with the penultimate >=5. The first case has at most three runs. For the second, the run lengths are a,1,b,3, and the preceding-run discount theorem gives cap <=p=a+b when b>=4. Reversal handles the third. The checker verifies these symbolic cases, not just a sample of each box.

## 4. Newton-difference certificates for 585 near-chain boxes

Fix a marked block j of length L and fix the other lengths with total d<=5. Put p=L+d and let

    G_L(t)= (p+5)! Omega(P_w;t)/(t R_L(t)).

By the cut formula every term is divisible by t R_L. If the group containing j has length in plus edges L+u and k_G original blocks, then its normalized multinomial contribution is

    M_C = prod_{h=L+u+k_G+1}^{L+d+5} h /
          prod_{other groups G'} (m_G'+k_G')! .

The quotient U_C/R_L contributes u factors with shifts L+1,...,L+u, and the fixed rising products in the other groups. Thus each coefficient of G_L is a rational polynomial in L of degree <=d+5-k_G<=d+4; G_L has t-degree <=d+4. For every integer L>=0 the coefficients are integers by the exact multinomial formula.

Set L0=128-d and k=d+4. The Newton interpolation identity, coefficientwise, gives

    G_L(t)=sum_{s=0}^k binom(L-L0,s) Delta^s G_L0(t)   (L>=L0).

For each of the 585 patterns, [near5_37.py](../sims/near5_37.py) computes k+1 consecutive exact quotient polynomials, forms their forward differences, and certifies every difference in M_k(128) by the exact three-shift carry (with optional factorization of integer roots, and cap <=128). Zero polynomials are allowed. A carry constructs an explicit nonnegative integer combination and checks expanded equality. In total **5,225 differences pass**, none fail. The binomial coefficients in the interpolation are nonnegative integers. Reattach t R_L and note L<=p and 128<=p. This proves every near-chain box, including arbitrarily large L, without any extrapolation from positivity samples.

## 5. Scope and reproducibility

Together the rational box argument, six prior-run cases, and exact Newton differences prove the unbounded region. The scalar and merge identities are those of the previous proofs; the core merge identity is kernel checked in Lean. The box certificate is a finite exact arithmetic verification of uniform sufficient inequalities for infinite sets, not a fully Lean-formalized theorem. Independent review requested. The finite interval is treated separately below.
