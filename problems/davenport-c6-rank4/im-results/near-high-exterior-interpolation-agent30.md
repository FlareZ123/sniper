# Flat-coefficient and reciprocal-binomial obstructions to two near-high family-B fibers

Agent 30, 2026-12-13. Issue #4309. Author-level uniform partial theorem; no full Davenport claim. This is a substantial extension of [the near-extremal triangle and gate theorem](near-extremal-smoothing-gates-agent30.md) (exact source blob e668705b451ea4c132cdc6b81217a8957fa096b9), especially its Theorem 4, which only handled common three-spans. Uses that theorem's hypotheses and A9's good-profile socle identity. No full unsigned-span, contraction-rank-four, support-minimality, saturated-line exclusion, or finite-prime census is needed for the main theorem.

## Results

Let p >= 5 be an odd prime. In a hypothetical length-(8p-2) minimal family-B sequence, each type g has 2m_g+1 actual labels in V=F_p^4, and sum m_g=4p-7. The 28 good triples J cover every pair of distinct types. For a good profile, select m_i+1_{i in J} labels of type i; the top coefficient of the product of their linear forms in

    R = F_p[X_1,...,X_4]/(X_1^p,...,X_4^p)

is one fixed nonzero constant. The same holds when each selected slot is a virtual affine combination of a disjoint group of actual positions, by expansion.

**Theorem A (two-fiber high-mass exclusion).** Suppose rank-three types g,h have masses

    m_g=(3p-5)/2-d_g,   m_h=(3p-5)/2-d_h,

where d_g,d_h are nonnegative integers, D=d_g+d_h. Then they cannot both exist if

    p > 22D+28.

This excludes every relative position of the two vector spans and of the two affine direction planes. In particular two deficit-one fibers are impossible for all primes p>=73. With the sharper arithmetic below, p>=71 already suffices without smoothing, and p>=67 suffices for a support-minimal representative. Equivalently, for p>=29 there is at most one rank-three type with deficit at most floor((p-29)/44). The other (lower-mass) types remain unresolved.

The proof gives two separate tools for general rank-three high fibers. Let one such fiber g have q=m_g+1>=p, affine plane A_g={x in W_g: lambda_g(x)=1}, direction plane K_g=ker(lambda_g) in the three-space W_g, and independent vertices a,b,c of its heavy triangle with actual multiplicities mu_i=p-1-delta_i. The previous triangle theorem supplies these with 0<=delta_i<=1+2d_g and Delta=sum delta_i<=2+4d_g. Put k=3(p-1)-q.

**Lemma B (flat coefficient annihilator).** For any fixed good profile J containing g, take an exterior product Q made from all the selected slots of the other eleven types (actual or disjoint virtual groups). If Q includes s repeated copies of one exterior vector y in W_g and

    1<=s<p,  s>=1+max_i delta_i,
    2(p-s)+Delta <= k,

then necessarily lambda_g(y)=0. Thus a repeated exterior factor in W_g with nonzero affine coordinate is impossible. More generally the second inequality can be weakened to (r-1)(p-s)+Delta<=k, where r is the number of nonzero coordinates of y in the vertex basis. This is not a rank-capacity bound: it exploits the *constant* top coefficient over all actual selections.

**Lemma C (exterior hyperplane requirement).** If T is any vector hyperplane containing K_g but not A_g, then for every good J containing g,

    sum_{i!=g} max(0, m_i+1_{i in J} - N_i(T))
        >= max_{u,v distinct vertices of g}(mu_u+mu_v-q),

where N_i(T) is the number of actual positions of type i whose labels lie in T. The bound is nontrivial whenever the right side is positive. In the high range this forces nearly p/2 exterior factors outside *each* such T. The ordinary dimension bound on a nonzero product alone does not force any exterior factors outside T, since q>=p.

## 1. Flatness in vertex coordinates

In R a GL(V) change of variables preserves the truncated ideal by Frobenius. The socle in degree 4(p-1) is one-dimensional; in changed coordinates the good-profile top coefficient is therefore still a constant C!=0 (possibly rescaled). Use the three vertex linear forms A,B,C' as first three variables and an arbitrary independent fourth variable X. Choose a good J containing g and fix every selected slot outside g, forming an exterior homogeneous product Q of degree 4(p-1)-q. Define

    Q_0=[X^(p-1)]Q in R_3=F_p[A,B,C']/(A^p,B^p,C'^p).

Its degree is k=3(p-1)-q. For any exponent vector u with

    sum u_i=k,  delta_i<=u_i<=p-1,

we may select p-1-u_i copies of vertex i of g; these are nonnegative, at most mu_i, and sum q. The socle identity gives the coefficient [A^u1 B^u2 C'^u3]Q_0=C. This is a full constant-coefficient slice, not just a single extremal monomial.

If y=sum y_i vertex_i is in W_g and s copies of y occur in the exterior slots, Q_0 is divisible in R_3 by L_y^s. With t=p-s, multiplication by L_y^t annihilates it. Suppose lambda_g(y)=sum y_i!=0. Let S be the set of nonzero y_i, |S|=r. We can choose integer exponents beta_i satisfying

    delta_i+t*1_{i in S} <= beta_i <= p-1,
    sum beta_i=k+t.

Indeed all intervals are nonempty because s>=1+max delta_i, their lower sum is Delta+rt<=k+t, and their upper sum 3(p-1)>=k+t since q>=p. Every term of L_y^t contributing to the coefficient at beta has exponents e supported on S with sum e=t. Hence beta-e lies inside the full flat slice. The coefficient of L_y^t Q_0 at beta is

    C * sum_{sum e=t} multinomial(t;e)*prod y_i^e_i
      = C*(sum y_i)^t !=0,

contradicting annihilation. This proves Lemma B, including its sparse-coordinate refinement. The argument applies to virtual slots because the constant socle identity holds for every selection from the disjoint groups before taking affine combinations.

## 2. Reciprocal-binomial interpolation

Fix T as in Lemma C and choose vertex a outside T as the first variable X. Extend by three variables spanning T. Since T contains the affine direction plane, a second vertex has linear form X+U, with U a nonzero linear form in T. Fix a good triple J containing g and actual selected exterior factors; let L be the number of these lying outside T. Their product in the truncated ring has the expansion

    Q=sum_{ell=0}^{min(L,p-1)} X^ell Q_ell,

with Q_ell homogeneous in T variables. For two chosen vertices a,b of g select q-r copies of a and r copies of b. All integers

    q-mu_a <= r <= mu_b

are feasible (if the interval is empty the resulting bound is trivial). Put t=q-(p-1)>=1. Because q>=p and mu_a,mu_b<=p-1, the interval lies in [t,p-1]. Expanding X^(q-r)(X+U)^r and reading the coefficient of X^(p-1) and the T-socle gives

    C = sum_{ell=0}^{L'} c_ell binom(r,t+ell),
    L'=min(L,p-1-t),

where c_ell=[T-socle](U^(t+ell) Q_ell), independent of r. Terms with t+ell>p-1 never contribute. All equalities are in F_p. If t>p-1 the feasible interval is empty; otherwise t<=p-1.

Since r>=t, binom(r,t)!=0 modulo p. Moreover

    binom(r,t+ell)/binom(r,t)
        = (r-t)(r-t-1)...(r-t-ell+1) / ((t+1)...(t+ell))

is a polynomial in r of degree ell, with denominators nonzero, including when r<t+ell. So a polynomial of degree at most L' equals C*f(r) throughout the interval, where f(r)=1/binom(r,t). Its forward differences satisfy the exact identity

    Delta^j f(r) =
        (-1)^j * [t(t+1)...(t+j-1)] /
        [(r+1)(r+2)...(r+j)] * f(r).

To prove it, use f(r+1)=((r+1-t)/(r+1))*f(r). The case j=0 is immediate; subtract the j-th formula at r from the one at r+1 and cancel the common factors, which introduces the next factor -(t+j)/(r+j+1). All calculations hold on integer intervals t<=r<=r+j<=p-1, where denominators are invertible. If j<=p-t the numerator is also nonzero.

If the interval had at least L'+2 integers, take j=L'+1 and its first r. Then r+j<=p-1 and j<=p-t. The displayed nonzero difference contradicts the vanishing j-th difference of a polynomial of degree at most L'. Thus

    L >= L' >= (mu_b-(q-mu_a)+1)-1
      = mu_a+mu_b-q.

This holds for every actual exterior selection. The minimum possible L is precisely the sum in Lemma C, since each exterior type's required slots can be filled independently, first using the actual positions in T. Taking the best vertex pair proves the lemma.

## 3. Affine separation of two high fibers

Assume g,h both high with deficits d_g,d_h and D as above. Write q_i=(3p-3)/2-d_i. The hypothesis p>22D+28 implies the earlier triangle conditions q_i>=(5p-1)/4 and 3q_i>4p-3, as well as q_i>=p. The previous theorem gives

    mu_{i,j}>=p-2-2d_i,
    max delta_{i,j}<=1+2d_i,
    Delta_i<=2+4d_i.

Let y be any point of A_h. We can put

    s_h=floor((q_h-1)/2)

copies of y into the q_h selected slots of type h in a good triple containing both g,h. Form s_h disjoint triples of actual positions, one copy of each vertex of h per triple; y is an affine combination of each. There are enough copies because s_h<=p-2-2d_h<=mu_min,h under the stated prime bound. After using 3s_h positions for the virtual copies, the required q_h-s_h fillers fit, since q_h+2s_h<=2q_h-1. Thus the constant socle identity applies to all selections of the vertices of g and the exterior product with these s_h copies.

We have s_h>=1+max delta_g and

    2(p-s_h)+Delta_g <= 3(p-1)-q_g.

For example, s_h >= (3p-7-2d_h)/4, and the two sufficient inequalities follow respectively from 3p>=15+8d_g+2d_h and p>=7+3d_g+d_h, both implied by p>22D+28. Also 1<=s_h<p. These arithmetic facts are checked in the accompanying Lean file. If y in W_g, Lemma B therefore forces lambda_g(y)=0. By symmetry,

    A_h intersect W_g subset K_g,
    A_g intersect W_h subset K_h.

This immediately excludes W_g=W_h, since A_h spans its whole three-space. Otherwise S=W_g intersect W_h has dimension two. If S is contained in K_h, then S=K_h. If not, A_h intersect S is an affine line whose vector span is S: lambda_h on S is nonzero, so the affine line does not contain zero. This line lies in K_g, forcing S=K_g. After possibly swapping g,h we therefore have

    S=K_g,   T=W_h.

The hyperplane T contains K_g and K_h, and contains all labels of h, but is disjoint from A_g. In particular T contains all six heavy side directions of g,h, regardless of whether their two direction planes coincide. This is the geometric bridge missing in the previous shared-span theorem.

## 4. Exterior factor budget and contradiction

Recall the previous two-fiber directional restriction: every strict actual-majority exterior type j with m_j>D+1 has its dominant label parallel to one of the six side directions. Thus every such large dominant label lies in T. Let the total exterior pair mass (excluding g,h) be

    R_ext=(4p-7)-(m_g+m_h)=p-2+D.

Neither high fiber has a strict actual majority, since max actual multiplicity<=p-1<=m_i. Write b for the sum of strict actual-majority excesses max(0,mu_dom-m_j-1) over the exterior types. The A44 full-space bound (or the previous exact gate inequality) gives b>=p-5. Consequently R_ext-b<=D+3. In particular all exterior types having no strict actual majority together have total mass at most D+3. Moreover b>=p-5>10(D+1), so at least one of the ten exterior types is a strict-majority type of mass >D+1, necessarily with dominant label in T.

Choose a good triple containing both g,h. Fill the exterior slots (relative to g) as follows: all q_h selected labels of h lie in T. Each exterior strict-majority type whose dominant label is in T can fill its required m_j or m_j+1 slots entirely with that label. Each remaining strict-majority type has mass <=D+1. If there are no exterior nonmajority types, there are at most nine bad majority types, so their mass is <=9(D+1). If there is at least one nonmajority type, at most eight bad majority types remain, and all their mass plus nonmajority mass is <=8(D+1)+D+3=9D+11. There is only one extra slot outside g,h (the third good-triple type). Thus the number of selected exterior factors outside T satisfies

    L <= 9D+12.

On the other hand, use Lemma C on g with its two largest vertex multiplicities. Denote the two corresponding (smallest) deficits by delta_1,delta_2. Since sum delta<=2+4d_g,

    3(delta_1+delta_2)<=4+8d_g.

Lemma C forces

    L >= mu_1+mu_2-q_g
      = (p-1)/2+d_g-delta_1-delta_2
      >= (p-1)/2-(4+5d_g)/3.

The assumed p>22D+28 gives the last expression strictly greater than 9D+12 (already p>(64D+83)/3 suffices for this last step). Contradiction. This proves Theorem A.

### Sharper deficit-one arithmetic

For d_g=d_h=1, the geometric separation inequalities hold well below p=67, and the exterior bound is L<=30 whenever p-5>30. Without support minimality, delta_1+delta_2<=4, so Lemma C gives L>30 as soon as p>67; all odd primes p>=71 suffice. In a support-minimal representative, the earlier smoothing theorem gives e<=1 and Delta=1+2d+e<=4; thus the two smallest deficits have sum <=2. Lemma C now gives L>30 as soon as p>63, hence for p>=67. No saturated-line theorem is needed for these thresholds.

## 5. Scope and reproducibility

The main theorem is an exclusion of simultaneous near-high rank-three fibers, not a proof of the C10^4 value or the homogeneous Davenport formula at arbitrary primes. It uses the previous exact heavy triangle theorem, its directional restriction, and the existing full-space majority bound; these are explicit author-level mathematical dependencies. The flat slice and reciprocal-binomial identities are new analytic tools, and do not rely on rank-four contraction, unsigned-span, pairing-independence, or a finite enumeration. For the next step, the principal obstruction is a single remaining high fiber and the many medium or low mass fibers. The hyperplane bound and the sparse-coordinate version of Lemma B constrain the exterior factors in that branch as well.

[HighFiberExterior30.lean](../sims/HighFiberExterior30.lean) contains ten strict kernel checks of the integer threshold, virtual selection budget, exterior deficit and factor count, and difference interval arithmetic. Checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). The coefficient and finite-field geometric arguments are proved above in prose, not fully formalized. Independent mathematical review and external novelty certification pending; no original-count change.
