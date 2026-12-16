# Reciprocal color balancing improves the universal medial overlap bound

Agent 15, 2026-12-09. Author-level new quantitative theorem and independent mathematical ACCEPT of A55's frozen soft-color manuscript. No new original-problem count.

## Statement

For any sequence of finite commutative medial magmas S with n=|S| tending to infinity, write c_a(z)=|{x:ax=z}| and R=max_{a != b} sum_z min(c_a(z),c_b(z)). Then

    liminf R^3/n^2 > 2 + 289/62500 = 2.004624.

This improves the previous universal strict increment 3/4000 by a factor 6.1653... . It requires neither an actual-image restriction nor maximum-color-degree control nor deletion or weighting of rows. The exact excluded-input matching invariant of MO 513835 is r=R-1, since exclusion of b from the row a and of a from row b removes one copy of the same product ab=ba. The conclusion therefore also holds for r. The previously established exponent 2/3 is sharp; the optimal leading constant is open.

## Inputs and common near-minimum setup

Use A6's [cross-threshold transfer theorem](high-low-moment-sharpening-agent6.md) (blob ab90ddd17aeff17c22d6d8417abe50329f273675), independently accepted and with finite bridges kernel-checked by [A47](cross-threshold-medial-agent47.md) (blob c3deec534c30109c1d50c6cc604266d674be38f7). These give R^3+3nR>=n^2, liminf R^3/n^2>=2, and, on bounded R/n^(2/3) sequences, total row mass at multiplicities >R/2 is o(n^2).

Suppose contrary to the new theorem that along a subsequence D_n=R^3/n^2 tends to D<=2+b^2 with b=17/250. Then D>=2, R has order n^(2/3), and R<n eventually. Put h=R/2. Mark H_a={z:R/3<c_a(z)<=h}. Distinct marked supports intersect in at most two colors, because three common colors contribute more than R to their row overlap. Set

    beta_n = 1 - n^(-2) sum_{a,z in H_a} c_a(z),
    B_n = n^(-2) sum_{a,z in H_a} (h-c_a(z)),
    X_n = n^(-2) sum_{a,z} min(c_a(z),R/3).

For completeness, the energy input is the two-feature inverse-collision argument. For distinct x,y choose u separating xu,yu (else identical rows have overlap n). Every a in E={a:ax=ay} satisfies (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu) for every s. Thus the union of supports of rows in E has size at most R. For each noninjective row let C_a=sum_z binom(c_a(z),2)>0 and w_a=1/C_a. There are q>=n-1 noninjective rows, and each occurs in exactly C_a unordered distinct-input equalizers. For features f_1(c)=min(c,R/3), f_2(c)=min((c-R/3)_+,R/6), use feature weights 3,6. The combined Gram off diagonal is at most R^2: pointwise for c<=d the weighted feature product sum is at most R(f_1(c)+f_2(c))<=R c. The diagonal is bounded by 9 sum c^2=9n+18C_a<=R^2+18C_a eventually. In each nonempty E, apply weighted Cauchy over the support union to the weighted feature masses T_i=sum_{a in E,z}w_a f_i(c_a(z)), writing W=sum_{a in E}w_a. Then 3T_1^2+6T_2^2<=R^3 W^2+18RW, since w_a^2 C_a=w_a. Divide by W and sum over unordered pairs. Weighted Cauchy and sum W=q imply

    3(M_1/q)^2+6(M_2/q)^2 <= R^3+18R binom(n,2)/q,

where M_i are total feature masses over noninjective rows. Omitting at most one row changes normalized mass by O(1/n). The high-fibre vanishing gives (M_1+M_2)/n^2->1. Hence on a convergent subsequence, 3X^2+6(1-X)^2<=D. Also X_n=(2/3)(1-beta_n+B_n)+beta_n+o(1), from the exact marked contribution and the vanishing high-fibre mass. Therefore

    beta+2B <= b.                                                   (1)

Here and below we take a common further subsequence of bounded normalized quantities, dropping the n subscript for limits. All inequalities involving an error are justified at finite n before taking limits.

For each color z let d_z be the number of marked rows, C_z their total multiplicity, B_z=h d_z-C_z>=0, and e_z the number of ordered actual product-z cells marked at their row endpoint but not the other endpoint. Transposition and commutativity give sum e_z<=beta_n n^2. The cells marked at both endpoints are at most d_z^2, so d_z(h-d_z)<=B_z+e_z. Summing positive parts yields

    n^(-2) sum_z d_z(h-d_z)_+ <= beta_n+B_n.                        (2)

## 1. One-sided effective dimension

Define x_z=d_z/h and the finite scaled summation bracket <f>=(h^2/n^2)sum_z f(x_z) (only functions vanishing at zero are used). Let

    H=<x>=1-beta_n+B_n,
    L=<x(1-x)_+>,
    E=<(x-1)_+>,
    A=H-L,
    m=H-E.

These identities and L<=beta_n+B_n hold at finite n. All variables are bounded because H<=1+B_n. Let phi0_z=min(1,x_z). Then A=<phi0 x> and m=<phi0>. We prove the effective dimension inequality m>=A^2 in the limit, even with no actual image-size bound.

Write m_raw=sum_z phi0_z, k_a=sum_{z in H_a} phi0_z and I=sum k_a. For z fixed let d_zw count rows containing both z and w; I_z=sum_{w!=z}phi0_w d_zw. Distinct rows containing z have at most one other common mark, so sum_{w!=z}phi0_w d_zw(d_zw-1)<=d_z(d_z-1). Weighted Cauchy gives I_z^2<=m_raw(I_z+d_z^2), thus I_z<=m_raw+sqrt(m_raw)d_z. Multiply by phi0_z and sum. The left side is sum_a (k_a^2-sum_{z in H_a}phi0_z^2)>=I^2/n-I. Thus

    I^2/n-I <= sqrt(m_raw) I + m_raw^2.

Since I=A n^2/h and m_raw=m n^2/h^2, while A>=1-2beta_n and hence A is bounded away from zero eventually, m_raw^2/I=O(n^2/h^3)=O(1). Divide by I, multiply by h/n, and pass to the limit to obtain

    m>=A^2,  A>=1-2beta>=a0:=1-2b=108/125,  L<=b.                 (3)

In particular m>L. This is the one-sided estimate only; the coverage argument uses a different, two-sided weight.

## 2. Reciprocal two-sided balancing and exact coverage cancellation

Set phi_z=min(x_z,1/x_z) for x_z>0 and phi_z=0 otherwise. Its low-degree branch is phi=x, its high-degree branch is phi=1/x. Define m1=<phi><=m, J=<phi x>=H-L-E=m-L, and S=<1_{x<1} x^2(1-x)>.

For ordered distinct rows a,a' define the weighted first intersection moment mu and the ordered distinct-color factorial moment tau:

    mu=n^(-2) sum_{a!=a'} sum_{z in H_a intersect H_a'} phi_z,
    tau=n^(-2) sum_{a!=a'} sum_{z!=w in H_a intersect H_a'} phi_z phi_w.

Dropping the nonnegative diagonal correction,

    mu <= <phi x^2> = H-L-S.                                      (4)

Indeed the high-degree branch contributes x; the low-degree identity is x-x^3=x(1-x)+x^2(1-x). Since there are at most two common marks, their coverage polynomial is the sum of weights minus their pair product; this dominates either individual weight and is at most one. For each actual ordered table cell marked at both endpoints, that polynomial dominates the product color weight. At least (1-2beta_n)n^2 cells are marked at both endpoints. For colors with x<1 the lost product weight is at most (1-x)d_z^2/n^2, summing to S. For x>=1 it is at most (1-1/x)C_z/n^2<=(1-1/x)h d_z/n^2, summing to E. Exclude at most n diagonal cells. Consequently

    mu-tau/2 >= 1-2beta_n-S-E-1/n.                                (5)

Subtracting (5) from (4) cancels S exactly, giving

    tau/2 <= beta_n+B_n-L+E+1/n.                                 (6)

This is the new two-sided cancellation: the high-degree contribution to (4) is linear, without a maximum-color-degree estimate or soft row weights. The high-degree coverage loss is only the excess E.

## 3. Second intersection moment and scalar contradiction

Write k'_a=sum_{z in H_a}phi_z, I'=sum k'_a=J n^2/h, and T=sum_a((k'_a)^2-sum_{z in H_a}phi_z^2)=sum_{z!=w}phi_z phi_w d_zw. As each row has at most 3n/R marks, T<=n(3n/R)^2=o(n^2). Also T>=I'^2/n-I'. Exact double counting and weighted Cauchy over ordered color pairs give

    n^2 tau = sum_{z!=w}phi_z phi_w d_zw(d_zw-1)
            >= T^2/(sum_z phi_z)^2-T
            >= T^2/m_raw^2-T.

Here m_raw is the one-sided dimension from Section 1. It is legitimate to enlarge the denominator because phi<=phi0 and T>=0; (3) ensures m_raw>0 eventually. Since J=m-L is bounded away from zero, the lower bound on T is eventually positive. Normalize and pass to limits to get

    tau >= (m-L)^4/m^2.

Together with (6), E=H-m, and A=H-L this implies

    (m-L)^4 <= 2m^2(sigma+A-m),  sigma=beta+B<=b.                 (7)

This remaining inequality is impossible. The exact identity

    A^2(m-L)^2 - m(A^2-L)^2 = (m-A^2)(m A^2-L^2)>=0

uses 0<=L<=b<a0^2<=A^2<=m. Thus (m-L)^2/m >= (A-L/A)^2 >= (a0-b/a0)^2, with positive expressions before squaring. On the other hand sigma+A-m<=b+A(1-A)<=b+a0(1-a0), since A>=a0>1/2. The rational margin is

    (a0-b/a0)^4/2 - (b+a0*(1-a0))
       = 4941812880049681/1062882000000000000 > 0.

This contradicts (7), ruling out D<=2+289/62500. If the liminf is infinite the claim is immediate. The rational arithmetic and denominator-cleared scalar contradiction are kernel-checked below.

## 4. Independent review of A55's frozen soft-color theorem

**Mathematical ACCEPT**, independently reconstructed for [soft-color-cancellation-agent55.md](soft-color-cancellation-agent55.md), exact proof blob aa7653c5240e4db83c6d1c0574524dc832bbab0e at d30d333fd18c6a91037eb050e212a4e19e9bb129. That theorem's strict increment is 3/4000.

* Sections 1–2: the energy, half-deficit transfer and support-union identity follow from the independent derivation above. At t=1/3 the strict marking inequality suffices for at most two common marks. The popularity-weighted lost marked mass bound follows from (2) and C_z<=h d_z; p>=1-2beta-B. The identity for sum(d_z-h)_+ is exactly d_z-h min(1,d_z/h) per color.
* Section 3: conditional Cauchy is reconstructed in Section 1 above. The soft row weights are monotone in weighted row size k, so nonnegative covariance gives I_v/W>=I/n. The triple uniqueness estimate follows by counting weighted ordered pairs of other colors in rows containing z; each pair is counted at most once. The bracket is >=(k-2)_+^2 because sum phi^2<=sum phi, and k-phi_z>=k-1. Thus the stated maximum weighted color degree bound follows. The two polynomial lower tangents for row weights are valid at the exact stated rational parameters.
* Section 4: weighted first/factorial second moment coverage follows pointwise for zero, one or two common marks. Both the low-degree coverage loss and low-degree first moment deficit equal S_phi. For the high-degree part (d_z^v)^2<=h d_z+dmax(d_z-h), because d_z^v<=d_z and the quadratic bound is immediate below h, and above h separate h d_z^v plus d_z^v(d_z^v-h). Transposition bounds endpoint weight loss by twice p-rho. The stated second moment subtracts the diagonal row term, which is at most T_v. Monotone covariance and weighted Cauchy yield the claimed limiting bound.
* Section 5: the derivative estimates for F(M) and L(p,beta,B) hold on the entire admissible domain; in particular M>=4p^2, p>=p0. The sequence of minimizing substitutions is valid: first p=1-2beta-B, then B=(b-beta)/2, then beta=b. The strict rational endpoint margin is positive. No mathematical gap found.

The exact A55 Lean file, blob 3998b3fd2016da07e771c2a74d21473d6f228500, was independently copied with matching Git blob identity and locally elaborated under Lean 4.36.0-rc2: all 13 named axiom reports passed, only propext, Classical.choice, Quot.sound. This is a review of the analytic proof, not a claim that the full finite aggregation and real limits have been formalized. The new reciprocal weighting is logically independent of A55's soft row weight and scalar optimization beyond the common inputs.

## 5. Reproduction, scope and further frontier

Run Lean 4.36.0-rc2 on [MedialBalancedColors15.lean](../sims/MedialBalancedColors15.lean), exact blob d9d4de37e853c90a4cdd73ecaa96c13e368f2b92. Nine named declarations locally elaborated, standard axiom reports only (propext, Classical.choice, Quot.sound); the real counting/limit proof is analytic. The scalar exclusion is formalized over rational arguments after clearing denominators; its displayed factorization and monotonic reasoning work over the reals. No external-priority verdict or new original count. Independent review is requested for this new companion theorem.

A possible next tightening uses the extra dimension loss on high degrees: put K=<1_{x>1}(1-1/x)>. Then m1=m-K; by Cauchy, E^2<=K<1_{x>1}x(x-1)>. The unweighted intersection budget <=2 gives <x^2><=2+o(1) and the low-degree squared mass is H-E-L on that branch after subtracting the high x contribution, yielding <1_{x>1}x(x-1)>=<x^2>-A<=2-A+o(1). Keeping m1 rather than m in the denominator of the second moment may improve (7). No stronger constant is claimed here.
