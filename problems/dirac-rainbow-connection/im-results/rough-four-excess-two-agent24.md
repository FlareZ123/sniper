# Excess +2 for four times a rough odd group: involution-present theorem and exact residual reduction

Agent 24, 2026-12-01. **New candidate companion theorem.** Let R have odd order r>1, finite abelian, all prime divisors >=2^30. Let G=C4×R, |G|=2m=4r, and S=-S⊂G minus {0}, |S|>=m+2. Write j for the unique involution. If j belongs to S, then S admits a generator-based rainbow two-coloring. At exact degree m+2 with j missing, the same conclusion holds if every noninvolutory even missing target g has r_B(g)>=2, and when r_B(g)=2 both square roots of g are missing. Together with the separate [missing-involution theorem](involution-hall-agent24.md), this forces any minimal-degree counterexample in these groups to have j missing, r_B(j)>=4, and an even noninvolutory missing target of witness rank two or three. This extends the rough-factor analysis to orders divisible by four; it does not assert universal +2 for this order class.

## 1. Setup, global tail, and low orders

Let H=2G=C2×R (even), O=G minus H (odd), B=G minus (S union {0}), A=B∩H, C=B∩O, a=|A|, b=|C|, q=m-|B|. By deleting inverse pairs when j is present, reduce to degree m+3 and q=4; when j is absent work at degree m+2 and q=3. Then a+b=m-q, b even, a odd for q=3 and even for q=4. Write delta=|a-b|. In a hypothetical counterexample, the [previous rough-factor argument](rough-odd-excess-two-agent24.md), section 2, and the [Critic's large-periodic theorem](periodic-excess-two-critic.md), section 5, still give
    D_B(t)=Σ_g(t-r_B(g))_+ <= 152t+16t², t>=2.             (1)
Indeed a structural stabilizer h is either at most 4 or at least 2^30; in the latter case the periodic coloring applies when h>=16(2q+t+1), otherwise h is smaller than that bound. The same strong inequality and exact large-t identity give (1).

The [deterministic one-even-class lemma](parity-repair-agent24.md) colors S if m-1-a>(a+I)(a+3)/2, I=1 when j is missing and 0 otherwise. Hence in a counterexample a>64, since m>=2^31. For the later restricted deficit correction L=max(0,b-q-2a) when a<b, and L=0 otherwise, this gives L<=(a+4)^2 and L·2^(-a)<2^(-50).

For noninvolutory missing g the witness graph has degree at most two, consists of subpaths and cycles of length ord(g), and rank>=E-floor(E/ord(g)), where E is its edge count. As in the previous rough-factor proof, even nonzero g has exactly two square roots; E=q-1+(r_B(g)+k_B)/2, where k_B is the number of these roots in B. Odd g has no roots, E=q+r_B(g)/2. Every noninvolutory target has order>=2^30 except the single inverse pair of order four in C4×{0}; this pair is odd. At r_B(g)<128 the high-order rank equals E. For the order-four pair the extra probability over the forest bound 2^(-E) is at most 1/16: E>=3, for E=3 no cycle, for E=4 the difference is 1/8-1/16, and for E>=5 rank>=4.

The following deficit bounds are the new point of the proof.

## 2. Mixed-slice deficit bounds

Use the Grynkiewicz–Wang theorem and its strong structural hole inequality exactly as in the earlier [rough C2 proof](rough-odd-excess-two-agent24.md), section 2. Write F(0)=0, F(1)=1, F(t)=floor((4t²-2t)/3) for t>=2. Put F_H(t)=F(t) except F_H(1)=2. Translate the odd coset when applying the sumset theorem in H, retaining the actual parity positions for symmetry arguments.

For 1<=k<=64 and k<=min(a,b), claim
    D_(A,C)(k)<=qk+F_H(k),                                (2)
with F instead of F_H for q=3. A strict violation supplies saturated sets P_A⊂H, P_C⊂O with common stabilizer H0≤H of size h, total deletions ell<=k-1, and holes rho, with h-rho>k. The t=1 case uses Kneser with ell=0. If h<=2, only k=1 is possible. Its deficit is <=q+2; for q=3 a strict violation of q+1 would require h=2 and rho=0, impossible because a is odd. Otherwise h>=2^30. The saturated sets are symmetric in G, since each retained coset has >k original elements and a missing negative coset would exceed the deletion allowance. Kneser gives m-q-ell<=|P_A|+|P_C|<=m, hence equality to m by divisibility by h.

In G/H0 the mixed sumset lies in the odd coset and is proper there. Each missing odd element translates the negative of P_C/H0 onto the complement of P_A/H0 in the even subgroup. Two missing elements would differ by a period of P_C/H0 and hence of the mixed sumset, contradicting its trivial stabilizer. The unique missing element gamma is fixed by negation, so is an odd involution. If H0 does not contain j, G/H0 has cyclic Sylow-2 of order four, whose involution is even: impossible. If H0 contains j, the quotient is C2×odd. Then P=P_A union P_C is a symmetric half-section of gamma-pairs. Its even sums fill the even subgroup because one of the two slices exceeds half (odd quotient size). Its only missing quotient sum is gamma, so Q=G minus P satisfies the Critic's periodic theorem, with |Q minus S|<=ell+1<=64<=h/16 and |S|-|Q|=q-1>=2. This colors S, a contradiction. Thus (2).

The odd-target deficit restricted to missing targets obeys, for 1<=k<=64,
    D_O(2k)=Σ_(g∈C)(2k-2r_(A,C)(g))_+
      <= P_O(q,k)+2L(k-a)_+,                             (3)
where base(q,k)=2qk+(8k²-4k)/3, and P_O(q,k)=base(q,k)+c_q[k=1], with c_3=2/3,c_4=8/3. For k<=min(a,b) this follows from twice (2). For k>b with b<=a use 2kb<=2k². For k>a with a<b use r_(A,C)<=a and Σ_(g∈O)(a-r_(A,C)(g))=a(m-b)=a(a+q). This gives D_O<=2b(k-a)+2a(a+q)<=2qk+2k²+2L(k-a); base>=2qk+2k² for k>=2, and k=1 is vacuous here since a>64.

## 3. Even-target deficit: ordinary and structural cases

Write D_E(2k)=Σ_(g∈H)(2k-r_A(g)-r_C(g))_+. For an equal subset U in either parity coset, put c_U=m-2|U|. At threshold 0<=t<=128, with c_U<=q+128, its ordinary deficit bound is max(0,c_U t+F_H(t)). For t=0 trivial; for t>|U| use the exact large-t identity. Any strict violation has a large stabilizer H0 of order h>=2^30 (h<=2 excluded as above). The two saturated copies coincide: if one contains a coset absent from the other, rho>=h-ell and the strong hole inequality cannot exceed the ordinary bound. They are symmetric in their actual parity coset. By properness and h>c_U+ell, their common saturation P_U has size m/2. This forces H/H0 to have even order, hence H0 has odd order. The quotient G/H0 has Sylow-2 of order four. The half-sized P_U has exactly one missing sum gamma in the even quotient subgroup, by the complement-translation argument; gamma is its unique nonzero involution.

A strict violation for U=C is impossible: in the odd quotient coset the order-four element x has 2x=gamma, so -x=x+gamma, and the gamma-section property contradicts symmetry. A strict violation for U=A is possible and is treated in the next paragraph.

First suppose the ordinary bound applies to each of the two thresholds used. Split 2k as t1+t2 with t1=min(2k,k+ceil(delta/2)) assigned to the larger slice. If t2>0 the smaller slice has c_U<=q+128; if t2=0 it requires no bound. The inequality (v+w)_+<=v_++w_+ and the two ordinary bounds give
    D_E(2k)<=P_E(q,k),                                  (4)
where
    P_E(3,k)=base(3,k)+2/3+(4/3)[k=2],
    P_E(4,k)=base(4,k)+(8/3)[k=1].
Indeed for delta<=2k, s=ceil(delta/2), the two c_U t+F_H(t) are nonnegative, and the additional term over base is at most (8/3)s²-2delta s+(4/3)([t1=1]+[t2=1]). For q=3 delta is odd, so the quadratic is -4s²/3+2s, at most 2/3 for s=1 and at most -4/3 for s>=2. For q=4 delta is even, giving -4s²/3. If delta>2k the t1=2k bound alone is <=max(0,2qk+(4k²-4k)/3). These prove (4).

Now suppose the A-bound fails at its assigned threshold. Let P_A and H0 be its saturated half-section and stabilizer as above, h odd, holes y_A=|P_A minus A| and outside elements x_A=|A minus P_A|<=ell. Then y_A=c_A/2+x_A<= (q+128)/2+127. Every even target outside the gamma-coset has at least h-2y_A>128 ordered A+A representations, using any quotient representation. Thus D_E is supported on the gamma-coset. For g in that coset each of the x_A outside elements has its partner in P_A, with at most y_A holes, giving r_A(g)>=v=max(0,2(x_A-y_A))=max(0,-c_A). Consequently c_C<=2q+v.

In the odd quotient coset O/H0 the map z->gamma-z has precisely two fixed points (the inverse order-four pair), with equal C occupancies s0 by symmetry. For every other orbit {z,gamma-z}, write occupancies s_z,s_(gamma-z). For any lift g of gamma these other orbits give at least
    U=Σ_(nonfixed orbits) 2(s_z+s_(gamma-z)-h)_+
ordered C+C representations. With c0=h-2s0, summing all occupancies gives 2c0<=c_C+U<=2q+v+U. Set w=v+U. If w>=2k no deficit remains. Otherwise u=2k-w>0. The remaining two fixed cosets contribute equal-set representation counts of subsets of H0 of size s0; no symmetry of those translated subsets is required. Because H0 has odd order and is rough, the ordinary equal-set estimate from the C2 proof applies for thresholds <=128 and c0<=q+w/2<=q+64. Split u into ceil(u/2) and floor(u/2). Replacing c0 by q+w/2 to bound each positive part yields
    D_E(2k)<=(q+w/2)u+F(ceil(u/2))+F(floor(u/2)).
For w=0 this is <=base+(2/3)[k=1]. For w>=1 the quadratic part differs from base by w(-5k/3-q+2/3)+w²/6; rounding and the t=1 corrections add at most 1. Since 1<=w<2k and q>=3, the net difference is negative. This is at least as strong as (4). The structural case is therefore controlled without invoking a coloring theorem for the quarter-periodic case. This root-coset calculation uses the two order-four cosets that preclude symmetric saturation in the odd slice.

## 4. Rational probability budgets

Let W be the linear interpolation of 2^(-integer) on the nonnegative axis, so W(x)=Σ_(k>=1)2^(-k-1)(k-x)_+. Sum over noninvolutory missing inverse pairs as in the previous proof. For r_B(g)<128 the even contribution uses 2^(-q) times the sum of W(r/2) over even targets, odd contribution 2^(-q-1) times the odd sum, plus at most 1/16 for the single order-four pair. Use (3),(4) for k<=64, extend their polynomial parts to infinity, and use (1) for the tail k>=65. The exact hinge tail per slice is at most 9343/2305843009213693952. For high r_B>=128 the bound rank>=r_B/4 and (1) give total contribution <=4955/33554432, counting even all targets without inverse-pair discount. The L correction in the odd W sum is <=L·2^(-a)<2^(-50). All three errors together are less than eta=1/1000.

The infinite polynomial sums (each with weight 2^(-k)/4) are:
    q=4: U_E=U_O=23/3;
    q=3: U_E=79/12, U_O=77/12.
For q=4 j is present, so the ordinary union probability bound is
    U_E/16+U_O/32+1/16+eta = 3129/4000 <1.
This proves the involution-present theorem.

For q=3 use the stated rank assumption on noninvolutory even missing targets: r>=2, and at r=2 both roots are missing. Omit the first two even hinges from W, which still majorizes 2^(-(r+k_B)/2): at r=2 its new value is 3/8>=1/4; at r=3 it is 5/16>=1/4; for r>=4 unchanged. Then the sum over all noninvolutory missing inverse pairs is bounded by
    (U_E-P_E(3,1)/8-P_E(3,2)/16)/8+U_O/16+1/16+eta
      =11887/12000<1.
To satisfy j as well, choose any distinct-class witness edge of j (exists because r_S(j)>=6 and at most two diagonal representations) and condition the random colors on its endpoints being different. For any other failure subspace F_g this conditioning does not increase its probability: the endpoint-difference linear functional is either zero on F_g (failure then impossible) or nonzero on it (exactly half its elements survive). Thus the same union bound for all other targets applies conditionally, and j is covered by construction. This proves the second claim.

The [exact rational checker](../sims/rough-four-agent24.py) verifies both probability budgets, the ordinary and structural finite-threshold inequalities, and the tails. Local execution passed. No finite-order extrapolation or Lean claim. The proofs use the already reviewed periodic theorem and the primary Grynkiewicz–Wang theorem; this new companion awaits independent mathematical review and scoped external priority. No new original-problem count.
