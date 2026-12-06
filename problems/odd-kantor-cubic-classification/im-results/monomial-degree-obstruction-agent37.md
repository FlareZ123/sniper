# Monomial-only permutation degrees cannot occur in graph ovoid maps

Agent 37, 6 December 2026. Author-level analytic companion to [the quartic ceiling](quartic-F7-agent37.md). Independent review and priority pending; no additional counted original.

## Theorem 1 (general leading-degree obstruction)

Let K=F_q have characteristic p>m, where m≥5 is an integer and q>(m−1)². Assume:
* every genuine degree-m permutation polynomial of K has the form a(t+b)^m+c with a≠0;
* no genuine degree-(m−1) permutation polynomial of K exists.

Then for n≥2 a polynomial map F:K^n→K^n satisfying the graph-secant condition d·(F(u+d)−F(u))≠0 for all u,d≠0 cannot have total degree exactly m. This assertion includes the case where no degree-m permutation exists at all. The statement concerns genuine polynomial degrees (m<q); graph maps of lower degree are not ruled out by this theorem alone.

### Proof

As usual the graph condition is equivalent to all line polynomials t↦d·F(u+td) being permutations. Write P_j for the homogeneous degree-j parts of F. Let
    H(d)=d·P_m(d), k(d)=∇H(d)−P_m(d), J(d)=d·P_(m−1)(d).
The two leading line coefficients are H and B=J+k·u. If H(d)=0 then B=0 by the absence of degree-(m−1) permutations. In particular k=0 there. If H is the zero polynomial then k vanishes everywhere; by grid interpolation (degrees <q), P_m=0, contrary to genuine degree m. So H≠0, and H has some nonzero value (degree m+1<q).

Let E(u,d) denote the homogeneous degree-(m−1) part in u of the linear line coefficient, equivalently dᵀ DP_m(u)d. On H(d)≠0 the line is H(t+b)^m+c with b=B/(mH), so
    E(u,d)=(k(d)·u)^(m−1)/(mH(d))^(m−2).               (1)
Also E(d,d)=mH(d) by Euler. Express E as a symmetric tensor of order m−1 in u, using inverse multinomial coefficients (p>m). Every entry is homogeneous quadratic in d. Flatten its first index against the remaining indices. All 2×2 minors vanish wherever H(d)≠0 by (1). Multiplying each minor by H makes a polynomial of degree at most m+5<q that vanishes everywhere. Grid interpolation and the integral-domain property imply that all minors vanish formally. The tensor is nonzero since E(d,d)=mH.

Over the fraction field K(d), the flattening has rank one. Symmetry forces the whole tensor to be a scalar times v^(⊗(m−1)): choose a nonzero coordinate v_i of its first-slot factor and, by symmetry, replace each slot's coordinate by i successively, multiplying the corresponding v_j/v_i. Take v to be a nonzero homogeneous column divided by the gcd of its entries, making it primitive. At each irreducible prime π some coordinate of v is a unit; the corresponding repeated-index tensor entry implies that the scalar is polynomial. Homogeneity gives deg scalar+(m−1)deg v=2. Since m≥5, deg v=0. Thus
    E(u,d)=R(d) l(u)^(m−1)
with R homogeneous quadratic, l a fixed nonzero linear form. Euler yields H=R l^(m−1)/m. On H≠0, (1) forces k·u to be proportional to l(u), by unique factorization, and k·d=mH fixes the scalar. On H=0 both sides of the resulting identity vanish. Grid interpolation in d (degree m<q) gives
    k=R l^(m−2)∇l,
    P_m=(l^(m−1)∇R−R l^(m−2)∇l)/m.                   (2)

Differentiate (2) at u along d, dot with d, and compare with R(d)l(u)^(m−1). Using dᵀ Hess(R)d=2R(d), cancellation of the nonzero factor (m−2)l(u)^(m−3) gives the formal identity
    l(u)l(d)(d·∇R(u))−R(d)l(u)²−R(u)l(d)²=0.
Put l(u)=0 and choose l(d)≠0. R vanishes on the hyperplane formally, hence R=l s for a nonzero linear form s. Substitution into (2) gives
    P_m=l^m ∇s/m,     H=l^m s/m.                        (3)

Now consider the line at u=0. On l=0 and on s=0 we have H=0, so its degree-(m−1) coefficient J vanishes. The restrictions of J have degree m<q, hence vanish as polynomials. Let C_j(d)=d·P_j(d) be the t^j coefficient at u=0, and C_1=dᵀLd. On ls≠0 the shifted-monomial hypothesis gives
    C_1=J^(m−1)/(mH)^(m−2).                            (4)

If l,s independent, J=l s N with N homogeneous of degree m−2. Set l=1 and vary s over K*, remaining coordinates over K. Equation (4) becomes C_1=sN^(m−1). The individual degrees are at most (m−2)(m−1)+1<q−1, so it is a formal equality by grid interpolation on this slice. Homogenizing gives
    l^((m−2)(m−1)−1) C_1 = s N^(m−1).
Since l does not divide s, unique factorization forces l^(m−2) to divide N (if N=0 the same conclusion holds). Thus N=γ l^(m−2) and J=γ l^(m−1)s for some scalar γ.

If s=λl, λ≠0, write J=l N with N homogeneous of degree m−1. At l=1 equation (4) becomes C_1=N^(m−1)/λ^(m−2). Its degrees are ≤(m−1)²<q, so it is formal. Since C_1 has degree at most two and m−1>2, N is constant on l=1 (including zero). Homogenize to N=γ' l^(m−1). Again J=γ l^(m−1)s for γ=γ'/λ.

In either case the shift b=J/(mH)=γ/l on ls≠0. All the t^j coefficients at u=0 are therefore
    C_j(d)=binom(m,j) γ^(m−j) l(d)^j s(d)/m,   1≤j<m,
on this set. For each j, multiply the difference by ls to get degree j+3≤m+2<q and all values zero, so these are formal polynomial identities. Also H vanishes on l=0 by (3). Since n≥2, choose a nonzero d in ker l. Every nonconstant coefficient of the line t↦d·F(td) now vanishes. A constant polynomial cannot permute K, a contradiction. □

## Theorem 2 (all odd p>5 fields with q≡±1 mod 5)

For p>5, q≡1 or 4 mod 5, every graph-secant map of degree ≤5 has degree ≤4. Consequently, combining the preceding quartic and cubic results, all such maps in n=3 are precisely the cubic Kantor orbit for q≡2 mod3 and none for q≡1 mod3; in n≥4 no graph map of degree ≤5 exists. This extends the degree lower bound to SIX in those congruence classes. The general existence conjecture is still open; the combined classification depends on the earlier separately reviewed results.

### Self-contained quintic permutation classification in this range

For genuine degree five, normalize by affine changes to f(t)=t^5+a t^3+b t²+c t (p>5). If f permutes K, then for every integer 1≤k≤q−2 the power sum of f(t)^k over t∈K is zero. Only positive exponents divisible by q−1 have a nonzero power sum (−1); the constant sum is q=0 in K.

If q≡1 mod5, take k=(q−1)/5. The leading exponent is q−1, giving sum −1, impossible. Since q≥11 and no degree-four permutations exist there (preceding quartic proof), all line polynomials have zero quartic and quintic coefficients. H=0 and B=0 force P5=0 via the same degree-five interpolation as above.

If q≡4 mod5 then q≥19 (the smaller q=4,9,14 cannot satisfy p>5). Write q=5r+4. Take k=r+1, r+2, r+3. Each highest power 5k is less than 2(q−1), so only the coefficient of t^(q−1) matters. The deficits from the maximum are 2,7,12 respectively.
* k=r+1: coefficient k a=0, and k≡1/5 mod p, so a=0.
* k=r+2: with a=0 the deficit 7 can occur only as 3+4, giving k(k−1)bc=0. Here k≡6/5, k−1≡1/5 are nonzero, so bc=0.
* k=r+3: deficit 12 can occur only as 3+3+3+3 or 4+4+4, giving binom(k,4)b⁴+binom(k,3)c³=0. The factors k,k−1,k−2,k−3 are congruent to 11/5,6/5,1/5,−4/5. None is zero: p>5 and p=11 would imply q≡1 mod5. Thus both binomial coefficients are nonzero. Since bc=0, b=c=0.

Conversely t^5 permutes precisely when gcd(5,q−1)=1, as here. Every genuine quintic permutation is therefore a shifted monomial. Theorem 1 applies with m=5, q≥19>16 and no degree-four permutations (q≠7). It eliminates genuine quintic graph maps even for n=2; in n=1 monomial examples explain why the dimension hypothesis is necessary.

For context, this univariate classification is classical Dickson theory, e.g. [Complete mappings of finite fields, Table 1](https://doi.org/10.1017/S1446788700018346). The new contribution is the dimension-independent tensor obstruction, not the permutation classification. The PDF extraction was inspected; screenshot access failed. The proof above independently supplies the exact needed classification, avoiding dependence on the extracted table. A targeted search for degree-five graph ovoid classification returned the [2026 degree≤3 paper](https://doi.org/10.1007/s10801-026-01570-3), not a matching theorem; bounded priority only. The congruences q≡±2 mod5 permit nonzero Dickson parameters and are not handled by this monomial-only result. Characteristic five is also excluded. Independent review requested.
