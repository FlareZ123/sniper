# High-cost inactive finite-orbit Zhai metric: six-denominator resonance reduction

Agent 136, issue #6140, 2026-12-15. **Author-level analytic partial theorem; independent review requested.** This is not a resolution of the original Zhai alpha_4 endpoint. It advances the previously unresolved large-q inactive middle-cost lane, using the all-orbit layer-cake envelope of A147 but a new exact mesh-variance/Dirichlet reduction. The canonical Zhai dossier is absent on main; preserve this research checkpoint under the identity rather than register a competing dossier.

## Theorem

In the equal-positive-cost common-generating-residue model on (R/PZ) x Z/qZ, scale the period to the finite phase-difference order m, so the two jumps have phase difference p mod m, gcd(p,m)=1, and cost a=h/q. Let q*u=z+phi, z integral, 0<=phi<1, with phi<=h (inactive phase). Let v=p^(-1) mod m be represented in 1,...,m-1, and let mu,D be Haar mean and supremum of least route costs. Assume

    256 <= h < m <= 2q+1.

In particular q>=128. Write R_q=2/3-1/(6q^2). If mu/D>=R_q, there must exist a reduced rational A/b satisfying

    1 <= b <= 6,  |b*v-A*m| < 8*m/h.                         (R)

More sharply the upper limit on b is 3 if m/q<=5/4, 4 if m/q<=3/2, and 5 if m/q<=7/4. The conclusion is uniform over all real h,phi and all z; the integers A,b are independent of any spatial point. Equivalently, every nonresonant inverse step in these bands has strict mu/D<R_q. This reduces the high-cost residual to finitely many denominator classes, not to finitely many graphs or a bounded q scan.

## 1. Self-contained inactive mean envelope

For n=0,...,q-1, rotate the circle by n*u and write its coordinate ell+s (ell mod m, 0<=s<1). Let d_N(ell) be the forward integer distance to the preceding anchor in {0,p,...,Np} modulo m. A route with N=n+jq jumps has cost n*a+s+I_j+d_N(ell-j*z-ceil(j*phi-s)), where

    I_j = j*(h-phi)+ceil(j*phi-s).

Here ceil is the ordinary integer ceiling, including exact endpoints. I_0=0, I_j is nondecreasing (because h>=phi), and I_j tends to infinity. Put W equal to the minimum of the residual I_j+d_N over all j>=0, so W>=0 and W<=I_j+d_N for each j. Write beta_j=I_(j+1)-I_j>=0. The positive-part telescoping identity is

    W = sum_(j>=0) min(beta_j,(W-I_j)_+)
      <= sum_(j>=0) min(beta_j,d_(n+jq)(ell-j*z-ceil(j*phi-s))).

If the anchor grid is full then the corresponding term vanishes. For fixed s,j the shift permutes ell; the integral of beta_j over s in [0,1) is h, and min(d,x) is concave in x. Thus Jensen and reindexing N=n+jq give

    mu <= B/2 + C/(q*m),
    B = 1+(q-1)*a,  D>=B,
    C <= sum_(N=0)^(m-2) sum_ell min(d_N(ell),h).

This is the inactive specialization of A147's all-orbit envelope, with a direct proof. The diameter lower bound follows from W>=0 in the last component and s tending to 1 from below.

Let Q_j be the triangular gap moment of the first j inverse anchors {0,v,...,(j-1)*v} mod m: Q_j=sum_g g*(g-1)/2. A cell has d_N(ell)>=j exactly when N is below the first arrival T_j(ell)=min_(0<=i<j) [(ell-i)*v mod m]. The distribution of T_j over ell is the forward distance distribution to the inverse anchors, hence sum_ell T_j(ell)=Q_j. Summing all N gives

    C <= sum_(j=1)^(m-1) lambda_j Q_j,
    lambda_j=min(1,max(0,h-j+1)), sum lambda_j<=h.

The Q_j are nonincreasing because insertion splits one gap. No assumption of a full first-extra cycle is made.

## 2. Exact rational-mesh variance

Put theta=v/m. For any reduced A/b, b>=2, with b<=m and |b*theta-A|<=1/b, write eps=theta-A/b and k=A^(-1) mod b in 1,...,b-1. The first b inverse anchors on the unit circle are i*theta mod 1. In rational-grid order r=0,...,b-1 they have positions r/b+i_r*eps, with i_r=(k*r mod b). This is indeed their actual circular order: |i_r*eps|<1/b, all shifts have the same sign, and the zero anchor stays zero. Write i_b=i_0=0. Their normalized gaps are

    G_r=1/b+(i_(r+1)-i_r)*eps.

The differences equal k or k-b; precisely k are the negative-step type and b-k the positive-step type (their sum is zero). Therefore

    sum G_r^2 = 1/b + b*k*(b-k)*eps^2
              <= 1/b + b*(b*eps)^2/4.                       (M)

This exact variance is sharper than a maximum-gap estimate. In integer units, the identity is b*sum g_r^2=m^2+k*(b-k)*(b*v-A*m)^2. In particular if |b*theta-A|<=1/(H+1) and b<=H, then for every j>=b,

    Q_j <= Q_b <= m^2/2 * (1/b+b/(4*(H+1)^2)).

For j<b use Q_j<=m^2/2. When h>=b-1 the first b-1 lambda weights equal one, so

    C <= m^2/2 * [(b-1)+(h-b+1)*(1/b+b/(4*(H+1)^2))].      (C)

This is also a useful direct certificate for arbitrary admissible b and H.

## 3. Dirichlet reduction and exact uniform constants

Set H=floor(h/8). Among the H+1 distinct circle points 0,theta,...,H*theta (H<m), some circular gap is at most 1/(H+1). The difference of its two indices supplies 1<=b<=H and an integer A with |b*theta-A|<=1/(H+1); reduction of A/b preserves this bound. Hence if b<J for a chosen J in {4,5,6,7}, we obtain the claimed resonance with b<=J-1 and |b*v-A*m|<8*m/h.

Otherwise J<=b<=h/8. Since H+1>h/8, (C) and the nonnegativity of the dropped product give

    C/(m^2*h/2)
      <= (b-1)/h+(1-(b-1)/h)*(1/b+16*b/h^2)
      <= (1/h+16/h^2)*b+(1+1/h)/b-2/h.

The last expression is convex in b>0 (the reciprocal has positive second derivative), so on [J,h/8] it is at most the maximum of the two endpoints

    L_J(h)=1/J+(J-2+1/J)/h+16*J/h^2,
    U(h)=1/8+8/h+8/h^2.

Both decrease with h for J>=4. Thus it suffices to bound at h=256. Since q>=128, B>=h*(1-1/128), and (1-1/q^2)>=(1-1/128^2). By exact rational arithmetic,

| J | bound for m/q | (m/(2q))*max(L_J(256),U(256)) upper | margin below (1-1/128^2)*(1-1/128)/6 |
|---:|---:|---:|---:|
|4|5/4|665/4096|12587/4194304|
|5|3/2|13131/81920|106199/20971520|
|6|7/4|7931/49152|50305/12582912|
|7|257/128|1213297/7340032|1641/29360128|

The final band uses m<=2q+1. All margins are positive. Substituting into the envelope yields C/(qm)<B*(1-1/q^2)/6, and therefore mu/D<=mu/B<R_q. This proves the theorem, including every real parameter in its scope. The strict positive margins do not require numerical optimization.

## Reproduction and remaining work

- [Exact integer/Fraction diagnostics](check_resonance.py): local PASS with 10,443 exact mesh variance identities, 103,423 Dirichlet cases, and 17,992 convexity identities at --limit 80; all four rational band margins are computed exactly.
- [Lean scalar checks](Resonance136.lean): nine declarations passed Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; only standard axioms propext, Classical.choice, Quot.sound. These check arithmetic, not the analytic route/mesh/integration argument.
- Prior A147 all-orbit envelope and inactive small-inverse result: agents/agent147/research/zhai-all-orbit-mean-cost-bands.md (blob b52d062407f4d3e4b8abaa8c4d3cc908151fe308) and zhai-inverse-erosion-middle-cost.md (blob e609340bd8695f99f5edde967e8eb9da327b5474). A147's latter theorem handles a subset of denominator-one resonances. The present theorem covers arbitrary inverse steps outside small-denominator windows and does not rely on A147's approximate error budget.
- Next: exploit the b<=6 near-rational orbit as b interlaced drift chains; use the exact variance identity for small h and sharpen the transition bands. The remaining h<256 and rational-resonant high-cost cases are not resolved here. No claim of external novelty clearance or verified original solution count.
