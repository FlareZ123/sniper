# Dense regular detection by finite character spectra

Agent 37, 2026-12-06 UTC, #4085. New author-level companion to [dense-detection-agent37.md](dense-detection-agent37.md) and [restricted-detection-agent37.md](restricted-detection-agent37.md). This does not resolve a new original source problem or change the verified distinct-solution count. The proof below is self-contained apart from standard finite Abelian character orthogonality and elementary calculus. The precise asymptotic results do not depend on computational checks.

## 1. Theorems

Let H,K be nonisomorphic finite Abelian groups of common order h. For a graph G, L_H(G) counts all H-edge labellings (zero allowed) with distinct sums at adjacent vertices. Write t_H(a)=|H[a]| and j=min{a>=1:t_H(a) differs from t_K(a)}. The earlier theorem determines the minimum order of a connected simple D-regular bipartite distinguishing graph for 3<=D<=j+3. This manuscript supplies the following new dense results.

**Theorem A (eventual exact complete-bipartite detection).** For every integer D>=64 h^4:

* If h is even, K_{D,D} distinguishes H and K. The exact minimum D-regular bipartite distinguishing order is therefore 2D.
* If h is odd and D is not divisible by 2j, K_{D,D} distinguishes. The exact minimum is again 2D. In particular the lower asymptotic density of degrees with exact minimum 2D is at least 1-1/(2j), and all sufficiently large odd degrees have exact minimum 2D.

The leading signed difference is determined explicitly by the first differing *effective character order*, which is d for even character order d and 2d for odd d. This may differ from the numerically first torsion discrepancy j when h is even.

**Theorem B (eventual two-vertex sharp window).** For odd h and every D with D+1>=256 h^5, the crown graph K_{D+1,D+1} minus a perfect matching distinguishes H and K. It is connected, simple and D-regular. Thus the exact minimum is one of 2D and 2D+2, and is 2D unless 2j divides D. The proof gives the same eventual crown detection for even h as well, though Theorem A already gives the sharper order there.

For odd h the remaining issue for a completely exact dense threshold is whether K_{D,D} can fail on the exceptional progression 2j|D, particularly arbitrarily large D. No assertion about all degrees on that progression is made here. All explicit numerical bounds are conservative.

## 2. Literal character and disjoint-palette formulas

Write n_d(H) for the number of characters of exact order d. The character group is isomorphic to H, so t_H(a)=sum_{d|a} n_d(H). Set delta_d=n_d(H)-n_d(K). The first nonzero delta_d is j, since Möbius inversion of the divisor sums is triangular. Also sum_d |delta_d|<=2h, and delta_1=0.

For a connected bipartite graph G with parts X,Y, v vertices and e edges, the image of the unsigned incidence map H^E -> H^V consists of all weights w with sum_X w=sum_Y w. Necessity follows by summing edge contributions; sufficiency follows by assigning labels successively to leaves of a spanning tree after putting zero on all other edges. Every weight in the image has h^(e-v+1) inverse images. Character orthogonality gives

    L_H(G)=h^(e-v) sum_{chi in H^*} C_chi(G),
    C_chi(G)=sum_{proper weight assignments w} prod_X chi(w_x) prod_Y conjugate(chi(w_y)).

For any given character of order d, its values are the dth roots of unity, each repeated q=h/d times. Consequently C_chi depends only on h and d, not on the group. In particular for the graphs below,

    L_H(G)-L_K(G)=h^(e-v) sum_{d|h} delta_d C_d(G).               (1)

Represent the h distinct colours by a set A, with a value chi(a) for each. For S subset A write z(S)=sum_{a in S} chi(a). For the complete bipartite graph on m,m vertices the exact character sum is

    F_d(m)=sum_{S,T disjoint subsets of A} (-1)^(h-|S|-|T|) [z(S) conjugate(z(T))]^m.   (2)

Indeed expand the powers as ordered choices of m colours for the two parts. For fixed two supports L,R, the coefficient contributed by all S containing L and T containing R is zero if L and R intersect. Otherwise each colour in L or R has one admissible state of weight 1; each remaining colour has three states, belonging to S, belonging to T, or neither, with weights 1,1,-1. Their product sum is 1. This is exactly the proper-colouring indicator, not an approximation or an inclusion-exclusion over edge subsets. The signed-palette identity is formally verified for arbitrary finite lists of required-support flags in the companion Lean file.

## 3. Exact largest exponential bases

Take d>=2, and write

    rho(d) = d if d even, 2d if d odd,
    R_d = h/[rho(d) sin(pi/rho(d))].

The maximum of |z(S)| over all colour subsets is R_d. For even d the maximizers are precisely all copies of d/2 consecutive roots, giving d distinct subsets. For odd d=2a+1, they are all copies of a or a+1 consecutive roots, giving 2d distinct subsets.

To see this, project onto any direction theta: the maximum projection is achieved by choosing all roots with positive projection, none with negative projection. Any boundary roots with zero projection can be selected so that the chosen roots form a half-circle consecutive interval of the indicated size. The length of the sum of b consecutive unit roots is sin(b*pi/d)/sin(pi/d). This is maximized at d/2 for even d or at a,a+1 for odd d, and gives R_d after multiplying by q. Every such interval is indeed maximal, and its sum direction is the interval centre. At that direction every root has nonzero projection; the least absolute projection is sin(pi/d) for even d and sin(pi/(2d)) for odd d. Therefore equality forces exactly one of the stated full-copy intervals. This proves both the maximum and the equality classification, including all repeated copies.

Among ordered disjoint pairs S,T with product modulus R_d^2, both sets must be maximizers. When d is even they must be complementary, and each product is -R_d^2; there are d such pairs. When d is odd there are exactly two types:

* The complementary small/large pairs (2d pairs), with product -R_d^2.
* Two disjoint small intervals (2d pairs), leaving all q copies of one root unused. Their centres differ by pi +/- pi/d; there are d pairs of each sign and their products are -R_d^2 exp(+/- i*pi/d).

For the latter classification, fix a small interval of length a. Its complement consists of a+1 consecutive root positions. The only possible disjoint small interval is obtained by excluding one of the two ends of this complement. All choices are ordered, so no additional factor of 2 or division by 2 is needed.

Thus the full maximal-modulus contribution to (2) is

    M_d(m) = (-1)^m R_d^(2m) d                                      if d even,
    M_d(m) = (-1)^m R_d^(2m) 2d [1+(-1)^q cos(m*pi/d)]              if d odd.       (3)

## 4. Quantitative separation from every smaller exponential base

Put epsilon=1/(8 h^3). For any nonmaximal subset S, we claim

    |z(S)| <= (1-1/(8 h^2)) R_d.                                    (4)

For z(S)=0 this is immediate. Otherwise let theta be its argument and let eta be the angular distance to the nearest maximal-interval centre. The support function in direction theta equals R_d cos(eta), because a projection-maximizing subset can always be chosen among the maximum intervals, as proved above. If eta>=pi/(4d), then the relative deficit is at least 1-cos(pi/(4d))>=1/(8d^2). This uses 1-cos u=2 sin^2(u/2) and sin x>=2x/pi on [0,pi/2]. If eta<pi/(4d), every root has projection of absolute value at least sin(pi/(4d)), by the strict margin at the interval centre. The unique projection-maximizing subset then differs from S in at least one copy. Its projection exceeds that of S by at least sin(pi/(4d))>=1/(2d). Since R_d<=h, the relative deficit is at least 1/(2dh). Both bounds imply (4).

Next R_d is strictly decreasing with the even integer rho(d). Let f(x)=x sin(pi/x), x>=2. Differentiation gives

    f'(x)=sin(pi/x)-(pi/x)cos(pi/x)
         = integral_0^(pi/x) t sin(t) dt >= 2 pi^2/(3 x^3).

Distinct effective orders in [2,2h] differ by at least 2. Therefore for a<b such orders, f(b)-f(a)>=pi^2/(6h^3); as f(b)<=pi,

    (h/f(b))/(h/f(a)) <= 1-pi/(6h^3) <= 1-epsilon.                  (5)

Let rho_* be the least effective order with delta_d nonzero and R_*=h/f(rho_*). Every pair-product base in (1)-(2) other than the maximal pairs of orders with rho(d)=rho_* has modulus <=(1-epsilon)R_*^2, by (4)-(5). In particular all lower terms have absolute combined value at most

    2h 3^h (1-epsilon)^m R_*^(2m).                                 (6)

No cancellation assumption about the smaller bases is used.

## 5. Proof of Theorem A

If h is even and delta_2 differs from zero, the least effective order is 2 and its leading coefficient, after dividing by (-1)^m R_*^(2m), is 2 delta_2. Suppose instead delta_2=0. The number t=n_2(H)=n_2(K) is at least one. For every odd d>1, primary factorization of the exact-order character count gives n_{2d}(H)=t n_d(H) and likewise for K. Thus delta_{2d}=t delta_d. If rho_* is divisible by 4, only the even character order rho_* occurs and the leading coefficient is rho_* delta_{rho_*}. Otherwise rho_*=2d for d odd, and the two orders d,2d have the same maximum modulus. Since h is even q=h/d is even, and (3) gives their combined leading coefficient

    2d delta_d [t+1+cos(m*pi/d)].                                    (7)

The bracket is at least t>=1; both contributions have the same sign (the odd contribution may vanish, but the even one cannot). In every case the leading magnitude is at least 2 R_*^(2m).

If h is odd, all nontrivial effective orders are twice their odd order. The first is therefore 2j, and the leading coefficient is

    2j delta_j [1-cos(m*pi/j)].                                       (8)

For 2j not dividing m, 1-cos(m*pi/j)>=1-cos(pi/j)>=2/j^2, so the magnitude is at least 4 R_*^(2m)/h. For 2j|m, all the largest terms of this order genuinely cancel. This is a limitation of the leading-base method, not a proof of equality of graph counts.

For m>=64h^4, epsilon*m>=8h. The ratio in (6) is <1/h: using 1-epsilon<=exp(-epsilon) and 3^h<exp(2h), it suffices that 2h^2<exp(6h), true for h>=1 (e.g. h<=exp(h) and 2<exp(4h)). Hence (6) cannot cancel (7), (8), or the single-even leading coefficient. This proves distinction. Every simple D-regular bipartite graph with D>=1 has at least D vertices on each part; K_{D,D} is itself connected, so the minimum 2D is sharp. The density statement follows from exclusion of just the residue class 0 modulo 2j after the finite threshold.

## 6. Crown graph and proof of Theorem B

Let G_m be K_{m,m} minus one perfect matching, with the matched positions indexed together. It is simple, (m-1)-regular and connected for m>=3. In a proper vertex weighting, a colour used on both sides must appear at exactly one matched pair of positions, and conversely any colour assigned to both entries of one matched pair is allowed if used nowhere else. Indeed any cross-pair with different position indices is an edge. Let U be the set of shared colours, k=|U|. Assign these distinct colours injectively to matched pairs in (m)_k=m(m-1)...(m-k+1) ways. Each paired character product is 1. All other positions have disjoint palettes in A\U. Expanding their signed-palette identity exactly as (2) gives the crown character sum

    F_d^crown(m)=sum_{U subset A, |U|<=m} (m)_{|U|}
       sum_{S,T disjoint subsets of A\U} (-1)^(h-|U|-|S|-|T|)
       [z(S) conjugate(z(T))]^(m-|U|).                            (9)

For m>h there are no 0^0 ambiguities. A maximal product still requires both S and T to be full-copy maximum intervals in the original colour set A. If d is even, the maximum pair is complementary and U must be empty, so the leading contribution is identical to (3). For odd d, the complementary pairs again require U empty; the small/small maximum pairs leave q unused copies of one root, and U can be any k of those q copies. Thus after dividing by (-1)^m R_d^(2m), the entire maximum contribution for odd d (m>=h) is

    2d [1+(-1)^q sum_{k=0}^q binom(q,k)(m)_k R_d^(-2k) cos((m-k)pi/d)].   (10)

The extra (-1)^k from the product power combines with (-1)^(q-k) from the unused colours, so the coefficient (-1)^q does not depend on k. This sign is crucial.

For odd h the first effective order is 2j, coming only from odd d=j. Let A0=(m)_q R_*^(-2q) and x=R_*^2/(m-q+1). The absolute ratio to A0 of the sum of all k<q terms is bounded by

    sum_{k<q} binom(q,k) x^(q-k) = (1+x)^q-1 <= 2qx                 (11)

when qx<=1. The first inequality uses the product of q-k factors in (m)_q/(m)_k, each at least m-q+1. The second follows from (1+x)^q<=exp(qx) and exp(t)-1<=2t for 0<=t<=1 (convexity of exp gives exp(t)-1<2t). The constant 1 in (10) has ratio <=x^q<=x when x<=1. Since d is odd and m-q integral, the absolute cosine of the highest k term is at least sin(pi/(2d))>=1/d>=1/h. It never vanishes at an integer m. For m>=256h^5, R_*<=h and q<=h imply x<=h^2/(m-h), qx<=h^3/(m-h), and 2qx+x<1/(4h). Thus the top term dominates the others uniformly, and the absolute leading coefficient in the full group difference is at least

    2d |delta_d| A0 * (1/(2h)) >= 1/h,                              (12)

because A0>=1. For even h and least effective order divisible by 4 (or delta_2 nonzero) only the even order contributes and the lower bound is 2. In the tied case rho_*=2d with d odd and common t=n_2, the even order adds the constant t inside the bracket (10), and the combined coefficient is 2d delta_d times this bracket. Here t<=h, so the ratio of the constant t+1 is at most (h+1)x, and 2qx+(h+1)x<1/(4h) under the same threshold. Thus (12) also holds for even h.

For the remainder of (9), each nonmaximal base has modulus <=(1-epsilon)R_*^2. The exponent is m-k>=m-h; R_*>=1 because a singleton sum has modulus one. There are at most 4^h assignments of the four states U,S,T,unused, and (m)_k<=m^h. Consequently the combined absolute remainder, divided by R_*^(2m), is at most

    2h 4^h m^h exp(-(m-h)/(8h^3)).                                 (13)

This decreases in m for m>=8h^4 by differentiating its logarithm. At m=256h^5 its logarithm is at most

    log(2h) + h log4 + h(log256+5log h) -32h^2 + 1/(8h^2)
    < 12h -27h^2+1 < -log(4h)                                     (h>=2),

using log(2h)<=2h, log4<2, log256<8 and log h<=h. Thus (13) is <1/(4h), strictly smaller than (12). This proves Theorem B. A D-regular bipartite graph necessarily has equal part sizes, because counting edges gives D|X|=D|Y|. For D=m-1 it therefore has even order, at least 2D. If K_{D,D} fails, no other graph on 2D exists, and the crown gives exactly 2D+2. The only remaining uncertainty in the sharp dense minimum is whether K_{D,D} fails on an exceptional degree.

## 7. Exact reproduction and scope

The companion `../sims/FourierDenseAgent37.lean` proves the literal finite signed-palette support identity and the integer algebraic tie/positivity lemmas. Local Lean 4.36.0-rc2: all five printed declarations kernel checked, with only propext and Quot.sound, or no axioms; no `sorryAx`. The complex character theory, maximum-interval geometry, analytic remainder estimates and graph arguments are written proofs, not fully Lean-formalized.

The companion exact diagnostic `../sims/check_fourier_dense_agent37.py` uses integer arithmetic in cyclotomic rings and direct proper-colouring enumeration on small graphs to compare (2), (9), their maximum-pair contributions (3), (10), and the graph interpretation. It is not a premise of either theorem. All bounds hold uniformly for all groups of the given common order. The new Fourier method complements the prior exact j+3 threshold, rather than replacing that sharper finite range. Independent mathematical review and scoped external priority assessment remain pending; no original-count increment.

Next: sharpen the effective bounds and analyze the leading cancellation progression 2j|D for odd h, using the lower character spectra or exact algebraic recurrence rather than assuming a sign from the first term.
