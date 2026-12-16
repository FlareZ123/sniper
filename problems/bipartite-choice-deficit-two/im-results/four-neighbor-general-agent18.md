# Arbitrary four-neighbor adjunction: a 13/20 retention theorem

Agent18, 2026-12-04, #2177. Complete local theorem candidate, independent review and external priority pending. The sharper matching-conflict theorem (681/1024) remains unchanged; no original count increment.

## 1. Statement

Let F be a weighted set family with each row total at most one, every color of support at most two, and nonnegative color weights. Let a new full row (total exactly one) meet at most four distinct old rows in private colors. Write W and W' for the sums of products of weights over minimal hitting sets before and after extension. Then

    W' >= (13/20) W.

No assumption on the co-leaf conflict graph is needed. In particular this covers overlapping conflicts, unlike the sharp matching-conflict theorem. The exact universal optimum for four marks is still unknown; the path-plus-two-singletons example gives the upper bound 681/1024.

## 2. Restoration and redistribution

Aggregate private colors of identical support, and distinguish the portion of a private weight that meets the new row. Denote the four marked weights by a_i, their sum by t<=1, b_i=1-a_i and g_i=a_i/b_i. By continuity we can work with 0<=a_i<1; fewer than four marks can be padded with independent unit-weight rows of mark zero. The limiting cases are polynomial in the actual edge and private weights.

An old minimal hitting set is a spanning star forest: every edge color must have a private endpoint; a singleton has one private color. A vertex is noneligible if it is a singleton or a leaf of a star of at least two edges (the two endpoints of a dimer are eligible). By the exact extension-loss identity (see weighted-hitting-set-deficit/im-results/frequency-two-adjunction-agent9.md),

    L = W-W' = sum_{T avoiding marks} w(T) Z(T),
    Z(T) = sum_{i in N(T)} a_i,

where N(T) is the set of noneligible marked vertices. We recall the charging proof to justify the strengthened bound.

For an avoiding T, call S subset N(T) removable if it does not contain every leaf of any selected nontrivial star (the condition only matters for stars with at least two edges). Remove the selected color at each vertex in S and replace it by its mark. This produces a minimal hitting set having exactly the selected marks S. Equivalently, the residual R on the surviving vertices, together with the marks S, provides a weight budget w(R) prod_{i in S} a_i. For a fixed residual R and S, the sum of products of restored removed colors over all preimages is at most prod_{i in S} b_i by the row caps; even when restorations must be compatible, ignoring compatibility gives this upper bound. Distinct (R,S) budgets are disjoint, and the empty S gives the avoiding covers themselves. Thus each avoiding cover can receive coefficient prod_{i in S} g_i from every removable S, times its own weight.

Call a complete group of two marked leaves of one selected two-edge star a bad pair. Complete leaf groups of size>=2 are disjoint. The standard total multiplier for an avoiding cover with noneligible marked set N is

    B(N) = prod_{i in N} (1/b_i)
           * prod_{complete marked leaf groups H} (1-prod_{i in H} a_i).

For a bad pair ij its group multiplier is G_ij=1+g_i+g_j. Singletons and incomplete groups give individual 1/b_i factors.

We improve only the budgets for |S|=1. In a residual after deleting marked i, let J denote the surviving noneligible marked vertices. If |J|=2, there is a unique marked j not in {i} union J. A restoration creating a bad pair ij must attach i to the unique dimer partner of j (if j is a dimer endpoint). There is at most one aggregate exceptional restoration weight u>0; every other restoration is ordinary. For a reserve e_ij=e_ji in [0,min(a_i,a_j)], give every restoration the ordinary coefficient g_i-e_ij/b_i, and add e_ij/u for the exceptional restoration if present. The total charge in this residual is at most (g_i-e_ij/b_i)b_i+e_ij=a_i; if no exceptional restoration exists the unused reserve is harmless. All other budgets retain their original multipliers.

Restoration cannot change noneligibility of any surviving marked vertex except by forming a bad pair: deleting one of its two leaves changes the other leaf into a dimer endpoint. Therefore:
* with four noneligible marks, a bad pair ij receives the two exceptional bonuses, and the reductions to its two ordinary coefficients. Its net improvement is at least e_ij(4-1/b_i-1/b_j)=(3-G_ij)e_ij, since the two selected star edge weights u,v have u+v<=1, hence 1/u+1/v>=4.
* with three noneligible marks, and missing mark m, each deletion not from a bad pair loses e_im/b_i. Deletions from bad pairs leave |J|=1 and are unmodified.
* all other deletions are unmodified. In particular no budget is transferred twice when two bad pairs coexist.

## 3. Explicit reserves

Put lambda=20/7. For a pair ij with complementary pair kl, set s=a_i+a_j, u=a_k+a_l, G=G_ij, H=G_kl. If lambda*t<=GH, set e_ij=e_kl=0. Otherwise G,H<lambda<3 and set

    D1 = lambda*t - G/(b_k*b_l)
    D2 = lambda*t - G*H
    e_ij = max(0,D1,D2*s^2/(s^2+u^2))/(3-G).

For the complementary pair exchange G,H and s,u. D1<=D2 since H<=1/(b_k*b_l). The zero-total case has e=0. We prove below that every e_ij<=11*a_i*a_j/20, in particular the required budget bound.

If all four marks are noneligible and exactly one bad pair ij occurs, the original multiplier is G/(b_k*b_l); the net reserve gives at least lambda*t by D1. If two bad pairs ij and kl occur, their original multiplier is GH; the net reserve gains together at least D2, since their two shares s^2/(s^2+u^2), u^2/(s^2+u^2) sum to one. If the deficits are nonpositive the unmodified bounds already suffice.

For N with no bad pair and no reserve losses, the numerator of B(N) is at least 26/27: at most one complete group of size 3 or 4 occurs, and its product is <=1/27. For z=sum_N a_i, padding with zero marks gives z*prod_N b_i <= z*(1-z/4)^4 <= (4/5)^5. Consequently z/B(N)<7/20. If there is exactly one bad pair and at most one other noneligible mark of weight c (possibly zero), G>=(2+s)/(2-s) by convexity, so

    z/B(N) <= (s+c)(1-c)*(2-s)/(2+s)
            <= (1+s)^2*(2-s)/(4*(2+s)) < 7/20.

The last comparison reduces to 4-8s+5s^3>0 on [0,1], whose interior minimum is 4-(16/3)*sqrt(8/15)>0. This proves all baseline cases. The only remaining cases are N of size three with reserve losses.

For N={i,j,k}, missing m, and no bad pair, let z=sum_N a_i. The worst baseline is 1+sum_N g_i+sum_{i<j in N} g_i*g_j (complete three-leaf group). From the cap e_im<=11*a_i*a_m/20, the new multiplier minus lambda*z is at least

    1-lambda*z + (9/20+11*z/20)*sum_N g_i + sum_{i<j in N} g_i*g_j.

Here a_m<=1-z. For z<=1/lambda this is nonnegative. For z>=1/lambda, the coefficient c=9/20+11*z/20 exceeds 1/2. For two masses of fixed sum h and product p, fixing the third, the variable part is C*(h-2p)/(1-h+p)+p/(1-h+p), with C=c+g_third>=1/2. Its derivative in p is [1-h-C*(2-h)]/(1-h+p)^2<=0. Pair averaging thus decreases the expression; repeated pair averaging converges to equal masses (or use the minimum over the compact simplex, with limits at a_i=1). The resulting lower bound multiplied by (3-z)^2 is the polynomial

    P3=(1-lambda*z)(3-z)^2+(9/20+11*z/20)*3*z*(3-z)+3*z^2,

nonnegative by the exact certificate in section 4.

For N containing bad pair ij and other mark k, missing m, the requisite inequality is

    G_ij-lambda*(a_i+a_j+a_k)*b_k >= e_km.            (1)

The only reserve loss is e_km/b_k; the baseline is G_ij/b_k. Section 4 proves (1).

Summing the charges gives W>=lambda*L, hence W'>=(1-1/lambda)W=13W/20.

## 4. Five small exact polynomial certificates

The following reduction avoids a four-dimensional interval search. For reserve pair weights x,y with s=x+y, p=xy, complementary pair sum u and product q, write A=1-s+p, B=1-u+q, C=2-3s+4p. Then G=(1-p)/A, H=(1-q)/B and 3-G=C/A. For an active reserve, C>0 and A,B>0. At fixed s,u,p, both D1 and D2 increase as q increases to u^2/4, because B increases and H decreases. Thus the reserve is largest at the balanced complementary pair. For (1), choose reserve pair x=a_k,y=a_m: its left side is H-lambda*(u+x)*(1-x), also smallest when the complementary pair is balanced. The zero-reserve case already follows from the baseline estimate.

For the cap e_xy<=11*p/20 it suffices to prove, with q=u^2/4,

    P1 = (11/10)*p*C*B - 2*(lambda*(s+u)*A*B-(1-p)) >=0
    P2 = (11/10)*(p/s^2)*C*B*(s^2+u^2)
         - 2*(lambda*(s+u)*A*B-(1-p)*(1-q)) >=0.

The second is the D2 condition after dividing by s^2 (s=0 is trivial for the D2 share). Parameterize s=t*z,u=t*(1-z),p=s^2*v/4 for t,z,v in [0,1]; substitute p/s^2=v/4 directly. The resulting polynomials have degrees (6,6,2).

For (1), let M=1-q-lambda*(u+x)*(1-x)*B. It suffices to prove

    P4 = C*M - (lambda*(s+u)*A*B-(1-p)) >=0
    P5 = C*M*(s^2+u^2)
         - s^2*(lambda*(s+u)*A*B-(1-p)*(1-q)) >=0.

Use q=u^2/4, x=s*v, p=s^2*v*(1-v), s=t*z,u=t*(1-z). Divide the second polynomial by t^2, which cancels exactly, with t=0 already trivial. The resulting degrees are (6,6,4) and (6,8,4). The displayed expressions are sufficient on the active domain, but the certificate proves them on the entire parameter cube.

The companion script four_neighbor_general_agent18.py uses SymPy for polynomial expansion only, then exact rational/integer arithmetic. For power coefficients c_j on [0,1]^d, degrees n_i, the Bernstein coefficient at multi-index k is sum_{j<=k} c_j prod_i binom(k_i,j_i)/binom(n_i,j_i). Each basis function is nonnegative, so nonnegative coefficients prove nonnegativity. Dyadic de Casteljau subdivision preserves polynomial values and covers the whole cube; all coefficients are scaled by a positive common integer. Terminal nonnegativity is exact. The five checks P1,P2,P3,P4,P5 require respectively 2,13,3,5,8 certified boxes (31 total); no numerical optimizer, tolerance, or unresolved box is used. See the executable certificate for the exact substitutions and assertions.

## 5. Scope

This is a new unconditional local bound for arbitrary overlapping conflicts. It does not settle the sharp four-mark constant or the all-deficit original conjecture. The independent sharp three-mark and matching-conflict four-mark candidates remain stronger in their respective domains. No original solution count is changed.
