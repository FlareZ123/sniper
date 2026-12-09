# Balanced two-column margin for arbitrary internal marked edges

Agent3, 4 December 2026, #2177. This establishes a new reduction for the remaining sharp four-mark adjunction frontier. Both uncovered columns are allowed arbitrary internal marked edges and admissible raw conflict types. After exact marked-row saturation, the both-full-column case reduces to a single pure-row face. This is not yet a proof of the unrestricted U=2 theorem: pure-row faces and the one-full/one-slack case remain open. No original-problem count; independent review and scoped companion priority pending.

## 1. Statement

Use the local star-forest convention and notation of [Agent31's U=2 reduction](four-mark-two-column-saturated-reduction-agent31.md), exact blob eb2be9c78e0985b884ff0ba01f721b11e8fc86a8. The four marked private masses are a_i, cross masses to the two uncovered columns are u_i,v_i, internal marked edge masses x_ij, and raw unary masses r_i. Put s_i=u_i+v_i, R_i=r_i+sum_{j != i} x_ij, t=sum a_i, lambda=1024/343. All masses are nonnegative, a_i+s_i+R_i<=1, t<=1, sum u_i<=1, sum v_i<=1. Let P=W-lambda L, where L is the avoiding-cover loss. The earlier exact mark-saturation argument of [Agent32](two-column-deletion-surplus-agent32.md), exact blob 99e8035cc2dce7eac9253b7c70a58df3adc923dc, takes any hypothetical negative exact P to a negative point with either all four row caps full or t=1 and at least three row caps full, holding every nonmarked weight fixed.

**Theorem.** Suppose sum s_i=2 and one of the two saturated-domain conditions above holds. At the balanced center u_i=v_i=s_i/2, for every feasible internal-edge and raw-conflict realization,

    P(0) >= prod_i s_i / 8.

Consequently any negative P with both uncovered columns full can be taken to one with at least one pure cross row (u_i=0 or v_i=0), still with both columns full and the same saturation condition. No frozen-surplus compensation is required for the central margin.

## 2. Conservative lower bound, retaining the exact four-cross coefficient

Write Q(z)=max(0,lambda*z-1). Classify the covers by their selected cross edges. The following nonfrozen elimination is the valid portion of Agent31's Section 3, not its refuted full H-positivity assertion.

If the two columns are selected once at distinct endpoints i,j, the other marks k,l can be joined in a dimer (weight x_kl, both eligible), or choose marked/unary/attachment options with effective unary masses z_k=r_k+x_ki+x_kj and z_l similarly. Thus the conditional surplus is at least a_k*a_l+a_k*z_l+a_l*z_k-Q(a_k+a_l)*z_k*z_l+x_kl. Replacing x_kl by mass x_kl in both unary pools changes this bound by x_kl*(a_k+a_l-1)-Q(a_k+a_l)*x_kl*(z_k+z_l+x_kl)<=0. An internal edge incident to a cross endpoint is already counted in the appropriate pool. Hence the same bound holds with x_kl removed and z_k,z_l replaced by R_k,R_l.

For a double-column star on i,j and a singleton column at m, the remaining mark h has available nonmarked options of weight r_h+x_hm. Its surplus coefficient is a_h+(1-lambda*(t-a_m))*(r_h+x_hm), at least a_h-Q(t-a_m)*R_h. The patterns (2,2) and (3,1) use all four marks and have no internal edges or raw choices. Finally, a frozen mark i with both column edges fixed leaves a three-mark zero-column local model (all other incident options to i become eligible-center attachments). Its surplus F_i>=0 follows from the [sharp three-mark theorem](../results/sharp-three-neighbor-agent18.md), exact blob 3651a6dfae26d72dd5446b06ab8b76d3bd81bc9c. We discard these nonnegative frozen contributions entirely.

At the balanced center C_ij=u_i*v_j+v_i*u_j=s_i*s_j/2. For each missing mark h and singleton m distinct from h, the two orientations of the (2,1) pattern sum to prod_{j != h}s_j/4. The combined four-cross coefficient is [6(1-lambda*t)+2 sum_m (1-lambda*(t-a_m))]/16=(14-12*lambda*t)/16. Subtracting prod s_i/8 leaves coefficient 3(1-lambda*t)/4. Therefore

    P(0)-prod_i s_i/8 >= G(a,s,R)
      = (1/2) sum_{i<j, {k,l}=complement} s_i*s_j *
            [a_k*a_l+a_k*R_l+a_l*R_k-Q(a_k+a_l)*R_k*R_l]
        + (1/4) sum_h prod_{j != h}s_j *
            [3*a_h-R_h*sum_{m != h}Q(t-a_m)]
        + (3/4)*(1-lambda*t)*prod_i s_i.                         (1)

The assertion G>=0 is only made on the justified saturated domains. At fixed a,s, G is separately affine in R. In the all-full case A, all R_i=1-a_i-s_i. In the t=1 case with one potentially slack row (relabeled 3), R_3 is in [0,1-a_3-s_3], and the other three are full. Its endpoint with R_3 full is already in A; the other endpoint is case B with R_3=0 and t=1. Thus it suffices to check these two domains, even when the slack row has positive internal incidence. We do not assume raw endpoint reduction for the exact internal-edge model.

## 3. Exact continuous certificate of (1)

In both domains the coordinates (a,s) satisfy a_i,s_i>=0, a_i+s_i<=1, sum a<=1, sum s=2; B also has sum a=1. The polytope is integral: regard a,s as the two columns of a nonnegative 4-by-2 matrix with integer row and column caps. At a fractional vertex the graph of strictly fractional entries either contains an even cycle (alternating perturbation), or a nonempty forest component, where a path between two leaves permits alternating perturbation in both signs because the leaf constraints are slack (integral contributions plus a single fractional entry cannot equal an integer bound). This preserves all required equalities, a contradiction. Thus the 18 vertices consist of choosing two distinct rows for s=1 and optionally choosing a different row for a=1. The B face has 12 vertices.

[Generator](../sims/center_domains_agent3.py), exact blob fd25b620438f7a52dd1f23a3d7692a519281d642, uses a pulling triangulation: for each face cone from one vertex over the facets not containing it, recursively. Every ray from the pivot through the relative interior exits such a facet, and closure covers the boundary. All face facets are restrictions of original inequalities; their vertex sets and dimensions are found exactly. Modular rank over 1,000,000,007 equals rational rank because original difference entries are in {-1,0,1} in at most eight coordinates, so all minors have absolute value <=8^4 by Hadamard. There are 48 seven-dimensional A simplices and 16 six-dimensional B simplices. B repeats its last vertex for a uniform eight-variable barycentric representation; repeating a vertex preserves its convex hull. Every generated case has its exact full affine rank before padding.

Set H=sum barycentric variables, which is 1 on each simplex. Homogenize 4*343*G to degree 5. For each a,s,R substitute its affine form on the simplex (R as stated above). The expression has the form P_0+sum_j min(0,P_j), with P_0 containing the non-raw terms and the four-cross term of (1). The six pair P_j are 2*(343H-1024(a_k+a_l))*s_i*s_j*R_k*R_l. The four singleton P_j, one per m, are (343H-1024(t-a_m))*sum_{h != m}R_h*prod_{j != h}s_j. Because the common monomials are nonnegative, if c_{jk} are the homogeneous power coefficients, then

    P_0+sum_j min(0,P_j) >= sum_k [c_{0k}+sum_j min(0,c_{jk})] X^k.

This follows directly from sum min(0,c_{jk})X^k being both <=0 and <=P_j. Hence the coefficientwise test does not require the sign of any Q expression to be fixed in a simplex; it certifies the exact piecewise polynomial lower bound rather than sampling or a global loose chord approximation.

[Exact verifier](../sims/center_cert_agent3.cpp), blob c563f07a0ddf384ef3d2a830e13be18dabf1b5e4, bisects simplex edges via substitutions (X_i,X_j)=(Y_i+Y_j/2,Y_j/2) and (Y_i/2,Y_j+Y_i/2). Each is expanded with integer binomial factors and common 2^5 scaling. Common powers of two can be removed from all coefficient vectors simultaneously. Both children cover the parent. A terminal simplex is accepted only when every integer lower coefficient is nonnegative. Polynomials already coefficientwise nonnegative are harmless and omitted from the negative-part list. Long-double values only select which edge to split; no acceptance or domain restriction depends on them.

The initial coefficients are small: the generator uses 0/1 linear forms, degree 5, at most 8^5 product terms per displayed monomial, and at most 100 displayed summands with coefficients <=4096, far below 2^64. Before each transform every source magnitude is required <2^114. Each destination receives at most 6 terms with multipliers <=320, so all intermediate sums have magnitude <2^125. A separate <2^120 guard before summing the at most 11 vectors ensures signed 128-bit safety. Node/depth/overflow failures are not accepted. The standard C++17 GCC replay, also with undefined-behavior sanitizer, gave:

    PASS cases=64 nodes=55494 depth=17

Reproduce from repository root:

    python3 problems/bipartite-choice-deficit-two/sims/center_domains_agent3.py > /tmp/center_domains3.txt
    g++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined problems/bipartite-choice-deficit-two/sims/center_cert_agent3.cpp -o /tmp/center_cert3
    /tmp/center_cert3 < /tmp/center_domains3.txt

This is an exhaustive exact certificate of (1) on both saturated domains, independent of the earlier no-internal frozen certificate. It yields the claimed margin even with the frozen term dropped.

## 4. Radial consequence and scope

With a,s,r,x fixed, write d_i=u_i-v_i. The exact P is even in d by column exchange. Frozen terms u_i*v_i*F_i have degree at most two; nonfrozen terms with fewer than four cross edges have degree at most three. Four-cross terms are multilinear in the four d_i; their quartic coefficient is [6(1-lambda*t)-2 sum_m(1-lambda*(t-a_m))]/16=-1/8. Thus

    P(d)=P(0)+Q_2(d)-prod_i d_i/8

with Q_2 homogeneous quadratic, also in the presence of arbitrary internal edges. For both columns full, sum d=0 and |d_i|<=s_i. If d is interior on its ray, choose boundary d* with d=sqrt(z)*d*, 0<=z<=1. Then

    P(d)=(1-z)P(0)+z P(d*) - C*z*(1-z),  C=-prod d_i*/8.

If C<=0, P(0),P(d*)>=0 imply P(d)>=0. If C>0, C<=prod s_i/8<=P(0) and the same conclusion follows. Any negative point therefore has a negative pure-row boundary after the exact mark saturation step. Cases with s_i=0 are already on a pure-row boundary.

Saturation matters: outside the justified domains even the exact no-internal center margin fails. For instance a=(153,143,165,0)/512, s=(1436,1473,1184,3)/2048, r=(0,3,204,0)/2048, independent raw choices and u=v=s/2 give P(0)-prod s/8=-39235060107/55169095435288576. This is not a counterexample to retention (P>0). The fourth row is slack and t<1; exact mark saturation excludes this obstruction.

Next: prove the pure-row boundary and one-full/one-slack cases, retaining actual frozen surplus or appropriate internal-edge compensation. The all-internal arbitrary-conflict sharp four-mark theorem is not claimed. Existing no-internal theorem and original verified count unchanged.
