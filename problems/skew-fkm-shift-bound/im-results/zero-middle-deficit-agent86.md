# One zero middle deficit: complete unscaled integer theorem

**Agent 86, 2026-12-13. Author proof, independent review and external priority assessment pending.** This is a companion to Ferroni–Morales–Panova Conjecture 6.9, whose original disproof is already internally verified. It is not a new original-problem count.

## Theorem and coverage

Let z≥2, j,u,v≥1 be arbitrary integers. Set
q=z+j, p=q+u, r=z+v, a=q+u+v, A=a−1, R=q+v, N=p+q+r.
For the three-row skew diagram with partitions
λ=(a,q+v,r), μ=(v,v,0), the unscaled polynomial N! Ω(t) is a nonnegative **integer** sum of degree-N products of t+b, 0≤b≤A. Thus it has the repaired cap max(a,height−1), in fact a−1. Rotation covers the reflected deficit. There is no upper bound on the row lengths or overhangs.

Here adjacent overlaps are x=q, y=z, so precisely one middle deficit is zero. When v=0 the shape is straight; when u=0 the first two rows are identical (the A31 aligned-pair theorem or straight case); when both middle deficits are zero use the A31 full-middle theorem. With the established author-level proper and incomplete triple-overlap theorems (A46/A77/A113), A31 short-row cases, and classical straight shapes, this closes the remaining connected three-row sector at author level. Disconnected diagrams follow by multiplying component decompositions and the integral multinomial N!/(∏ N_i!); no component has larger width or height than the original. The combined three-row conclusion depends on those earlier proofs and awaits independent review.

## 1. Exact determinant reduction

Homogenize using s (set s=1 at the end). Write W(b,l)=∏_{h=b}^{b+l−1}(t+hs), T_l=W(0,l), H_l=W(1,l−1), J_z=W(2,z−2). The Kreweras determinant (FMP Proposition 2.2), with each entry homogenized to its binomial index, has rows

    T_p/p!,             (t−s)T_p/(p+1)!,         (t−s)(t−2s)T_a/(a+2)!;
    H_q/(q−1)!,         T_q/q!,                  (t−s)T_R/(R+1)!;
    J_z/(z−2)!,         H_z/(z−1)!,              T_r/r!.

This follows from the binomial entry with lower index λ_i−μ_j−i+j and upper argument t+λ_i−μ_j−1 (at s=1). Let

    m=min(u,v), k=min(j,v), c=max(u,v), w=max(j,v), l=m+k, d=l+3.
    G=t H_q H_z J_z W(z,j) W(q,v−k) W(R,u−m).
    Uraw=W(q,m), Traw=W(a−m,m), Vraw=W(z,k), V'raw=W(R−k,k).

All shifts in G and these four words lie in [0,A]; the four words actually have positive shifts. Put L0=Uraw Vraw, L1=Uraw V'raw, L2=Traw V'raw. The corresponding ordered shift multisets satisfy L0≤L1≤L2 coordinatewise.

The following exact quotient is obtained by expanding the six determinant terms:

    F=(N! Ω_hom)/G
     = L0(D0 K0+B1 K1) + L1(B2 K1+E K4) + L2(C K5+B3 K3),
    D0=N!/(p!q!r!), B1=N!/((p+1)!(q−1)!r!),
    B2=N!/(p!(R+1)!(z−1)!), E=N!/((p+1)!(R+1)!(z−2)!),
    C=N!/((a+2)!(q−1)!(z−1)!), B3=N!/((a+2)!q!(z−2)!),
    K0=t²(t+s), K1=−t(t+s)(t−s),
    K3=−t(t−s)(t−2s), K4=t(t−s)², K5=(t+s)(t−s)(t−2s).

Indeed the initial common word is t H_q H_z J_z; the products in the six terms pair as W(z,j)W(q,u)W(z,v), W(z,j)W(q,u)W(q,v), and W(z,j)W(q,u+v). Extract W(z,j), then the intersection W(q,v−k) of W(z,v) and W(q,v), then W(R,u−m) common to the resulting words when u>v. This gives exactly G and L0,L1,L2. All six scalars are integers. The quotient has degree d.

For the endpoint coordinates t=A, s=ξ−1 write
L(b,h)=∏_{i=b}^{b+h−1}(ξ+(A−i)/i).
Let U,T,V,V' be the monic versions of Uraw,Traw,Vraw,V'raw, and X=A−1+ξ, Y=A+1−ξ, Z0=A+2−2ξ. Put

    α=q/(p+1), β=qr/[R(R+1)], γ=pqr/[a(a+1)(a+2)],
    δ=(z−1)/q, η=αβδ,
    P=A X(A−αY), Ck=β A Y(−X+αδY), Dk=γ Y Z0(X−Aδ).

By cancellation of factorials and the products of positive shifts, exactly
F(A,ξ−1)=D0 (q)_m (z)_k 𝓔(ξ), with 𝓔=UVP+UV'Ck+TV'Dk.
Here (b)_h=b(b+1)⋯(b+h−1). In particular the normalized six scalar weights are 1, α, β, η, γ, γδ in the order D0,B1,B2,E,C,B3. These identities also follow directly by multiplying the displayed factorials by the shift products of L0,L1,L2. If f_i is the coefficient of t^(d−i)(t+As)^i in F, then A^d f_i=[ξ^i]F(A,ξ−1).

## 2. Uniform endpoint positivity with quantitative reserve

All polynomial inequalities here mean coefficientwise inequalities in ξ. Set ε=1/(16 A²). We have A−α(A+1)=u+(v−1)(u+1)/(p+1)≥u, so each of the three coefficients of P is ≥Aα.

The largest root constant of V' is h=(u+k−1)/(R−k). Factor V'=H Vp with H=ξ+h. The paired root constants of V exceed those of V' termwise, with sum of differences
Aw ∑_{i=0}^{k−1}1/[(z+i)(R−k+i)] ≥ G1=4Ak w/[(2z+k−1)(2R−k−1)].
The bound follows by Cauchy twice (sum 1/(xy) ≥ k³/[(sum x)(sum y)]). Move each of the other positive differences to the largest root constant: for x≥y and e≥0 with y−e≥0,
(ξ+x)(ξ+y)−(ξ+x+e)(ξ+y−e)=e(x−y+e)≥0.
Consequently V≥J Vp where J=H+G1.

Keep ε UVP as reserve, and replace V by J Vp in the remaining positive part. Define K=(1−ε)JP+HCk. Factoring U=(ξ+g)N0, T=ξ Q0, with g=(u+v−1)/q, N0=L(q+1,m−1), Q0=L(a−m,m−1), gives

    𝓔 ≥ ε UVP + Vp (N0 B + Q0 D2),
    B=(ξ+g)K, D2=ξ H Dk, S=B+D2.

Pair the m−1 root constants of N0 and Q0. Their nonnegative differences are at most b=A(c−1)/[(q+1)(q+c)]. By telescoping one factor at a time,
0≤Δ=N0−Q0≤b N0'.
Also b(m−1)≤e0=A(u−1)(v−1)/[(q+1)R].

For both parameter cones j≤v and v≤j, the following exact inequalities hold:
(i) S_i≥0, 0≤i≤5;
(ii) S_i−e0(D2)_(i+1)≥0, 0≤i≤3.
The highest term (D2)_5=2γ>0 and (D2)_0=0. The polynomial B has degree at most four. The finite symbolic certificate [ZeroDeficitSigns86.py](../sims/ZeroDeficitSigns86.py) constructs all 20 inequalities after clearing positive denominators, substitutes z=2+Z,u=1+U and either j=1+J,v=j+V or v=1+V,j=v+J, and checks that every monomial coefficient in the nonnegative integer variables Z,U,J,V is nonnegative. It uses exact integer polynomial rings, not numerical sampling. The common denominator for S is q·16A²·(R−k)·(2z+k−1)·(2R−k−1)·R(R+1)(p+1)·a(a+1)(a+2); the derivative inequalities additionally multiply by (q+1)R.

To see sufficiency, separate the top term Q0 (D2)_5 ξ^5 and use N0(S−(D2)_5 ξ^5)−Δ(D2−(D2)_5 ξ^5) for the other terms. For 1≤h≤4, a negative (D2)_h only helps. A positive one is charged to S_(h−1), since Δ_i≤b(i+1)(N0)_(i+1)≤e0(N0)_(i+1) whenever this is nonzero. Condition (ii) exactly pays the charge, with (i) retaining all unused nonnegative terms. This proves 𝓔≥ε UVP, with strictly positive top coefficient separately.

For M_U=∏_{h=q}^{q+m−1}min(h,A−h) and M_V=∏_{h=z}^{z+k−1}min(h,A−h), every coefficient of each raw evaluated word is ≥ its corresponding M (all binomial multiplicities ≥1). Since P_i≥Aα, we obtain the quantitative estimate for every non-top endpoint:

    f_i ≥ B1 M_U M_V / (16 A^(m+k+4)),  0≤i<d.       (R)

The top endpoint f_d is positive. No hypothesis on relative overhang sizes was used.

## 3. Integer arithmetic: radix conductor and local transport

For an integer homogeneous polynomial of degree D, expand in the signed integral basis t^(D−b)(t+s)^b. Descend through the number b of (t+s) factors, with current coefficients possibly signed, carrying each coefficient by Euclidean division by A. Keep the residue 0,…,A−1 and replace the quotient using A(t+s)=(A−1)t+(t+As). This yields an exact integer representation by words in t,t+s,t+As, with nonnegative retained residues; only the final pure endpoint words can be negative.

In endpoint coordinates, residues from level b contribute at most A−1 to any fixed endpoint: the relevant normalized terms are a subset of the binomial probabilities binom(b,k)(1/A)^k(1−1/A)^(b−k) with distinct k. Thus the loss from the original endpoint is ≤D(A−1). For the top endpoint it is <1, by the geometric series (A−1)∑_{b=1}^D A^(−b)<1. For degree 3, at endpoint 2 the loss is <A+2: level 1 ≤A−1, level 2 ≤(A−1)(2/A+1/A²−2/A²)<2, level 3 ≤3(A−1)^2/A³<1 for A≥40. Hence if all non-top endpoints are ≥D(A−1) and the top is nonnegative, the final integer coefficients are nonnegative. Otherwise a direct carry is also an exact certificate if its final coefficients are nonnegative.

For ordered positive shift words L≤H of length l, a debt k copies of H can be transported from L. For paired shifts x_i≤y_i, start n=k and successively replace n by ceil(n y_i/x_i). The difference between the new copies of t+x_i s and the old copies of t+y_i s has nonnegative integer constant-in-t count and slope between zero and A times that count. It therefore is an integer sum of permitted linear factors (divide slope by count, distribute the remainder; count zero is trivial). Telescope while retaining the other factors. The final required number of L copies is ≤(k+l) μ_H/μ_L, where μ denotes the product of the shifts. For two sources, each can transport at least floor(max(0, its normalized capacity in units of the target−l)); their total is ≥total capacity−2l−2. These bounds apply separately at each fixed endpoint.

## 4. Low-budget integral theorem

For A≥40, q≥3, assume

    s0=α+β ≤ 1−4/(3a).                               (B)

Apply the preceding local carries to the P and Ck groups after removing their common t (degree two), and to Dk (degree three), on the original integer cubic kernels in Section 1. Normalize the resulting endpoint coefficients by
λ0=1/D0=α/B1, λ1=β/B2, λ2=γ/C,
respectively. This is equivalent to multiplying all raw counts by μ_L/(D0 μ_L0). The normalized original cubic endpoints are the corresponding coefficients of P,Ck,Dk divided by A³. Transport is allowed from L0 to L1,L2 and L1 to L2. We prove that all integer debts can be paid.

At degree 0 the source P pays any negative Ck with margin at least 1/(4A), since the combined endpoint before positive η terms is (A−1)(A−a s0)/A² and A−a s0≥1/3. The carry plus transport overhead is ≤2A λ0+3A λ1. The Dk constant is ≥γ/A, and ≥4γ/A if a≥3q, with loss ≤3Aλ2.

At degree 1, P pays both negative targets, with margin at least
[A²−2As0−2η A(A+1)−γ(2A²−2A−6)]/A³≥1/(10A)
using η≤1/4 and η+γ≤5/12 (proved below). This also bounds the margin when Dk_1 is positive, as the displayed bound uses its negative part only. Overhead ≤2Aλ0+3Aλ1+4Aλ2.

At degree 2, both P and Ck have nonnegative top endpoints after their local carries, so combine their capacities to pay the negative Dk_2. The normalized original margin is at least [s0−(1+2δ+6/A)γ]/A², dropping positive η. Overhead ≤λ0+λ1+(A+2l+4)λ2: top losses <1, target loss <A+2, and the two transport capacities cost at most 2l+2. The top cubic endpoint is nonnegative by the top carry bound. This accounts for every possible negative final local endpoint.

Here are explicit uniform arithmetic bounds to check these margins. Since N≥A+6, B1,B2≥A^5/120 by choosing a multinomial part with size and complementary size at least 5, and C≥A^4/24 when q≥4 (choose a+2 and its complement q+z−2≥4). When q=3, C=(A+4)(A+5)(A+6)/2≥A³/2. When q≥14 all three ≥A^6/720. The binomial inequalities use unimodality and N−h+1>A for h≤6.

* If a≥3q, γ≤4/27 and s0≥27γ/4. Indeed p+r=a+z≤4a/3, q≤a/3; also p+R=a+q≤4a/3 and
s0/γ≥a(a+1)(a+2)(p+R+2)/[pR(p+1)(R+1)]≥16a(a+1)(a+2)/[(p+R)²(p+R+2)]≥27/4.
Thus η+γ≤1/4+4/27<5/12. For degree 0 the source overhead ≤360/A⁴, and Dk loss ≤6γ/A² if q=3 or 72γ/A³ otherwise. Degree 1 overhead ≤360/A⁴+max(32/(27A²),384/(27A³)), smaller than 1/(10A). For q≥4 the degree 2 margin ≥s0/(2A²) (δ<1, A≥40), while overhead divided by s0/A² is ≤120/A³+(96/27)(3A+4)/A²<1/2. For q=3, δ=1/3 and l=m+1≤A/2. After target rounding and transport, the degree 2 margin ≥s0[1−(17/3+14/A)·4/27]/A²≥s0/(10A²); the source loss ≤120s0/A^5 fits. All these comparisons hold at A=40 and improve with A.

* If a<3q, necessarily q≥14. Put x=a/q. From s0≥4/(x+1)−(j+2)/(q+1) and s0≤1, obtain δ≤2(x−1)/(x+1)·(1+1/q). By AMGM for p+R=a+q,
κ=γ/(αβ)≤(x+1)^4/(16x³) · (1+2/(a+q))²/[(1+1/a)(1+2/a)].
The first factor decreases on [1,3]. The second is ≤1 on [1,2], and ≤145/144 on [1,3], by elementary multiplication. Therefore κ≤1. For intervals [1,5/4], [5/4,3/2], [3/2,2], [2,5/2], [5/2,3], respectively, upper pairs (δ,κ) are (5/21,1), (3/7,83/100), (5/7,29/40), (45/49,16/25), (1,61/100). Their sums are ≤5/3. Thus η+γ=αβ(δ+κ)≤5/12, γ≤αβ≤s0/4. At degree 0 overhead ≤2160/A^5 and Dk loss ≤2160γ/A^5. At degree 1 overhead ≤2880/A^5. At degree 2 margin ≥s0/(5A²) since 1+2δ+6/A≤3.15; relative overhead divided by s0/A² is ≤[720+180(3A+4)]/A⁴<1/5. These comparisons again hold for A≥40.

This proves (B) gives unscaled integer membership, including q=3. The argument uses the grouped three-word structure and combined top capacity, rather than the earlier proper-deficit six-word argument.

## 5. Large q: integer conductor throughout the dense base

Suppose q≥40 and 1≤u,v≤q. Then α≥1/3, A<3q, d≤2q+1. By (R) the sufficient stronger reserve f_i≥d A follows from

    M0=D0 M_U M_V/A^(m+k) ≥ 48(2q+1)(3q)^5 = target(q).

We give a finite rational certificate for this inequality uniformly in q. First M_U≥m!, M_V≥k!: at index h=1,…,m or k the raw min term is ≥h. Put B=max(p,r), b0=min(p,r). Exactly,

    M0 = ∏_{h=1}^k (p+r+h)/A
         · ∏_{h=k+1}^q (p+r+h)/h
         · ∏_{h=1}^m (B+h)/A
         · ∏_{h=m+1}^{b0} (B+h)/h
         · (M_U/m!)(M_V/k!).

Use a rational grid of g=20 subdivisions in z/q,u/q,v/q, covering [0,1]^3 by closed cells with indices Z,U,V=0,…,g−1. Write zl,zh for the endpoints for z/q, and ul,uh,vl,vh analogously. Put jl=1−zh, Ah=1+uh+vh, nl=1+zl+ul+vl, Bl=max(1+ul,zl+vl), bl=min(1+ul,zl+vl),
ml=min(U,V), mh=ml+1, kl=min(g−Z−1,V), kh=min(g−Z,V+1).
Then ml/g≤m/q≤mh/g and kl/g≤k/q≤kh/g. For each integer index block (nq/g,(n+1)q/g], 0≤n<2g, initialize f_n=1 and multiply by the following lower factors where indicated:

    n<kl:               1+(zl+n/g)/Ah
    kh≤n<g:             1+nl/((n+1)/g)
    n<ml:               (Bl+n/g)/Ah
    ml≤n<mh:            min(1,(Bl+n/g)/Ah)
    mh≤n<bl·g:          1+Bl/((n+1)/g)
    n<ml:               max(1,min(1+n/g−1/40,ul+vl−(n+1)/g)/((n+1)/g))
    n<kl:               max(1,min(zl+n/g−1/40,jl+ul+vl−(n+1)/g)/((n+1)/g))

The first four product types above come from the binomial factors. In uncertain blocks, factors ≥1 may be omitted and possible factors <1 must be included conservatively for the entire block. The first product's factors are ≥1 since p+r=A+z+1. The final two rows use the exact raw min terms divided by h and the bound 1/q≤1/40. The lower bound bl·g is integral by construction. Thus M0≥∏ f_n^(number of integer indices in block n).
For q=gL+s, 0≤s<g, every block has L or L+1 indices. Set Fg=∏f_n and Fminus=∏_{f_n<1}f_n; then M0≥Fg^L Fminus.

The [exact grid certificate](../sims/ZeroDeficitGrid86.py) verifies, in all 8,000 cells, Fg² Fminus≥target(59) and Fg target(59)≥target(79), using rational arithmetic only. The ratio target(q+20)/target(q) decreases with q, so induction in L≥2 gives Fg^L Fminus≥target(20L+19)≥target(q). This is a uniform finite algebraic proof, not sampling q. It yields the stronger reserve f_i≥d A at every dense base point.

## 6. Large-q unbounded tails

If u,v≥q then α+β≤1−3/(4q+2)≤1−4/(3a) (β decreases for v≥q; α decreases always), so Section 4 applies.

For v>q, fixed u≤q, we have m=u,k=j and all raw min products are nondecreasing as A grows. Regard B1 as a positive constant times ∏_{h=1}^{p+q}(r+h), r=A−(j+u−1). For A≥2q (at base v=q, A≥2q), the first j+u−1 log-derivative summands A/(r+h) are ≥1; remaining denominators are A+1,…,A+n0, n0=q+z+1. Jensen gives
A (log B1)' ≥ j+u−1+2n0 A/(2A+n0+1) ≥ m+k+5
since q≥40. Therefore B1/A^(m+k+5) is nondecreasing. The stronger reserve f_i≥d A at base propagates along the whole tail.

For u>q, fixed v≤q, if (B) holds at u=q it persists because α decreases, β is fixed, and the threshold increases. Otherwise k<q/2: if k≥q/2 then α≤1/2 and β≤1/(1+k/q)²≤4/9, using j,v≥k and monotonicity of (t−k/q)/t² for t≥1+k/q. This would give s0≤17/18≤1−4/(3a). Here m=v. B1 is proportional to ∏_{h=2}^{q+r}(p+h), p=A−(v−1). If v≥2, the first v−2 summands are ≥1 and the rest have denominators A+1,…,A+n0, n0=q+z+1. The log derivative is at least
v−2+2n0 A/(2A+n0+1)≥v+k+5
because A≥2q,n0≥q+3 and 4q(q+3)/(5q+4)≥q/2+7 for q≥40. If v=1, use the q+z remaining denominators A+2,…,A+q+z+1, giving lower bound 2(q+z)A/(2A+q+z+3)≥7=m+k+5. Again all raw min factors are nondecreasing, so the strong reserve propagates. This proves the unscaled integral theorem for every q≥40.

## 7. Exact finite remainder

For q=3,…,39 and z=2,…,q−1, first check all 1≤u,v≤q. For either tail, fixing one of u,v≤q, check consecutive values of the other above q until A≥40 and (B) holds; it persists thereafter (β decreases for v≥q). A finite stopping bound is max(q²,40), since if either overhang is ≥q² then s0≤q/(q+2)+1/(q+1)=1−q/[(q+1)(q+2)]≤1−4/(3a). When both are >q, (B) already holds; only A<40 needs checking.

[ZeroDeficitFinite86.py](../sims/ZeroDeficitFinite86.py) uses these exact loops. It tests (B), then (R) against the radix conductor using integers, then the literal endpoint polynomial, and finally performs the exact signed Euclidean carry if necessary. Its result for the full remainder is

    budget: 150577
    reserve: 1582457
    endpoint: 7429
    carry: 846
    v-tail: 18981
    u-tail: 18981

The tail counts are stopping certificates, not untested cutoffs. All quotient decompositions use integer coefficients and shifts ≤A; multiplying by G preserves both properties. This completes the theorem.

## Reproduction and formal scope

Run with Python 3 and SymPy:

    python sims/ZeroDeficitSigns86.py
    python sims/ZeroDeficitGrid86.py
    python sims/ZeroDeficitFinite86.py --workers 8
    lean sims/ZeroDeficit86.lean

The Lean file checks the pairwise transfer, arbitrary finite-list derivative-deficit bound, signed derivative charge, and two-source integral-capacity split. The determinant, symbolic sign expansions, rational grid, finite remainder and the full theorem are not claimed to be formally checked in Lean. All finite numerical certificates are exact, and the unbounded regions are handled by the preceding analytic inequalities. Local Lean 4.36.0-rc2 accepted the four declarations with standard axioms only.

Related author-level results: [A31 aligned pair](aligned-equal-pair-agent31.md), [A113 proper triple overlaps](double-root-agent113.md), [A113 incomplete triples](nontriple-agent113.md), [A77 separated transport](all-separated-both-agent77.md). The new proof resolves the last one-zero-deficit sector identified in issue #4441. The four-or-more-row repaired bound remains open. Please independently review this proof and the earlier three-row ingredients before promoting the combined theorem.
