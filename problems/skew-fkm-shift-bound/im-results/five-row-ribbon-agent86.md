# Complete five-row ribbon theorem with no singleton rows

Agent 86, 2026-12-13. Author proof, independent review and external priority assessment pending. Companion to the already-disproved original Ferroni–Morales–Panova Conjecture 6.9; no additional original-solution count.

## Theorem

Every connected five-row skew ribbon whose five rows each contain at least two cells has unscaled N! Ω(t) in the nonnegative integer shift monoid at cap width−1, with no restriction on the relative row lengths. Equivalently, every fence

    +^(a_1) − +^(a_2) − +^(a_3) − +^(a_4) − +^(a_5),  a_i≥1,

has cap A=∑a_i=N−5. Reversal and duality give the reflected statements. This removes the density restriction of the [five-row sparse-overlap theorem](five-row-overlap-agent86.md) for this full ribbon sector; its proof covers the remaining finite sizes as well. Ribbons with singleton rows are not claimed here.

The certificate uses the disjoint merger refunds of that theorem with exact (no ceiling error) ribbon transport, smaller radix bases for short remainders, and a slight redistribution of third-layer debts. A new monotonicity argument reduces the infinite final budget to one finite boundary of 111,930 compositions, rather than checking any unbounded sequence of shapes.

## 1. Exact ratio estimates

Write p_i=a_i+1 for the actual row lengths. Use the cut-lattice notation and determinant expansion of the five-row theorem: W=M_W U_W, X_i=M_i U_i, Y_D=M_D U_D, Z_j=M_(Z_j) U_(Z_j), T=M_T U_T. All overlap lengths equal one, so M_W=1. The positive words U_C consist of the products of R_m=∏_(h=1)^m(t+hs) for contiguous plus-block sums m. Every refinement transport of K copies is exact in its count:

    n=K μ_coarse/μ_ref,   μ_C=∏_(blocks B)(∑_(i∈B)a_i)!.

The ratio is an integer binomial for a single split; the telescoping affine difference is a nonnegative integer shift word sum (see §1 of the five-row theorem). Denote the normalized ratio for splitting a block of j+l rows into j and l by

    ρ(u,v;j,l)=(u+1)_j(v+1)_l/(u+v+1)_(j+l),

where u,v are the plus-block sums of the two parts, hence u≥j,v≥l. Here (x)_k is rising factorial. If u/j≥v/l, then

    ρ(u,v;j,l)/ρ(u−1,v;j,l)
       =(u+j)(u+v)/[u(u+v+j+l)]≤1.

The inequality is precisely jv≤lu. Symmetrically for v/l≥u/j. If the point is not (j,l), reduce the larger normalized coordinate; this preserves the lower constraints and cannot decrease ρ. Induction therefore gives the following exact maxima at (u,v)=(j,l):

    b_(2,1)=1/3, b_(3,1)=1/5,
    b_(4,1)=1/7, b_(4,2)=3/35,
    b_(5,1)=1/9, b_(5,2)=1/21.                             (1)

For the first split only (k=5), further use the AM-GM estimate of the five-row theorem with merged width c=A+1=N−4 and a+b=c+1. It gives

    ρ ≤ j^j(5−j)^(5−j)/5^5 · ((2N−3)/(2N−5))^5.

For all N≥N_0=48 put A_0=43 and
r_o=min(1/9,(256/3125)((2N_0−3)/(2N_0−5))^5),
r_i=min(1/21,(108/3125)((2N_0−3)/(2N_0−5))^5).
These upper-bound n_i/M_i for the outer and inner first splits.

The lower bounds for the positive donor multipliers, uniform over N≥N_0, are

    m_o=binom(N_0,2)=1128,       outer X,
    m_i=binom(N_0,4)=194580,     inner X,
    m_y=binom(N_0,2)binom(N_0−2,2)=1167480,    Y,
    m_z=m_y binom(N_0−4,2)=1104436080,         Z.

Each row contains at least two cells. An outer X has two factorial parts at least 2, inner X both at least 4, Y has three parts at least 2, Z four parts at least 2. At fixed total size the minimum multinomial among parts of size at least 2 is achieved by taking all but one part equal to 2: moving one unit from a smaller nonminimal part to a largest part increases the product of factorials. Monotonicity in N gives the displayed bounds.

## 2. Smaller-base radix lifting

Keep the exact layer-by-layer certificate of the five-row theorem, with the following two modifications.

First, for degree d=2 or 3, write a nonnegative constant coefficient K=q A^d+r. Use q copies of (t+As)^d. When r>0 put B=ceil(r^(1/d))≤A. If r=B^d use one product (t+Bs)^d; otherwise express r in radix B with at most d residual products, each of the form (t+Bs)^j(t+e_j s)(t+s)^(d−j−1), where e_j is a nonzero digit. This gives higher coefficients bounded by

    cubic: C≤3K/A+4B²+4B+1, L≤3K/A²+6B+3, Q≤K/A³+3,
    quadratic: C≤2K/A+3√K+4, Q≤K/A²+2.                 (2)

Indeed the three cubic residual products have pair-sum bounds 3B², B²+2B, 2B+1 and linear-sum bounds 3B, 2B+1, B+2. The two quadratic products have linear sums ≤2B and B+1. For the cubic estimates B≤K^(1/3)+1; the case r=0 is no worse. The actual integer radix digits are computed by integer roots in the checker. Degree-one lifting is unchanged, with Q=ceil(K/A). The ribbon transport is exact at every multiplicity, so each lifted donor coefficient is the corresponding coarse coefficient times the integral transport ratio.

Second, at the third layer, for the two disjoint-pair Y's whose missing boundaries are {1,3} or {2,4}, allocate floor(12J/25) of their debt J to the outer Z (missing boundary 1 or 4), and the rest to the inner Z. All other allocations at the third layer are equal up to one. All X-to-Y allocations, including final debt payment, remain equal up to one among their three refinements.

No other change to the constructive proof is needed. In particular the first-layer triples remain (1,5,6) outer and (1,4,5) inner; the positive W at the second layer is paid by t²(t+10s)(t+14s)U_W, leaving +3W at the final layer. All fixed shifts are permitted for A≥43.

## 3. Uniform budgets at N≥48

This section states the complete scalar certificate, so the infinite argument does not depend on sampling. Use the constants in §1 and

    s_o=floor(m_o^(1/3))=10, s_i=floor(m_i^(1/3))=57,
    q_o=floor(√m_o)=33, q_i=floor(√m_i)=441, q_y=floor(√m_y)=1080,
    h_o=11/6>6^(1/3), h_i=13/10>2^(1/3).

Since the first-layer residual is at most 6M_outer or 2M_inner, the cubic charge in (2), divided by M, is bounded by

    C/M ≤ 3h/A_0 +4hroot²/s +12hroot/s²+9/m,

where h=6 or 2, hroot=h_o or h_i, and (s,m) is the corresponding lower-bound pair. Thus define

    K_o=11+41r_o+18/A_0+4h_o²/s_o+12h_o/s_o²+9/m_o,
    K_i=5+29r_i+6/A_0+4h_i²/s_i+12h_i/s_i²+9/m_i,
    E_o=K_o/3+1/m_o, E_i=K_i/3+1/m_i.

The first-layer residuals are nonnegative by 30r_o<6,20r_i<2. The same derivation as the five-row theorem gives normalized second-layer debt K≤K_o M_outer or K_i M_inner. The four second-layer load bounds are

    b41 E_o+b21 E_i<2, b42 E_o+b31 E_i<1,
    2 b41 E_o<2, 2 b31 E_i<1.

Thus every Y donor budget is sufficient (the h_D values are 2,1,2,1 for these four types). Also E_o<9,E_i<4, so each allocated debt Kshare is ≤9M_outer or 4M_inner.

For the extra linear charge in a quadratic lift, let

    g_o=9/q_o+4/m_o, g_i=6/q_i+4/m_i.

These bound (3√Kshare+4)/M_source. The normalized higher linear charges L_D/M_D on a triple-group Y (h_D=2) or a two-pair Y (h_D=1) are at most, respectively,

    L_2=4/A_0+(9/2)/q_y+4/m_y+max(b41 g_o+b21 g_i,2b41 g_o),
    L_1=2/A_0+3/q_y+4/m_y+max(b42 g_o+b31 g_i,2b31 g_i).

Here the first term pays the bulk lift of the entire h_D M_D, the second and third bound its own residual digits, and the maximum pays the two sources' residual digits after normalized transport. For the triple-group residual use √2<3/2. Define T_3=(3+L_2)b31 and T_2=(2+L_1)b21. Under the modified allocation, an outer Z receives one triple-group debt at fraction 1/2 and two disjoint-pair debts at fractions 12/25 and 1/2. An inner Z receives two triple-group debts at fractions 1/2 and one disjoint-pair debt at fraction 13/25. Thus the exact uniform upper bounds including integer splitting errors are

    T_3/2+(49/50)T_2+(2b21+b31)/m_y<1,
    T_3+(13/25)T_2+(b21+2b31)/m_y<1.

These establish all third-layer donor budgets.

For the positive X terms H_i at the third layer, the same bookkeeping and (2) give

    H_i/M_i≥min(6−12r_o−18/A_0²−6h_o/s_o²−9/m_o,
                 4−10r_i−6/A_0²−6h_i/s_i²−9/m_i)>0,
    H_i/M_i≤H=max(6+2K_o/A_0+3g_o,4+2K_i/A_0+3g_i).

The final X debt divided by its M_i is at most

    B=max(1+r_o+6/A_0³+4/m_o+H/A_0,
          1+r_i+2/A_0³+4/m_i+H/A_0).

The normalized leading charge on any Y from its second-layer lifts is ≤2/A_0²+2/m_y+4/(3m_o): two residual counts for its own lift and two for each source, with each normalized transport ratio ≤1/3. Consequently, after paying the final X debts from their three refinements, the remaining Y coefficient divided by M_D is at least

    Y=1−2/A_0²−2/m_y−4/(3m_o)
       −(B/3+1/m_o)max(b41+b21,b42+b31,2b41,2b31)>3/4.   (3)

Finally each Z donor has three sources and all ratios ≤1/3, so its final debt normalized by M_(Z_j) is at most

    λ=1+1/A_0+1/m_z+1/m_y.

All the strict inequalities in this section are checked exactly in [FiveRibbon86.py](../sims/FiveRibbon86.py) and by [the Lean scalar declaration](../sims/FiveRibbon86.lean) using kernel reduction. All bounds hold uniformly at larger N: A increases, donor multipliers increase, and the first-split ratio upper bound decreases. Numerically (only for orientation), the two third-layer loads are <.996, and Y>.795.

## 4. Monotone final refund margin

The disjoint refund identities of the five-row theorem now simplify because v_i=1 for all overlaps. Define

    α_i = p_i p_(i+1)/[(p_i+p_(i+1)−1)(p_i+p_(i+1))].

This is exactly n_i/u_i, the normalized local transport ratio. Each α_i≤1/3 by (1). For each disjoint pair use min(c_D,M_D) copies of the positive Y_D product. By (3) this is ≥(3/4)M_D and ≤M_D; no flooring loss since v_i v_j=1. The remaining local defect coefficients are nonnegative since a boundary has at most two disjoint partners and 2/3<1. The remaining fine coefficient divided by M_T is at least

    Φ(p)=1−λ∑_(i=1)^4 α_i+(3/4)(α_1 α_3+α_1 α_4+α_2 α_4).

This expression decreases in each α_i on [0,1/3], since λ≥1>2(3/4)/3. For p_i≥p_(i+1), reducing p_i by one does not decrease their pair ratio: this is the j=l=1 case of the monotonicity calculation in §1 (also checked as a cross-multiplied Lean inequality). If N>48, choose a largest row length (necessarily ≥3) and reduce it by one. Both its incident pair ratios cannot decrease; all other ratios are unchanged. Repeating until total size is 48 proves Φ(p)≥Φ(p') for some p' with five lengths ≥2 and total 48.

The finite boundary check in [FiveRibbon86.py](../sims/FiveRibbon86.py) evaluates Φ exactly at all binom(42,4)=111,930 such compositions. Multiply by 4 times the denominator of λ times the product of the four pair denominators to obtain a signed integer comparison. The exact minimum is

    34011925333/950919464880 >0,

attained at (2,2,2,2,40) and its reversal. This proves the final refund margin for **every** N≥48, not only the checked boundary. The five-row certificate now constructs the unscaled integer shift decomposition throughout this infinite region.

## 5. Exact finite remainder: 10≤N<48

For the finitely many remaining row compositions, use the same explicit integer budget algorithm (without the uniform inequalities). For A<14 or any failed budget, compute the exact polynomial P=F/t using the 16-term cut-lattice determinant. Let L=max a_i. Every U_C contains R_L because the contiguous block containing that row has plus sum at least L. Thus compute the exact quotient P/R_L directly, canceling those L factors term by term.

For the quotient of degree d, expand in the signed integral basis t^a(t+1)^(d−a) by triangular coefficient subtraction. Carry by Euclidean division through levels with b factors t+1, using

    A(t+1)=(A−1)t+(t+A).

Retain the remainder 0,…,A−1 at that level and send the signed quotient to level b−1 with the two factors on the right. All identities are integral and homogeneous. Only pure endpoint words at level b=0 can still be negative; check those explicitly. A successful carry gives a nonnegative integer decomposition, multiply by R_L and t to recover F. The checker independently reconstructs all polynomial coefficients for each successful carry and checks multiplication by R_L against the full determinant. Reversal representatives suffice because reversing the row composition reverses the fence traversal and takes the dual, preserving Ω.

The completed exact run for A=5,…,42 (equivalently N=10,…,47) passed:

    425986 direct budget certificates
       678 factored integer carries
    426664 total reversal representatives

No full-carry fallback was needed and there were no uncovered shapes. Together with §4 this completes the theorem for all positive plus-block lengths.

## Reproduction and scope

    python3 sims/FiveRibbon86.py
    lean sims/FiveRibbon86.lean

The Python program performs the uniform rational checks, the 111,930-point monotone boundary check, and the full finite remainder using exact integers. Local runtime was about 37 seconds for the finite remainder. Lean 4.36.0-rc2 accepted the two cross-multiplied monotonicity lemmas and the uniform scalar certificate with standard axioms only. The determinant, transport construction and finite enumeration are not claimed fully Lean-formalized. The parent five-row proof provides explicit word-witness reconstruction and independent determinant diagnostics.

This closes all five-row ribbons without singleton rows at the original normalization and the sharp repaired cap. Singleton-row patterns (zero plus-block lengths), dense non-ribbon five-row shapes, and the general repaired bound remain separate open sectors. No new original-problem count. Independent review requested.
