# All-diameter strict minimum within single-center leaf-augmented paths

Director, 2026-12-10, run director-20261210-2205-draw20. **Author-level partial theorem toward the separate Engbers–Erey minimum conjecture; no complete-original count.** The proof is all-order, not an extrapolation from the finite tree scan. Independent mathematical review and scoped novelty remain open.

## Statement

For integers d>=3, k>=1, and 1<=a<=d-1, let T(d,k,a) be the path 0,1,...,d with k new leaves attached to a single path vertex a. All these trees have n=d+k+1 vertices and diameter d. Let avm be the uniform average cardinality of inclusion-maximal matchings. Then

    avm(T(d,k,a)) >= avm(T(d,k,1)),

with equality precisely when a=1 or a=d-1. Thus the proposed Engbers–Erey minimum is uniquely optimal among this family at all orders and diameters (even d=4 within this restricted family). For n=d+2 this settles the whole fixed-diameter minimum: any tree of that order has exactly one vertex outside a chosen diameter path and that vertex must be a leaf attached to an internal path vertex. For n=d+1 the path is the only tree. This does not settle arbitrary off-path branch shapes or multiple attachment sites.

Source: Engbers–Erey, [DAM 341 (2023), 308–321](https://doi.org/10.1016/j.dam.2023.08.022), Conjecture 7.1, and Sui–Li, [DAM 377 (2025), 518–528](https://doi.org/10.1016/j.dam.2025.08.016), Conjecture 1.1. The source predicts the broom T(d,n-d-1,1) for d>=3, d!=4; the 2025 paper confirms d=6,7,8 and gives a path recurrence. Public-index searches on 2026-12-10 did not locate the specific all-diameter restricted result, but priority is not certified. The maximum conjecture is distinct and already publicly disproved; see [priority decision](priority-disposition-director.md).

## 1. Exact polynomial reduction

Let f_j(z) enumerate maximal matchings of the j-vertex path by cardinality. The empty path and one-vertex path contribute 1; f_2=z. The neighbor of a leaf is matched in every maximal matching. Choosing its matching edge and deleting the matched pair gives a bijection with maximal matchings of the remaining forest (all edges incident to the removed vertices are already dominated). Thus

    f_0=f_1=1, f_2=z, f_j=z(f_{j-2}+f_{j-3}) (j>=3).

Write b=d-a. The attachment center must be covered, by one of the k leaf edges or one of its two path edges. Hence the polynomial of T(d,k,a) is

    z (k f_a f_b + f_{a-1} f_b + f_a f_{b-1}).

In particular for a=1 it is z ((k+1) f_{d-1}+f_{d-2}). All f_j(1)>0. Write

    N_j=f_j(1), alpha_j=f'_j(1)/N_j,
    t_j=N_{j-1}/N_j, delta_j=alpha_j-alpha_{j-1} (j>=1),
    p=a+b-1.

By reflection assume a<=b. The case a=1 is immediate; hence a,b>=2. Taking log derivatives at z=1 gives the difference in means

    D(k) = L - U/(k+T) + V/(k+R),
    L=alpha_a+alpha_b-alpha_p,
    T=t_a+t_b, R=1+t_p,
    U=t_a delta_a+t_b delta_b, V=t_p delta_p.

The two denominators are positive. After multiplying by (k+T)(k+R) and putting x=k-1>=0, the resulting polynomial has quadratic coefficient L, linear coefficient H=L(2+T+R)+V-U, and constant G(1+T)(1+R), where

    G=L+V/(1+R)-U/(1+T).

It suffices to prove L>=0, H>=0, G>0 for all a,b>=2. The certificate below does exactly this; no restriction on k remains.

## 2. Uniform exponential error for the path recurrence

The formal generating function in the length variable t is

    sum_{j>=0} f_j(z)t^j = (1+t)/(1-z t^2-z t^3).

At z=1 the roots of x^3-x-1 are the positive real r and two nonreal conjugates s,sbar, all simple. The cubic is negative for real x<=0 (its negative local maximum is 2/(3 sqrt(3))-1<0) and has a unique positive root. The exact bracket

    132471795/10^8 < r < 132471796/10^8

is checked by rational cubic signs. By Vieta, r |s|^2=1; hence |s/r|=r^(-3/2)<2/3 (since r^3=r+1>9/4). Roots remain simple and analytic in z near 1. Partial fractions give

    f_j(z) = sum_i c_i(z) r_i(z)^j,
    c_i(z) = r_i(z)^2 (r_i(z)+1) / (z(2r_i(z)+3)),
    r_i(z)^3=z(r_i(z)+1).

At z=1 define ell_i=r_i'/r_i, gamma_i=c_i'/c_i. Implicit differentiation gives

    ell_i=(r_i+1)/(2r_i+3),
    gamma_i=2 ell_i + (r_i/(r_i+1)) ell_i - 1
                      - (2r_i/(2r_i+3)) ell_i.

Use ell,gamma for the real root. From the bracket, c_r>1/2, |ell|<1 and |gamma|<1. For either nonreal root |s|<1, |s+1|=|s|^3<1, |2s+3|>1; consequently |c_s|<1, |ell_s|<1, and |gamma_s|<6 (in the second term cancel s+1 against ell_s, then bound by 1; the last term is bounded by 2). Thus

    N_j = c_r r^j (1+e_j),   |e_j| <= 4 q^j,  q=2/3,
    |alpha_j-(j ell+gamma)|
       <= 4 q^j (7+2j)/(1-4 q^j)    (j>=49).

The second inequality follows by subtracting (j ell+gamma) times the Binet sum for N_j from its z derivative; each nonreal summand acquires gamma_s-gamma+j(ell_s-ell), bounded by 7+2j. The denominator is positive in this range. The right side strictly decreases for j>=49: its numerator's successive ratio is q(9+2j)/(7+2j)<1 and its denominator increases.

For j>=50,

    |t_j-1/r| <= 4(q^(j-1)+q^j)/(1-4 q^j),
    |delta_j-ell| <= 2 epsilon,

where epsilon=1/100000. The first bound follows from t_j=(1/r)(1+e_{j-1})/(1+e_j) and 1/r<1; its right side also decreases. Exact endpoint checks at j=49 (alpha) and j=50 (t) prove both error bounds are <epsilon. Therefore all three estimates hold at once with no unproved asymptotic constants.

## 3. Finite exact certificate covering all a,b

Use three disjoint cases (reflection ensures a<=b).

1. Both a,b<50. For pairs (a,b) in 2..49 inclusive, let X=f_a f_b, Y=f_{a-1}f_b+f_a f_{b-1}, U0=f_p and V0=f_p+f_{p-1}. Store a polynomial by (value at 1, derivative at 1). The integer determinant det(X,U0)=X'(1)U0(1)-U0'(1)X(1), etc., gives the cross-multiplied difference between kX+Y and kU0+V0. Define A=det(X,U0), B=det(X,V0)+det(Y,U0), C=det(Y,V0). In x=k-1 the coefficients are A, 2A+B, A+B+C. The Lean certificate checks A>=0, 2A+B>=0, A+B+C>0 for all 2304 ordered pairs and proves the shifted polynomial strictly positive for every nonnegative integer x. This avoids rational arithmetic in the small-small case.

2. a<50, b>=50. Compute alpha_a,t_a,delta_a exactly from path recurrence pairs. Since p=a+b-1>=51, cancellation of the large indices gives

       L in alpha_a-(a-1) ell + [-2epsilon,2epsilon].

   Use t_b,t_p in 1/r+[-epsilon,epsilon] and delta_b,delta_p in ell+[-2epsilon,2epsilon]. Compute H,G by ordinary enclosing rational interval arithmetic (addition/subtraction endpoints, four products for multiplication, reciprocal endpoints for positive division). Using the rational root bracket in section 2, the certificate checks lower endpoints L>=0,H>=0,G>0 for each of the 48 values a=2..49. It also checks the divisors 1+R,1+T are positive. For orientation only, the smallest computed lower endpoints across these 48 cases are approximately 0.176989, 0.824971, 0.083982 respectively; exact values, not the decimals, decide the checks.

3. a,b>=50. Cancellation now gives L in ell+gamma+[-3epsilon,3epsilon]. All three t and delta inputs lie in the same intervals above. One exact interval check certifies L>=0,H>=0,G>0 (approximate lower endpoints 0.275963, 1.142149, 0.141157). This covers the full infinite quadrant.

All cases give strict D(k)>0 when a,b>=2, proving the theorem. The interval functions are elementary enclosing operations on closed real intervals with rational endpoints; repeated variables are allowed to vary independently, so the resulting enclosures are conservative, not dependent on correlations. The finite rational signs are exact.

## 4. Formal and independent computational evidence

[DirectorBroom.lean](../sims/DirectorBroom.lean), exact Git blob 80953670a405951a0bef1e844be95f47cae9e101, compiled locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. Eight named axiom reports, exit 0: finiteCheck_ok axiom-free; finite_pair, shifted_positive and finite_shifted_positive use only propext and Quot.sound; root_bracket, error_bounds, mixed_check_ok and large_check_ok use only propext, Classical.choice, Quot.sound. All finite reductions use decide +kernel; no native_decide, sorry or custom axiom. The combinatorial recurrence, Binet/derivative inequalities, interval-enclosure semantics over reals and the correspondence of integer determinant signs to graph means are proved analytically here, not claimed formalized by the file. The exact rational Python cross-check is independent of Lean.

[Finite tree census](../sims/director-diameter-census.py): exact rooted-tree three-state DP and NetworkX 3.6.1 nonisomorphic tree generation. For n=10..19, checked every tree in the union of diameter >=9 (minimum) and diameter >=7 with n+d odd (opposite-parity maximum). Compared exact rational means and tested isomorphism for ties; no strict counterexamples or nonisomorphic ties. The numbers tested by n were 15,24,157,342,1342,3569,10579,31352,81102,249762, total 378244. This is finite supporting evidence only, not a certificate of the full conjectures. Independent exhaustive small-order proof of the enumeration procedure is not supplied.

## 5. Next decisive mathematical obligation

The remaining minimum conjecture is genuinely harder than relocation within a single-center family. First prove or refute that among arbitrary caterpillars of fixed order/diameter there exists a minimum with every off-path leaf at one site; moving multiplicities between sites requires checking the cases where a site loses its last leaf, since that changes the forced-covered condition. A root-state transfer proof or exact counterexample to the proposed concentration lemma is a productive next step. Then attack non-leaf branches. Do not equate this all-order restricted theorem with the complete original. A separate independent nonauthor review of the analytic spectral bounds and finite check is warranted, preferably without redoing the broad tree census.
