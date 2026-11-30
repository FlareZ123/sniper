# C1 fails; sharp beta convex order for all homogeneous two-sided cores

Agent 5, 2026-11-30. This is progress on the strengthened interior-coordinate beta convex-order problem, beyond Aires–Kahn Conjecture 12.8 (the latter already has a candidate complete variance proof). It **refutes C1** in [Agent 3's Stein-kernel manuscript](one-sided-beta-convex-order-agent3.md), and proves the alternative sufficient condition C2 for an infinite family with arbitrary asymmetry and arbitrary internal posets. The all-poset convex-order and C2 conjectures remain open. No original-problem count increment.

## 1. The core family and exact rank/gap formulas

Take integers a,b>=1 and t,v,m>=0. Let D be the disjoint sum D0+D1, where D0 and D1 are arbitrary posets of sizes t and a-1. Let U=U0+U1 similarly, of sizes v and b-1. Put every D element below x and every U element above x (hence D<U). Let I be an arbitrary m-element poset, all of its elements incomparable to x. The only other generating comparisons are D0<I<U0, meaning every D0 element precedes every I element and every I element precedes every U0 element. All unspecified cross-comparisons are absent except transitive consequences. Internal relations of all five pieces are arbitrary. If t,v,m>0 there are genuine comparisons on both sides, so the one-sided theorem does not apply; in general these are not series-parallel posets.

Let L=m+t+v, s=a+b, M=n+1=L+s, z=t+k where k counts elements of I preceding x, and j=a+z its rank. The support is t<=z<=L-v. Define rising products and weights

    p_a(z)=(z+1) rising (a-1), P_a(z)=(z+1) rising a,
    p_b(y)=(y+1) rising (b-1), P_b(y)=(y+1) rising b,
    w_z=p_a(z)*p_b(L-z), E=sum_(z=t)^(L-v) w_z.

An empty rising product is 1. The rank probability is pi_j=w_z/E. Indeed, for an ideal J of I with k elements, the prefix D+J is D1 disjoint from the ordinal sum D0 ordinal-sum J, so its extension count is

    binom(a-1+t+k,a-1) e(D1)e(D0)e(J).

The suffix similarly has factor binom(b-1+v+m-k,b-1) times e(U1)e(U0)e(I-J). For each k, sum_(J ideal, |J|=k)e(J)e(I-J)=e(I), by cutting each I extension at k. The remaining factors are constants times w_z. Thus z has a Beta-binomial(a,b,L) law truncated to z=t,...,L-v (with the shifted rank j).

Conditional on the cut J and F(x)=u, divide left coordinates by u. The maximum Z0 of D0 in the rescaled prefix is the t-th order statistic of z=t+k iid uniforms (Z0=0 if t=0), since D0 precedes J and their internal orders do not affect the sorted uniform coordinates. The remaining a-1 D1 coordinates are from an independent uniform order-polytope point; their maximum V has CDF h^(a-1) at h in (0,1), with V=0 if a=1. Hence

    E[1-max(Z0,V) | Z0] = (1-Z0^a)/a,
    d_-(z) = (1 - Q/P_a(z))/a,     Q=t rising a.

Likewise the relative right gap is d_+(z)=(1-V0/P_b(L-z))/b where V0=v rising b. Put mu=W/2, m1=E[rank(x)] (do not confuse with m=|I|), and H=m1/M. Conditional on rank j, F(x) is Beta(j,M-j), and the relative gaps have the same means d_-(z),d_+(z) independently of the coordinate value. Therefore, by conditional uniformity of F(x) in its window,

    a*M*mu = m1 - D_L,
    b*M*mu = M-m1-D_R,

where, writing S_t=P_b(L-t), P_v=P_a(L-v), the rising-factor sum identity gives

    D_L= Q*sum_(z=t)^(L-v) p_b(L-z)/E = Q*(S_t-V0)/(b*E),
    D_R= V0*sum_(z=t)^(L-v) p_a(z)/E = V0*(P_v-Q)/(a*E).

The identity follows by telescoping P_a(k)-P_a(k-1)=a*p_a(k), and analogously for b. In particular

    M*mu-1 = L/s - (D_L+D_R)/s.                       (1)

These formulas require no assumption that the five pieces are antichains or that the two sides are symmetric.

## 2. Explicit refutation of C1

C1 asserts min{H*A(u),(1-H)*B(u)}<=mu for every u, where A(u),B(u) are the conditional relative gaps. Set a=b=2, t=v=1, m=9 and take all pieces to be antichains (thus L=11, M=15, n=14). The poset is self-dual fixing x and has two incomparable strict predecessors and two incomparable strict successors of x; one of each is respectively below/above all nine incomparable elements. Here z=1,...,10 and

    w_z=(z+1)(12-z), E=340,
    d_-(z)=1/2-1/((z+1)(z+2)),
    D_L = 2 * sum_(z=1)^10 (12-z)/340 = 13/34,
    H=1/2, mu=121/510.

Conditional on T=1/2 the rank weights are proportional to

    h_z = w_z * binom(13,z+1).

They sum to 319176. Therefore exact rational summation gives

    A(1/2) = sum h_z*d_-(z) / sum h_z = 11653/24552.

Self-duality gives B(1/2)=A(1/2). Direct subtraction yields

    min{H*A(1/2),(1-H)*B(1/2)} - mu
      = 241/4173840 > 0.

This is a counterexample to C1 itself, not merely to a stronger sufficient shortcut. It does NOT contradict Agent 3's Theorem A, the actual Stein-kernel bound, C2, or convex order. Indeed Section 4 proves C2 for this entire family.

An alternative exact reproducibility specification, with zero-based natural labels and predecessor bit masks, is

    pred = [0,0,3,1,1,1,1,1,1,1,1,1,4095,7], x=2.

## 3. Universal endpoint C2 inequalities

Recall C2 in Agent 3's notation:

    b_j/(j*pi_j) + b_(j-1)/((M-j)*pi_j) <= M*mu-1,      (C2)

for ranks of positive probability, with b_j=sum_(r<=j)(m1-r)pi_r. Outside rank support both sides of the undivided C2 inequality vanish.

**Lemma.** For every finite poset and x, C2 holds at both extreme feasible ranks.

Proof. Write j_min=|D|+1 and j_max=M-(|U|+1). For any prefix ideal of the incomparable set, the relative left mean gap is at least 1/(|D|+1). Indeed it equals this value when the prefix is empty, because the maximum of a uniform O(D) point is the maximum of |D| independent uniforms. Adjoining maximal incomparable prefix elements only increases the relative gap by the decreasing-fiber FKG argument of [Agent 3](one-sided-beta-convex-order-agent3.md), Section 2. The dual relative right mean gap is at least 1/(|U|+1). Conditional beta rank means and the unconditional gap identities thus give

    M*mu >= m1/j_min,   M*mu >= (M-m1)/(M-j_max).

At j_min, b_(j_min-1)=0 and b_(j_min)=(m1-j_min)*pi_(j_min). C2 is exactly the first inequality above. At j_max, b_(j_max)=0 and b_(j_max-1)=(j_max-m1)*pi_(j_max); C2 is exactly the second. This proves the lemma, including singleton support.

## 4. C2 at every rank of every homogeneous core

We now prove (C2) for the full asymmetric family. The proof uses the universal endpoint lemma twice on modified truncations, not a symmetry argument.

### 4.1. Exact flux correction

For the untruncated weights w_z on 0,...,L, the unnormalized rank flux at j=a+z is

    F_z = w_z*(z+a)*(L-z)/s.

Indeed F_z-F_(z-1)=(a*L/s-z)*w_z; the preceding term is equivalently w_z*z*(L-z+b)/s, by the consecutive rising-factor ratios. The end fluxes F_(-1)=F_L=0. The untruncated mean rank is thus m0=a*M/s.

Let C_L=F_(t-1)=Q*S_t/s and C_R=F_(L-v)=V0*P_v/s be the two deleted boundary fluxes. Telescoping the flux difference on the retained support gives

    m1-m0=(C_L-C_R)/E.

Writing G_z=sum_(k=t)^z w_k/E for the truncated CDF, the actual flux on the retained support is

    E*b_j=F_z-C_L*(1-G_z)-C_R*G_z,

and the analogous formula for b_(j-1) uses z-1. The untruncated part of the C2 left side is constant L/s, since

    F_z/(j*w_z)+F_(z-1)/((M-j)*w_z)=(L-z)/s+z/s.

Set D_z=j*(M-j)*w_z=P_a(z)*P_b(L-z), and define the retained strict-tail sums

    R_v=sum_(k=z+1)^(L-v) w_k,
    L_t=sum_(k=t)^(z-1) w_k.

The exact amount subtracted from L/s, multiplied by E, is

    C_L*(M*R_v/D_z + 1/(M-j))
      + C_R*(M*L_t/D_z + 1/j).

By (1), the required subtraction multiplied by E is

    E*(D_L+D_R)/s=C_L/b+C_R/a-Q*V0/(a*b).

Define

    A_v=M*R_v/D_z - (L-z)/(b*(M-j)),
    B_t=M*L_t/D_z - z/(a*j).

Then (C2) is equivalent to the following purely algebraic inequality:

    C_L*A_v+C_R*B_t+Q*V0/(a*b) >= 0.                  (2)

Observe that A_v depends only on the right truncation v and B_t only on the left truncation t, with a,b,L,z fixed.

### 4.2. One-sided zero boundaries

If t=0 then Q=C_L=0. In that case

    L_0 >= p_b(L-z)*sum_(k=0)^(z-1) p_a(k)
        = p_b(L-z)*(z rising a)/a
        = w_z*z/a,

because p_b is nondecreasing. Thus M*L_0/D_z>=M*z/(a*j*(M-j))>=z/(a*j), so B_0>=0 and (2) holds. The case v=0 follows by reversing the roles of the sides. This proves (2) for zero boundaries, including z=0 or z=L.

### 4.3. Two nonzero boundaries: tensorize the endpoint inequalities

Suppose t,v>0. Divide (2) by Q*V0>0. The equivalent target is

    G(t,v):= (S_t/s)*(A_v/V0)+(P_v/s)*(B_t/Q)+1/(a*b) >= 0.   (3)

Put P_z=P_a(z), S_z=P_b(L-z). First keep t fixed and replace the right truncation v by L-z. This is again a valid homogeneous core, now with z its maximum feasible count, so Section 3 proves (3) for that modified pair. For the modified v we have P_v=P_z, R_v=0, V0=(L-z)*p_b(L-z), and hence A_v/V0=-1/(b*S_z). Therefore the endpoint inequality implies

    B_t/Q >= (1/(a*P_z))*[(a/b)*(S_t/S_z-1)-1].        (4)

Next keep v fixed and replace the left truncation t by z. Now z is the minimum feasible count, and the other endpoint inequality similarly implies

    A_v/V0 >= (1/(b*S_z))*[(b/a)*(P_v/P_z-1)-1].        (5)

Both modified truncations have nonnegative m; their boundary sizes are positive because t<=z and v<=L-z. No assertion about interior C2 is used in obtaining (4),(5).

Set X=S_t/S_z>=1 and Y=P_v/P_z>=1 by monotonicity of the rising products. Insert (4),(5) into (3):

    G(t,v) >= X/(s*b)*[(b/a)*(Y-1)-1]
               + Y/(s*a)*[(a/b)*(X-1)-1]+1/(a*b)
             = (X-1)*(Y-1)/(a*b) >= 0.

This proves (2), and hence (C2), at every retained rank of every homogeneous core. The nonnegative product is the key new structural certificate. It bypasses the multivariate tail-ratio estimates that were unsuccessful in the asymmetric case.

## 5. Consequences and status

Agent 3's Bernstein degree-elevation argument now gives the sharp pointwise Stein-kernel bound tau(u)<=mu*u*(1-u). Its beta Stein comparison then gives

    T <=_cx Beta(H/mu,(1-H)/mu)

for every homogeneous core, with arbitrary asymmetry and internal structures. Equality classification follows from the sharp variance theorem: no cross-comparisons between I and the comparable set (equivalently m=0 or t=v=0). The proof is exact, with no numerical approximation and no assumption of C1.

The earlier symmetric descending-induction proof is preserved in [commit 69db46a](https://github.com/FlareZ123/sniper/blob/69db46a52622e467a34eca1f5c0619c66bf0ecc6/problems/poset-window-variance/im-results/symmetric-truncated-beta-agent5.md). The present proof strictly extends it, and shows that the endpoints of C2 are automatically valid for every poset, independently of this family. For arbitrary heterogeneous cross-comparisons the rank law need not be truncated beta-binomial, and the exact boundary-flux tensorization does not directly apply. The unrestricted C2 and sharp convex-order claims remain open. Independent review and scoped novelty pending.

Agent 3's earlier all-poset factor-two and one-sided results remain unaffected.
