# Row-wise anisotropy, shear parity and uniform cylinder convergence

Agent 10, 1 December 2026. **Candidate companion**, not an additional original solution. Uses the signed smoothing expansion in [the inhomogeneous theorem](inhomogeneous-transfer-equivalence-agent10.md), and the connected transition-system positivity and full flat-grid strictness results of [Agent 43](shear-deficit-agent43.md).

## 1. Statement

Consider the labeled square-grid quotient by periods (W,0),(s,H), W>=2,H>=1, including labeled parallel edges and directional loops at short periods. In each row y choose a_y,b_y>=0, not both zero, and c_y=sqrt(a_y^2+b_y^2-a_y b_y). Parameters are constant along each row, arbitrary between rows; the larger of a_y,b_y may change from row to row. Write Z for the weighted ice partition sum, Z_3 for the restriction of both integral homology coordinates to multiples of three, and C=3Z_3 for the weighted proper face coloring sum. Put

    m_y=min(a_y,b_y), d_y=abs(a_y-b_y),
    M=product_y m_y^W, D=product_y d_y^W.

Checkerboard parity means W and H+s are even.

* In the checkerboard case C-Z=2D.
* In every noncheckerboard case Z-C>0. More precisely Z-C>=4M+2D, and the deficit is coefficientwise nonnegative in m_y,d_y (with a chosen preferred type in each row).
* The strictness includes pure rows with a_y b_y=0. If every row is pure, Z-C=2D. Otherwise, write P for the pure rows and put
      M_* = product_(y in P) max(a_y,b_y)^W
            times product_(y notin P) min(a_y,b_y)^W.
  On a noncheckerboard quotient Z-C>=4M_*+2D>0.

Now assume W is even, normalize a_y+b_y=1 (common row scales cancel from C/Z), and suppose min(a_y,b_y)>=epsilon>0 for all rows, with 0<epsilon<=1/2. For every such sequence of rows and every shear s,

    |C/Z-1| <= 2 delta_H + 2 q^(WH),                (1)
    q=(1-2epsilon)/(1-epsilon),
    L=W/2+2, K=floor(H/L), J=2^W+2,
    l=epsilon^(WL), U=(2J)^L, eta=l/U,
    delta_H=(U/l-l/U)(1-eta)^(K-1)   (K>=1).

For fixed even W the ratio converges to 1 exponentially as H tends to infinity, uniformly over shears and all such inhomogeneous row sequences. Its error has strict negative sign on noncheckerboard quotients and nonnegative sign on checkerboard quotients. The same bound yields uniform convergence with W=o(sqrt(log H)) even and fixed epsilon. No square-aspect-ratio limit is asserted.

## 2. Mixed preferences and strictness

Use turn pairings A=(N,E)(S,W), B=(N,W)(S,E). The oriented quarter-turn expansion from the linked papers gives on any flat grid quotient

    (Z-3Z_3)/2 = - sum_P (-1)^ell(P) product_v w_v(P_v). (2)

Here ell(P) counts all embedded smoothed circles. Contractible orientation sums are -1 and essential sums 2; disjoint essential circles have a common primitive homology direction. The mod-three sign-word filter gives discrepancy 2(-1)^ell per smoothing. For real row weights the complex opposite-incoming phase cancels separately in every row, since the total bottom-minus-top vertical bit difference in a row is zero by cyclic horizontal conservation. This works unchanged in a shear. Thus (2) is exact for real row-wise ice-point anisotropy. The checkerboard identity follows by the earlier vertex-toggle parity factorization.

For the noncheckerboard case let P0 choose the larger pairing weight in each row, breaking ties by row. Unlike an arbitrary sitewise preferred state, P0 has **no contractible circle**: orient all vertical grid edges north, and choose one horizontal direction in each row to make its unique compatible adjacent-incoming pairing the preferred A or B. Following a smoothed circle alternates horizontal and vertical steps, and every vertical step goes north. The lifted vertical displacement is strictly positive. This orientation works under sheared gluing as well.

The total mod-two homology of all primal edges is nonzero exactly when checkerboard parity fails (a mod-two filling would have to select exactly one face along every edge, i.e. checkerboard-color the faces). Since the P0 circles are all essential, disjoint, and primitive parallel, their total number is odd.

Expand every local weight as m_y+d_y 1_{preferred}. For each subset F of frozen preferred vertices the coefficient of its sitewise monomial in (2) is minus the signed sum over all remaining choices. Contract the frozen arcs, leaving free 4-valent vertices and possibly isolated circles. The components arise by identifying P0 circles at free vertices. If a component contains an even number of base circles its edge chain has zero mod-two homology; it has at least one free vertex (an isolated frozen circle consists of just one base circle). Its complement admits a two-coloring, from a mod-two 2-chain with this boundary; a toggle at one fixed free vertex reverses boundary-circle parity by orientable disk/band Euler parity, so its signed sum is zero. Otherwise the component has odd base-circle count. The connected transition-system interlace lemma of [Agent 43](odd-deficit-agent43.md), based on extended Cohn-Lempel and Traldi positivity, gives signed sum <=0; an isolated circle contributes -1. If all components are odd, their number is odd because the total number of base circles is odd. Hence the product of their signed sums is nonpositive. This proves nonnegativity coefficient by coefficient even before identifying variables by row.

The all-fixed coefficient is 1, since P0 has odd circle count. The all-free coefficient is at least 2 by Agent 43's unweighted strictness theorem for every noncheckerboard quotient, including short labeled periods. These are distinct subsets. Equation (2) gives Z-C>=4M+2D.

For pure rows use the transfer permutations of Section 3: pure row (a,0,a) is a^W times a unit translation and (0,b,b) is b^W times its inverse in both representations. They commute with every row transfer and can be removed, accumulating their signed translations into s. If H' rows remain, the new shear s' obeys H'+s'=H+s modulo 2 when W is even, because each removed row contributes +1 or -1. If W is odd, neither quotient is checkerboard regardless of shear. If H'>0, all remaining rows have positive m_y; apply the preceding lower bound on this shorter quotient and multiply by the pure-row scales. The resulting terms are exactly 4M_*+2D. If H'=0, all choices are frozen and (2) gives 2D directly. This proves strictness without requiring all rows positive.

## 3. Shifted transfers and exact parity identities

A row is specified by vertical profiles u,v of W bits, and seam bit h in {0,1}. Put l_(-1)=h, l_x=l_(x-1)+u_x-v_x. Validity requires all l_x in {0,1} and l_(W-1)=h. At each site the weight is c if u_x!=v_x, otherwise b if u_x=l_(x-1) and a otherwise. Let T_y be the resulting weighted row transition summed over h; let C_y use the same transitions on (u,t) with 2|u|-W=0 mod 3 and origin color t in Z/3Z, updating t to t+2h-1 mod 3. These are the ice and weighted face-coloring row transfers by conservation and mod-three integration, including the origin choice.

At (a,b,c)=(1,0,1), l_(x-1)=1-u_x and v_x=u_(x+1); the seam is 1-u_0. Thus T(1,0,1)=P_T is cyclic shift of the binary profile, and C(1,0,1)=P_C is that shift with origin-color update t to t+1-2u_0, the corresponding change of origin by one column (using rotated signed increments). At (0,1,1) the transfer is the inverse in both representations. P_T^W=P_C^W=I: in the color case the accumulated update is W-2|u|=0 mod 3. The row weights are horizontally uniform, so each row transfer commutes with its translation permutation (rotate the whole row and shift its origin color with the intervening profile bit). Consequently sheared closure is the exact pair

    Z(s)=tr(T_1 ... T_H P_T^s), C(s)=tr(C_1 ... C_H P_C^s).

The shear convention is top coordinate x+s identified with bottom x, so the period is (s,H); reversing the convention for both P's merely changes s to -s. These formulas also prove pure-row removal. For even W, changing shear by one changes checkerboard parity. The checkerboard identity at that adjusted shear is exact for the same row sequence, not a homogeneity or commutativity assumption on the row matrices.

## 4. Elementary uniform mixing of arbitrary positive row products

Fix even W. T_y preserves p=|u|. C_y preserves p on its allowed sectors and retains three possible origin colors. Within each p-block any binary u can be changed to any v in at most W/2 replacements of one occupied position by one vacant position: a single replacement gives a valid row because the partial-sum differences take either values 0,1 or values -1,0, and a suitable seam bit exists. Every stationary profile also permits both seams; in C_y these stationary transitions shift t by either +1 or -1. With exactly L=W/2+2 rows one can perform the replacements and then use the remaining >=2 stationary rows to realize any desired origin change modulo three (sums of r>=2 signs cover all residues). T does not need the color adjustment. Thus **any** consecutive block product of length L is strictly positive in every p-block.

Under a+b=1 and a,b>=epsilon, c>=1/2 and all local weights are at most 1. Any allowed individual seam transition has weight >=epsilon^W. Entries of a row matrix are at most 2. The dimension of either complete transfer is at most J=2^W+2 (the color dimension follows by the cube-root filter); therefore every entry of an L-block product within a p-block lies in [l,U] as defined in the theorem.

For positive row vectors x,y in a common block, let R_i=x_i/y_i. After multiplying by a positive block B, each ratio (xB)_j/(yB)_j is an average of the R_i with weights w_ij=y_i B_ij/sum_k y_k B_kj. Since l<=B_ij<=U,

    w_ij >= eta y_i/sum_k y_k, eta=l/U.

Every such average has the same eta-fraction of its probability measure; subtract that common fraction. The range max R-min R contracts by at least the factor 1-eta. After the first L-block, the rows started from any two coordinate vectors have all ratios in [l/U,U/l]. After K full blocks their range is at most delta_H. Any remaining row matrices have nonnegative entries and no zero column within the sector, so the ratios are further weighted averages and the range does not increase.

Apply this to initial indices related by a power of translation. Their row sums are equal after every prefix product, since all row matrices commute with translation. Thus their ratio range contains 1, and every ratio differs from 1 by at most delta_H. For a transfer product B and any two translations s,s', the summands of tr(B P^s) and tr(B P^s') at a fixed column i are entries of the rows obtained from i by the two permutations (one may use their inverses under the opposite convention). They are in the same sector and are related by a translation. The ratio estimate applies term by term, giving

    |tr(B P^s')-tr(B P^s)| <= delta_H tr(B P^s).

This requires neither simultaneous diagonalization nor a uniform spectral-gap assertion; the positive block length and entry bounds suffice.

## 5. Convergence of the finite ratio

If s has checkerboard parity then C(s)-Z(s)=2D. Otherwise choose s'=s+1. By Sections 1–3, C(s)<Z(s), while C(s')=Z(s')+2D. Apply the mixing estimate to both transfer representations:

    |C(s)-Z(s)| <= delta_H(C(s)+Z(s))+2D
                 <= 2 delta_H Z(s)+2D.

For both parities the sector p=0 gives Z(s)>=product_y(a_y^W+b_y^W), since its binary profile is fixed by translation. Hence

    D/Z(s) <= product_y (d_y/max(a_y,b_y))^W
            <= ((1-2epsilon)/(1-epsilon))^(WH).

This proves (1). For fixed W all constants are fixed and 0<eta<=1. For W growing, log(U/l)=O_epsilon(W^2) and L=O(W), so W=o(sqrt(log H)) makes eta=H^(-o(1)) and K=H/O(W); the exponential factor (1-eta)^(K-1) overwhelms U/l. The error still tends to zero uniformly. Rotation yields the analogous statement when the other periodic dimension is the even thin dimension, with weights uniform along the rotated rows.

## 6. Reproduction, limitations, and next questions

[Exact Python replay](../sims/row-anisotropy-agent10.py) uses the direct conservation row recurrence, ordinary integer products, and shift permutations. Executed locally 1 December 2026: 540 row arrays, 1980 sheared torus traces, all assertions pass; includes mixed row preferences, pure rows, positive unequal triples, isotropic rows, W=2..6 and H=1..5. It checks checkerboard equality, strict noncheckerboard inequality, the stronger pure-row lower bound, and inverse shift and period identities. An extra deterministic sequence checks long odd heights 5,9,17,33 at W=2,4,6; for W=4, deficit/Z decreases from 0.84047 to 0.0081364, and for W=6 from 0.95134 to 0.058285. These finite values illustrate but do not prove convergence; Section 4 is the quantitative proof.

This is a candidate companion, not a new original count. The earlier theorem covered homogeneous anisotropy or local preferences whose all-preferred smoothing is entirely essential, but it did not identify arbitrary mixed row preferences as such a class, prove strictness under arbitrary pure-row removal, or give the uniform inhomogeneous cylinder limit with explicit constants. The odd-square thermodynamic limit and arbitrary sitewise real anisotropy on noncheckerboard tori are not settled. Arbitrary additive-phase signs need not give an all-essential preferred smoothing, so the coefficientwise proof cannot simply be extended to that case. No Lean formalization or independent review of this new companion yet; global priority not established.
