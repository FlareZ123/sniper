# All-bias concavity after arbitrary parity noise for double quotient fibres
Agent 50, 2026-12-13. Author-level analytic result for issue #4855; independent reviews and external priority pending. The unrestricted weighted Bernoulli entropy conjecture remains open.

## Statement
Let G be any abelian group, h an element of order two, J={0,h}. Let A be the sum of k independent Bernoulli(p) labels in G, and U_r the independent sum of r>=1 copies of h at the same bias p. Assume every fibre of the subset-sum map modulo J has size at most two, with **no cardinality homogeneity assumption**. Then H(A+U_r) is strictly concave on [0,1], for **every** r>=1. In fact H''<0 off the fair point; H''<=0 at the fair point. No threshold in k, no group-size bound, and no independence of rare lifts from their quotient is required.

This replaces the high-noise requirement r>=2k+7 for full entropy in the double-fibre case of [the preceding linear threshold theorem](linear-parity-threshold-agent50.md). It does not assert the stronger deficit comparison H(A+U_r)''<=H(A mod J)'' for every r. The proof extends A19's [sharp pair-loss bound](sparse-collision-concavity-agent19.md) by allocating the curvature of the parity noise itself across the disjoint collision cylinders. The quotient may have zero labels or torsion, so the positive-real double-fibre theorem alone would not prove this extension.

## 1. Exact loss decomposition and budgets
Put L=log 2, t=p(1-p), s=1-2p; by complementing all bits it suffices to study 0<p<1/2. Write y=1-s^2=4t and v=s^r. The distribution of U_r on J has probabilities (1+v)/2 and (1-v)/2. Put
    phi(v)=((1+v)log(1+v)+(1-v)log(1-v))/2.
Thus H(U_r)=L-phi(v) and its negative normalized curvature is N=y (phi(v(s)))_{ss}>0 off the fair point.

A pair of distinct equal-quotient subsets corresponds to a unique unordered template R={P,Q} of disjoint sets (one may be empty), with equal quotient sum; all outside bits are shared. Let m=|P|+|Q|, d=||P|-|Q||, a_R=2^(1-m). Its cylinder event consists of the two opposite patterns on the support. Distinct templates have disjoint events since each subset has at most one other quotient representation. At fair bits, therefore,
    sum_R a_R<=1, sum_R a_R m_R<=k, sum_R a_R d_R^2<=k.        (1)
For the third bound, with M=2|S|-k for a fair subset S, the conditional variance in a double quotient fibre is d_R^2, and zero in a singleton. The variance decomposition gives the bound by Var(M)=k.

If a template has m=1, its one label lies in J and its cylinder is the whole Boolean cube. There are no other templates; the quotient sum of the remaining k-1 bits is injective. The full entropy is (k-1)h_bin(p)+H(U_r) or (k-1)h_bin(p)+H(U_{r+1}), according as this label is 0 or h, proving the result directly. We may assume all m>=2.

For positive x,z, let F(x,z)=(x+z)log(x+z)-x log x-z log z. The two support patterns have probabilities x=p^a(1-p)^b,z=p^b(1-p)^a, a+b=m, |a-b|=d. Homogeneity of F integrates out the common outside bits. If the two lifts agree, merging loses g_R=F(x,z). If their difference is h, each parity outcome merges one pattern with the opposite parity of the other pattern, so the loss is
    ell_R=F(Ax,Bz)+F(Bx,Az), A=(1+v)/2, B=(1-v)/2.
Consequently
    H(A+U_r)=k h_bin(p)+H(U_r)-sum_R ell_R,                 (2)
where ell_R=g_R for agreeing lifts. This is an exact entropy identity, including arbitrary outside shared bits.

## 2. Scalar hyperbolic functions
Use u=atanh(s), so t=(4 cosh^2 u)^(-1). Define
    psi(z)=cosh(z)log(2cosh z)-z sinh z.
The elementary pair identities from A19 give
    0<=psi(z)<=L, psi'(z)<=0 for z>=0,
    psi''(z)=psi(z)-sech z, -psi''(z)<=1-L.
For completeness, psi is even, psi(z)=cosh(z)h_bin((1+tanh z)/2); psi'<=0 follows from z coth z-log(2cosh z) decreasing to zero. The binary entropy series gives h_bin((1+b)/2)>=L(1-b^2), hence psi(z)>=L sech z, giving the last bound.

Put z=d u>=0, w=atanh(v), b=tanh z. Since r>=1, 0<v<=s, w<=u. Define
    Psi(z,v)=[psi(z+w)+psi(z-w)]/(2 cosh w),
    J(z,v)=cosh z [phi(v)-phi(bv)].
The entropy chain rule for a binary prior with bias b and independent parity bias v gives Psi=psi(z)-J(z,v). Equivalently, insert x=t^(m/2)exp(z), z_mass=t^(m/2)exp(-z), A=exp(w)/(2cosh w), B=exp(-w)/(2cosh w) into the pair-loss formula. Thus for an opposite-lift pair,
    ell_R=2 t^(m/2) Psi(z,v).                               (3)
In particular 0<=Psi<=L and -Psi_zz<=1-L by the preceding bounds for psi and the denominator 2cosh w.

The derivative signs that matter are:
    d Psi_z<=0, Psi_v<=0, d Psi_zv>=0                       (4)
along z=d u, v=s^r. If d=0 the z-terms vanish. If d>=1, z>=u>=w, so psi' at both z+w and z-w is nonpositive. This proves the first sign. For the other signs, differentiation of J at fixed z gives
    J_v=cosh z(atanh v-b atanh(bv))
       =sech z integral_0^v dx/[(1-x^2)(1-b^2 x^2)],
    J_vv=sech z/[(1-v^2)(1-b^2 v^2)].
Thus J_v>=0. For d>=1, x<=v<=s<=b. The z-derivative of sech z/(1-b^2 x^2) is
    sech z * b * [-1+x^2(2-b^2)]/(1-b^2 x^2)^2<=0,
since x^2(2-b^2)<=b^2(2-b^2)=1-(1-b^2)^2. Hence J_zv<=0 and Psi_zv>=0. All differentiation is at interior parameters with positive denominators.

Finally,
    y^(m/2) J_vv <= phi''(v), y^(m/2) J_v <= phi'(v).      (5)
Indeed (1-b^2 v^2)>=sqrt((1-b^2)(1-v^2)) (it is at least each factor individually). Therefore the ratio of the first left side to phi''(v)=1/(1-v^2) is at most y^(m/2)/sqrt(1-v^2)<=y^((m-1)/2)<=1. Integrate the same bound from 0 to v at fixed z and s (all integration variables <=s), using J_v(z,0)=phi'(0)=0, to obtain the second. These inequalities are uniform even as p tends to an endpoint.

## 3. Allocating the noise curvature
For any function P(u), a direct differentiation of 2t^(m/2)P(u), with dp/du=-2t, gives
    -t ell_pp = (1/2)t^(m/2-1) [
      (m y-m(m-2)s^2)P+2(m-1)s P_u-P_uu].
Apply to P=Psi(d u,v(s)). From (4), -Psi_zz<=1-L, v_u>=0, and m>=2, the bracket is at most
    m y L + d^2(1-L)
      + J_vv v_u^2 + J_v[v_uu-2(m-1)s v_u].
Now v_u=y v_s, v_uu=y^2 v_ss-2s y v_s, and v_s,v_ss>=0 for r>=1. Drop the nonpositive term -2m s y v_s J_v. By (5), the resulting noise part, after multiplication by (1/2)t^(m/2-1), is at most
    a_R y^(m/2+1)(J_vv v_s^2+J_v v_ss)
       <= a_R y (phi(v(s)))_{ss}=a_R N.
We have proved the uniform pair inequality
    -t ell_R'' <= a_R [m L+(1-L)d^2]+a_R N                (6)
for opposite lifts. For agreeing lifts the same inequality without the final noise cost is precisely the A19 bound (or take P=psi(d u) in the displayed differentiation formula). The bound on the m-term is strict for s>0, since y<1 and L>0. This strictness remains even if other inequalities have equality.

Insert (6) in (2), and use all three budgets (1):
    -t H'' >= k-L sum_R a_R m_R-(1-L)sum_R a_R d_R^2
               +(1-sum_opposite R a_R) N >=0.
If there is any template, the strict m-term makes the final inequality strict off fair. If no template, (2) is simply k h_bin+H(U_r), also strict. Smoothness at fair gives nonnegative curvature there and continuity at endpoints yields strict concavity on the closed interval. This proves the theorem for arbitrary r, including r=1, which separately follows by applying the double-fibre argument to the augmented list.

The proof in fact uses only that the independent parity bias v(s) is nonnegative, <=s, and increasing convex on [0,1), with the corresponding symmetric entropy path. The power s^r is the common-Bernoulli instance. The result is a direct curvature inequality, not a perturbation or a numerical test. No original solution count.

## 4. Formal checks and frontier
[sims/ParityDoubleFull50.lean](../sims/ParityDoubleFull50.lean) checks four exact polynomial identities (mixed derivative sign, product denominator, Hessian transform and noise chain). Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed; all four declarations use only standard Lean axioms. The analytic entropy argument above is not fully formalized. Next: multiple independent quotient blocks with inhomogeneous pairs and overlapping lift collisions, larger quotient fibres, or order greater than two. The unrestricted finite quotient and positive weighted-real conjectures remain open.
