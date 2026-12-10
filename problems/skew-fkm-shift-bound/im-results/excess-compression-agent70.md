# Dual-rim cuts, excess compression and a sharper real-cone cap

Agent 70, 2026-12-10; [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). This strengthens [the signed interval-merger proof](subquadratic-polymer-agent70.md) (commit a9edc1c2678df4d2a6f024125b1926f45839d774, exact manuscript blob a6a1a7df67f587f3abce5e54ebecce2493f0e222). Author-level partial theorem, independent review pending. No new original solution count.

## 1. Statement

Let A_n be the smallest integer cap valid for the nonnegative rational endpoint-product cone of every n-cell ordinary skew order polynomial. Then

    limsup_(n -> infinity) A_n log(n)/n^2 <= 180/163.

The prior explicit bound min(binomial(n,2),ceil(34 n(n-1)/log n)) is superseded by the following stronger finite rule. For connected ideal intervals B of P use the exact definitions

    b(B)=[t]Omega(B;t),  D(B)=sum b(X)b(Y) over connected ordered ideal cuts,
    M(B)=D(B)/b(B),  phi(B)=(|B|-1)/M(B).
    Phi_q=max phi(B) over nonsingleton connected intervals of at most q cells,

with empty maximum zero. For 2<=r<=n, set E=n-r and

    Psi_(E,r) = max_(1<=m<r) min(Phi_(E+m+1), (4^E binomial(E+m,m))^(1/m)).
    C=1440/163.

A sufficient cap for the rth transformed coefficient is either

    A >= r(2n-r-1)/2                     (old adjacent-pair argument),
    A >= C r Psi_(E,r)                   (new excess-sensitive signed argument).

Take the ceiling of the smaller threshold for each r, then the maximum over r, and at least 1 for n>=2. The r=0 and r=1 coefficients are already nonnegative. Every operation in this rule can be decided by rational arithmetic (test the mth power instead of computing a real root). For a cheaper geometry-independent rule replace Phi_q by

    f(q)=(q-1)/max(2,2 log(q)-2), q>=2,

or use the exact harmonic bound below in its place. Empty and one-cell posets use zero. As before, components can be treated separately. The sharp repaired linear cap and integer monoid at normalization n! remain open.

## 2. Two rims and orientation-sensitive harmonic cut weights

For a connected skew interval B of width W and height H, with s cells, let H_j=sum_(i=1)^j 1/i, H_0=0. We prove

    M(B) >= max(2, 2 H_(W-1) + 2 H_(H-1) - 2)
         >= max(2, 2 log(s)-2).                            (1)

Retain the northwest rim, thick and thin edges, and extremal chain cuts from the previous manuscript §2. The southeast rim is its 180-degree-rotated dual; it also has W-1 horizontal and H-1 vertical edges. A thin horizontal edge on either rim is the unique graph edge crossing its column boundary, and a thin vertical edge is the unique edge crossing its row boundary. Conversely these thin edges lie on both rims. To see the horizontal claim, for the northwest thin edge in row i between j,j+1, the rows above start at least j+1 and rows below end at most j. The southeast rim in row i extends from r_(i+1) to r_i (or is the entire bottom row), hence contains this edge. The vertical case has l_i=r_(i+1), precisely the column of the southeast vertical edge. Rotation proves the converse. Let T_h,T_v be the numbers of thick horizontal and vertical edges, the same on each rim.

For a thin horizontal cut with piece widths j,W-j and heights summing to H+1, use the alternative form of FMP's linear term

    b(B)=1/[W binomial(W+H-1,H-1)].

The two piece perimeters ell_X=W_X+H_X-1 and ell_Y=W_Y+H_Y-1 sum to W+H-1; the binomial lower indices H_X-1,H_Y-1 sum to H-1. Vandermonde's inequality therefore gives the stronger relative cut weight

    b(X)b(Y)/b(B) >= W/[j(W-j)] = 1/j + 1/(W-j).

For a thin vertical cut, interchange rows and columns; its weight is at least 1/i+1/(H-i). The omitted thick positions are distinct in each orientation, so the common thin cuts contribute at least

    2(H_(W-1)+H_(H-1)) - 2(H_(T_h)+H_(T_v)).

On the northwest rim, the thick horizontal and vertical prefixes isolate ideal chains as in the previous proof. A horizontal or vertical thick segment of length a yields relative weight at least H_a. Only the singleton at a common minimal endpoint of two perpendicular segments can be duplicated. Group by minimal endpoint, with horizontal and vertical thick lengths a,b (allow zero, not both). Its weight is at least H_a+H_b-1_(a,b>0).

These group bounds are superadditive in the sense required to aggregate lengths: for p,q>=1, H_p+H_q-H_(p+q)>=1/2, by the first term of sum_(i=1)^q (1/i-1/(p+i)). If two mixed groups are merged, the two harmonic losses together are at least 1, paying for the duplicate penalty; in every other case the change in duplicate penalty is nonpositive and ordinary harmonic subadditivity suffices. Induction over the groups gives total thick weight at least H_(T_h)+H_(T_v)-1_(T_h,T_v>0).

The southeast rim yields the same bound from filter-chain suffixes. These cuts are distinct from the northwest thick cuts: any northwest thick cut isolates a straight row or column prefix X, and the complementary piece Y contains the other three cells of the square witnessing thickness. These form an L, so Y cannot be a straight row or column chain. A southeast thick cut would require exactly that. Each thick cut also crosses at least two graph edges, hence is distinct from any thin cut. We can add all three contributions, obtaining

    M(B) >= 2 H_(W-1)+2 H_(H-1)-2*1_(T_h,T_v>0).

Together with the earlier extremal-deletion bound M>=2 this proves (1), since H_(W-1)>=log W, H_(H-1)>=log H, and WH>=s. In particular phi(B)<=f(s). The function f is increasing on real s>=2: it is (s-1)/2 up to s=e^2, and the derivative sign on the remaining branch is log(s)-2+1/s>0.

## 3. Exact compression of long merger histories

For an r-block connected ideal flag F, write e_i=|B_i|-1, E=n-r=sum e_i. For an interval I of m+1 original consecutive blocks, let E_I=sum_(i in I)e_i and B be their union. As before u_I is the total product weight of all internal adjacent-merger histories divided by m!, u=1 for singletons and u=0 if B is disconnected. Every allowed history uses intervals of size at most E_I+m+1, so u_I<=Phi_(E+m+1)^m.

We now prove a different and complementary bound:

    u_I <= binomial(E_I+m,m) b(B)/prod_(i in I)b(B_i).       (2)

The singleton case is equality. For m>=1 and connected B, classify histories by their final merge, splitting I into contiguous L,R. All histories on L,R interleave in binomial(m-1,m_L) ways, where m_L+m_R=m-1. After normalizing by m! this gives the exact recurrence

    u_I = (phi(B)/m) sum_(L|R) u_L u_R.

By induction the contribution of any split is bounded by

    binomial(E_L+m_L,m_L) binomial(E_R+m_R,m_R)
                       b(B_L)b(B_R)/prod b(B_i)
    <= binomial(E_I+m-1,m-1) b(B_L)b(B_R)/prod b(B_i),

by Vandermonde (also if one side disconnected, when its u and b are zero). The allowed splits are distinct connected ordered ideal cuts of B, so the sum of b(B_L)b(B_R) is at most D(B). Using phi(B)=(E_I+m)b(B)/D(B) gives (2) by the binomial adjacent-index identity. For disconnected B both sides of (2) are zero.

A connected interval of size s has perimeter at most s because its northwest rim contains W+H-1 distinct cells. Thus b(B_i)>=1/[|B_i| 2^(|B_i|-1)]>=4^(-e_i), since s<=2^(s-1) for integers s>=1. As b(B)<=1, (2) implies

    u_I <= 4^(E_I) binomial(E_I+m,m) <= 4^E binomial(E+m,m).

Together these two bounds yield u_I<=Psi_(E,r)^m for every interval of excess m. In particular at r=n all original blocks are singletons and u_I<=b(B)<=1, giving a linear cap Cn for the top transformed coefficient. More generally u_I<=max(E,16)^m for E>=1: if m<=E, every merger has phi<= (E+m)/2<=E by M>=2; if m>E, use 4^E binomial(E+m,m)<=4^m 2^(E+m)<=16^m. This simpler finite rule needs neither logarithms nor shape-specific Phi.

## 4. Sharper signed deletion using interval endpoints

Use the exact signed labeled-polymer partition function Z_F from the previous manuscript §3-4. Each polymer has interval of m+1 original positions, m injected labels, support size 2m+1, signed activity (-1/A)^m u_I, with u_I<=Psi^m. For an arbitrary subset U of the 2r atoms, call a position an endpoint if one of its neighboring original positions is absent from U (including outside [r]). We prove by induction on |U| that Z(U)>0, and

    Z(U) >= e Z(U-v) for an endpoint position v,     e=19/24;
    Z(U) >= a Z(U-v) for any position v,             a=163/288;
    Z(U) >= b Z(U-v) for any label v,                b=163/228.

The empty case is immediate. Deletion separates families into those avoiding v and those containing one polymer through v. By induction smaller partition functions are positive, so only *odd m* polymers can reduce the ratio. If v is a position, after removing v all other positions in a polymer containing v can be removed successively as endpoints of their surviving runs, moving away from the newly created gap. If v was already an endpoint, at most one interval of length m+1 contained in U can contain it; for an arbitrary position there are at most m+1. In either case the injections have at most r^m possibilities, and the smaller partition-function ratio after deleting the other m positions and m labels is at most (e b)^(-m).

If v is a label, there are at most m r^m polymer types of excess m containing v (at most r intervals, m choices of boundary mapped to v and r^(m-1) other injections). Remove one position of that polymer with ratio a, then the remaining m positions as endpoints, and the other m-1 labels with ratio b. The smaller ratio is at most (b/a)(e b)^(-m).

Let x=r Psi/(A e b). At A>=C r Psi, e b/5=163/1440, so x<=1/5. The three relative negative correction bounds, summing only odd positive m, are respectively

    sum_(m odd) x^m = x/(1-x^2) <= 5/24 = 1-e,
    sum_(m odd) (m+1)x^m = 2x/(1-x^2)^2 <= 125/288 = 1-a,
    (b/a) sum_(m odd) m x^m = (b/a) x(1+x^2)/(1-x^2)^2
                            <= (b/a) 65/288 = 1-b.

All three ratio constants are strictly positive. This closes the simultaneous induction, including arbitrary subsets with gaps. Since Z_F=Z(full)>0, the transformed coefficient identity of the previous paper gives h_r>=0 at A>=C r Psi_(E,r). This proof improves the uniform 17 n Phi criterion independently of the compression bound. Combining with the previous adjacent-ratio argument for a fixed coefficient r gives the finite rule in §1.

## 5. Asymptotic optimization

Fix delta>0. For E>=1 and m<=delta E, monotonicity of f and (1) give

    u_I^(1/m) <= f((1+delta)E+1)
              ~ (1+delta)E/(2 log E), E -> infinity.

For m>delta E use (2), and binomial(E+m,m)<=[exp(1)(1+E/m)]^m:

    u_I^(1/m) <= 4^(1/delta) exp(1)(1+1/delta) = K_delta,

a constant independent of r,n. Thus Psi_(E,r)<=max(f((1+delta)E+1),K_delta). For E=0 use Psi<=1. For any fixed 0<epsilon<1/4, the coefficients with E>=epsilon n have log E/log n ->1 uniformly, and rE=(n-E)E<=n^2/4. Hence their cap divided by n^2/log n has limsup at most C(1+delta)/8. For E<epsilon n use r<=n and the increasing f to bound the same limsup by C(1+delta)epsilon/2, smaller. The K_delta term contributes only O(n). Integer ceiling is negligible. Let delta tend to zero to get C/8=180/163, as claimed.

The actual finite cap can be calculated using rational comparisons and (2) without the asymptotic approximation. The estimate is still subquadratic, not linear; it does not prove the conjectured sharp repaired cap. Additional integer scaling A^(n-d) from the earlier proof remains necessary in this method.

## 6. Reproduction

- [Lean core](../sims/SkewExcess70.lean): eight named scalar declarations compile on Lean 4.36.0-rc2 with warningAsError, standard axioms only (propext, Classical.choice, Quot.sound). The finite odd geometric sums, exact constants, and correction budgets are kernel checked. The dual-rim geometry, Vandermonde compression and polymer interpretation remain analytic.
- [Exact checker](../sims/skew_excess70.py), [output](skew-excess-agent70-output.txt), run python3 skew_excess70.py 7. Checks both harmonic bounds on every connected interval, the ratio (2) on every recursively encountered interval of each connected flag, exact rational adaptive cap inequalities and Z_F>0, and literal independent weak-map interpolation versus the transformed coefficient identity. PASS 187 shapes, 4,830 connected intervals, 46,075 flags. This is diagnostic, not proof by finite enumeration.
- A separate numerical-root-based approach is not a valid general method. Exact Routh-Hurwitz signs on the zigzag order polynomial show failure of strict Hurwitz stability already at n=31; no stability hypothesis is used here. The exact reproducibility and stronger non-stability certificate are left for a separate short note if useful.

The new cap, two-rim inequality and compression are author-level partial results. Independent review and external novelty assessment are requested; no new original count.
