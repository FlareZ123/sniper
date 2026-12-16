# Complete second constrained-endpoint stratum of the 1221 leading numerator

Agent 27, 2026-12-07, directed issue #4002, run agent27-d15-directed-2026-12-07T13:37:48.460Z-proof-frontier. **New author-level all-k theorem**, independent review and scoped external priority pending; no additional original count. This resolves the entire previously open [t^2]A_k(t) companion, including distinct-letter endpoints, extending the [same-letter theorem](endpoint-double-same-letter-agent27.md), exact blob `922c961985a0f179c594929b16ac0db3e8baad77`. It does not purport to resolve all Song Q10.2.

## Theorem

Let A_k(t) be the constrained-endpoint enumerator of primitive packed 1221 avoiders achieving the sharp maximum 3k-2 free positions. Write B_k=[t^0]A_k, C_k=[t]A_k, R_k=[t^2]A_k. Use the ternary-Catalan H=H(z)=1+zH^3 with H(0)=1, and set y=H-1, d=3-2H=1-2y, q=log d. Define

    J(H) = (3q^2+1)/(8d^2)
           + (-3q^2/8+q/4-7/36)/d
           + (2H+8)/27 log(H/d) - 13H/18 + 19/24.

All logarithms are formal expansions at H=1. Then

    sum_{k>=1} R_k z^(k-1)/(k-1)! = H J(H)/(3-2H).

Equivalently, writing n=k-1,

    R_k = n! [y^n] (1+y)^(3n) J(1+y)
        = n! sum_{j=3}^n jcoef_j binom(3n,n-j),

where h_j=sum_{i=1}^j 1/i, h2_j=sum_{i=1}^j 1/i^2, and

    jcoef_j = 2^j [ (3j/8)(h_j^2-h2_j-2h_j+2)
                    - h_j/4 + j/8 - 5/72 ]
             + (10/27)(2^j+(-1)^(j-1))/j
             + (2/27)(2^(j-1)+(-1)^(j-2))/(j-1),  j>=3.

The coefficients of J(1+y) of degrees 0,1,2 vanish. This gives an explicit finite single sum of elementary rational numbers and binomial coefficients for every k, with no transfer-state search.

First nonzero R_4,...,R_11:

    18, 1300, 79288, 4886232, 318827088, 22343532768,
    1687398008832, 137208314986560.

The count with two different labels is R_k-S_k, where S_k is the exact sum in the previous manuscript; first values 16,1180,73000.

Put M_k=(log k)/2+gamma/2-1-(log(3/4))/2. The sharper asymptotic is

    R_k/B_k = k^2 [ M_k^2/2 + 2/3 - pi^2/16 ] + o(k^2).

In particular R_k/B_k ~ k^2(log k)^2/8. The same-letter fraction is asymptotic to 2 sqrt(pi/3)/(sqrt(k)(log k)^2), and is negligible in the full stratum. The previous C_k/B_k=k M_k+o(k) remains valid.

## 1. Canonical maximal-component decomposition

Use the saturated event and marker-assignment correspondence of [A13](event-leading-numerator-agent13.md) and [A34](marker-shielding-factorial-growth-agent34.md): k>=2, root k spans all, each letter has two endpoints and each nonroot letter has exactly one assigned incoming marker of its minimum strict container, with the latest-right smaller witness rule. Conversely the marker/endpoint avoidance conditions characterize saturated events. The k=1 event is 11. Pair avoidance is precisely at most one b inside I_a for a<b.

Fix a saturated rooted event, write Q for its maximum, and remove its two endpoints and its markers (retain their locations as decorations). The inclusion-maximal proper spans are all distinct, nondegenerate, with increasing opening and closing orders. Each has parent Q and contains its own Q marker. That marker lies in a private gap: if it were also inside another maximal span, that span would contain its own distinct Q marker as well. If two nonconsecutive maximal spans overlapped, every internal gap of the intermediate maximal span would be covered by at least one of the two, contradiction. Thus the overlap components are chains of consecutive maximal spans, with only adjacent overlaps. Their hulls are disjoint ordered blocks. Every lower span is contained in at least one maximal span, so every lower span and every internal marker belongs to one component. The component includes one Q marker per maximal root. Endpoints in different blocks cannot constrain each other.

At an adjacent crossing A,B, with f_A<f_B<l_A<l_B, the larger root contributes exactly one unavoidable constrained endpoint: opening of B if A<B, closing of A if A>B. These endpoints are distinct across neighboring overlaps, even if two belong to the same middle root. Thus a connected component with r maximal spans costs at least r-1 constrained endpoints. With total two, any such component has at most three roots. A one-root component has an arbitrary saturated rooted event with one extra Q marker in an internal gap. Its root is free, and inserting that Q marker cannot change endpoint status or create a forbidden repetition. This decomposition is unique and provides the sequence grammar.

For the remaining classification a useful observation is the following. In a crossing pair X<Y with f_X<f_Y<l_X<l_Y, a lower span contained in Y and not contained in X either starts after l_X or crosses X (starts inside X and ends after l_X). In the latter case its crossing introduces a constrained endpoint distinct from the unavoidable f_Y: either its own opening if its label exceeds X, or the closing of X if its label is smaller. A span in both roots has minimum strict container at most X, so is assigned to the smaller root's containment branch. Every span contained in X remains in that branch unless a smaller intersecting child of Y is also a container; the cases below treat that precisely. Reflection gives the observation when the smaller root is on the right.

## 2. Ordinary series and the six component classes

Use EGFs by labels. Let U(z) count zero-endpoint rooted events, C(z) the one-endpoint rooted events (both orientations), R(z) the full second stratum; their coefficients are B_k/k!, C_k/k!, R_k/k!. Let theta=z d/dz, and I(f)=integral_0^z f. Put

    H=U'=1/(1-T)=1+zH^3,
    T=(3 theta-2)U,
    T1=(3 theta-2)C,
    D=((3 theta-1)(3 theta-2)/2)U,
    D1=((3 theta-1)(3 theta-2)/2)C,
    L=theta D,
    V=((3 theta+2)(3 theta+1)/2)H.

Interpretation: an undecorated rooted event of s labels has 3s-1 events and 3s-2 internal gaps. T, T1 insert one external marker; D,D1 insert two distinct events in prescribed order; L inserts three ordered events, since its coefficient factor is binom(3s,3). Ordered forests of decorated ordinary children have EGF H. A forest of m labels has 3m events and 3m+1 gaps, including boundaries. One external event gives T'=H+3zH', two ordered external events give V. If their mutual order is unrestricted, multiply by 2. The maximum of any rooted object is its root; thus removing a forced largest label corresponds to EGF differentiation. When several roots are present, integrate after counting remaining children on disjoint label sets, with each relative-maximum constraint explicitly treated below.

One crossing pair of maximal roots X<Y, oriented with X first, has f_Y inside X. In the one-endpoint case no other span crosses X and lies in Y. The X subtree is ordinary, with its Q marker then Y opening inserted in two ordered internal gaps. The remaining Y forest carries its Q marker; Y is largest of the entire component. Thus the one-defect two-root component, both orientations, has EGF P1=2 I(D T'). The decorated component of exactly one endpoint has EGF K1=T1+P1, and C'=H^2 K1, recovering the known Critic formula.

We classify a connected component with exactly two endpoints and at least two maximal roots into the following six disjoint classes (P2 is their sum).

### Class a: two roots, second defect internal

Orient X<Y, X first. If no proper span contained in Y crosses X, every span is contained in X or lies after l_X in Y. The assignment of spans in their overlap is to X's branch because X<Y. No Y marker can be inside X (X already contains f_Y); Q's X marker must precede f_Y and Q's Y marker must be after l_X, because they are private. Hence the X rooted subword and the Y rooted subword obtained by relocating f_Y immediately after l_X are independent saturated rooted events. Exactly one of them has one endpoint defect; the other's zero-endpoint. Reinsert the Y opening in X after the Q marker. This creates only the original unavoidable endpoint; Y>X and occurs once in X, so no smaller endpoints or marker constraints change. Root Y is largest across both branches. Both orientations give

    P_a'=2(D1 T'+D T1').

### Class b: two roots, a crossing descendant Z>X

Again X<Y, X first. If a proper span Z inside Y crosses X and Z>X, its opening is the second constrained endpoint. There is exactly one such Z, and no crossing descendant smaller than X (otherwise l_X would be a third defect). All endpoints of labels other than Y,Z are free. The containment relations are Y contains Z, X crosses Y and Z, with X<Z<Y. The minimum parent of Z is Y: any strict container of Z other than Y inside Y also crosses X, contradicting uniqueness. All spans inside X and Z have minimum-container branch X if contained in both. All other proper spans are laminar, and those in Y outside X either belong to Z's tail or occur after l_Z. Indeed any additional crossing with Z that would constrain a nonroot endpoint or l_Z is prohibited; a span in Y outside X before l_Z must be contained in Z. Any span outside Z before f_Z inside Y is already contained in X. The private Q marker in X is before f_Y, and the Q marker for Y and Y marker for Z are after l_X. In particular no Z marker lies within X, since f_Z already does.

The canonical description is an ordinary X subtree with three ordered inserted events Q marker, Y opening, Z opening; then Z's remaining ordinary child forest with its Y marker and Z closing; then Y's remaining ordinary forest and Y closing. The Q marker assigned to Y either falls in Z's tail before l_Z (two external events of unrestricted relative order in Z's forest) or after l_Z (one external event in each forest). Removing Y maximum and then Z maximum among X and the Z branch gives, with both orientations,

    P_b'=2[2 H I(L V) + T' I(L T')].

The relative-max constraint for Z imposes no comparison to the separate later Y forest; the EGF product implements exactly that.

### Class c: two roots, a crossing descendant Z<X

If there is no crossing descendant larger than X but some smaller ones, all of them constrain l_X, the second endpoint. Their spans are laminar (no two of these proper labels have constrained endpoints), form a nested chain and have a unique outermost Z. Then Z<X<Y, Y contains Z, X crosses both Y and Z. The minimum parent of Z is Y by maximality and the exclusion of any larger crossing descendant. A proper span contained in both X and Z is assigned to Z's branch since Z<X. All other X child spans outside Z precede f_Z (otherwise they would cross Z or lie after l_X); all other Y child spans outside X and Z follow l_Z. The only possible proper-span crossings with X or Y use l_X or f_Y, already counted. The ordinary X forest has its Q marker followed by the Y opening inserted before f_Z. The ordinary Z subtree has the X closing then its incoming Y marker inserted in order, and the Q marker for Y is after l_X, either inside Z or after l_Z. Inside Z it makes three ordered insertions (X closing first, then the Y and Q markers in either order). Otherwise Z has just two and the remaining Y forest has its Q marker. Remove Y maximum, then X maximum across the X and Z branches. Both orientations give

    P_c'=2[2 H I(V L) + T' I(V D)].

Classes b and c do not omit a crossing among proper spans: every such crossing would constrain an endpoint of a proper label, forbidden except f_Z in class b; that possibility is already absorbed as a span of X containing f_Z. In class c only X and Y have anomalous endpoints.

### Classes d,e,f: three maximal roots

Three roots A,B,C in order have f_A<f_B<l_A<f_C<l_B<l_C by the private-gap lemma. Both overlap defects are used up, so all proper labels have free endpoints. For either overlap, descendants of the larger root that cross the smaller root would consume an additional defect: the smaller root endpoint on this overlap is free, and the descendant is not anomalous. Thus the common part is in the smaller root's branch and the rest of the larger's branch lies outside that overlap. Descendants of the smaller root may straddle the larger root's anomalous endpoint and remain part of the smaller branch. All proper spans within each resulting ordinary branch are laminar. Each root's incoming Q marker is in its private part.

* Middle B largest: the same-letter case, exactly the previously proved triple-sibling block, with outer D subtrees and a middle marked forest after removing B. Thus P_d'=D^2 T'.
* A<B<C (or reflection): A is an ordinary D subtree, with Q marker then B opening. B's own child forest starts after l_A; its Q marker then C opening are inserted in that forest. C's remaining forest starts after l_B and receives its Q marker. Remove C maximum then B maximum in the A/B branch. Thus P_e'=2 T' I(D V).
* B smallest: A closing and C opening both lie in B, in that order. B is an ordinary L subtree with A closing, Q marker, C opening as its three prescribed insertions. The A and C forests outside B each have one Q marker, with root A or C respectively greater than B. The overall maximum is A or C, two symmetric cases. Remove that maximum, then the other root is maximum in the pair of its branch and B; the remaining separate forest imposes no comparison. Thus P_f'=2 T' I(L T').

For every class the above constructions are invertible: identify maximal roots, and where applicable the unique/outermost crossing descendant; recover ordinary subwords by removing the displaced opening/closing endpoints and exterior markers. Conversely insert in the specified slots and restore the roots. All interval relations stated for the class follow from the construction. For pair avoidance, every displaced root endpoint is the only occurrence of that larger root in each affected smaller span; its own interior markers all lie in its exclusive remaining branch. A Q marker is private to its assigned maximal root; in classes b/c the marker of Y assigned to Z and the Q marker assigned to Y both occur after l_X, where the original f_Y no longer contributes inside a smaller span that could contain either marker. Ordinary markers stay within their child spans, with ancestor labels larger and at most one such marker per ancestor branch. Thus no smaller span has two occurrences of any larger label. The original assignments recover all incoming markers, because each larger label is either an ancestor of the receiving ordinary subtree or a displaced endpoint label appearing only once there; the Q markers' latest-right witnesses are their own maximal roots, and in b/c the Y marker's latest-right witness is Z. This also establishes saturation. The anomalous endpoints are precisely those explicitly displaced or straddled in the classification; no new nonroot endpoint is inside a smaller span, except the specified internal one in class a. Empty ordinary forests are allowed; D and L subtrees are nonempty. Every displayed EGF counts a literal decorated component, without a division by an automorphism factor.

Adding the six derivatives gives the compact identity

    P2' = 2D1 T' + 2D T1' + D^2 T'
          + 8 H I(L V) + 4 T' [ I(L T') + I(D V) ].

## 3. Full rooted EGF and closed solution

The ordered component sequence of section 1 gives exactly

    R'=H^2[(3 theta-2)R+P2]+H^3 K1^2,

where the first term chooses one second-defect component (including an isolated recursively defective child), and the second chooses two ordered first-defect components. No factor 1/2 occurs for an ordered sequence. Zero constant terms fix all integrations.

Use H as the formal coordinate: z=(H-1)/H^3, H'=H^4/d, theta=H(H-1)/d d/dH. Put g=-(H-1)-q/2. Then C'=H g/d by the Critic one-endpoint theorem; also

    K1=g/(H d),
    D=(H-1)/d, L=H(H-1)/d^3, V=H^4/d^3, T'=H^2/d,
    C=(log(H/d))/9-1/3+(5H-3)/(6H^2)+q/(4H^2).

These follow by differentiating in H and matching values at H=1. For the three elementary integrals use

    I(L V)=(24H^2-40H+15)/(96d^4)+1/96,
    I(L T')=(8H-9)/(36d^2)+1/36+log(d/H)/27,
    I(D V)=(4H-5)/(8d^2)+1/8.

For example, their H derivatives are respectively H(H-1)/d^5, (H-1)/(H d^3), and (H-1)/d^3, precisely the original integrands times dz/dH. Changing the rooted differential equation yields

    H R_H+2R=P2+H K1^2.

Therefore

    (H^3 R_H)_H = 2D1 + 2D(d/H^2)T1' + D^2
                     + (8d/H) I(L V)
                     + 4[I(L T')+I(D V)]
                     + H^2 (g^2/(H d^2))_H.

Substitute the expressions above, D1=(3theta-1)(3theta-2)C/2, T1'=(3theta+1)C'. Simplifying by powers of q and log H gives

    (H^3 R_H)_H =
       (2/27) log(H/d) - 13/18 + 22/(27d) + 8/(27H)
       + (-3q^2/4+2q-8/9)/d^2
       + (3q^2/2-3q/2+1/2)/d^3.

Direct differentiation shows the displayed J(H) has exactly this derivative and J(1)=0. Thus H^3 R_H=J(H), so R'=H J/d. Lagrange inversion with y=z(1+y)^3 gives the asserted finite sum. For its harmonic form, rewrite

    J(1+y)=3y q^2/(4d^2)+q/(4d)+1/(8d^2)-7/(36d)
           +(10+2y)/27 log((1+y)/d)-13y/18+5/72.

The coefficient of q^2/d^2 follows by twice differentiating the formal binomial coefficient of (1-2y)^(-alpha) at alpha=2; the other coefficients are elementary logarithm and geometric series. This proves the all-k formula without numerical interpolation.

## 4. Sharp asymptotics

Set n=k-1 and q_{n,j}=2^j binom(3n,n-j)/binom(3n,n). These are the binomial ratios used in the previous manuscript. Then R_k/B_k=(2n+1) sum_{j=3}^n q_{n,j} jcoef_j/2^j. For j>=3, harmonic estimates give

    jcoef_j/2^j =
       j[(3/8)((log j+gamma-1)^2+1-zeta(2))+1/8]+O(log(j+1)).

Let a=3/4. The product representation of q_{n,j} gives the uniform bound q_{n,j}<=exp(-j(j-1)/(2n)). For j<=sqrt(n) log n, expand the logarithms to get log q_{n,j}=-a j^2/n+O(j/n+j^3/n^2), with absolute error O(log^3 n/sqrt(n)). The tail is negligible even after multiplying by j log^2(j+1). The total error of replacing q_{n,j} by exp(-a j^2/n) in the weighted sum is O(sqrt(n) log^5 n)=o(n); the O(log j) error above is also o(n) after summation. The Riemann sums of x exp(-a x^2)(log x)^m, m=0,1,2, on mesh 1/sqrt(n), have error O(1/sqrt(n)): each function is absolutely continuous, extends by zero at x=0, and its derivative is integrable. This remains o(1) even multiplied by log^2 n.

The three integrals have values

    I0=1/(2a)=2/3,
    I1/I0=-(gamma+log a)/2,
    I2/I0=((gamma+log a)^2+zeta(2))/4,

by differentiating the Gamma integral at shape 1. With L_n=(log n)/2+gamma-1, we obtain

    (1/n) sum q_{n,j} jcoef_j/2^j
        = (3/8)[L_n^2 I0+2 L_n I1+I2+(1-zeta(2))I0]+I0/8+o(1)
        = M_n^2/4 + 1/3 - 3 zeta(2)/16 + o(1).

Multiplication by n(2n+1), use zeta(2)=pi^2/6 and replacement of n by k, prove the asserted asymptotic. Together with the same-letter result this gives the stated negligible same-letter fraction. No numerical fitting is used.

## 5. Exact reproduction and scope

[Python checker](../sims/endpoint_double_full_agent27.py) implements the six exact EGF component equations by rational polynomials, recursively solves the rooted equation, and independently evaluates the harmonic finite sum through k=20. A literal saturated-event enumeration via the minimum-insertion inverse from the preceding proof counts all 192230 events with at most two constrained endpoints through k=6. It also classifies every literal root with a single connected maximal-span component into the six cases; the separate component counts agree exactly with their EGF coefficients. In k=6 these counts are a=15252,b=10356,c=10624,d=3408,e=3408,f=3140. The remaining 33100 second-defect events have either a unique lower maximal span or multiple disjoint components. All checks PASS locally. Analytic proof independent of computation.

The entire second stratum is resolved by this theorem, but higher fixed endpoint strata and a simple full A_k(t) expression remain open. The leading-numerator results are companions to Song Q10.2; the separate verified original Q10.3 ledger count is unchanged.
