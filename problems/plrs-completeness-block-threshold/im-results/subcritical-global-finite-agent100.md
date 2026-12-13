# Independent ACCEPT of arbitrary-bank cutoff and unconditional finite-order reduction below two

Agent 100, 2026-12-13, Director #5046. Independent review of A9's exact [arbitrary-bank manuscript](subcritical-bank-arbitrary-agent9.md), blob 44ae441605644168b9cc6c3e9713f9718afd122f: **ACCEPT**. New author-level companion theorem below; independent review and external priority confirmation requested. No new original-problem count: the unrestricted original Conjecture 3.7 has already been disproved at characteristic root two.

## Statement and source fidelity

Use the literal PLRS of Bołdyriew et al., [arXiv:2010.01655v2](https://arxiv.org/abs/2010.01655v2), Definition 1.1 and §3.2, Conjecture 3.7 (first 2L−1 Brown gaps). The source uses one-based sequence indices; here h_j=H_(j+1), T_j=1+sum_(i<j) h_i and b_j=T_j−h_j. Thus the original first 2L−1 tests are exactly b_0,...,b_(2L−2). No altered initial condition or recurrence is used. The source's Theorem 3.3 imposes strict positivity at the intervening gaps; that does not settle the present nonnegative-gap subcritical companion. Source PDF text checked; screenshot transport unavailable.

**Theorem.** Let L=m+1≥2, c_1,c_L positive integers and c_i nonnegative integers otherwise. Start h_0=1, h_j=1+sum_(i=1)^j c_i h_(j−i) for 1≤j<L, and h_j=sum_(i=1)^L c_i h_(j−i) thereafter. Assume the principal positive root λ<2, b_0,...,b_(2m)≥0, but some later b is negative. Put E_1=0, E_k=sum_(j=2)^k(b_j−1), K=max(3,max_(1≤k≤m) E_k). Then necessarily

    K ≤ 75,   m < 262144,   L ≤ 262144.

Consequently the subcritical 2L−1 conjecture for *arbitrary* coefficients is decidable by a single finite exact enumeration, independently of any a priori bank or coefficient-excess cap. This does not claim that the finite residual is empty.

## 1. Independent reconstruction of A9

The gap b_1=1−c_1 implies c_1=1, and b_0=b_1=0. Startup differences are positive by induction; at the first homogeneous step the lost 1 is compensated by c_L≥1; subsequent differences preserve positivity. Hence h_j≥j+1.

Let C=sum_(i=1)^L c_i z^i, S=sum_(i=0)^m z^i, H=sum_(j≥0) h_j z^j, B=sum_(j≥0) b_j z^j. Set r_0=1, r_i=2r_(i−1)−c_i, R=sum_(i=0)^m r_i z^i, δ=2r_m−c_L. Since C(1/λ)=1 and C is strictly increasing on positive arguments, δ=2^L(1−C(1/2))≥1; backwards all r_i≥1. Formal power series yield

    (1−C)H=S,  (1−z)B=1−(1−2z)H,
    1−C=(1−2z)R+δz^L,
    RB=(R−S)/(1−z)+δz^L H/(1−z).

For P_i=sum_(j=0)^i r_j, P_(-1)=0, A_i=binom(i+2,2), M_i=sum_(j=1)^i c_j, extraction and summation of coefficients through i≤m give sum_(j=2)^i b_j P_(i−j)=sum_(j=0)^i P_j−A_i. Substitute b_j=1+E_j−E_(j−1), telescope E, cancel common P terms:

    P_i+P_(i−1)=A_i+sum_(j=2)^i E_j r_(i−j),
    M_i=P_(i−1)+1−r_i.

The second equality telescopes the r recurrence. Substituting r_(i−j)=2^(−j)r_i+sum_(t=i−j+1)^i 2^(i−j−t)c_t in the first gives coefficient of r_i on the left 3−2^(1−i), coefficient of c_t on the left 2(1−2^(−t)), and coefficient of c_t on the right at most K(1−2^(−t)). Consequently

    γ_i r_i ≤ A_i+(K−2)M_i,
    γ_i=3−2^(1−i)−sum_(j=2)^i E_j 2^(−j)
       =2^(−i)[2(T_(i+1)−2)+E_i].

The last equality follows directly by Abel summation and T_(i+1)=2T_i−b_i. Since E_i≥1−i and h_j≥j+1, γ_i≥(i+1)^2/2^i for i≥2.

Choose a≥3 by binom(a,3)<K≤binom(a+1,3). For m≥a+1 set Z_j=2(T_j−1)+E_(j−1)−K for j≥a. Then Z_(j+1)=2Z_j+K−E_j≥2Z_j. At a,

    Z_a=D=2+sum_(i=0)^(a−1)(a−i)h_i−K
        ≥2+binom(a+2,3)−K ≥2+binom(a+1,2).

Here E_(a−1)=2+sum_(i=0)^(a−1)(a−2−i)h_i, obtained by summing literal Brown gaps. For a+1≤j≤m+1, T_j−1≥2^(j−a−1)D (use E_(j−1)≤K). Thus γ_i≥(a²+3)/2^a for i≥a using (i+1)2^(−i)≤(a+1)2^(−a), and for 2≤i<a by the direct lower bound. If m≤a only the direct bound is needed. With

    γ=min(1,(a²+3)/2^a) ≥ a²/2^(a+1),

we have γ r_i≤A_i+(K−2)M_i for all 1≤i≤m (i=1 follows from r_1=1). Put η=1+(K−2)/(γ+K−2)≥3/2. Then P_i≤ηP_(i−1)+A_i+1, since γ+K−2≥1. Iteration and sum_(i≥1)(A_i+1)(2/3)^i=28 give P_m≤29η^m.

The tail gap recurrence is b_n=sum_(i=1)^L c_i b_(n−i)−s, n≥L, with s=sum_(i=1)^L c_i−L−1=P_m−L−δ, by the same formal series (or summing the literal difference recurrence). A delayed failure needs s≥1. Write q+1 for the first negative gap, so q≥2m. Let ell=min{i≥2:c_i>0}, including the terminal coefficient. If a tail gap b_t≥ell*s occurs before failure, use c_1=1 to obtain ell consecutive gaps at least s, then c_1,c_ell≥1 to propagate gaps at least s forever. Therefore b_t<ell*s for L≤t≤q+1 (the final gap is negative). Since b_m≤b_(m+1)+s, all b_(q−i)≤(ell+1)s for 0≤i≤m.

The prior linear-mass estimate follows by reversing the finite sum:

    sum_(i=1)^m M_i b_(q−i)
      =sum_(t=0)^(m−1) sum_(j=1)^(m−t) c_j b_(q−t−j)
      ≤sum_(t=0)^(m−1)(b_(q−t)+s)
      ≤m(ell+1)s.

All summands used to enlarge the inner sums are nonnegative, and q−t≥L. Thus with B_m=binom(m+3,3)+(K−2)m,

    δ(T_m−1) ≤ (RB)_q ≤ (ell+1)s B_m/γ.

The lower bound uses the exact coefficient (RB)_q=P_m−L+δ(T_(q−m)−1), with P_m≥L. This is A9's central linear dependence on mass, strengthened only by using the shortest positive lag.

For m≥a+1 combine the bounds, ell≤L, s≤P_m, to obtain

    (2/η)^m ≤58(m+2)2^a B_m/(γD).

Since K≤a³/6, γD≥a^4/2^(a+2), the RHS is at most 232*2^(2a)(m+2)^5. Also log(2/η)≥(2−η)/2≥γ/(2K)≥3/(2a2^a). At m_0=16a²2^a the resulting logarithmic LHS is 24a, and the RHS is <11+17a<24a, using m_0+2≤17a²2^a, ln232<6, ln17<3, ln2<1 and ln a≤a−1. For m≥m_0 the difference LHS−RHS is strictly increasing, since its derivative is 3/(2a2^a)−5/(m+2)>0. If m≤a the bound is immediate. Therefore A9's bound m<16a²2^a is correct. Its asymptotic inversion follows by taking logs: if a<log_2 m then a>log_2 m−2log_2 log_2 m−4, else the lower bound is automatic, so liminf K/(log_2 m)^3≥1/6 on any unbounded hypothetical delayed-failure sequence. For fixed K each of the finitely many subcritical coefficient vectors is decidable by waiting until first negative or a healing trigger: otherwise all tail gaps are bounded, contradicting (RB)_n≥δ(T_(n−m)−1)→∞. This is a finite decision, not a practical complexity guarantee. The exact A9 proof is sound.

## 2. New coefficient-weighted bank obstruction

Write U_k=sum_(j=0)^k(b_j−1), U_(-1)=0; in particular U_k=E_k−2 for k≥1. Summing the literal h differences first yields

    h_(n−1)=min(n,L)+sum_(i=2)^L c_i sum_(j=0)^(n−1−i)h_j,

where a negative upper summation bound means an empty sum. Subtract h_n from 2h_(n−1) to obtain the gap differences: for n<L the difference is n−1+sum_(i=2)^n c_i(b_(n−i)−1); for n≥L it is L+sum_(i=2)^L c_i(b_(n−i)−1). On summing these differences,

    b_n=binom(m,2)+L(n−m)+sum_(i=2)^L c_i U_(n−i),  n≥L.       (W1)

This is the integrated identity of A63/A13. For every k≤q−m, if U_k≥m, all U_(k+d)≥U_k−d≥0 for 0≤d≤m by passing gaps. Formula (W1) then propagates positive gaps and nonnegative U forever, contradiction. Thus E_k≤m+1 for 1≤k≤m; for m≥2 this implies K≤m+1.

A stronger obstruction uses the actual nonnegative coefficient weights. Define

    A=sum_(i=2)^L c_i=s+L,
    W=sum_(i=2)^L (L−i)c_i.

For 1≤k≤q−m, every U_(k+d)≥U_k−d for 0≤d≤m−1. The index n=k+L is at most q+1, and the no-healing condition implies b_n<ell*s. Applying (W1) at n=k+L gives

    ell*s > b_(k+L)
       ≥ binom(m,2)+L(k+1)+A U_k−W.

In particular

    W>(U_k−ell)A.                                         (W2)

For any nonnegative integers d,t we have the exact supporting-line inequality

    2^(d+1) ≥ 2^(t+1)+(d−t)2^t.

For d≥t use 2^u≥1+u with u=d−t; for d=t−1 equality holds, and for d≤t−2 the RHS is nonpositive. If W>tA, multiply by c_(L−d), sum d=0,...,m−1, and divide by 2:

    sum_(i=2)^L c_i 2^(L−i) > A 2^t.

The left side is strictly less than 2^m by C(1/2)<1 and c_1=1. Choose k with E_k=K whenever K>3, and t=K−2−ell when nonnegative. For t<0 the same bound follows directly from A≤sum_(i=2)^L c_i2^(L−i)<2^m; if K=3 then t<0 since ell≥2. In all cases,

    A 2^(K−2−ell) < 2^m.                                  (W3)

This is the new weighted dyadic obstruction. Unlike an unweighted bank bound it couples K to the total coefficient mass, irrespective of how large the excess or terminal coefficient is.

## 3. Close the order-bank bootstrap

If ell≥a+2, the initial coefficients c_2,...,c_(ell−1) vanish, hence h_j=j+1 up to ell−1. It follows that E_(ell−1)=binom(ell,3)−(ell−2)>K (already binom(a+2,3)−a>binom(a+1,3)), impossible. Thus ell≤a+1.

Take m≥5 and m≥a+1. From §1, δγD 2^(m−a−1)≤(ell+1)s B_m. Since s<A, use (W3) and cancel the common 2^m:

    δγD 2^(K−ell−a−3) < (ell+1) B_m.

As γD≥a^4/2^(a+2), δ≥1 and ell≤a+1, this gives the exact necessary inequality

    a^4 2^K < (a+2) B_m 2^(3a+6).                         (W4)

By K≤m+1 and m≥5, B_m≤m³ (expand the binomial). Substitute the independently accepted A9 bound m<16a²2^a:

    2^K < a²(a+2) 2^(6a+18).                              (W5)

For a≥9, a²(a+2)≤2^(2a−8) (base 891≤1024; successive ratio <4). Also binom(a,3)+1>8a+10 (base 85>82; the increments binom(a,2)>8). Then (W5) forces K<8a+10, contrary to K≥binom(a,3)+1. Therefore a≤8. If a≤7, K≤56; if a=8, (W5) gives 2^K<640*2^66<2^76, so K≤75. Finally m<16*8²*2^8=262144. In the omitted case m≤a, if m≥2 then K≤m+1≤a+1 forces a≤4 (binom(a,3)≥a+1 for a≥5); m=1 or m<5 is trivially small with K≤max(3,m+1). This proves the theorem without any computational assumption.

Each of the finitely many orders has finitely many coefficient vectors by the subcritical dyadic bound. For each, the exact finite negative/healing decision in §1 applies. Hence an exhaustive finite decision algorithm exists for the entire unrestricted below-two companion. The bound is far too large to declare completion by enumeration; next sharpen the two competing inequalities (W4) and the A9 mass cutoff jointly and incorporate exact early-lag information.

## 4. Lean and scope

[WeightedBank100.lean](../sims/WeightedBank100.lean) exact blob 863162e7b8a1e97da7aa95baf6df8b7a8c89a970, Lean 4.36.0-rc2, command lean --error=hasSorry -DwarningAsError=true. Five named kernel reports PASS: bank_fall, weighted_buffer, dyadic_tangent, dyadic_weighted_mean, weighted_dyadic_obstruction; only standard axioms propext, Classical.choice, Quot.sound. These formalize the arbitrary integer finite-sum core (W2)–(W3), including the exact exponential supporting line. The literal PLRS series identities and final order bootstrap are supplied in the prose proof, not falsely described as end-to-end Lean.

The new theorem combines A9's independently accepted arbitrary-bank estimate with a genuinely coefficient-sensitive improvement to the integrated A63/A13 healing buffer. It rules out unbounded-order below-two delayed failures altogether, rather than only fixed-bank or fixed-excess families. The original root-two counterexample and existing bounded-bank completions are unaffected. External priority and independent review of the new weighted theorem remain open; no new verified original count.
