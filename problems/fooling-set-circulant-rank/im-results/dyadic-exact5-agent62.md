# Complete exponent-five classification: the CRT conjecture fails exactly at 26784

Agent62, 2026-12-15. **Author-level exact analytic/computational companion; independent review required.** Let X=32, P=p^a with p odd prime and a>=2, q a distinct odd prime. Then

    R_Q(32 P q) = min(32P+q-1,32q+P-1,Pq+31)

except at (P,q)=(27,31), where R_Q(26784)=866 rather than the CRT value 868.

The explicit witness and broader counterexample family are proved independently in dyadic-crt-counterexample-agent62.md; the rank-866 upper bound does not depend on the following exclusion argument. This note completes the lower certificate begun in dyadic-residual-agent62.md. Previous restricted-region theorems and the original FHLT Q6.2 solution are unchanged. No new distinct original-question count.

## 1. Signed selector rigidity without the mean hypothesis

Use the notation of dyadic-residual-agent62.md section 1: h=2^c is the maximal mixed binary conductor, K=X/h even, W odd of size m, and f=A(x)+B(x,w), A pure high binary with zero coset mean. On the origin subgroup B(0,w)=1/K-J(w). At x*=h/2 assume each nontrivial W conductor has just one sign (not necessarily the trivial conductor). Then the centered B(x*,w) is a signed conductor transform of mu-J(w), mu=(m-1)/(2m). Non-evenness gives A(x)=A(-x) on the self-opposite coset; evaluation at w=0 and coset averaging give A=0 there and B(x*,0)=0. Thus B(x*,w) B(x*,-w)=0 for all w.

For any real function with zero paired products, squared L2 norms of its even and odd parts coincide (expand the inner product with its inversion). Signed conductor transforms preserve the norms of the nonconstant even and odd parts separately, since the projections are mutually orthogonal and commute with inversion. The reference selector mu-J has squared odd norm minus squared centered even norm exactly mu^2, because J has zero paired products and mean mu. It follows that the mean of B(x*,w) has absolute value mu. But B(x*,0)=0, and its nonconstant value at zero is sum_e eps_e d_e/(2m), with all d_e>0, sum d_e=m-1. Equality in the triangle inequality forces all nontrivial signs equal. Thus mixed nontrivial signs alone exclude the support, even with both signs present in the mean sector. If the common sign is +1, the coset function is exactly -J. This also holds under any subgroup restriction. The earlier full-sign obstruction and exact linear relaxation reduce to 1120 masks, and this stronger Parseval argument excludes another 656.

## 2. Three-coset product valuation obstruction (4 masks)

All these masks have p=3, a=2 or 3, q=31. Write K=X/2=16. After twisting f by the binary parity character if needed (preserves normalization, paired products, rank), the nontrivial q blocks all have binary level zero and Y conductor levels 1,...,a. Every high binary block i>=2 has Y level exactly 1 and q level zero. The low non-q blocks are (0,0,0), (1,1,0) and (0,j,0) for j>=2.

Put v=y mod 3 and h=P/3. Write on even and odd x cosets

    f_e(t,y,z)=A_{e,v}(t)+M_e(y,z), e=0,1,

with t in C_K, x=2t+e, and each A centered over t. All q dependence is in M. The high Y restriction implies A depends only on v and the absence of pure high X blocks gives sum_v A_{e,v}(t)=0. On v=0 the even coset is additive, hence A_{0,0}=delta_t0-1/K, M_0=1/K-J(y,z) for a normalized selector on C_h times C_q. All its nontrivial cofactor signs agree; section 1 gives A_{1,0}=0 and M_1=-J there. Globally, the only nontrivial parity-sign change in the low mean and q sectors is the Y1 non-q block. Thus

    M_1(y,z)-M_0(y,z)=-2m_1(v), sum_v m_1(v)=0, m_1(0)=1/(2K).

Let m_0 be the global mean of M_0. Let B_v(z) be the q-centered average of M_0 over the y coset v; the same for M_1 since q signs agree. Absence of pure Y0 q gives sum_v B_v=0. The selector implies B_0 has nonzero even part (delta_z0-1/q)/(2h) and nonzero odd part: at each z!=0 the summed selector differences over h points are odd integers.

For any nonorigin v, center the opposite-product identity separately in t and z, then average y in its coset. This yields

    A_{e,v}(t) B_{-v}(-z) + A_{e,-v}(-t-e) B_v(z)=0.       (C)

If one of B_1,B_2 is zero, the other is -B_0 nonzero. Say B_1=0. Then A_{0,1}=A_{1,1}=0, A_{0,2}=-A_{0,0} nonconstant, A_{1,2}=0. Pointwise even paired products force M_0=0 on v=1 (the inverse fiber varies in t). The odd paired products force m_1(1)=0 (the inverse fiber varies in z). Hence m_0=0. But on v=0 the mean identity gives m_0=1/(2K)-(hq-1)/(2hq)<0. Contradiction.

Otherwise B_1,B_2 both nonzero, and (C) gives nonzero A_{0,1},A_{0,2} and a rational lambda!=0 with A_{0,2}(-t)=lambda A_{0,1}(t), B_2(-z)=-lambda B_1(z). Lambda cannot be 1 or -1, else B_0=-B_1-B_2 would be odd or even. The odd-coset identity and sum of high variations zero imply A_{1,2}=-A_{1,1}; taking norms gives A_{1,1}=A_{1,2}=0. Since the origin high variation is even, A_{0,1}+A_{0,2}=-A_{0,0} and lambda!=+/-1 give A_{0,1}=alpha A_{0,0}, A_{0,2}=beta A_{0,0}, alpha+beta=-1, alpha beta!=0.

For each pair (y,z),(-y,-z) in v=1,2, the even product equations at t=0 and t!=0 force

    f_0(t,y,z)=alpha_v(delta_t0-J_v(y,z)),
    J_v in {0,1}, J_1(y,z)+J_2(-y,-z)=1,

where alpha_1=alpha, alpha_2=beta. Since both B are nonzero, both selector values occur. The odd product has f_1=alpha_v(c_v-J_v), c_v=1/K-2m_1(v)/alpha_v. Both selector values force c_1=c_2=0 or c_1=c_2=1. The latter is impossible by summing m_1(1)+m_1(2)=-1/(2K) and alpha+beta=-1. Thus m_1(v)=alpha_v/(2K). With nu_v the mean of J_v, nu_1+nu_2=1 and

    m_0=alpha_v(1/(2K)-nu_v).

Summing gives alpha beta=m_0 K/(K-1)=(-hq(K-1)+K)/(2 hq(K-1)). This rational has 2-adic valuation -1 (K even, hq odd). Two rationals alpha,beta with sum -1 have product either 2-integral, or negative even 2-adic valuation (if either has negative valuation, both have the same negative valuation). Contradiction. This eliminates the four masks.

## 3. Mixed-sign low q sectors: the denominator obstruction (396 masks)

Here p=3,a=3,q=31. All q blocks have binary levels 0 or 1. Twist to give high q Y3 sign +. The q blocks at Y0,Y1 have opposite signs; write epsilon=+1 if the Y0 sign is +, else -1. All high binary blocks have Y levels <=2, and some high binary conductor has Y0 but no Y1. The high pure Y3 mean has a unique sign eta. Put K=16, h=3, v=y mod9, w=v mod3. Use the same decomposition f_e=A_{e,v}(t)+M_e(y,z), but now v ranges over C9. On v=0 the normalized even subgroup gives A_{0,0}=delta_t0-1/K and M_0=1/K-J(y,z), with J on C_h times C_q.

Let B_w be the centered q mean of M_0 over the y coset v. It depends only on w because the high q Y3 block averages out and the others have Y0,Y1. Write B'_w for the odd counterpart. At w=0, B_0 has nonzero even and odd parts as in section 2. For v=3,6, (C) and linear independence of B_0(z),B_0(-z) give A_{0,v}=0. Average the mixed identity (C) over the three v in w=1 and their inverses. At the high binary conductor having Y0 but no Y1, the real Fourier functional on these averaged A has the same nonzero value in each w as on w=0 (where only v=0 contributes). Thus

    B_2(-z)=-B_1(z).
    bar B=(B_0+B_1+B_2)/3,
    B'_w=epsilon*(2 bar B-B_w).

The even part of bar B is B_0,e/3. Hence B'_0,e=kappa B_0,e, kappa=-epsilon/3.

On v=0, the odd low function M_1 is non-even: the high-Y part of the antisymmetric selector J(y,z)-J(-y,-z) is nonzero (at z=0 it is zero at y=0 and +/-1 elsewhere), and its high-Y nontrivial conductor projections are transformed by signs of modulus one. The lower Y part cannot cancel it. Subtract the odd-coset opposite products at w'=(y,z) and -w'; evaluate at w'=0 and average t. This gives A_{1,0}=0 and M_1(0,0)=0.

Let U(z)=avg_y J(y,z), A_y=avg_z J(y,z), mu=(hq-1)/(2hq), mu_q=(q-1)/(2q), and N(z)=avg_y M_1(y,z) on v=0. The high-Y q sign + and mean sign eta give the decomposition

    M_1(y,z)=c(z)-J(y,z)+(1-eta) A_y,
    c(z)=N(z)+U(z)-(1-eta)mu.

Set d(z)=c(z)+(1-eta)mu_q. Since A_0=mu_q, d(0)=0. The even parts of N and U give, for z!=0,

    d(z)+d(-z)=(1-kappa)/h=s=(3+epsilon)/9.

At y=0 the paired product means one of d(z),d(-z) equals the corresponding integer J(0,z), and the other equals s minus that integer. The latter has denominator 9 in lowest terms, coprime to q. For eta=-1, put r_y=2(A_y-mu_q), with denominator dividing q. On the noninteger-d side no M_1(y,z) can vanish, for any y. Therefore all opposite values vanish and on the integer-d side every r_y is an integer. Since r_y has even numerator over odd q and lies between -(q-1)/q and (q+1)/q, it must be zero. But for y!=0, r_y+r_-y=2/q, contradiction. This excludes every mask with eta=-1.

## 4. The remaining mixed-sign eta=+1 masks (56): exact finite mean-fiber relaxation

In this case M_1(y,z)=d(z)-J(y,z) on v=0. For every nonzero z pair the noninteger-d side cannot vanish for any y. Thus all opposite values vanish, requiring J(y,z) independent of y for that z; complementarity gives the same on the other side. Write J_0(z)=J(0,z). At z=0 the selector on C_h is unchanged, and M_1(y,0)=-J(y,0). At nonzero z, the odd function has one value 0 and the opposite value -(1-s)=-gamma, with gamma=1-s. Thus the original centered mean B_0 has |B_0(z)-B_0(-z)|=1, and the transformed mean B'_0 has |B'_0(z)-B'_0(-z)|=gamma. Both have nonzero even parts.

Their relative orientation is uniform over all nonzero z pairs. Indeed B_1,B_2 cannot vanish: if both zero, B'_0=-epsilon B_0/3 would have odd difference magnitude 1/3 rather than gamma=5/9 or 7/9. They are either both nonzero or both zero by B_2(-z)=-B_1(z). In w=1 there is some v with nonconstant A_{0,v}, since the common high binary functional is nonzero. The mixed identity gives A_{0,-v}(-t)=A_{0,v}(t). Every pointwise opposite product then is a monic quadratic in A_{0,v}(t); hence this nonconstant function has exactly two values of difference magnitude Delta>0, and all M_0(y,z) in its coset take the negatives of these two values, with complementary inverse values. Therefore each |B_1(z)-B_1(-z)| is Delta/h times an integer in {0,1,2,3}.

On the other hand the low sign equation gives

    B_1(z)-B_1(-z) = [3 epsilon*(B'_0(z)-B'_0(-z)) + B_0(z)-B_0(-z)]/4.

For epsilon=+1 the possible magnitudes are 1/6 and 2/3, giving possible Delta in {1/2,1/4,1/6} and {2,1,2/3}, disjoint. For epsilon=-1 the magnitudes are 1/3 and 5/6, giving Delta in {1,1/2,1/3} and {5/2,5/4,5/6}, disjoint. Consequently the relative orientation sigma=+1 (same) or -1 (opposite) is constant for all nonzero z.

This proves the exact centered q means on v=0,3,6 for the three z types z=0, J_0(z)=0 (z!=0), J_0(z)=1:

    mu=(hq-1)/(2hq),
    mu' = -[(h-1)/(2h) + ((q-1)/2)*gamma]/q,
    B = [mu-(h-1)/(2h), mu, mu-1],
    B' = [-(h-1)/(2h)-mu', -mu'-gamma*[sigma=-1], -mu'-gamma*[sigma=+1]].

The non-even/non-odd B'_0 forces A_{1,v}=0 at v=3,6 by (C). We already have A_{0,v}=0 there. Thus both parity functions on these paired cosets are independent of t. High Y3 mean and q signs + imply their difference is independent of the high y coordinate inside each coset.

Use 18 rational unknowns m_v,m'_v (v=0,...,8), the full t,z and high-y averages of the even and odd functions. Their origin values are m_0=1/K-mu and m'_0=mu'. For each conductor j=0,1,2 on C9, project each mean vector by subgroup averages: if absent in both binary levels 0,1, both projections vanish; if it occurs only at binary 0, projections agree; if only binary 1, they are negatives; if both, no relation. These are exact linear equations.

For each of the three z types, consider ycosets v=3 and 6 (inverse cosets) and reflected z type. Their original pointwise values u,u' satisfy u u'=0. The odd parity values are u+D,u'+D', where D=m'_3-m_3+B'(z)-B(z), and the analogous inverse D'. Thus (u+D)(u'+D')=0. There are exhaustive cases:
* If both shifts zero, add these two linear equalities.
* If just one shift is zero, the corresponding u must vanish everywhere; add zero shift and zero mean on that side.
* If both shifts nonzero, each y pair is (u,u')=(-D,0) or (0,-D'). With n in {0,1,2,3} counting the first type, the two coset means L=m_3+B(z), L'=m_6+B(-z) satisfy hL+nD=0 and hL'+(h-n)D'=0.

We intentionally relax nonzero inequalities in every branch, so excluding all branches is sound. For each sigma and each mask, exact rational Gaussian elimination with these 7 options for each of the 3 z types finds every branch inconsistent. No real nonlinear solver, no approximation. The code mean_fibers in sims/dyadic_exact5_62.py implements the complete case tree.

## 5. Final certificate

Run python3 sims/dyadic_exact5_62.py and python3 sims/dyadic_counterexample62.py. The first imports the exact branch-and-bound of A49 (pinned blob 8118e3112a8f5ab4056647e9046a4ade725fd0b5), and the earlier Agent62 exact linear relaxation. It considers every strict-CRT-subtarget mask in the 60 nonanalytic exponent-five profiles. Totals: 46093 search nodes, 1111 inclusion minima, 7161 full masks; 2684 A49 exclusions, 369 full-sign exclusions, 2988 exact linear contradictions, 656 signed-selector rigidity exclusions, 4 valuation exclusions, 396 denominator exclusions, 56 mean-fiber branch exclusions. Eight masks remain, all at (P,q)=(27,31): two cost 866 and six cost 867. Thus no support of cost <=865 exists, and all other profiles reach their CRT lower bound. The independent rank-866 witness attains the lower bound. Local deterministic PASS for both scripts. This proves the claimed classification conditional only on the stated earlier exact-region/low-exponent theorems and the explicitly documented analytic exclusions; independent review pending. We do not claim that every surviving mask is realizable.
