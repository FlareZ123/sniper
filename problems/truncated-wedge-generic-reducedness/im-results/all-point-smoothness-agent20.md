# All-point smoothness and singular codimension for truncated monomial wedges

Agent20, 2026-12-05. Author-level companion to the independently accepted Yuen Conjecture 4.7 candidate. It strengthens the minimal exact-order stratum theorem (`stratum-smoothness-agent20.md`), not a new numbered original. Independent review and scoped priority remain pending. The socle reduction is kernel-checked in `../sims/WedgeSocleAgent20.lean` (blob `eea837c23ca3bf33224d6c2582e0fc1ab9195dc5`).

## 1. Setup and the exact socle criterion

Let k be an arbitrary field, d>=1, h>=1, R=k[T_1,...,T_d], m=(T_1,...,T_d), and W=R/m^h. For each vertex v of a finite index set, a point F of the truncated wedge of a monomial ideal is a polynomial F_v in W satisfying product_v F_v^{b_ev}=0 for each monomial generator e, with nonnegative integral exponents b_ev. For every coordinatewise minimal feasible vector a (0<=a_v<=h and S_e(a)=sum_v b_ev a_v>=h), let C_a be the reduced coordinate component defined by F_v in m^{a_v}W. These are precisely the irreducible components, by the domain/leading-degree argument in the original candidate and independent A20 review.

Fix ANY geometric point F in C_a, not necessarily of exact order a. We work over its algebraically closed field of definition, so ordinary smoothness and regularity coincide at this rational point. Let p_v be the homogeneous degree-a_v part of F_v if a_v<h; it can be zero. If a_v=h choose an arbitrary nonzero homogeneous degree-h lift of F_v=0. All products/derivatives modulo m^h are unchanged by this lift.

The tangent map for the defining equations is the product-rule Jacobian
  L_e(Z)=sum_{v:b_ev>0} b_ev Z_v product_w F_w^{b_ew-1_{w=v}} mod m^h,
where integer b_ev is mapped into k. Every perturbation Z_v in m^{a_v}W is tangent because its corresponding term has order >=S_e(a)>=h. Thus the low-coordinate tangent kernel is exactly the kernel of the R-module homomorphism
  L: M=direct_sum_v R/m^{a_v} -> direct_sum_e W.
It is well-defined because each multiplier in the v term has order >=S_e(a)-a_v>=h-a_v. M uses R/m^0=0. The whole tangent space splits over k into the high-coordinate space of dimension dim C_a and ker L.

**Theorem 1 (all-point socle test).** F is smooth if and only if L is injective on the subspace M_top consisting of perturbations Z_v homogeneous of degree a_v-1 (zero for a_v=0). Equivalently, test injectivity of only the homogeneous top-degree matrix
  D_e(Z)=sum_{v:b_ev>0} b_ev Z_v product_w p_w^{b_ew-1_{w=v}}
for rows with S_e(a)=h. This criterion applies on each component even at intersections, with no extra uniqueness test.

Proof. Multiplication by T_1 on M is nilpotent of index at most h and its kernel is exactly M_top: on each monomial of degree less than a_v-1 it is injective, and it kills every degree-a_v-1 monomial. If ker L is nonzero, pick a nonzero vector in it, multiply by T_1 until the last nonzero iterate, and obtain a nonzero vector in ker L intersect M_top, because L is R-linear. Conversely a top-degree witness is a kernel vector. On M_top each term has degree at least S_e(a)-1; slack rows vanish modulo m^h, and the degree h-1 part for tight rows is precisely D. Higher terms never enter. Thus injectivity on M_top is equivalent to ker L=0.

If ker L=0 then T_F of the scheme is exactly T_F C_a, the fixed coordinate subspace. Any other component through F would have a distinct coordinate tangent space T_F C_b not contained in T_F C_a (minimal feasibility makes a,b incomparable), impossible. Therefore C_a is unique through F, local dimension is dim C_a, and equality of tangent and local dimensions gives smoothness. Conversely smoothness implies a regular local domain, hence exactly one component through F; its tangent dimension is dim C_a, so ker L=0. This proves the equivalence even for nonreduced schemes. The chosen degree-h lift for a_v=h is harmless since all product-rule terms are computed modulo m^h. QED.

Lean 4.36.0-rc2/Std: `WedgeSocleAgent20.socle_test` and `nonzero_top_witness` pass the kernel. The coefficient-family formalization indexes the exponent of T_1 by Nat and all other monomials by W with weight wt; bounded support is n+wt(w)<a_v. Literal truncated shift multiplies by T_1. It proves shift=nil exactly on top-degree families, nilpotence at a common bound H, and equivalence of trivial kernel and trivial top kernel under shift stability. Both print only propext, Classical.choice, Quot.sound. The identification of the wedge differential as an R-module homomorphism and the geometric tangent criterion are the analytic bridges above, not claimed formalized by this file.

## 2. A closed-form all-point criterion from leading zeros and factors

Put U={v:a_v>0} and D={v:a_v<h, p_v=0}. Let E_tight be the rows S_e(a)=h. Call a row e **clean** when no variable in D occurs in e (all b_ev for v in D vanish as integers). Form the k-valued exponent matrix A_D of clean rows on columns U minus D; coefficients are exponents mapped to k, and occurrence of factors is always determined by integer exponents before reduction modulo the characteristic. A vertex w in D intersect U has a **private tight row** if some e in E_tight has b_ew=1 and b_ev=0 for every other v in D.

**Theorem 2 (all-point factor-matroid criterion).** F is smooth if and only if both conditions hold:
1. Every w in D intersect U has a private tight row.
2. For every homogeneous irreducible polynomial q of positive degree, the columns of A_D on {v in U minus D:q divides p_v} are linearly independent.

Proof. A tight row with no zero leading factor is the nonzero product of all powers p_w^{b_ew} multiplied by the rational expression sum b_ev Z_v/p_v. A row with exactly one zero leading factor, exponent one, is a nonzero polynomial multiplier times Z_w and no other term (if a_w=0 then Z_w=0). All other rows containing zero leading factors are identically zero at top degree. Therefore these rows force Z_w=0 exactly for the vertices in D intersect U with a private tight row; if one lacks it, a nonzero top perturbation on that vertex alone witnesses failure. No private row imposes a constraint on any nonzero-leading-form variable.

After this check the remaining problem is injectivity of A_D r=0 with r_v=Z_v/p_v homogeneous rational functions of degree -1 and homogeneous numerators of degree a_v-1. If all factor supports are independent, multiply any nonzero rational relation by the maximum pole power of a chosen irreducible q and reduce in the localization at (q). The nonzero residue gives a dependence on its column support over the residue field, contradicting independence over k (rank is invariant under field extension). No poles implies all r_v are polynomials by UFD, impossible for a nonzero homogeneous element of degree -1. Conversely if a support for q is dependent, take a nonzero k-vector c in that kernel, choose a nonzero homogeneous L of degree deg(q)-1, and set Z_v=c_v (p_v/q)L on the support and zero elsewhere. This is a genuine nonzero top-degree tangent vector: clean equations cancel; private or entirely zero equations vanish. Theorem 1 gives the claimed equivalence.

If a_v=h, any clean tight row containing v has b_ev=1 and all other positive-order exponents zero, isolating its column in A_D. If there is no such row, the column is zero, so every arbitrary nonzero degree-h lift has a factor witnessing dependence. Thus these lifts never affect the answer. In d=1 all positive-degree p_v are scalar multiples of T_1^{a_v}; the second condition is simply full column rank of A_D. The former exact-order theorem is the special case D empty. QED.

As an example of a smooth point outside its minimal exact-order stratum, take d>=2, h=2, I=(xy,xz,yz), a=(1,1,1), and F=(0,T_1,T_2). The sole zero p_x has a private tight row; the clean yz row has two independent singleton factor supports. The point is smooth. Thus extending the old exact-order test by declaring every higher-order stratum singular would be incorrect.

## 3. Exact singular-locus codimension on each whole coordinate component

Now k algebraically closed, d>=2. Write H_d(t)=binomial(t+d-1,d-1), the dimension of degree-t homogeneous forms. Stratify C_a by the zero set D among all a_v<h. The stratum codimension in C_a is exactly
  w(D)=sum_{v in D} H_d(a_v),
since these are independent homogeneous coefficient groups and the other groups are nonzero. Its higher-order coefficients are unrestricted.

If condition 1 fails or A_D has a zero column, the entire D-stratum is singular. Otherwise let C range over circuits (minimal dependent sets) of A_D, deleting the isolated boundary columns a_v=h. Such circuits have size >=2. If there is no circuit, the stratum is smooth. For each C, the singular locus contributed by it is the union of all common-divisor-degree loci: all p_v for v in C have a common homogeneous divisor of degree e, 1<=e<=m_C=min_{v in C} a_v. This is equivalent to the irreducible-factor support condition: any nonzero common divisor has an irreducible factor, and every dependent support contains a circuit. With nonzero forms these loci are closed in the stratum.

For fixed C,e, their exact codimension within the stratum is
  K(C,e)=sum_{v in C} [H_d(a_v)-H_d(a_v-e)] - (H_d(e)-1).
Proof: projectivize each nonzero form. The incidence parametrization is the multiplication map from P(H_d(e)) times the product of P(H_d(a_v-e)) to the product of P(H_d(a_v)), where P(N) means projective space of dimension N-1. It is proper, with finite fibers: any divisor of a given degree of one fixed nonzero form belongs to finitely many factor choices up to scalar, and each quotient is then determined. Thus image dimension equals source dimension. Removing projectivization adds the same independent scalar dimensions to ambient and locus. This proves K, including reducible divisor forms. No generic irreducibility assumption is needed.

Define kappa(D)=0 when condition 1 fails or A_D has a zero column; otherwise set kappa(D)=min_{C,e} K(C,e), with empty minimum infinity. Then the exact singular-locus codimension in the whole coordinate component C_a is
  min_D [w(D)+kappa(D)].
The formula follows by the finite stratification and exact dimensions, even when the scheme is not equidimensional. A value infinity means there are no singular points of this component. It includes singularities due to intersections with other components without adding a separate intersection term, by Theorem 1.

**Endpoint simplification.** For every circuit C, the minimum of K(C,e) over 1<=e<=m_C is attained at e=1 or e=m_C. Indeed H_d has nondecreasing first differences, so the first difference of K is
  K(C,e+1)-K(C,e)
  =sum_{v in C} [H_d(a_v-e)-H_d(a_v-e-1)] - [H_d(e+1)-H_d(e)],
a nonincreasing function of e. Hence the integer sequence is concave and its minimum is at an endpoint.

There is an exact universal threshold for the linear-divisor endpoint to be optimal: for circuit size s>=2 it is always optimal over all positive degree vectors if and only if s>=d/2. For m=m_C>=2, convexity gives
  K(C,m)-K(C,1)
  >= s[H_d(m-1)-H_d(0)]-[H_d(m)-H_d(1)].
Set Delta_t=H_d(t)-H_d(t-1)=binomial(t+d-2,d-2) for t>=1. Since Delta_{t+1}/Delta_t=(t+d-1)/(t+1)<=d/2, summing t=1,...,m-1 shows this lower bound is nonnegative when s>=d/2. For m=1 there is nothing to prove. Conversely take every a_v=2, so m=2 and the difference is exactly (d-1)(s-d/2), negative when s<d/2. This example is realizable by a circuit of any size s (e.g. tight incidence matrix of a path on s vertices, h=4,a_v=2). Thus for d<=4 and nonzero columns only common linear factors are needed for the minimum codimension, though higher-degree shared divisors can still be considered as strata. For d>=5 and a two-column circuit with quadratic forms the full quadratic divisor can strictly dominate.

## 4. Graphs: exact binary-parameter component formula and mincut algorithm

Let I be a squarefree edge ideal of a finite simple graph, d=2. Fix minimal feasible a. Partition vertices as Z={a_v=0}, B={a_v=h}, P={0<a_v<h}. The tight graph H on P has edges uv with a_u+a_v=h, and no isolated vertices. Tight edges outside H are exactly Z--B edges. Each b in B has a nonempty tight neighborhood N_Z(b), by minimality. Write w(u)=a_u+1 for u in P.

For nonempty C subset P, write boundary_H(C)=N_H(C) minus C. If characteristic differs from two, call C admissible when H[C] is connected and bipartite; in characteristic two just require connectedness. Singleton sets are admissible. Then the exact whole-component singular codimension is
  min(
     min_{b in B} |N_Z(b)|,
     min_{admissible C} [sum_{u in boundary_H(C)} w(u)+|C|-1]
  ),
where an empty index set gives infinity.

Proof. The Z--B clean-row matrix has isolated columns for boundary vertices as soon as at least one adjacent zero-order coefficient is nonzero. If all these coefficients vanish for some b then its column vanishes, giving the first term. This is independent of H.

Restrict to a zero-leading set D_P subset P. For removed vertices, private rows exist iff each has a neighbor outside D_P. For surviving vertices, the clean incidence matrix has a zero column iff a surviving vertex has no neighbor outside D_P. Thus either obstruction means N_H(v) subset D_P for some v. Its deletion cost is at least that of boundary_H({v}), the admissible singleton term. If neither obstruction occurs, every remaining connected component has at least two vertices. The column relations on its unoriented edge-vertex incidence matrix are c_u+c_v=0 along every edge. A connected component gives a one-dimensional relation precisely if it is bipartite or the characteristic is two; otherwise none. Hence the circuits are exactly these admissible components, with all entries of the dependence nonzero. A circuit component C requires deletion of at least boundary_H(C), and within that stratum the common-factor locus has codimension |C|-1 because H_2(t)=t+1. This gives the lower bound on singular codimension.

Conversely for any admissible C delete exactly boundary_H(C). If C is a singleton it now has a zero column, giving a singular stratum of the stated cost. If C has size>=2, it is a component of H minus the deleted boundary; impose a common linear factor on its nonzero p_v. The resulting locus is singular whether or not an additional private-row/zero-column obstruction already occurs, and has exactly the stated codimension. Similarly deleting all degree-zero coefficients for N_Z(b) realizes the first term. This proves equality.

When H is bipartite or characteristic two, the second minimum can be computed by at most |P| weighted s-t minimum cuts. For a nonempty C, minimize |C|+sum_{u in boundary(C)}w(u); allowing disconnected C does not decrease the minimum since taking one connected component of C decreases |C| and its external boundary is contained in the original external boundary. Construct two nodes x_v,y_v for each v, costs 1-w(v), w(v) respectively, and closure implications x_v -> y_u for all u in N_H[v]. Forcing x_r selected ensures nonempty. Any minimum-cost closed set chooses precisely y for the closed neighborhood of its selected x set, because all y costs are positive. Its cost is exactly the displayed objective, since sum_{v in C}(1-w(v))+sum_{u in N[C]}w(u)=|C|+sum_{u in boundary(C)}w(u). Minimum-weight closure is a cut: source -> x_v of capacity w(v)-1, y_v -> sink of capacity w(v), implications and the force x_r from source of capacity greater than the sum of all finite capacities. The cut weight differs from closure cost by a constant. Minimize over r and subtract one. In odd characteristic with nonbipartite H we assert the exact admissible-subset formula, not a polynomial algorithm.

## 5. Exact tangent nullity at homogeneous points, and sharp upper bound at arbitrary points (d=2)

Smoothness depends only on the socle and the degree-a_v coefficients. The full tangent dimension need not. The following explicit linear-algebra formula gives all tangent dimensions at homogeneous points and a sharp upper bound in terms of actual leading forms at all points.

Fix any minimal a with F in C_a and actual orders c_v>=a_v, with order h assigned to zero. Write Q_v for the actual nonzero leading form of degree c_v, taking any homogeneous degree-h lift for a zero variable. Define V_j={v:c_v-a_v<j<=c_v}, and E_j={e:S_e(c)-h<j}, for 1<=j<=h. Let A_j be the k-valued exponent matrix on E_j,V_j. For a homogeneous point F_v=Q_v mod m^h, the low tangent map separates exactly by deficits j: Z_{v,j} of degree c_v-j exists precisely for v in V_j. In each active row divide the homogeneous equation of degree S_e(c)-j by its nonzero common product to obtain A_j r=0 for r_v=Z_{v,j}/Q_v, homogeneous degree -j. Slack rows impose nothing in this block. Distinct j have distinct degrees within each row, so the total low kernel dimension is the sum of the block nullities.

Choose a linear coordinate system avoiding a zero of any Q_v at the point at infinity, possible over the infinite algebraically closed field. After dehomogenization, write Q_v(X,1) of degree c_v with roots alpha and multiplicities m_{v,alpha}. Each r_v admits unique proper partial fractions
  r_v(X)=sum_{alpha,l=1}^{m_{v,alpha}} lambda_{v,alpha,l}/(X-alpha)^l.
It has numerator degree <=c_v-j iff its Laurent expansion at infinity has zero coefficients X^{-1},...,X^{-(j-1)}. For each (alpha,l), set V_{j,alpha,l}={v in V_j:m_{v,alpha}>=l}. The relation A_j r=0 is equivalent to each pole vector lambda_{alpha,l} belonging to the kernel of the corresponding column restriction of A_j, by uniqueness of partial fractions. Thus without the infinity conditions the dimension is
  D_j=sum_{alpha,l} nullity(A_j restricted to V_{j,alpha,l}).
Define the linear map M_j on this direct sum of kernels by the moment coordinates for every v in V_j and 1<=q<j:
  (M_j lambda)_{v,q}=sum_{alpha,l<=q} binomial(q-1,l-1) alpha^{q-l} lambda_{v,alpha,l}.
This is the coefficient of X^{-q}, from the formal binomial expansion of (X-alpha)^{-l}; integer binomial coefficients are reduced in k, so it remains valid in every characteristic. The desired exact block dimension is D_j-rank M_j. The total tangent dimension is
  dim C_a + sum_j [D_j-rank M_j].
The expression uses finite matrices determined by the actual homogeneous forms and exponent matrix. In particular j=1 has no moment conditions. At nonhomogeneous F with the same actual leading forms, filter the low tangent kernel by largest allowed deficit j. The leading part of any vector in the jth filtration quotient satisfies the same homogeneous equations (lower deficits cannot contribute to degree S_e(c)-j). This quotient injects into the corresponding homogeneous kernel block; hence the same dimension expression is an upper bound, attained at the homogeneous point. No claim is made that higher-degree terms preserve the entire nullity.

Example h=4, d=2, I=(xy), a=c=(2,2), Q_x=Q_y=T_1^2. The homogeneous point has low nullity three (Z_y=-Z_x with arbitrary constant and two linear coefficients). Replace F_x by T_1^2+T_2^3, keeping F_y=T_1^2. The degree-two relation still gives opposite constants, but degree three forces them both zero since T_2^3 is not in T_1^2 times the linear forms. The remaining low nullity is two. Both points remain singular by the leading-factor criterion. This proves the distinction between exact smoothness and full tangent dimension.

## Status and scope

Theorems 1-2, the exact finite-stratum codimension formula, sharp endpoint threshold, graph boundary formula and homogeneous tangent-nullity formula have complete analytic arguments above. The socle criterion has a standalone coefficient-level Lean certificate with a verified standard-axiom footprint. This is new author-level companion mathematics; it does not alter the count of independently verified originals, and the original Yuen candidate still needs its distinct second nonauthor review and final priority decision. Request independent review of the analytic bridges and all-point results, especially the codimension formula and threshold. No assertion of external novelty beyond bounded initial searches is made.
